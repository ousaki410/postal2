# WEEKEND OPERATOR MACRO SEMANTICS & GAMEINFO MODE ACTIVATION CLOSURE

**Project:** POSTAL 2 v5100 — Static Evidence Investigation  
**Task:** Weekend Operator Macro Semantics & GameInfo Mode Activation Closure  
**Output directory:** `analysis/phase2f/weekend_operator_macro_mode_activation/`  
**Research mode:** Strictly read-only static analysis of existing evidence  
**Database SHA-256:** `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` (unchanged)  
**Final status:** `PARTIALLY_RESOLVED`

---

## 1. Executive Conclusion

This investigation independently re-examined the `IsWeekend()` implementations discovered in the previous weekend GameInfo override resolution task. The key findings are:

### Native macro identity (`__NFUN_*`)

The `__NFUN_*` notation appears extensively across the v5100 decompiled evidence set (dozens of packages, hundreds of occurrences). The 17_unresolved_items.csv consistently classifies these as `nfun_macro` with `UNKNOWN` semantics. **No native-function mapping table, native operator declaration, or extractor record was found** that maps `__NFUN_153__`, `__NFUN_132__`, or `__NFUN_154__` to a specific native function name or index.

The numeric suffix of `__NFUN_N__` is **NOT proven** to be a native-function index. It may be an internal UELib decompiler identifier, a dispatch-table index, or another extractor-specific marker. Its representation type remains `IDENTITY_UNRESOLVED`.

### Operator semantics (static inference only)

From cross-package usage pattern analysis, the following static inferences are supported:

| Macro | Proposed operation | Inference basis | Confidence |
|---|---|---|---|
| `__NFUN_154__(A, B)` | Equality comparison `A == B` | Used consistently as `if(__NFUN_154__(A, B))` comparing two values across 100+ occurrences (e.g., `__NFUN_154__(i, -1)`, `__NFUN_154__(Key, 200)`, `__NFUN_154__(int(Role), int(ROLE_Authority))`, `__NFUN_154__(TheGameState.CurrentDay, 6)`) | `SEMANTICS_STATICALLY_INFERRED` |
| `__NFUN_153__(A, B)` | Greater-than-or-equal `A >= B` | Used consistently as `if(__NFUN_153__(A, B))`. Confirmed by `TWPGameInfo.GetTWPInfo` where `__NFUN_153__(CurrentDay, 7)` produces message `">= DAY_PLMONDAY"` and `else` produces `"< DAY_PLMONDAY"` | `SEMANTICS_STATICALLY_INFERRED` |
| `__NFUN_132__(A, B)` | Logical OR `A || B` | Used consistently to combine boolean expressions (e.g., `__NFUN_132__(bUWindowActive, Child.bLeaveOnscreen)`, `__NFUN_132__(__NFUN_154__(i, -1), __NFUN_154__(j, -1))`) | `SEMANTICS_STATICALLY_INFERRED` |

These are **not EXACT_SEMANTICS_CONFIRMED** — no native declaration or binary symbol was found to prove them.

### TWP expression interpretation

`__NFUN_132__(__NFUN_154__(TheGameState.CurrentDay, 5), __NFUN_154__(TheGameState.CurrentDay, 6))`

Under static inference: `(CurrentDay == 5) || (CurrentDay == 6)` — **STATIC_INFERENCE**, not confirmed.

### AWP expression interpretation

`__NFUN_153__(TheGameState.CurrentDay, 5)`

Under static inference: `CurrentDay >= 5` — **STATIC_INFERENCE**, not confirmed.

### CurrentDay

- **Property owner:** `Postal2Game.GameState` (also inherited by AWGameState, PLBaseGameState, PLGameState, TWPGameState)
- **Property type:** `int` (from `GetCurrentDay()` returning `local int ReturnValue`)
- **Accessor:** `P2GameInfoSingle.GetCurrentDay()` returns `TheGameState.CurrentDay`
- **Initialization:** Via default properties (exact default value not established in extracted evidence)
- **Update path:** `P2GameInfoSingle.PostTravel` commits `CurrentDay = NextDay()`
- **Usage:** Index into `Days[]` array and `DayNames[]` array
- **Values 5 and 6:** Numeric values only — **no direct day-label mapping found** in extracted evidence

