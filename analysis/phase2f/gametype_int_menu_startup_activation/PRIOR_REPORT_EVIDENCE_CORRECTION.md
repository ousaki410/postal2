# PRIOR REPORT EVIDENCE CORRECTION

**Source report:** `analysis/phase2f/weekend_operator_macro_mode_activation/WEEKEND_OPERATOR_MACRO_MODE_ACTIVATION_CLOSURE.md`  
**Correction date:** 2026-11-25  
**Mandate:** No previous sealed artifact was modified. This memo documents the reassessment independently.

---

## 1. Prior Claim and Locator

The prior report's `03_gamemode_activation_evidence.csv` classified the following classes as `MODE_SELECTION_CONFIRMED`:

| Class | Prior report row | Prior status | Cited evidence |
|---|---|---|---|
| `GameSinglePlayer` | GM-01 | MODE_SELECTION_CONFIRMED | `.ini` registration: `Object=(Name=GameTypes.GameSinglePlayer,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)`; class inventory |
| `AWGameSPFinal` | GM-02 | MODE_SELECTION_CONFIRMED | `.ini` registration: `Object=(Name=GameTypes.AWGameSPFinal,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)`; class inheritance `AWGameSPFinal < AWGameSP` |
| `AWPGameInfo` | GM-03 | MODE_SELECTION_CONFIRMED | `.ini` registration: `Object=(Name=GameTypes.AWPGameInfo,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)`; class inheritance |
| `EmptyGameInfo` | GM-04 | MODE_SELECTION_CONFIRMED | `.ini` registration: `Object=(Name=GameTypes.EmptyGameInfo,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)` |
| `GameSinglePlayerDemo` | GM-05 | MODE_SELECTION_CONFIRMED | `.ini` registration in `[GameSinglePlayerDemo]` section; class inheritance |

---

## 2. What the Cited .INT Evidence Actually Proves

### Direct inspection of registry files

All `.int` files under `game/POSTAL 2/System/` and `game/POSTAL 2/Paradise Lost/System/` were inspected for `Object=(Name=...,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)` entries.

### Confirmed Object= registrations (MetaClass=P2GameInfoSingle)

| Registry file | Line | Object name | Registered class |
|---|---|---|---|
| `game/POSTAL 2/System/GameTypes.int` | 2 | GameTypes.GameSinglePlayer | GameTypes.GameSinglePlayer |
| `game/POSTAL 2/System/GameTypes.int` | 3 | GameTypes.AWGameSPFinal | GameTypes.AWGameSPFinal |
| `game/POSTAL 2/System/GameTypes.int` | 4 | GameTypes.AWPGameInfo | GameTypes.AWPGameInfo |
| `game/POSTAL 2/System/WorkshopInfo.int` | 2 | GameTypes.GameSinglePlayer | GameTypes.GameSinglePlayer |
| `game/POSTAL 2/System/WorkshopInfo.int` | 3 | GameTypes.AWGameSPFinal | GameTypes.AWGameSPFinal |
| `game/POSTAL 2/System/WorkshopInfo.int` | 4 | GameTypes.AWPGameInfo | GameTypes.AWPGameInfo |
| `game/POSTAL 2/Paradise Lost/System/PLGame.int` | 2 | PLGame.PLGameInfo | PLGame.PLGameInfo |
| `game/POSTAL 2/Paradise Lost/System/WorkshopInfoDLC.int` | 2 | PLGame.PLGameInfo | PLGame.PLGameInfo |
| `game/POSTAL 2/Paradise Lost/System/WorkshopInfoDLC.int` | 3 | PLGame.TWPGameInfo | PLGame.TWPGameInfo |

### EmptyGameInfo — NOT registered via Object=

| File | Line | Content |
|---|---|---|
| `game/POSTAL 2/System/GameTypes.int` | 242 | `[EmptyGameInfo]` — section header only |
| `game/POSTAL 2/System/GameTypes.int` | 243-246 | `GameNameShort=Sandbox`, `GameDescription=...`, `DefaultPlayerName=TheDude`, `GameName=Sandbox` |
| `game/POSTAL 2/Paradise Lost/System/GameTypes.int` | 152 | `[EmptyGameInfo]` — section header only |
| `game/POSTAL 2/Paradise Lost/System/GameTypes.int` | 153-156 | Same section-key/value pairs |

