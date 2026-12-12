#!/usr/bin/env python3
"""Phase 2G step 9: NPC inventory and economy, plus the economy data model.

Player and NPC carry the same item classes; what differs is who runs the
purchase and pickup logic. This file separates the two rather than assuming a
shared behaviour.

Outputs: 11_npc_inventory.csv, 12_economy_data_model.csv,
         13_errand_inventory_link.csv
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C


def main():
    import json
    db = C.DB(C.DB_PATH)
    di = C.DecompIndex()

    # --- 11: NPC inventory ----------------------------------------------
    npc_rows = []

    def addn(subject, claim, path, conf, note=''):
        npc_rows.append({
            'subject': subject, 'claim': claim, 'source_path': path,
            'note': note, 'confidence': conf,
        })

    addn('shared item classes',
         'NPCs and the player use the same Inventory subclasses; no separate '
         'NPC-only item hierarchy exists',
         'Phase2D class table (single Inventory root)', C.CONFIRMED,
         'every inventory class resolves to one root, Inventory')

    p = 'decompiled_functions/Postal2Game/P2Pawn/AddInventory.uc'
    addn('AddInventory applies to all P2Pawns',
         'the P2Pawn.AddInventory override -- including the ammo-merge branch '
         'and the ClientInventoryAdded/AddedToPawnInv hooks -- runs for any '
         'P2Pawn, not just the player', p, C.CONFIRMED,
         'no bPlayer test guards the merge logic')

    addn('ammo ownership',
         'ammunition is a separate Inventory actor linked to the weapon via '
         'AmmoType, not a counter on the weapon',
         'decompiled_functions/Postal2Game/RobbedInv/StealThisItem.uc',
         C.CONFIRMED,
         'Weapon(StealMe).AmmoType.AmmoAmount = 0; '
         'Weapon(StealMe).AmmoType.DetachFromPawn(...)')

    addn('NPC starting inventory',
         'DayBase.PlayerInvList / AddInStartingInventory grants starting items '
         'by class name and NeededAmount; the same mechanism exists for the '
         'player, and NPC loadouts come from their own default properties',
         'decompiled_functions/Postal2Game/DayBase/AddInStartingInventory.uc',
         C.CONFIRMED,
         'CreateInventoryByClass(DynamicLoadObject(InvClassName)); '
         'SetAmount(NeededAmount)')

    addn('death removal',
         'no inventory drop was detected in the analysed Pawn.Died bodies',
         '', C.UNKNOWN,
         'recorded as unresolved rather than assumed')

    addn('loot / robbery',
         'RobbedInv.StealThisItem is the confirmed theft primitive; it works on '
         'any P2PowerupInv or P2Weapon whose bCannotBeStolen is false',
         'decompiled_functions/Postal2Game/RobbedInv/StealThisItem.uc',
         C.CONFIRMED,
         'the same body serves player-on-NPC and NPC-on-player theft')

    addn('NPC purchase participation',
         'NPCs act as payers and payees through PersonController.AcceptItem, '
         'which has per-role overrides (Cashier, Dave, Krotchy, BankTeller, '
         'Citation, ReverseCashier)',
         'decompiled_functions/postal2__AIPack__e6594bec78de/CashierController/AcceptItem.uc',
         C.CONFIRMED,
         'six distinct AcceptItem overrides were read')

    addn('player vs NPC balance',
         'both hold money as a MoneyInv instance in their own inventory; there '
         'is no separate player-only wallet class',
         'Phase2D class table (single MoneyInv class)', C.CONFIRMED)

    C.write_csv('11_npc_inventory.csv',
                ['subject', 'claim', 'source_path', 'note', 'confidence'],
                [[r['subject'], r['claim'], r['source_path'], r['note'],
                  r['confidence']] for r in npc_rows])

    # --- 12: economy data model -----------------------------------------
    with open(C.work_path('class_catalog.json'), encoding='utf-8') as fh:
        catalog = json.load(fh)

    model = []
    for r in catalog['structural']:
        if r['gameplay_role'] != 'GAMEPLAY':
            continue
        cid = int(r['class_id'])
        name = r['class_name']
        pkg = r['package']
        props = {p['property_name'] for p in db.properties_of(cid)}

        decl = C.declared_source_path(pkg, name)
        dp = C.defaultproperties(C.read_text(decl)) if decl else {}
        ref_path, ref_repo, _ = C.find_ref_class(name, pkg)
        ref_dp = C.defaultproperties(C.read_text(ref_path)) if ref_path else {}

        # Only record fields that exist; UNKNOWN is left empty, not guessed.
        model.append({
            'class_id': cid,
            'class_name': name,
            'package': pkg,
            'category': r['category'],
            'parent_class': r['parent_class'],
            'price': dp.get('Price') or ref_dp.get('Price') or '',
            'amount_to_add': dp.get('AmountToAdd') or ref_dp.get('AmountToAdd') or '',
            'max_amount': dp.get('MaxAmount') or ref_dp.get('MaxAmount') or '',
            'inventory_type': dp.get('InventoryType') or ref_dp.get('InventoryType') or '',
            'pickup_class': dp.get('PickupClass') or ref_dp.get('PickupClass') or '',
            'desire_marker_class': dp.get('DesireMarkerClass') or
                                   ref_dp.get('DesireMarkerClass') or '',
            'b_paid_for': dp.get('bPaidFor') or ref_dp.get('bPaidFor') or '',
            'b_edible': dp.get('bEdible') or ref_dp.get('bEdible') or '',
            'b_cannot_be_stolen': dp.get('bCannotBeStolen') or
                                  ref_dp.get('bCannotBeStolen') or '',
            'b_auto_activate': dp.get('bAutoActivate') or
                               ref_dp.get('bAutoActivate') or '',
            'declares_price_prop': 'YES' if 'Price' in props else 'NO',
            'evidence_source': ('v5100 declaration' if decl and dp else
                                f'{ref_repo} declaration' if ref_path else 'NONE'),
            'confidence': C.CONFIRMED if (decl and dp) else
                          (C.CORROBORATED if ref_path else C.UNKNOWN),
        })

    header = list(model[0].keys())
    C.write_csv('12_economy_data_model.csv', header,
                [[r[h] for h in header] for r in model])

    # --- 13: errand <-> inventory link ----------------------------------
    errand = []
    for fn in ('ErrandGoalGetInvClass', 'ErrandGoalGiveInventory',
               'ErrandGoalUseUpInventory', 'ErrandGoalGetPickup',
               'ErrandGoalDropOffPickup', 'ErrandGoalGetInvClassFromPerson',
               'ErrandGoalGetAmmoMax'):
        ids = db.ids_by_name(fn)
        if not ids:
            continue
        cid = ids[0]
        pkg = db.pkg_of(cid)
        decl = C.declared_source_path(pkg, fn)
        txt = C.read_text(decl) if decl else ''
        vars_ = C.var_declarations(txt)
        # The v5100 headers are often stubs with no var declarations, so fall
        # back to the reference declaration for the field list. The field NAMES
        # are then CORROBORATED, not CONFIRMED.
        field_src = 'v5100 declaration'
        if not vars_:
            ref_p, ref_repo, _ = C.find_ref_class(fn, pkg)
            if ref_p:
                vars_ = C.var_declarations(C.read_text(ref_p))
                field_src = f'{ref_repo} declaration'
        # What does the goal test against?
        fields = [v for v in vars_ if re.search(
            r'Inv|Item|Class|Amount|Pickup', v, re.I)]
        for f in db.functions_of(cid):
            fname = C.fname_of(f)
            p = di.find(db.cls_pkg.get(cid), fn, fname)
            body = C.body_without_header(C.read_text(p)) if p else ''
            links = []
            if re.search(r'FindInventoryType', body):
                links.append('FindInventoryType')
            if re.search(r'Amount', body):
                links.append('reads_Amount')
            if re.search(r'CheckForErrandCompletion', body):
                links.append('errand_completion')
            errand.append({
                'class_id': cid,
                'class_name': fn,
                'package': pkg,
                'function': fname,
                'goal_fields': ';'.join(fields),
                'field_source': field_src,
                'inventory_calls': ';'.join(links),
                'source_path': os.path.relpath(p, C.ROOT) if p else '',
                'confidence': C.CONFIRMED if p else C.UNKNOWN,
            })

    if errand:
        header = list(errand[0].keys())
        C.write_csv('13_errand_inventory_link.csv', header,
                    [[r[h] for h in header] for r in errand])

    from collections import Counter
    print(f'    npc rows: {len(npc_rows)}')
    print(f'    data model rows: {len(model)} '
          f'{dict(Counter(r["confidence"] for r in model))}')
    print(f'    errand link rows: {len(errand)}')
    db.close()


if __name__ == '__main__':
    main()
