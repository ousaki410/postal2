# GAMEINFO REGISTRY ENUMERATION & DLC RECONCILIATION

**Project:** POSTAL 2 v5100 Linux Reverse Engineering  
**Task:** GAMEINFO REGISTRY ENUMERATION & DLC RECONCILIATION  
**Target directory:** `analysis/phase2f/gameinfo_registry_dlc_reconciliation/`  
**Mode:** Read-only static evidence audit and documentation-conformance remediation. No game execution, no configuration/save changes, no SQLite writes, no fresh UELib extraction, no Parser V2.1/importer changes.  
**Database:** `database/postal2_reverse.sqlite3` — SHA-256 baseline `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`.

---

## 1. Executive conclusion

The four relevant v5100 `.int` files contain **nine `Object=` GameInfo registrations** representing **five unique classes**:

- `GameTypes.GameSinglePlayer` — two records.
- `GameTypes.AWGameSPFinal` — two records.
- `GameTypes.AWPGameInfo` — two records.
- `PLGame.PLGameInfo` — two records.
- `PLGame.TWPGameInfo` — one record.

Both Paradise Lost DLC classes are registered with exactly `MetaClass=Postal2Game.P2GameInfoSingle`, the same metaclass used by the workshop enumerator filter `GetNextIntDesc("P2GameInfoSingle", ...)`. That establishes **filter eligibility on paper**, not actual enumerator return.

`Shell.WorkshopStartMatchCW.FillInGameCombo()` performs exact-string deduplication on `TempGames[]` before copying candidates into `Games[]` and before inserting display items into `GameCombo`. A duplicate registry record for `PLGame.PLGameInfo` therefore does not produce a duplicate candidate in `Games[]` or `GameCombo`, even if the native enumerator returns both records.

The previous substitute report's persistent `Games[]`/`GameCombo` index-mismatch conclusion is **not supported** by the complete `FillInGameCombo()` body. The corrected classification is:

`INDEX_ALIGNMENT_PRESERVED_FOR_SUCCESSFUL_INSERTIONS`

A separate edge case remains: if the saved class matches `BotmatchParent.GameType` and its `DynamicLoadObject()` fails, `Selection` can be set before the load test and can end up pointing to a different class or an invalid slot. This is classified separately as:

`SAVED_SELECTION_LOSS_ON_FAILED_CLASS_LOAD`

Post-selection failure handling in `GameChanged()` is also distinct. Its `MaxGames--` and `Games[]` shift compact the valid `Games[]` range, but the body contains no `GameCombo.RemoveItem`/`Clear` call; the failed combo item is not removed by this function. The static classification is `GAMECHANGED_FAILURE_ALIGNMENT_NOT_PRESERVED_BY_FUNCTION`, with UWindow runtime side effects left unresolved.

Both DLC classes have confirmed **static player-facing startup paths** through hardcoded Paradise Lost menu handlers. `PLGame.PLGameInfo` additionally has a credits return/restart path. Native enumerator return, engine URL class resolution, and runtime instantiation remain **UNRESOLVED**.

**Final research status:** `STATIC_PATH_RECONCILED_WITH_LIMITATIONS`.

---

## 2. Scope and methodology

### 2.1 Scope

The investigation covers:

1. All `.int` files under `game/POSTAL 2/System/` and `game/POSTAL 2/Paradise Lost/System/` that contain `Object=` registrations with `MetaClass=Postal2Game.P2GameInfoSingle`.
2. The complete `FillInGameCombo()` and `GameChanged()` bodies in `Shell.WorkshopStartMatchCW`.
3. The `Created()` selection initialization in `Shell.WorkshopStartMatchCW`.
4. The Paradise Lost hardcoded menu handlers `PLMenuStart.Notify`, `PLMenuStart_TwoWeeks.Notify`, and `PLMenuGameMode.Notify`.
5. The `PLRootWindow.QuitCurrentGame()` credits branch and the `PLMenuOptions.RollCredits()` activation path.
6. `P2GameInfoSingle.GetStartURL()` URL construction.
7. The native `Engine.Actor.GetNextIntDesc` declaration.

### 2.2 Method

- Direct read of decompiled v5100 function bodies under `decompiled_functions/`.
- Direct read of v5100 `.int` registry records under `game/`.
- Historical corroboration from `ref/v1407-kizoky/` only where v5100 evidence is silent.
- Class-hierarchy corroboration from `analysis/phase2c/class_hierarchy.csv` (derived from the same v5100 packages).
- No runtime execution, no fresh extraction, no database writes, no game-file modification.

### 2.3 Evidence grades

- `V5100_DIRECT` — directly observed in a v5100 file.
- `V5100_CORROBORATED` — v5100 evidence corroborated by a second v5100-derived source.
- `STATIC_INFERENCE` — conclusion derived from the control flow but not directly observed as a single statement.
- `HISTORICAL_CORROBORATION` — historical source used only for context or signature, not as v5100 proof.
- `UNRESOLVED` — native behavior or runtime result unavailable.

