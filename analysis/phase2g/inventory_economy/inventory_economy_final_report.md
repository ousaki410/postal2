# Phase 2G — Inventory & Economy: Final Report

POSTAL 2 v5100 · evidence-based reverse-engineering study · research only

| | |
|---|---|
| **Phase** | 2G — Inventory & Economy |
| **Target build** | POSTAL 2 v5100 (retail, shipped binaries) |
| **Output root** | `analysis/phase2g/inventory_economy/` |
| **Numbered artifacts** | 23 CSV (00–23, no gaps) |
| **Diagrams** | 10 Mermaid (`.mmd`) |
| **Validation** | 17 checks — see §16 |
| **Status** | Complete; research only, no implementation |

---

## 1. Scope and method

This phase answers one question: **how does POSTAL 2 v5100 model items, money,
ownership and their transfer between pawns, levels and days?**

The study is confined to read-only inspection of:

- `database/postal2_reverse.sqlite3` — the Phase 2D class/function/property database
  (2777 classes, 18965 functions, 10354 properties);
- `decompiled_functions/` — decompiled UnrealScript bodies;
- `decompiled/` — class declarations for the `Postal2Game` package;
- `game/POSTAL 2/System/*.u` — the shipped v5100 binaries;
- `ref/v1407-stp/` and `ref/v1407-kizoky/` — the two v1407 reference trees.

Nothing was written outside `analysis/phase2g/inventory_economy/` and
`tools/phase2g/`. Input hashes were recorded before finalization and re-checked
afterwards (§16).

Three methodological rules shaped every artifact:

1. **Structural discovery before name matching.** A class enters the inventory
   catalogue only by descending from a known root through a resolved parent
   edge. A bare name-token hit becomes a `LEAD_ONLY` row and is never
   classified. This produced 481 structural classes and 89 name-pattern leads,
   kept in separate columns rather than merged.
2. **Identity is `class_id`, never a bare name.** `PLGameState` exists in two
   different packages (`class_id` 274 and 383). A name-keyed analysis silently
   merges them; this phase keys on `class_id` throughout and the validation
   check for it is written the same way.
3. **Absence is recorded as absence.** Where a mechanism could not be found, the
   artifact says `UNSUPPORTED` or `UNKNOWN` with the search that was performed.
   No mechanic in this report is inferred from the existence of a related name.

---

## 2. Inventory architecture

**Inventory is a singly-linked list owned by the pawn, and it is the only item
store.** There is no parallel array, map or wallet field.

`Pawn.AddInventory` walks `Inventory` to the tail, records `Last`, and appends:

```
Last = self;
Inv = Inventory;
loop: if (Inv == NewItem) return false;      // reject by OBJECT IDENTITY
      Last = Inv; Count++;
      if (Count > 5000) break;               // hard loop cap
      Inv = Inv.Inventory;
NewItem.SetOwner(self);
NewItem.Inventory = none;
Last.Inventory = NewItem;                    // append at tail
if (Controller != none) Controller.NotifyAddInventory(NewItem);
return true;
```

Two facts follow directly, and both matter:

- **Duplicates are rejected by object identity, not by class.** Adding a second
  `MoneyInv` actor would succeed — which is exactly why the merge logic lives in
  subclasses rather than here.
- **There is a 5000-node iteration cap.** A corrupted list terminates instead of
  hanging. This is a defensive guard, not a game rule.

`P2Pawn.AddInventory` overrides the tail of that flow with class-aware
consolidation. It adds `FindInventoryType` dedupe-by-class, rejects a duplicate
`Ammunition` outright (destroying the new actor), and then dispatches
`P2Weapon.ClientInventoryAdded()`, `P2AmmoInv.AddedToPawnInv()`,
`P2Weapon.AddedToPawnInv()` and `P2PowerupInv.AddedToPawnInv()`.

`DeleteInventory` is the mirror: it clears `Weapon` and `SelectedItem`, calls
`Controller.NotifyDeleteInventory`, notifies `P2Weapon.ClientInventoryDeleted`,
and carries the same 5000 cap in `NM_Client`.

The head of the list is exposed through three convenience pointers — `Inventory`
(the list head), `Last` (the tail, for O(1) append) and `SelectedItem` /
`Weapon` (the active item). These are caches over one list, not separate
storage.

