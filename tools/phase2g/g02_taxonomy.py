#!/usr/bin/env python3
"""Phase 2G step 2: item taxonomy.

For every structural class, record the facts that the code actually states:
what it is, whether it is abstract, what its pickup counterpart is, whether it
carries a quantity, whether it is edible, whether it survives travel, and which
default properties define its behaviour.

Nothing here is inferred from a class name. Every column is either read from a
declaration/defaultproperties block or derived from a resolved inheritance
edge, and the evidence column names which.

Outputs: 02_item_taxonomy.csv
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C

# Properties that, when present on a class or an ancestor, give it item state.
QUANTITY_PROPS = {'Amount', 'MaxAmount', 'AmountToAdd', 'AmmoAmount',
                  'AmmoCountPerShot', 'MaxAmmo', 'InitialAmount'}
TRAVEL_PROPS = {'Amount', 'Tainted', 'UseForErrands'}
ECONOMY_PROPS = {'Price', 'bPaidFor', 'LegalOwner', 'LegalOwnerTag',
                 'bUsePaidHints', 'bUseCashierHints', 'PaidHint1', 'PaidHint2'}


def is_abstract(decl_txt):
    m = re.search(r'^\s*class\s+\w+[^{;]*?(abstract)?[^{;]*;', decl_txt,
                  re.I | re.M)
    if not m:
        return ''
    head = decl_txt[:m.end()]
    return 'YES' if re.search(r'\babstract\b', head, re.I) else 'NO'


def main():
    db = C.DB(C.DB_PATH)
    di = C.DecompIndex()

    catalog = C.json_load = None
    import json
    with open(C.work_path('class_catalog.json'), encoding='utf-8') as fh:
        catalog = json.load(fh)
    structural = catalog['structural']

    rows = []
    for r in structural:
        cid = int(r['class_id'])
        name = r['class_name']
        pkg = r['package']
        chain = r['inheritance_chain'].split(' < ')

        props = db.properties_of(cid)
        prop_names = {p['property_name'] for p in props}
        own_prop_names = set(prop_names)
        raw_props = ' '.join(p['raw_declaration'] or '' for p in props)

        decl = C.declared_source_path(pkg, name)
        decl_txt = C.read_text(decl) if decl else ''
        dp = C.defaultproperties(decl_txt) if decl_txt else {}

        # Also fold in reference-tree declarations when the v5100 header is a
        # stub. The reference tree is a different build, so anything sourced
        # only from it is marked CORROBORATED, not CONFIRMED.
        ref_path, ref_repo, ref_pkg = C.find_ref_class(name, pkg)
        ref_txt = C.read_text(ref_path) if ref_path else ''
        ref_vars = C.var_declarations(ref_txt) if ref_txt else {}
        ref_dp = C.defaultproperties(ref_txt) if ref_txt else {}

        # Item state is usually declared on an ancestor (Amount lives on
        # P2PowerupInv, not on each food item), so walk the chain and collect
        # every inherited property. The class that declares each one is kept
        # so the report can say where the field actually lives.
        inherited_props = {}          # name -> declaring class
        inherited_travel = {}         # 'Class.Field' -> True
        for anc in chain:
            anc_ids = db.ids_by_name(anc)
            anc_pkg = pkg
            if anc_ids:
                anc_pkg = db.pkg_of(anc_ids[0])
                for p in db.properties_of(anc_ids[0]):
                    inherited_props.setdefault(p['property_name'], anc)
            a_path, _, _ = C.find_ref_class(anc, anc_pkg)
            if a_path:
                for vname, (vtype, raw, is_tr) in C.var_declarations(
                        C.read_text(a_path)).items():
                    inherited_props.setdefault(vname, anc)
                    if is_tr:
                        inherited_travel[f'{anc}.{vname}'] = True
        all_prop_names = set(inherited_props) | own_prop_names

        # Quantity model: does the item carry an amount, and is it capped?
        has_amount = 'Amount' in all_prop_names
        has_max = 'MaxAmount' in all_prop_names
        quantity_type = ''
        if has_amount:
            quantity_type = 'CAPPED' if has_max else 'UNBOUNDED'
        elif all_prop_names & {'AmmoAmount', 'AmmoCountPerShot'}:
            quantity_type = 'AMMO'
        elif 'AmountToAdd' in all_prop_names:
            quantity_type = 'PICKUP_DELTA'

        # Pickup counterpart, from the class's own defaultproperties.
        pickup_class = dp.get('PickupClass') or ref_dp.get('PickupClass') or ''
        inv_type = dp.get('InventoryType') or ref_dp.get('InventoryType') or ''

        # Travel: `var travel` anywhere on the chain, recorded with the class
        # that declares it.
        travel_fields = sorted(inherited_travel)

        # Edible / consumable flags.
        edible = dp.get('bEdible') or ref_dp.get('bEdible') or ''
        auto_use = dp.get('bUseUpAutoActivate') or ref_dp.get('bUseUpAutoActivate') or ''
        auto_act = dp.get('bAutoActivate') or ref_dp.get('bAutoActivate') or ''

        economy = sorted(all_prop_names & ECONOMY_PROPS)

        # Evidence provenance.
        ev_src = []
        if decl_txt and dp:
            ev_src.append('v5100 defaultproperties')
        if ref_txt:
            ev_src.append(f'{ref_repo} declaration')
        if props:
            ev_src.append('Phase2D properties')

        rows.append({
            'class_id': cid,
            'class_name': name,
            'package': pkg,
            'category': r['category'],
            'gameplay_role': r['gameplay_role'],
            'parent_class': r['parent_class'],
            'inheritance_chain': r['inheritance_chain'],
            'is_abstract': is_abstract(decl_txt) if decl_txt else '',
            'quantity_type': quantity_type,
            'quantity_declared_by': inherited_props.get('Amount', ''),
            'max_amount_declared_by': inherited_props.get('MaxAmount', ''),
            'max_amount': dp.get('MaxAmount') or ref_dp.get('MaxAmount') or '',
            'pickup_class': pickup_class,
            'inventory_type': inv_type,
            'edible': edible,
            'auto_activate': auto_act,
            'use_up_auto_activate': auto_use,
            'travel_fields': ';'.join(travel_fields),
            'economy_props': ';'.join(economy),
            'defaultproperty_count': len(dp),
            'ref_defaultproperty_count': len(ref_dp),
            'evidence_source': '; '.join(ev_src) or 'NONE',
            'ref_repo': ref_repo or '',
            'confidence': C.CONFIRMED if decl_txt else
                          (C.CORROBORATED if ref_txt else C.UNKNOWN),
        })

    header = list(rows[0].keys())
    C.write_csv('02_item_taxonomy.csv', header,
                [[r[h] for h in header] for r in rows])

    from collections import Counter
    print(f'    quantity types: {dict(Counter(r["quantity_type"] for r in rows))}')
    print(f'    with travel fields: {sum(1 for r in rows if r["travel_fields"])}')
    print(f'    with economy props: {sum(1 for r in rows if r["economy_props"])}')
    print(f'    edible: {sum(1 for r in rows if r["edible"] == "true")}')
    print(f'    confidence: {dict(Counter(r["confidence"] for r in rows))}')

    db.close()


if __name__ == '__main__':
    main()
