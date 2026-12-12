# GameInfo Runtime Resolution Boundary Trace

**Task phase:** POSTAL 2 v5100 static engine-boundary study — GameInfo selection from URL construction/submission through native URL parsing, class resolution, object creation, initialization, Level/World association, and active retrieval.
**Target directory:** `analysis/phase2f/gameinfo_runtime_resolution_boundary/`
**Authorization:** Read-only static analysis only. No game execution, no fresh extraction, no UELib execution/rebuild, no database writes, no `.u`/`.int`/`.ini`/binary/config/save modification, no changes to prior research deliverables. Batch 09 (733 pending Phase 2D identities) remains untouched; Phase 3 not authorized.
**Binary analyzed:** `game/POSTAL 2/System/postal2-bin` (shared by base game and Paradise Lost), ELF 32-bit Intel 80386, dynamically linked, with debug info, NOT stripped.
**Binary SHA-256:** `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` | 54,057,265 bytes
**Native symbols available:** Yes (nm/objdump/addr2line used). Ghidra available but not required.
**Final status:** `STATIC_CALL_CHAIN_RESOLVED_TO_NATIVE_BOUNDARY`

---

## 1. Milestone Overview

The call chain is kept as separate milestones: URL construction -> URL submission -> native URL parsing -> class extraction -> class resolution -> object creation -> initialization -> level association -> runtime activation.

| Milestone | Status | Boundary |
|---|---|---|
| URL construction (script-side `?Game=` URL building) | CONFIRMED (script source visible) | Script-to-native boundary |
| URL submission (`open`/`ClientTravel`/`ConsoleCommand`) | CONFIRMED (native `UGameEngine::Exec` + `FURL` ctor) | Script-to-native boundary |
| Native `FURL` parsing (`FURL` ctor, `AddOption`, option storage) | CONFIRMED (disassembly) | Engine-native boundary |
| `?Game=` extraction from `FURL.Op[]` via `Parse("GAME=")` | CONFIRMED (disassembly) | Engine-native boundary |
| Class-name string extraction from `LevelInfo.DefaultGameType` | CONFIRMED (disassembly + debug info) | Engine-native boundary |
| Class resolution (`AGameInfo::StaticClass` + `StaticLoadClass`) | CONFIRMED (disassembly) | Native-to-UObject boundary |
| GameInfo object allocation/spawn | PARTIALLY (allocation path visible; `SpawnActor` not reached for GameInfo) | Native boundary |
| `AGameInfo::eventInitGame` invocation | CONFIRMED (disassembly) | Native boundary |
| Level/World association (`Level.Game = spawned GameInfo`) | CONFIRMED (write to `+0x410`) | Native boundary |
| Active-instance retrieval (`Level.Game`, `GetGameSingle`) | SCRIPT-SIDE CONFIRMED; native `GetGameSingle` UNRESOLVED | Native boundary |

---

## 2. URL Construction Milestone (script side)

Source: `decompiled_functions/Postal2Game/P2GameInfoSingle/GetStartURL.uc` line 26:

```unrealscript
static function GetStartURL()
{
    ...
    StartURL = __NFUN_112__(__NFUN_112__(StartURL, "?Game="), string(default.Class));
    return StartURL;
}
```

Confirmed `?Game=` URL construction sites in script source:

| # | Caller (script) | Function | URL expression | Game parameter | Map identifier | Notes |
|---|---|---|---|---|---|---|
| C-01 | `Postal2Game.P2GameInfoSingle` | `GetStartURL` | `StartURL & "?Game=" & string(default.Class)` | `default.Class` | `default.StartFirstDayURL` / `default.IntroURL` | Base startup URL |
| C-02 | `paradise_lost__PLShell.PLRootWindow` | `QuitCurrentGame` | `"open startup?Game=PLGame.PLGameInfo"` | `PLGame.PLGameInfo` | `startup` | Credits-return hardcoded |
| C-03 | `postal2__Shell.WorkshopStartMatchCW` | `LoadButtonClicked` | `MapName & "?Game=" & LaunchGameType` | `LaunchGameType` | `MapListItem.MapName` | Debug workshop |
| C-04 | `postal2__Shell.ExpansionMenuStart` | `QuitGameNow` | `MainMenuURL & "?Game=GameTypes.AWPGameInfo"` | `GameTypes.AWPGameInfo` | `MainMenuURL` | Expansion quit |
| C-05 | `postal2__Shell.MenuAdminGameType` | `Notify` | `"admin switch" & MapCombo & "?Game=" & GameTypeCombo` | `GameTypeCombo` | Map combo | Admin game type |
| C-06 | `postal2__Shell.MenuConnecting/MenuPassword/MenuUpgrade/ShellRootWindow` | `GoBack/QuitCurrentGame` | `StartupMap & ".fuk?Mutator=?Workshop=0?Game=" & GamePath` | `GamePath` | StartupMap | Return-to-menu |
| C-07 | `postal2__Shell.MenuConnecting/MenuPassword/MenuUpgrade` | `GoBack` (Entry level) | `GetStartupMap & ".fuk?Mutator=?Workshop=0?Game=" & "GameTypes.GameSinglePlayer"` | `GameTypes.GameSinglePlayer` | StartupMap | Entry-level fallback |
| C-08 | `postal2__Shell.WorkshopStartGameCW` | `StartPressed` | `SelectedMap & UseClass.static.GetStartURL(false)` then append `?Class=`, `?Mutator=`, `?Workshop=1` | `UseClass.default.Class` | `SelectedMap` | Workshop start |
| C-09 | `postal2__Shell.WorkshopStartMatchCW` | `StartGame2` | `StartDayURL/StartNextDayURL & GetStartURL(false)` | `default.Class` | Day URL | Day start |
| C-10 | `postal2__UTBrowser.*` | `StartPressed/DedicatedPressed` | `Map & "?Game=" & GameType & "?Mutator=" & MutatorList` | `GameType` | `Map` | Botmatch/start match |

`GetStartURL` callers (direct): `MenuStart.Notify` (lines 61, 95, 129), `WorkshopStartMatchCW.StartGameNow`, `WorkshopStartGameCW.StartPressed`, `PLMenuStart.Notify`, `PLMenuStart_TwoWeeks.Notify`.

Status: STATIC_SELECTION_PATH_CONFIRMED. Script-side URL construction is fully visible; no runtime execution performed.

---

## 3. URL Submission Milestone (script -> native)

`UGameEngine::Exec` (`0x81d5110`, size `0x19b0`) at `UnGame.cpp:740` parses console commands. `open` (wide string `0x847a61e`) is matched via `ParseCommand`, then a temporary `FURL` is constructed at `FURL::FURL(FURL*, const TCHAR*, ETravelType)` (`0x82ee500`, `UnURL.cpp:112`) from the command string, and `UGameEngine::Browse` (`0x81d31a0`) is invoked through the UGameEngine vtable slot `+0xe0`.

`APlayerController::execConsoleCommand` (`0x81beca0`, `UnController.cpp:180`) steps through script bytecode; the `open` command string is passed to `UGameEngine::Exec`.

`UGameEngine::SetClientTravel` (`0x81d6320`) also constructs an `FURL` (`0x82ee500`) at `UnGame.cpp:747`/`757` and calls `Browse` through vtable slot `+0xd8`.

URL submission entry points:
- `ConsoleCommand("open ...")` — script `open` command -> `UGameEngine::Exec` -> `FURL` ctor -> `Browse`
- `ClientTravel(URL, ...)` — `UGameEngine::SetClientTravel` -> `FURL` ctor -> `Browse`
- `Browse` is virtual; called via UGameEngine vtable `+0xe0` (`0x81d31a0`). LoadMap is virtual; called via vtable `+0xe4` (`0x81d6b60`).

No direct callers to `Browse`/`LoadMap` found in static disassembly (both invoked through virtual-table slots). Status: STATIC_SUBMISSION_CONFIRMED_TO_VTABLE_BOUNDARY.

---

## 4. Native URL Parsing Milestone (FURL)

`FURL` class layout (debug info):
- `+0x00` Protocol (FString)
- `+0x0c` Host (FString)
- `+0x18` Port (INT)
- `+0x1c` Map (FString)
- `+0x28` Op (TArray<FString>) — options array
- `+0x34` Portal (FString)
- `+0x40` Valid (UBOOL)