→ `diagrams/02_inventory_linked_list.mmd`, `16_evidence_ledger.csv` E02–E04

---

## 3. Class taxonomy

The catalogue contains **570 rows**: 481 structural classes discovered by
ancestry, 89 name-pattern leads, across 30 packages (21 of which contribute
structural classes). Of the 481 structural classes, **405 are gameplay** and
**76 are cosmetic**, all 481 with CONFIRMED category assignment.

| Category | Count | | Category | Count |
|---|---:|---|---|---:|
| WEAPON | 103 | | AMMUNITION_PICKUP | 14 |
| LEAD_ONLY | 83 | | POWERUP | 12 |
| ATTACHMENT | 76 | | TRAVEL_INV | 8 |
| PICKUP | 63 | | ERRAND_ITEM | 7 |
| WEAPON_PICKUP | 62 | | GAMESTATE_INVENTORY | 7 |
| AMMUNITION | 58 | | POWERUP_PICKUP | 6 |
| OWNED_ITEM | 57 | | NAME_CANDIDATE | 6 |
| ATM | 2 | | BASE_INVENTORY / CURRENCY / CURRENCY_PICKUP / ECONOMY_MARKER / SPECIAL_ITEM / STORE | 1 each |

The largest contributing packages are `Inventory` (218 rows), `PLInventory`
(82), `AWPStuff` (41), `EDStuff` (40) and `Postal2Game` (34).

**Ancestry beats name, and this is not a stylistic choice.** Name-first
matching misfiled `AxePickup` as a generic `PICKUP` and `MachineGunAmmoBox` as a
`WEAPON`. The classifier therefore applies name rules only where ancestry
cannot express the distinction (`MoneyInv`, `RobbedInv`), then walks the
ancestor chain most-specific-first.

**Attachments are correctly excluded.** `InventoryAttachment` descendants are
classified `COSMETIC` on evidence, not on assumption: the only function the
class carries, `InitFor`, sets mesh and draw scale and touches no item state.
Counting them as gameplay items would inflate the inventory model by 76 classes.

→ `01_inventory_class_inventory.csv`, `20_class_category_summary.csv`,
`diagrams/01_class_hierarchy.mmd`, `diagrams/07_item_taxonomy.mmd`

---

## 4. Pickup lifecycle

The matrix covers **395 classes across 12 stages** — 4740 rows in total. Of
these rows, 3221 have a resolved implementation (3054 inherited, 167 own) and
1519 are `NOT_FOUND`, which is reported rather than treated as a no-op.

The canonical chain, read from the bodies:

```
Touch
  → ValidTouch      (Pawn != None, bCanPickupInventory, Health > 0,
                     touching, Level.Game.PickupQuery)
  → SpawnCopy       (reuse existing Inventory else Spawn(InventoryType))
  → GiveTo          (Instigator = Other; Other.AddInventory(...);
                     GotoState('None'))
  → AnnouncePickup
  → Copy.PickupFunction
  → SetRespawn      (ShouldRespawn ? GotoState('Sleeping') : Destroy)
```

`HandlePickupQuery` returns true when `item.InventoryType == Class` (the pickup
is absorbed into the existing item) and otherwise recurses into
`Inventory.HandlePickupQuery` — which is how a pickup can be refused by any item
further down the list.

Stage coverage is uneven by design and the unevenness is informative: `ACTIVATION`
resolves for 395 classes, but `QUANTITY_UPDATE` for only 395 rows of which just 5
are own implementations, because quantity handling is concentrated in
`P2PowerupInv`.

The roles split cleanly: 2976 `INVENTORY_ITEM` rows, 1740 `WORLD_PICKUP` rows,
24 `HOOK_ONLY` rows.

→ `04_pickup_lifecycle_matrix.csv`, `diagrams/03_pickup_lifecycle.mmd`

---

## 5. Quantity, stacking and consumption

Quantity is **a float `Amount` with an int `MaxAmount` cap**, both declared on
`P2PowerupInv` and inherited by everything that carries a count.

| Aspect | Evidence |
|---|---|
| Add | `AddAmount(AddThis)`: `Amount += AddThis`, then clamp to `MaxAmount` |
| Set | `SetAmount`: clamps when `MaxAmount > 0` |
| Subtract | `ReduceAmount(UseAmount)`: `Amount -= UseAmount`; if `Amount < 0 && !bNoUsedUp` → `UsedUp()` |
| Floor | **none** — `Amount` can go negative before `UsedUp` fires |