### GameInfo activation

| Class | Package | Registration | Selection status |
|---|---|---|---|
| `GameSinglePlayer` | GameTypes | .ini registered (GameTypes.int line 2) | MODE_SELECTION_CONFIRMED |
| `AWGameSPFinal` | GameTypes | .ini registered (GameTypes.int line 3) | MODE_SELECTION_CONFIRMED |
| `AWPGameInfo` | GameTypes | .ini registered (GameTypes.int line 4) | MODE_SELECTION_CONFIRMED |
| `EmptyGameInfo` | GameTypes | .ini registered (WorkshopInfo.int line 3) | MODE_SELECTION_CONFIRMED |
| `GameSinglePlayerDemo` | GameTypes | .ini registered (GameTypes.int [GameSinglePlayerDemo]) | MODE_SELECTION_CONFIRMED |
| `TWPGameInfo` | PLGame | No .ini registration found | MODE_SELECTION_UNRESOLVED |
| `PLGameInfo` | PLGame | No .ini registration found | MODE_SELECTION_UNRESOLVED |

Configuration registration is confirmed for 5 classes but does **not** by itself prove runtime instantiation as the active GameInfo for a mode.

### Final status: `PARTIALLY_RESOLVED`

Macro identities are unresolved. Operator semantics are static inferences only. CurrentDay numeric values lack day-label confirmation. TWPGameInfo and PLGameInfo mode selection is unresolved.

---

## 2. Previous Findings Rechecked

All prior conclusions from `analysis/phase2f/weekend_gameinfo_override_resolution/` were re-verified against the underlying source locators:

- `P2GameInfoSingle.IsWeekend` returns `false` — V5100_DIRECT, confirmed at `decompiled_functions/Postal2Game/P2GameInfoSingle/IsWeekend.uc` lines 9-15
- `AWGameSP.IsWeekend` returns `true` — V5100_DIRECT, confirmed at `decompiled_functions/postal2__GameTypes__d1df12206436/AWGameSP/IsWeekend.uc` lines 9-15
- `AWPGameInfo.IsWeekend` returns `__NFUN_153__(TheGameState.CurrentDay, 5)` — V5100_DIRECT for body, semantics unresolved
- `TWPGameInfo.IsWeekend` returns `__NFUN_132__(__NFUN_154__(TheGameState.CurrentDay, 5), __NFUN_154__(TheGameState.CurrentDay, 6))` — V5100_DIRECT for body, semantics unresolved
- `CheckForErrandCompletion` implementations in P2GameInfoSingle, PLGameInfo (×2), TWPGameInfo all contain the identical IsWeekend branch structure
- `SendPlayerTo` implementations: P2GameInfoSingle (base), PLGameInfo and TWPGameInfo (overrides with day-specific `bShowHatersDuringLoad`), P2GameMod (final, different class)
- `DisplayMapCrossOut`: only `P2Player.DisplayMapCrossOut` exists, no overrides

No previous deliverable was modified.

---

## 3. Macro Representation and Identity

### 3.1 What `__NFUN_N__` encodes

The `__NFUN_*` notation appears in UELib decompiler output across the entire v5100 evidence set. It is a **decompiler placeholder** for native function calls that the decompiler could not resolve to a named UnrealScript function.

Evidence:
- 17_unresolved_items.csv records entries with `nfun_macro` type and `__NFUN_N__` values, all marked `UNKNOWN` with note "macro name carries no recoverable semantics"
- The same macro token (`__NFUN_154__`, `__NFUN_153__`, `__NFUN_132__`) appears across unrelated packages (Postal2Game, GameTypes, PLGame, UWindow, Inventory, MultiGame, etc.) with consistent usage patterns
- No extractor mapping table, native declaration, or operator declaration was found in the project

### 3.2 Identity status for each target