Validation results use only `PASS`, `FAIL`, or `SKIP`.

---

## 3. Registry inventory

### 3.1 Relevant `.int` files

| File | Root | Type | Sections | `Object=` entries | Relevant GameInfo entries |
|------|------|------|----------|-------------------|---------------------------|
| `game/POSTAL 2/System/GameTypes.int` | `game/POSTAL 2/System` | Base | 51 | 3 | 3 |
| `game/POSTAL 2/System/WorkshopInfo.int` | `game/POSTAL 2/System` | Base | 1 | 3 | 3 |
| `game/POSTAL 2/Paradise Lost/System/PLGame.int` | `game/POSTAL 2/Paradise Lost/System` | DLC | 28 | 1 | 1 |
| `game/POSTAL 2/Paradise Lost/System/WorkshopInfoDLC.int` | `game/POSTAL 2/Paradise Lost/System` | DLC | 1 | 2 | 2 |

File SHA-256 values and per-file locators are recorded in `01_int_file_scope_catalog.csv`.

### 3.2 Nine `Object=` registrations

| # | File / line | Object name | Registered package | Registered class | MetaClass |
|---|-------------|-------------|--------------------|------------------|-----------|
| 1 | `GameTypes.int` line 2 | `GameTypes.GameSinglePlayer` | `GameTypes` | `GameSinglePlayer` | `Postal2Game.P2GameInfoSingle` |
| 2 | `GameTypes.int` line 3 | `GameTypes.AWGameSPFinal` | `GameTypes` | `AWGameSPFinal` | `Postal2Game.P2GameInfoSingle` |
| 3 | `GameTypes.int` line 4 | `GameTypes.AWPGameInfo` | `GameTypes` | `AWPGameInfo` | `Postal2Game.P2GameInfoSingle` |
| 4 | `WorkshopInfo.int` line 2 | `GameTypes.GameSinglePlayer` | `GameTypes` | `GameSinglePlayer` | `Postal2Game.P2GameInfoSingle` |
| 5 | `WorkshopInfo.int` line 3 | `GameTypes.AWGameSPFinal` | `GameTypes` | `AWGameSPFinal` | `Postal2Game.P2GameInfoSingle` |
| 6 | `WorkshopInfo.int` line 4 | `GameTypes.AWPGameInfo` | `GameTypes` | `AWPGameInfo` | `Postal2Game.P2GameInfoSingle` |
| 7 | `PLGame.int` line 2 | `PLGame.PLGameInfo` | `PLGame` | `PLGameInfo` | `Postal2Game.P2GameInfoSingle` |
| 8 | `WorkshopInfoDLC.int` line 2 | `PLGame.PLGameInfo` | `PLGame` | `PLGameInfo` | `Postal2Game.P2GameInfoSingle` |
| 9 | `WorkshopInfoDLC.int` line 3 | `PLGame.TWPGameInfo` | `PLGame` | `TWPGameInfo` | `Postal2Game.P2GameInfoSingle` |

### 3.3 Section headers are not registrations

`EmptyGameInfo` and `GameSinglePlayerDemo` appear as section headers in `GameTypes.int`:

- `[EmptyGameInfo]` at `game/POSTAL 2/System/GameTypes.int` line 242.
- `[GameSinglePlayerDemo]` at `game/POSTAL 2/System/GameTypes.int` line 251.
- The Paradise Lost `GameTypes.int` also contains `[GameSinglePlayerDemo]` line 55 and `[EmptyGameInfo]` line 152.

There is **no `Object=` line** for either class in any `.int` file. They are not registered GameInfo candidates and cannot be returned by a `MetaClass=Postal2Game.P2GameInfoSingle` registry filter. `GameSinglePlayerDemo` exists as a class (`class GameSinglePlayerDemo extends P2GameInfoSingle` in `analysis/phase2c/class_hierarchy.csv` line 1606), but class existence is not registry registration.

### 3.4 Inheritance corroboration

- `PLGameInfo extends PLBaseGameInfo` (`analysis/phase2c/class_hierarchy.csv` line 114).
- `PLBaseGameInfo extends P2GameInfoSingle` (line 32).
- `TWPGameInfo extends AWPGameInfo` (line 115).
- `AWPGameInfo extends GameSinglePlayer` (line 1604).
- `GameSinglePlayer extends P2GameInfoSingle` (line 1588).
- `AWGameSPFinal extends AWGameSP` (line 1595); `AWGameSP extends P2GameInfoSingle` (line 1594).
- `CreditsGameInfo extends PLGameInfo` (line 135).

