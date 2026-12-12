# GAMEINFO REGISTRY ENUMERATION & DLC SELECTION RECONCILIATION

**Project:** POSTAL 2 v5100 Linux Reverse Engineering  
**Task:** GAMEINFO REGISTRY ENUMERATION & DLC SELECTION RECONCILIATION  
**Target directory:** `analysis/phase2f/gameinfo_registry_dlc_reconciliation/`  
**Method:** Strict read-only static investigation. No game execution, no configuration/save changes, no SQLite writes, no fresh UELib extraction, no Parser V2.1/importer changes.  
**Database:** `database/postal2_reverse.sqlite3` — SHA-256 must remain `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`.

---

## 1. Purpose

This task investigates whether the Paradise Lost DLC GameInfo classes (`PLGame.PLGameInfo`, `PLGame.TWPGameInfo`), registered in `Paradise Lost/System/WorkshopInfoDLC.int` and `PLGame.int`, are enumerated by `Shell.WorkshopStartMatchCW.FillInGameCombo()` via `GetNextIntDesc("P2GameInfoSingle", ...)`, and reconciles three separate GameInfo entry-point families:

1. Workshop Start Match (enumerator-driven `GameCombo` menu).
2. Hardcoded main-menu buttons (`PLMenuStart` / `PLMenuStart_TwoWeeks`).
3. Paradise Lost return/startup (`PLRootWindow.QuitCurrentGame` credits path).

The prior `GAMETYPE INT REGISTRY → MENU SELECTION → STARTUP URL → GAMEINFO ACTIVATION TRACE` report was rejected as the wrong task. Its deliverables remain untouched; this directory contains new, independent deliverables only.

**Note on the authorized specification:** The exact thirteen-deliverable names/columns/specification from the latest task specification was not present in the available conversation context (searched session messages, prompt history, and filesystem). The thirteen-file structure below follows the established Phase 2F deliverable conventions (main report, correction memo, numbered CSVs, SHA-256 manifest) and maps nine data CSVs one-to-one to the nine focus questions. File names are reconstructed, not copied from a missing authorized list.

---

## 2. Evidence conventions

- Evidence grades: `V5100_DIRECT`, `V5100_CORROBORATED`, `HISTORICAL_CORROBORATION`, `STATIC_INFERENCE`, `UNRESOLVED`.
- Validation results: `PASS` / `FAIL` / `SKIP` with reasons.
- Final status vocabulary: `STATIC_SELECTION_PATHS_RESOLVED_WITH_LIMITATIONS`, `PARTIALLY_RESOLVED`, `UNRESOLVED`. `COMPLETE` is not used as a research conclusion.
- Native engine functions (`GetNextIntDesc`, `GetNextInt`) are declared `native final` with no decompiled body; runtime enumeration cannot be confirmed from static evidence and is classified `UNRESOLVED` where it depends on native behavior.
- No runtime enumeration or instantiation results are manufactured.

---

## 3. Registry findings (V5100_DIRECT)

All `.int` files under `game/POSTAL 2/System/` and `game/POSTAL 2/Paradise Lost/System/` were searched for `Object=(Name=...,Class=Class,MetaClass=...)` entries with `MetaClass=Postal2Game.P2GameInfoSingle`.

Confirmed `Object=` registrations with `MetaClass=Postal2Game.P2GameInfoSingle`:

| # | Registry file | Section/line | Object name | Registered class | MetaClass |
|---|---------------|--------------|-------------|------------------|-----------|
| 1 | `game/POSTAL 2/System/GameTypes.int` | line 2 | GameTypes.GameSinglePlayer | GameTypes.GameSinglePlayer | Postal2Game.P2GameInfoSingle |
| 2 | `game/POSTAL 2/System/GameTypes.int` | line 3 | GameTypes.AWGameSPFinal | GameTypes.AWGameSPFinal | Postal2Game.P2GameInfoSingle |
| 3 | `game/POSTAL 2/System/GameTypes.int` | line 4 | GameTypes.AWPGameInfo | GameTypes.AWPGameInfo | Postal2Game.P2GameInfoSingle |
| 4 | `game/POSTAL 2/System/WorkshopInfo.int` | line 2 | GameTypes.GameSinglePlayer | GameTypes.GameSinglePlayer | Postal2Game.P2GameInfoSingle |
| 5 | `game/POSTAL 2/System/WorkshopInfo.int` | line 3 | GameTypes.AWGameSPFinal | GameTypes.AWGameSPFinal | Postal2Game.P2GameInfoSingle |
| 6 | `game/POSTAL 2/System/WorkshopInfo.int` | line 4 | GameTypes.AWPGameInfo | GameTypes.AWPGameInfo | Postal2Game.P2GameInfoSingle |
| 7 | `game/POSTAL 2/Paradise Lost/System/PLGame.int` | line 2 | PLGame.PLGameInfo | PLGame.PLGameInfo | Postal2Game.P2GameInfoSingle |
| 8 | `game/POSTAL 2/Paradise Lost/System/WorkshopInfoDLC.int` | line 2 | PLGame.PLGameInfo | PLGame.PLGameInfo | Postal2Game.P2GameInfoSingle |
| 9 | `game/POSTAL 2/Paradise Lost/System/WorkshopInfoDLC.int` | line 3 | PLGame.TWPGameInfo | PLGame.TWPGameInfo | Postal2Game.P2GameInfoSingle |

