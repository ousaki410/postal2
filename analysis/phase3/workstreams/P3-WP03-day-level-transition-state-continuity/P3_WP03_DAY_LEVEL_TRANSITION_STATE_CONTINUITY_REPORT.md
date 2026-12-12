# Phase 3.3 — WP03 Day / Level Transition State Continuity Report

**Project:** POSTAL 2 v5100 static reverse-engineering baseline
**Phase:** 3.3 (authorized work package)
**Work package:** P3-WP03 — Day / Level Transition State Continuity
**Acceptance status:** `CLOSED_WITH_UNRESOLVED_EVIDENCE`
**Validation status:** see `24_P3_WP03_VALIDATION.csv`
**Boundaries modeled:** 8, kept separate throughout
**Evidence rows:** 43 (`20_EVIDENCE_TRACEABILITY.csv`)
**Locators:** 25 (`21_LOCATOR_RESOLUTION_LEDGER.csv`)
**Unresolved entries:** 24 (`23_UNRESOLVED_REGISTER.csv`)
**Runtime access:** none
**Save-file access:** none
**`.usa` access:** none
**Protected/frozen input modifications:** none

---

## 1. Scope and Method

This work package reconstructs, statically, how POSTAL 2 carries state across a day boundary and across a level boundary. It uses only:

- existing extracted UnrealScript bodies under `decompiled_functions/`;
- read-only SQLite queries against `database/postal2_reverse.sqlite3`;
- static symbol and instruction inspection of `game/POSTAL 2/System/postal2-bin`;
- the existing full disassembly at `/tmp/opencode/postal2_disasm.txt`;
- frozen Phase 2 and Phase 3.2 artifacts as locators and integrity baselines.

No game process was started. No gameplay experiment was run. No save file was read, created or modified. No `.usa` file was read, created or modified. No game resource, SQLite/WAL/SHM file, UELib installation, Parser V2.1 installation, ELF/`.u` package, or Phase 2/Phase 3 historical artifact was modified. No Executive SaveGame CFG reconstruction was performed. `NEW_PHASE_512` was not used.

The method separates three questions that are often conflated:

1. **Does the source exist?** — file presence and SHA-256.
2. **Does the locator resolve?** — the cited lines/body actually contain the operation.
3. **Does the evidence support the claim?** — the observed operation entails the stated conclusion, without hidden native or helper assumptions.

These are recorded as separate columns in `20_EVIDENCE_TRACEABILITY.csv`. A trace is not counted as multiple independent evidence merely because it supports several sentences; `unique_evidence_group` collapses repeated citations of the same body. Prior Phase 2/2D/2F/2G files are used as indexes and locators, never as fresh primary observations.

### 1.1 Governing principle

A state that appears again after travel is not automatically the same state. A day-counter change is not automatically proof of a complete world transition. A script call is not proof that the native engine executed it. Every continuity statement below is therefore tagged with its evidence category and its limitation.

---

## 2. Integrity and Preflight

Preflight and completion checks are recorded in `22_PROTECTED_AND_FROZEN_HASH_RECHECK.csv`. All checks passed.

| Input | Expected | Observed | Status |
|---|---|---|---|
| `game/POSTAL 2/System/postal2-bin` | `324c3916…94bb29` | same | PASS |
| `database/postal2_reverse.sqlite3` | `a2180db5…a55bb3` | same | PASS |
| `/tmp/opencode/postal2_disasm.txt` | `97a3b48c…110151` | same | PASS |
| SQLite `-wal` / `-shm` | absent | absent | PASS |
| Phase 2 Final manifest | 24/24 entries | 24/24 | PASS |
| Phase 3.2 closure errata | 10/10 entries | 10/10 | PASS |
| WP01 manifest | 10/10 entries | 10/10 | PASS |
| WP02 manifest | 10/10 entries | 10/10 | PASS |
| Phase 3 planning manifest | 8/8 entries | 8/8 | PASS |
| Integration A freeze | 33/33 entries | 33/33 | PASS |
| Integration B freeze | 28/28 entries | 28/28 | PASS |
| Integration C freeze | 38/38 entries | 38/38 | PASS |
| Integration C Round 2 | 15/15 entries | 15/15 | PASS |
| Integration A remediation | 17/17 entries | 17/17 | PASS |
| Integration B player-state | 27/27 entries | 27/27 | PASS |
| Integration C remediation | 20/20 entries | 20/20 | PASS |
| Integration C independent audit | 10/10 entries | 10/10 | PASS |
| Integration C audit Round 2 | 14/14 entries | 14/14 | PASS |

