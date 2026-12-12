# GAMETYPE INT REGISTRY → MENU SELECTION → STARTUP URL → GAMEINFO ACTIVATION TRACE

**Project:** POSTAL 2 v5100 — Evidence-Based Static Reverse Engineering  
**Task:** GameType INT Registry → Menu Selection → Startup URL → GameInfo Activation Trace  
**Output directory:** `analysis/phase2f/gametype_int_menu_startup_activation/`  
**Research mode:** Strictly read-only static investigation of existing evidence  
**Database SHA-256:** `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` (unchanged)  
**Final status:** `PARTIALLY_RESOLVED`

---

## 1. Executive Conclusion

This investigation reconstructed the complete static selection chain from `.int` registry registration through menu display, user selection, startup URL construction, and GameInfo activation for POSTAL 2 v5100.

### Key findings

**Registry (V5100_DIRECT):** Four `.int` files contain `Object=` registrations with `MetaClass=Postal2Game.P2GameInfoSingle`:

| Registry file | Registered classes |
|---|---|
| `game/POSTAL 2/System/GameTypes.int` lines 2-4 | GameTypes.GameSinglePlayer, GameTypes.AWGameSPFinal, GameTypes.AWPGameInfo |
| `game/POSTAL 2/System/WorkshopInfo.int` lines 2-4 | GameTypes.GameSinglePlayer, GameTypes.AWGameSPFinal, GameTypes.AWPGameInfo |
| `game/POSTAL 2/Paradise Lost/System/PLGame.int` line 2 | PLGame.PLGameInfo |
| `game/POSTAL 2/Paradise Lost/System/WorkshopInfoDLC.int` lines 2-3 | PLGame.PLGameInfo, PLGame.TWPGameInfo |

**Critical correction:** `EmptyGameInfo` and `GameSinglePlayerDemo` appear as section headers (`[EmptyGameInfo]`, `[GameSinglePlayerDemo]`) in `GameTypes.int` and `Paradise Lost/System/GameTypes.int` but have **NO** `Object=(Name=...,Class=Class,MetaClass=...)` registration line in any `.int` file. They are NOT registered GameInfo classes and would NOT appear in the workshop game combo menu.

**Enumeration (V5100_DIRECT):** `Shell.WorkshopStartMatchCW.FillInGameCombo()` calls `GetPlayerOwner().GetNextIntDesc("P2GameInfoSingle", i, NextGame, NextCategory)` — a native engine function that reads .int registry entries filtered by MetaClass. Each enumerated class is loaded via `DynamicLoadObject(Games[MaxGames], Class'Core.Class')` and added to `GameCombo` using `TempClass.default.GameName` as the display label.

**Selection (V5100_DIRECT):** `WorkshopStartMatchCW.Created.uc` line 124: `BotmatchParent.GameType = Games[Selection]` stores the class name string. Line 125: `BotmatchParent.GameClass = Class<GameInfo>(DynamicLoadObject(BotmatchParent.GameType, Class'Core.Class'))` loads the Class object. Line 127: `UseClass = Class<P2GameInfoSingle>(BotmatchParent.GameClass)`.

**Startup URL (V5100_DIRECT):** `Shell.WorkshopStartGameCW.StartPressed.uc` constructs the URL:
1. `StartGameURL = __NFUN_112__(UseClass.default.MainMenuURL, UseClass.static.GetStartURL(false))`
2. `GetStartURL.uc` line 26: `StartURL = __NFUN_112__(__NFUN_112__(StartURL, "?Game="), string(default.Class))` — adds `?Game=` parameter
3. `StartGameURL = __NFUN_112__(StartGameURL, "?Workshop=1")`
4. `StartGameURL = __NFUN_112__(__NFUN_112__(StartGameURL, "?Class="), UseClass.default.DefaultPlayerClassName)`
5. `StartGameURL = __NFUN_112__(__NFUN_112__(StartGameURL, "?Mutator="), MutatorList)`
6. `UseGame.SendPlayerTo(p2p, StartGameURL)` — sends player to URL

The `?Game=` parameter IS used, with the value being `string(default.Class)` — the package-qualified class name (e.g., "GameTypes.GameSinglePlayer").

