#!/usr/bin/env python3
"""Phase 2G step 7: ATM, theft and robbery.

Two things must be kept apart here, because conflating them is the easiest way
to invent a mechanic that does not exist:

  * `ATMTrigger` is a TRIGGER. Its Touch and TakeDamage bodies fire events and
    spawn a danger marker. They do not read, write or transfer money. There is
    no withdrawal, no deposit and no balance check anywhere in its two bodies.
  * `RobbedInv` is a TRAVEL-PERSISTENT container that stores stolen weapons and
    powerups as (class, amount) records. It is not a wallet.

Anything about ATM withdrawal/deposit behaviour is recorded as UNSUPPORTED, not
as a guess.

Outputs: 09_atm_theft.csv
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C

# Evidence probes: patterns that WOULD indicate money movement.
MONEY_MOVEMENT = re.compile(
    r'MoneyInv|ReduceAmount|AddAmount|AmountTaken|MoneySpent|Balance|Deposit|'
    r'Withdraw|Price|Cash\b', re.I)


def body_facts(path):
    if not path:
        return '', [], ''
    txt = C.read_text(path)
    body = C.body_without_header(txt)
    ls, le = C.source_lines(txt)
    flags = []
    if re.search(r'TriggerEvent', body):
        flags.append('fires_TriggerEvent')
    if re.search(r'__NFUN_278__\(DangerMarker', body):
        flags.append('spawns_DangerMarker')
    if re.search(r'bTriggerOnceOnly', body):
        flags.append('honours_bTriggerOnceOnly')
    if re.search(r'ReTriggerDelay', body):
        flags.append('honours_ReTriggerDelay')
    if re.search(r'ClientMessage', body):
        flags.append('sends_ClientMessage')
    if re.search(r'GoalList', body):
        flags.append('clears_ai_GoalList_entry')
    if MONEY_MOVEMENT.search(body):
        flags.append('TOUCHES_MONEY')
    return os.path.relpath(path, C.ROOT), flags, f'{ls}-{le}'


def main():
    db = C.DB(C.DB_PATH)
    di = C.DecompIndex()

    rows = []

    def add(area, subject, claim, evidence_path, line_range, flags, conf,
            note=''):
        rows.append({
            'area': area, 'subject': subject, 'claim': claim,
            'source_path': evidence_path, 'line_range': line_range,
            'behaviour_flags': ';'.join(flags), 'note': note,
            'confidence': conf,
        })

    # --- ATMTrigger ------------------------------------------------------
    for cid in db.ids_by_name('ATMTrigger'):
        pkg_id = db.cls_pkg.get(cid)
        for fn in ('Touch', 'TakeDamage'):
            p = di.find(pkg_id, 'ATMTrigger', fn)
            path, flags, lr = body_facts(p)
            has_money = 'TOUCHES_MONEY' in flags
            add('ATM', f'ATMTrigger.{fn}',
                ('body moves money' if has_money else
                 'body does NOT read, write or transfer money; it fires the '
                 'trigger event and (TakeDamage) spawns a danger marker'),
                path, lr, flags, C.CONFIRMED,
                'searched for MoneyInv/ReduceAmount/AddAmount/AmountTaken/'
                'MoneySpent/Balance/Deposit/Withdraw/Price/Cash in the body')

    add('ATM', 'ATMTrigger inheritance',
        'extends TriggerSuper; a general trigger with a breakable marker, not a '
        'banking device', 'decompiled/Postal2Game/ATMTrigger.uc', '', [],
        C.CONFIRMED,
        'defaultproperties: DangerMarker=PropBreakMarker, bTriggerOnceOnly=true')
    add('ATM', 'withdrawal / deposit',
        'UNSUPPORTED: no withdrawal or deposit implementation exists in any '
        'analysed body. No such mechanic is claimed.', '', '', [], C.UNKNOWN,
        'absence of evidence recorded explicitly; not asserted as impossible')
    add('ATM', 'balance check at ATM',
        'UNSUPPORTED: ATMTrigger performs no balance read', '', '', [],
        C.UNKNOWN, 'no MoneyInv reference in either body')

    # --- RobbedInv -------------------------------------------------------
    for fn in ('StealThisItem', 'ReturnThisItem'):
        p = di.find(None, 'RobbedInv', fn)
        path, flags, lr = body_facts(p)
        txt = C.read_text(p) if p else ''
        body = C.body_without_header(txt)
        extra = []
        if 'StolenPowerups' in body:
            extra.append('writes_StolenPowerups')
        if 'StolenWeapons' in body:
            extra.append('writes_StolenWeapons')
        if 'DeleteInventory' in body:
            extra.append('removes_from_owner')
        if 'bCannotBeStolen' in body:
            extra.append('honours_bCannotBeStolen')
        add('THEFT', f'RobbedInv.{fn}',
            ('records stolen items as (class, amount) pairs and removes them '
             'from the owner' if fn == 'StealThisItem' else
             'returns a recorded amount and deletes the record, or -1 if absent'),
            path, lr, flags + extra, C.CONFIRMED,
            'RobbedInv extends TravelInv, so the stolen-item records travel '
            'with the player across levels')

    add('THEFT', 'RobbedInv inheritance',
        'extends TravelInv, not MoneyInv: it is a persistent record of stolen '
        'items, not a wallet', 'decompiled/Postal2Game/RobbedInv.uc', '', [],
        C.CONFIRMED, 'class RobbedInv extends TravelInv;')
    add('THEFT', 'stealable weapon rule',
        'a weapon is stealable only when bCannotBeStolen is false; its ammo '
        'is zeroed and detached before the weapon is detached',
        'decompiled_functions/Postal2Game/RobbedInv/StealThisItem.uc', '',
        ['honours_bCannotBeStolen'], C.CONFIRMED,
        'AmmoType.AmmoAmount = 0; AmmoType.DetachFromPawn; DeleteInventory')
    add('THEFT', 'stealable powerup rule',
        'a powerup is stealable only when bCannotBeStolen is false; its '
        'Amount is copied into the record',
        'decompiled_functions/Postal2Game/RobbedInv/StealThisItem.uc', '',
        ['honours_bCannotBeStolen'], C.CONFIRMED,
        'StolenPowerups[0].Amount = P2PowerupInv(StealMe).Amount')

    # --- MoneyMarker -----------------------------------------------------
    add('THEFT', 'MoneyMarker',
        'a DesiredThingMarker with bRunToDesire=true; it makes an AI run to a '
        'desired thing. It holds no money.', 'decompiled/Postal2Game/MoneyMarker.uc',
        '', [], C.CONFIRMED,
        'class MoneyMarker extends DesiredThingMarker; bRunToDesire=true')

    # --- law response ----------------------------------------------------
    p = 'decompiled_functions/postal2__AIPack__e6594bec78de/PoliceController/PrepareToArrestHim__AcceptItem.uc'
    if os.path.exists(os.path.join(C.ROOT, p)):
        add('THEFT', 'PoliceController.PrepareToArrestHim',
            'police acceptance path sets AmountTaken=FullAmount; it is an '
            'arrest/bribe path, not a purchase', p, '', ['sets_AmountTaken'],
            C.CONFIRMED,
            'separate from CashierController.AcceptItem; do not merge the two')

    C.write_csv('09_atm_theft.csv',
                ['area', 'subject', 'claim', 'source_path', 'line_range',
                 'behaviour_flags', 'note', 'confidence'],
                [[r['area'], r['subject'], r['claim'], r['source_path'],
                  r['line_range'], r['behaviour_flags'], r['note'],
                  r['confidence']] for r in rows])

    from collections import Counter
    print(f'    rows: {len(rows)}  areas: {dict(Counter(r["area"] for r in rows))}')
    print(f'    money-touching ATM bodies: '
          f'{sum(1 for r in rows if "TOUCHES_MONEY" in r["behaviour_flags"])}')
    db.close()


if __name__ == '__main__':
    main()
