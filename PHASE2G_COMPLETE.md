# PHASE 2G COMPLETE — Inventory & Economy

POSTAL 2 v5100 · evidence-based reverse-engineering study · **research only**

Date completed: 2026-11-22
Output root: `analysis/phase2g/inventory_economy/`

---

## Status

| Item | Result |
|---|---|
| Numbered artifacts | **23** CSV (`00`–`23`, no gaps) |
| Mermaid diagrams | **10** |
| Final report | `inventory_economy_final_report.md` — **19 sections** |
| Validation checks | **17/17 PASS** |
| Read-only inputs verified unchanged | **22,798 / 22,798** |
| Prior-phase artifacts modified | **none** |
| Phase 3 started | **no** |

---

## What was established

### Architecture
- Inventory is **one singly-linked list per pawn** (`Pawn.Inventory` → item →
  item), with object-identity duplicate rejection and a 5000-node loop cap.
- `P2Pawn.AddInventory` adds class-aware consolidation, destroys duplicate
  `Ammunition`, and dispatches the `AddedToPawnInv` hooks.
- **Only powerups and money stack.** Weapons are always separate actors.
- Quantity is `float Amount` capped by `int MaxAmount`; the subtract path
  **has no zero floor** — it can go negative before `UsedUp` fires.

### Economy
- **Money is an inventory item, not a wallet**: `MoneyInv < OwnedInv <
  P2PowerupInv < Powerups < Inventory`. Balance = inherited
  `var travel float Amount`.
- **Prices are serialised class defaults**, 16 verified directly from the
  shipped v5100 `Inventory.u`.
- Payment is a **cashier controller state machine**; `AcceptItem` authorises and
  the **caller** applies `ReduceAmount`.

### Negative findings (recorded, not omitted)
- **ATM withdrawal/deposit is UNSUPPORTED.** `ATMTrigger` contains zero money
  references in either `Touch` or `TakeDamage`.
- **Death-time inventory handling is UNKNOWN.** No drop call confirmed.
- **Save/load is INFERRED** from `var travel`, not directly evidenced.
- **Money HUD display is UNKNOWN.**

### Travel
- 8 `TravelInv` subclasses + `RobbedInv` carry state snapshots.
- **Ownership survives travel by tag** (`LegalOwnerTag` →
  `UseTagToNearestActor`), not by pointer.
- **`GameState` is an `Inventory` subclass** — the reason state travels with the
  player.
- **`SetDay` is cheat-gated** and can wipe inventory on a backward skip; kept
  strictly separate from normal progression.

### Cross-version
- 405 classes: 103 VERIFIED_CONSERVED, 15 VERIFIED_CHANGED, 80 V5100_ONLY,
  24 AMBIGUOUS, 183 UNCOMPARABLE.
- **All 80 V5100_ONLY are coverage gaps**, not removals — their packages exist
  in neither reference tree. Each row states this.

---

## Bugs found and fixed during the phase

1. **`in_v5100` inferred from `.uc` presence.** Only `Postal2Game` was ever
   decompiled, so 122 classes were mislabelled KIZOKY_ONLY. Fixed: presence now
   comes from the Phase 2D database.
2. **Reference var types carried the edit-group prefix** (`() int` vs `int`), so
   every property comparison mismatched. Fixed with `bare_type()`.
3. **Generic type arguments differ between sources** (`class` vs
   `class<DamageType>`). Fixed: generics dropped on both sides.
4. **Decompiler formatting counted as change.** `hidecategories(...)` as a
   separate statement, missing semicolons, `''` vs `None`, trailing float zeros,
   and `/* Array type was not detected. */` placeholders produced 40 false
   "changes". Fixed: semantic declaration facts, normalised defaults, unrecovered
   values dropped → 15 real differences.
5. **Name-keyed `class_id` check** reported a false disagreement for
   `PLGameState`, which exists in two packages (274, 383). Fixed: check keyed on
   `class_id`.
6. **Report figures not traceable** (6 aggregates). Fixed by adding
   `23_derived_counts.csv`, which states the source artifact and column for each
   derived figure.

---

## Generators

`tools/phase2g/` — all 14 re-run cleanly end to end:

```
inv_common.py     g01_classes.py    g02_taxonomy.py   g03_functions.py
g04_pickup.py     g05_consumption.py g06_economy.py   g07_theft.py
g08_travel.py     g09_npc_model.py  g10_crossver.py   g11_preflight.py
g12_diagrams.py   g13_validate.py   g14_integration.py g15_derived.py
```

---

## Input integrity

- `.work/manifest_inputs.md5` — **22,798** read-only files (database,
  decompiled bodies, reference trees) hashed before finalization, re-verified
  after: **0 changed, 0 missing**.
- `.work/manifest_artifacts.md5` — **36** produced artifacts.
- `database/postal2_reverse.sqlite3` md5 `e45ab61cfe205d8266614c965fe822de` —
  unchanged.

---

## Scope discipline

- No game file, database, or prior-phase artifact was modified.
- No price, mechanic or behaviour was invented; every claim is CONFIRMED,
  CORROBORATED, INFERRED or UNKNOWN, with the source named.
- A name-pattern hit was never treated as evidence.
- Phase 3 was not started.