**Non-workshop path:** `Shell.MenuStart.Notify.uc` uses hardcoded class references (`Class'GameTypes.AWPGameInfo'`, `Class'GameTypes.GameSinglePlayer'`, `Class'GameTypes.AWGameSPFinal'`) for `StartAW7`, `StartMF`, `StartWeekend` buttons. These call `GetStartURL()` (which adds `?Game=`) then `MenuStart2.uc` calls `UseGame.SendPlayerTo(p2p, __NFUN_112__(StartGameURL, "?Mutator=?Workshop=0"))`.

**Multiplayer/debug paths:** Multiple files construct URLs with explicit `?Game=` + `GameType` parameter, then call `GetPlayerOwner().ClientTravel(URL, 0, false)`.

**Engine resolution boundary:** The `?Game=` URL parameter is passed to `ClientTravel()` or `SendPlayerTo()`, but the engine-side code that parses `?Game=`, resolves the class name string to a Class object, and instantiates the GameInfo is in native engine code not present in the decompiled v5100 evidence. Runtime instantiation is `RUNTIME_INSTANTIATION_UNCONFIRMED`.

**Final status:** `PARTIALLY_RESOLVED` — the static chain from registry → enumeration → menu → selection → URL construction → SendPlayerTo/ClientTravel call is established, but the engine-side class resolution and instantiation boundary is not established in the available evidence.

---

## 2. Search Scope and Methodology

### Searched files

All `.int` files under `game/POSTAL 2/System/` and `game/POSTAL 2/Paradise Lost/System/` were searched for GameInfo registrations. All decompiled function bodies under `decompiled_functions/` were searched for:
- `GetNextInt`, `GetNextIntDesc`
- `MetaClass`, `P2GameInfoSingle`
- `?Game=`
- `FillInGameCombo`
- `StartPressed`
- `SendPlayerTo`
- `ClientTravel`
- `GetStartURL`

### Methods

- Direct file reading of all `.int` files containing `Object=` entries with `MetaClass=P2GameInfoSingle`
- Direct reading of all decompiled function bodies in the selection chain
- Cross-reference of class inventory CSV for class existence verification
- No game execution, no configuration modification, no fresh extraction

---

## 3. Full .INT Registry Findings

### Registrations with Object= entries (MetaClass=Postal2Game.P2GameInfoSingle)

| # | Registry file | Section/line | Object name | Registered class | MetaClass |
|---|---|---|---|---|---|
| 1 | `game/POSTAL 2/System/GameTypes.int` | line 2 | GameTypes.GameSinglePlayer | GameTypes.GameSinglePlayer | Postal2Game.P2GameInfoSingle |
| 2 | `game/POSTAL 2/System/GameTypes.int` | line 3 | GameTypes.AWGameSPFinal | GameTypes.AWGameSPFinal | Postal2Game.P2GameInfoSingle |
| 3 | `game/POSTAL 2/System/GameTypes.int` | line 4 | GameTypes.AWPGameInfo | GameTypes.AWPGameInfo | Postal2Game.P2GameInfoSingle |
| 4 | `game/POSTAL 2/System/WorkshopInfo.int` | line 2 | GameTypes.GameSinglePlayer | GameTypes.GameSinglePlayer | Postal2Game.P2GameInfoSingle |
| 5 | `game/POSTAL 2/System/WorkshopInfo.int` | line 3 | GameTypes.AWGameSPFinal | GameTypes.AWGameSPFinal | Postal2Game.P2GameInfoSingle |
| 6 | `game/POSTAL 2/System/WorkshopInfo.int` | line 4 | GameTypes.AWPGameInfo | GameTypes.AWPGameInfo | Postal2Game.P2GameInfoSingle |
| 7 | `game/POSTAL 2/Paradise Lost/System/PLGame.int` | line 2 | PLGame.PLGameInfo | PLGame.PLGameInfo | Postal2Game.P2GameInfoSingle |
| 8 | `game/POSTAL 2/Paradise Lost/System/WorkshopInfoDLC.int` | line 2 | PLGame.PLGameInfo | PLGame.PLGameInfo | Postal2Game.P2GameInfoSingle |
| 9 | `game/POSTAL 2/Paradise Lost/System/WorkshopInfoDLC.int` | line 3 | PLGame.TWPGameInfo | PLGame.TWPGameInfo | Postal2Game.P2GameInfoSingle |

### Section headers without Object= registration (NOT registered GameInfo classes)

