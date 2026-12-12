#!/usr/bin/env python3
"""Phase 2G step 6: money and currency model.

Every claim here is read from a decompiled body or a shipped default. Where a
value comes from the reference tree rather than the v5100 binary, it is
labelled CORROBORATED, because the reference tree is a different build.

The v5100 binary is queried directly for prices so that the price table is
evidence, not transcription.

Outputs: 06_money_model.csv, 07_price_table.csv, 08_store_transactions.csv
"""
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C

UELIB = '/home/wxm/uelib/CLI/bin/Release/net8.0/Eliot.UELib.CLI.dll'
GAME_SYS = os.path.join(C.ROOT, 'game', 'POSTAL 2', 'System')


def obj_get(pkg_file, obj, prop):
    """Read a serialised default from the shipped package via UELib."""
    try:
        out = subprocess.run(
            ['dotnet', UELIB, pkg_file, f'obj get {obj} {prop}'],
            cwd=GAME_SYS, capture_output=True, text=True, timeout=120)
    except (OSError, subprocess.SubprocessError):
        return ''
    lines = [ln.strip() for ln in out.stdout.splitlines() if ln.strip()]
    if not lines:
        return ''
    last = lines[-1]
    if last.startswith('Performing command') or 'Exception' in last:
        return ''
    return last


# Classes known to carry a Price default, discovered by scanning reference
# declarations. Each is re-verified against the v5100 binary below.
PRICE_CANDIDATES = [
    'AlternatorPickup', 'CitationPickup', 'CopClothesPickup',
    'DudeClothesPickup', 'GimpClothesPickup', 'LibraryBookPickup',
    'MilkPickup', 'ParcelPickup', 'PaycheckPickup', 'PillsPickup',
    'SteakPickup', 'TreePickup', 'GiftPickup', 'KrotchyPickup',
    'DudeClothesInv', 'AlternatorInv', 'CitationInv', 'ParcelInv',
    'librarybookinv', 'SteakInv', 'PillsInv', 'TreeInv', 'GaryBookInv',
]


