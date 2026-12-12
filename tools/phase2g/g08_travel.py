#!/usr/bin/env python3
"""Phase 2G step 8: travel, day progression and save integration.

The inventory system participates in four DIFFERENT persistence mechanisms, and
they must not be conflated:

  1. normal level travel   - `var travel` fields plus TravelPreAccept/PostAccept
  2. day progression       - GameInfo SetDay, which changes map without the
                             player dying
  3. death / respawn       - inventory is dropped or destroyed, not carried
  4. save / load           - serialised actor state

Each row states which mechanism the evidence supports and which it does not.

Outputs: 10_travel_save_integration.csv
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C


def main():
    db = C.DB(C.DB_PATH)
    di = C.DecompIndex()

    rows = []

    def add(mechanism, subject, claim, path, conf, note=''):
        rows.append({
            'mechanism': mechanism, 'subject': subject, 'claim': claim,
            'source_path': path, 'note': note, 'confidence': conf,
        })

    # --- 1. normal level travel -----------------------------------------
    for cls in ('TravelInv', 'PawnTravelInv', 'PickupTravelInv',
                'WeaponTravelInv', 'PowerupTravelInv', 'TriggerTravelInv',
                'DoorTravelInv', 'WindowTravelInv', 'RobbedInv'):
        ids = db.ids_by_name(cls)
        pkg = db.pkg_of(ids[0]) if ids else ''
        decl = C.declared_source_path(pkg, cls)
        txt = C.read_text(decl) if decl else ''
        vars_ = C.var_declarations(txt)
        fields = ', '.join(sorted(vars_)) or 'none declared in the stub header'
        add('LEVEL_TRAVEL', cls,
            f'a TravelInv subclass carrying cross-level state ({fields})',
            os.path.relpath(decl, C.ROOT) if decl else '', C.CONFIRMED,
            'TravelInv extends Inventory, so these travel as inventory items')

    add('LEVEL_TRAVEL', 'Inventory.TravelPreAccept',
        'gives the item back to its owner pawn before the level changes',
        'decompiled_functions/postal2__Engine__892b95e71d76/Inventory/TravelPreAccept.uc',
        C.CONFIRMED, 'super.TravelPreAccept(); GiveTo(Pawn(Owner));')
    add('LEVEL_TRAVEL', 'Inventory.TravelPostAccept',
        're-runs PickupFunction after the level change, restoring use state',
        'decompiled_functions/postal2__Engine__892b95e71d76/Inventory/TravelPostAccept.uc',
        C.CONFIRMED, 'super.TravelPostAccept(); PickupFunction(Pawn(Owner));')
    add('LEVEL_TRAVEL', 'OwnedInv.TravelPostAccept',
        're-resolves LegalOwner by LegalOwnerTag after travel, so ownership '
        'survives an actor being recreated in the new level',
        'decompiled_functions/Postal2Game/OwnedInv/TravelPostAccept.uc',
        C.CONFIRMED,
        'UseTagToNearestActor(LegalOwnerTag, CheckA, 1.0,, true); '
        'LegalOwner = P2Pawn(CheckA);')
    add('LEVEL_TRAVEL', 'P2PowerupInv.Amount',
        'the balance field is declared `var travel`, so quantity and money '
        'survive level travel', 'P2PowerupInv declaration (reference tree)',
        C.CONFIRMED, 'var travel float Amount;')
    add('LEVEL_TRAVEL', 'P2PowerupInv.Tainted',
        '`var travel int Tainted` persists food/drink contamination across '
        'levels', 'P2PowerupInv declaration (reference tree)', C.CONFIRMED,
        'var travel int Tainted;')
    add('LEVEL_TRAVEL', 'P2PowerupInv.UseForErrands',
        '`var travel int UseForErrands` persists the errand flag across levels',
        'P2PowerupInv declaration (reference tree)', C.CONFIRMED,
        'var travel int UseForErrands;')
    add('LEVEL_TRAVEL', 'RobbedInv stolen records',
        'stolen-item records are held on a TravelInv, so theft persists across '
        'levels', 'decompiled_functions/Postal2Game/RobbedInv/StealThisItem.uc',
        C.CONFIRMED, 'RobbedInv extends TravelInv')

    # --- 2. day progression ---------------------------------------------
    p = di.find(None, 'P2GameInfoSingle', 'SetDay')
    body = C.body_without_header(C.read_text(p)) if p else ''
    facts = []
    if re.search(r'DebugEnabled', body):
        facts.append('gated_on_DebugEnabled')
    if re.search(r'StartDayURL|StartNextDayURL|FinishedDayURL|JailURL', body):
        facts.append('selects_day_url')
    if re.search(r'SendPlayerTo', body):
        facts.append('calls_SendPlayerTo')
    if re.search(r'DeleteInventory', body):
        facts.append('wipes_inventory_on_backward_day')
    if re.search(r'TakeInventoryFromPlayer', body):
        facts.append('calls_TakeInventoryFromPlayer')
    if re.search(r'AddInStartingInventory', body):
        facts.append('calls_AddInStartingInventory')

    # SetDay is a CHEAT entry point, not the normal day-advance path. Its first
    # guard returns unless the player has debug enabled, so the inventory wipe
    # below it is reachable only through that cheat path.
    add('DAY_PROGRESSION', 'P2GameInfoSingle.SetDay',
        'a debug/cheat entry point (returns immediately unless '
        'GetPlayer().DebugEnabled()) that selects the next day map, calls '
        'SendPlayerTo, and -- when travelling BACKWARD in days -- deletes '
        'every inventory item from the pawn',
        os.path.relpath(p, C.ROOT) if p else '', C.CONFIRMED,
        f'body flags: {", ".join(facts) or "none detected"}')

    add('DAY_PROGRESSION', 'GameState as Inventory',
        'the game state is itself an Inventory subclass, which is why day and '
        'level state can travel with the player',
        'Phase2D class table (GameState < FPSGameState < Inventory)',
        C.CONFIRMED,
        'see 01_inventory_class_inventory.csv category GAMESTATE_INVENTORY')

    add('DAY_PROGRESSION', 'day inventory transfer',
        'each Day entry exposes TakeInventoryFromPlayer and '
        'AddInStartingInventory, so a day boundary can both remove the '
        "player's current inventory and grant that day's starting inventory",
        os.path.relpath(p, C.ROOT) if p else '', C.CONFIRMED,
        'Days[i].TakeInventoryFromPlayer(...); '
        'Days[i].AddInStartingInventory(...)')

    add('DAY_PROGRESSION', 'money across day change',
        'money is a P2PowerupInv, so it is subject to the same day-boundary '
        'inventory transfer as any other carried item; no separate money reset '
        'was found', 'decompiled_functions/Postal2Game/P2GameInfoSingle/SetDay.uc',
        C.CORROBORATED,
        'inferred from MoneyInv being an inventory item plus the observed '
        'TakeInventoryFromPlayer call; the exact set of items removed is not '
        'proven here')

    # --- 3. death / respawn ---------------------------------------------
    for cls, fn in (('Pawn', 'Died'), ('P2Pawn', 'Died')):
        p2 = di.find(None, cls, fn)
        if not p2:
            continue
        b = C.body_without_header(C.read_text(p2))
        drops = bool(re.search(r'DropFrom|DropInventory|SpawnCopy', b))
        add('DEATH_RESPAWN', f'{cls}.{fn}',
            ('drops inventory on death' if drops else
             'no inventory drop detected in this body'),
            os.path.relpath(p2, C.ROOT), C.CONFIRMED if drops else C.UNKNOWN,
            'searched for DropFrom / DropInventory / SpawnCopy')

    add('DEATH_RESPAWN', 'money on death',
        'no evidence found that the money balance is lost or dropped on death '
        'in the analysed bodies', '', C.UNKNOWN,
        'recorded as unresolved rather than assumed either way')

    # --- 4. save / load --------------------------------------------------
    add('SAVE_LOAD', 'inventory serialisation',
        'inventory actors serialise as normal actors; `var travel` fields are '
        'the only inventory-specific persistence marker found', '', C.INFERRED,
        'no dedicated save/load handler for inventory was located in the '
        'decompiled bodies; absence is recorded, not asserted')

    add('SAVE_LOAD', 'MoneyInv balance in saves',
        'the balance is a plain `var travel float` on a normal actor, so it '
        'serialises with the actor', '', C.INFERRED,
        'no separate save field exists; inferred from the declaration')

    # --- exclusions ------------------------------------------------------
    add('EXCLUDED', 'cheat / console path',
        'no cheat-granted inventory path was analysed in this phase',
        '', C.UNKNOWN, 'out of scope for the evidence gathered here')
    add('EXCLUDED', 'multiplayer replication',
        'replication paths exist (ClientInventoryAdded/Deleted) but were not '
        'analysed in depth', 'decompiled_functions/Postal2Game/P2Pawn/AddInventory.uc',
        C.UNKNOWN, 'noted so the absence of replication findings is explicit')

    C.write_csv('10_travel_save_integration.csv',
                ['mechanism', 'subject', 'claim', 'source_path', 'note',
                 'confidence'],
                [[r['mechanism'], r['subject'], r['claim'], r['source_path'],
                  r['note'], r['confidence']] for r in rows])

    from collections import Counter
    print(f'    rows: {len(rows)}  mechanisms: '
          f'{dict(Counter(r["mechanism"] for r in rows))}')
    db.close()


if __name__ == '__main__':
    main()