| # | Registry file | Section/line | Section name | Contains GameName/GameDescription |
|---|---|---|---|---|
| 10 | `game/POSTAL 2/System/GameTypes.int` | line 242 | [EmptyGameInfo] | Yes (GameNameShort=Sandbox, GameDescription, DefaultPlayerName, GameName) |
| 11 | `game/POSTAL 2/System/GameTypes.int` | line 251 | [GameSinglePlayerDemo] | Yes (YouHaveMessage, MinutesMessage, MinuteMessage, SecondsMessage, DefaultPlayerName, GameName) |
| 12 | `game/POSTAL 2/Paradise Lost/System/GameTypes.int` | line 55 | [GameSinglePlayerDemo] | Yes |
| 13 | `game/POSTAL 2/Paradise Lost/System/GameTypes.int` | line 152 | [EmptyGameInfo] | Yes |

### Duplicate registration

`GameTypes.int` and `WorkshopInfo.int` contain identical registrations for the same 3 classes. `PLGame.int` and `WorkshopInfoDLC.int` both register `PLGame.PLGameInfo`. These duplicates do not cause issues — `FillInGameCombo` deduplicates via `TempGames[]` array and `bAlreadyHave` check.

---

## 4. Registry Enumeration Call Chain

### Enumeration API

`Engine.Actor.GetNextIntDesc()` — `native final function GetNextIntDesc()` (decompiled body shows no implementation — native engine function). Also `Engine.Actor.GetNextInt()` — `native final function GetNextInt()`.

### Call sites

| Caller | Package | Function | MetaClass filter | Purpose |
|---|---|---|---|---|
| `Shell.WorkshopStartMatchCW.FillInGameCombo` | Shell | FillInGameCombo | "P2GameInfoSingle" | Enumerate SP GameInfo classes for workshop menu |
| `UTBrowser.UMenuStartMatchClientWindow.FillInGameCombo` | UTBrowser | FillInGameCombo | "MpGameInfo" | Enumerate MP GameInfo classes |
| `UTServerAdmin.LoadGameTypes` | UTServerAdmin | LoadGameTypes | "MultiBase.MpGameInfo" | Server admin game type loading |
| `MenuAdminGameType.LoadGameTypes` | Shell | LoadGameTypes | "MultiBase.MpGameInfo" | Admin game type menu |
| `MpTeamInfo.FillComboWithCompatibleTeams` | MultiBase | FillComboWithCompatibleTeams | "MultiBase.MpTeamInfo" | Team combo filling |
| `UWindowMainClientWindow.Created` | UBrowser | Created | ServerListWindowClass | Server list window enumeration |

### Single-player enumeration trace (Workshop path)

```
Registry entry (Object=...MetaClass=P2GameInfoSingle)
  → GetNextIntDesc("P2GameInfoSingle", i, NextGame, NextCategory)
    → NextGame = class name string (e.g., "GameTypes.GameSinglePlayer")
    → NextCategory = category string
  → Dedup check: TempGames[] array, bAlreadyHave flag
  → DynamicLoadObject(Games[MaxGames], Class'Core.Class')
    → TempClass = Class object
  → GameCombo.AddItem(TempClass.default.GameName)
    → Display label = GameName default property (e.g., "POSTAL 2")
  → Games[MaxGames] = NextGame
    → Underlying identifier = class name string
```

---

## 5. Menu Candidate Discovery

### Menu classes identified

| Class | Package | Purpose | Evidence |
|---|---|---|---|
| `Shell.WorkshopStartMatchCW` | Shell | Workshop game mode selection menu | `FillInGameCombo()` enumerates P2GameInfoSingle classes; `GameCombo` UWindowComboControl |
| `Shell.WorkshopStartGameCW` | Shell | Workshop game start / URL construction | `StartPressed()` builds URL from selected GameInfo class |
| `Shell.MenuStart` | Shell | Main menu with hardcoded game buttons | `StartAW7`→`Class'GameTypes.AWPGameInfo'`, `StartMF`→`Class'GameTypes.GameSinglePlayer'`, `StartWeekend`→`Class'GameTypes.AWGameSPFinal'` |
| `UTBrowser.UMenuStartMatchClientWindow` | UTBrowser | Multiplayer start match menu | `FillInGameCombo()` enumerates MpGameInfo classes |
| `UTBrowser.UTStartGameCW` | UTBrowser | Multiplayer start game | `StartPressed()` builds URL with `?Game=` parameter |
| `Shell.ExpansionMenuStart` | Shell | Expansion menu start | `QuitGameNow()` hardcodes `Class'GameTypes.AWPGameInfo'` with `?Game=GameTypes.AWPGameInfo` |