The A and B freeze manifests are stored under `freeze/` but their entries are rooted at `analysis/phase2_integration_a/` and `analysis/phase2_integration_b/` respectively. This is a path-base convention, not a hash failure. The Phase 2 Final and Integration C Round 2 manifests use an annotated `hash  filename  (size bytes)` line format and were parsed with a dedicated parser.

---

## 3. The Eight Boundaries

The central result of WP03 is that the following are distinct mechanisms. They may be adjacent in a call chain, but they are not interchangeable.

| ID | Boundary | Definition | Does not prove |
|---|---|---|---|
| BND-01 | `ERRAND_COMPLETION` | Detection and recording of one satisfied errand, including `CompletedErrands` and an optional completion URL. | A day increment, a world transition, or a full errand reset. |
| BND-02 | `DAY_TRANSITION` | The day-counter commit and day-only flag/counter/inventory handling. | A map load, object reconstruction, or errand detection. |
| BND-03 | `LEVEL_TRAVEL_REQUEST` | Construction of a travel URL and travel flags before native execution. | That the map loaded or that callbacks ran. |
| BND-04 | `LEVEL_TRAVEL_PROCESSING` | Engine server-travel/client-travel/map-load processing. | State restoration or a day commit. |
| BND-05 | `TRAVEL_PRE_ACCEPT` | Departing-side callbacks and GameState packaging. | Native dispatch order or complete actor coverage. |
| BND-06 | `TRAVEL_POST_ACCEPT` | Arriving-side callbacks, inventory/weapon restoration, and the call into `PostTravel`. | That `PostTravel` runs exactly once or in a known order. |
| BND-07 | `FIRST_LEVEL_OF_DAY_INITIALIZATION` | New-day wipe, starting inventory, daily-variable clear, mode-specific radar/health behavior. | The day increment itself; pointer identity of restored objects. |
| BND-08 | `LOAD_RELATED_TRAVEL_RESTORATION` | Save-load request and post-load restoration that uses travel but is not a day transition. | A day change, save serialization, or callback ordering. |

`17_EIGHT_BOUNDARY_SEPARATION_MATRIX.csv` records entry points, state effects, evidence and status for each.

### 3.1 What is explicitly not collapsed

- **Errand completion vs day increment:** `CheckForErrandCompletion` contains no `CurrentDay` or `NextDay` write (`ER-07`).
- **Day increment vs travel:** `IncrementDay` writes the counter in place, with no travel, errand reset, inventory change or map request (`DC-01`).
- **Day increment vs post-travel day commit:** `IncrementDay` and `PostTravel` are two separate writers of `CurrentDay`; `IncrementDay` clears `bChangeDayPostTravel`, while `PostTravel` commits only inside the `bChangeDayPostTravel` block (`DC-01`, `DC-12`).
- **Day commit vs first-level initialization:** the commit is `PostTravel` line 214; the first-level inventory add is lines 236–240 (`FL-01`, `FL-18`).
- **Map travel vs object restoration:** `ProcessServerTravel` contains no call to `PostTravel`; `PostLevelChange` restores objects separately (`PR-15`, `OC-14`).
- **First-map initialization vs save loading:** `bFirstLevelOfDay` and `bLoadedSavedGame` are distinct flags with distinct writers (`GF-04`, `GF-08`).
- **State reappearance vs same object:** every restored object is selected by name/tag/level or an opaque persistent record; no pointer identity is carried (`OC-14`).
- **Save loading vs day transition:** `LoadGame` sends a `?load=` URL without writing the day counter or day flag; a loaded GameState may still carry a day flag, which is data-dependent (`LR-11`, `LR-14`).

---

## 4. Errand Completion

`P2GameInfoSingle.CheckForErrandCompletion` calls `Days[TheGameState.CurrentDay].CheckForErrandCompletion(...)` (line 18). `DayBase.CheckForErrandCompletion` loops the day’s errands, returns on the first completion, and calls `SetComplete(bPremature)` (lines 17–28). On success, `ErrandsCompletedToday` increments and `SaveCompletedErrand(CurrentDay, Errand)` appends to `CompletedErrands` (lines 25–28). The completion branch is `if (__NFUN_129__(IsWeekend()))` (line 35). Inside it, a non-empty `SendToURL` sets the load markers and calls `SendPlayerTo`; otherwise it displays a map cross-out (lines 35–48). The polarity of `__NFUN_129__` is unresolved, so no branch-selection claim is made from the literal `IsWeekend()` value.

Key limits:

- `P2GameInfoSingle.IsWeekend` literally returns `false` (line 13); `AWPGameInfo` returns `CurrentDay < 5`; `TWPGameInfo` returns `CurrentDay == 5 || CurrentDay == 6`. Because the completion predicate is helper-wrapped, these literal values alone do not prove which branch runs.
- The decompiled `SaveCompletedErrand` signature omits its parameters even though the caller supplies day and errand. This is recorded as an ABI/decompiler limitation, not a runtime defect (`LOC-02`).
- Completion does not itself reset errands or advance the day. Both happen later, in `RestoreDayAndErrands` and the `PostTravel` day block respectively.

The call graph contains 19 edges (`01_ERRAND_COMPLETION_CALLGRAPH.csv`); the reset/replay model contains 16 stages (`15_ERRAND_STATE_RESET_AND_REPLAY.csv`).

`RestoreDayAndErrands` is not an “increment day” function. It resets the committed day and each errand (`bCompleted=false`, `bActivated=bInitiallyActive`, `bPremature=false`), resets `ErrandsCompletedToday`, replays `CompletedErrands` via `PostTravelSetComplete`, then replays `ActivatedErrands` and `DeActivatedErrands` (lines 13–63). It runs on every `PostTravel`, including same-day travel.

---

## 5. Day Transition

Two mechanisms write the day:

1. **`IncrementDay`** — guarded by `CurrentDay + 1 < Days.Length`; writes `bChangeDayPostTravel=false`, `NextDay=CurrentDay+1`, `CurrentDay=NextDay` (lines 12–16). `ACTION_NextDayNoSend.InitActionFor` calls it directly (line 13). This is a counter-only update: no travel, no map request, no errand reset, no inventory take/give.
2. **`PostTravel` day block** — entered when `TheGameState.bChangeDayPostTravel` is true (line 109). It selects one of three branches:
   - `__NFUN_154__(NextDay(),0)` (first-game branch; operator identity unconfirmed): set `bFirstLevelOfGame=true`, `bPreGameMode=false`, `CheckForValidErrandGoals` (lines 112–117);
   - `bStartDayPostTravel`: set first-level flags, `GetLoadOut(startday)`, `Days[0].AddInStartingInventory`, take earlier-day inventory, mark earlier errands complete, reveal haters, clear `bStartDayPostTravel` (lines 121–207);
   - normal next day: clear `bFirstLevelOfGame`, `Days[CurrentDay].TakeInventoryFromPlayer(PlayerPawn)` (lines 208–213).

   Then, unconditionally within the block: `CurrentDay=NextDay()`, `bFirstLevelOfDay=true`, `ErrandsCompletedToday=0`, `bChangeDayPostTravel=false`, `bChangeDayForDebug=false` (lines 214–218).

The request writers are recorded in `16_DAY_COUNTER_AND_URL_COMMIT.csv`:

- `SendPlayerToNextDay` sets the flag and `NextDay=CurrentDay+1`, then selects `Days[NextDay].StartDayURL` or `StartNextDayURL`;
- `SendPlayerToFirstDay` sets the flag and `NextDay=0`, then sends to `StartFirstDayURL`;
- `StartGame` sets the flag and `NextDay=0`, then sends to `StartFirstDayURL` (or `IntroURL` in demo);
- `MenuStart.StartGame2` sets `bChangeDayPostTravel=true`, `NextDay=Day`, `bStartDayPostTravel=true`, `startday=Day`, then sends to the day URL;
- debug `SetDay` sets the pending day and related flags.

`bStartDayPostTravel` and `startday` are absent from the current SQLite property extraction. Their declarations were recovered by Phase 2D, and their script writers/readers are direct (`GF-06`, `GF-07`, `LOC-03`–`LOC-05`). This is recorded as a declaration-evidence gap, not as a behavior gap.

`PostTravel` has a second, load-associated entry condition: if `TheGameState` already exists, it sets `bLoadedSavedGame=true` and skips GameState creation (lines 13–18). The day block is independent of that write; a loaded GameState may carry `bChangeDayPostTravel=true`. Whether a normal save does so is data-dependent and not observed (`LR-07`).

---

## 6. Level Travel Request

`SendPlayerTo` is the central request builder. It:

- runs `P2Player(Player).PreTravel()` (line 106);
- when not quitting, stores `MostRecentGameSlot`, calls `TheGameState.PreLevelChange(MyPawn, LevelName)`, and adds the GameState to the player’s inventory (lines 110–113);
- selects a load screen and dispatches through `SendPlayerEx` (lines 122–206);
- sets `TheGameState=none` after dispatch (lines 207–208).

`SendPlayerEx` forces `TravelType=0` and `TravelItems=1` for a URL containing `?load=` (lines 13–18), updates `PreTravelGameState` times, and calls native `super.SendPlayerEx(Player, URL, TravelType, TravelItems)` (line 41). The native super body is not in the extracted script (`LOC-09`).