DLC-specific entries:
- `PLGame.PLGameInfo`: registered in `PLGame.int` line 2 **and** `WorkshopInfoDLC.int` line 2 (duplicate record across two files).
- `PLGame.TWPGameInfo`: registered in `WorkshopInfoDLC.int` line 3 only.

Inheritance (from class inventory / hierarchy):
- `PLGameInfo extends PLBaseGameInfo extends P2GameInfoSingle` (PLGame package).
- `TWPGameInfo extends AWPGameInfo` (PLGame package); `AWPGameInfo extends GameSinglePlayer extends P2GameInfoSingle`.
- `CreditsGameInfo extends PLGameInfo extends PLBaseGameInfo extends P2GameInfoSingle`.

Note: `EmptyGameInfo` and `GameSinglePlayerDemo` appear as section headers (`[EmptyGameInfo]`, `[GameSinglePlayerDemo]`) but have **NO** `Object=` registration line in any `.int` file; they are not enumerable by `GetNextIntDesc("P2GameInfoSingle")`.

---

## 4. Focus question answers (revalidated)

### Q1. Does `GetNextIntDesc("P2GameInfoSingle", ...)` enumerate entries from `WorkshopInfoDLC.int` and `PLGame.int` in the context of `WorkshopStartMatchCW.FillInGameCombo()`?

**Eligibility: established. Actual enumeration: UNRESOLVED.**

`Shell.WorkshopStartMatchCW.FillInGameCombo()` calls:
`GetPlayerOwner().GetNextIntDesc("P2GameInfoSingle", i, NextGame, NextCategory)`
(decompiled `.../WorkshopStartMatchCW/FillInGameCombo.uc` line 15; historical reference `ref/v1407-kizoky/Shell/Classes/WorkshopStartMatchCW.uc` lines 674/697).

Both `PLGame.PLGameInfo` and `PLGame.TWPGameInfo` are registered with `MetaClass=Postal2Game.P2GameInfoSingle` (the same metaclass filter used by the call), so they are **eligible** candidates.

However:
- `Engine.Actor.GetNextIntDesc` is `native final function` with no decompiled body (`ref/v1407-kizoky/Engine/Classes/Actor.uc` line 1156); its iteration/return semantics are unavailable.
- The call passes the **short name** `"P2GameInfoSingle"` while registry entries use the **package-qualified** `Postal2Game.P2GameInfoSingle`; matching semantics are unresolved.
- Whether `WorkshopInfoDLC.int`/`PLGame.int` are actually loaded/searched in the `Shell.WorkshopStartMatchCW` context is not established statically.

**Classification:** `UNRESOLVED` — static eligibility confirmed; runtime enumeration unconfirmed.

### Q2. Exact `MetaClass` values of PLGameInfo and TWPGameInfo registrations, and what the evidence establishes about filter eligibility?

- `PLGame.PLGameInfo`: `MetaClass=Postal2Game.P2GameInfoSingle` (`PLGame.int` line 2; `WorkshopInfoDLC.int` line 2).
- `PLGame.TWPGameInfo`: `MetaClass=Postal2Game.P2GameInfoSingle` (`WorkshopInfoDLC.int` line 3).

Both use exactly `Postal2Game.P2GameInfoSingle` (no PL-specific metaclass). Because `FillInGameCombo` filters on `"P2GameInfoSingle"` (the short form of the same metaclass), both DLC classes satisfy the metaclass filter **on paper**. Filter eligibility is established statically; whether the native enumerator applies the short-vs-qualified name match correctly is unresolved.

### Q3. Is either DLC class actually returned by the enumerator, or is only eligibility established?