That last row is a real, verifiable behaviour and is easy to get wrong: there is
no clamp at zero on the subtract path, only the `UsedUp` trigger.

**Consumption is reported as two independent facts** rather than one label.
Of the 405 gameplay classes:

- `decrements_on_use`: **YES 68**, NO 181, not determined 156;
- `destroy_path`: **WHEN_EXHAUSTED 67**, REACHABLE 2, IMMEDIATE 1, NO 179, not determined 156.

The split exists because nearly every item inherits `ReduceAmount → UsedUp`.
Collapsing that into a single `DECREMENT_THEN_DESTROY` label would assert that
every item is destroyed on use, which the evidence does not support — 181 classes
demonstrably do not decrement, and only 67 have a confirmed exhaustion-driven
destroy.

Stacking is selective, and this is one of the clearest structural findings:

- **Powerups and money stack** — `P2PowerupInv.HandlePickupQuery` absorbs a
  same-class pickup via `AddAmount` and returns true.
- **Ammunition does not stack as duplicate actors** — `P2Pawn.AddInventory`
  destroys a new `Ammunition` whose class is already present.
- **Weapons do not consolidate** — each `P2Weapon` is its own actor, which is
  why dual-wielding needs a dedicated subclass rather than a count.

Only 8 classes are `bEdible=true` and 7 are `bAutoActivate=true`, so the
consumable set is small and enumerable.

→ `02_item_taxonomy.csv`, `05_consumption_classification.csv`,
`15_weapon_ammo_integration.csv`

---

## 6. Money

**Money is an inventory item, not a pawn field.** The chain is:

```
MoneyInv < OwnedInv < P2PowerupInv < Powerups < Inventory < Actor < Object
```

The balance is the inherited `var travel float Amount`; the cap is `var int
MaxAmount`. Because `Amount` is `var travel`, money survives level travel by the
same mechanism as any other item — there is no separate wallet to serialise.

Two consequences that are frequently assumed and are worth stating explicitly:

- **`MoneyInv` is not a wallet class.** It is a `P2PowerupInv` with a price tag.
  Any code that holds money holds a `MoneyInv` instance in the inventory list.
- **The balance can be negative transiently.** `ReduceAmount` subtracts first and
  only checks the sign afterwards.

The 13 claims in the money model are 11 CONFIRMED, 1 CORROBORATED, 1 UNKNOWN.
The UNKNOWN is honest and specific: **money HUD display is not established.**
`bShowAmmoOnHud` exists on `P2AmmoInv`, but no equivalent currency field was
located in the analysed set.

`P2GameState.MoneySpent` accumulates through
`CashierController.RecordMoneySpent`, and only when `Spender.bPlayer` — so NPC
spending is not counted in the player's total.

→ `06_money_model.csv`

---

## 7. Prices

Prices are **serialised per-item defaults, not a code-side table**. `Price` is a
class default, and `GetTotalCostOfYourProducts` sums `Amount * Price` over owned
items.

The 16 prices below were read **directly from the shipped v5100 `Inventory.u`**
via UELib `obj get`, not transcribed from the reference tree:

| Class | Price | | Class | Price |
|---|---:|---|---|---:|
| AlternatorPickup | 400 | | DudeClothesInv | 100 |
| AlternatorInv | 400 | | CitationInv | 300 |
| CitationPickup | 300 | | ParcelInv | 20 |
| PaycheckPickup | 150 | | librarybookinv | 40 |
| DudeClothesPickup | 100 | | SteakPickup | **100** |
| SteakInv | **200** | | LibraryBookPickup | 40 |
| CopClothesPickup | 20 | | GimpClothesPickup | 20 |
| ParcelPickup | 20 | | MilkPickup | 5 |

All 16 match the v1407-stp reference tree, which is why the comparison is
recorded as a cross-check rather than as the source.

**One genuine discrepancy is worth flagging.** `SteakPickup = 100` but
`SteakInv = 200`. The pickup and the inventory item of the same nominal goods
carry different prices, verified independently against the shipped binary. This
is reported as observed, not explained — the reason is not established by the
evidence gathered here.