### Menu control

`UWindowComboControl` — `GameCombo` — created in `WorkshopStartMatchCW.Created.uc` line 28, populated in `FillInGameCombo()`, selection read in `WorkshopStartMatchCW.Created.uc` line 124.

### Display label vs class identity

- Display label: `TempClass.default.GameName` (e.g., "POSTAL 2", "Apocalypse Weekend")
- Underlying identifier: `Games[MaxGames]` = class name string (e.g., "GameTypes.GameSinglePlayer")
- These are DIFFERENT — the display label is the localized GameName, the underlying value is the package-qualified class name

---

## 6. User Selection Flow

### Selection capture

1. `WorkshopStartMatchCW.Created.uc` line 123: `Selection = FillInGameCombo()` — returns selected index
2. Line 124: `BotmatchParent.GameType = Games[Selection]` — stores class name string
3. Line 125: `BotmatchParent.GameClass = Class<GameInfo>(DynamicLoadObject(BotmatchParent.GameType, Class'Core.Class'))` — loads Class object
4. Line 126: `GameCombo.SetSelectedIndex(Selection)` — sets combo box selection

### Default selection

`WorkshopStartMatchCW.Created.uc` lines 68-72: `bFoundSavedGameClass` is set true when `Games[MaxGames]` matches `BotmatchParent.GameType`, and `Selection = MaxGames`. This restores the previously selected game type from `BotmatchParent.GameType`.

### Persistence

`BotmatchParent.GameType` is a property on `UMenuBotmatchClientWindow` — persists across menu navigation within a session. Configuration persistence via `SaveConfig` was not found for the GameType selection specifically. The `WorkshopGameModsPage` uses `ConsoleCommand("set", "Shell.WorkshopStartGameCW MutatorList", ...)` for mutator persistence, but no equivalent was found for GameType.

### Non-workshop path selection

`Shell.MenuStart.Notify.uc` — hardcoded button handlers:
- `StartAW7`: `StartGameInfo = Class'GameTypes.AWPGameInfo'`
- `StartMF`: `StartGameInfo = Class'GameTypes.GameSinglePlayer'`
- `StartWeekend`: `StartGameInfo = Class'GameTypes.AWGameSPFinal'`
- `StartWorkshop`: Opens `Shell.WorkshopStartGameWindow` → `WorkshopStartMatchCW`

---

## 7. Selection Storage and Persistence

| Variable | Owner class | Format | Persistence | Evidence |
|---|---|---|---|---|
| `BotmatchParent.GameType` | UMenuBotmatchClientWindow | Class name string | Session-only (no SaveConfig found) | `WorkshopStartMatchCW.Created.uc` line 124 |
| `BotmatchParent.GameClass` | UMenuBotmatchClientWindow | Class object | Session-only | `WorkshopStartMatchCW.Created.uc` line 125 |
| `ShellRootWindow(Root).StartGameURL` | ShellRootWindow | URL string | Session-only | `MenuStart.Notify.uc` lines 66, 75, 100, 109, 135, 144 |
| `ShellRootWindow(Root).StartGameInfo` | ShellRootWindow | Class object | Session-only | `MenuStart.Notify.uc` line 78 |
| `UseClass` | WorkshopStartGameCW | Class<P2GameInfoSingle> | Local variable | `WorkshopStartGameCW.StartPressed.uc` line 13 |

No `SaveConfig` call was found for GameType persistence. The selection is stored in menu object properties that exist only for the session.

---

## 8. Startup URL Construction

### Workshop path (Shell.WorkshopStartGameCW.StartPressed.uc)

```
Step 1: UseClass = Class<P2GameInfoSingle>(GameClass)     [selected GameInfo class]
Step 2: StartGameURL = UseClass.default.MainMenuURL        [e.g., "MovieIntro.fuk"]
Step 3: StartGameURL = StartGameURL + UseClass.static.GetStartURL(false)
                                            [GetStartURL adds: URL + "?Game=" + string(default.Class)]
Step 4: StartGameURL = StartGameURL + "?Workshop=1"
Step 5: StartGameURL = StartGameURL + "?Class=" + UseClass.default.DefaultPlayerClassName
Step 6: StartGameURL = StartGameURL + "?Mutator=" + MutatorList
Step 7: UseGame.SendPlayerTo(p2p, StartGameURL)
```