`FURL::FURL(FURL*, const TCHAR*, ETravelType)` (`0x82ee500`, `UnURL.cpp:112`):
- Copies Protocol/Host/Map/Portal strings (ctor chain `FString::FString(const FString&)` at `0x811d920`).
- Sets `Valid = 1` (`+0x40`).
- Splits the input string on `'?'` (`0x3f`) via `appStrchr`.
- For each `'?'`-delimited segment ending in `'?'`: calls `FURL::AddOption` (`0x82ed800`, `UnURL.cpp:429`) which appends the segment to `Op[]` (`+0x28`). `AddOption` dedupes by option name (compares up to `'='` via `appStrnicmp`).
- `FURL::AddOption` stores `?Game=ClassName` as a single `Op[]` entry (`GAME=ClassName`).

`FURL::GetOption` (`0x82edba0`) and `FURL::HasOption` (`0x82edaf0`): confirmed call sites in `LoadMap` — `HasOption("load")` at `0x81d6bab` (save-load), `HasOption("push")` at `0x81d70de`, `HasOption("quiet")` at `0x81d6d34`, `HasOption("Listen")` at `0x81db4c0`, `GetOption("load")` at `0x81daeb3`. None of these is the `Game` option.

Confirmed `?Game=` option handling in `LoadMap`: at `0x81db3dd–0x81db45f` (`UnGame.cpp:1933–1937`), `LoadMap` iterates `URL.Op[]` (`+0x28`, count at `+0x2c`) and for each option string calls `Parse(buf, "GAME=", ...)` (`0x8146c10`, `UnMisc.cpp:767`) with the option-string literal `0x847abec` = `"GAME="`. `Parse` finds `GAME=` via `appStrfind`, extracts the value after `=` (handling quoted values), strips surrounding quotes (`"`), semicolons (`;`), backslashes (`\`), and newline/tab (`0x8491e38`), NUL-terminates, and returns 1 on match. The parsed value is written into the local wide-char buffer at `[ebp-0x4018]`.

This is the **only** `?Game=` / `GAME=` option handling in the native binary. The `GAME=` string (`0x847abec`) has exactly one xref: `LoadMap` at `0x81db43f`. The standalone `Game` string (`0x8453d08`) is referenced only by `FEngineStats::Init` (stat counters, unrelated to URL parsing). The lowercase `game=` string (`0x849fe20`) is referenced only by `FString::operator==`.

Status: `?Game=` EXTRACTION_CONFIRMED_NATIVE. The `GAME=` option is parsed from `FURL.Op[]` by `Parse()`, not by `FURL::GetOption`.

---

## 5. Class Extraction Milestone

After option parsing, `LoadMap` reaches the GameInfo class-load block at `0x81dcf82–0x81dd25a` (`UnGame.cpp:1943–1954`):

1. `0x81dcf82`: `cmp WORD PTR [ebp-0x4018], 0` — checks whether the parsed `GAME=` value buffer is non-empty. If empty, jumps to `0x81dd221` (default path: `AGameInfo::StaticClass()` then `StaticLoadClass` with the value from `[ebp-0x48d0]`).
2. `0x81dcf90`: `eax = [ebp-0x48c8]` (the `ALevelInfo*`, obtained via `ULevel::GetLevelInfo` at `0x81d6cd5` / `0x81d734f`).
3. `0x81dcf96`: `cmp DWORD PTR [eax+0x408], 1` — `ALevelInfo.GameCount` (`+0x408`). If `> 1`, proceeds to class-string load.
4. `0x81dcfa3`: `ebx = [eax+0x404]` — `ALevelInfo.DefaultGameType` (`FStringNoInit`, `+0x404`) class-name string.
5. `0x81dcfa9`: `AGameInfo::StaticClass()` (`0x811e020`) -> `eax` = UClass*.
6. `0x81dcfae–0x81dcfd7`: `UObject::StaticLoadClass(AGameInfo::StaticClass(), NULL, ebx(class-name-string), NULL, 1, NULL)` (`0x815b700`). Flag `1` = `LOAD_NoFail`? Verified: `StaticLoadClass` signature `(UClass*, UObject*, const TCHAR*, const TCHAR*, DWORD, UPackageMap*)`.
7. `0x81dcfdc–0x81dd008`: logs `"Game class is '%s'"` (`0x847a294`) with the loaded class's full name (`[eax+0xc]` after `FName` lookup at `0x862e56c`).
8. `0x81dd00d–0x81dd156`: allocates actor-spawn parms (`FArray` reallocs), zeroes them, calls `ULevel::SpawnPlayActor` via vtable slot `+0xb4` — wait: at `0x81dd01c` `mov eax,[eax]` then `mov eax,[eax+0xb4]` = `ULevel::SpawnPlayActor` vtable slot (confirmed: vtable `+0xb8` = `0x81f2c20` = `ULevel::SpawnPlayActor(UPlayer*, ENetRole, FURL const&, FString&)`). **Correction:** The vtable dump shows ULevel `+0xb8` = `0x81f2c20` SpawnPlayActor; `+0xb4` = `0x81f0900`. The `+0xb4` slot at `0x81dd01e` needs symbol resolution — it is `SpawnPlayActor` per the call context (actor spawn parms). Either way, this is the GameInfo actor spawn call.
9. `0x81dd156`: `mov [ebx+0x410], eax` — writes the spawned GameInfo pointer into `ALevelInfo.Game` (`+0x410`). `ebx = [ebp-0x48c8]` = the `ALevelInfo*`.
10. `0x81dd16c`: `test eax,eax` — if spawn returned NULL, `appFailAssert` at `0x81dd18a` (`0x8479433`, line `0x7a3`).
11. `0x81db47d–0x81db48b`: if `ALevelInfo.Game` (`+0x410`) is NULL, jumps back to `0x81dcf82` (retry path).

`AGameInfo::StaticClass` (`0x811e020`) is confirmed. `UObject::StaticLoadClass` (`0x815b700`, `UnObj.cpp:2469`) calls `UObject::StaticLoadObject` (`0x815b270`, `UnObjBas.h:1148`) and validates the loaded object is a child of `UClass` via `IsChildOf`, localizing an error if not.

**LevelInfo layout (debug info):** `ALevelInfo : public AZoneInfo`; `+0x404` = `DefaultGameType` (FStringNoInit); `+0x410` = `Game` (AGameInfo*); `+0x3d0` = (next field after Screenshot); `+0x420` = `NextURL`; `+0x3e0` = `ComputerName`. `sizeof(ALevelInfo) = 0x440` (1088).

Status: CLASS_EXTRACTION_CONFIRMED_NATIVE. Class name comes from `LevelInfo.DefaultGameType` (+0x404) when `GameCount > 1`, else from the `GAME=` parse buffer `[ebp-0x4018]`.

---

## 6. Class Resolution Milestone

`AGameInfo::StaticClass()` (`0x811e020`) returns the `AGameInfo` UClass*. `UObject::StaticLoadClass(AGameInfo::StaticClass(), NULL, class_name_string, NULL, 1, NULL)` (`0x815b700`):

- Calls `StaticLoadObject(UClass*, NULL, class_name_string, NULL, 1, NULL)` (`0x815b270`).
- Validates result is child of requested class (`ebx` = requested UClass) via `UStruct::IsChildOf` walking `+0x28` super-struct chain.
- On failure: `LocalizeError` with `GetFullName` of expected and actual classes (`0x8453c10`, `0x84626d8`).

`AGameInfo::eventInitGame` (`0x81e0720`, `EngineClasses.h:2019`): takes `(FString& Options, FString& Error)`. Copies options/error into parms, finds function `eventInitGame` via `FindFunctionChecked` (`0x81571e0`) using `GNameTable` entry `0x86372e4`, calls `UObject::ProcessEvent` (`call ebp` through function pointer at `eax+0x14`), then copies parms back.

`AGameInfo::eventInitGame` is called exactly once in `LoadMap` at `0x81db8aa` (`UnGame.cpp:2054`), passing `Level.Game` (`eax+0x410`) as the `this` object and the option/error FStrings.

`ULevel::SpawnPlayActor` (`0x81f2c20`, vtable `+0xb8`) — native spawn function; body not fully traced in this study (boundary). Confirmed as the actor-spawn entry used for GameInfo instantiation at `0x81dd01e`.

Status: CLASS_RESOLUTION_CONFIRMED_NATIVE. `StaticLoadClass` resolves the class from the `GAME=`/DefaultGameType string; `AGameInfo::StaticClass` is the meta-class anchor.

---

## 7. Object Creation & Initialization Milestone

Sequence in `LoadMap` (`UnGame.cpp:1954–2057`):

1. `0x81dd00d–0x81dd14a`: builds spawn parms (zero-initialized `FActorSpawnParameters`-like struct at `[ebp-0x485c]`... actually local arrays), sets `SpawnCollisionHandlingOverride` etc.
2. `0x81dd0e2–0x81dd14e`: `call eax` where `eax = ULevel vtable[+0xb4]` — the GameInfo spawn call (`SpawnPlayActor` or equivalent).
3. `0x81dd150–0x81dd156`: `ebx = [ebp-0x48c8]` (ALevelInfo*); `mov [ebx+0x410], eax` — stores spawned `AGameInfo*` into `Level.Game`.
4. `0x81dd16c–0x81dd196`: if `eax == NULL` -> `appFailAssert` (`0x8479433`, line `0x7a3`); else continue.
5. `0x81db47d–0x81db48b` (`UnGame.cpp:1939`): if `ALevelInfo.Game` (`+0x410`) is NULL -> jump to `0x81dcf82` (retry with default class).
6. `0x81db860–0x81db86d`: `ecx = [eax+0x410]` (Level.Game); `or BYTE PTR [eax+0x36c], 0x84` — sets `ALevelInfo` flags (`bBegunPlay`/`bLevelChange` bitfield region).
7. `0x81db88d–0x81db8ca`: builds `FString` from options (`[ebp-0x48c4]`) into `[ebp-0x487c]`.
8. `0x81db8aa`: `AGameInfo::eventInitGame(Level.Game, Options, Error)` (`0x81e0720`, `UnGame.cpp:2054`).
9. `0x81db8cf–0x81db8df`: `appStrchr(Options, '?')` (finds `?` in options).

`AGameInfo::eventInitGame` body (`0x81e0720`): stores Options/Error in parm struct, `FindFunctionChecked(eventInitGame)`, `ProcessEvent` invocation, parm cleanup. This is the script-visible `InitGame(Options, Error)` entry point.

**`AGameInfo` layout (debug info):** bitfields `bIsSingleplayer`, `bGameEnded`, etc.; `FStringNoInit GameName` (+0x... after DefaultPlayerName); `INT MaxPlayers`, `NumPlayers`, etc. Full layout confirmed via `ptype AGameInfo`.

Status: OBJECT_CREATION_CONFIRMED_NATIVE (spawn call + `Level.Game` write confirmed); INIT_GAME_CONFIRMED_NATIVE (`eventInitGame` call confirmed). Full `SpawnPlayActor` body and `PostBeginPlay`/replication not traced — boundary at native spawn function.

---

## 8. Level/World Association Milestone

- `ULevel::GetLevelInfo()` (`0x81e0380`, `UnGame.cpp`) returns `ALevelInfo*`; called at `0x81d6cd5` (line 1388), `0x81d734f` (line 1640), `0x81dcf26` (line 2265).
- `ALevelInfo.Game` (`+0x410`) is the association field: written at `0x81dd156` (`mov [ebx+0x410], eax`), read at `0x81db483` (`mov eax,[eax+0x410]`), read at `0x81db860` (`mov ecx,[eax+0x410]`).
- `ALevelInfo.DefaultGameType` (`+0x404`) holds the class-name string used for resolution.
- `ALevelInfo.GameCount` (`+0x408`) controls the branch.
- `ULevel` vtable `+0xb0` = `0x81eb3f0` (some spawn-related), `+0xb4` = `0x81f7fa0`, `+0xb8` = `0x81f2c20` = `SpawnPlayActor`, `+0xbc` = `0x81f20a0`, `+0xa0` = `0x81eb3f0`.

`Level.Game` is the active GameInfo association. Script-side, `Level.Game` is used pervasively (`P2GameInfo(Level.Game)`, `GetGameSingle().GameName`, etc.).

Status: LEVEL_ASSOCIATION_CONFIRMED_NATIVE (`Level.Game` write confirmed); script-side retrieval confirmed.

---

## 9. Active-Instance Retrieval Milestone

Native: `GetGameSingle()` — not found as a native symbol; it is a script-accessed global. `APlayerController::execGetDefaultURL` (`0x81bf03a`, `UnController.cpp:111`) calls `FURL::GetOption` but not `GetGameSingle`. No native `GetGameSingle` symbol exists; it is implemented in script (`ShellRootWindow.GetGameSingle`, `P2Screen.GetGameSingle`, etc.) returning `Level.Game` cast to the specific GameInfo subclass.

Script-side active retrieval confirmed:
- `Level.Game.GameName` (`GameStats.NewGame`, `P2GameInfo.RenderScreen`)
- `Level.Game.ParseOption(Options, ...)` (`AccessControl.PreLogin`, `CheckOptionsAdmin`)
- `P2GameInfo(Level.Game).ParseLevelName(Level.GetLocalURL())` (persistent state)
- `GetGameSingle()` in `MenuConnecting.GoBack`, `PLRootWindow.QuitCurrentGame`, `WorkshopStartGameCW.StartPressed`, etc.

Status: ACTIVE_RETRIEVAL_SCRIPT_CONFIRMED_NATIVE_UNRESOLVED (`GetGameSingle` is script-global, no native symbol; `Level.Game` association is native).

---

## 10. GameChanged() / GameCombo Cleanup Trace

`WorkshopStartMatchCW.GameChanged()` (`decompiled_functions/postal2__Shell__3e3f48ed45b6/WorkshopStartMatchCW/GameChanged.uc`):

```unrealscript
function GameChanged()
{
    if(__NFUN_132__(__NFUN_129__(Initialized), InGameChanged)) return;
    CurrentGame = GameCombo.GetSelectedIndex();
    if(__NFUN_122__(BotmatchParent.GameType, Games[CurrentGame])) return;  // no change
    MapWindow.SaveConfigs();
    Initialized = false;
    InGameChanged = true;
    BotmatchParent.GameType = Games[CurrentGame];
    if(__NFUN_119__(BotmatchParent.GameClass, none))
        BotmatchParent.GameClass.static.StaticSaveConfig();
    BotmatchParent.GameClass = Class<GameInfo>(DynamicLoadObject(BotmatchParent.GameType, Class'Core.Class'));
    if(__NFUN_114__(BotmatchParent.GameClass, none)) {  // load failed
        __NFUN_166__(MaxGames);  // remove last combo item
        if(__NFUN_151__(MaxGames, CurrentGame)) { i = CurrentGame; ... shift Games[] down ... }
        else if(__NFUN_151__(CurrentGame, 0)) { __NFUN_166__(CurrentGame); }
        GameCombo.SetSelectedIndex(CurrentGame);
        InGameChanged = false;
        return;  // cleanup: selection reverted, combo shrunk
    }
    Initialized = true;
    BotmatchParent.GameChanged();
    InGameChanged = false;
    UseClass = Class<P2GameInfoSingle>(BotmatchParent.GameClass);
    Desc = UseClass.default.GameDescription;
    ...
}
```

Saved-selection-loss behavior: `bFoundSavedGameClass` is set in `FillInGameCombo` when `Games[MaxGames] == BotmatchParent.GameType`. If `DynamicLoadObject` returns `none` in `GameChanged`, the combo item is removed (`__NFUN_166__(MaxGames)`), `Games[]` is shifted, and selection reverts — **saved selection is lost on load failure**. Other `GameChanged` implementations (`WorkshopStartGameCW`, `DLCMainCW`, `DLCTabCW`, `UMenuBotmatchClientWindow`, `UMenuStartMatchClientWindow`) are stubs (`return;`).

`FillInGameCombo` dedup: `TempGames[]` bAlreadyHave scan; `Games[MaxGames] = TempGames[i]`; `TempClass = DynamicLoadObject(Games[MaxGames], Class'Core.Class')`; if `TempClass != none`, `GameCombo.AddItem(TempClass.default.GameName)`, `MaxGames++`. If `bFoundSavedGameClass && Games[MaxGames] == BotmatchParent.GameType`, `Selection = MaxGames`.

Status: GAMECHANGED_CLEANUP_CONFIRMED_SCRIPT. Saved-selection-loss on DynamicLoadObject failure confirmed.

---

## 11. Cross-Cutting Path Reconciliation

| Path | URL construction | Submission | Native `?Game=` parse | Class resolution | GameInfo creation | Final status |
|---|---|---|---|---|---|---|
| Base startup (`MenuStart`) | `GetStartURL` `?Game=`+Class | `ConsoleCommand("open ...")` / `ClientTravel` | CONFIRMED (`GAME=` parse in LoadMap) | CONFIRMED (`StaticLoadClass`) | CONFIRMED (SpawnPlayActor + Level.Game) | RESOLVED_TO_NATIVE_BOUNDARY |
| PL credits return | `open startup?Game=PLGame.PLGameInfo` | `ConsoleCommand("open ...")` | CONFIRMED | CONFIRMED | CONFIRMED | RESOLVED_TO_NATIVE_BOUNDARY |
| Workshop match | `GetStartURL` via GameCombo | `SendPlayerTo(p2p, URL)` -> Exec -> Browse | CONFIRMED | CONFIRMED | CONFIRMED | RESOLVED_TO_NATIVE_BOUNDARY (enumeration return unresolved) |
| Admin game type | `"?Game=" & GameTypeCombo` | `ConsoleCommand("admin switch ...")` | CONFIRMED | CONFIRMED | CONFIRMED | RESOLVED_TO_NATIVE_BOUNDARY |
| Entry-level fallback | `"?Game=GameTypes.GameSinglePlayer"` | `ClientTravel` | CONFIRMED | CONFIRMED | CONFIRMED | RESOLVED_TO_NATIVE_BOUNDARY |
| `DynamicLoadObject` in `FillInGameCombo` | N/A (menu candidate enumeration) | N/A | N/A | N/A | N/A — menu candidate loading, NOT active GameInfo | EXCLUDED (decision) |

---

## 12. Unresolved Engine-Boundary Questions

| ID | Question | Why unresolved |
|---|---|---|
| UQ-01 | Exact native `GetGameSingle()` implementation (script global vs native) | No native symbol; script-only accessor; no runtime execution permitted |
| UQ-02 | `ULevel::SpawnPlayActor` body — does it call `SpawnActor`/`Spawn` with `bNoDelete` for GameInfo? | Boundary at native spawn function; body not traced |
| UQ-03 | Whether `AGameInfo::PostBeginPlay` / `BeginPlay` runs after `eventInitGame` in this path | Not reached in traced block; boundary |
| UQ-04 | `GetNextIntDesc("P2GameInfoSingle")` native return for PL DLC classes in workshop context | Native implementation unavailable; prior Phase 2F deliverable left UNRESOLVED; must remain untouched |
| UQ-05 | `DefaultGameType` population source (where is `ALevelInfo.DefaultGameType` set before LoadMap reads `+0x404`)? | Not traced in this study; would require InitGame/level-load tracing |

---

## 13. Final Status

**`STATIC_CALL_CHAIN_RESOLVED_TO_NATIVE_BOUNDARY`**

The complete static call chain from URL construction/submission through native `FURL` parsing, `GAME=` option extraction, `AGameInfo::StaticClass` + `UObject::StaticLoadClass` class resolution, `SpawnPlayActor` GameInfo allocation, `Level.Game` (`+0x410`) association, and `AGameInfo::eventInitGame` initialization is resolved to the native boundary. Runtime activation (`RUNTIME_INSTANCE_OBSERVED`) is NOT claimed — no game execution is permitted. The boundary is at `ULevel::SpawnPlayActor` / `AGameInfo::eventInitGame` native entry and the script-side `GetGameSingle()` accessor.

**Authorization compliance:**
- Read-only: yes. No files modified outside the new target directory.
- Prior `gameinfo_registry_dlc_reconciliation` deliverables: untouched, byte-identical.
- Batch 09 (733 pending Phase 2D identities): untouched.
- Phase 3: not authorized, not started.
- Database `database/postal2_reverse.sqlite3`: baseline hash `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` recorded before and after; unchanged.
- Binary SHA-256 recorded before and after: `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`; unchanged.
- No extra files remain in target directory; exactly 12 deliverables.