→ `07_price_table.csv`

---

## 8. Store transactions

Purchasing is **a state machine on the cashier controller**, not a single
function call chain. The 11 stages:

| Stage | Actor | Behaviour |
|---|---|---|
| COST_COMPUTATION | PersonController | `GetTotalCostOfYourProducts` sums `Amount * Price` over owned, unpaid items with `LegalOwner == store` |
| AFFORDABILITY_CHECK | CashierController | compares `FullAmount` vs `TotalCost` |
| PAYMENT_STATE | CashierController | on success sets `AmountTaken = TotalCost`, enters `TakePaymentFromDude` |
| MONEY_DEBIT | P2PowerupInv | caller applies `ReduceAmount(int(AmountTaken))` |
| GOODS_TRANSFER | CashierController | `FinishTransaction` calls `BuyIt(P2Pawn(InterestPawn))` |
| OWNERSHIP_MARK | OwnedInv | `bPaidFor = true; LegalOwner = Other; ConsolidateItems(...)` |
| SPEND_RECORD | CashierController | adds to `P2GameState.MoneySpent` when the spender is the player |
| FAILURE_PATH | CashierController | shortfall → `AmountTaken = 0`, state `DudeHasInsufficientFunds`, **no debit, no goods** |
| PRODUCT_MATCH | PersonController | locates the matching `OwnedInv` |
| PRICE_SOURCE | OwnedInv | price is a serialised class default |
| DONATION_PATH | CashierController | separate `DonateSetup`, transfers no goods |

The important structural point: **the debit is applied by the caller, not inside
`AcceptItem`.** `AcceptItem` computes and authorises; the money movement happens
when the caller acts on the returned boolean. Reporting the two as one step would
misdescribe the contract.

`CashierController.AcceptItem` has per-role overrides — Cashier, Dave, Krotchy,
BankTeller, Citation, ReverseCashier — six distinct bodies. They differ in what
they accept, not in the payment protocol.

→ `08_store_transactions.csv`, `diagrams/04_money_flow.mmd`,
`diagrams/05_store_states.mmd`

---

## 9. ATM and theft (negative findings)

**ATM withdrawal and deposit are UNSUPPORTED.** This is the single most
important negative result of the phase, and it is recorded as a finding rather
than an omission.

`ATMTrigger` extends `TriggerSuper`. Its `Touch` and `TakeDamage` bodies fire
`TriggerEvent`, honour `bTriggerOnceOnly` / `ReTriggerDelay`, optionally send a
`ClientMessage`, and clear an AI `GoalList` entry. `TakeDamage` additionally
spawns a `DangerMarker`.

Both bodies were searched for **`MoneyInv`, `ReduceAmount`, `AddAmount`,
`AmountTaken`, `MoneySpent`, `Balance`, `Deposit`, `Withdraw`, `Price`,
`Cash`** — **zero references.** An ATM in POSTAL 2 is a generic breakable
trigger, not a bank.

The claim is deliberately scoped: *no money movement exists in the analysed ATM
bodies*. It is not a claim that no build could implement one, and it is not a
claim about multiplayer or cut content.

Theft is a different mechanism entirely. `RobbedInv` extends `TravelInv` — it is
a **persistent stolen-item record**, not a wallet:

- `StealThisItem` records `StolenWeapons[].{WeaponClass, AmmoAmount}` (zeroing
  `AmmoType.AmmoAmount` and detaching the ammo actor) and
  `StolenPowerups[].{PowerupClass, Amount}`, honouring `bCannotBeStolen`;
- `ReturnThisItem` returns the recorded amount and removes the record;
- because it is a `TravelInv`, the record survives level travel — stolen goods
  stay stolen across a level change.

`MoneyMarker` extends `DesiredThingMarker` with `bRunToDesire=true` and holds no
money; it is a navigation hint.

**`PoliceController.PrepareToArrestHim__AcceptItem` sets `AmountTaken =
FullAmount`.** This is the arrest/bribe path and must not be merged with the
cashier path: it takes everything rather than a computed price. Conflating the
two would produce a completely wrong economy model.

→ `09_atm_theft.csv`, `diagrams/08_theft_path.mmd`

---

## 10. Travel, save and load