### GetStartURL (Postal2Game.P2GameInfoSingle.GetStartURL.uc)

```
if bIntroMap:
    StartURL = default.IntroURL or default.StartFirstDayURL
StartURL = StartURL + "?Game=" + string(default.Class)
return StartURL
```

### Non-workshop path (Shell.MenuStart.Notify.uc)

```
Step 1: StartGameInfo = Class'GameTypes.AWPGameInfo' [hardcoded per button]
Step 2: StartURL = StartGameInfo.static.GetStartURL(true, SkipCheckbox.GetValue())
                                            [adds: ?Game=string(default.Class)]
Step 3: ShellRootWindow(Root).StartGameURL = StartURL
Step 4: UseGame.SendPlayerTo(p2p, StartGameURL + "?Mutator=?Workshop=0") [MenuStart2.uc line 108]
```

### Multiplayer/Debug path

```
URL = Map + "?Game=" + GameType + "?Mutator=" + MutatorList
GetPlayerOwner().ClientTravel(URL, 0, false)
```

### URL parameter

| Parameter | Value | Source | Paths used |
|---|---|---|---|
| `?Game=` | `string(default.Class)` (package-qualified class name) | `GetStartURL.uc` line 26 | Workshop, non-workshop, multiplayer, debug |
| `?Workshop=1` | literal | `StartPressed.uc` line 34 | Workshop path |
| `?Class=` | `UseClass.default.DefaultPlayerClassName` | `StartPressed.uc` line 35 | Workshop path |
| `?Mutator=` | `MutatorList` | `StartPressed.uc` line 36 | Workshop path |

### Startup vs map travel

| Path | Launch type | GameInfo parameter | Receiver |
|---|---|---|---|
| WorkshopStartGameCW.StartPressed | New game | `?Game=string(default.Class)` via GetStartURL | `SendPlayerTo(p2p, StartGameURL)` |
| MenuStart.Notify (StartAW7/MF/Weekend) | New game | `?Game=string(default.Class)` via GetStartURL | `SendPlayerTo(p2p, StartGameURL + "?Mutator=?Workshop=0")` |
| UTStartGameCW.StartPressed | Multiplayer host | `?Game=GameType` (explicit) | `ClientTravel(URL, 0, false)` |
| UMenuBotmatchClientWindow.StartPressed | Bot match | `?Game=GameType` (explicit) | `ClientTravel(URL, 0, false)` |
| ShellRootWindow.QuitCurrentGame | Return to main menu | `?Game=GamePath` (explicit) | `ClientTravel(..., 0, false)` |
| PLRootWindow.QuitCurrentGame | Return to main menu (PL) | `?Game=PLGame.PLGameInfo` (hardcoded) | `ConsoleCommand("open startup?Game=PLGame.PLGameInfo")` |
| UDebugSmallLoadMapButton.Click | Debug load map | `?Game=GameCombo.GetValue()` | `Root.Master.Travel(URL)` |

---

## 9. Engine Resolution and Instantiation Boundary

### What is established

1. `?Game=` URL parameter is constructed with `string(default.Class)` — the package-qualified class name
2. URL is passed to `SendPlayerTo(p2p, URL)` or `ClientTravel(URL, 0, false)`
3. `SendPlayerTo` is implemented in `Postal2Game.P2GameInfoSingle.SendPlayerTo` (decompiled body available)

### What is NOT established

The engine-side code that:
1. Parses the `?Game=` parameter from the URL string
2. Resolves the class name string to a Class object via `DynamicLoadObject` or equivalent
3. Instantiates the GameInfo class as the active GameInfo for the level
4. Makes the selected `IsWeekend()` implementation effective

This boundary resides in native Unreal Engine code not present in the decompiled v5100 evidence. The decompiled `GetNextInt` and `GetNextIntDesc` bodies show only `native final function` declarations with no implementation.

**Runtime instantiation: `RUNTIME_INSTANTIATION_UNCONFIRMED`**

---

## 10. Candidate-Specific Selection Traces

### GameTypes.GameSinglePlayer