**No `Object=(Name=...,Class=Class,MetaClass=...)` entry exists for `EmptyGameInfo` in any `.int` file.** A grep for `Object=.*EmptyGameInfo` across all `.int` files returned zero matches.

### GameSinglePlayerDemo — NOT registered via Object=

| File | Line | Content |
|---|---|---|
| `game/POSTAL 2/System/GameTypes.int` | 251 | `[GameSinglePlayerDemo]` — section header only |
| `game/POSTAL 2/System/GameTypes.int` | 252-257 | `YouHaveMessage`, `MinutesMessage`, `MinuteMessage`, `SecondsMessage`, `DefaultPlayerName=TheDude`, `GameName=Postal2 Single Player` |
| `game/POSTAL 2/Paradise Lost/System/GameTypes.int` | 55 | `[GameSinglePlayerDemo]` — section header only |

**No `Object=(Name=...,Class=Class,MetaClass=...)` entry exists for `GameSinglePlayerDemo` in any `.int` file.** A grep for `Object=.*GameSinglePlayerDemo` across all `.int` files returned zero matches.

---

## 3. Corrected Status Assignments

The `MODE_SELECTION_CONFIRMED` label was over-broad. An `.int` `Object=` registration proves:

- `INT_REGISTRATION_CONFIRMED` — the class is registered in the .int system
- `GAMETYPE_METACLASS_REGISTRATION_CONFIRMED` — the class declares MetaClass=Postal2Game.P2GameInfoSingle

It does NOT prove:

- `MENU_ENUMERATION_CONFIRMED` — the class is enumerated by `GetNextIntDesc()`
- `MENU_PRESENTATION_CONFIRMED` — the class appears in a visible menu
- `USER_SELECTION_CAPTURE_CONFIRMED` — a user can select the class
- `STARTUP_URL_CLASS_REQUEST_CONFIRMED` — a startup URL requests the class
- `STATIC_SELECTION_PATH_CONFIRMED` — a complete static chain from registry to URL exists
- `RUNTIME_INSTANTIATION_CONFIRMED` — the engine instantiates the class at runtime

### Corrected milestone assignments

| Class | Previous status | Corrected last confirmed stage | Basis |
|---|---|---|---|
| `GameTypes.GameSinglePlayer` | MODE_SELECTION_CONFIRMED | STATIC_SELECTION_PATH_CONFIRMED | Full chain verified: .int registration → GetNextIntDesc("P2GameInfoSingle") enumeration → GameCombo menu item → BotmatchParent.GameType storage → GetStartURL() adds `?Game=string(default.Class)` → SendPlayerTo(p2p, URL) |
| `GameTypes.AWGameSPFinal` | MODE_SELECTION_CONFIRMED | STATIC_SELECTION_PATH_CONFIRMED | Full chain verified; additionally hardcoded in `Shell.MenuStart.Notify.uc` line 128: `StartGameInfo = Class'GameTypes.AWGameSPFinal'` (StartWeekend button) |
| `GameTypes.AWPGameInfo` | MODE_SELECTION_CONFIRMED | STATIC_SELECTION_PATH_CONFIRMED | Full chain verified; additionally hardcoded in `Shell.MenuStart.Notify.uc` line 60: `StartGameInfo = Class'GameTypes.AWPGameInfo'` (StartAW7 button); `Shell.ExpansionMenuStart.QuitGameNow.uc` line 13-14 hardcodes `Class'GameTypes.AWPGameInfo'` with `?Game=GameTypes.AWPGameInfo` |
| `GameTypes.EmptyGameInfo` | MODE_SELECTION_CONFIRMED | CLASS_EXISTENCE_CONFIRMED | Section header `[EmptyGameInfo]` exists but NO Object= registration. Not enumerable by `GetNextIntDesc("P2GameInfoSingle")`. No menu item, selection, or URL path found. |
| `GameTypes.GameSinglePlayerDemo` | MODE_SELECTION_CONFIRMED | CLASS_EXISTENCE_CONFIRMED | Section header `[GameSinglePlayerDemo]` exists but NO Object= registration. Not enumerable by `GetNextIntDesc("P2GameInfoSingle")`. No menu item, selection, or URL path found. |
| `PLGame.PLGameInfo` | MODE_CLASS_REFERENCE_CONFIRMED | INT_REGISTRATION_CONFIRMED | Registered in `PLGame.int` line 2 and `WorkshopInfoDLC.int` line 2, but no static selection path (menu, URL, activation) found in available evidence |
| `PLGame.TWPGameInfo` | MODE_CLASS_REFERENCE_CONFIRMED | INT_REGISTRATION_CONFIRMED | Registered in `WorkshopInfoDLC.int` line 3, but no static selection path found. `PLMenuStart_TwoWeeks` references exist in class inventory but no .int registration as playable GameInfo |