**Level travel is a player-actor transfer, and items opt in by declaring
`var travel`.**

Eight `TravelInv` subclasses each carry an `Info` snapshot: `TravelInv`,
`PawnTravelInv`, `PickupTravelInv`, `WeaponTravelInv`, `PowerupTravelInv`,
`TriggerTravelInv`, `DoorTravelInv`, `WindowTravelInv` — plus `RobbedInv`.

The accept path:

- `Inventory.TravelPreAccept` → `GiveTo(Pawn(Owner))`;
- `Inventory.TravelPostAccept` → `PickupFunction`;
- `OwnedInv.TravelPostAccept` re-resolves `LegalOwner` via
  `UseTagToNearestActor(LegalOwnerTag, ...)` — **so ownership survives travel by
  tag, not by pointer.** An item bought in one level remains owned by the same
  store chain across a level change.

The `var travel` fields that actually carry state are `Amount`, `Tainted` and
`UseForErrands`.

**`GameState` is itself an `Inventory` subclass** (`GameState < FPSGameState <
Inventory < Actor`). That is the architectural reason day and level state can
travel with the player — the state object is an item. Seven
`GAMESTATE_INVENTORY` classes exist, including `PLGameState` (in two packages)
and `TWPGameState`.

The 27 travel rows split into 16 `LEVEL_TRAVEL`, 4 `DAY_PROGRESSION`, 3
`DEATH_RESPAWN`, 2 `SAVE_LOAD` and 2 `EXCLUDED`.

→ `10_travel_save_integration.csv`, `diagrams/06_travel_persistence.mmd`

---

## 11. Cheat path vs normal progression

These are **kept strictly separate**, because merging them produces a wrong
model of what a player experiences.

`P2GameInfoSingle.SetDay` is **cheat-only**: it returns immediately unless
`GetPlayer().DebugEnabled()`. Within that gate, going **backward** in days loops
`p2p.MyPawn.DeleteInventory(Inv)` over the entire inventory and sets
`Inventory = none`. Both directions then call
`Days[CurrentDay].TakeInventoryFromPlayer(pawn)`; intermediate days additionally
call `AddInStartingInventory` + `TakeInventoryFromPlayer`, then
`SendPlayerTo(p2p, URL)`.

This means a cheat day-skip can **wipe the inventory**, which is not what a
normal day transition does. Reporting the cheat behaviour as the day-change
behaviour would be a serious error, so the exec path is tagged `EXCLUDED` and the
normal path is described separately.

`DayBase` provides the data-driven half:

- `TakeInventoryFromPlayer` filters `TakeFromPlayerList` by `GuyType` vs
  `TheGameState.bNiceDude`, then `FindInventoryType(DynamicLoadObject(InvClassName))`
  → `DetachFromPawn` / `DeleteInventory` / `Destroy`;
- `AddInStartingInventory` filters `PlayerInvList` similarly (plus `bEnhancedOnly`
  vs `VerifySeqTime()`) and adds by class name with `NeededAmount`.

**Death and respawn remain UNKNOWN.** No drop or destroy call was confirmed in
the analysed `Pawn.Died` / `P2Pawn.Died` bodies. This is recorded as unresolved
rather than inferred from the travel system.

**Save/load is INFERRED, not confirmed.** No dedicated inventory serialiser was
located; persistence is inferred from the `var travel` declarations, which is
suggestive but not proof of the save path.

→ `10_travel_save_integration.csv`, §14 Limitations

---

## 12. NPC inventory and economy

**NPCs and the player share one item hierarchy.** There is no NPC-only item
class, no separate NPC wallet, and a single `Inventory` root.

What differs is who runs the logic:

- `P2Pawn.AddInventory` — including the ammo-merge branch and the
  `ClientInventoryAdded` / `AddedToPawnInv` hooks — runs for **any** `P2Pawn`.
  No `bPlayer` test guards the merge.
- NPCs act as payers and payees through `PersonController.AcceptItem`, which has
  six per-role overrides (Cashier, Dave, Krotchy, BankTeller, Citation,
  ReverseCashier).
- `RobbedInv.StealThisItem` serves player-on-NPC **and** NPC-on-player theft
  from one body.

NPC loadouts come from their own default properties; the player's is granted by
`DayBase.PlayerInvList` / `AddInStartingInventory`. Same mechanism, different
data.