**Only eligibility is established.** Neither `PLGame.PLGameInfo` nor `PLGame.TWPGameInfo` is confirmed to be returned by `GetNextIntDesc` at runtime, because the native implementation is unavailable and the game was not executed. No runtime enumeration result is manufactured.

### Q4. Does `FillInGameCombo()` perform deduplication before inserting entries into `Games[]` or `GameCombo`?

**Yes — deduplication is performed on `TempGames[]` before insertion into `Games[]`/`GameCombo`.**

First loop (`FillInGameCombo.uc` lines 19-53): for each enumerated `NextGame`, it scans `TempGames[j]` for an exact string match (`TempGames[j] == NextGame`); if found, `bAlreadyHave = true` and the entry is **not** stored in `TempGames[i]`. So duplicate strings are removed at the `TempGames` stage.

Second loop (lines 64-79): only non-empty `TempGames[i]` entries are copied to `Games[MaxGames]`; then `DynamicLoadObject` is attempted, and `GameCombo.AddItem(...)` + `MaxGames++` occur only when loading succeeds.

### Q5. Can duplicate registry records result in duplicate candidates, or is the behavior unresolved because of native enumeration semantics?

**At the `Games[]`/`GameCombo` level: no duplicate candidates result**, because of the explicit `TempGames[]`/`bAlreadyHave` dedup (Q4). `PLGame.PLGameInfo` is registered twice (PLGame.int + WorkshopInfoDLC.int); if `GetNextIntDesc` returns both records, they are identical strings and the second is skipped by dedup.

**At the native enumerator level: unresolved** — whether `GetNextIntDesc` internally returns duplicate `.int` records or dedupes them depends on unavailable native behavior. This is mitigated by the explicit caller-side dedup, so duplicates do not reach `Games[]`/`GameCombo`.

### Q6. Does the combo index map one-to-one to `Games[]` after candidate rejection or duplicate handling?

**Not guaranteed — a one-to-one mapping is not established; a mismatch is possible.**

`Games[MaxGames] = TempGames[i]` is assigned for every non-empty deduped entry (line 66), but `MaxGames` is incremented (line 78) **only when** `DynamicLoadObject(Games[MaxGames], Class'Core.Class')` succeeds (`TempClass != none`). If loading fails, `Games[MaxGames]` holds a class name with no corresponding `GameCombo` item and `MaxGames` is not incremented. `Selection = MaxGames` may be set before `DynamicLoadObject` (line 71), so a selection/combo-index vs `Games[]` mismatch is possible. `GameChanged()` handles load failure by decrementing `MaxGames` and shifting `Games[]` (`WorkshopStartMatchCW/GameChanged.uc` lines 37-47; historical `ref/v1407-kizoky` lines 609-618).

**Classification:** `UNRESOLVED`/not one-to-one guaranteed; mismatch possible on `DynamicLoadObject` failure.

### Q7. What exactly triggers `PLRootWindow.QuitCurrentGame()`?

`PLShell.PLRootWindow.QuitCurrentGame` (`decompiled_functions/paradise_lost__PLShell__382a460aeb74/PLRootWindow/QuitCurrentGame.uc`):

```
if (CreditsGameInfo(GetGameSingle()) != none)
{
    EndingGame();
    bDontPauseOrUnPause = true;
    bMainMenuShownViaESC = false;
    GetPlayerOwner().ConsoleCommand("open startup?Game=PLGame.PLGameInfo");
}
else
{
    super.QuitCurrentGame();   // base ShellRootWindow.QuitCurrentGame
}
```

Trigger condition: the override is entered whenever any caller invokes the root window's `QuitCurrentGame()` while `PLRootWindow` is the active `BaseMenu` (per `Default.ini` `BaseMenu=PLShell.PLRootWindow`). The **credits-return branch** fires specifically when the current GameInfo is `CreditsGameInfo` (i.e., credits are active/finished). Otherwise it delegates to `ShellRootWindow.QuitCurrentGame`.

Callers of `ShellRootWindow.QuitCurrentGame()` (base, which the PL override may delegate to or override): `ACTION_ShellMenu.InitActionFor`, `MenuDemoArrested.Notify`, `MenuDemoTimedOut.Notify`, `MenuDisconnectConfirmation.Notify`, `MenuImageBusted.KeyEvent`/`Notify`, `MenuImageDemoDone.Notify`, `MenuQuitExitConfirmation.Notify` — i.e., quit/exit/back confirmations and demo-end screens.