| Macro | Numeric suffix | Identity status | Reasoning |
|---|---|---|---|
| `__NFUN_153__` | 153 | `IDENTITY_UNRESOLVED` | No mapping table found; numeric suffix not proven to be a native index |
| `__NFUN_154__` | 154 | `IDENTITY_UNRESOLVED` | No mapping table found; numeric suffix not proven to be a native index |
| `__NFUN_132__` | 132 | `IDENTITY_UNRESOLVED` | No mapping table found; numeric suffix not proven to be a native index |

### 3.3 Package scope

The macros are **package-independent** — the same token (`__NFUN_154__`, etc.) appears across multiple packages with consistent semantics, suggesting a global decompiler identifier rather than a package-specific one.

---

## 4. Operator Semantics

### 4.1 `__NFUN_154__(A, B)`

**Proposed operation:** Equality comparison `A == B`

**Evidence:**
- 100+ occurrences across 30+ packages, all in `if(__NFUN_154__(A, B))` conditional contexts
- `__NFUN_154__(i, -1)` — index comparison to sentinel value -1 (not found)
- `__NFUN_154__(i, 0)` — index comparison to zero
- `__NFUN_154__(Key, 200)` / `__NFUN_154__(Key, int(i.HotKey))` — key code comparison
- `__NFUN_154__(int(Role), int(ROLE_Authority))` — role enum comparison
- `__NFUN_154__(Bloodied, 1)` / `__NFUN_154__(CatOnGun, 1)` / `__NFUN_154__(Health, 1)` — byte/int comparison to 1
- `__NFUN_154__(TheGameState.CurrentDay, 6)` / `__NFUN_154__(TheGameState.CurrentDay, 4)` / `__NFUN_154__(TheGameState.CurrentDay, 0)` — day value comparison
- `__NFUN_154__(4, TheGameState.CurrentDay)` — operand order varies (constant first)
- `__NFUN_154__(TheGameState.startday, 0)` — property comparison to zero

**Semantics status:** `SEMANTICS_STATICALLY_INFERRED` (not confirmed by native declaration)

### 4.2 `__NFUN_153__(A, B)`

**Proposed operation:** Greater-than-or-equal comparison `A >= B`

**Evidence:**
- `__NFUN_153__(float(JoyRepeatDelay), 0.0500000)` — delay threshold check
- `__NFUN_153__(HistoryCur - HistoryTop, 16)` — history buffer wrap threshold
- `__NFUN_153__(CRPos, 0)` / `__NFUN_153__(SpacePos, 0)` — position threshold checks
- `__NFUN_153__(TheGameState.CurrentDay, 7)` in `TWPGameInfo.GetTWPInfo` — produces `">= DAY_PLMONDAY"` message when true, `"< DAY_PLMONDAY"` when false — this is the strongest evidence: if `__NFUN_153__(CurrentDay, 7)` means CurrentDay >= 7, then the message `">= DAY_PLMONDAY"` is consistent
- `__NFUN_153__(TheGameState.CurrentDay, 6)` in `TWPGameInfo.EndOfFirstWeek` — end of first week check
- `__NFUN_153__(TheGameState.CurrentDay, 5)` in `TWPGameInfo.DudeShouldBeBandaged` — day threshold check
- `__NFUN_153__(TheGameState.CurrentDay, 5)` in `AWPGameInfo.IsWeekend` — weekend threshold check

**Semantics status:** `SEMANTICS_STATICALLY_INFERRED` (not confirmed by native declaration)

### 4.3 `__NFUN_132__(A, B)`

**Proposed operation:** Logical OR `A || B`

**Evidence:**
- `__NFUN_132__(bUWindowActive, Child.bLeaveOnscreen)` — combining two booleans
- `__NFUN_132__(__NFUN_154__(i, -1), __NFUN_154__(j, -1))` — combining two equality comparisons
- `__NFUN_132__(bTransient, bTransientNoDeactivate)` — combining two booleans
- `__NFUN_132__(__NFUN_154__(Key, 200), __NFUN_154__(Key, 78))` — combining two key comparisons

**Semantics status:** `SEMANTICS_STATICALLY_INFERRED` (not confirmed by native declaration)

### 4.4 Composite expression assessment

**TWP:** `__NFUN_132__(__NFUN_154__(TheGameState.CurrentDay, 5), __NFUN_154__(TheGameState.CurrentDay, 6))`
- Under static inference: `(CurrentDay == 5) || (CurrentDay == 6)`
- **Cannot be called EXACT_SEMANTICS_CONFIRMED** because component operator identities are unresolved

