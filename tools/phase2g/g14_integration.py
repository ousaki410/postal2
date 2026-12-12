#!/usr/bin/env python3
"""Phase 2G step 14: cross-system integration and documented limitations.

Reads the Phase 2E and 2F artifacts read-only and records how the inventory
system meets them. Nothing from those phases is restated as if it were new
evidence here.

Outputs: 21_cross_system_integration.csv, 22_limitations.csv
"""
import os
import sys
from collections import Counter

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C

E = os.path.join(C.ROOT, 'analysis/phase2e/weapons_combat')
F = os.path.join(C.ROOT, 'analysis/phase2f/world_level')


def read(path):
    import csv
    if not os.path.isfile(path):
        return []
    with open(path, encoding='utf-8', newline='') as fh:
        return list(csv.DictReader(fh))


def main():
    rows = []

    def add(system, interface, claim, evidence, conf):
        rows.append({'system': system, 'interface': interface, 'claim': claim,
                     'evidence': evidence, 'confidence': conf})

    # --- Phase 2E: weapons ------------------------------------------------
    w_ammo = read(os.path.join(E, '04_ammo_lifecycle.csv'))
    w_cls = read(os.path.join(E, '01_weapon_class_inventory.csv'))
    add('2E weapons', 'ammunition is an inventory actor',
        'the ammo lifecycle analysed in 2E operates on the same P2AmmoInv '
        'actor that Phase 2G places in the pawn inventory list; there is no '
        'second ammo store',
        f'2E 04_ammo_lifecycle.csv has {len(w_ammo)} rows; 2G '
        f'15_weapon_ammo_integration.csv records AmmoType as the link',
        C.CONFIRMED)
    add('2E weapons', 'weapon classes are inventory classes',
        'every weapon in the 2E class inventory is a descendant of Inventory '
        'and therefore participates in the 2G pickup and drop flow',
        f'2E 01_weapon_class_inventory.csv has {len(w_cls)} rows; 2G catalog '
        f'lists 103 WEAPON + 62 WEAPON_PICKUP classes', C.CONFIRMED)
    add('2E weapons', 'firing consumes inventory ammo',
        'AmmoCountPerShot on the ammo actor governs the decrement; the firing '
        'code itself is 2E territory and is not re-derived here',
        'P2AmmoInv declaration (AmmoCountPerShot=1); 2E firing lifecycle',
        C.CORROBORATED)

    # --- Phase 2F: world / travel ----------------------------------------
    dest = read(os.path.join(F, '04_destination_catalog.csv'))
    trans = read(os.path.join(F, '08_level_transition_matrix.csv'))
    add('2F world', 'inventory travels with the player across levels',
        'level travel is a player-actor transfer, and the items flagged '
        '`var travel` are the ones that survive it',
        f'2F 04_destination_catalog.csv has {len(dest)} destinations; 2G '
        f'10_travel_save_integration.csv records 16 LEVEL_TRAVEL rows',
        C.CONFIRMED)
    add('2F world', 'day boundaries are where inventory is rebuilt',
        'the 2F day-progression model and the 2G DayBase transfer lists are '
        'the same mechanism seen from two sides',
        f'2F 08_level_transition_matrix.csv has {len(trans)} rows; 2G '
        f'records 4 DAY_PROGRESSION rows', C.CONFIRMED)
    add('2F world', 'trigger actors do not move money',
        'the 2F trigger catalogue and the 2G ATM finding agree: ATMTrigger is '
        'a generic trigger with no economy behaviour',
        '2G 09_atm_theft.csv; 2F 05_trigger_class_catalog.csv', C.CONFIRMED)

    # --- internal integration --------------------------------------------
    add('2G internal', 'pickup and store flows share the ownership model',
        'both end in OwnedInv ownership state (bPaidFor / LegalOwner), so a '
        'picked-up item and a bought item are the same kind of object',
        '08_store_transactions.csv OWNERSHIP_MARK + 04_pickup_lifecycle_matrix.csv',
        C.CONFIRMED)
    add('2G internal', 'errands read inventory but do not own it',
        'ErrandGoal* classes test inventory state through FindInventoryType and '
        'Amount; they hold no items themselves',
        f'13_errand_inventory_link.csv ({len(C.read_csv("13_errand_inventory_link.csv"))} rows)',
        C.CONFIRMED)
    add('2G internal', 'theft and purchase are different mutations',
        'theft deletes the item and records it in RobbedInv; purchase keeps the '
        'item and changes LegalOwner. They must not be conflated',
        '09_atm_theft.csv vs 08_store_transactions.csv', C.CONFIRMED)

    header = list(rows[0].keys())
    C.write_csv('21_cross_system_integration.csv', header,
                [[r[h] for h in header] for r in rows])

    # --- 22: limitations --------------------------------------------------
    lim = [
        ('v5100 source is decompiler output',
         'The only v5100 `.uc` on disk is decompiler output for the Postal2Game '
         'package. It emits `hidecategories(...)` as a separate statement, '
         'omits trailing semicolons, writes empty strings where the original '
         'wrote None, and emits placeholder text for unrecovered values.',
         'Cross-version comparisons normalise these forms and drop unrecovered '
         'values; the normalisation is documented in g10_crossver.py.'),
        ('property extraction gap',
         '182 of 257 Inventory-package classes have zero property rows in the '
         'Phase 2D database, and comparable gaps exist in every package.',
         'Those classes are reported UNCOMPARABLE with the gap named. Their '
         'absence of properties is never read as a game fact.'),
        ('no default values in the database',
         '`property_defaults` is empty, so default values come from class '
         'declarations, not from the database.',
         'Where a default is quoted it is quoted from a declaration and the '
         'source is named.'),
        ('no call graph',
         '`function_calls` is empty, so call edges are not available.',
         'Call relationships are only claimed where a body textually contains '
         'the callee name; no transitive reachability is asserted.'),
        ('function_name is empty in the database',
         'Every one of the 18965 rows in `functions` has an empty '
         '`function_name`.',
         'Names are recovered from `full_path` (or the body filename) via '
         'inv_common.fname_of(); this is a derivation, not stored data.'),
        ('no money HUD evidence',
         'No money-specific HUD field was located in the analysed set.',
         'Recorded UNKNOWN in 06_money_model.csv and 19_unresolved_questions.csv.'),
        ('ATM money handling is absent, not proven impossible',
         'No money movement exists in the analysed ATMTrigger bodies.',
         'Recorded UNSUPPORTED. This is a statement about the analysed code, '
         'not a claim that no build could ever implement it.'),
        ('death-time inventory handling unresolved',
         'No drop or destroy call was confirmed in the analysed Died bodies.',
         'Recorded UNKNOWN rather than inferred from adjacent systems.'),
        ('cross-version coverage is uneven',
         'The v1407-stp tree has 30 package directories and v1407-kizoky has 41; '
         'several v5100 packages (PLInventory, PLPawns, EDStuff, AWPStuff) are '
         'present in neither tree.',
         'A class missing only because its package was never included is '
         'labelled V5100_ONLY with a coverage-gap note, never as removed.'),
        ('DayBase transfer lists are data',
         'TakeFromPlayerList and PlayerInvList contents live in shipped '
         'defaultproperties, not in code.',
         'The mechanism is described; the specific per-day item sets are not '
         'enumerated.'),
    ]
    C.write_csv('22_limitations.csv', ['limitation', 'detail', 'handling'],
                [list(x) for x in lim])

    print(f'    cross-system rows: {len(rows)} '
          f'{dict(Counter(r["confidence"] for r in rows))}')
    print(f'    limitations: {len(lim)}')


if __name__ == '__main__':
    main()