Ammunition is a separate `Inventory` actor linked to the weapon via `AmmoType` —
not a counter on the weapon. This is why stealing a weapon zeroes
`AmmoType.AmmoAmount` and detaches the ammo actor rather than decrementing a
field.

→ `11_npc_inventory.csv`, `12_economy_data_model.csv`

---

## 13. Cross-version comparison (v5100 vs v1407-stp vs v1407-kizoky)

405 gameplay classes compared. **Presence in v5100 comes from the Phase 2D
database, not from the existence of a decompiled `.uc` file** — only the
`Postal2Game` package was ever decompiled to disk, so using file presence would
have mislabelled 122 classes as kizoky-only. Presence in a reference tree comes
from that tree's own files.

| Status | Classes | Meaning |
|---|---:|---|
| UNCOMPARABLE | 183 | present in v5100, but the property extraction left no rows and no `.uc` exists |
| VERIFIED_CONSERVED | 103 | parent, class flags and defaults identical after normalisation |
| V5100_ONLY | 80 | **coverage gap** — the whole package is absent from both reference trees |
| AMBIGUOUS | 24 | present in v5100 + exactly one reference tree |
| VERIFIED_CHANGED | 15 | a real, named difference |

Two comparison modes were used, and the mode is recorded per row so no figure
overstates its basis: `declaration+defaults` for the 289 classes with a
decompiled body, and `property_names+types` for the 116 where the database is
the only v5100 source. The second mode **cannot compare default values**, because
`property_defaults` is empty — every row using it says so.

**All 80 `V5100_ONLY` rows are coverage gaps, not removals.** They belong to
packages (`PLInventory` 69, `PLPawns` 7, `PLGame` 2, `PLBase` 1, plus a name
conflict) that exist in neither the stp nor the kizoky tree. Each row carries
`package_in_stp_tree=NO`, `package_in_kizoky_tree=NO` and an explicit
coverage-gap note. This is the difference between "Postal 2 v5100 had it and
v1407 dropped it" and "the reference tree never contained that package" — the
second is what the evidence shows.

The 15 `VERIFIED_CHANGED` are named, not counted:

- **`GameState`** — 25 genuine value changes among ranking strings, plus
  `CopRadioTimerInterval` 0.5 → 2.5.
- **`StorePoint`** — `Texture` changes from
  `timb.icons_256.storepoint` to `p2misc.icons.s_storepoint`.
- **`P2Weapon`** — `ReticleTexture` changes from
  `p2misc.reticle.reticle_crosshair_redline` to `..._cross`; also
  `DisplayFOV`, `PlayerViewOffset`, `FireOffset`.
- **`P2AmmoPickup` / `P2PowerupPickup` / `P2WeaponPickup`** — `MessageClass`,
  `RotationRate`, `RespawnTime`, `DrawScale` and hint strings differ.
- **`ClipboardWeapon`, `MultiPickup`, `Powerups`, `UrethraAmmoInv`, `Weapon`** —
  property sets differ (a property is present in one tree only).

Normalisation matters here. The v5100 `.uc` files are **decompiler output**:
they emit `hidecategories(...)` as a separate statement, omit trailing
semicolons, write `''` where the source wrote `None`, pad integer-valued floats
with trailing zeros, and emit `/* Array type was not detected. */` for values
they could not recover. A naive text diff reported 40 "changes"; after
normalising those forms and dropping unrecovered values, 15 real differences
remain. Each `VERIFIED_CHANGED` row now records how many of its differences are
value changes versus mere presence gaps.

→ `14_cross_version_comparison.csv`

---

## 14. Limitations

Ten limitations are recorded in `22_limitations.csv`, each with its handling.
The ones that most constrain this report:

1. **v5100 source is decompiler output.** Formatting is not original. All
   comparisons normalise the known decompiler forms; unrecovered values are
   dropped rather than counted.
2. **Property extraction gap.** 182 of 257 `Inventory`-package classes have zero
   property rows in the Phase 2D database, and comparable gaps exist in every
   package. Those classes are `UNCOMPARABLE` with the gap named — never read as
   "the class has no properties".
3. **No default values in the database.** `property_defaults` is empty. Every
   default value quoted in this report comes from a class declaration, and the
   source is named at the point of use.