**AWP:** `__NFUN_153__(TheGameState.CurrentDay, 5)`
- Under static inference: `CurrentDay >= 5`
- **Cannot be called EXACT_SEMANTICS_CONFIRMED** because operator identity is unresolved

---

## 5. CurrentDay Value Semantics

### 5.1 Property identity

| Field | Value |
|---|---|
| Owning class | `Postal2Game.GameState` |
| Package | Postal2Game |
| Property type | `int` |
| Inherited by | AWGameState, PLBaseGameState, PLGameState, TWPGameState |
| Accessor | `P2GameInfoSingle.GetCurrentDay()` returns `TheGameState.CurrentDay` |
| Source | `analysis/phase2g/inventory_economy/02_item_taxonomy.csv` (GameState property list); `decompiled_functions/Postal2Game/P2GameInfoSingle/GetCurrentDay.uc` lines 9-15 |

### 5.2 Initialization and assignment paths

| Assignment | Function | Trigger | Value/expression | Source locator |
|---|---|---|---|---|
| Default initialization | GameState defaultproperties | Class load | Value not extracted | `analysis/phase2g/inventory_economy/02_item_taxonomy.csv` |
| Day advancement | `P2GameInfoSingle.PostTravel` | After level travel | `CurrentDay = NextDay()` | `decompiled_functions/Postal2Game/P2GameInfoSingle/PostTravel.uc` lines 214-240 |
| Day advancement | `P2GameInfoSingle.SendPlayerToNextDay` | Next day travel | `NextDay = CurrentDay + 1` | `decompiled_functions/Postal2Game/P2GameInfoSingle/SendPlayerToNextDay.uc` lines 9-33 |
| Debug override | `P2GameInfoSingle.SetDay` | Debug cheat (`DebugEnabled()`) | Arbitrary day value | `decompiled_functions/Postal2Game/P2GameInfoSingle/SetDay.uc` lines 9-87 |
| Save restoration | `P2GameInfoSingle.RestoreDayAndErrands` | Post-load replay | From saved state (engine-level) | `decompiled_functions/Postal2Game/P2GameInfoSingle/RestoreDayAndErrands.uc` lines 9-65 |

### 5.3 Numeric value interpretation

| Value | Day label | Evidence | Status |
|---|---|---|---|
| 0 | "Demoday" | `GameTypes.int` [DayBase0] Description=Demoday | DAY_LABEL_DIRECTLY_CONFIRMED |
| 1-7 | Monday-Sunday | .ini DayBase1-DayBase7 entries exist; `TWPGameInfo.GetDayName` uses `DayNames[TheGameState.CurrentDay]` | DAY_LABEL_CORROBORATED |
| 5 | Not explicitly labeled as weekend | No extracted evidence maps day 5 to "weekend" | NUMERIC_VALUE_ONLY |
| 6 | Not explicitly labeled as weekend | No extracted evidence maps day 6 to "weekend" | NUMERIC_VALUE_ONLY |

Values 5 and 6 are **numeric values only** — no direct day-label mapping establishes them as "weekend days" in the extracted v5100 evidence.

---

## 6. GameInfo Class Registry and Inheritance

### 6.1 Class inventory