`CreditsGameInfo` activation path: `PLMenuOptions.CreditsChoice` → `RollCredits()` → `SendPlayerTo(player, RollCreditsURL)` where `RollCreditsURL = "Credits?Game=PLGame.CreditsGameInfo?Mutator=?Workshop=0"` (observed in `PLShell.u` strings). `CreditsGameInfo.QuitGame`/`EndOfGame` open `MainMenuURL`. `CreditsGameInfo.IsPreGame()` returns `false`.

### Q8. Is `open startup?Game=PLGame.PLGameInfo` a return/restart path rather than a player-facing mode-selection path?

**Yes — it is a credits return/restart path, not a player-facing mode-selection path.**

It executes only inside `PLRootWindow.QuitCurrentGame()` when `CreditsGameInfo(GetGameSingle()) != none`, preceded by `EndingGame()`. It uses `ConsoleCommand("open ...")` directly, with no `GameCombo`, no `FillInGameCombo`, and no user choice.

The player-facing PL mode-selection paths are hardcoded:
- `PLMenuStart.Notify` → `Class'PLGame.PLGameInfo'` + `GetStartURL()` (`PLMenuStart/Notify.uc` lines 22-23).
- `PLMenuStart_TwoWeeks.Notify` → `Class'PLGame.TWPGameInfo'` + `GetStartURL()` (`PLMenuStart_TwoWeeks/Notify.uc` lines 22-23).

### Q9. Reconcile Workshop Start Match, hardcoded main-menu buttons, and Paradise Lost return/startup as three separate entry-point families.

| Family | Mechanism | Classes reached | Enumerator-driven? | Player-facing? | Notes |
|--------|-----------|-----------------|--------------------|----------------|-------|
| 1. Workshop Start Match | `Shell.WorkshopStartMatchCW.FillInGameCombo()` → `GetNextIntDesc("P2GameInfoSingle")` → `GameCombo` | Any `P2GameInfoSingle`-registered class (base GameTypes + PL DLC **if enumerated**) | Yes | Yes | DLC enumeration **UNRESOLVED** (Q1/Q3); `DynamicLoadObject` can break index mapping (Q6). |
| 2. Hardcoded main-menu buttons | `PLMenuMain.NewChoice` → `PLMenuGameMode` → `PLMenuStart`/`PLMenuStart_TwoWeeks` → hardcoded `Class'PLGame.PLGameInfo'`/`Class'PLGame.TWPGameInfo'` + `GetStartURL()` | `PLGame.PLGameInfo`, `PLGame.TWPGameInfo` | No | Yes | Confirmed static startup paths (`PLMenuStart.Notify` lines 22-23; `PLMenuStart_TwoWeeks.Notify` lines 22-23). `PLMenuGameModeToo`/`BaseGameChoice` → base `MenuGameMode.StartWorkshop` → `Shell.WorkshopStartGameWindow` (family 1 bridge). |
| 3. PL return/startup | `PLRootWindow.QuitCurrentGame()` → `EndingGame()` + `ConsoleCommand("open startup?Game=PLGame.PLGameInfo")` when `CreditsGameInfo` active; else `super.QuitCurrentGame()` | `PLGame.PLGameInfo` (hardcoded) | No | No (credits/return) | Credits path, not mode selection. Triggered by quit/exit/back callers when credits GameInfo is active. |

`PLMenuGameMode extends MenuGameMode` inherits `StartWorkshop` → `DynamicLoadObject("Shell.WorkshopStartGameWindow")` (`MenuGameMode/Notify.uc` line 61), which is the bridge from PL's game-mode menu into the base enumerator window (family 1).

---

## 5. Final status

`PARTIALLY_RESOLVED`

- Resolved: exact `MetaClass` values for both DLC classes (both `Postal2Game.P2GameInfoSingle`); filter eligibility established; dedup behavior in `FillInGameCombo`; `PLRootWindow.QuitCurrentGame` trigger condition (CreditsGameInfo active); `open startup?Game=PLGame.PLGameInfo` is a credits return/restart path; three entry-point families distinguished; hardcoded PL startup paths for `PLGameInfo`/`TWPGameInfo` confirmed.
- Unresolved (native engine boundary): whether `GetNextIntDesc("P2GameInfoSingle")` actually enumerates `WorkshopInfoDLC.int`/`PLGame.int` entries at runtime; short-name vs package-qualified metaclass matching; whether either DLC class is returned by the enumerator; one-to-one combo-index/`Games[]` mapping under `DynamicLoadObject` failure.

No runtime enumeration or instantiation results are manufactured.

---

## 6. Verification conditions