---

## 4. New Evidence That Upgrades Candidates

### Hardcoded class references in menu buttons

`Shell.MenuStart.Notify.uc` contains explicit hardcoded class selections:

| Button | Line | Class hardcoded | Path |
|---|---|---|---|
| StartAW7 | 60 | `Class'GameTypes.AWPGameInfo'` | `StartURL = StartGameInfo.static.GetStartURL(true, ...)` → `ShellRootWindow(Root).StartGameURL = StartURL` → `MenuStart2.uc` line 108: `SendPlayerTo(p2p, StartGameURL + "?Mutator=?Workshop=0")` |
| StartMF | 94 | `Class'GameTypes.GameSinglePlayer'` | Same flow as StartAW7 |
| StartWeekend | 128 | `Class'GameTypes.AWGameSPFinal'` | Same flow; additionally sets `DayToShowDuringLoad = 5` |

These hardcoded references provide a static selection path independent of the .int registry enumeration for these three classes.

### Explicit `?Game=` parameter in URLs

`Postal2Game.P2GameInfoSingle.GetStartURL.uc` line 26:
```
StartURL = __NFUN_112__(__NFUN_112__(StartURL, "?Game="), string(default.Class));
```

This confirms that `GetStartURL()` adds `?Game=` with `string(default.Class)` — the package-qualified class name — to every startup URL it produces. This is used by both the workshop path (`WorkshopStartGameCW.StartPressed.uc`) and the non-workshop path (`MenuStart.Notify.uc` → `MenuStart2.uc`).

### Multiplayer paths with explicit `?Game=`

Multiple files construct URLs with explicit `?Game=` + `GameType`:
- `UTBrowser.UTStartGameCW.StartPressed.uc` line 18
- `UTBrowser.UMenuBotmatchClientWindow.StartPressed.uc` line 13
- `UTBrowser.UMenuStartGameClientWindow.StartPressed.uc` line 13
- `Shell.ShellRootWindow.QuitCurrentGame.uc` line 27
- `PLGame.PLRootWindow.QuitCurrentGame.uc` line 17: `ConsoleCommand("open startup?Game=PLGame.PLGameInfo")`

---

## 5. Conclusions That Remain Unresolved

| Issue | Reason |
|---|---|
| `EmptyGameInfo` and `GameSinglePlayerDemo` are NOT registered GameInfo classes | No `Object=` entry in any `.int` file; they would not be enumerated by `GetNextIntDesc("P2GameInfoSingle")`; they would not appear in the workshop game combo menu |
| Engine-side `?Game=` parsing and class resolution | Native engine code not present in decompiled v5100 evidence |
| GameInfo object instantiation | No evidence of engine-side instantiation path |
| `PLGame.PLGameInfo` and `PLGame.TWPGameInfo` runtime selection | Registered but no static startup path found; `PLMenuStart_TwoWeeks` references exist but no .int registration as playable mode's GameInfo |
| Configuration persistence of GameType selection | No `SaveConfig` found for GameType; `WorkshopGameModsPage` uses `ConsoleCommand("set", ...)` for mutators but no equivalent for GameType |

---

## 6. Why the Original Historical Artifact Was Left Unchanged

Per the task mandate: "Do not modify any previous sealed artifact" and "Do not rewrite or repair historical reports." The original `WEEKEND_OPERATOR_MACRO_MODE_ACTIVATION_CLOSURE.md` and its CSV deliverables remain untouched. This correction memo serves as the independent reassessment document. Future work may update the original report if separately authorized.
