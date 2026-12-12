#!/usr/bin/env python3
"""Phase 2G step 3: inventory/economy function inventory.

One row per (class, function, state). Function identity is
(class_id, full_path, state) - NOT the bare name, because the same function
name appears in several states and several classes, and those are different
functions with different bodies.

`functions.function_name` is empty for every row in the Phase 2D database, so
the name is derived from `full_path` (see inv_common.fname_of).

Outputs: 03_inventory_function_inventory.csv
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C

# Function families that carry inventory/economy meaning. Used only to tag
# rows for grouping; a tag is not evidence of behaviour.
FUNC_FAMILIES = [
    ('PICKUP_FLOW', r'^(Touch|PickupFunction|HandlePickupQuery|AnnouncePickup|'
                    r'InitDroppedPickupFor|DetourWeight|BeginState|'
                    r'PickupMessage|Respawn|SetRespawn)$'),
    ('QUANTITY', r'^(AddAmount|ReduceAmount|SetAmount|UsedUp|GetAmount)$'),
    ('CONSUMPTION', r'^(Activate|Activated|Use|Used|Eat|Drink|QuickHealth|'
                    r'Deactivate)$'),
    ('OWNERSHIP', r'^(TransferOwnership|GiveTo|TakeFrom|LegalOwner|'
                   r'ConsolidateItems|SameAsMe|CheckToGiveToInterest)$'),
    ('ECONOMY', r'^(BuyIt|CashierGetHints|GetHints|CheckToPayInterest|'
                 r'AcceptItem|Pay|Price|Cost)$'),
    ('DROPPING', r'^(DropFrom|DropFailed|GetTossMag|ThrowItem)$'),
    ('TRAVEL', r'^(TravelPreAccept|TravelPostAccept|PreLevelChange|'
                 r'PostLevelChange)$'),
    ('AMMO', r'^(AmmoAmount|UseAmmo|Reload|AddAmmo|HasAmmo)$'),
    ('WEAPON_SWITCH', r'^(NextItem|PrevItem|ChangeWeapon|SwitchWeapon|'
                        r'Equip|UnEquip)$'),
    ('ATTACHMENT', r'^InitFor$'),
    ('STATE', r'^(BeginState|EndState|PostBeginPlay|Destroyed)$'),
]


def family_of(fname):
    for fam, pat in FUNC_FAMILIES:
        if re.match(pat, fname, re.I):
            return fam
    return 'OTHER'


def main():
    import json
    db = C.DB(C.DB_PATH)
    di = C.DecompIndex()

    with open(C.work_path('class_catalog.json'), encoding='utf-8') as fh:
        catalog = json.load(fh)
    structural = catalog['structural']

    rows = []
    for r in structural:
        cid = int(r['class_id'])
        name = r['class_name']
        pkg = r['package']
        pkg_id = db.cls_pkg.get(cid)

        states = {s['state_id']: s['state_name'] for s in db.states_of(cid)}

        for f in db.functions_of(cid):
            fname = C.fname_of(f)
            state_name = states.get(f['state_id'], '')
            # Locate the decompiled body, respecting state scope.
            body_path = di.find(pkg_id, name, fname, state_name or None)
            body_txt = C.read_text(body_path) if body_path else ''
            line_start, line_end = C.source_lines(body_txt) if body_txt else ('', '')
            offsets = C.source_offsets(body_txt) if body_txt else ''
            nf = C.nfun_counts(body_txt) if body_txt else {}
            lits = C.string_literals(body_txt) if body_txt else []

            rows.append({
                'class_id': cid,
                'class_name': name,
                'package': pkg,
                'category': r['category'],
                'function': fname,
                'state': state_name,
                'is_state_scoped': f['is_state_scoped'],
                'function_family': family_of(fname),
                'body_status': f['body_status'],
                'has_body_file': 'YES' if body_path else 'NO',
                'source_path': os.path.relpath(body_path, C.ROOT) if body_path else '',
                'line_start': line_start,
                'line_end': line_end,
                'bytecode_offsets': offsets[:400],
                'nfun_macro_count': sum(nf.values()),
                'string_literal_count': len(lits),
                'string_literals': '|'.join(lits[:8]),
                'confidence': C.CONFIRMED if body_path else C.UNKNOWN,
            })

    rows.sort(key=lambda x: (x['category'], x['class_name'].lower(),
                             x['function'].lower(), x['state']))
    header = list(rows[0].keys())
    C.write_csv('03_inventory_function_inventory.csv', header,
                [[r[h] for h in header] for r in rows])

    from collections import Counter
    print(f'    functions: {len(rows)}')
    print(f'    with body file: {sum(1 for r in rows if r["has_body_file"]=="YES")}')
    print(f'    families: {dict(Counter(r["function_family"] for r in rows).most_common())}')
    print(f'    state-scoped: {sum(1 for r in rows if r["state"])}')
    db.close()


if __name__ == '__main__':
    main()
