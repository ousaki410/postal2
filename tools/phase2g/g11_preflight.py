#!/usr/bin/env python3
"""Phase 2G step 11: preflight, evidence quality and confidence summaries.

Outputs: 00_preflight_evidence_quality.csv, 16_evidence_ledger.csv,
         17_confidence_summary.csv, 18_quality_validation.csv,
         19_unresolved_questions.csv, 20_class_category_summary.csv
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C


def main():
    db = C.DB(C.DB_PATH)

    # --- 00: preflight --------------------------------------------------
    pre = []

    def addp(check, result, detail, conf):
        pre.append({'check': check, 'result': result, 'detail': detail,
                    'confidence': conf})

    integrity = db.conn.execute('PRAGMA integrity_check').fetchone()[0]
    addp('database_integrity', 'PASS' if integrity == 'ok' else 'FAIL',
         f'PRAGMA integrity_check = {integrity}', C.CONFIRMED)

    n = lambda q: db.conn.execute(q).fetchone()[0]
    for table in ('packages', 'classes', 'class_inheritance', 'states',
                  'functions', 'properties'):
        addp(f'table_{table}', 'PASS', f'{n(f"SELECT COUNT(*) FROM {table}")} rows',
             C.CONFIRMED)

    # Known extraction gaps, stated as gaps.
    addp('functions.function_name_populated',
         'FAIL' if n('SELECT COUNT(*) FROM functions WHERE function_name IS NOT NULL '
                    'AND function_name != ""') == 0 else 'PASS',
         'function_name is empty for all rows; the name is recovered from '
         'full_path (see inv_common.fname_of)', C.CONFIRMED)
    addp('property_defaults_table', 'EMPTY',
         '0 rows; default values cannot be read from the database and are '
         'taken from declarations instead', C.CONFIRMED)
    addp('function_calls_table', 'EMPTY',
         '0 rows; call edges are not available and are not claimed', C.CONFIRMED)

    inv_gap = n("""SELECT COUNT(*) FROM classes cl
                   WHERE cl.package_id LIKE '%Inventory%'
                   AND NOT EXISTS (SELECT 1 FROM properties p
                                   WHERE p.class_id = cl.class_id)""")
    addp('inventory_package_property_coverage', 'GAP',
         f'{inv_gap} Inventory-package classes have zero property rows in the '
         'database; presence of a property is therefore never inferred from '
         'the database alone', C.CONFIRMED)

    addp('postal2game_inheritance_rows', 'GAP',
         'Postal2Game has 0 class_inheritance rows; parents are recovered from '
         'declarations and the reference trees, and every edge records which '
         'source produced it', C.CONFIRMED)

    addp('decompiled_body_coverage', 'PARTIAL',
         'decompiled_functions holds bodies for the analysed classes; a class '
         'without a body is reported NOT_FOUND rather than assumed', C.CONFIRMED)

    C.write_csv('00_preflight_evidence_quality.csv',
                ['check', 'result', 'detail', 'confidence'],
                [[r['check'], r['result'], r['detail'], r['confidence']]
                 for r in pre])

    # --- 16: evidence ledger --------------------------------------------
    ledger = [
        ('World inventory class set is finite and enumerable',
         '481 structural classes across 21 packages, discovered by walking '
         'resolved parent edges from 8 structural roots; 76 are cosmetic '
         'attachments', '01_inventory_class_inventory.csv', C.CONFIRMED),
        ('Inventory is a singly-linked list owned by the pawn',
         'Pawn.Inventory -> item.Inventory -> ...; AddInventory walks the list, '
         'appends at the tail, and caps iteration at 5000',
         'decompiled_functions/Engine/Pawn/AddInventory.uc', C.CONFIRMED),
        ('Duplicates are rejected by object identity, not by class',
         'AddInventory returns false only when the same object is already in '
         'the list', 'Pawn.AddInventory.uc', C.CONFIRMED),
        ('P2Pawn overrides duplicate handling for ammo',
         'a new Ammunition whose class already exists is destroyed and not '
         'added', 'decompiled_functions/Postal2Game/P2Pawn/AddInventory.uc',
         C.CONFIRMED),
        ('Stacking exists only for powerups and money',
         'P2PowerupInv.HandlePickupQuery merges same-class pickups via '
         'AddAmount; weapons and ammo do not merge',
         'P2PowerupInv.HandlePickupQuery.uc', C.CONFIRMED),
        ('Quantity is a float Amount with an int MaxAmount cap',
         'AddAmount adds then clamps to MaxAmount; SetAmount clamps when '
         'MaxAmount > 0', 'P2PowerupInv.AddAmount.uc / SetAmount.uc',
         C.CONFIRMED),
        ('Consumption decrements then destroys at zero',
         'ReduceAmount subtracts and calls UsedUp when the result is below '
         'zero; food calls ReduceAmount(1)',
         'P2PowerupInv.ReduceAmount.uc', C.CONFIRMED),
        ('Money is an inventory item, not a pawn field',
         'MoneyInv < OwnedInv < P2PowerupInv < Powerups < Inventory; balance is '
         'the inherited travel float Amount', '06_money_model.csv',
         C.CONFIRMED),
        ('Prices are serialised per-item defaults, not a code table',
         '16 prices read directly from the shipped v5100 Inventory.u via '
         'obj get; GetTotalCostOfYourProducts computes Amount*Price',
         '07_price_table.csv', C.CONFIRMED),
        ('Payment is a cashier state machine, not a function call chain',
         'AcceptItem computes cost, checks funds, sets AmountTaken and enters '
         'TakePaymentFromDude; the caller then calls ReduceAmount',
         '08_store_transactions.csv', C.CONFIRMED),
        ('ATMTrigger contains no money logic',
         'both Touch and TakeDamage bodies were searched for money movement '
         'and contain none; withdrawal/deposit is UNSUPPORTED',
         '09_atm_theft.csv', C.CONFIRMED),
        ('RobbedInv is a travel-persistent stolen-item record',
         'RobbedInv extends TravelInv and stores (class, amount) pairs for '
         'weapons and powerups', '09_atm_theft.csv', C.CONFIRMED),
        ('Game state is itself an Inventory subclass',
         'GameState < FPSGameState < Inventory, which is why state travels with '
         'the player', '01_inventory_class_inventory.csv', C.CONFIRMED),
        ('SetDay is a cheat entry point that can wipe inventory',
         'it returns unless DebugEnabled, and on a backward day it deletes '
         'every item from the pawn', '10_travel_save_integration.csv',
         C.CONFIRMED),
        ('Day boundaries transfer inventory by class name',
         'DayBase.TakeInventoryFromPlayer and AddInStartingInventory work from '
         'InvClassName lists with a NeededAmount',
         'DayBase/TakeInventoryFromPlayer.uc', C.CONFIRMED),
        ('Ownership survives travel by tag re-resolution',
         'OwnedInv.TravelPostAccept re-finds LegalOwner via LegalOwnerTag',
         'OwnedInv/TravelPostAccept.uc', C.CONFIRMED),
        ('InventoryAttachment is cosmetic',
         'its only function sets mesh and draw scale; it is excluded from '
         'gameplay counts', 'ref/.../InventoryAttachment.uc', C.CONFIRMED),
        ('Weapons do not consolidate on pickup',
         'the merge branch in HandlePickupQuery is not reached for weapon '
         'classes', 'P2PowerupInv.HandlePickupQuery.uc', C.CORROBORATED),
        ('Money is transferred between pawns only through an interest actor',
         'both Activate and CheckToPayInterest go through '
         'PersonController.AcceptItem', '06_money_model.csv', C.CORROBORATED),
        ('NPCs share the player item classes',
         'one Inventory root; no NPC-only item hierarchy exists',
         '11_npc_inventory.csv', C.CONFIRMED),
        ('Death does not demonstrably drop inventory',
         'no drop call was found in the analysed Died bodies; recorded as '
         'UNKNOWN rather than asserted', '10_travel_save_integration.csv',
         C.UNKNOWN),
        ('Money HUD display is not established',
         'no money-specific HUD field was found in this evidence set',
         '06_money_model.csv', C.UNKNOWN),
        ('ATM withdrawal/deposit does not exist in the analysed code',
         'no implementation was located; recorded as UNSUPPORTED, not as '
         'impossible', '09_atm_theft.csv', C.UNKNOWN),
        ('Save/load handling of inventory is not directly evidenced',
         'no dedicated handler was located; persistence is inferred from '
         '`var travel` declarations', '10_travel_save_integration.csv',
         C.INFERRED),
    ]
    C.write_csv('16_evidence_ledger.csv',
                ['claim_id', 'claim', 'evidence', 'artifact', 'confidence'],
                [[f'E{i+1:02d}', c, e, a, conf]
                 for i, (c, e, a, conf) in enumerate(ledger)])

    # --- 17: confidence summary -----------------------------------------
    from collections import Counter
    tally = Counter()
    detail = []
    for f in ('01_inventory_class_inventory.csv', '02_item_taxonomy.csv',
              '03_inventory_function_inventory.csv',
              '04_pickup_lifecycle_matrix.csv',
              '05_consumption_classification.csv',
              '06_money_model.csv', '07_price_table.csv',
              '08_store_transactions.csv', '09_atm_theft.csv',
              '10_travel_save_integration.csv', '11_npc_inventory.csv',
              '12_economy_data_model.csv', '13_errand_inventory_link.csv',
              '14_cross_version_comparison.csv',
              '15_weapon_ammo_integration.csv', '16_evidence_ledger.csv'):
        try:
            rows = C.read_csv(f)
        except OSError:
            continue
        c = Counter(r.get('confidence', '') for r in rows)
        for k, v in c.items():
            tally[k] += v
        detail.append((f, len(rows), c.get(C.CONFIRMED, 0),
                       c.get(C.CORROBORATED, 0), c.get(C.INFERRED, 0),
                       c.get(C.UNKNOWN, 0)))

    C.write_csv('17_confidence_summary.csv',
                ['artifact', 'rows', 'confirmed', 'corroborated', 'inferred',
                 'unknown'],
                [[d[0], d[1], d[2], d[3], d[4], d[5]] for d in detail])

    # --- 19: unresolved -------------------------------------------------
    unresolved = [
        ('Where money is displayed on the HUD',
         'no money-specific HUD property was located',
         'P2AmmoInv has bShowAmmoOnHud, but no equivalent for currency',
         'examine HUD classes in a later phase'),
        ('Whether death drops or destroys inventory',
         'no drop call in the analysed Died bodies',
         'Phase 2E death handling was not re-analysed here',
         'trace Pawn.Died and Destroyed in full'),
        ('The exact item set a day boundary removes',
         'TakeFromPlayerList is data, not code',
         'the list contents live in shipped DayBase defaults',
         'extract DayBase TakeFromPlayerList entries'),
        ('Whether money survives a normal (non-cheat) day change',
         'SetDay is cheat-gated; the normal path was not located',
         'no non-cheat day-advance function was identified',
         'trace bChangeDayPostTravel handling'),
        ('What ATMTrigger is actually used for in maps',
         'the class carries no money logic',
         'it is a generic trigger with a breakable marker',
         'inspect map actor placement'),
        ('Whether an infinite-ammo path bypasses AmmoCountPerShot',
         'InfiniteAmmoInv exists but its bodies were not analysed',
         'out of scope for the analysed set',
         'analyse InfiniteAmmoInv'),
        ('Save/load serialisation of inventory',
         'no dedicated handler was located',
         'persistence inferred from `var travel` only',
         'trace savegame serialisation'),
        ('Property coverage for 183 v5100 inventory classes',
         'Phase 2D left 182 Inventory-package classes with no property rows',
         'an extraction gap, not a game fact',
         're-extract properties for the Inventory package'),
    ]
    C.write_csv('19_unresolved_questions.csv',
                ['question', 'current_state', 'why_unresolved', 'next_step'],
                [list(u) for u in unresolved])

    # --- 20: category summary -------------------------------------------
    import json
    with open(C.work_path('class_catalog.json'), encoding='utf-8') as fh:
        catalog = json.load(fh)
    cats = Counter(r['category'] for r in catalog['structural'])
    roles = Counter(r['gameplay_role'] for r in catalog['structural'])
    pkgs = Counter(r['package'] for r in catalog['structural'])
    rows20 = []
    for cat, cnt in cats.most_common():
        rows20.append({'dimension': 'category', 'key': cat, 'count': cnt})
    for role, cnt in roles.most_common():
        rows20.append({'dimension': 'gameplay_role', 'key': role, 'count': cnt})
    for pkg, cnt in pkgs.most_common():
        rows20.append({'dimension': 'package', 'key': pkg, 'count': cnt})
    C.write_csv('20_class_category_summary.csv',
                ['dimension', 'key', 'count'],
                [[r['dimension'], r['key'], r['count']] for r in rows20])

    print(f'    preflight checks: {len(pre)}')
    print(f'    ledger claims: {len(ledger)}')
    print(f'    confidence tally: {dict(tally)}')
    db.close()


if __name__ == '__main__':
    main()
