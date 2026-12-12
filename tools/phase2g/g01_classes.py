#!/usr/bin/env python3
"""Phase 2G step 1: complete inventory/economy class discovery.

Discovery is structural first, name-pattern second. A class enters the catalog
because it descends from a known inventory/economy root, or because it matches a
name token AND has inventory/economy evidence in its own declaration. A bare
name match alone produces a LEAD row that is explicitly marked as unclassified,
never a classified class.

Outputs: 01_inventory_class_inventory.csv, 02_item_taxonomy.csv
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C

# Category assignment for structurally-discovered classes.
#
# Ancestry is the primary signal and is consulted BEFORE the class's own name,
# because many POSTAL 2 pickups are named `<Thing>Pickup` while their real
# behaviour comes from an ancestor (`P2AmmoPickup`, `P2PowerupPickup`,
# `P2WeaponPickup`). Name-first matching misfiles `AxePickup` as a generic
# pickup and `MachineGunAmmoBox` as a weapon.
#
# The chain is walked from the most specific ancestor outward, so the nearest
# meaningful ancestor wins. Name rules are kept only for cases ancestry cannot
# express (MoneyInv is an OwnedInv; RobbedInv is a TravelInv).
ANCESTOR_RULES = [
    ('P2WeaponPickupErrand', 'WEAPON_PICKUP'),
    ('P2BloodWeaponPickup', 'WEAPON_PICKUP'),
    ('P2DualWieldWeaponPickup', 'WEAPON_PICKUP'),
    ('P2WeaponPickup', 'WEAPON_PICKUP'),
    ('WeaponPickup', 'WEAPON_PICKUP'),
    ('P2AmmoPickup', 'AMMUNITION_PICKUP'),
    ('P2PowerupPickup', 'POWERUP_PICKUP'),
    ('P2DualWieldWeapon', 'WEAPON'),
    ('P2Weapon', 'WEAPON'),
    ('Weapon', 'WEAPON'),
    ('P2AmmoInv', 'AMMUNITION'),
    ('InfiniteAmmoInv', 'AMMUNITION'),
    ('Ammunition', 'AMMUNITION'),
    ('InventoryAttachment', 'ATTACHMENT'),
    ('P2PowerupInv', 'POWERUP'),
    ('Powerups', 'POWERUP'),
    ('OwnedPickup', 'PICKUP'),
    ('OwnedInv', 'OWNED_ITEM'),
    ('TravelInv', 'TRAVEL_INV'),
    ('Pickup', 'PICKUP'),
    ('Inventory', 'BASE_INVENTORY'),
]

# Name rules that ancestry cannot express: these classes inherit generic
# behaviour and are distinguished only by identity.
NAME_RULES = [
    (r'^MoneyInv$', 'CURRENCY'),
    (r'^MoneyPickup$', 'CURRENCY_PICKUP'),
    (r'^ATM|^CrackolaTrigger$', 'ATM'),
    (r'^StorePoint$|^PriceBoard$', 'STORE'),
    (r'Cashier|Shopkeeper', 'STORE_STAFF'),
    (r'^RobbedInv$', 'SPECIAL_ITEM'),
    (r'Marker$', 'ECONOMY_MARKER'),
    (r'^ErrandGoal', 'ERRAND_ITEM'),
    # GameState subclasses are Inventory subclasses. The game state travels as
    # an inventory item, which is why cross-level persistence works at all.
    (r'GameState$', 'GAMESTATE_INVENTORY'),
    # The roots themselves, which have no informative ancestor.
    (r'^Inventory$', 'BASE_INVENTORY'),
    (r'^Pickup$|^PickupSpawner$', 'PICKUP'),
    (r'^InventoryAttachment$', 'ATTACHMENT'),
    (r'^Ammunition$', 'AMMUNITION'),
    (r'^Weapon$', 'WEAPON'),
    (r'^Powerups$', 'POWERUP'),
    (r'^TravelInv$', 'TRAVEL_INV'),
]


def classify(name, chain):
    """Assign a category from the class's own name and its resolved ancestry."""
    for pat, cat in NAME_RULES:
        if re.search(pat, name):
            return cat
    # Walk ancestors most-specific-first; chain[0] is the class itself.
    for anc in chain[1:]:
        for anc_name, cat in ANCESTOR_RULES:
            if anc == anc_name:
                return cat
    return 'INVENTORY_OTHER'


