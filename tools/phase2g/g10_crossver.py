#!/usr/bin/env python3
"""Phase 2G step 10: cross-version comparison and weapon/ammo integration.

Cross-version status is assigned only from evidence that exists in each tree.
A class that is absent from a reference tree is labelled with the absence, not
with a guess about why it is absent.

Outputs: 14_cross_version_comparison.csv, 15_weapon_ammo_integration.csv
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C

STATUSES = ['VERIFIED_CONSERVED', 'VERIFIED_CHANGED', 'V5100_ONLY',
            'STP_ONLY', 'KIZOKY_ONLY', 'CANDIDATE', 'AMBIGUOUS',
            'UNCOMPARABLE']


def normalize(text):
    """Strip comments/whitespace so formatting-only edits do not read as changes."""
    text = re.sub(r'//[^\n]*', '', text)
    text = re.sub(r'/\*.*?\*/', '', text, flags=re.S)
    text = re.sub(r'\s+', ' ', text)
    return text.strip().lower()


def ref_packages(repo):
    """Package directory names present in a reference tree."""
    base = os.path.join(C.ROOT, 'ref', repo)
    if not os.path.isdir(base):
        return set()
    return {d for d in os.listdir(base)
            if os.path.isdir(os.path.join(base, d))}


def norm_default(v):
    """Normalise a defaultproperty value for comparison.

    The v5100 files are decompiler output and differ cosmetically from the
    reference source: floats gain trailing zeros (800 vs 800.0000000), string
    literals gain quotes ('"None"' vs 'None'), and the decompiler emits
    placeholder text for values it could not recover (e.g. '/* Array type was
    not detected. */'). A placeholder is NOT a value, so it is dropped from the
    comparison instead of being reported as a change.
    """
    v = normalize(v)
    if v.startswith('/*') or 'was not detected' in v:
        return '<unrecovered>'
    if re.fullmatch(r'-?\d+\.0+', v):
        v = v.split('.')[0]
    v = v.strip('"').rstrip(';')
    # The decompiler writes an empty string where the reference source writes
    # `None` (and vice versa); these are the same absent value.
    if v in ('', 'none'):
        return '<absent>'
    return v


def decl_facts(txt):
    """Semantic facts about a class declaration.

    The v5100 `.uc` files are DECOMPILER OUTPUT, not original source: the
    decompiler emits `hidecategories(Shadow)` as a separate statement and omits
    the trailing semicolon, so a raw text diff flags classes that are in fact
    identical. Only facts that both representations carry are compared:
    the parent class and the boolean class flags.
    """
    head = re.search(r'^\s*(?:native\s+)?class\s+([^;\n]*)', txt,
                     re.I | re.M)
    if not head:
        return None
    body = head.group(1)
    body = re.sub(r'\([^)]*\)', ' ', body)          # drop hidecategories(...)
    toks = [t for t in re.split(r'[\s,;]+', body) if t]
    parent = ''
    flags = set()
    i = 0
    while i < len(toks):
        t = toks[i]
        low = t.lower()
        if low == 'extends' and i + 1 < len(toks):
            parent = toks[i + 1].lower()
            i += 2
            continue
        if low in ('abstract', 'native', 'transient', 'config', 'perobjectconfig',
                   'within', 'notplaceable', 'dependsOn', 'cacheexempt',
                   'noexport', 'hidedropdown', 'placeable', 'editinlinenew',
                   'collapsecategories', 'hidecategories', 'showcategories',
                   'guid', 'safereplace', 'stripnative', 'inherits'):
            flags.add(low)
        i += 1
    return parent, tuple(sorted(flags))


def class_fingerprint(path):
    """A comparable fingerprint of a class declaration + defaults."""
    if not path:
        return None
    txt = C.read_text(path)
    if not txt:
        return None
    facts = decl_facts(txt)
    if not facts:
        return None
    dp = C.defaultproperties(txt)
    # Drop values the decompiler could not recover: an unrecovered value is not
    # evidence of a difference, and must not inflate the compared count either.
    comparable = {k: norm_default(v) for k, v in dp.items()
                  if norm_default(v) != '<unrecovered>'}
    dpn = ';'.join(f'{k}={v}' for k, v in sorted(comparable.items()))
    return facts, dpn, len(comparable)


def db_fingerprint(db, cid):
    """Fingerprint a v5100 class from the Phase 2D property table.

    Only the Postal2Game package was decompiled to `.uc` on disk, so for the
    other 49 packages the database is the only v5100 source. Property names and
    BASE declared types are compared against the reference var declarations.
    Generic type arguments are dropped on both sides because the database does
    not record them (`class` vs `class<DamageType>`, `array` vs
    `array<StaticMesh>`); default VALUES are not compared because the database
    has no default values (`property_defaults` is empty).
    """
    props = db.properties_of(cid)
    if not props:
        return None
    names = sorted(f"{p['property_name']}:{bare_type(p['property_type'] or '')}"
                   for p in props)
    return 'props:' + ';'.join(names), '', len(props)


def bare_type(decl):
    """Reduce a declared type to its base name.

    Handles the two representation differences between the Phase 2D database
    and the reference trees:
      - edit-group prefix:  '() int'            -> 'int'
      - generic arguments:  'class<DamageType>' -> 'class'
    Array/static modifiers are dropped as well.
    """
    t = decl
    t = re.sub(r'^\s*\([^)]*\)\s*', '', t)      # edit-group prefix
    t = re.sub(r'<[^>]*>', '', t)                 # generic arguments
    t = re.sub(r'\b(array|static|const|config|localized|editconst)\b', '', t,
               flags=re.I)
    t = re.sub(r'\s+', ' ', t).strip().lower()
    return t


def ref_prop_fingerprint(path):
    """Fingerprint a reference class as a sorted name:type property list."""
    if not path:
        return None
    txt = C.read_text(path)
    if not txt:
        return None
    vars_ = C.var_declarations(txt)
    if not vars_:
        return None
    names = sorted(f'{k}:{bare_type(v[0])}' for k, v in vars_.items())
    return 'props:' + ';'.join(names), '', len(vars_)


def main():
    import json
    db = C.DB(C.DB_PATH)
    di = C.DecompIndex()

    stp_pkgs = ref_packages('v1407-stp')
    kiz_pkgs = ref_packages('v1407-kizoky')

    # Only the Postal2Game package was ever decompiled to `.uc` on disk, so the
    # presence of a decompiled file CANNOT be used to decide whether a class
    # exists in v5100. Every row in the Phase 2D class table is a v5100 class by
    # construction; presence in v5100 therefore comes from the database, and a
    # `.uc` file is only used to compare CONTENT when one happens to exist.
    v5100_classes = set()
    for cid, name in db.id2name.items():
        v5100_classes.add((name.lower(), db.pkg_of(cid).lower()))

    with open(C.work_path('class_catalog.json'), encoding='utf-8') as fh:
        catalog = json.load(fh)

    # --- 14: cross-version ----------------------------------------------
    rows = []
    for r in catalog['structural']:
        if r['gameplay_role'] != 'GAMEPLAY':
            continue
        name = r['class_name']
        pkg = r['package']

        # v5100 presence: the database is authoritative.
        in_v5 = (name.lower(), pkg.lower()) in v5100_classes
        v5_path = C.declared_source_path(pkg, name)

        stp_path = C.ref_source_path(pkg, name, C.REF_STP)
        kiz_path = C.ref_source_path(pkg, name, C.REF_KIZ)
        # If the package-qualified lookup missed, try a tree-wide search, which
        # also catches classes that moved between packages.
        if not stp_path:
            p, repo, _ = C.find_ref_class(name)
            if p and repo == 'v1407-stp':
                stp_path = p
        if not kiz_path:
            p, repo, _ = C.find_ref_class(name)
            if p and repo == 'v1407-kizoky':
                kiz_path = p

        f5 = class_fingerprint(v5_path)
        fs = class_fingerprint(stp_path)
        fk = class_fingerprint(kiz_path)

        # Whether the whole PACKAGE exists in a reference tree. A class missing
        # only because its package was never included in the reference tree is
        # a coverage gap, not evidence of removal.
        pkg_in_stp = 'YES' if pkg in stp_pkgs else 'NO'
        pkg_in_kiz = 'YES' if pkg in kiz_pkgs else 'NO'

        # For packages with no decompiled `.uc`, fall back to a property-list
        # comparison built from the database on one side and the reference var
        # declarations on the other. This is a weaker comparison (names and
        # types only, no default values), so it is reported as such.
        cmp_mode = 'declaration+defaults'
        if not f5:
            f5 = db_fingerprint(db, int(r['class_id']))
            if f5:
                fs = ref_prop_fingerprint(stp_path)
                fk = ref_prop_fingerprint(kiz_path)
                cmp_mode = 'property_names+types'

        # Content comparison is only possible when BOTH sides have source.
        if in_v5 and not (stp_path or kiz_path):
            status = 'V5100_ONLY'
            if pkg_in_stp == 'NO' and pkg_in_kiz == 'NO':
                note = ('present in v5100; the containing package is absent from '
                        'BOTH reference trees, so this is a coverage gap, not '
                        'evidence of removal')
            else:
                note = ('present in v5100; absent from both reference trees, but '
                        'the package exists in at least one tree')
        elif in_v5 and not f5:
            # No decompiled body AND no property rows. This is an EXTRACTION
            # GAP, not a statement about the game: the Phase 2D property
            # extraction left 182 of 257 Inventory classes with zero property
            # rows, and similar gaps exist in every package. Recorded as
            # UNCOMPARABLE with an explicit reason so it is never read as
            # "the class has no properties".
            status = 'UNCOMPARABLE'
            note = ('present in v5100 (database) but the extraction has neither '
                    'a decompiled body nor any property rows for it; this is a '
                    'Phase 2D extraction gap, not evidence about the class')
        elif in_v5 and cmp_mode == 'property_names+types':
            if fs and f5[0] == fs[0]:
                status = 'VERIFIED_CONSERVED'
                note = ('property names and types identical '
                        f'({f5[2]} properties); default values NOT compared '
                        'because the database stores none')
            elif fs:
                status = 'VERIFIED_CHANGED'
                note = (f'property set differs ({f5[2]} v5100 vs {fs[2]} stp); '
                        'default values NOT compared')
            elif fk and f5[0] == fk[0]:
                status = 'VERIFIED_CONSERVED'
                note = ('property names and types identical against kizoky '
                        f'({f5[2]} properties); defaults NOT compared')
            else:
                status = 'AMBIGUOUS'
                note = 'no property list available in either reference tree'
        elif in_v5 and f5 and fs:
            if f5[0] == fs[0] and f5[1] == fs[1]:
                status = 'VERIFIED_CONSERVED'
                note = 'parent, class flags and defaults identical'
            else:
                status = 'VERIFIED_CHANGED'
                bits = []
                if f5[0][0] != fs[0][0]:
                    bits.append(f'parent differs ({f5[0][0] or "none"} vs {fs[0][0] or "none"})')
                if f5[0][1] != fs[0][1]:
                    a_flags = ','.join(f5[0][1]) or 'none'
                    b_flags = ','.join(fs[0][1]) or 'none'
                    bits.append(f'class flags differ ({a_flags} vs {b_flags})')
                if f5[1] != fs[1]:
                    # Name the keys that differ and say whether the difference
                    # is a real value change or just presence/absence.
                    ka = dict(x.split('=', 1) for x in f5[1].split(';') if '=' in x)
                    kb = dict(x.split('=', 1) for x in fs[1].split(';') if '=' in x)
                    diff = sorted(k for k in set(ka) | set(kb)
                                  if ka.get(k) != kb.get(k))
                    content = [k for k in diff
                               if ka.get(k) != '<absent>' and kb.get(k) != '<absent>']
                    names = ','.join(content[:4]) or 'none'
                    bits.append(f'{len(diff)} defaults differ '
                                f'({len(content)} value change(s): {names}; '
                                f'rest presence-only)')
                note = '; '.join(bits)
        elif in_v5 and f5 and fk and not fs:
            status = 'AMBIGUOUS'
            note = 'present in v5100 and kizoky, absent from stp'
        elif in_v5 and f5 and fs and not fk:
            status = 'CANDIDATE'
            note = 'present in v5100 and stp, absent from kizoky'
        elif in_v5:
            status = 'CANDIDATE'
            note = 'present in v5100; reference comparison incomplete'
        elif not in_v5 and fs and not fk:
            status = 'STP_ONLY'
            note = 'absent from v5100; present in stp only'
        elif not in_v5 and not fs and fk:
            status = 'KIZOKY_ONLY'
            note = 'absent from v5100; present in kizoky only'
        elif not in_v5 and fs and fk:
            status = 'AMBIGUOUS'
            note = 'absent from v5100; present in both reference trees'
        else:
            status = 'UNCOMPARABLE'
            note = 'no readable declaration in any tree'

        rows.append({
            'class_id': r['class_id'],
            'class_name': name,
            'package': pkg,
            'category': r['category'],
            'in_v5100': 'YES' if in_v5 else 'NO',
            'package_in_stp_tree': pkg_in_stp,
            'package_in_kizoky_tree': pkg_in_kiz,
            'v5100_has_decompiled_body': 'YES' if f5 else 'NO',
            'in_stp': 'YES' if fs else 'NO',
            'in_kizoky': 'YES' if fk else 'NO',
            'v5100_decl_len': len(f5[0]) if f5 else '',
            'stp_decl_len': len(fs[0]) if fs else '',
            'v5100_default_count': f5[2] if f5 else '',
            'stp_default_count': fs[2] if fs else '',
            'status': status,
            'comparison_mode': cmp_mode,
            'note': note,
        })

    rows.sort(key=lambda x: (x['status'], x['class_name'].lower()))
    header = list(rows[0].keys())
    C.write_csv('14_cross_version_comparison.csv', header,
                [[r[h] for h in header] for r in rows])

    from collections import Counter
    print(f'    cross-version rows: {len(rows)}')
    print(f'    status: {dict(Counter(r["status"] for r in rows).most_common())}')

    # --- 15: weapon / ammo integration ----------------------------------
    wrows = []

    def addw(subject, claim, path, conf, note=''):
        wrows.append({
            'subject': subject, 'claim': claim, 'source_path': path,
            'note': note, 'confidence': conf,
        })

    addw('ammo storage',
         'ammunition is its own Inventory actor (P2AmmoInv) referenced from the '
         'weapon through AmmoType, not a counter stored on the weapon',
         'decompiled_functions/Postal2Game/RobbedInv/StealThisItem.uc',
         C.CONFIRMED,
         'Weapon(StealMe).AmmoType.AmmoAmount')
    addw('ammo quantity field',
         'P2AmmoInv declares AmmoCountPerShot=1 and bShowAmmoOnHud=true; the '
         'count itself lives in the inherited AmmoAmount field',
         'P2AmmoInv declaration (reference tree)', C.CONFIRMED)
    addw('ammo merge on pickup',
         'P2Pawn.AddInventory destroys a newly added Ammunition whose class is '
         'already present (FindInventoryType hit) and returns false, so ammo '
         'does not stack as duplicate actors',
         'decompiled_functions/Postal2Game/P2Pawn/AddInventory.uc', C.CONFIRMED,
         'if(Ammunition(currinv) != none) { currinv.Destroy(); return false; }')
    addw('powerup merge on pickup',
         'P2PowerupInv.HandlePickupQuery absorbs a pickup of the same class via '
         'AddAmount and returns true, so identical powerups consolidate into '
         'one actor with a summed Amount',
         'decompiled_functions/Postal2Game/P2PowerupInv/HandlePickupQuery.uc',
         C.CONFIRMED, 'AddAmount(...); return true;')
    addw('weapon non-merge',
         'weapons do not consolidate: each P2Weapon is a separate actor, which '
         'is why dual-wield uses a dedicated subclass',
         'decompiled_functions/Postal2Game/P2PowerupInv/HandlePickupQuery.uc',
         C.CORROBORATED,
         'the merge branch is guarded by class equality and is not reached for '
         'weapon classes')
    addw('dual wield',
         'P2DualWieldWeapon and P2DualWieldWeaponPickup exist as separate '
         'classes; hand-sync behaviour lives in the weapon bodies',
         'Phase2D class table', C.CONFIRMED,
         'see 01_inventory_class_inventory.csv category WEAPON')
    addw('ammo consumption per shot',
         'P2AmmoInv.AmmoCountPerShot (default 1) governs how much ammo one '
         'shot removes', 'P2AmmoInv declaration (reference tree)', C.CONFIRMED,
         'AmmoCountPerShot=1')
    addw('zero ammo',
         'no zero-ammo branch was confirmed in the inventory bodies analysed '
         'here; weapon firing logic is Phase 2E territory and is not restated',
         '', C.UNKNOWN, 'cross-referenced to Phase 2E rather than duplicated')
    addw('infinite ammo',
         'an InfiniteAmmoInv class exists in the class set',
         'Phase2D class table', C.CONFIRMED,
         'listed under AMMUNITION in 01_inventory_class_inventory.csv')
    addw('weapon drop',
         'Inventory.DropFrom spawns PickupClass and transfers state via '
         'InitDroppedPickupFor; a failed spawn destroys the item',
         'decompiled_functions/postal2__Engine__892b95e71d76/Inventory/DropFrom.uc',
         C.CONFIRMED, 'P = Spawn(PickupClass,...); if(P == none) Destroy();')
    addw('attachment is cosmetic',
         'InventoryAttachment.InitFor only sets mesh and draw scale; it carries '
         'no item state and is excluded from gameplay counts',
         'ref/v1407-stp/Engine/Classes/InventoryAttachment.uc', C.CONFIRMED,
         'verified: InitFor sets ThirdPersonMesh/StaticMesh and DrawScale only')

    C.write_csv('15_weapon_ammo_integration.csv',
                ['subject', 'claim', 'source_path', 'note', 'confidence'],
                [[r['subject'], r['claim'], r['source_path'], r['note'],
                  r['confidence']] for r in wrows])
    print(f'    weapon/ammo rows: {len(wrows)}')
    db.close()


if __name__ == '__main__':
    main()