| Class | Package | Class ID | Parent | Inheritance chain | IsWeekend owner | CheckForErrandCompletion owner | SendPlayerTo owner |
|---|---|---|---|---|---|---|---|
| P2GameInfoSingle | Postal2Game | 81 | P2GameInfo | P2GameInfoSingle < P2GameInfo < FPSGameInfo < GameInfo < Info < Actor < Object | Self (local: `return false`) | Self | Self |
| AWGameSP | GameTypes | 1865 | P2GameInfoSingle | AWGameSP < P2GameInfoSingle < ... | Self (local: `return true`) | Inherited (P2GameInfoSingle) | Inherited (P2GameInfoSingle) |
| AWGameSPFinal | GameTypes | 1866 | AWGameSP | AWGameSPFinal < AWGameSP < P2GameInfoSingle < ... | Inherited (AWGameSP: `return true`) | Inherited (P2GameInfoSingle) | Inherited (P2GameInfoSingle) |
| AWPGameInfo | GameTypes | 1875 | GameSinglePlayer | AWPGameInfo < GameSinglePlayer < P2GameInfoSingle < ... | Self (local: `__NFUN_153__(CurrentDay, 5)`) | Inherited (P2GameInfoSingle) | Inherited (P2GameInfoSingle) |
| GameSinglePlayer | GameTypes | 1859 | P2GameInfoSingle | GameSinglePlayer < P2GameInfoSingle < ... | Inherited (P2GameInfoSingle: `return false`) | Inherited (P2GameInfoSingle) | Inherited (P2GameInfoSingle) |
| GameSinglePlayerDemo | GameTypes | 1877 | P2GameInfoSingle | GameSinglePlayerDemo < P2GameInfoSingle < ... | Inherited (P2GameInfoSingle: `return false`) | Inherited (P2GameInfoSingle) | Inherited (P2GameInfoSingle) |
| EmptyGameInfo | GameTypes | 1868 | P2GameInfoSingle | EmptyGameInfo < P2GameInfoSingle < ... | Inherited (P2GameInfoSingle: `return false`) | Inherited (P2GameInfoSingle) | Inherited (P2GameInfoSingle) |
| PLBaseGameInfo | PLBase | 303 | P2GameInfoSingle | PLBaseGameInfo < P2GameInfoSingle < ... | Inherited (P2GameInfoSingle: `return false`) | Inherited (P2GameInfoSingle) | Inherited (P2GameInfoSingle) |
| PLGameInfo | PLGame | 385 | PLBaseGameInfo | PLGameInfo < PLBaseGameInfo < P2GameInfoSingle < ... | Inherited (P2GameInfoSingle: `return false`) | Self (local override) | Self (local override) |
| PLGameInfo | (name_conflict)_PLGame | 276 | PLBaseGameInfo | (name_conflict)_PLGame.PLGameInfo < PLBaseGameInfo < ... | Inherited (P2GameInfoSingle: `return false`) | Self (local override) | Self (local override) |
| TWPGameInfo | PLGame | 386 | AWPGameInfo | TWPGameInfo < AWPGameInfo < GameSinglePlayer < P2GameInfoSingle < ... | Self (local: `__NFUN_132__(__NFUN_154__(CurrentDay,5), __NFUN_154__(CurrentDay,6))`) | Self (local override) | Self (local override) |

Source: `analysis/phase2f/world_level/01_world_level_class_inventory.csv`, decompiled function bodies.

### 6.2 Method-specific inheritance findings

- **`IsWeekend()`**: 4 local implementations (P2GameInfoSingle, AWGameSP, AWPGameInfo, TWPGameInfo). All other classes inherit.
- **`CheckForErrandCompletion()`**: Local implementations in P2GameInfoSingle, PLGameInfo (×2 packages), TWPGameInfo. DayBase has a separate implementation (no IsWeekend branch). AWGameSP, AWPGameInfo, GameSinglePlayer inherit from P2GameInfoSingle.
- **`SendPlayerTo()`**: Local implementations in P2GameInfoSingle, PLGameInfo (×2), TWPGameInfo, P2GameMod (final, different class hierarchy). AWGameSP, AWPGameInfo, GameSinglePlayer inherit from P2GameInfoSingle.
- **`DisplayMapCrossOut()`**: Only `P2Player.DisplayMapCrossOut` — no overrides in any package.

### 6.3 Dispatch confidence

- Unqualified `IsWeekend()` calls in `CheckForErrandCompletion` participate in virtual dispatch → effective implementation depends on runtime GameInfo class
- Qualified `P2GameInfoSingle(Level.Game).IsWeekend()` calls statically bind to `P2GameInfoSingle.IsWeekend` → always returns `false` regardless of runtime class
- Dispatch semantics assumed (UnrealScript virtual dispatch) but not explicitly documented in extracted evidence → `STATIC_INFERENCE`

---

## 7. Game Mode Activation and Selection Closure

### 7.1 Configuration registration evidence