# Evidence that a name-matched class really is inventory/economy. A token hit
# without one of these stays a LEAD.
EVIDENCE_PROPS = re.compile(
    r'\b(Amount|MaxAmount|AmountToAdd|Price|bPaidFor|LegalOwner|InventoryType|'
    r'AmmoAmount|AmmoCountPerShot|PickupClass|InventoryGroup|bEdible|'
    r'UseForErrands|Money|Cash|Cost|BuyIt|PaidHint)\b', re.I)
EVIDENCE_FUNCS = re.compile(
    r'\b(AddAmount|ReduceAmount|SetAmount|UsedUp|HandlePickupQuery|'
    r'PickupFunction|BuyIt|CashierGetHints|AcceptItem|Touch|GiveTo|'
    r'DropFrom|TransferOwnership|ConsolidateItems|CheckToPayInterest)\b', re.I)


# Cosmetic categories carry no item state and never enter a pawn's inventory
# list. They are kept in the catalog so the class set is complete, but they are
# excluded from gameplay counts. Verified for InventoryAttachment: its only
# function, InitFor, sets mesh and draw scale and touches no item state.
COSMETIC_CATEGORIES = {'ATTACHMENT'}

# Categories that represent an item a pawn can actually own or use.
GAMEPLAY_CATEGORIES = {
    'BASE_INVENTORY', 'WEAPON', 'AMMUNITION', 'POWERUP', 'OWNED_ITEM',
    'CURRENCY', 'SPECIAL_ITEM', 'TRAVEL_INV', 'ERRAND_ITEM', 'PICKUP',
    'WEAPON_PICKUP', 'AMMUNITION_PICKUP', 'POWERUP_PICKUP', 'CURRENCY_PICKUP',
    'STORE', 'ATM', 'ECONOMY_MARKER', 'STORE_STAFF', 'PICKUP_SPAWNER',
    'GAMESTATE_INVENTORY', 'INVENTORY_OTHER',
}