The request matrix contains 18 rows (`04_LEVEL_TRAVEL_REQUEST_MATRIX.csv`): telepad, diverted-home, errand URL, next-day, first-day, start-game, start-at-day, at-house, scripted action, load, debug day, jail, same-level reload, and the core request path. Each row records the URL/destination, pre-request state writes, flags and the evidence limitation.

Important negative result: no request body writes `CurrentDay`. The day is committed later by `IncrementDay` or `PostTravel`.

---

## 7. Level Travel Processing

`LevelInfo.ServerTravel` sets `bLevelChange=true`, `bNextItems=bItems`, `NextURL=URL`, and calls `Game.ProcessServerTravel(URL,bItems)` when a GameInfo exists (lines 14–27). `GameInfo.ProcessServerTravel`:

- calls `EndLogging`;
- loops `PlayerController` actors; for networked players calls `ClientTravel(URL,2,bItems)`; for the local player calls `PreClientTravel` and applies a loading texture (lines 16–31);
- on a listen server appends Team/Name/Class to `Level.NextURL` (lines 34–37);
- on dedicated/listen server sets `Level.NextSwitchCountdown=0` (lines 39–42).

`PlayerController.ClientTravel` is a native event with an empty script body; its implementation is not in the extraction (`PR-04`, `LOC-10`). `UGameEngine::SetClientTravel` (`0x081d6320`) and `UGameEngine::LoadMap` (`0x081d6b60`) exist as symbols; symbol presence proves the entry points exist, not that they ran or in what order.

There is no script edge from `ProcessServerTravel` to `P2GameInfoSingle.PostTravel` (`PR-15`). Calling that out is essential: travel processing and state restoration are separate boundaries connected only by native callback dispatch.

The native event dispatchers are confirmed:

- `ENGINE_TravelPreAccept` at `0x086372f4`; `AActor::eventTravelPreAccept` at `0x081f3d70`, which calls `FindFunctionChecked` then virtual `ProcessEvent`;
- `ENGINE_TravelPostAccept` at `0x086372f0`; `AActor::eventTravelPostAccept` at `0x081f3d20`, same dispatch shape.

The dispatcher bodies do not reveal the caller-side actor loop, the ordering across actors, or the position relative to `LoadMap` (`LOC-11`, `LOC-12`).

---

## 8. Travel Pre-Accept

The pre-accept boundary contains:

- base `Actor.TravelPreAccept` — empty;
- `Inventory.TravelPreAccept` — `GiveTo(Pawn(Owner))`;
- `Powerups.TravelPreAccept` — if `bActive`, `Activate()`;
- `P2Player.PreTravel` — window state, screens, weapons, weapon pickups;
- `GameState.PreLevelChange` — the main packaging body.

`PreLevelChange` captures controller fields (weapon groups/offsets, selected inventory group, clothes, errand-check timer, map reminders, god mode, catnip, dual-wield, HUD armor class) at lines 36–64. It captures persistent doors/windows/ATM triggers/pawns/weapon pickups/powerup pickups at lines 67–136.

The branch at line 138 is decisive:

- if `bChangeDayPostTravel` is **false** (same-day travel), it packages `GottenPickups`, `DoorsArr`, `WindowsArr` and `TriggersArr` into `PickupTravelInv`/`DoorTravelInv`/`WindowTravelInv`/`TriggerTravelInv` items, 25 records per item, and adds them to the player pawn (lines 138–284);
- if `bChangeDayPostTravel` is **true** (new day), it calls `RemovePersistanceForNewDay(PlayerPawn)` instead (lines 285–288).

In both cases it packages one `PawnTravelInv`, `WeaponTravelInv` and `PowerupTravelInv` per array entry (lines 289–327), then propagates difficulty (lines 328–329).

The pre-accept matrix contains 23 rows (`06_TRAVEL_PRE_ACCEPT_MATRIX.csv`).

---

## 9. Travel Post-Accept

The post-accept boundary contains:

- `P2Player.TravelPostAccept` — health floor, telepad relocation, call to `PostTravel(MyPawn)` (line 33), `BaseMod.ModifyPlayer`, conditional `AddDefaultInventory`, screen `PostTravel`, `ExitPrepToSave`, weapon-speed reset, `bIsCool=false`;
- `DudePlayer.TravelPostAccept` — calls super, then the first-level branch or the last-selected-group branch, hands-weapon guarantee, fire-damage reset, `bPlayerStarting=false`, cheat restores;
- `Inventory.TravelPostAccept` — `PickupFunction(Pawn(Owner))`;
- `Weapon.TravelPostAccept` / `P2Weapon.TravelPostAccept` — ammo reconstruction, bring-up or state `None`;
- `OwnedInv.TravelPostAccept` — re-resolve `LegalOwner` by tag;
- `P2BloodWeapon`, `P2DualWieldWeapon`, `ChainsawWeapon`, `RadarInv` — class-specific restoration;
- `PlayerController.TravelPostAccept` — engine-level health floor.