4. **No call graph.** `function_calls` is empty. Call relationships are claimed
   only where a body textually contains the callee name; no transitive
   reachability is asserted.
5. **`functions.function_name` is empty for all 18965 rows.** Names are derived
   from `full_path` — a derivation, not stored data.
6. **`DayBase` transfer lists are data.** The mechanism is described; the
   per-day item sets live in shipped default properties and are not enumerated.
7. **Death handling unresolved** (§11) and **save/load inferred** (§11).

→ `22_limitations.csv`

---

## 15. Unresolved questions

Eight questions are carried forward in `19_unresolved_questions.csv`, each with
its current state, the reason it is unresolved, and the next step:

| Question | State |
|---|---|
| Where money is displayed on the HUD | no currency HUD field located |
| Whether death drops or destroys inventory | no drop call in the analysed `Died` bodies |
| The exact item set a day boundary removes | `TakeFromPlayerList` is data |
| Whether money survives a **normal** day change | `SetDay` is cheat-gated; the normal path was not located |
| What `ATMTrigger` is actually used for in maps | the class carries no money logic |
| Whether infinite ammo bypasses `AmmoCountPerShot` | `InfiniteAmmoInv` bodies not analysed |
| Save/load serialisation of inventory | no dedicated handler located |
| Property coverage for 183 v5100 inventory classes | Phase 2D extraction gap |

---

## 16. Validation

17 checks, defined in `tools/phase2g/g13_validate.py` and recorded in
`18_quality_validation.csv`. A check that cannot be evaluated reports `UNKNOWN`,
never `PASS`.

| # | Check | Result |
|---:|---|---|
| 1 | required artifacts present | **PASS** — 23/23 |
| 2 | artifacts non-empty | **PASS** — 23/23 |
| 3 | CSV columns well formed | **PASS** — 0 ragged |
| 4 | confidence values in vocabulary | **PASS** — 0 invalid |
| 5 | `class_id` consistent across artifacts | **PASS** — 0 disagreements |
| 6 | catalogued classes exist in the database | **PASS** — 0 ghosts |
| 7 | prices numeric | **PASS** — 0 invalid |
| 8 | prices sourced from the shipped binary | **PASS** — 0 untagged |
| 9 | ATM recorded as absent, not guessed | **PASS** — 4/5 ATM rows state the absence |
| 10 | pickup matrix populated | **PASS** — 12 stages, 3221 resolved |
| 11 | consumption split reported | **PASS** — two separate columns |
| 12 | cross-version status vocabulary | **PASS** — 0 invalid |
| 13 | v5100 presence from database, not files | **PASS** — 0 rows claim absence |
| 14 | report figures traceable to artifacts | **PASS** — 0 orphan figures |
| 15 | diagrams present and non-trivial | **PASS** — 10 diagrams |
| 16 | absence claims qualified as coverage gaps | **PASS** — 0 unqualified |
| 17 | every limitation names its handling | **PASS** — 10/10 |

Check 14 verifies that every number quoted in this report appears in an
artifact. Numbers ≤ 40 are exempt as section references, and aggregates are
resolved through `23_derived_counts.csv`, which states the source artifact and
column for each derived figure so any count in this report can be recomputed.

Input integrity: `.work/manifest_inputs.md5` records **22798** read-only input
files (database, decompiled bodies, reference trees) hashed before finalization
and re-verified after. `.work/manifest_artifacts.md5` records the 34 produced
artifacts.

---

## 17. Confidence

| Artifact | Rows | CONFIRMED | CORROBORATED | INFERRED | UNKNOWN |
|---|---:|---:|---:|---:|---:|
| 01 class inventory | 570 | 481 | 0 | 6 | 83 |
| 02 item taxonomy | 481 | 29 | 358 | 0 | 94 |
| 03 function inventory | 2224 | 2224 | 0 | 0 | 0 |
| 04 pickup matrix | 4740 | 3221 | 0 | 0 | 1519 |
| 05 consumption | 405 | 249 | 0 | 0 | 156 |
| 06 money model | 13 | 11 | 1 | 0 | 1 |
| 07 price table | 16 | 16 | 0 | 0 | 0 |
| 08 store transactions | 11 | 11 | 0 | 0 | 0 |
| 09 ATM / theft | 12 | 10 | 0 | 0 | 2 |
| 10 travel / save | 27 | 19 | 1 | 2 | 5 |
| 11 NPC inventory | 8 | 7 | 0 | 0 | 1 |
| 12 economy data model | 405 | 15 | 310 | 0 | 80 |
| 13 errand link | 13 | 13 | 0 | 0 | 0 |
| 15 weapon / ammo | 11 | 9 | 1 | 0 | 1 |
| 16 evidence ledger | 24 | 18 | 2 | 1 | 3 |

