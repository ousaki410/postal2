#!/usr/bin/env python3
"""Phase 2G step 4: pickup lifecycle trace.

The engine chain is fixed and readable end to end:

    Touch -> ValidTouch -> SpawnCopy -> GiveTo -> Pawn.AddInventory
          -> Inventory.HandlePickupQuery (duplicate / merge decision)
          -> Copy.PickupFunction -> SetRespawn / Destroy

Each row records one stage of that chain for one class, with the decompiled
body path, line range and bytecode offsets that prove the stage exists. A stage
that is inherited (no body on the class) is recorded as INHERITED with the
ancestor that supplies it, not as absent.

Outputs: 04_pickup_lifecycle_matrix.csv
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C

# Ordered lifecycle stages and the function that implements each.
STAGES = [
    ('TOUCH_ENTRY', ['Touch']),
    ('VALIDATION', ['ValidTouch', 'ReadyToPickup', 'PickupQuery']),
    ('INVENTORY_CREATION', ['SpawnCopy']),
    ('ANNOUNCE', ['AnnouncePickup']),
    ('INVENTORY_ASSIGN', ['GiveTo', 'AddInventory']),
    ('DUPLICATE_DECISION', ['HandlePickupQuery', 'SameAsMe']),
    ('QUANTITY_UPDATE', ['AddAmount', 'SetAmount', 'TransferState']),
    ('ACTIVATION', ['PickupFunction', 'Activate']),
    ('WORLD_REMOVAL', ['SetRespawn', 'Destroy', 'Destroyed']),
    ('RESPAWN', ['SetRespawn', 'Reset', 'StartSleeping']),
    ('DROP', ['DropFrom', 'InitDroppedPickupFor']),
    ('TRAVEL', ['TravelPreAccept', 'TravelPostAccept']),
]

# Behaviour flags read straight out of the decompiled bodies.
FLAG_PATTERNS = {
    'calls_destroy': r'(__NFUN_279__|Destroy\()',
    'calls_sleep_state': r"__NFUN_113__\('Sleeping'\)",
    'calls_gotostate_none': r"__NFUN_113__\('None'\)",
    'reads_bCanPickupInventory': r'bCanPickupInventory',
    'checks_health': r'\.Health',
    'checks_pickupquery': r'PickupQuery',
    'creates_inventory': r'__NFUN_278__\(InventoryType',
    'reuses_existing_inventory': r'Copy = Inventory',
    'writes_record_pickup': r'RecordPickup',
    'reads_amount': r'\.Amount\b',
    'writes_amount': r'Amount\s*(\+=|-=|=)',
    'checks_maxamount': r'MaxAmount',
    'announces': r'AnnouncePickup|PickupMessage',
}


def stage_evidence(di, pkg_id, cls, stage_funcs):
    """Find the first function in `stage_funcs` that has a body for `cls`."""
    for fn in stage_funcs:
        p = di.find(pkg_id, cls, fn)
        if p:
            return fn, p
    return None, None


def ancestor_with(di, db, cid, func_name):
    """Walk up the chain to find the ancestor that actually implements fn."""
    chain = db.chain(cid)
    for anc in chain[1:]:
        ids = db.ids_by_name(anc)
        if not ids:
            continue
        pid = db.cls_pkg.get(ids[0])
        p = di.find(pid, anc, func_name)
        if p:
            return anc, p
    return None, None


def main():
    import json
    db = C.DB(C.DB_PATH)
    di = C.DecompIndex()

    with open(C.work_path('class_catalog.json'), encoding='utf-8') as fh:
        catalog = json.load(fh)

    # Pickup behaviour lives on both sides of the exchange: the world pickup
    # (Pickup subclasses) and the inventory item that may absorb it
    # (Inventory subclasses override HandlePickupQuery / PickupFunction). Both
    # sides are included, otherwise the duplicate and quantity stages appear
    # almost empty.
    PICKUP_HOOKS = ('HandlePickupQuery', 'PickupFunction', 'Touch',
                    'SpawnCopy', 'GiveTo', 'AddInventory')
    targets = []
    for r in catalog['structural']:
        cid = int(r['class_id'])
        chain = r['inheritance_chain'].split(' < ')
        pkg_id = db.cls_pkg.get(cid)
        is_pickup = ('Pickup' in chain or r['category'].endswith('_PICKUP'))
        is_item = 'Inventory' in chain or 'Weapon' in chain or \
                  'Ammunition' in chain
        has_hook = any(di.find(pkg_id, r['class_name'], h)
                       for h in PICKUP_HOOKS)
        if is_pickup or is_item or has_hook:
            r = dict(r)
            r['lifecycle_role'] = ('WORLD_PICKUP' if is_pickup
                                   else 'INVENTORY_ITEM' if is_item
                                   else 'HOOK_ONLY')
            targets.append(r)

    rows = []
    for r in targets:
        cid = int(r['class_id'])
        name = r['class_name']
        pkg = r['package']
        pkg_id = db.cls_pkg.get(cid)

        for stage, funcs in STAGES:
            fn, path = stage_evidence(di, pkg_id, name, funcs)
            if path:
                owner = name
                impl = 'OWN'
            else:
                # Try each candidate function on the ancestry.
                owner = impl = ''
                for cand in funcs:
                    anc, ap = ancestor_with(di, db, cid, cand)
                    if ap:
                        owner, impl, fn, path = anc, 'INHERITED', cand, ap
                        break
            if not path:
                rows.append({
                    'class_id': cid, 'class_name': name, 'package': pkg,
                    'category': r['category'],
                    'lifecycle_role': r['lifecycle_role'], 'stage': stage,
                    'function': '', 'implementation': 'NOT_FOUND',
                    'implemented_by': '', 'source_path': '',
                    'line_start': '', 'line_end': '', 'bytecode_offsets': '',
                    'behaviour_flags': '', 'confidence': C.UNKNOWN,
                })
                continue

            txt = C.read_text(path)
            ls, le = C.source_lines(txt)
            body = C.body_without_header(txt)
            flags = [k for k, pat in FLAG_PATTERNS.items()
                     if re.search(pat, body)]
            rows.append({
                'class_id': cid, 'class_name': name, 'package': pkg,
                'category': r['category'],
                'lifecycle_role': r['lifecycle_role'], 'stage': stage,
                'function': fn, 'implementation': impl,
                'implemented_by': owner,
                'source_path': os.path.relpath(path, C.ROOT),
                'line_start': ls, 'line_end': le,
                'bytecode_offsets': C.source_offsets(txt)[:300],
                'behaviour_flags': ';'.join(flags),
                'confidence': C.CONFIRMED,
            })

    rows.sort(key=lambda x: (x['class_name'].lower(), x['stage']))
    header = list(rows[0].keys())
    C.write_csv('04_pickup_lifecycle_matrix.csv', header,
                [[r[h] for h in header] for r in rows])

    from collections import Counter
    print(f'    rows: {len(rows)} over {len(targets)} classes')
    print(f'    roles: {dict(Counter(r["lifecycle_role"] for r in rows))}')
    print(f'    implementation: {dict(Counter(r["implementation"] for r in rows))}')
    print(f'    stages found: {dict(Counter(r["stage"] for r in rows if r["implementation"]!="NOT_FOUND"))}')
    db.close()


if __name__ == '__main__':
    main()