The post-accept matrix contains 28 rows (`07_TRAVEL_POST_ACCEPT_MATRIX.csv`).

**Critical limitation.** The Dude first-level branch predicate is a compound expression over `checkg`, `TheGameState`, `bFirstLevelOfDay` and `bLoadedSavedGame` (line 16), built from obfuscated helper tokens. The branch body is confirmed, but the exact predicate is not. Phase 2 Final `CLM-0048` remains `NOT_VERIFIABLE` / `EXCLUDED`; WP03 does not upgrade it (`PO-10`, `FL-14`, `TR-WP03-034`, `UR-01`).

The decompiled `PostTravel` signature omits the `PlayerPawn` parameter even though callers pass `MyPawn`. This is recorded as a signature-loss limitation (`LOC-01`).

---

## 10. First Level of Day Initialization

`PostTravel` sets `bFirstLevelOfDay` in both branches: true on a day commit, false on same-day travel (lines 215/222). The true branch does the following after `PostLevelChange`, `RestoreDayAndErrands` and `RestoreAllTeleportedPawns`:

- `Days[CurrentDay].AddInStartingInventory(PlayerPawn)` (line 238);
- `TheGameState.ClearDailyDynamicVariables()` (line 239), which clears `VendorInfo` (its only observed operation).

`PostLevelChange` independently calls `RemovePersistanceForNewDay(PlayerPawn)` when `bFirstLevelOfDay` is true (line 185). That helper clears `GottenPickups`, `PawnsArr`, `DoorsArr`, `WindowsArr`, resets the cop radio, zeros catnip/dual-wield/crack timers, and calls `ResetHeart` (lines 13–25). It does **not** clear `TriggersArr`, `WeaponsArr` or `PowerupsArr`. Those arrays are consumed only when `PostLevelChange` finds a matching `LevelName` (lines 236–313). This asymmetry is recorded as a real cross-day lifetime gap (`OC-13`, `UR-16`).

`DayBase.AddInStartingInventory` iterates `PlayerInvList`, applies `GuyType`/`bNiceDude` and enhanced-only gating, creates each class, and raises a `P2PowerupInv` amount to `NeededAmount` (lines 18–33). `DayBase.TakeInventoryFromPlayer` applies the same gating to `TakeFromPlayerList`, finds the inventory by class, detaches and destroys it (lines 18–37). Concrete list values are data-dependent and not extracted (`LOC-17`).

The first-level matrix contains 20 rows (`08_FIRST_LEVEL_OF_DAY_INITIALIZATION.csv`).

`GameSinglePlayer.PostTravel` adds mode-specific radar handling and `CheckDudeHeadskin`; it calls `super.PostTravel` (lines 9–73). `DudePlayer.TravelPostAccept` may clamp health upward and switch to the hands weapon/MapInv in its first branch; the condition is unresolved as noted above.

---

## 11. Load-Related Travel Restoration

`LoadGame` builds `?load=<slot>` and calls `SendPlayerTo(GetPlayer(), URL, true)` (line 65). It does not write the day counter or `bChangeDayPostTravel`. `SendPlayerEx` forces `TravelType=0`/`TravelItems=1` for the load URL.

On the arriving side, `PostTravel` sees a pre-existing `TheGameState` and sets `bLoadedSavedGame=true`, skipping GameState creation (lines 13–18). If no state exists, it recovers the GameState carrier from the player’s inventory, deletes the carrier, and adopts its fields (lines 20–45). The legacy `Postal2Game.GameState` branch constructs a new `GameStateClass`, converts the old state, and destroys it (lines 26–36).

`PostLoadGame` calls `RestoreDayAndErrands`, `PrepIniStartVals`, unpauses the player, applies difficulty/weapon/holiday defaults and updates the menu (lines 9–38). `P2Player.PostLoadGame` initializes ragdoll and screens and re-applies catnip effects; `DudePlayer.PostLoadGame` restores clothes, third-person view and selectors.

The load matrix contains 18 rows (`09_LOAD_RELATED_TRAVEL_RESTORATION.csv`).

**Ordering gap.** There is no script edge between `PostLoadGame` and `PostTravel`/`TravelPostAccept`. Their relative order is engine-invoked and unresolved (`LR-12`, `LOC-13`, `UR-04`). WP03 therefore does not assert a load restoration sequence.

