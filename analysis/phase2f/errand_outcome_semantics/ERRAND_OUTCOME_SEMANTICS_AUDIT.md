# POSTAL 2 v5100 — Errand Outcome Semantics Gap Closure

**Task ID:** ERRAND-OUTCOME-01  
**Workspace:** `/home/ou/Projects/postal_rebuilt`  
**Output directory:** `analysis/phase2f/errand_outcome_semantics/`  
**Mode:** Evidence-Based Static Reverse Engineering  
**Priority:** High  

---

## 1. Objective

Continue the research established by `analysis/phase2f/errand_day_acceptance_audit/` (Phase 2F-1). Investigate the unresolved outcome semantics of the POSTAL 2 v5100 Errand system: reward and consequence paths, failure and abandonment semantics, activation/deactivation/reset semantics, special and forced completion paths, weekend travel versus map-cross-out behavior, and the save/load persistence boundary.

This is a new, focused research task. It is **NOT** a declaration that Phase 2F-1 is complete.

---

## 2. Mandate and restrictions honored

- Target directory `analysis/phase2f/errand_outcome_semantics/` did not exist; creation authorized.
- Exactly eight deliverables created (Section 10).
- No existing file overwritten. No historical Phase 2F-1, Phase 2F-2, or Phase 2G artifact modified.
- `database/postal2_reverse.sqlite3` not opened writably; SHA-256 unchanged.
- Batch 09 remains NOT STARTED. 733 PENDING identities untouched.
- Parser V2.1 and importers not modified.
- No fresh package extraction; no UELib install/rebuild.
- `__NFUN_*` tokens never treated as confirmed call edges.
- No absent reward/failure path in one function generalized to the entire game.

---

## 3. Evidence sources used

Primary v5100 evidence (Tier 1 — decompiled bodies read directly with physical line ranges):

- `Postal2Game.ErrandBase`: CheckForCompletion, SetComplete, Activate, DeActivate, ForceCompletion, ForceUnCompletion, AddMyHaters, PostTravelSetComplete, PostTravelReset, IsActive, IsComplete, CheckForErrandUse, CheckForValidErrandGoals
- `Postal2Game.ErrandGoal` (base): CheckForCompletion, CheckForErrandUse, ForceCompletion
- `Postal2Game.DayBase`: CheckForErrandCompletion, CheckForErrandUse, CheckForValidErrandGoals, ActivateErrand, DeActivateErrand, PostTravelReset, NumActiveErrands, NumErrands, FindErrand, IsErrandComplete, TakeInventoryFromPlayer, AddInStartingInventory
- `Postal2Game.P2GameInfoSingle`: CheckForErrandCompletion, ActivateErrand, DeActivateErrand, SaveCompletedErrand, RestoreDayAndErrands, SetAllErrandsComplete, SetAllErrandsUnComplete, SetThisErrandComplete, SetThisDaysErrandsComplete, SetTodaysErrandsComplete, FindErrand, IsErrandActivate, IsErrandCompleted, PostLoadGame, SaveGame, PostTravel, SendPlayerTo, SendPlayerEx, SendPlayerLevelTransition, AtPlayerHouse, SendPlayerToNextDay, IncrementDay, SetDay, IsWeekend, WeekendGame, WeekendOnlyGame, TwoWeeksGame, PrepPickupsForErrands, CheckAchievments
- `Postal2Game.P2Player`: DisplayMapCrossOut, DisplayMapErrands, DudeTakeDonationMoney, DudeAskForMoney
- `Postal2Game.MapScreen`: ShowCrossOut, ShowErrands, FindUnrevealedErrand, BeginState_17
- `Postal2Game.P2Screen`: SendThePlayerTo, BeginState_4
- `Postal2Game.GameState`: PreLevelChange, PostLevelChange
- `MoreGame.ErrandGoalGetAmmoMax`: CheckForCompletion, ForceCompletion
- `MoreGame.ErrandGoalGetInvClass`: CheckForCompletion
- `MoreGame.ErrandGoalGetInvClassFromPerson`: CheckForCompletion
- `MoreGame.ErrandGoalGetPickup`: CheckForCompletion, CheckForErrandUse
- `MoreGame.ErrandGoalGiveInventory`: CheckForCompletion, CheckForErrandUse
- `MoreGame.ErrandGoalUseUpInventory`: CheckForCompletion, CheckForErrandUse, ValidClass
- `MoreGame.ErrandGoalDropOffPickup`: CheckForCompletion, CheckForErrandUse
- `MoreGame.ErrandGoalCompleteSuberrands`: CheckForCompletion
- `MoreGame.ErrandGoalKillMe`: CheckForCompletion
- `MoreGame.ErrandGoalTag`: CheckForCompletion
- `MoreGame.ErrandGoalTalkTo`: CheckForCompletion
- `MoreGame.ErrandGoalUrineQuotaMet`: CheckForCompletion
- `MoreGame.ACTION_Errand`: InitActionFor
- `AIPack.CashierController`: EndErrand
- `AIPack.BankTellerController`: TakePaymentFromDude.DudeErrandComplete
- `PLGame.PLGameInfo`: CheckForErrandCompletion, C4ErrandFix, RestoreDayAndErrands
- `PLGame.TWPGameInfo`: CheckForErrandCompletion