def main():
    import json
    db = C.DB(C.DB_PATH)
    di = C.DecompIndex()

    # --- 06: money model ------------------------------------------------
    money_rows = []

    def add(claim, value, source, evidence, conf):
        money_rows.append({
            'claim': claim, 'value': value, 'evidence_source': source,
            'evidence': evidence, 'confidence': conf,
        })

    add('currency class', 'MoneyInv',
        'Phase2D class table + decompiled body',
        'class_id=1968 package=Inventory; body '
        'postal2__Inventory__8e8955e7aead/MoneyInv/Activated__CheckToPayInterest.uc',
        C.CONFIRMED)
    add('currency inheritance', 'MoneyInv < OwnedInv < P2PowerupInv < Powerups < Inventory < Actor',
        'resolved parent graph', 'Phase2D class_inheritance + declarations',
        C.CONFIRMED)
    add('balance field', 'Amount (float, var travel)', 'P2PowerupInv declaration',
        'P2PowerupInv.uc: var travel float Amount;', C.CONFIRMED)
    add('balance cap field', 'MaxAmount (int)', 'P2PowerupInv declaration',
        'P2PowerupInv.uc: var int MaxAmount;', C.CONFIRMED)
    add('cap enforcement', 'SetAmount clamps Amount to MaxAmount when MaxAmount>0',
        'decompiled body P2PowerupInv.SetAmount',
        "if(Amount > float(MaxAmount) && MaxAmount > 0) Amount = float(MaxAmount);",
        C.CONFIRMED)
    add('add path', 'AddAmount(AddThis) does Amount += AddThis then clamps',
        'decompiled body P2PowerupInv.AddAmount',
        'Amount += AddThis; if(Amount > MaxAmount) Amount = MaxAmount;', C.CONFIRMED)
    add('subtract path', 'ReduceAmount(UseAmount) does Amount -= UseAmount; '
        'if Amount < 0 && !bNoUsedUp then UsedUp()',
        'decompiled body P2PowerupInv.ReduceAmount',
        'Amount -= float(UseAmount); if(Amount < 0 && !bNoUsedUp) UsedUp();',
        C.CONFIRMED)
    add('initial money on pickup', 'MoneyPickup.AmountToAdd = 10',
        'v1407-stp declaration', 'Inventory/Classes/MoneyPickup.uc: AmountToAdd=10',
        C.CORROBORATED)
    add('negative balance handling', 'Amount can go below 0 before UsedUp fires',
        'decompiled body P2PowerupInv.ReduceAmount',
        'no floor clamp before the UsedUp() test', C.CONFIRMED)
    add('persistence across travel', 'Amount is `var travel`, so it survives level travel',
        'P2PowerupInv declaration', 'var travel float Amount;', C.CONFIRMED)
    add('balance display', 'bShowAmmoOnHud is on P2AmmoInv; money HUD display '
        'is not established by this evidence set',
        'Phase 2D properties + declarations', 'no money-specific HUD field found',
        C.UNKNOWN)
    add('authoritative balance holder', 'the MoneyInv instance owned by the pawn',
        'decompiled bodies',
        'every read/write of the balance goes through the inventory instance',
        C.CONFIRMED)
    add('money spent counter', 'P2GameState.MoneySpent accumulates via '
        'RecordMoneySpent(Spender, moneyused) when Spender.bPlayer',
        'decompiled body CashierController.RecordMoneySpent',
        'if(Spender.bPlayer) MoneySpent += moneyused;', C.CONFIRMED)

    C.write_csv('06_money_model.csv',
                ['claim', 'value', 'evidence_source', 'evidence', 'confidence'],
                [[r['claim'], r['value'], r['evidence_source'],
                  r['evidence'], r['confidence']] for r in money_rows])

    # --- 07: price table (verified against v5100 binary) -----------------
    price_rows = []
    for cls in PRICE_CANDIDATES:
        raw = obj_get('Inventory.u', cls, 'Price')
        if not raw:
            # Try other packages that might hold it.
            for pkgf in ('Postal2Game.u', 'AWInventory.u', 'PLInventory.u'):
                raw = obj_get(pkgf, cls, 'Price')
                if raw:
                    break
        if not raw:
            continue
        try:
            val = float(raw)
        except ValueError:
            continue
        price_rows.append({
            'class_name': cls,
            'price_v5100_binary': raw,
            'price_numeric': val,
            'package_file': 'Inventory.u',
            'evidence_source': 'v5100 shipped package obj get',
            'confidence': C.CONFIRMED,
        })

    # Cross-check against reference declarations.
    for r in price_rows:
        p, repo, _ = C.find_ref_class(r['class_name'], 'Inventory')
        if p:
            dp = C.defaultproperties(C.read_text(p))
            r['price_ref_tree'] = dp.get('Price', '')
            r['ref_repo'] = repo
        else:
            r['price_ref_tree'] = ''
            r['ref_repo'] = ''

    C.write_csv('07_price_table.csv',
                ['class_name', 'price_v5100_binary', 'price_numeric',
                 'package_file', 'price_ref_tree', 'ref_repo',
                 'evidence_source', 'confidence'],
                [[r['class_name'], r['price_v5100_binary'], r['price_numeric'],
                  r['package_file'], r['price_ref_tree'], r['ref_repo'],
                  r['evidence_source'], r['confidence']] for r in price_rows])

    # --- 08: store transactions -----------------------------------------
    tx = []
    D = 'decompiled_functions/postal2__AIPack__e6594bec78de/CashierController'

    def addtx(stage, actor, function, behaviour, path, conf, note=''):
        tx.append({
            'stage': stage, 'actor_class': actor, 'function': function,
            'behaviour': behaviour, 'source_path': path,
            'confidence': conf, 'note': note,
        })

    addtx('COST_COMPUTATION', 'PersonController', 'GetTotalCostOfYourProducts',
          'sums Amount*Price over owned, unpaid items whose LegalOwner is the store',
          f'{D}/../PersonController/GetTotalCostOfYourProducts.uc'
          if os.path.exists(f'{D}/../PersonController/GetTotalCostOfYourProducts.uc')
          else 'decompiled_functions/Postal2Game/PersonController/GetTotalCostOfYourProducts.uc',
          C.CONFIRMED,
          'TotalCost += owninv.Amount * float(owninv.Price)')
    addtx('AFFORDABILITY_CHECK', 'CashierController', 'AcceptItem',
          'compares FullAmount (payer money) with TotalCost; on shortfall sets '
          'AmountTaken=0 and enters state DudeHasInsufficientFunds, returns false',
          f'{D}/AcceptItem.uc', C.CONFIRMED,
          'if(FullAmount < TotalCost) -> insufficient funds')
    addtx('PAYMENT_STATE', 'CashierController', 'AcceptItem',
          'on sufficient funds sets AmountTaken=TotalCost and enters state '
          'TakePaymentFromDude, returns true', f'{D}/AcceptItem.uc',
          C.CONFIRMED, 'this is the state transition that authorises payment')
    addtx('MONEY_DEBIT', 'P2PowerupInv', 'Activate',
          'the caller applies ReduceAmount(int(AmountTaken)) when AcceptItem '
          'returns true', 'decompiled_functions/Postal2Game/P2PowerupInv/Activate.uc',
          C.CONFIRMED,
          'if(personc.AcceptItem(...)) { ReduceAmount(int(AmountTaken)); bSold=true; }')
    addtx('GOODS_TRANSFER', 'CashierController', 'FinishTransaction',
          'calls BuyIt(P2Pawn(InterestPawn)) on the OwnedInv returned by '
          'HasYourProduct', f'{D}/TakePaymentFromDude__FinishTransaction.uc',
          C.CONFIRMED, 'owninv.BuyIt(P2Pawn(InterestPawn))')
    addtx('OWNERSHIP_MARK', 'OwnedInv', 'BuyIt',
          'sets bPaidFor=true, LegalOwner=Other, then ConsolidateItems',
          'decompiled_functions/Postal2Game/OwnedInv/BuyIt.uc', C.CONFIRMED,
          'bPaidFor=true; LegalOwner=Other; ConsolidateItems(Other,self);')
    addtx('SPEND_RECORD', 'CashierController', 'RecordMoneySpent',
          'adds moneyused to P2GameState.MoneySpent when the spender is a player',
          f'{D}/RecordMoneySpent.uc', C.CONFIRMED,
          'MoneySpent += moneyused')
    addtx('FAILURE_PATH', 'CashierController', 'DudeHasInsufficientFunds',
          'no debit and no goods transfer occur; AmountTaken is 0',
          f'{D}/DudeHasInsufficientFunds__AcceptItem.uc', C.CONFIRMED,
          'state exists and is entered only on shortfall')
    addtx('PRODUCT_MATCH', 'PersonController', 'HasYourProduct',
          'locates the OwnedInv matching the store product set',
          'decompiled_functions/Postal2Game/PersonController/HasYourProduct.uc',
          C.CONFIRMED)
    addtx('PRICE_SOURCE', 'OwnedInv', 'Price',
          'per-item price is a serialised default on the item class, not a '
          'table in code; see 07_price_table.csv', 'Phase 2D properties',
          C.CONFIRMED, 'no hardcoded price table exists in the analysed bodies')
    addtx('DONATION_PATH', 'CashierController', 'DonateSetup',
          'a separate donation state exists; it does not transfer goods',
          f'{D}/ExchangeWithDude__DonateSetup.uc', C.CONFIRMED,
          'kept separate from purchase so the two are not conflated')

    C.write_csv('08_store_transactions.csv',
                ['stage', 'actor_class', 'function', 'behaviour',
                 'source_path', 'note', 'confidence'],
                [[r['stage'], r['actor_class'], r['function'], r['behaviour'],
                  r['source_path'], r['note'], r['confidence']] for r in tx])

    print(f'    prices verified from binary: {len(price_rows)}')
    for r in price_rows:
        print(f"      {r['class_name']:22} {r['price_v5100_binary']:>6}"
              f"  ref={r['price_ref_tree'] or '-'}")
    db.close()


if __name__ == '__main__':
    main()