---

## 12. Object Continuity and Identity

The object paths are summarized in `10_OBJECT_CONTINUITY_AND_IDENTITY.csv` (15 rows).

| Object | Captured key | Restore operation | Pointer identity |
|---|---|---|---|
| DoorMover | `LevelName + DoorName` | find by name, `InvisDestroy()` | No |
| Prop/window | `LevelName + WindowName` | find by name, `Trigger(none,none)` | No |
| ATMTrigger | `LevelName + TriggerName` | find by name, state `Disabled` | No |
| FPSPawn | `LevelName + Tag` | find by tag, destroy helper | No |
| Weapon pickup | `LevelName + PersistentSave` record | `PersistentRestore` | No |
| Powerup pickup | `LevelName + PersistentSave` record | `PersistentRestore` | No |
| GameState | class + field data | delete carrier, create/convert | No (object replaced) |
| Teleported pawn | `ClassName + Tag + offset` | dynamic load, spawn, possess | No (new actor) |
| Hater | `ClassName` | set enemy/hater flags | No |

The persistent arrays have different lifetimes. `RemovePersistanceForNewDay` clears doors, windows, pawns and `GottenPickups`; it does not clear triggers, weapons or powerups (`OC-12`, `OC-13`). `TriggersArr` therefore survives a new-day wipe until a matching level consumes it. This is a static array-lifetime statement; its runtime effect is not observed.

The restoration loops match by string name/tag. Duplicate names or duplicate tags are not resolved by the inspected code; no one-to-one identity policy is proven (`UR-13`). The governing principle applies: reappearance is not sameness (`OC-14`, `UR-18`).

---

## 13. Inventory, Equipment, Economy and Player Selection

`11_INVENTORY_EQUIPMENT_TRAVEL_CONTINUITY.csv` (14 rows) records the inventory paths:

- the GameState travels as an inventory carrier (`IN-01`, `IN-02`);
- base `Inventory` uses `GiveTo` before travel and `PickupFunction` after travel;
- weapon ammo is reconstructed on arrival if `AmmoType` is missing;
- `P2PowerupInv.Amount` can be raised to `NeededAmount` by day starting inventory;
- default inventory is added under a condition that reads `bLoadedSavedGame`, but the compound predicate is only partially resolved (`IN-08`);
- `CheckToTransferPlayerInventory` handles `bTakePlayerInventory` transfer-only pickups, but its caller is unlocated (`IN-09`, `UR-06`);
- day take/give lists are mechanism-confirmed, data-unresolved (`IN-10`, `IN-11`);
- the start-at-day loadout uses `GetLoadOut(startday)` and `Days[0].AddInStartingInventory` (`IN-12`);
- radar behavior is mode-specific (`IN-13`).

`12_HEALTH_ARMOR_ECONOMY_CONTINUITY.csv` (12 rows) records:

- health floors in both `P2Player.TravelPostAccept` and `PlayerController.TravelPostAccept`;
- the Dude branch’s upward `HealthMax` clamp, which is conditional and not an unconditional heal;
- `Armor` as a travel-flagged property;
- HUD armor class/icon restoration;
- `MoneySpent`, `PeeTotal`, `TimesArrested` as travel-flagged GameState fields;
- jail health clamp and arrest increment;
- god-mode restore;
- difficulty propagation;
- post-load time defaults;
- fire-damage reset;
- the armor-on-inventory-taken callback.

The SQLite property flags prove declarations only. They do not show the native serializer. No total-money conservation claim is made (`HE-05`, `UR-24`).

`13_PLAYER_WEAPON_SELECTION_CONTINUITY.csv` (14 rows) records the controller mirror: weapon groups/offsets, selected inventory group, clothes, catnip, dual-wield, map reminders, errand-check timer, god mode, cheat speed, four named cheats, weapon-speed reset, hands-weapon guarantee and MapInv selection. These are copied into GameState before travel and restored after `PostLevelChange`, except where the first-level gating suppresses clothes restoration (`PS-04`).

`14_GAMESTATE_FLAG_FIELD_LEDGER.csv` (20 rows) is the authoritative flag ledger. It distinguishes `bChangeDayPostTravel`, `NextDay`, `CurrentDay`, `bFirstLevelOfDay`, `bFirstLevelOfGame`, `bStartDayPostTravel`, `startday`, `bLoadedSavedGame`, `bPreGameMode`, `bChangeDayForDebug`, `bTakePlayerInventory`, `bCrossOutErrandDuringLoad`, `ErrandCompletedDuringLoad`, `ErrandsCompletedToday`, `MostRecentGameSlot`, hater flags, apocalypse/time-stop, `bPlayerStarting`, `bPlayerInCell` and `bNiceDude`.