| .ini file | Section/line | Entry | Class | MetaClass |
|---|---|---|---|---|
| GameTypes.int | line 2 | `Object=(Name=GameTypes.GameSinglePlayer,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)` | GameSinglePlayer | P2GameInfoSingle |
| GameTypes.int | line 3 | `Object=(Name=GameTypes.AWGameSPFinal,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)` | AWGameSPFinal | P2GameInfoSingle |
| GameTypes.int | line 4 | `Object=(Name=GameTypes.AWPGameInfo,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)` | AWPGameInfo | P2GameInfoSingle |
| WorkshopInfo.int | line 3 | `Object=(Name=GameTypes.EmptyGameInfo,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)` | EmptyGameInfo | P2GameInfoSingle |
| GameTypes.int | [GameSinglePlayerDemo] | `DefaultPlayerName=TheDude` etc. | GameSinglePlayerDemo | P2GameInfoSingle |

Note: `AWGameSP` itself is NOT directly registered; `AWGameSPFinal` (which extends `AWGameSP`) is the registered Apocalypse Weekend class.

### 7.2 Mode association status per candidate

| Candidate | Association status | Evidence | Limitation |
|---|---|---|---|
| GameSinglePlayer (retail Postal 2) | MODE_SELECTION_CONFIRMED | .ini registration + class inventory | Configuration precedence not established in extracted evidence |
| AWGameSPFinal (Apocalypse Weekend) | MODE_SELECTION_CONFIRMED | .ini registration + inheritance AWGameSPFinal < AWGameSP | AWGameSP itself not registered; AWGameSPFinal is |
| AWPGameInfo (A Week In Paradise) | MODE_SELECTION_CONFIRMED | .ini registration + class inventory | IsWeekend semantics depend on unresolved `__NFUN_153__` |
| EmptyGameInfo (sandbox/test) | MODE_SELECTION_CONFIRMED | .ini registration + class inventory | Test/placeholder mode, not gameplay |
| GameSinglePlayerDemo (demo) | MODE_SELECTION_CONFIRMED | .ini registration + class inventory | Demo-specific maps absent from retail |
| TWPGameInfo (Two Weeks) | MODE_SELECTION_UNRESOLVED | Class exists (32 functions); PLMenuStart_TwoWeeks references exist | No .ini registration found as playable GameInfo |
| PLGameInfo (Paradise Lost) | MODE_SELECTION_UNRESOLVED | Class exists (20 functions); no .ini registration found | No .ini registration found as playable GameInfo |

### 7.3 Registration vs selection distinction

Configuration registration proves a class is **available** as a GameInfo, not that it is **selected** as the active GameInfo for a mode. The extracted evidence does not establish configuration precedence rules or engine-level class instantiation logic. TWPGameInfo and PLGameInfo exist as classes but their runtime selection as playable GameInfo is unresolved.

---

## 8. Mode-Specific Weekend Branch Matrix