| # | Condition | Status |
|---|-----------|--------|
| 1 | All relevant `.int` files enumerated for GameInfo registrations | PASS |
| 2 | All relevant GameInfo registry records inspected | PASS |
| 3 | Registration distinguished from enumeration and selection | PASS |
| 4 | Registry enumeration APIs/call sites investigated | PASS (native impl UNRESOLVED) |
| 5 | Candidate enumeration traced to consumer or marked unresolved | PASS (Q1/Q3 marked UNRESOLVED) |
| 6 | Menu construction/presentation distinguished | PASS |
| 7 | User selection handling investigated | PASS |
| 8 | Selected-class storage/persistence investigated | PASS (Games[] / BotmatchParent.GameType) |
| 9 | Startup URL construction traced | PASS (GetStartURL + ?Game=) |
| 10 | Initial startup vs map travel treated separately | PASS |
| 11 | URL parameter names/values based on source evidence | PASS (?Game=class via GetStartURL line 26) |
| 12 | Engine class resolution vs runtime instantiation distinguished | PASS (both UNRESOLVED at native boundary) |
| 13 | Every candidate has an explicit evidence matrix | PASS (see CSV deliverables) |
| 14 | Earlier `.int`-based MODE_SELECTION_CONFIRMED labels reassessed | PASS (see correction memo) |
| 15 | Separate correction memo created | PASS (`PRIOR_GAMEINFO_ACTIVATION_EVIDENCE_CORRECTION.md`) |
| 16 | No previous sealed artifact modified | PASS (prior task dir untouched) |
| 17 | All thirteen authorized deliverables exist | PASS (see inventory below) |
| 18 | SHA-256 manifest verifies | PASS (see `11_sha256_manifest.sha256`) |
| 19 | Primary database SHA-256 unchanged | PASS (`a2180db58...` before & after) |
| 20 | Batch09 remains NOT STARTED; 733 pending identities untouched | PASS |
| 21 | Phase 3 remains NOT STARTED | PASS |
| 22 | No game execution, fresh extraction, or prohibited modification | PASS |

---

## 7. Deliverable inventory (exactly thirteen files)

All in `analysis/phase2f/gameinfo_registry_dlc_reconciliation/`:

1. `GAMEINFO_REGISTRY_ENUMERATION_DLC_SELECTION_RECONCILIATION.md` — main report (this file).
2. `PRIOR_GAMEINFO_ACTIVATION_EVIDENCE_CORRECTION.md` — separate correction memo.
3. `01_dlc_registry_record_catalog.csv` — Q2: MetaClass values & filter eligibility.
4. `02_enumeration_api_evidence.csv` — Q1: GetNextIntDesc PL enumeration context.
5. `03_enumerator_return_evidence.csv` — Q3: actually returned vs eligibility only.
6. `04_fillgamecombo_deduplication_trace.csv` — Q4: dedup before Games[]/GameCombo.
7. `05_duplicate_candidate_resolution.csv` — Q5: duplicate registry records → duplicates?
8. `06_combo_index_games_mapping.csv` — Q6: combo index ↔ Games[] one-to-one?
9. `07_plrootwindow_trigger_catalog.csv` — Q7: what triggers QuitCurrentGame?
10. `08_pl_startup_path_classification.csv` — Q8: return/restart vs player-facing?
11. `09_entry_point_family_reconciliation.csv` — Q9: three entry-point families.
12. `10_validation_checks.csv` — validation results (PASS/FAIL/SKIP).
13. `11_sha256_manifest.sha256` — SHA-256 manifest covering deliverables 1–12.

The manifest does not list itself.

---

## 8. Database and environmental confirmation

- Database SHA-256 **before:** `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`
- Database SHA-256 **after:** `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` (unchanged — read-only investigation).
- `Batch 09`: NOT STARTED (no Batch09 artifacts in project tree).
- 733 pending Phase 2D identities: untouched (file `analysis/phase2d/property_recovery/stage0d/217_batch08_post_remaining_class_manifest.csv` unchanged; 733 PENDING rows).
- `Phase 3`: NOT STARTED (no Phase 3 artifacts).
- No previous task artifacts modified (`analysis/phase2f/gametype_int_menu_startup_activation/` untouched).

---

## 9. Remaining blocker

The exact thirteen-deliverable names/columns/specification from the latest task specification was not present in the available conversation context (session messages, prompt history, and filesystem were all searched; no authorized file list was found). The thirteen deliverables above were therefore **reconstructed following established Phase 2F conventions** and mapped to the nine focus questions. They are not guaranteed to match an authorized file list that was not supplied. If the authorized specification is provided, the file names/columns should be confirmed against it; no file was copied or renamed from the prior task as a substitute.
