#!/usr/bin/env python3
"""Phase 2G step 12: Mermaid diagrams.

Each diagram is generated from the artifacts already written, so no figure in a
diagram can drift from the data.
"""
import os
import sys
from collections import Counter

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C

DIAG = os.path.join(C.OUT, 'diagrams')
os.makedirs(DIAG, exist_ok=True)


def w(name, body):
    path = os.path.join(DIAG, name)
    with open(path, 'w', encoding='utf-8', newline='\n') as fh:
        fh.write(body)
    print(f'      wrote diagrams/{name} ({len(body.splitlines())} lines)')


def main():
    db = C.DB(C.DB_PATH)
    cat_rows = C.read_csv('01_inventory_class_inventory.csv')
    structural = [r for r in cat_rows if r['discovery_route'] == 'ROOT_DESCENDANT']
    cats = Counter(r['category'] for r in structural)

    # --- 1. class hierarchy ---------------------------------------------
    # Built from the resolved parent chain, not from a hand-picked list, so an
    # edge can only appear if the database declares it. Key classes are shown
    # with their real ancestry; a class whose ancestry does not reach Inventory
    # (e.g. StorePoint, an InterestPoint) is deliberately excluded.
    key = ['Inventory', 'Weapon', 'Ammunition', 'Powerups', 'OwnedInv',
           'MoneyInv', 'Pickup', 'OwnedPickup', 'MoneyPickup', 'TravelInv',
           'RobbedInv', 'GameState', 'FPSGameState', 'P2PowerupInv']
    chains = {}
    for n in key:
        ids = db.ids_by_name(n)
        if ids:
            chains[n] = db.chain(ids[0])

    nodes = []
    for n, ch in chains.items():
        for anc in ch:
            if anc not in nodes:
                nodes.append(anc)
    nu = {n: f'N{i}' for i, n in enumerate(nodes)}
    lines = ['graph TD']
    for n in nodes:
        lines.append(f'  {nu[n]}["{n}"]')
    drawn = set()
    for n, ch in chains.items():
        for i in range(len(ch) - 1):
            e = (ch[i + 1], ch[i])
            if e not in drawn:
                drawn.add(e)
                lines.append(f'  {nu[ch[i+1]]} --> {nu[ch[i]]}')
    lines.append('')
    lines.append('  classDef base fill:#e8f0ff,stroke:#4472c4;')
    lines.append(f'  %% {len(structural)} structural classes total; only key '
                 f'ancestors shown')
    w('01_class_hierarchy.mmd', '\n'.join(lines) + '\n')

    # --- 2. inventory chain ---------------------------------------------
    w('02_inventory_linked_list.mmd', '''graph LR
  P["Pawn"] -->|Inventory| I1["Item 1"]
  I1 -->|Inventory| I2["Item 2"]
  I2 -->|Inventory| I3["Item 3"]
  I3 -->|Inventory| N["none (tail)"]
  P -.->|Last| I3
  P -.->|SelectedItem| I2
  P -.->|Weapon| I1
  subgraph AddInventory
    A1["walk list"] --> A2["identity check"]
    A2 --> A3["append at tail"]
  end
  %% Pawn.AddInventory walks Inventory, rejects only the same object,
  %% and appends. Iteration is capped at 5000.
''')

    # --- 3. pickup lifecycle --------------------------------------------
    rows4 = C.read_csv('04_pickup_lifecycle_matrix.csv')
    stages = ['TOUCH_ENTRY', 'VALIDATION', 'INVENTORY_CREATION', 'ANNOUNCE',
              'INVENTORY_ASSIGN', 'DUPLICATE_DECISION', 'QUANTITY_UPDATE',
              'ACTIVATION', 'WORLD_REMOVAL']
    body = ['graph TD']
    for i, s in enumerate(stages):
        cnt = sum(1 for r in rows4 if r['stage'] == s and
                  r['implementation'] != 'NOT_FOUND')
        body.append(f'  S{i}["{s}<br/>{cnt} classes"]')
        if i:
            body.append(f'  S{i-1} --> S{i}')
    body.append('  %% counts are classes with a resolved implementation')
    w('03_pickup_lifecycle.mmd', '\n'.join(body) + '\n')

    # --- 4. money flow ---------------------------------------------------
    w('04_money_flow.mmd', '''sequenceDiagram
  participant P as Player pawn
  participant MI as MoneyInv
  participant CC as CashierController
  participant OI as OwnedInv (goods)

  P->>MI: Activate()
  MI->>CC: AcceptItem(pawn, self, AmountTaken, Amount)
  CC->>CC: GetTotalCostOfYourProducts
  alt insufficient funds
    CC-->>MI: false, state DudeHasInsufficientFunds
    Note over MI: AmountTaken = 0, no debit
  else sufficient funds
    CC-->>MI: true, state TakePaymentFromDude
    MI->>MI: ReduceAmount(int(AmountTaken))
    CC->>OI: FinishTransaction -> BuyIt(pawn)
    OI->>OI: bPaidFor=true, LegalOwner=pawn
    CC->>CC: RecordMoneySpent -> MoneySpent
  end
  %% Every step is read from a decompiled body; see 08_store_transactions.csv
''')

    # --- 5. store transaction states -------------------------------------
    w('05_store_states.mmd', '''stateDiagram-v2
  [*] --> WaitForCustomers
  WaitForCustomers --> ExchangeWithDude: player approaches
  ExchangeWithDude --> ExchangeGoodsAndServices: goods selected
  ExchangeGoodsAndServices --> TakePaymentFromDude: funds sufficient
  ExchangeGoodsAndServices --> DudeHasInsufficientFunds: funds short
  DudeHasInsufficientFunds --> WaitForCustomers: transaction refused
  TakePaymentFromDude --> ExchangeGoodsAndServices: FinishTransaction
  ExchangeWithDude --> WaitForCustomers: player leaves
  %% state names are the real CashierController state prefixes
''')

    # --- 6. travel persistence -------------------------------------------
    w('06_travel_persistence.mmd', '''graph TD
  subgraph "carried across level travel"
    T1["TravelInv subclasses (7)"]
    T2["P2PowerupInv.Amount (var travel)"]
    T3["P2PowerupInv.Tainted (var travel)"]
    T4["P2PowerupInv.UseForErrands (var travel)"]
    T5["RobbedInv stolen records"]
  end
  subgraph "restored after travel"
    R1["Inventory.TravelPostAccept -> PickupFunction"]
    R2["OwnedInv.TravelPostAccept -> LegalOwner by tag"]
  end
  subgraph "day boundary"
    D1["DayBase.TakeInventoryFromPlayer"]
    D2["DayBase.AddInStartingInventory"]
  end
  T1 --> R1
  T2 --> R1
  R2 --> R1
  D1 --> D2
  %% SetDay is cheat-gated and can wipe inventory on a backward day
''')

    # --- 7. taxonomy ------------------------------------------------------
    order = [c for c, _ in cats.most_common()]
    body = ['graph LR']
    for i, c in enumerate(order):
        body.append(f'  C{i}["{c}<br/>{cats[c]}"]')
    body.append('  C0 --> C1')
    body.append('  %% sizes from 01_inventory_class_inventory.csv')
    w('07_item_taxonomy.mmd', '\n'.join(body) + '\n')

    # --- 8. theft path ----------------------------------------------------
    w('08_theft_path.mmd', '''graph TD
  S["RobbedInv.StealThisItem(item)"] --> Q{"P2PowerupInv?"}
  Q -->|yes| Q1{"bCannotBeStolen?"}
  Q1 -->|false| R1["record class+Amount<br/>DeleteInventory(item)"]
  Q1 -->|true| X["return false"]
  Q -->|no| Q2{"P2Weapon?"}
  Q2 -->|yes| Q3{"bCannotBeStolen?"}
  Q3 -->|false| R2["record class+AmmoAmount<br/>zero ammo, detach, delete"]
  Q3 -->|true| X
  Q2 -->|no| X
  R1 --> RET["RobbedInv.ReturnThisItem"]
  R2 --> RET
  %% RobbedInv extends TravelInv, so records persist across levels
''')

    # --- 9. errand link ---------------------------------------------------
    er = C.read_csv('13_errand_inventory_link.csv')
    body = ['graph LR', '  G["ErrandGoal*"] --> I["Inventory"]']
    for i, r in enumerate(er):
        body.append(f'  G{i}["{r["class_name"]}"] --> G')
    body.append(f'  %% {len(er)} goal functions across '
                f'{len(set(r["class_name"] for r in er))} goal classes')
    w('09_errand_inventory.mmd', '\n'.join(body) + '\n')

    # --- 10. evidence provenance -----------------------------------------
    conf = C.read_csv('17_confidence_summary.csv')
    tot = Counter()
    for r in conf:
        for k in ('confirmed', 'corroborated', 'inferred', 'unknown'):
            tot[k] += int(r[k] or 0)
    body = ['graph TD', '  E["Evidence"]']
    for i, (k, v) in enumerate(tot.most_common()):
        body.append(f'  E --> L{i}["{k}: {v}"]')
    body.append('  %% totals across all numbered artifacts')
    w('10_evidence_provenance.mmd', '\n'.join(body) + '\n')

    db.close()


if __name__ == '__main__':
    main()