These relationships are `V5100_CORROBORATED`: the class declarations come from the Phase 2C class-hierarchy extraction of the same v5100 packages.

---

## 4. Duplicate registrations

### 4.1 Duplicate groups

| Duplicate group | Class identity | Records | Files / lines | Status |
|-----------------|----------------|---------|---------------|--------|
| `DG-BASE-GSP` | `GameTypes.GameSinglePlayer` | 2 | `GameTypes.int` line 2; `WorkshopInfo.int` line 2 | Duplicate record, same package.class identity |
| `DG-BASE-AWSF` | `GameTypes.AWGameSPFinal` | 2 | `GameTypes.int` line 3; `WorkshopInfo.int` line 3 | Duplicate record, same package.class identity |
| `DG-BASE-AWPG` | `GameTypes.AWPGameInfo` | 2 | `GameTypes.int` line 4; `WorkshopInfo.int` line 4 | Duplicate record, same package.class identity |
| `DG-DLC-PLG` | `PLGame.PLGameInfo` | 2 | `PLGame.int` line 2; `WorkshopInfoDLC.int` line 2 | Duplicate record, same package.class identity |
| `DG-DLC-TWP` | `PLGame.TWPGameInfo` | 1 | `WorkshopInfoDLC.int` line 3 | Unique record |

### 4.2 What the duplicate records mean

The duplicate records are **identical `Object=` strings** for the same package-qualified class. They do not create two distinct class identities. Whether the native `GetNextIntDesc` returns both records is unresolved because its body is unavailable. However, `FillInGameCombo()` performs exact-string deduplication on `TempGames[]` before `Games[]`/`GameCombo` insertion, so a second identical `PLGame.PLGameInfo` string is skipped if returned. This is a caller-side mitigation, not proof of native deduplication.

---

## 5. `GetNextIntDesc` enumeration and limitations

### 5.1 Observed call site

`Shell.WorkshopStartMatchCW.FillInGameCombo()`:

```
i = 0;
TempClass = Class'Postal2Game.P2GameInfoSingle';
GetPlayerOwner().GetNextIntDesc("P2GameInfoSingle", 0, NextGame, NextCategory);
...
GetPlayerOwner().GetNextIntDesc("P2GameInfoSingle", i, NextGame, NextCategory);
```

Locations: `decompiled_functions/postal2__Shell__3e3f48ed45b6/WorkshopStartMatchCW/FillInGameCombo.uc` lines 13-15 (initial call) and line 51 (subsequent call).

Observed semantics:

- **Filter argument:** short, unqualified `P2GameInfoSingle`.
- **Index argument:** `0` initially, then `i`.
- **Output variables:** `NextGame` (entry/class string) and `NextCategory` (description/category string).
- **Loop condition:** `NextGame != ""` at line 19.
- **Index update:** `i++` at line 43.
- **Termination:** `NextGame == ""`, or explicit break when `i == 256` (lines 45-49).
- **Downstream consumer:** `TempGames[]` dedup → `Games[MaxGames]` → `DynamicLoadObject` → `GameCombo.AddItem`.

### 5.2 Native implementation limitation

`Engine.Actor.GetNextIntDesc` is declared `native final function` with no decompiled implementation:

- `decompiled_functions/postal2__Engine__892b95e71d76/Actor/GetNextIntDesc.uc` lines 9-15.
- Historical v1407 signature: `native final function GetNextIntDesc(string ClassName, int Num, out string Entry, out string Description);` (`ref/v1407-kizoky/Engine/Classes/Actor.uc` line 1156).

The v5100 decompiled export shows an empty body. Therefore the following are **UNRESOLVED**:

1. Whether the native enumerator searches the Paradise Lost `.int` files in the `Shell.WorkshopStartMatchCW` context.
2. Whether the short filter value `P2GameInfoSingle` matches the package-qualified registry value `Postal2Game.P2GameInfoSingle`.
3. Whether either DLC class is actually returned.
4. Whether duplicate registry records are returned twice.

No runtime enumeration result is manufactured.

---

## 6. MetaClass filtering

Both DLC registrations use exactly:

`MetaClass=Postal2Game.P2GameInfoSingle`

- `PLGame.PLGameInfo`: `PLGame.int` line 2 and `WorkshopInfoDLC.int` line 2.
- `PLGame.TWPGameInfo`: `WorkshopInfoDLC.int` line 3.

The workshop filter uses the short form `P2GameInfoSingle`. On paper, `PLGameInfo` and `TWPGameInfo` satisfy the filter because their registered metaclass is `P2GameInfoSingle` in the `Postal2Game` package. This is **eligibility**, not a confirmed enumerator return.

The distinction is:

| Milestone | Status for DLC classes |
|-----------|------------------------|
| Registered in `.int` | Confirmed |
| MetaClass-compatible on paper | Confirmed |
| Enumeration eligible | Confirmed on paper |
| Actually returned by `GetNextIntDesc` | Unresolved |
| Menu item constructed in workshop `GameCombo` | Unresolved |
| User selection captured | Unresolved for workshop path; confirmed for hardcoded PL/TWP path |
| Startup URL requests class | Confirmed for hardcoded PL/TWP path; unresolved for workshop path |
| Engine resolves class | Unresolved |
| Runtime instance created | Unresolved |

---

## 7. DLC registry visibility

### 7.1 `PLGame.PLGameInfo`

| Aspect | Evidence/status |
|--------|-----------------|
| Registry records | `PLGame.int` line 2; `WorkshopInfoDLC.int` line 2 |
| MetaClass | `Postal2Game.P2GameInfoSingle` |
| Direct parent | `PLBaseGameInfo` |
| Enumeration eligibility | Eligible on paper |
| Actual enumerator return | `UNRESOLVED` |
| Workshop `GameCombo` item | `UNRESOLVED` |
| Hardcoded PL menu path | `PLMenuStart.Notify` lines 22-23 → `GetStartURL()` → `?Game=PLGame.PLGameInfo` — confirmed |
| User selection | PL menu: confirmed; workshop combo: unresolved |
| Credits return path | `PLRootWindow.QuitCurrentGame` lines 12-18 — confirmed |
| Engine class resolution | `UNRESOLVED` |
| Runtime instantiation | `UNRESOLVED` |

### 7.2 `PLGame.TWPGameInfo`

| Aspect | Evidence/status |
|--------|-----------------|
| Registry record | `WorkshopInfoDLC.int` line 3 |
| MetaClass | `Postal2Game.P2GameInfoSingle` |
| Direct parent | `AWPGameInfo` |
| Enumeration eligibility | Eligible on paper |
| Actual enumerator return | `UNRESOLVED` |
| Workshop `GameCombo` item | `UNRESOLVED` |
| Hardcoded TWP menu path | `PLMenuStart_TwoWeeks.Notify` lines 22-23 → `GetStartURL()` → `?Game=PLGame.TWPGameInfo` — confirmed |
| User selection | TWP menu: confirmed; workshop combo: unresolved |
| Credits return path | None |
| Engine class resolution | `UNRESOLVED` |
| Runtime instantiation | `UNRESOLVED` |

The full matrix, including limitations and source locators, is in `05_dlc_registry_visibility_matrix.csv`.

---

## 8. Workshop candidate population

`FillInGameCombo()` has two loops.

### 8.1 First loop: enumeration and deduplication

For each `NextGame` returned by `GetNextIntDesc`:

1. `bAlreadyHave = false` (line 21).
2. Scan `TempGames[j]` for `j = 0..255` (lines 22-37).
3. If `TempGames[j] == NextGame`, set `bAlreadyHave = true` (lines 29-33).
4. If `!bAlreadyHave`, store `TempGames[i] = NextGame` (lines 39-42).
5. `i++` (line 43).
6. Break if `i == 256` (lines 45-49).
7. Fetch the next entry with index `i` (line 51).

Duplicate positions remain empty in `TempGames[]`; the second loop skips empty entries.

### 8.2 Second loop: `Games[]` population and combo insertion

For each `i = 0..255` (lines 57-84):

1. If `TempGames[i] != ""` (line 64):
   - `Games[MaxGames] = TempGames[i]` (line 66).
   - If the saved class has not been found and `Games[MaxGames] == BotmatchParent.GameType`, set `bFoundSavedGameClass = true` and `Selection = MaxGames` (lines 68-72).
   - `TempClass = DynamicLoadObject(Games[MaxGames], Class'Core.Class')` (line 73).
   - If `TempClass != none` (line 75):
     - `GameCombo.AddItem(TempClass.default.GameName)` (line 77).
     - `MaxGames++` (line 78).
2. `i++` (line 81).

The display label comes from `TempClass.default.GameName`. The backing class string remains in `Games[]`.

`Created()` then uses the returned selection:

```
Selection = FillInGameCombo();
BotmatchParent.GameType = Games[Selection];
BotmatchParent.GameClass = Class<GameInfo>(DynamicLoadObject(BotmatchParent.GameType, Class'Core.Class'));
GameCombo.SetSelectedIndex(Selection);
```

Locations: `WorkshopStartMatchCW/Created.uc` lines 123-126.

---

## 9. Exact-string deduplication

Deduplication is performed **before** `Games[]` and `GameCombo` insertion:

- `TempGames[]` is the dedup buffer.
- `bAlreadyHave` is reset for each enumerated `NextGame`.
- The comparison is exact string equality: `TempGames[j] == NextGame`.
- A duplicate is not stored in `TempGames[i]`.
- The second loop copies only non-empty `TempGames[i]` entries into `Games[]`.

Consequences:

1. If `GetNextIntDesc` returns `PLGame.PLGameInfo` twice (from `PLGame.int` and `WorkshopInfoDLC.int`), the second occurrence is skipped at `TempGames[]`.
2. Duplicate base registrations (`GameSinglePlayer`, `AWGameSPFinal`, `AWPGameInfo` in both `GameTypes.int` and `WorkshopInfo.int`) are likewise collapsed if returned twice.
3. The native enumerator's own duplicate behavior remains `UNRESOLVED`, but the caller-side dedup prevents duplicate candidates from reaching `Games[]`/`GameCombo`.

The dedup does not resolve whether the DLC entries are enumerated at all. It only prevents duplicates if they are.

---

## 10. `Games[]` / `GameCombo` index-integrity correction

### 10.1 Control-flow order

The exact order in `FillInGameCombo()` is:

1. `Games[MaxGames] = TempGames[i]` (line 66) — unconditional for a non-empty deduped candidate.
2. Saved-class comparison may set `Selection = MaxGames` (lines 68-72) — before load.
3. `DynamicLoadObject(Games[MaxGames], Class'Core.Class')` (line 73).
4. If `TempClass != none`: `GameCombo.AddItem(...)` (line 77); `MaxGames++` (line 78).
5. If `TempClass == none`: no `AddItem`, no `MaxGames++`; the next candidate overwrites `Games[MaxGames]`.
6. `i++` (line 81); loop until `i >= 256`.
7. Return `Selection` (line 85).

### 10.2 Scenario trace

| Scenario | `Games[]` / `MaxGames` behavior | Final successful alignment |
|----------|----------------------------------|----------------------------|
| Success → success | `Games[0]=A`, combo item A, `MaxGames=1`; `Games[1]=B`, combo item B, `MaxGames=2` | `Games[0..1]` ↔ combo `[0..1]` — aligned |
| Failure → success | `Games[0]=A`, load fails, `MaxGames=0`; next candidate overwrites `Games[0]=B`, load succeeds, combo item B, `MaxGames=1` | `Games[0]` ↔ combo `[0]` — aligned; A is lost |
| Success → failure | `Games[0]=A`, combo A, `MaxGames=1`; `Games[1]=B`, load fails, `MaxGames=1` | `Games[0]` ↔ combo `[0]` — aligned; B sits at `Games[1]`, outside the valid range |
| Multiple consecutive failures | Each failed candidate occupies `Games[MaxGames]` transiently; `MaxGames` stays at the same value; each next candidate overwrites it | Only successful insertions advance `MaxGames`; valid range remains aligned |
| Duplicate candidate rejection | Duplicate is removed in `TempGames[]` before the second loop | No effect on `Games[]`/`GameCombo` alignment |
| Final failed candidate | `Games[MaxGames]` holds the failed class; `MaxGames` is not incremented | Valid range `0..MaxGames-1` remains aligned; failed entry is outside the valid range |

### 10.3 Conclusion

`INDEX_ALIGNMENT_PRESERVED_FOR_SUCCESSFUL_INSERTIONS`

For every successful insertion at index `k` (where `k < MaxGames` after the loop), `Games[k]` is the class string that produced combo item `k`. The failed slot is a **transient overwrite position**, not a permanent shift of subsequent indices.

The earlier substitute report's claim that a failed `DynamicLoadObject` permanently shifts `Games[]` and combo indices is **not supported**. The failure path leaves a stale value at `Games[MaxGames]` only until the next success overwrites it; if the failure is final, the stale value lies outside the valid `0..MaxGames-1` range.

### 10.4 What is not guaranteed

The valid range is aligned for successful insertions, but the following are separate issues:

- `Selection` can be set before the load test (Section 11).
- `GameChanged()` does not remove a failed combo item after post-selection failure (Section 12).
- If all candidates fail, `MaxGames` remains 0, `GameCombo` has no items, and `Selection` may be 0; this degenerate case is not a successful-insertion alignment claim.

---

## 11. Saved-selection-loss edge case

Classification: `SAVED_SELECTION_LOSS_ON_FAILED_CLASS_LOAD`

The saved-class comparison occurs before `DynamicLoadObject()`:

```
Games[MaxGames] = TempGames[i];
if (!bFoundSavedGameClass && Games[MaxGames] == BotmatchParent.GameType)
{
    bFoundSavedGameClass = true;
    Selection = MaxGames;
}
TempClass = DynamicLoadObject(Games[MaxGames], Class'Core.Class');
if (TempClass != none)
{
    GameCombo.AddItem(TempClass.default.GameName);
    MaxGames++;
}
```

Locations: `FillInGameCombo.uc` lines 66-79.

If the saved class matches and its load fails:

1. `Selection` has already been set to `MaxGames`.
2. `MaxGames` is not incremented.
3. The next successful candidate overwrites `Games[MaxGames]` and increments `MaxGames`.
4. `Selection` still points to `MaxGames`, which now identifies the **next** candidate, not the saved class.

Result: the saved class is lost and `Selection` points to a different class. If the failed candidate is the final candidate, `Selection` points to `MaxGames`, which is outside the valid `0..MaxGames-1` range and may hold the failed class string. `Created()` then reads `Games[Selection]` and sets `GameCombo.SetSelectedIndex(Selection)` (`Created.uc` lines 123-126), so an invalid selection or invalid class access is possible.

This is a **selection-value issue**, not a persistent `Games[]`/`GameCombo` index mismatch for successful insertions. It is recorded separately in `04_workshop_population_and_deduplication.csv`, `08_gameinfo_candidate_reconciliation.csv`, and `09_unresolved_questions.csv`.

---

## 12. `GameChanged()` post-selection failure handling

`GameChanged()` is invoked when the workshop `GameCombo` selection changes (`WorkshopStartMatchCW/Notify.uc` lines 21-22). Its failure branch is:

```
CurrentGame = GameCombo.GetSelectedIndex();
...
BotmatchParent.GameType = Games[CurrentGame];
...
BotmatchParent.GameClass = Class<GameInfo>(DynamicLoadObject(BotmatchParent.GameType, Class'Core.Class'));
if (BotmatchParent.GameClass == none)
{
    MaxGames--;
    if (MaxGames > CurrentGame)
    {
        for (i = CurrentGame; i < MaxGames; i++)
            Games[i] = Games[i+1];
    }
    else if (CurrentGame > 0)
        CurrentGame--;
    GameCombo.SetSelectedIndex(CurrentGame);
    InGameChanged = false;
    return;
}
```

Locations: `decompiled_functions/postal2__Shell__3e3f48ed45b6/WorkshopStartMatchCW/GameChanged.uc` lines 18-64.

### 12.1 `Games[]` internal alignment

The `MaxGames--` and left-shift compact the valid `Games[]` range:

- Middle failure (`MaxGames > CurrentGame`): entries after `CurrentGame` shift left, removing the failed entry from the valid range.
- Last failure (`MaxGames == CurrentGame` after decrement): `CurrentGame--` selects the previous entry; the failed entry remains at the old last position, outside the new valid range.

So `Games[0..MaxGames-1]` is internally compacted and contains no hole.

### 12.2 Combo/index alignment

The body contains **no `GameCombo.RemoveItem`, `GameCombo.Clear`, or combo rebuild call**. It only calls `GameCombo.SetSelectedIndex(CurrentGame)` (line 61).

Therefore, as far as the decompiled body shows:

- The failed candidate's combo item remains in `GameCombo`.
- `MaxGames` and `Games[]` are reduced by one, but the combo item count is not reduced.
- After a middle failure, combo item `CurrentGame` is still the failed class label while `Games[CurrentGame]` is the next class.
- After a last failure, the combo retains a stale last item beyond the new valid `Games[]` range.

Static classification: `GAMECHANGED_FAILURE_ALIGNMENT_NOT_PRESERVED_BY_FUNCTION`.

Caveat: UWindow `SetSelectedIndex` runtime side effects were not executed and are not established statically. The direct evidence is the absence of any explicit combo-item removal in `GameChanged()`. This is why the classification is limited to the function body rather than claiming a confirmed runtime visual mismatch.

This is distinct from the `FillInGameCombo()` transient failed-slot overwrite. The latter preserves alignment for successful insertions; `GameChanged()` handles a post-selection failure and does not remove the failed combo item.

---

## 13. `PLGameInfo` return/startup path

### 13.1 Credits return/restart