def main():
    db = C.DB(C.DB_PATH)
    di = C.DecompIndex()

    # --- structural discovery -------------------------------------------
    struct_ids = set()
    for root in C.ROOT_CLASSES:
        struct_ids |= db.descendants(root)

    # Classes explicitly named as roots are included too.
    for root in C.ROOT_CLASSES:
        struct_ids |= set(db.ids_by_name(root))

    # --- collect evidence per class -------------------------------------
    def class_evidence(cid):
        name = db.id2name[cid]
        props = db.properties_of(cid)
        prop_names = [p['property_name'] for p in props]
        raw = ' '.join(p['raw_declaration'] or '' for p in props)
        funcs = db.functions_of(cid)
        fnames = [C.fname_of(f) for f in funcs]
        decl = C.declared_source_path(db.pkg_of(cid), name)
        decl_txt = C.read_text(decl) if decl else ''
        dp = C.defaultproperties(decl_txt) if decl_txt else {}
        body_files = di.list_for(name)
        return {
            'prop_names': prop_names,
            'raw': raw,
            'fnames': fnames,
            'decl': decl,
            'decl_txt': decl_txt,
            'dp': dp,
            'bodies': len(body_files),
        }

    rows = []
    leads = []
    seen = set()

    for cid in sorted(struct_ids):
        if cid in seen:
            continue
        seen.add(cid)
        name = db.id2name[cid]
        pkg = db.pkg_of(cid)
        if C.excluded_pkg(pkg):
            continue
        chain = db.chain(cid)
        ev = class_evidence(cid)
        cat = classify(name, chain)
        parent = db.id2name.get(db.parent_of.get(cid, -1), '')
        rows.append({
            'class_id': cid,
            'class_name': name,
            'package': pkg,
            'parent_class': parent,
            'parent_source': db.parent_source.get(cid, 'UNRESOLVED'),
            'inheritance_chain': ' < '.join(chain),
            'category': cat,
            'gameplay_role': ('COSMETIC' if cat in COSMETIC_CATEGORIES
                              else 'GAMEPLAY'),
            'discovery_route': 'ROOT_DESCENDANT',
            'function_count': len(ev['fnames']),
            'property_count': len(ev['prop_names']),
            'body_file_count': ev['bodies'],
            'has_declaration': 'YES' if ev['decl'] else 'NO',
            'defaultproperty_count': len(ev['dp']),
            'confidence': C.CONFIRMED,
        })

    # --- name-pattern leads ---------------------------------------------
    for cid in sorted(db.id2name):
        if cid in seen:
            continue
        name = db.id2name[cid]
        pkg = db.pkg_of(cid)
        if C.excluded_pkg(pkg):
            continue
        if not C.NAME_RE.search(name):
            continue
        chain = db.chain(cid)
        # Already covered structurally?
        if any(r in chain for r in C.ROOT_CLASSES):
            continue
        ev = class_evidence(cid)
        has_ev = bool(EVIDENCE_PROPS.search(ev['raw']) or
                      EVIDENCE_FUNCS.search(' '.join(ev['fnames'])) or
                      EVIDENCE_PROPS.search(' '.join(ev['dp'])))
        leads.append({
            'class_id': cid,
            'class_name': name,
            'package': pkg,
            'parent_class': db.id2name.get(db.parent_of.get(cid, -1), ''),
            'parent_source': db.parent_source.get(cid, 'UNRESOLVED'),
            'inheritance_chain': ' < '.join(chain),
            'category': 'NAME_CANDIDATE' if has_ev else 'LEAD_ONLY',
            'gameplay_role': 'UNCLASSIFIED',
            'discovery_route': 'NAME_PATTERN_CANDIDATE',
            'function_count': len(ev['fnames']),
            'property_count': len(ev['prop_names']),
            'body_file_count': ev['bodies'],
            'has_declaration': 'YES' if ev['decl'] else 'NO',
            'defaultproperty_count': len(ev['dp']),
            'confidence': C.INFERRED if has_ev else C.UNKNOWN,
        })

    rows.sort(key=lambda r: (r['category'], r['class_name'].lower()))
    leads.sort(key=lambda r: r['class_name'].lower())
    allrows = rows + leads

    header = ['class_id', 'class_name', 'package', 'parent_class', 'parent_source',
              'inheritance_chain', 'category', 'gameplay_role', 'discovery_route',
              'function_count', 'property_count', 'body_file_count',
              'has_declaration', 'defaultproperty_count', 'confidence']
    C.write_csv('01_inventory_class_inventory.csv', header,
                [[r[h] for h in header] for r in allrows])

    # --- summary ---------------------------------------------------------
    from collections import Counter
    cat_counts = Counter(r['category'] for r in allrows)
    route_counts = Counter(r['discovery_route'] for r in allrows)
    pkg_counts = Counter(r['package'] for r in rows)
    gameplay = [r for r in rows if r['gameplay_role'] == 'GAMEPLAY']
    print(f'    structural classes: {len(rows)} '
          f'({len(gameplay)} gameplay, {len(rows) - len(gameplay)} cosmetic)')
    print(f'    name-pattern leads: {len(leads)}')
    print(f'    categories: {dict(cat_counts.most_common())}')
    print(f'    routes: {dict(route_counts)}')
    print(f'    packages (structural): {len(pkg_counts)}')

    # Save for later steps.
    import json
    C.write_json('.work/class_catalog.json', {
        'structural': rows,
        'leads': leads,
        'category_counts': dict(cat_counts),
        'route_counts': dict(route_counts),
        'package_counts': dict(pkg_counts),
        'gameplay_count': len(gameplay),
        'cosmetic_count': len(rows) - len(gameplay),
    })

    db.close()


if __name__ == '__main__':
    main()