Reference corroboration (Tier 4 only): `ref/v1407-stp/`, `ref/v1407-kizoky/` — never used to establish v5100 behavior.

Previous audit used as research index: `analysis/phase2f/errand_day_acceptance_audit/PHASE2F1_ACCEPTANCE_AUDIT.md` and its five CSV deliverables.

---

## 4. Research Track A — Reward and Consequence Paths

### 4.1 Normal completion (ErrandBase.CheckForCompletion, lines 9-77)

Guards on `IsActive() && !bCompleted`, then ordered `Goals[]` scan. On first true goal:

| Effect | Target | Lines | Subtype scope |
|---|---|---|---|
| CompletionTrigger set | ErrandBase.CompletionTrigger | 25 | All |
| Haters added | GameState via AddHaters | 27-30 | Goals with HateClass != 'None' |
| Follow-on errand activated | DayBase.Errands[] via ActivateErrand | 32-35 | Goals with ActivateErrandName != "" |
| Dude comment adopted | ErrandBase.DudeCompletedComment | 37-40 | Goals with DudeCompletedComment != 'None' |
| Achievement evaluated | Player entry level | 42-49 | Goals with UnlockAchievement != 'None' (dedicated server only) |
| Travel URL adopted | P2GameInfoSingle.SendToURL | 51-62 | Goals with SendPlayerURL != "", else errand-level SendPlayerURL |
| Time-stop | GameState.TimeStop | 64-67 | Only when bCompletionCallsTime == true |

**No money, ammunition, weapon, inventory item, or health reward is granted in normal completion.** The only direct player-state mutation in normal completion is `TimeStop` (a time effect, not a reward).

### 4.2 Forced completion (ErrandBase.ForceCompletion, lines 9-31)

Sets `bCompleted = true`, then iterates all `Goals[]`:
- Calls `Goals[i].ForceCompletion(CurPlayer)` for each goal
- Calls `CurGameState.AddHaters(...)` for each goal with `HateClass != 'None'`

The only subclass overriding `ForceCompletion` with an actual effect is `MoreGame.ErrandGoalGetAmmoMax.ForceCompletion` (lines 9-30): grants max ammo via `P2AmmoInv(p2weap.AmmoType).AddAmmo(P2AmmoInv(p2weap.AmmoType).MaxAmmo)`. All other goal `ForceCompletion` implementations are inherited from `ErrandGoal.ForceCompletion` (lines 9-14), which is an empty body (`return;`).

### 4.3 Forced un-completion (ErrandBase.ForceUnCompletion, lines 9-30)

Sets `bCompleted = false`, then iterates all `Goals[]`:
- Calls `CurGameState.RemoveHaters(Goals[i].HateClass)` for each goal with `HateClass != 'None'`