| Stage | Status | Evidence |
|---|---|---|
| Registry | INT_REGISTRATION_CONFIRMED | GameTypes.int line 2, WorkshopInfo.int line 2 |
| Enumeration | CANDIDATE_ENUMERATION_CONFIRMED | GetNextIntDesc("P2GameInfoSingle", ...) in WorkshopStartMatchCW.FillInGameCombo |
| Menu item | MENU_ITEM_CONSTRUCTION_CONFIRMED | GameCombo.AddItem(TempClass.default.GameName) |
| Menu presentation | MENU_PRESENTATION_CONFIRMED | GameCombo displays in WorkshopStartMatchCW |
| User selection | USER_SELECTION_CAPTURE_CONFIRMED | BotmatchParent.GameType = Games[Selection] |
| Startup URL request | STARTUP_URL_CLASS_REQUEST_CONFIRMED | GetStartURL adds ?Game=string(default.Class) |
| Config default | CONFIG_DEFAULT_SELECTION_UNCONFIRMED | No SaveConfig for GameType found |
| Static selection path | STATIC_SELECTION_PATH_CONFIRMED | Complete chain from registry to SendPlayerTo |
| Engine resolution | ENGINE_CLASS_RESOLUTION_UNCONFIRMED | Native engine code not in evidence |
| Runtime instantiation | RUNTIME_INSTANTIATION_UNCONFIRMED | No runtime evidence |

### GameTypes.AWGameSPFinal

Same milestones as GameSinglePlayer. Registered in GameTypes.int line 3 and WorkshopInfo.int line 3. Also referenced in `MenuStart.Notify.uc` line 128: `StartGameInfo = Class'GameTypes.AWGameSPFinal'` (hardcoded "StartWeekend" button).

### GameTypes.AWPGameInfo

Same milestones. Registered in GameTypes.int line 4 and WorkshopInfo.int line 4. Referenced in `MenuStart.Notify.uc` line 60: `StartGameInfo = Class'GameTypes.AWPGameInfo'` (hardcoded "StartAW7" button). Also in `ExpansionMenuStart/QuitGameNow.uc` line 13-14: `UseClass = Class'GameTypes.AWPGameInfo'; StartGameURL = ... "?Game=GameTypes.AWPGameInfo"`.

### PLGame.PLGameInfo

| Stage | Status | Evidence |
|---|---|---|
| Registry | INT_REGISTRATION_CONFIRMED | PLGame.int line 2, WorkshopInfoDLC.int line 2 |
| Enumeration | CANDIDATE_ENUMERATION_CONFIRMED | GetNextIntDesc("P2GameInfoSingle", ...) would enumerate it |
| Menu item | MENU_ITEM_CONSTRUCTION_UNCONFIRMED | No evidence PLGame classes appear in workshop menu |
| Static selection path | SELECTION_PATH_UNRESOLVED | No startup path found that selects PLGameInfo |
| Runtime instantiation | RUNTIME_INSTANTIATION_UNCONFIRMED | |

### PLGame.TWPGameInfo

Same as PLGameInfo. Registered in WorkshopInfoDLC.int line 3. `PLMenuStart_TwoWeeks` references exist in class inventory but no .int registration or static selection path found.

### GameTypes.EmptyGameInfo

| Stage | Status | Evidence |
|---|---|---|
| Class existence | CLASS_EXISTENCE_CONFIRMED | Class inventory line 117 |
| Registry | INT_REGISTRATION_NOT_CONFIRMED | Section header [EmptyGameInfo] at GameTypes.int line 242 and PLGame.int line 152, but NO Object= registration |
| Enumeration | ENUMERATION_UNCONFIRMED | Would NOT be found by GetNextIntDesc("P2GameInfoSingle") since not registered |
| Static selection path | SELECTION_PATH_UNRESOLVED | No menu or URL path found |

### GameTypes.GameSinglePlayerDemo

| Stage | Status | Evidence |
|---|---|---|
| Class existence | CLASS_EXISTENCE_CONFIRMED | Class inventory line 156 |
| Registry | INT_REGISTRATION_NOT_CONFIRMED | Section header [GameSinglePlayerDemo] at GameTypes.int line 251 and PLGame.int line 55, but NO Object= registration |
| Enumeration | ENUMERATION_UNCONFIRMED | Would NOT be found by GetNextIntDesc("P2GameInfoSingle") since not registered |
| Static selection path | SELECTION_PATH_UNRESOLVED | No menu or URL path found |

---

## 11. Previous Report Evidence Correction

### Prior claim

The earlier report `WEEKEND_OPERATOR_MACRO_MODE_ACTIVATION_CLOSURE.md` classified the following as `MODE_SELECTION_CONFIRMED` based on `.int` registrations:

- `GameSinglePlayer`
- `AWGameSPFinal`
- `AWPGameInfo`
- `EmptyGameInfo`
- `GameSinglePlayerDemo`

### What the cited .int evidence actually proves

| Class | What .int proves | What .int does NOT prove |
|---|---|---|
| GameSinglePlayer | INT_REGISTRATION_CONFIRMED (Object= entry with MetaClass=P2GameInfoSingle) | Menu presentation, user selection, startup URL request, runtime instantiation |
| AWGameSPFinal | INT_REGISTRATION_CONFIRMED | Same limitations |
| AWPGameInfo | INT_REGISTRATION_CONFIRMED | Same limitations |
| EmptyGameInfo | CLASS_EXISTENCE_CONFIRMED only (section header, no Object= entry) | Registration as GameInfo class, menu presentation, selection |
| GameSinglePlayerDemo | CLASS_EXISTENCE_CONFIRMED only (section header, no Object= entry) | Same as EmptyGameInfo |

### Corrected status assignments

| Class | Previous status | Corrected status | Reason |
|---|---|---|---|
| GameSinglePlayer | MODE_SELECTION_CONFIRMED | STATIC_SELECTION_PATH_CONFIRMED | Full chain verified: registry → enumeration → menu → selection → URL → SendPlayerTo |
| AWGameSPFinal | MODE_SELECTION_CONFIRMED | STATIC_SELECTION_PATH_CONFIRMED | Full chain verified; also hardcoded in MenuStart StartWeekend button |
| AWPGameInfo | MODE_SELECTION_CONFIRMED | STATIC_SELECTION_PATH_CONFIRMED | Full chain verified; also hardcoded in MenuStart StartAW7 button and ExpansionMenuStart.QuitGameNow |
| EmptyGameInfo | MODE_SELECTION_CONFIRMED | CLASS_EXISTENCE_CONFIRMED | Section header only, no Object= registration, not enumerable by GetNextIntDesc |
| GameSinglePlayerDemo | MODE_SELECTION_CONFIRMED | CLASS_EXISTENCE_CONFIRMED | Section header only, no Object= registration, not enumerable by GetNextIntDesc |
| PLGameInfo | MODE_CLASS_REFERENCE_CONFIRMED | INT_REGISTRATION_CONFIRMED | Registered but no static selection path found |
| TWPGameInfo | MODE_CLASS_REFERENCE_CONFIRMED | INT_REGISTRATION_CONFIRMED | Registered but no static selection path found |

### Why the original report was not modified

Per task mandate, no previous sealed artifact may be modified. This correction memo documents the reassessment independently.

---

## 12. Unresolved Gaps

| Gap | Impact |
|---|---|
| Engine-side `?Game=` parameter parsing not in decompiled evidence | Cannot confirm class resolution from URL string |
| GameInfo instantiation path not in decompiled evidence | Cannot confirm runtime GameInfo object creation |
| `EmptyGameInfo` and `GameSinglePlayerDemo` not registered | Cannot appear in workshop menu; selection path unresolved |
| No `SaveConfig` for GameType selection | Selection not persisted across sessions |
| PLGameInfo/TWPGameInfo no static startup path | Mode selection for PL classes unresolved |
| `GetNextInt`/`GetNextIntDesc` native implementations unavailable | Cannot verify enumeration behavior beyond decompiled caller |

---

## 13. Deliverables

All eleven authorized deliverables are present in `analysis/phase2f/gametype_int_menu_startup_activation/`:

1. `GAMETYPE_INT_MENU_STARTUP_ACTIVATION_TRACE.md` — This report
2. `PRIOR_REPORT_EVIDENCE_CORRECTION.md` — Correction memo
3. `01_int_registry_catalog.csv` — INT registry catalog
4. `02_registry_enumeration_call_chain.csv` — Enumeration call chain
5. `03_game_mode_menu_trace.csv` — Game mode menu trace
6. `04_selection_storage_persistence.csv` — Selection storage/persistence
7. `05_startup_url_construction_trace.csv` — Startup URL construction
8. `06_gameinfo_activation_matrix.csv` — GameInfo activation matrix
9. `07_unresolved_selection_questions.csv` — Unresolved questions
10. `08_validation_checks.csv` — Validation checks
11. `09_sha256_manifest.sha256` — SHA-256 manifest

No previous sealed artifacts were modified. Batch 09 remains NOT STARTED. Phase 3 remains NOT STARTED.