| Game mode | GameInfo class | Package | Association status | Effective IsWeekend owner | IsWeekend expression | Macro semantics | CurrentDay semantics | IsWeekend behavior | CheckForErrandCompletion owner | True branch | False branch | SendPlayerTo owner | Mode-specific state effect | DisplayMapCrossOut path | Dispatch confidence | Runtime selection status | Evidence grade |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Postal 2 (retail) | GameSinglePlayer | GameTypes | MODE_SELECTION_CONFIRMED | P2GameInfoSingle (inherited) | `return false;` | N/A (literal) | N/A | Always false — weekend branch never taken | P2GameInfoSingle | N/A (never taken) | Falls through to recursion (no DisplayMapCrossOut in this function) | P2GameInfoSingle | None | Via SendPlayerTo load-screen logic | V5100_DIRECT (body), STATIC_INFERENCE (dispatch) | MODE_SELECTION_CONFIRMED | V5100_DIRECT |
| Apocalypse Weekend | AWGameSPFinal | GameTypes | MODE_SELECTION_CONFIRMED | AWGameSP (inherited) | `return true;` | N/A (literal) | N/A | Always true — weekend branch always taken when SendToURL set | P2GameInfoSingle (inherited) | `SendPlayerTo(ThisPlayer, SendToURL)` if SendToURL set; `DisplayMapCrossOut` if empty | N/A (IsWeekend always true) | P2GameInfoSingle (inherited) | None | Via SendPlayerTo | V5100_DIRECT (body), STATIC_INFERENCE (dispatch) | MODE_SELECTION_CONFIRMED | V5100_DIRECT |
| A Week In Paradise | AWPGameInfo | GameTypes | MODE_SELECTION_CONFIRMED | Self (local override) | `__NFUN_153__(TheGameState.CurrentDay, 5)` | SEMANTICS_STATICALLY_INFERRED as `>=` | NUMERIC_VALUE_ONLY | `CurrentDay >= 5` — days 5,6,7 treated as weekend (under static inference) | P2GameInfoSingle (inherited) | `SendPlayerTo(ThisPlayer, SendToURL)` if SendToURL set; `DisplayMapCrossOut` if empty | Falls through to recursion | P2GameInfoSingle (inherited) | None | Via SendPlayerTo | V5100_DIRECT (body), STATIC_INFERENCE (dispatch, semantics) | MODE_SELECTION_CONFIRMED | V5100_DIRECT |
| Two Weeks (Paradise Lost) | TWPGameInfo | PLGame | MODE_SELECTION_UNRESOLVED | Self (local override) | `__NFUN_132__(__NFUN_154__(TheGameState.CurrentDay,5), __NFUN_154__(TheGameState.CurrentDay,6))` | SEMANTICS_STATICALLY_INFERRED as `||` and `==` | NUMERIC_VALUE_ONLY | `CurrentDay == 5 || CurrentDay == 6` (under static inference) | Self (local override) | `SendPlayerTo(ThisPlayer, SendToURL)` if SendToURL set; `DisplayMapCrossOut` if empty | Falls through to recursion | Self (local override) | `bShowHatersDuringLoad=false` when CurrentDay==13 | Via SendPlayerTo load-screen logic | V5100_DIRECT (body), STATIC_INFERENCE (dispatch, semantics) | MODE_SELECTION_UNRESOLVED | V5100_DIRECT (class), UNRESOLVED (selection) |
| Paradise Lost | PLGameInfo | PLGame | MODE_SELECTION_UNRESOLVED | P2GameInfoSingle (inherited via PLBaseGameInfo) | `return false;` | N/A (literal) | N/A | Always false — weekend branch never taken | Self (local override) | N/A (never taken) | Falls through to recursion | Self (local override) | `bShowHatersDuringLoad=false` when CurrentDay==6 | Via SendPlayerTo load-screen logic | V5100_DIRECT (body), STATIC_INFERENCE (dispatch) | MODE_SELECTION_UNRESOLVED | V5100_DIRECT (class), UNRESOLVED (selection) |
| Sandbox/test | EmptyGameInfo | GameTypes | MODE_SELECTION_CONFIRMED | P2GameInfoSingle (inherited) | `return false;` | N/A (literal) | N/A | Always false — weekend branch never taken | P2GameInfoSingle (inherited) | N/A (never taken) | Falls through to recursion | P2GameInfoSingle (inherited) | None | Via SendPlayerTo | V5100_DIRECT (body), STATIC_INFERENCE (dispatch) | MODE_SELECTION_CONFIRMED | V5100_DIRECT |
| Demo | GameSinglePlayerDemo | GameTypes | MODE_SELECTION_CONFIRMED | P2GameInfoSingle (inherited) | `return false;` | N/A (literal) | N/A | Always false — weekend branch never taken | P2GameInfoSingle (inherited) | N/A (never taken) | Falls through to recursion | P2GameInfoSingle (inherited) | None | Via SendPlayerTo | V5100_DIRECT (body), STATIC_INFERENCE (dispatch) | MODE_SELECTION_CONFIRMED | V5100_DIRECT |

**Branch correction preserved from previous investigation:** When `IsWeekend()` is `false`, `P2GameInfoSingle.CheckForErrandCompletion` does NOT call `DisplayMapCrossOut` — it falls through to the recursion at line 49. Line 46 (`DisplayMapCrossOut`) is reached only when `IsWeekend()` is `true` AND `SendToURL` is empty.

