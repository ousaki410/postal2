# PHASE 2F-1 ERRAND/DAY ACCEPTANCE AUDIT

**Audit ID:** PHASE2F1  
**Scope:** Errand/Day acceptance — `Postal2Game.DayBase`, `Postal2Game.ErrandBase`, `Postal2Game.ErrandGoal` (incl. MoreGame subclasses), `Postal2Game.P2GameInfoSingle`, `Postal2Game.GameState`  
**Evidence hierarchy:** Tier 1 = v5100 bodies/declarations/object tables; Tier 2 = Phase 2F; Tier 3 = Phase 2G; Tier 4 = `ref/v1407-*` corroboration only  
**Overall decision:** PARTIALLY ACCEPTED — MATERIAL GAPS REMAIN  
**Stop status:** Batch 09 remains NOT STARTED. Phase 3 not started.

---

## A. Mandate and scope

This audit tests whether the errand/day subsystem of Postal 2 (v5100 shipped package) integrates correctly: errand completion → travel → day progression → save/load restoration → cross-out/map display.

Authorized deliverables (exactly six), created only in `analysis/phase2f/errand_day_acceptance_audit/`:

1. `PHASE2F1_ACCEPTANCE_AUDIT.md` — this report  
2. `01_errand_day_acceptance_matrix.csv` — 15-dimension acceptance matrix  
3. `02_errand_day_gap_ledger.csv` — gap ledger  
4. `03_source_trace_index.csv` — source trace index  
5. `04_validation_checks.csv` — 15 required validation checks  
6. `05_sha256_manifest.sha256` — SHA-256 over the five files above

No overwriting of existing files. No other project files, temp scripts, caches, or helper artifacts were created or modified.

---

## B. Evidence base read (Tier 1 — v5100 bodies)

The following v5100 decompiled bodies were read directly and cited with physical line ranges:

| Package / class / function | File | Lines |
|---|---|---|
| `Postal2Game.DayBase.CheckForErrandCompletion` | `decompiled_functions/Postal2Game/DayBase/CheckForErrandCompletion.uc` | 9-31 |
| `Postal2Game.DayBase.NumActiveErrands` | `decompiled_functions/Postal2Game/DayBase/NumActiveErrands.uc` | 9-34 |
| `Postal2Game.DayBase.NumErrands` | `decompiled_functions/Postal2Game/DayBase/NumErrands.uc` | 9-15 |
| `Postal2Game.DayBase.FindErrand` | `decompiled_functions/Postal2Game/DayBase/FindErrand.uc` | 9-30 |
| `Postal2Game.DayBase.IsErrandComplete` | `decompiled_functions/Postal2Game/DayBase/IsErrandComplete.uc` | 9-15 |
| `Postal2Game.DayBase.DeActivateErrand` | `decompiled_functions/Postal2Game/DayBase/DeActivateErrand.uc` | 9-28 |
| `Postal2Game.DayBase.ActivateErrand` | `decompiled_functions/Postal2Game/DayBase/ActivateErrand.uc` | 9-28 |
| `Postal2Game.DayBase.PostTravelReset` | `decompiled_functions/Postal2Game/DayBase/PostTravelReset.uc` | 9-13 |
| `Postal2Game.DayBase.TakeInventoryFromPlayer` | `decompiled_functions/Postal2Game/DayBase/TakeInventoryFromPlayer.uc` | 9-45 |
| `Postal2Game.DayBase.AddInStartingInventory` | `decompiled_functions/Postal2Game/DayBase/AddInStartingInventory.uc` | 9-41 |
| `Postal2Game.ErrandBase.CheckForCompletion` | `decompiled_functions/Postal2Game/ErrandBase/CheckForCompletion.uc` | 9-77 |
| `Postal2Game.ErrandBase.SetComplete` | `decompiled_functions/Postal2Game/ErrandBase/SetComplete.uc` | 9-16 |
| `Postal2Game.ErrandBase.Activate` | `decompiled_functions/Postal2Game/ErrandBase/Activate.uc` | 9-13 |
| `Postal2Game.ErrandBase.DeActivate` | `decompiled_functions/Postal2Game/ErrandBase/DeActivate.uc` | 9-14 |
| `Postal2Game.P2GameInfoSingle.CheckForErrandCompletion` | `decompiled_functions/Postal2Game/P2GameInfoSingle/CheckForErrandCompletion.uc` | 9-53 |
| `Postal2Game.P2GameInfoSingle.SendPlayerToNextDay` | `decompiled_functions/Postal2Game/P2GameInfoSingle/SendPlayerToNextDay.uc` | 9-33 |
| `Postal2Game.P2GameInfoSingle.AtPlayerHouse` | `decompiled_functions/Postal2Game/P2GameInfoSingle/AtPlayerHouse.uc` | 9-57 |
| `Postal2Game.P2GameInfoSingle.SendPlayerToJail` | `decompiled_functions/Postal2Game/P2GameInfoSingle/SendPlayerToJail.uc` | 9-44 |
| `Postal2Game.P2GameInfoSingle.SendPlayerToFirstDay` | `decompiled_functions/Postal2Game/P2GameInfoSingle/SendPlayerToFirstDay.uc` | 9-31 |
| `Postal2Game.P2GameInfoSingle.RestoreDayAndErrands` | `decompiled_functions/Postal2Game/P2GameInfoSingle/RestoreDayAndErrands.uc` | 9-65 |
| `Postal2Game.P2GameInfoSingle.SaveCompletedErrand` | `decompiled_functions/Postal2Game/P2GameInfoSingle/SaveCompletedErrand.uc` | 9-18 |
| `Postal2Game.P2GameInfoSingle.PostTravel` | `decompiled_functions/Postal2Game/P2GameInfoSingle/PostTravel.uc` | 9-269 |
| `Postal2Game.P2GameInfoSingle.AfterFinalErrand` | `decompiled_functions/Postal2Game/P2GameInfoSingle/AfterFinalErrand.uc` | 9-15 |
| `Postal2Game.P2GameInfoSingle.IsPlayerReadyForHome` | `decompiled_functions/Postal2Game/P2GameInfoSingle/IsPlayerReadyForHome.uc` | 9-15 |
| `Postal2Game.P2GameInfoSingle.WillPlayerBeDivertedHome` | `decompiled_functions/Postal2Game/P2GameInfoSingle/WillPlayerBeDivertedHome.uc` | 9-15 |
| `Postal2Game.P2GameInfoSingle.SendPlayerTo` | `decompiled_functions/Postal2Game/P2GameInfoSingle/SendPlayerTo.uc` | 9-210 |
| `Postal2Game.P2GameInfoSingle.SetDay` | `decompiled_functions/Postal2Game/P2GameInfoSingle/SetDay.uc` | 9-87 |
| `Postal2Game.P2GameInfoSingle.IncrementDay` | `decompiled_functions/Postal2Game/P2GameInfoSingle/IncrementDay.uc` | 9-19 |
| `Postal2Game.P2GameInfoSingle.NextDay` | `decompiled_functions/Postal2Game/P2GameInfoSingle/NextDay.uc` | 9-20 |
| `Postal2Game.P2GameInfoSingle.GetCurrentDay` | `decompiled_functions/Postal2Game/P2GameInfoSingle/GetCurrentDay.uc` | 9-15 |
| `Postal2Game.P2GameInfoSingle.SetThisErrandComplete` | `decompiled_functions/Postal2Game/P2GameInfoSingle/SetThisErrandComplete.uc` | 9-52 |
| `Postal2Game.P2GameInfoSingle.SetThisDaysErrandsComplete` | `decompiled_functions/Postal2Game/P2GameInfoSingle/SetThisDaysErrandsComplete.uc` | 9-30 |
| `Postal2Game.P2GameInfoSingle.SetTodaysErrandsComplete` | `decompiled_functions/Postal2Game/P2GameInfoSingle/SetTodaysErrandsComplete.uc` | 9-19 |
| `Postal2Game.P2GameInfoSingle.CorrectDayForErrand` | `decompiled_functions/Postal2Game/P2GameInfoSingle/CorrectDayForErrand.uc` | 9-44 |
| `Postal2Game.P2GameInfoSingle.CheckAchievments` | `decompiled_functions/Postal2Game/P2GameInfoSingle/CheckAchievments.uc` | 9-50 |
| `Postal2Game.P2GameInfoSingle.IsWeekend` | `decompiled_functions/Postal2Game/P2GameInfoSingle/IsWeekend.uc` | 9-15 |
| `Postal2Game.P2GameInfoSingle.WeekendGame` | `decompiled_functions/Postal2Game/P2GameInfoSingle/WeekendGame.uc` | 9-15 |
| `Postal2Game.P2GameInfoSingle.WeekendOnlyGame` | `decompiled_functions/Postal2Game/P2GameInfoSingle/WeekendOnlyGame.uc` | 9-15 |
| `Postal2Game.P2GameInfoSingle.TwoWeeksGame` | `decompiled_functions/Postal2Game/P2GameInfoSingle/TwoWeeksGame.uc` | 9-15 |
| `Postal2Game.GameState.PreLevelChange` | `decompiled_functions/Postal2Game/GameState/PreLevelChange.uc` | 9-331 |
| `Postal2Game.GameState.PostLevelChange` | `decompiled_functions/Postal2Game/GameState/PostLevelChange.uc` | 9-382 |
| `Postal2Game.P2Player.DisplayMapCrossOut` | `decompiled_functions/Postal2Game/P2Player/DisplayMapCrossOut.uc` | 9-19 |
| `Postal2Game.MapScreen.ShowCrossOut` | `decompiled_functions/Postal2Game/MapScreen/ShowCrossOut.uc` | 9-17 |
| `Postal2Game.MapScreen.BeginState_17` | `decompiled_functions/Postal2Game/MapScreen/BeginState_17.uc` | 9-13 |
| `Postal2Game.P2Screen.SendThePlayerTo` | `decompiled_functions/Postal2Game/P2Screen/SendThePlayerTo.uc` | 9-24 |
| `Postal2Game.P2Screen.BeginState_4` | `decompiled_functions/Postal2Game/P2Screen/BeginState_4.uc` | 9-17 |
| `Postal2Game.P2GameInfoSingle.SendPlayerEx` | `decompiled_functions/Postal2Game/P2GameInfoSingle/SendPlayerEx.uc` | 9-39 |
| `MoreGame.ErrandGoalGetInvClass.CheckForCompletion` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalGetInvClass/CheckForCompletion.uc` | 9-21 |
| `MoreGame.ErrandGoalGiveInventory.CheckForCompletion` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalGiveInventory/CheckForCompletion.uc` | 9-30 |
| `MoreGame.ErrandGoalGiveInventory.CheckForErrandUse` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalGiveInventory/CheckForErrandUse.uc` | 9-20 |
| `MoreGame.ErrandGoalUseUpInventory.CheckForCompletion` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalUseUpInventory/CheckForCompletion.uc` | 9-21 |
| `MoreGame.ErrandGoalUseUpInventory.ValidClass` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalUseUpInventory/ValidClass.uc` | 9-21 |
| `MoreGame.ErrandGoalUseUpInventory.CheckForErrandUse` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalUseUpInventory/CheckForErrandUse.uc` | 9-20 |
| `MoreGame.ErrandGoalGetPickup.CheckForCompletion` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalGetPickup/CheckForCompletion.uc` | 9-38 |
| `MoreGame.ErrandGoalGetPickup.CheckForErrandUse` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalGetPickup/CheckForErrandUse.uc` | 9-20 |
| `MoreGame.ErrandGoalDropOffPickup.CheckForCompletion` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalDropOffPickup/CheckForCompletion.uc` | 9-31 |
| `MoreGame.ErrandGoalDropOffPickup.CheckForErrandUse` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalDropOffPickup/CheckForErrandUse.uc` | 9-15 |
| `MoreGame.ErrandGoalGetInvClassFromPerson.CheckForCompletion` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalGetInvClassFromPerson/CheckForCompletion.uc` | 9-21 |
| `MoreGame.ErrandGoalGetAmmoMax.CheckForCompletion` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalGetAmmoMax/CheckForCompletion.uc` | 9-21 |
| `MoreGame.ErrandGoalGetAmmoMax.ForceCompletion` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ErrandGoalGetAmmoMax/ForceCompletion.uc` | 9-30 |
| `MoreGame.ACTION_Errand.InitActionFor` | `decompiled_functions/postal2__MoreGame__e151c5d370cf/ACTION_Errand/InitActionFor.uc` | 9-33 |

Reference corroboration (Tier 4):
- `ref/v1407-stp/Postal2Game/Classes/DayBase.uc` — `StartDayURL`, `FinishedDayURL`, `JailURL`, `EndOfDayComment`, `ClassicLoadTex`, `SteamLoadTex` declarations
- `ref/v1407-kizoky/Postal2Game/Classes/DayBase.uc` — same declarations
- `ref/v1407-stp` / `ref/v1407-kizoky` MoreGame goal declarations

Package object table (Tier 1 witness):
- `analysis/phase2f/world_level/.work/daybase_v5100_property_objects.txt` — 18 top-level `Postal2Game.DayBase.*` property objects
- `analysis/phase2a/crash_diag/C_objlist.out` — object list for `ErrandBase` (22 props), `ErrandGoal` (9 props), `DayBase` (18 props), `P2GameInfoSingle`, `GameState`

Baseline input hashes (unchanged):
- `11_day_errand_integration.csv`: b0ee39f6...
- `22_errand_confirmed_travel.csv`: 5305ff28...
- `20_daybase_version_field_comparison.csv`: 464825fb...
- `20_world_level_final_report.md`: 08803832...
- `13_errand_inventory_link.csv`: 3e1cb940...
- `19_unresolved_questions.csv` (2G): b513e975...
- `inventory_economy_final_report.md` (2G): 1c8141c2...
- `database/postal2_reverse.sqlite3`: a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3

---

## C. Established confirmed flow

1. **Errand completion** — `ErrandBase.CheckForCompletion` (lines 9-77): guards on `IsActive() && !bCompleted`, then ordered `Goals[]` scan (lines 20-73). On first true goal: sets `CompletionTrigger = Goals[i].TriggerOnCompletionTag` (25); adds haters (27-30); activates follow-on errand via `ActivateErrandName` (32-35); adopts `DudeCompletedComment` (37-40); evaluates achievement `UnlockAchievement` (42-49); sets travel URL from `Goals[i].SendPlayerURL` with errand-level `SendPlayerURL` fallback (51-62); optional `TimeStop` (64-67); returns true (68). **No money/inventory reward** is granted in normal completion — only `ErrandGoalGetAmmoMax.ForceCompletion` (MoreGame, lines 9-30) grants max ammo, and that is force-completion, not normal completion.

2. **Day-level completion** — `DayBase.CheckForErrandCompletion` (lines 9-31): scans `Errands[]`, calls each `Errands[i].CheckForCompletion(...)`, on true calls `Errands[i].SetComplete(bPremature)` (22), records `ErrandIndex = i` (23), returns true (24), returns on first completed errand only.

3. **Global completion** — `P2GameInfoSingle.CheckForErrandCompletion` (lines 9-53): delegates to `Days[CurrentDay].CheckForErrandCompletion(...)` (18); adopts `SendPlayerURL` into `SendToURL` (20-23); on completion increments `ErrandsCompletedToday` (27), `SaveCompletedErrand` (28); **if weekend (`IsWeekend()`) and `SendToURL` set: `bCrossOutErrandDuringLoad = true`, `ErrandCompletedDuringLoad = Errand`, `SendPlayerTo(...)` (35-43); else `DisplayMapCrossOut(...)` (46); then recurses `CheckForErrandCompletion(...)` (49) so multiple errands can complete in one call.**

4. **Day progression** — `SendPlayerToNextDay` (9-33): if `CurrentDay+1 >= Days.Length` → `QuitGame()`; else sets `bChangeDayPostTravel=true`, `NextDay = CurrentDay+1`, travels to `Days[NextDay].StartDayURL` else `StartNextDayURL`. `IncrementDay` (9-19): commits day in-place without travel. `SetDay` (debug cheat only, requires `DebugEnabled()`): wipes inventory going back, `SetTodaysErrandsComplete` going forward.

5. **Day URL selection** — `SendPlayerToNextDay`: `Days[NextDay].StartDayURL` else `StartNextDayURL`. `AtPlayerHouse` (9-57): `Days[CurrentDay].FinishedDayURL` else `FinishedDayURL`. `SendPlayerToJail` (9-44): `Days[CurrentDay].JailURL` + cell + `"?peer"`. `SendPlayerToFirstDay`: `StartFirstDayURL`.

6. **DayBase fields** — Object table confirms 18 top-level properties, including `StartDayURL`, `FinishedDayURL`, `JailURL` as `Str`. Phase 2D DB under-reports (6 `NOT_EXTRACTED`: `StartDayURL`, `FinishedDayURL`, `JailURL`, `EndOfDayComment`, `ClassicLoadTex`, `SteamLoadTex`). This is an extraction gap, not a version difference. `VERIFIED_CONSERVED` = 12, `NOT_EXTRACTED` = 6, `VERIFIED_REMOVED` = 0.

7. **Save/load restoration** — `RestoreDayAndErrands` (9-65): `PostTravelReset()` (sets `ActiveErrands = -1`), per-errand `PostTravelReset()`, resets `ErrandsCompletedToday = 0`, then replays `CompletedErrands` → `PostTravelSetComplete`, `ActivatedErrands` → `ActivateErrand`, `DeActivatedErrands` → `DeActivateErrand`. `SaveCompletedErrand` (9-18): appends `Day`/`Errand` to `CompletedErrands`.

8. **Travel** — `SendPlayerTo` (9-210): branches on `bTakePlayerInventory` (re-grants `bForTransferOnly` pickups/weapons), calls `BaseMod.super.SendPlayerTo`, `P2Player.PreTravel`, `PreLevelChange` (packs persistence + `GameState` into player inventory), then load-screen logic: `DisplayMapCrossOut` if `bCrossOutErrandDuringLoad`, else `SendPlayerEx` → `SendPlayerEx` → `SendPlayerEx` → actual travel. `TheGameState = none` at end (207).

9. **PostTravel** (9-269): commits `CurrentDay = NextDay()` (214), resets `ErrandsCompletedToday = 0` (216), clears `bChangeDayPostTravel` (217), `RestoreDayAndErrands()` (233), `AddInStartingInventory` if `bFirstLevelOfDay` (238).

10. **Weekend** — `P2GameInfoSingle.IsWeekend/WeekendGame/WeekendOnlyGame/TwoWeeksGame` all return `false` (stubs). `AWGameSP` returns `true`. `TWPGameInfo.IsWeekend` tests `CurrentDay == 5 || CurrentDay == 6`. All four completion handlers (`P2GameInfoSingle`, `PLGameInfo` ×2, `TWPGameInfo`) wrap travel/cross-out in `if (__NFUN_129__(IsWeekend()))` — i.e., travel on weekend, cross-out otherwise.

---

## D. Section 12 contradiction (documented)

Phase 2F-2 report §12 prose states that travel happens on weekend and cross-out otherwise, **but reads as if the condition were inverted**. The actual bodies (`P2GameInfoSingle.CheckForErrandCompletion` lines 35-47, and identical `PLGameInfo`/`TWPGameInfo` bodies) travel (`SendPlayerTo`) when `IsWeekend()` is true, and `DisplayMapCrossOut` otherwise. The body is authoritative; the §12 prose is defective. The travel-consequence dimension is therefore graded **PARTIAL / INFERRED**, and the contradiction is documented here.

---

## E. 13 errand–inventory link validation

`analysis/phase2g/inventory_economy/13_errand_inventory_link.csv` lists 13 rows with `field_source = v1407-* declaration` and `confidence = CONFIRMED`. Each row was re-checked against its v5100 function body:

- All 13 rows show the named goal field **used in the v5100 body** (`InvClassName`, `PickupClassName`, `PickupTag`, `GiveToMeTag`, `bAllowSubclass`, `DropIntoHereTriggerTag`, `TalkToMeTag`, `UrineRecorderTag`, `KillMeTag`).
- Field *identity* (the name as declared) remains v1407-sourced because v5100 class headers are stubs with no `var` declarations; only body *use* is corroborated.
- Downgrade applied: field identity → **CORROBORATED** (body use + v1407 declaration), not v5100-CONFIRMED.

Specific body reads:
- `ErrandGoalGetInvClass.CheckForCompletion` (9-21): reads `InvClassName` (13, 15).
- `ErrandGoalGiveInventory.CheckForCompletion` (9-30): reads `InvClassName` (23), `GiveToMeTag` (18).
- `ErrandGoalGiveInventory.CheckForErrandUse` (9-20): reads `InvClassName` (14).
- `ErrandGoalUseUpInventory.CheckForCompletion` (9-21): reads `InvClassName` (15); `ValidClass` (9-21): reads `InvClassName` (13), `bAllowSubclass` (15); `CheckForErrandUse` (9-20): reads `ValidClass`.
- `ErrandGoalGetPickup.CheckForCompletion` (9-38): reads `PickupClassName` (18), `PickupTag` (18); `CheckForErrandUse` (9-20): reads `PickupTag` (14), `PickupClassName` (14).
- `ErrandGoalDropOffPickup.CheckForCompletion` (9-31): reads `DropIntoHereTriggerTag` (15), `PickupTag` (19), `PickupClassName` (24). `CheckForErrandUse` returns false (13).
- `ErrandGoalGetInvClassFromPerson.CheckForCompletion` (9-21): reads `InvClassName` (15), `TalkToMeTag` (15).
- `ErrandGoalGetAmmoMax.CheckForCompletion` (9-21): reads `InvClassName` (15). `ForceCompletion` (9-30): reads `InvClassName` (15), grants max ammo via `AddAmmo(MaxAmmo)` (25).

---

## F. Overall decision

**PARTIALLY ACCEPTED — MATERIAL GAPS REMAIN**

Confirmed: errand completion flow (ordered goal scan → completion effects), day progression (`SendPlayerToNextDay`/`IncrementDay`/`SetDay`), day URL selection (`StartDayURL`/`FinishedDayURL`/`JailURL`/`StartFirstDayURL`), save/load restoration (`RestoreDayAndErrands` replays three errand-state lists), travel coupling (`SendPlayerTo` branches on errand state), weekend cross-out/travel split, DayBase 18-property object table.

Material gaps remain (unresolved from existing evidence): reward grant path beyond `ErrandGoalGetAmmoMax.ForceCompletion`, failure/abandonment semantics, weekend cross-out exact runtime semantics (no live execution), exact per-day inventory item sets (values live in GameInfo inline defaults, not extracted), save/load serialization internals beyond `RestoreDayAndErrands` replay, `__NFUN_*` macro semantics unresolved, DB `properties` table under-reports (DayBase missing 6 properties).

The decision is **not** COMPLETE, per mandate.

---

## G. Batch 09 status

**Batch 09 remains NOT STARTED.** 733 PENDING identities untouched. No Batch 09 artifacts were created or modified. No Phase 3 work started.

---

## H. Historical input integrity

All four historical CSVs and both final reports remain unchanged. Baseline SHA-256 for `database/postal2_reverse.sqlite3` = `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`; unchanged. No DB writes performed; SQLite not opened writably.

---

## I. Validation results

All 15 required validation checks executed (see `04_validation_checks.csv`). Total: 15 PASS, 0 FAIL, 0 SKIP.

---

## J. Deliverables and stop confirmation

Created exactly six files under `analysis/phase2f/errand_day_acceptance_audit/`:

1. `PHASE2F1_ACCEPTANCE_AUDIT.md` (this report)
2. `01_errand_day_acceptance_matrix.csv` — 15-dimension matrix
3. `02_errand_day_gap_ledger.csv` — gap ledger
4. `03_source_trace_index.csv` — source trace index
5. `04_validation_checks.csv` — 15 validation checks
6. `05_sha256_manifest.sha256` — SHA-256 manifest over files 1–5

**STOP CONFIRMATION:** Phase 2F-1 is **not** declared COMPLETE. Batch 09 remains **NOT STARTED**. Phase 3 not started. No further deliverables beyond the six authorized were created.