`ErrandsCompletedToday` is explicitly not a day counter. It is incremented on completion, reset on day commit, and re-incremented during replay (`GF-14`).

---

## 14. Scenario Reconciliation

`18_SCENARIO_RECONCILIATION.csv` contains 13 scenarios:

| Scenario | Day effect | Main result | Status |
|---|---|---|---|
| New game from menu | `CurrentDay=0` in `PostTravel` | first-game flags + first-day init | Confirmed script path |
| Normal next-day with travel | one commit in `PostTravel` | take/give + erase/replay + object restore | Confirmed script path |
| Counter-only next-day action | `IncrementDay` | no travel, no reset, no world transition | Confirmed script path |
| Same-day level travel | none | travel-inventory packaging + object restore | Confirmed script path |
| Telepad travel | none by telepad | nearby pawn capture + travel | Partially confirmed |
| Load save | none from `LoadGame` | loaded-state adoption + post-load restore | Partially confirmed |
| Start at selected day | `CurrentDay=startday` in `PostTravel` | loadout + earlier-day errand catch-up | Confirmed script path |
| Jail | none | arrest count, health clamp, transfer flag | Partially confirmed |
| Player death/respawn | unknown | not reconstructed | `NOT_VERIFIABLE` |
| Finished day / after final errand | none in `AtPlayerHouse` | time stop + finished-day URL | Partially confirmed |
| Debug day selection | commit only after `PostTravel` | debug flags + inventory clears | Confirmed script path (debug only) |
| Weekend/mode-specific | predicate values only | send/cross-out selection depends on unresolved helper polarity | Partially confirmed |
| First level after load | no additional day write | Dude branch selection | `NOT_VERIFIABLE` |

The most important reconciliation is between the two next-day paths: `ACTION_NextDayNoSend` calls `IncrementDay` and does not travel; `ACTION_SendPlayer` case 1 calls `SendPlayerToNextDay` and travels, with the actual commit in `PostTravel`. They must not be merged into a single “next day” mechanism (`DC-01`, `DC-02`, `DC-12`, `UR-14`).

---

## 15. Ordering Model and Native Gaps

`19_SEQUENCE_AND_ORDERING_MODEL.csv` records 17 ordered stages. The script-visible order inside the request is:

1. `P2Player.PreTravel` (line 106);
2. `GameState.PreLevelChange` (line 111);
3. `AddInventory(GameState)` (line 113);
4. load-screen selection and `SendPlayerEx` (lines 122–206);
5. `TheGameState=none` (lines 207–208).

The script-visible order inside the arrival commit is:

1. `PostLevelChange` (line 231);
2. `MostRecentGameSlot` restore (line 232);
3. `RestoreDayAndErrands` (line 233);
4. `RestoreAllTeleportedPawns` (line 234);
5. first-level inventory + daily clear (lines 236–240);
6. holiday/autosave tail (lines 248–266).

The native gaps are explicit:

- the super `SendPlayerEx` body;
- `SetClientTravel`/`LoadMap` execution;
- the actor loop that issues `TravelPreAccept`/`TravelPostAccept`;
- the relative order of `PostLoadGame` and `PostTravel`;
- runtime map-load success.

No claim in this report depends on a guessed native order. Where order matters and is not script-visible, the status is `UNRESOLVED` or `PARTIALLY_CONFIRMED`.

---

## 16. Traceability Accounting

`20_EVIDENCE_TRACEABILITY.csv` contains 45 unique trace IDs. Each row has:

- `source_exists` — `YES`/`NO`;
- `locator_resolution` — `RESOLVED`/`PARTIAL`/`UNRESOLVED`;
- `claim_support` — `SUPPORTS`/`PARTIAL`/`NOT_SUPPORTED`/`UNRESOLVED`;
- `unique_evidence_group` — repeated citations of one body share a group and are not counted as independent evidence.

Examples of the separation:

- A native stub can have `source_exists=YES`, `locator_resolution=RESOLVED`, and `claim_support=SUPPORTS (existence only)` — it proves a symbol/declaration, not behavior (`TR-WP03-013`, `TR-WP03-027`).
- `SaveCompletedErrand` has a resolved locator but only partial claim support because its decompiled signature lost parameters (`TR-WP03-002`).
- Phase 2 Final `CLM-0048` is `NOT_SUPPORTED (upgrade)`: the historical file is a locator, and WP03 found no new unique evidence to upgrade it (`TR-WP03-034`).