Called from `P2GameInfoSingle.SetAllErrandsUnComplete()` (lines 9-42) for every errand on every day, then clears `CompletedErrands`.

### 4.4 Haters (ErrandBase.AddMyHaters, lines 9-29)

Iterates all goals, calls `CurGameState.AddHaters(...)` for each goal with `HateClass != 'None'`. Called from `P2GameInfoSingle.AddTodaysHaters` (referenced in PostTravel).

### 4.5 ErrandUse checks (ErrandBase.CheckForErrandUse, DayBase.CheckForErrandUse)

Both iterate their respective goal/errand lists calling `CheckForErrandUse(Other)` on each. `ErrandBase.CheckForErrandUse` sets `bUse = true` if any goal returns true. `DayBase.CheckForErrandUse` (called from `PrepPickupsForErrands`, line 17) sets `powerpick.bUseForErrands = true` if the day's errands recognize the pickup. Subclass `CheckForErrandUse` implementations:
- `ErrandGoalGetPickup.CheckForErrandUse` (lines 9-20): tag/class match check
- `ErrandGoalGiveInventory.CheckForErrandUse` (lines 9-20): class match check
- `ErrandGoalUseUpInventory.CheckForErrandUse` (lines 9-20): ValidClass check
- `ErrandGoalDropOffPickup.CheckForErrandUse` (lines 9-15): returns `false` always
- Base `ErrandGoal.CheckForErrandUse` (lines 9-15): returns `false` always

### 4.6 Money and health — no reward found

- `Postal2Game.P2Player.DudeTakeDonationMoney` (lines 9-14): empty stub (`return;` only).
- `Postal2Game.P2Player.DudeAskForMoney` (lines 9-14): empty stub (`return;` only).
- `AIPack.BankTellerController.TakePaymentFromDude.DudeErrandComplete` (lines 9-13): only `__NFUN_113__('WaitForCustomers')` state transition; no money effect.
- `AIPack.CashierController.EndErrand` (lines 9-26): calls `CheckForErrandCompletion` — a completion trigger, not a money grant.
- `2G inventory_economy/06_money_model.csv`: `CashierController.RecordMoneySpent` accumulates `MoneySpent` when `Spender.bPlayer` — unrelated to errand completion.

**No money or health reward exists anywhere in the inspected errand execution path.** This is stated as "no reward found in the inspected execution path," NOT as "no reward anywhere in the system," because exhaustive identity-safe proof of negative across all possible code paths is not possible from static extraction alone.

### 4.7 Achievement and time effects

- `ErrandBase.CheckForCompletion` lines 42-49: `EvaluateAchievement` for `UnlockAchievement` (dedicated server only).
- `P2GameInfoSingle.CheckAchievments` (lines 9-50): checks `FridayComplete`, `SundayComplete`, `GameComplete` achievements — game-level, not errand-specific.
- `ErrandBase.CheckForCompletion` lines 64-67: `CurGameState.TimeStop = Level.GetMillisecondsNow()` when `bCompletionCallsTime`.

---

## 5. Research Track B — Failure, Abandonment, and State Transitions

### 5.1 State model (from ErrandBase fields and methods)

| Field | Meaning |
|---|---|
| `bCompleted` | Errand is complete |
| `bActivated` | Errand is currently active |
| `bInitiallyActive` | Errand was active at day start |
| `bPremature` | Completion was premature |

`IsActive()` (lines 9-15): returns `bInitiallyActive || bActivated`  
`IsComplete()` (lines 9-15): returns `bCompleted`

### 5.2 State-transition matrix

See `01_errand_state_transition_matrix.csv`. Verified transitions:

| From | Trigger | To | Function |
|---|---|---|---|
| Inactive | ActivateErrand called | Active | ErrandBase.Activate (sets bActivated=true) |
| Active | DeActivateErrand called | Inactive | ErrandBase.DeActivate (sets bActivated=false, bInitiallyActive=false) |
| Active/Inactive | CheckForCompletion goal passes | Complete | ErrandBase.SetComplete (sets bCompleted=true) |
| Complete | ForceUnCompletion called | Incomplete | ErrandBase.ForceUnCompletion (sets bCompleted=false, removes haters) |
| Any | PostTravelReset called | Reset | ErrandBase.PostTravelReset (bCompleted=false, bActivated=bInitiallyActive, bPremature=false) |
| Complete (replay) | RestoreDayAndErrands replays CompletedErrands | Complete | ErrandBase.PostTravelSetComplete (sets bCompleted=true) |
| Active (replay) | RestoreDayAndErrands replays ActivatedErrands | Active | ErrandBase.Activate via DayBase.ActivateErrand |
| Inactive (replay) | RestoreDayAndErrands replays DeActivatedErrands | Inactive | ErrandBase.DeActivate via DayBase.DeActivateErrand |
| Any (forced) | ForceCompletion called | Complete | ErrandBase.ForceCompletion (sets bCompleted=true, calls all goals' ForceCompletion, adds haters) |

### 5.3 Collections (GameState)

| Collection | Type | Purpose |
|---|---|---|
| `CompletedErrands` | Array of {Day, Errand} | Historical record of completed errands; replay queue on load |
| `ActivatedErrands` | Array of {Day, Errand} | Record of activated errands; replay queue on load |
| `DeActivatedErrands` | Array of {Day, Errand} | Record of deactivated errands; replay queue on load |

`SaveCompletedErrand` (lines 9-18): appends {Day, Errand} to `CompletedErrands`.  
`P2GameInfoSingle.ActivateErrand` (lines 9-26): adds to `ActivatedErrands` after `DayBase.ActivateErrand`.  
`P2GameInfoSingle.DeActivateErrand` (lines 9-27): adds to `DeActivatedErrands` after `DayBase.DeActivateErrand`.

### 5.4 Failure and abandonment — not implemented

No `FAILED`, `ABANDONED`, or `CANCELLED` state exists in any errand body. No failure or abandonment transition is implemented. `DeActivateErrand` only clears activation flags (`bActivated=false`, `bInitiallyActive=false`); it does **not** mark the errand as failed. Deactivation is not failure.

`ErrandGoalDropOffPickup.CheckForErrandUse` always returns `false` — but this is a use-check, not a failure transition.

---

## 6. Research Track C — Weekend Travel and Map Cross-Out

### 6.1 Branch condition (P2GameInfoSingle.CheckForErrandCompletion, lines 35-47)

```
if (IsWeekend())
{
    if (SendToURL != "")
    {
        bCrossOutErrandDuringLoad = true;
        ErrandCompletedDuringLoad = Errand;
        SendPlayerTo(ThisPlayer, SendToURL);
    }
    else
    {
        ThisPlayer.DisplayMapCrossOut(Errand, CompletionTrigger);
    }
}
CheckForErrandCompletion(ThisPlayer, ThisPlayer, ThisPlayer.Pawn, ThisPlayer, false);  // recursion
```

**Verified:** When `IsWeekend()` is true AND `SendToURL` is set → `SendPlayerTo` (travel). Otherwise → `DisplayMapCrossOut`. Then recursion for multiple completions.

Identical bodies in `PLGame.PLGameInfo.CheckForErrandCompletion` (lines 47-60) and `PLGame.TWPGameInfo.CheckForErrandCompletion` (lines 47-60).

### 6.2 IsWeekend implementations

| Class | Package | Returns | Lines |
|---|---|---|---|
| `P2GameInfoSingle.IsWeekend` | Postal2Game | `false` (stub) | 9-15 |
| `AWGameSP.IsWeekend` | GameTypes | `true` | 9-15 |
| `TWPGameInfo.IsWeekend` | PLGame | `CurrentDay == 5 \|\| CurrentDay == 6` | — |
| `P2GameInfoSingle.WeekendGame` | Postal2Game | `false` (stub) | 9-15 |
| `P2GameInfoSingle.WeekendOnlyGame` | Postal2Game | `false` (stub) | 9-15 |
| `P2GameInfoSingle.TwoWeeksGame` | Postal2Game | `false` (stub) | 9-15 |

Base v5100 `Postal2Game.P2GameInfoSingle.IsWeekend` is a stub returning `false` — the weekend branch is unreachable in base game. `AWGameSP` and `TWPGameInfo` overrides exist in other packages.

### 6.3 DisplayMapCrossOut semantics (P2Player.DisplayMapCrossOut, lines 9-19)

1. Sets `bErrandCompleted = true`
2. Sets `CompletionTrigger = CompletionTrigger_In`
3. Calls `MyMapScreen.ShowCrossOut(ErrandIndex, SendToURL)`
4. Sets `CurrentScreen = MyMapScreen`
5. Calls `SetMyOldState()`
6. Calls `__NFUN_113__('WaitMapScreen')` — enters map screen state

**Presentation only** — sets flags, shows map screen with cross-out. Does not modify errand completion state beyond setting `bErrandCompleted` (a player/HUD flag, not the errand's `bCompleted`).

### 6.4 MapScreen.ShowCrossOut (lines 9-17)

Sets `PostRevealSendToURL = SendToURL` (line 17) — stores the URL for post-cross-out travel.

### 6.5 MapScreen.BeginState_17 (lines 9-13)

`SendThePlayerTo(PostRevealSendToURL, 'RevealPostSend')` — actual travel occurs **after** the cross-out map screen is shown.

### 6.6 SendPlayerTo (lines 9-210)

When `bCrossOutErrandDuringLoad` is true (weekend path): `P2Player(Player).DisplayMapCrossOut(ErrandCompletedDuringLoad, 'None', URL)` during load screen (line 193), else `SendPlayerEx(Player, URL)` for immediate travel.

### 6.7 Resolution of the historical contradiction

Phase 2F-2 §12 prose states weekend travel/cross-out but reads as if the condition were inverted. The actual bodies confirm: **weekend → travel (SendPlayerTo); non-weekend → cross-out (DisplayMapCrossOut)**. The body is authoritative; the §12 prose is defective. The discrepancy is documented but not repaired (per mandate).

**Both branches ultimately lead to travel:** weekend travels immediately with cross-out during load; non-weekend shows cross-out screen, then `BeginState_17` triggers `SendThePlayerTo` → `SendPlayerEx` → travel. The difference is presentation timing, not outcome equivalence — they are not equivalent outcomes (one shows cross-out before travel, one during load).

Remaining gaps: runtime weekend behavior not observable (base `IsWeekend` stub returns false); exact cross-out screen presentation timing not observable without execution.

---

## 7. Research Track D — Save/Load and Persistence Boundary

### 7.1 Runtime state update (in-memory only)

| Function | What it does | Lines |
|---|---|---|
| `ErrandBase.SetComplete` | Sets `bCompleted=true`, `bPremature=bPrematureIn` | 9-16 |
| `ErrandBase.ForceCompletion` | Sets `bCompleted=true`, calls all goals' ForceCompletion | 9-31 |
| `ErrandBase.ForceUnCompletion` | Sets `bCompleted=false`, removes haters | 9-30 |
| `ErrandBase.PostTravelReset` | Sets `bCompleted=false`, `bActivated=bInitiallyActive`, `bPremature=false` | 9-15 |
| `ErrandBase.PostTravelSetComplete` | Sets `bCompleted=true` | 9-13 |
| `SaveCompletedErrand` | Appends {Day, Errand} to `CompletedErrands` | 9-18 |
| `P2GameInfoSingle.ActivateErrand` | Calls `DayBase.ActivateErrand`, appends to `ActivatedErrands` | 9-26 |
| `P2GameInfoSingle.DeActivateErrand` | Calls `DayBase.DeActivateErrand`, appends to `DeActivatedErrands` | 9-27 |

### 7.2 State collection maintenance

`CompletedErrands`, `ActivatedErrands`, `DeActivatedErrands` are `GameState` arrays of structs with `{Day, Errand}` fields. They are maintained in memory during gameplay.

### 7.3 Serialization/write operation

`SaveGame` (lines 9-94): calls `ConsoleCommand("SaveGame <slot>")` — the actual disk serialization is engine-level (Unreal save system), **not present in extracted source**. `SaveCompletedErrand` does **not** write to disk; it only appends to the in-memory `CompletedErrands` list.

**`SaveCompletedErrand` is not, by name or body, proof of disk serialization.**

### 7.4 Deserialization/read operation

`PostLoadGame` (lines 9-39): calls `super.PostLoadGame()`, then `RestoreDayAndErrands()` (line 12). The actual disk read is engine-level (Unreal load system), not in extracted source.

### 7.5 Post-load replay/reconstruction

`RestoreDayAndErrands` (lines 9-65):
1. `Days[CurrentDay].PostTravelReset()` — sets `ActiveErrands = -1`
2. Per-errand `PostTravelReset()` — `bCompleted=false`, `bActivated=bInitiallyActive`, `bPremature=false`
3. `TheGameState.ErrandsCompletedToday = 0`
4. Replay `CompletedErrands` → `PostTravelSetComplete()` (sets `bCompleted=true`), increment `ErrandsCompletedToday` if same day
5. Replay `ActivatedErrands` → `ActivateErrand()` (sets `bActivated=true`)
6. Replay `DeActivatedErrands` → `DeActivateErrand()` (sets `bActivated=false`, `bInitiallyActive=false`)

**RestoreDayAndErrands is not, by name or body, proof of where its data came from.** The data comes from the engine-level save file; the function only replays in-memory collections.

### 7.6 Persistence boundary summary

| Layer | Present in extracted source? | Notes |
|---|---|---|
| Runtime state update | YES | SetComplete, ForceCompletion, PostTravelReset, etc. |
| State collection maintenance | YES | CompletedErrands, ActivatedErrands, DeActivatedErrands arrays |
| Serialization/write (disk) | NO | SaveGame calls ConsoleCommand("SaveGame ..."); engine-level |
| Deserialization/read (disk) | NO | PostLoadGame calls engine load; engine-level |
| Post-load replay | YES | RestoreDayAndErrands replays three collections |

---

## 8. Conclusion

The errand outcome system in v5100 implements:

1. **Completion** with ordered goal scan and effects (haters, follow-on, comment, achievement, URL, time-stop) — but **no money/inventory/weapon/health reward** in normal completion.
2. **Forced completion** with max ammo grant only for `ErrandGoalGetAmmoMax`; all other goals use the empty base `ForceCompletion`.
3. **Forced un-completion** that removes haters and clears `bCompleted`.
4. **Activation/deactivation** as boolean flag flips, **not** failure/abandonment. No FAILED or ABANDONED state exists.
5. **Weekend travel vs. cross-out** split confirmed in bodies; base `IsWeekend` stub returns false so the weekend branch is unreachable in base game.
6. **Save/load** as runtime state collection + post-load replay; actual disk serialization is engine-level and outside extracted source.

Overall result: **OUTCOME MECHANISMS PARTIALLY RECONSTRUCTED**. Normal completion effects and state transitions are CONFIRMED; reward scope is bounded (no money/health/inventory/weapon reward found); failure/abandonment is confirmed ABSENT from the implementation; weekend branch condition is CONFIRMED but runtime-unobservable; persistence boundary between runtime replay and engine-level serialization is explicitly delimited.

Phase 2F-1 is **NOT** declared COMPLETE.

---

## 9. Deliverables

| # | File |
|---|---|
| 1 | `ERRAND_OUTCOME_SEMANTICS_AUDIT.md` (this report) |
| 2 | `01_errand_state_transition_matrix.csv` |
| 3 | `02_reward_effect_ledger.csv` |
| 4 | `03_failure_deactivation_ledger.csv` |
| 5 | `04_weekend_travel_crossout_trace.csv` |
| 6 | `05_source_trace_index.csv` |
| 7 | `06_validation_checks.csv` |
| 8 | `07_sha256_manifest.sha256` |