---

## 9. Phase 2F-2 Relationship and Implications

The Phase 2F-2 report (§12 of `20_world_level_final_report.md`) describes the `P2GameInfoSingle.CheckForErrandCompletion` branch as: "when the day is a weekend, sets `bCrossOutErrandDuringLoad` and calls `SendPlayerTo(ThisPlayer, SendToURL)`; otherwise it calls `DisplayMapCrossOut` instead."

This investigation finds:
1. The prose correctly describes the `IsWeekend()==true` → `SendPlayerTo` path
2. The prose's "otherwise → DisplayMapCrossOut" claim for `IsWeekend()==false` is **not supported** by the body — line 46 is inside the `IsWeekend()==true` block (else of `SendToURL==""`), not an else for `IsWeekend()==false`
3. The prose describes only the base implementation and does not address how AWGameSP, AWPGameInfo, or TWPGameInfo overrides change which branch is taken at runtime

Classification: `BASE_IMPLEMENTATION_ONLY` — the prose describes the base implementation accurately for the true branch but inaccurately for the false branch, and does not address override behavior.

No previous report was modified.

---

## 10. Evidence Limitations

1. **Macro identity unresolved:** `__NFUN_*` numeric suffixes are not proven to map to native function indices. No mapping table found.
2. **Operator semantics inferred, not confirmed:** `__NFUN_154__` as `==`, `__NFUN_153__` as `>=`, `__NFUN_132__` as `||` are static inferences from usage patterns only.
3. **CurrentDay day labels:** Values 5 and 6 have no direct day-label confirmation in extracted evidence.
4. **TWPGameInfo/PLGameInfo mode selection:** Class existence confirmed but no .ini registration or static mode-selection path found.
5. **No runtime observation:** Game was not executed; no runtime behavior observed.
6. **Dispatch semantics:** UnrealScript virtual dispatch assumed but not explicitly documented in extracted evidence.

---

## 11. Unresolved Questions

| ID | Question |
|---|---|
| UQ-01 | What does `__NFUN_*` numeric suffix encode? Is it a native function index, decompiler identifier, or dispatch-table index? |
| UQ-02 | Is `__NFUN_154__` definitively an equality comparison `==`? |
| UQ-03 | Is `__NFUN_153__` definitively a greater-than-or-equal comparison `>=`? |
| UQ-04 | Is `__NFUN_132__` definitively a logical OR `||`? |
| UQ-05 | Is the TWP expression `(CurrentDay == 5) || (CurrentDay == 6)` definitively correct? |
| UQ-06 | Is the AWP expression `CurrentDay >= 5` definitively correct? |
| UQ-07 | What day labels correspond to CurrentDay values 5 and 6? |
| UQ-08 | Is TWPGameInfo instantiated as the GameInfo at runtime in any playable mode? |
| UQ-09 | Is PLGameInfo instantiated as the GameInfo at runtime in any playable mode? |
| UQ-10 | Does `P2GameInfoSingle(Level.Game).IsWeekend()` (qualified cast) always return `false` regardless of runtime GameInfo class? |

---

## 12. Deliverables

All ten authorized deliverables are present in `analysis/phase2f/weekend_operator_macro_mode_activation/`:

1. `WEEKEND_OPERATOR_MACRO_MODE_ACTIVATION_CLOSURE.md` — This report
2. `01_native_macro_identity_catalog.csv` — Macro identity catalog
3. `02_native_macro_semantics_evidence.csv` — Macro semantics evidence
4. `03_currentday_value_semantics.csv` — CurrentDay value semantics
5. `04_gameinfo_class_registry.csv` — GameInfo class registry
6. `05_gamemode_activation_evidence.csv` — Game mode activation evidence
7. `06_mode_specific_weekend_branch_matrix.csv` — Mode-specific weekend branch matrix
8. `07_unresolved_questions.csv` — Unresolved questions
9. `08_validation_checks.csv` — Validation checks
10. `09_sha256_manifest.sha256` — SHA-256 manifest

No previous sealed artifacts were modified. Batch 09 remains NOT STARTED. Phase 3 remains NOT STARTED.