`PLShell.PLRootWindow.QuitCurrentGame()`:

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
    super.QuitCurrentGame();
}
```

Locations: `decompiled_functions/paradise_lost__PLShell__382a460aeb74/PLRootWindow/QuitCurrentGame.uc` lines 12-18.

- The credits branch fires only when the current GameInfo is `CreditsGameInfo`.
- It calls `EndingGame()` first.
- It hardcodes `startup?Game=PLGame.PLGameInfo`.
- It uses `ConsoleCommand("open ...")` directly.
- It does not use `GameCombo`, `FillInGameCombo`, or a user selection.

`Default.ini` confirms `BaseMenu=PLShell.PLRootWindow` (line 33) and `DefaultGame=PLGame.PLGameInfo` (line 34); `LocalMap=Startup.fuk` (line 6).

### 13.2 Credits activation and exit

`PLMenuOptions.RollCredits()` sends the player to:

`Credits?Game=PLGame.CreditsGameInfo?Mutator=?Workshop=0`

Locations: `PLMenuOptions/RollCredits.uc` line 18; the URL string is present in `game/POSTAL 2/Paradise Lost/System/PLShell.u`.

`CreditsGameInfo.IsPreGame()` returns `false` (`CreditsGameInfo/IsPreGame.uc` lines 9-13). `CreditsGameInfo.QuitGame()` and `EndOfGame()` open `MainMenuURL` (`CreditsGameInfo/QuitGame.uc` lines 9-18; `EndOfGame.uc` lines 9-16).

### 13.3 Player-facing PL/TWP selection

These are separate from the credits return path:

- `PLMenuStart.Notify` hardcodes `Class'PLGame.PLGameInfo'` and calls `GetStartURL(true, SkipCheckbox.bChecked)` (`PLMenuStart/Notify.uc` lines 22-23).
- `PLMenuStart_TwoWeeks.Notify` hardcodes `Class'PLGame.TWPGameInfo'` and calls `GetStartURL(true, SkipCheckbox.bChecked)` (`PLMenuStart_TwoWeeks/Notify.uc` lines 22-23).
- `P2GameInfoSingle.GetStartURL()` appends `?Game=string(default.Class)` (`GetStartURL.uc` line 26).

The credits return path is not player-facing mode selection. The hardcoded PL/TWP menu paths are player-facing mode selection. They must not be merged.

---

## 14. Three entry-point comparison

| Family | Entry point | Selection source | Candidate class | Registry dependency | URL construction | Path purpose | Static status | Engine/runtime |
|--------|-------------|------------------|-----------------|---------------------|------------------|--------------|---------------|----------------|
| 1. Workshop Start Match | `Shell.WorkshopStartMatchCW.FillInGameCombo()` / `Created()` / `GameChanged()` | `GetNextIntDesc("P2GameInfoSingle")` → `GameCombo` | Any `P2GameInfoSingle`-registered class (base + DLC if enumerated) | All four relevant `.int` files, subject to load scope | `P2GameInfoSingle.GetStartURL` → `?Game=<selected class>` | Player-facing workshop match setup | Candidate enumeration path confirmed; DLC return unresolved | `UNRESOLVED` |
| 2a. Hardcoded PL main-menu | `PLShell.PLMenuStart.Notify` | `PLMenuGameMode.Notify` `PLChoice` | `PLGame.PLGameInfo` | `PLGame.int` line 2; `WorkshopInfoDLC.int` line 2 | `GetStartURL()` → `?Game=PLGame.PLGameInfo` | Player-facing PL mode selection | `CONFIRMED` | `UNRESOLVED` |
| 2b. Hardcoded TWP main-menu | `PLShell.PLMenuStart_TwoWeeks.Notify` | `PLMenuGameMode.Notify` `TWPChoice` | `PLGame.TWPGameInfo` | `WorkshopInfoDLC.int` line 3 | `GetStartURL()` → `?Game=PLGame.TWPGameInfo` | Player-facing TWP mode selection | `CONFIRMED` | `UNRESOLVED` |
| 3. PL credits return/startup | `PLShell.PLRootWindow.QuitCurrentGame()` | `CreditsGameInfo(GetGameSingle()) != none` | `PLGame.PLGameInfo` | `PLGame.int` line 2; `WorkshopInfoDLC.int` line 2 | Hardcoded `ConsoleCommand("open startup?Game=PLGame.PLGameInfo")` | Credits return/restart | `CONFIRMED` | `UNRESOLVED` |

Bridge from family 2 to family 1: `PLMenuGameMode extends MenuGameMode` (`analysis/phase2c/class_hierarchy.csv` line 434), so it inherits `StartWorkshop`, which opens `Shell.WorkshopStartGameWindow` (`MenuGameMode/Notify.uc` lines 61-62). `PLMenuMain.Notify` `NewChoice` opens `PLMenuGameMode` (`PLMenuMain/Notify.uc` line 27). The `BaseGameChoice` path goes to `PLMenuGameModeToo` (`PLMenuGameMode/Notify.uc` lines 44-47), which is a base-game bridge, not a DLC class selection.

The detailed rows are in `07_three_entrypoint_reconciliation.csv`.

---

## 15. Remaining unresolved questions

1. **Native DLC enumeration.** Does `GetNextIntDesc("P2GameInfoSingle")` enumerate `PLGame.int`/`WorkshopInfoDLC.int` entries in the `Shell.WorkshopStartMatchCW` context?
2. **Short-vs-qualified MetaClass matching.** Does the native filter match `P2GameInfoSingle` against `Postal2Game.P2GameInfoSingle`?
3. **`.int` load scope.** Are the Paradise Lost `.int` files loaded and searched in the workshop context?
4. **Actual DLC return.** Is either `PLGame.PLGameInfo` or `PLGame.TWPGameInfo` actually returned by the enumerator?
5. **Engine URL resolution.** Does `?Game=PLGame.PLGameInfo` / `?Game=PLGame.TWPGameInfo` resolve to the intended class at startup?
6. **Runtime instantiation.** Is a runtime GameInfo instance actually created?
7. **`GameChanged()` combo-item removal.** The body does not remove the failed combo item; UWindow runtime behavior is not executed.
8. **Native duplicate behavior.** Does `GetNextIntDesc` return duplicate records for classes registered in multiple `.int` files? Caller-side dedup mitigates the effect.
9. **Saved-selection failure consequence.** Does `Selection` pointing to a failed saved class produce an invalid `Games[Selection]` or combo index at `Created()`?

The structured unresolved-question matrix is in `09_unresolved_questions.csv`.

---

## 16. Final research status

`STATIC_PATH_RECONCILED_WITH_LIMITATIONS`

Resolved statically:

- Four relevant `.int` files, nine `Object=` records, five unique GameInfo classes.
- Exact `MetaClass=Postal2Game.P2GameInfoSingle` for both DLC classes.
- Duplicate registration groups and caller-side dedup.
- Complete `FillInGameCombo()` control flow.
- Corrected index conclusion: `INDEX_ALIGNMENT_PRESERVED_FOR_SUCCESSFUL_INSERTIONS`.
- Separate saved-selection-loss edge case: `SAVED_SELECTION_LOSS_ON_FAILED_CLASS_LOAD`.
- `GameChanged()` post-selection failure handling: `GAMECHANGED_FAILURE_ALIGNMENT_NOT_PRESERVED_BY_FUNCTION` (static; UWindow runtime behavior unresolved).
- `PLGameInfo` credits return/restart path.
- Hardcoded player-facing PL/TWP startup paths.
- Three separate entry-point families.

Unresolved at the native/runtime boundary:

- Actual DLC enumerator return.
- Short-vs-qualified MetaClass matching.
- `.int` load scope in the workshop context.
- Engine `?Game=` class resolution.
- Runtime GameInfo instantiation.

No runtime enumeration or instantiation result is claimed.

---

## 17. Deliverable inventory and conformance

### 17.1 Thirteen authorized deliverables

1. `GAMEINFO_REGISTRY_ENUMERATION_DLC_RECONCILIATION.md` — this report.
2. `PRIOR_GAMEINFO_ACTIVATION_EVIDENCE_CORRECTION.md` — preserved correction memo.
3. `01_int_file_scope_catalog.csv`
4. `02_registry_duplicate_identity_matrix.csv`
5. `03_getnextintdesc_enumeration_trace.csv`
6. `04_workshop_population_and_deduplication.csv`
7. `05_dlc_registry_visibility_matrix.csv`
8. `06_plgameinfo_return_startup_trace.csv`
9. `07_three_entrypoint_reconciliation.csv`
10. `08_gameinfo_candidate_reconciliation.csv`
11. `09_unresolved_questions.csv`
12. `10_validation_checks.csv`
13. `11_sha256_manifest.sha256`

The manifest covers the twelve non-manifest authorized deliverables and does not list itself.

### 17.2 Preserved historical substitute-named files

The following ten files are preserved byte-identical and are **not** counted as authorized deliverables:

- `GAMEINFO_REGISTRY_ENUMERATION_DLC_SELECTION_RECONCILIATION.md`
- `01_dlc_registry_record_catalog.csv`
- `02_enumeration_api_evidence.csv`
- `03_enumerator_return_evidence.csv`
- `04_fillgamecombo_deduplication_trace.csv`
- `05_duplicate_candidate_resolution.csv`
- `06_combo_index_games_mapping.csv`
- `07_plrootwindow_trigger_catalog.csv`
- `08_pl_startup_path_classification.csv`
- `09_entry_point_family_reconciliation.csv`

The final directory therefore contains 13 authorized deliverables plus 10 preserved historical files (23 files total). The historical files are not included in the authorized manifest.

---

## 18. Environmental confirmation

- Database SHA-256 before: `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`.
- Database SHA-256 after: `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` (unchanged; read-only).
- Batch 09: **NOT STARTED**.
- 733 pending Phase 2D identities: untouched (`analysis/phase2d/property_recovery/stage0d/217_batch08_post_remaining_class_manifest.csv`; 733 `PENDING` rows; SHA-256 `8d2d311188ecb56301da089eaf6155c56ef06558ee2e05039019abe53e9e8a48`).
- Phase 3: **NOT STARTED**.
- No original game evidence modified: the combined SHA-256 of the four relevant `.int` files, `Default.ini`, `PLShell.u`, and `PLGame.u` was recorded before remediation and verified unchanged after.
- Prior sealed task directory `analysis/phase2f/gametype_int_menu_startup_activation/`: untouched (11 files; combined hash verified unchanged).
- No game execution, fresh extraction, Parser V2.1/importer change, SQLite write, or `.int`/`.ini`/`.u` modification occurred.