`21_LOCATOR_RESOLUTION_LEDGER.csv` records 25 locators, including 13 unresolved/partial items. The unresolved items are not hidden in prose; they are carried into `23_UNRESOLVED_REGISTER.csv`.

---

## 17. Unresolved Register

`23_UNRESOLVED_REGISTER.csv` contains 24 entries. The highest-impact items are:

| ID | Question | Status |
|---|---|---|
| UR-01 | Exact Dude first-level predicate (`CLM-0048`) | `OPEN_BLOCKED_BY_DECOMPILER` |
| UR-02 | Native `super.SendPlayerEx` behavior | `OPEN_BLOCKED_BY_NATIVE` |
| UR-03 | `TravelPreAccept`/`TravelPostAccept` dispatch set and order | `OPEN_BLOCKED_BY_NATIVE` |
| UR-04 | `PostLoadGame` vs `PostTravel` ordering | `OPEN_BLOCKED_BY_NATIVE` |
| UR-07 | `bStartDayPostTravel`/`startday` absent from current SQLite | `OPEN_BLOCKED_BY_DATA` |
| UR-08 | Decompiler helper identities | `OPEN_BLOCKED_BY_DECOMPILER` |
| UR-16 | Cross-day lifetime of triggers/weapons/powerups | `OPEN` |
| UR-18 | Object identity beyond key match | `OPEN_BLOCKED_BY_NATIVE` |
| UR-19 | Save serialization contract | `HANDED_OFF_TO_WP01` |
| UR-20 | Runtime travel success | `NOT_VERIFIABLE_WITHOUT_RUNTIME` |

These are genuine evidence limits, not defects in the scripts. They are the correct stopping point for a static, no-runtime work package.

---

## 18. Validation

`24_P3_WP03_VALIDATION.csv` records the validation checks. Only `PASS`, `FAIL` and `NOT_VERIFIABLE` are used. The checks cover:

- deliverable presence and CSV parseability;
- source inventory completeness and hash reproduction;
- protected and frozen input integrity;
- eight-boundary coverage;
- traceability column separation and unique-evidence grouping;
- preservation of Phase 2/WP01/WP02/errata statuses;
- manifest coverage and `sha256sum -c`;
- absence of `.usa`, game-process and protected-resource access.

The report acceptance status is `CLOSED_WITH_UNRESOLVED_EVIDENCE` because the static mechanism is reconstructed and validated, while native ordering, exact helper predicates, concrete data tables and runtime success remain unresolved. `PARTIAL` is not used as the overall acceptance status because the requested static deliverables are complete and internally validated; the unresolved items are explicitly enumerated and bounded.

---

## 19. Preservation of Prior Statuses

WP03 does not rewrite history:

- `WP01 = CLOSED_WITH_UNRESOLVED_EVIDENCE` — unchanged; its 10-entry manifest still verifies.
- `WP02 = CLOSED_WITH_UNRESOLVED_EVIDENCE` — unchanged; its 10-entry manifest still verifies.
- Phase 3.2 Errata = `CORRECTED_BY_ERRATA` — unchanged; its 10-entry manifest still verifies.
- Closure conformance = `PARTIAL` — unchanged.
- Phase 2 Final `CLM-0048`–`CLM-0052` remain excluded/`NOT_VERIFIABLE`; WP03 adds independent source traces but does not silently promote them.

No Phase 2 or Phase 3.2 artifact was modified. All new writes are inside `analysis/phase3/workstreams/P3-WP03-day-level-transition-state-continuity/`.

---

## 20. Conclusion and Recommended Next Work Package

WP03 establishes a static, boundary-separated model of day and level transition continuity:

- errand completion is a detection/record mechanism, not a day transition;
- `IncrementDay` is a counter-only update; `PostTravel` is the post-travel day commit;
- travel request, engine processing, pre-accept packaging and post-accept restoration are separate stages;
- first-level-of-day initialization is downstream of the day commit and performs the new-day wipe, starting inventory and daily clear;
- save loading uses travel but is not a day transition;
- object continuity is data-keyed, not pointer-preserving;
- native callback ordering and runtime success remain unproven.

**Recommended next work package:** `P3-WP04 — Native Travel Callback Ordering and Map-Load Boundary Verification`. It should target UR-02, UR-03, UR-04, UR-15, UR-18 and UR-20 with targeted native disassembly of the travel/callback dispatch path and, only if separately authorized, a runtime trace. It should not re-open save serialization (WP01) or actor lifecycle (WP02).

**Final confirmation:** no game was run; no gameplay experiment was performed; no `.usa` file was read, created or modified; no save file was read, created or modified; no game resource, database, WAL/SHM, UELib, Parser V2.1, ELF/`.u` package, or frozen Phase 2/3 artifact was modified.