The 183 `UNCOMPARABLE` rows of artifact 14 carry no confidence value by design:
the comparison was not performed, so there is nothing to be confident about.

---

## 18. Deliverables

```
analysis/phase2g/inventory_economy/
├── 00_preflight_evidence_quality.csv        13 checks
├── 01_inventory_class_inventory.csv        570 rows
├── 02_item_taxonomy.csv                    481 rows
├── 03_inventory_function_inventory.csv    2224 rows
├── 04_pickup_lifecycle_matrix.csv         4740 rows / 395 classes
├── 05_consumption_classification.csv       405 rows
├── 06_money_model.csv                       13 claims
├── 07_price_table.csv                       16 prices (shipped binary)
├── 08_store_transactions.csv                11 stages
├── 09_atm_theft.csv                         12 rows (ATM 5, THEFT 7)
├── 10_travel_save_integration.csv           27 rows
├── 11_npc_inventory.csv                      8 claims
├── 12_economy_data_model.csv               405 rows
├── 13_errand_inventory_link.csv             13 rows
├── 14_cross_version_comparison.csv         405 rows
├── 15_weapon_ammo_integration.csv           11 claims
├── 16_evidence_ledger.csv                   24 claims
├── 17_confidence_summary.csv                16 rows
├── 18_quality_validation.csv                17 checks
├── 19_unresolved_questions.csv               8 questions
├── 20_class_category_summary.csv            42 rows
├── 21_cross_system_integration.csv           9 rows
├── 22_limitations.csv                       10 limitations
├── 23_derived_counts.csv                    82 derived metrics
├── diagrams/                                10 Mermaid
└── .work/                                   catalog + input/artifact manifests
```

Generators: `tools/phase2g/{inv_common,g01_classes,g02_taxonomy,g03_functions,
g04_pickup,g05_consumption,g06_economy,g07_theft,g08_travel,g09_npc_model,
g10_crossver,g11_preflight,g12_diagrams,g13_validate,g14_integration,
g15_derived}.py` — all 14 generators re-run cleanly end to end.

---

## 19. Headline findings

1. **Inventory is one singly-linked list per pawn**, with object-identity
   duplicate rejection and a 5000-node defensive loop cap.
2. **Only powerups and money stack.** Ammo duplicates are destroyed; weapons are
   always separate actors.
3. **Quantity is a float `Amount` capped by `MaxAmount`, and the subtract path
   has no zero floor** — it can go negative before `UsedUp` fires.
4. **Money is a `P2PowerupInv` subclass, not a wallet.** The balance is the
   inherited `var travel float Amount`, so it persists across travel for free.
5. **Prices are serialised class defaults**, read from the shipped v5100 binary;
   `SteakPickup=100` vs `SteakInv=200` is a real, verified discrepancy.
6. **Payment is a controller state machine, and the caller applies the debit.**
   `AcceptItem` authorises; `ReduceAmount` spends.
7. **ATMs do not handle money.** `ATMTrigger` is a generic breakable trigger —
   zero money references in either body. Recorded as `UNSUPPORTED`.
8. **`RobbedInv` is a travel-persistent stolen-item ledger**, not a wallet; it
   extends `TravelInv`, so theft survives level changes.
9. **Ownership survives travel by tag**, via
   `OwnedInv.TravelPostAccept → UseTagToNearestActor(LegalOwnerTag)`.
10. **`GameState` is an `Inventory` subclass** — which is why day/level state
    travels with the player.
11. **`SetDay` is cheat-gated and can wipe inventory** on a backward skip;
    recorded separately from normal progression.
12. **All 80 cross-version "v5100-only" classes are coverage gaps**, not
    removals: their packages exist in neither reference tree.

---

*Phase 2G complete. Research only — no game, database or prior-phase artifact
was modified.*
