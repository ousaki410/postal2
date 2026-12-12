# GAMEINFO INIT DEPENDENCY & LEVEL STARTUP INTEGRATION AUDIT

POSTAL 2 v5100 — Level Startup Orchestration Reverse-Engineering Study

## Executive Conclusion

This read-only static reverse-engineering study reconstructs the dependency graph and execution flow connecting GameInfo initialization, Level actor lifecycle, GameReplicationInfo, Mutators, PlayerController, Pawn, and Level startup completion for POSTAL 2 v5100.

Final status: `LEVEL_STARTUP_DEPENDENCIES_RESOLVED_WITH_LIMITATIONS`.

Key findings:

1. **GameInfo PreBeginPlay runs before `Level.Game` is assigned and before `InitGame`.** `GameInfo::PreBeginPlay` (Engine.GameInfo.PreBeginPlay) sets `StartTime`, `SetGameSpeed`, creates `GameReplicationInfo` via `__NFUN_278__(GameReplicationInfoClass)`, calls `InitGameReplicationInfo()` and `InitLogging()`. It uses `self`/its own fields only — it does NOT read `Level.Game` and does NOT access `BaseMutator` (not yet set).

2. **`Level.Game` is assigned AFTER GameInfo's per-actor SpawnActor lifecycle** (`ULevel::SpawnActor`, 0x81f20a0) and BEFORE `eventInitGame`/`InitGame` (`0x81dd156` → `0x81db8aa`). So during `PreBeginPlay`/`PostBeginPlay`, `Level.Game` does not yet point to the new GameInfo.

3. **`InitGame` builds the Mutator chain.** `Engine.GameInfo.InitGame` calls `AddMutator(MutatorClass)` (line 24) and URL mutators via `AddMutator(LeftOpt, true)` (line 115), spawning each mutator with `__NFUN_278__(mutClass)` and linking into `BaseMutator`. `BaseMutator` is therefore only available AFTER `InitGame`.

4. **`Actor::PreBeginPlay` reads `Level.Game.BaseMutator.CheckRelevance(self)`.** This is a cross-actor dependency: non-GameInfo actors whose `PreBeginPlay` runs after GameInfo's `PreBeginPlay` but before GameInfo's `InitGame` (which sets `BaseMutator`) would see `BaseMutator == none`. Calling a function on `none` in UnrealScript returns the default (false), so the actor is treated as not-relevant — graceful, but a real ordering dependency.

5. **GameReplicationInfo (GRI) is created in `GameInfo.PreBeginPlay`** (before `Level.Game` assignment and before `InitGame`), then initialized by `InitGameReplicationInfo()` (sets `bTeamGame`, `GameName`, `GameClass`, `MaxLives`). GRI is NOT created in `InitGame`.

6. **PlayerController is created in `GameInfo.Login`** (spawned via `__NFUN_278__(PlayerControllerClass...)`), assigned `NewPlayer.GameReplicationInfo = GameReplicationInfo`, then `Login` returns the PlayerController. `SpawnPlayActor` (`0x81f2c20`) dispatches `eventLogin`, then `PostLogin` (FName `ENGINE_PostLogin` `0x86372b0`, dispatched at `0x81f2f44`), then `RestartPlayer` for controllers with a Pawn.

7. **Pawn is created in `GameInfo.RestartPlayer`** (spawned via `__NFUN_278__(aPlayer.PawnClass...)`), possessed via `aPlayer.Possess(aPlayer.Pawn)`, then `AddDefaultInventory(aPlayer.Pawn)` which reads `BaseMutator.GetDefaultWeapon()`. `RestartPlayer` requires `BaseMutator` (set in `InitGame`) and `Level.Game` (the GameInfo `self`).

8. **Level-wide fallback loop (`0x81dc34f`)** runs only when `Level.Game == NULL` (GameInfo creation failed/skipped). It dispatches PreBeginPlay/BeginPlay/PostBeginPlay/BroadcastLocalized/SetInitialLevel to actors with `bScriptInitialized == false`. It is a fallback for the no-GameInfo path, NOT a normal second initialization.

9. **DefaultGameType** remains an FString at `ALevelInfo +0x404` (`Count` at `+0x408`). No native write site, no script assignment, no `defaultproperties` block; `property_defaults` empty. CDO default and map-authored values unresolved.

10. **`ini:` resolution** via `UObject::ResolveName` (`0x8159c00`) / `FConfigCacheIni::GetString` (`0x8125a30`). Exact section/key split partially annotated; `DefaultGame=GameTypes.AWPGameInfo`, `DefaultServerGame=MultiGame.xDeathMatch` in `Default.ini`.

## Scope and Methodology

Strictly read-only static reverse engineering. Existing evidence only: decompiled UnrealScript bodies, class declarations, package/property metadata, `.ini` files, ELF binary, debug symbols, prior research deliverables. Scratch in `/tmp/opencode/level_startup_dependency/` (removed on completion). No game execution, no fresh extraction, no database writes, no modification of prior deliverables.

Binary: `game/POSTAL 2/System/postal2-bin`, ELF i386 unstripped, SHA-256 `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`, BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`, 54,057,265 bytes (verified unchanged).

Evidence grades: `V5100_DIRECT`, `ENGINE_SOURCE_DIRECT`, `BINARY_STATIC_DIRECT`, `V5100_CORROBORATED`, `HISTORICAL_CORROBORATION`, `STATIC_INFERENCE`, `UNRESOLVED`. Ordering statuses: `ORDER_DIRECTLY_CONFIRMED`, `ORDER_CORROBORATED`, `ORDER_INFERRED`, `ORDER_UNRESOLVED`. Dependency statuses: `DEPENDENCY_CONFIRMED`, `DEPENDENCY_CORROBORATED`, `DEPENDENCY_INFERRED`, `DEPENDENCY_UNRESOLVED`, `NO_DEPENDENCY_FOUND_IN_INSPECTED_PATH`.

## Verified Binary Identity

- Path: `game/POSTAL 2/System/postal2-bin`
- Format: ELF 32-bit i386, not stripped, with debug information
- SHA-256 (before): `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`
- SHA-256 (after): `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` (unchanged)
- BuildID: `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` (unchanged)
- File size: 54,057,265 bytes (unchanged)

## Revalidated Prior Locations

| Address | Symbol | Containing Function | Source | Line | Role |
|---|---|---|---|---|---|
| 0x81f20a0 | ULevel::SpawnActor | ULevel::SpawnActor | UnLevAct.cpp | 166-181 | GameInfo spawn + lifecycle dispatch |
| 0x81f2632 | ProcessEvent(PreBeginPlay) | ULevel::SpawnActor | UnLevAct.cpp | — | GameInfo PreBeginPlay |
| 0x81f2673 | ProcessEvent(BeginPlay) | ULevel::SpawnActor | UnLevAct.cpp | — | GameInfo BeginPlay |
| 0x81f27ad | ProcessEvent(PostBeginPlay) | ULevel::SpawnActor | UnLevAct.cpp | — | GameInfo PostBeginPlay |
| 0x81f27f9 | ProcessEvent(SetInitialState) | ULevel::SpawnActor | UnLevAct.cpp | — | GameInfo SetInitialState |
| 0x81dd156 | Level.Game = eax | UGameEngine::LoadMap | UnGame.cpp | 1950 (disc. 3) | ALevelInfo.Game at +0x410 |
| 0x81db8aa | AGameInfo::eventInitGame | UGameEngine::LoadMap | UnGame.cpp | 2054 | dispatches script InitGame |
| 0x81d6b60 | UGameEngine::LoadMap | UGameEngine::LoadMap | UnGame.cpp | — | Level load entry |
| 0x81dc34f | Level-wide fallback loop | UGameEngine::LoadMap | UnGame.cpp | 2083 | Game==NULL fallback init |
| 0x81f2c20 | ULevel::SpawnPlayActor | ULevel::SpawnPlayActor | UnLevAct.cpp | 674+ | PlayerController spawn + Login |
| 0x81f2dab | AGameInfo::eventLogin | ULevel::SpawnPlayActor | UnLevAct.cpp | — | dispatches Login |
| 0x81f2f44 | FName ENGINE_PostLogin 0x86372b0 | ULevel::SpawnPlayActor | UnLevAct.cpp | — | dispatches PostLogin |
| 0x81f3e90 | AGameInfo::eventLogin | AGameInfo::eventLogin | — | — | eventLogin thunk |
| 0x81f9430 | AGameInfo::eventPreLogin | AGameInfo::eventPreLogin | — | — | eventPreLogin thunk (uses ENGINE_PreLogin 0x86372d4) |

All on the same path: `LoadMap → SpawnActor → lifecycle → Level.Game assignment → eventInitGame → InitGame`. `SpawnPlayActor` is a separate player-connection path invoked after GameInfo exists.

## GameInfo Pre-InitGame Lifecycle

### GameInfo::PreBeginPlay (Engine.GameInfo.PreBeginPlay, V5100_DIRECT)

Body:
```
StartTime = 0.0
SetGameSpeed(GameSpeed)
GameReplicationInfo = __NFUN_278__(GameReplicationInfoClass)   // GRI CREATED HERE
InitGameReplicationInfo()                                      // sets bTeamGame, GameName, GameClass, MaxLives
InitLogging()
```
- Uses `self` implicitly (own fields).
- Does NOT read `Level.Game`.
- Does NOT access `BaseMutator`, Mutators, PlayerController, Pawn.
- Creates `GameReplicationInfo` (GRI) — available after PreBeginPlay, before Level.Game assignment.
- `BaseMutator` is NOT set yet (set later in `InitGame`).

### GameInfo::PostBeginPlay (Engine.GameInfo.PostBeginPlay)

```
super(Actor).PostBeginPlay()
return;
```
- Empty besides native stub call. Does NOT read `Level.Game`, does NOT access `BaseMutator`.

### Dependency classification (PreBeginPlay / PostBeginPlay, before Level.Game + InitGame)

| Item accessed | Classification | Evidence |
|---|---|---|
| `self` fields (StartTime, GameSpeed, bTeamGame, GameName, MaxLives, GameReplicationInfoClass) | AVAILABLE_BEFORE_INITGAME_CONFIRMED | PreBeginPlay body |
| `GameReplicationInfo` (created in PreBeginPlay) | INITIALIZED_IN_LIFECYCLE_METHOD | PreBeginPlay body line 13 |
| `Level.Game` | NO_DEPENDENCY_FOUND_IN_INSPECTED_PATH | not read in PreBeginPlay/PostBeginPlay |
| `BaseMutator` | REQUIRES_INITGAME | set in InitGame via AddMutator |
| Mutators | REQUIRES_INITGAME | BaseMutator chain built in InitGame |
| GameReplicationInfo fields | INITIALIZED_IN_LIFECYCLE_METHOD | InitGameReplicationInfo in PreBeginPlay |
| `GetGameSingle()` | NO_DEPENDENCY_FOUND_IN_INSPECTED_PATH | not called in PreBeginPlay/PostBeginPlay |

## Self versus Level.Game Accessor Analysis

- **`self` access:** `PreBeginPlay`, `PostBeginPlay`, `InitGame`, `Login`, `PostLogin`, `RestartPlayer`, `AddDefaultInventory`, `AddMutator` all operate on `self` (the GameInfo instance). Early methods (`PreBeginPlay`, `PostBeginPlay`) use only `self`.
- **`Level.Game` access:** `Actor.PreBeginPlay` (Engine.Actor.PreBeginPlay line 12) reads `Level.Game.BaseMutator.CheckRelevance(self)`. `GameInfo.Login` reads `Level.NetMode` (not `Level.Game`). `GameInfo.RestartPlayer` reads `Level.NetMode`, `Level.TimeSeconds`. No early GameInfo lifecycle method reads `Level.Game` before assignment.
- **`GetGameSingle()`:** Not called in any early GameInfo lifecycle method inspected. No dependency.
- **Conclusion:** Early GameInfo lifecycle methods do NOT attempt to retrieve the active GameInfo through `Level.Game` (which is unassigned at that point). They operate on `self`. The only `Level.Game` reader is `Actor.PreBeginPlay` for *other* actors, which depends on `Level.Game` being assigned and `BaseMutator` being set — a cross-actor ordering consideration, not a GameInfo self-dependency.

## GameInfo InitGame Call Chain

`Engine.GameInfo.InitGame` (V5100_DIRECT):
1. Parse MaxPlayers, MaxSpectators, GameDifficulty, GameSpeed → `SetGameSpeed`
2. `AddMutator(MutatorClass)` — spawns default mutator, sets/links `BaseMutator`
3. `BroadcastHandler = __NFUN_278__(BHClass)` — spawns BroadcastHandler
4. `AccessControl = __NFUN_278__(ACClass)` — spawns AccessControl (after class resolution)
5. `AccessControl.SetAdminPassword`, `SetGamePassword`
6. Parse `GameRules` → spawns `GameRulesModifiers` (GRClass)
7. Log `"Base Mutator is ", string(BaseMutator)`
8. Parse `Mutator` URL option → `AddMutator(LeftOpt, true)` per mutator

`AddMutator` (Engine.GameInfo.AddMutator):
- `mutClass = DynamicLoadObject(mutname, Class'Core.Class')`
- `mut = __NFUN_278__(mutClass)` — SPAWN mutator actor
- Link into `BaseMutator` chain (`BaseMutator = mut` or `BaseMutator.AddMutator(mut)`)

`P2GameInfoSingle.InitGame` (Postal2Game):
- `super(GameInfo).InitGame(Options, Error)` (parent = GameInfo.InitGame)
- `MySlotInfoMgr = __NFUN_278__(Class'FPSGame.SlotInfoMgr')`
- Sets difficulty/mode flags from class defaults
- `BaseMod = P2GameMod(BaseMutator)` — requires BaseMutator (set by parent InitGame's AddMutator)

`P2GameInfoSingle.AddMutator`: rejects non-P2GameMod mutClass, then `super(GameInfo).AddMutator(...)`.

### Effective InitGame inheritance/call chains

| Class | Package | Effective InitGame owner | Calls Super | Notes |
|---|---|---|---|---|
| GameInfo | Engine | GameInfo (root) | n/a | AddMutator(MutatorClass), BroadcastHandler, AccessControl, GameRules, URL mutators |
| FPSGameInfo | FPSGame | GameInfo (inherited) | inherited | no local body |
| P2GameInfo | Postal2Game | GameInfo (inherited) | inherited | no local body |
| P2GameInfoSingle | Postal2Game | P2GameInfoSingle → GameInfo | `super(GameInfo).InitGame` | SlotInfoMgr, mode flags, BaseMod=P2GameMod(BaseMutator) |
| GameSinglePlayer | Postal2Game | GameInfo (inherited) | inherited | no local body |
| AWGameSP / AWGameSPFinal / AWPGameInfo | Postal2Game | GameInfo (inherited) | inherited | no local body |
| TWPGameInfo | PLGame | TWPGameInfo → P2GameInfoSingle (per decompiled body) | `super(P2GameInfoSingle).InitGame` | parent chain conflict (DB says AWPGameInfo) |
| DeathMatch | MultiBase | DeathMatch → GameInfo | `super(GameInfo).InitGame` | AutoFillBots, AutoAdjust, PlayersMustBeReady, AddMutator per MutList |
| TeamGame | MultiBase | TeamGame → DeathMatch → GameInfo | `super.InitGame` → DeathMatch | team setup |
| MPGameInfo | MultiBase | GameInfo (inherited) | inherited | no local body |
| PLGameInfo / PLBaseGameInfo / CreditsGameInfo | PLGame | GameInfo (inherited) | inherited | no local body |
| EmptyGameInfo / CreditsGameInfoP2 | Postal2Game | GameInfo (inherited) | inherited | no local body |
| xDeathMatch / xTeamGame | MultiGame | ref source only | ref source | v5100 bodies unavailable |

## GameReplicationInfo Startup

- **Owner class:** `GameInfo` owns `GameReplicationInfo` property (`AGameInfo.GameReplicationInfo`).
- **Creation:** `GameInfo.PreBeginPlay`, `GameReplicationInfo = __NFUN_278__(GameReplicationInfoClass)` — SPAWN, occurs BEFORE `Level.Game` assignment and BEFORE `InitGame`.
- **Initialization:** `GameInfo.InitGameReplicationInfo()` sets `bTeamGame`, `GameName`, `GameClass`, `MaxLives`. Called from PreBeginPlay and `Reset`.
- **GRI lifecycle:** `GRI.PostBeginPlay` (client clears strings, `SecondCount = Level.TimeSeconds`, timer 1.0), `GRI.PostNetBeginPlay` (iterates `PlayerReplicationInfo`, `AddPRI` each), `GRI.Reset` (`Winner = none`).
- **Assignment to PlayerController:** `GameInfo.Login` line 77: `NewPlayer.GameReplicationInfo = GameReplicationInfo`.
- **Downstream consumers:** `PlayerReplicationInfo.PostBeginPlay` (`Level.Game.GameReplicationInfo.ElapsedTime`), `UdpServerQuery.GetInfo/GetRules` (`Level.Game.GameReplicationInfo.ServerName/AdminName/AdminEmail`), `CTFGame.CheckEndGame`, `DeathMatch.CheckEndGame` (`GameReplicationInfo.Winner`), `GameStats.EndGame/NewGame` (`Level.Game.GameReplicationInfo`).
- **Ordering:** GRI created in PreBeginPlay (before InitGame) → available for Login (which uses BaseMutator, set in InitGame).
- **Replication evidence:** `APlayerController::GetOptimizedRepList`/`AGameReplicationInfo::GetOptimizedRepList` guard variables (spGameReplicationInfo, spGameName, spMaxLives, spbTeamGame, spFlagState, spGameClass, spGoalScore, spMOTDLine1-4, spShortName, spTimeLimit, spAdminName, spAdminEmail, spFlagHolder, spServerName, spElapsedTime, spServerRegion, spRemainingTime) — GRI is replicated.

## Mutator Initialization

- **Creation:** `GameInfo.AddMutator` (Engine.GameInfo.AddMutator) — `mutClass = DynamicLoadObject(mutname, Class'Core.Class')`, `mut = __NFUN_278__(mutClass)` (spawn), links into `BaseMutator` chain.
- **When called:** `GameInfo.InitGame` line 24 (`AddMutator(MutatorClass)`) and line 115 (`AddMutator(LeftOpt, true)` per URL Mutator option). So mutators created DURING InitGame (after PreBeginPlay, after Level.Game assignment).
- **P2GameInfoSingle.AddMutator:** overrides — rejects non-P2GameMod, calls `super(GameInfo).AddMutator`.
- **Mutator dependencies:** `BaseMutator` used by `Login` (`BaseMutator.ModifyLogin`), `AddDefaultInventory` (`BaseMutator.GetDefaultWeapon`), `GetRules` (iterate `BaseMutator.NextMutator`), `Actor.PreBeginPlay` (`Level.Game.BaseMutator.CheckRelevance`), `RestartPlayer` (`BaseMutator.PlayerChangedClass`), `P2GameInfoSingle.PostTravel` (iterate BaseMutator), `P2GameMod.*` (modify player inventory/appearance/NPC via NextMutator chain).
- **Ordering:** Mutators created in InitGame. BaseMutator available AFTER InitGame. Any code reading BaseMutator before InitGame sees `none`.
- **Client/server:** `Login` checks `Level.NetMode` (Standalone/Client/Server/Dedicated). `AddMutator` not client/server-branched in inspected bodies.

## PlayerController and Pawn Startup

### PlayerController creation
- `ULevel::SpawnPlayActor` (`0x81f2c20`, UnLevAct.cpp:674): gets `LevelInfo` via `GetLevelInfo()` (`0x81e0380`), reads `[LevelInfo+0x410]` = `Level.Game` (`0x81f2da2`), dispatches `AGameInfo::eventLogin` (`0x81f3e90`) at `0x81f2dab`.
- `GameInfo.Login` (event): `BaseMutator.ModifyLogin`, parses options, `PlayerControllerClass` resolved via `DynamicLoadObject`, `NewPlayer = __NFUN_278__(PlayerControllerClass,,, StartSpot.Location, StartSpot.Rotation)` (SPAWN PlayerController), `NewPlayer.GameReplicationInfo = GameReplicationInfo`, `NewPlayer.__NFUN_113__('Spectating')`, finds existing Pawn or returns NewPlayer.
- `SpawnPlayActor` then calls `APlayerController::SetPlayer` (`0x819c2b0`) at `0x81f2df4`.

### Login/PostLogin ordering
- `SpawnPlayActor` dispatches `Login` (event), receives NewPlayer.
- `ENGINE_PostLogin` FName (`0x86372b0`) dispatched at `0x81f2f44` within SpawnPlayActor → `AGameInfo::eventPostLogin`.
- `GameInfo.PostLogin`: `GameStats.ConnectEvent`, `bDelayedStart`/`StartMatch`/`RestartPlayer` if `NewPlayer.Pawn != none`, `ClientSetMusic`, HUD/Scoreboard class load, `ClientSetHUD`, `NewPlayer.Pawn.ClientSetRotation`, `ConsoleCommand("adminlogin ...")`.
- `ENGINE_PreLogin` FName (`0x86372d4`) used in `AGameInfo::eventPreLogin` (`0x81f9506`) → `GameInfo.PreLogin` → `AccessControl.PreLogin`.

### Pawn creation / possession
- `GameInfo.RestartPlayer`: `BaseMutator.PlayerChangedClass(aPlayer)`, `FindPlayerStart`, spawn Pawn via `__NFUN_278__(aPlayer.PawnClass,,, StartSpot.Location, StartSpot.Rotation)` (or `DefaultPlayerClass`), `aPlayer.Possess(aPlayer.Pawn)`, `AddDefaultInventory(aPlayer.Pawn)` (reads `BaseMutator.GetDefaultWeapon`), `StartSpot` event trigger.
- `DeathMatch.RestartPlayer`: overrides — latecomer/outOfLives/bot checks, then `super(GameInfo).RestartPlayer`.
- `Pawn.RestartPlayer` (Engine): empty stub (`return`).
- `StartMatch` (GameInfo): loops `Level.ControllerList`, calls `RestartPlayer(P)` + `SendStartMessage` for controllers with Pawn; sets `GameReplicationInfo.bMatchHasBegun = true`.

### Ordering summary
`Login` (PlayerController spawn + GRI assignment) → `PostLogin` (optional RestartPlayer if Pawn already exists) → `StartMatch`/`RestartPlayer` (Pawn spawn + Possess + AddDefaultInventory).

## Level-Wide Fallback Initialization Loop

- **Function:** `UGameEngine::LoadMap`, loop at `0x81dc34f` (UnGame.cpp:2083).
- **Guard:** reached only when `Level.Game == NULL` (after GameInfo creation fails or is skipped; non-server path `je 0x81dc333`, server path `0x81dcd25` jumps to `0x81dc34f`/`0x81dc35b`).
- **Actor filter:** `bScriptInitialized == false` (`test BYTE PTR [esi+0x242],0x1`).
- **Dispatched events (order):** PreBeginPlay (`0x81dc37d`), BeginPlay (`0x81dc3e4`), PostBeginPlay (`0x81dc530`), BroadcastLocalized (`0x81dc5d5`, FName `0x8637298` = `"BroadcastLocalized"`), SetInitialState (`0x81dc63c`).
- **Completion:** clears `[LevelInfo+0x36c] & 0x7f` at `0x81dc721`.
- **Relation to SpawnActor:** SpawnActor already dispatched these events per-actor AND set `bScriptInitialized=true` via SetInitialState. The fallback loop only re-dispatches to actors NOT yet script-initialized (flag prevents duplicate dispatch).
- **Purpose:** initializes map-authored actors that were not script-initialized when GameInfo is missing (e.g., failed GameInfo spawn, non-server no-GameInfo path).
- **Purpose status:** `LEVEL_WIDE_FALLBACK_PURPOSE_CORROBORATED`.

### Per-actor versus Level-wide distinction
- Per-actor (SpawnActor): every actor incl. GameInfo gets PreBeginPlay/BeginPlay/PostBeginPlay/SetInitialState synchronously at spawn; sets `bScriptInitialized=true`.
- Level-wide (0x81dc34f): separate pass, only when `Level.Game==NULL`, only actors with `bScriptInitialized==false`.

## Integrated Level Startup Timeline

| # | Stage | Direct/Corroborated/Inferred/Unresolved | Caller | Callee | Object | Dependencies | Path |
|---|---|---|---|---|---|---|---|
| 1 | LoadMap begins | Direct | — | UGameEngine::LoadMap (0x81d6b60) | Level | URL | main |
| 2 | LevelInfo defaults loaded/read | Direct | LoadMap | package deserialization | LevelInfo | package loaded | main |
| 3 | GameInfo class selection | Direct | LoadMap | StaticLoadClass (0x815b700) | UClass | GAME= / DefaultGameType / ini | main |
| 4 | GameInfo object creation | Direct | LoadMap | ULevel::SpawnActor (0x81f20a0) | GameInfo Actor | class resolved | main |
| 5 | GameInfo SpawnActor lifecycle | Direct | SpawnActor | PreBeginPlay/BeginPlay/PostBeginPlay/SetInitialState | GameInfo | none (self only) | main |
| 6 | Level.Game assignment | Direct | LoadMap | mov [ebx+0x410] (0x81dd156) | Level.Game | SpawnActor returned non-NULL | main |
| 7 | GameInfo eventInitGame | Direct | LoadMap | eventInitGame (0x81db8aa) | Level.Game (GameInfo) | Level.Game assigned | main |
| 8 | Script InitGame | Direct | eventInitGame | GameInfo.InitGame | GameInfo | Level.Game assigned | main |
| 9 | AddMutator / BaseMutator chain | Direct | InitGame | AddMutator (spawn mutator) | BaseMutator | InitGame running | main |
| 10 | GameReplicationInfo creation | Direct | PreBeginPlay (stage 5) | `__NFUN_278__(GameReplicationInfoClass)` | GRI Actor | PreBeginPlay running | main (before stage 6) |
| 11 | GRI InitGameReplicationInfo | Direct | PreBeginPlay | InitGameReplicationInfo() | GRI | GRI created | main |
| 12 | PlayerController creation (Login) | Direct | SpawnPlayActor (0x81f2c20) → eventLogin | GameInfo.Login | PlayerController | BaseMutator (InitGame done), GRI | player connect |
| 13 | Login assigns GRI to PlayerController | Direct | GameInfo.Login | `NewPlayer.GameReplicationInfo = GameReplicationInfo` | PlayerController | GRI created | player connect |
| 14 | PostLogin | Direct | SpawnPlayActor (ENGINE_PostLogin 0x86372b0 @0x81f2f44) | GameInfo.PostLogin | PlayerController | Login done | player connect |
| 15 | StartMatch / RestartPlayer | Direct | PostLogin / StartMatch | GameInfo.RestartPlayer | Pawn | BaseMutator, Level.Game | player connect |
| 16 | Pawn spawn + Possess + AddDefaultInventory | Direct | RestartPlayer | `__NFUN_278__(PawnClass)`, Possess, AddDefaultInventory | Pawn | RestartPlayer | player connect |
| 17 | Level-wide fallback loop (if Game==NULL) | Corroborated | LoadMap (0x81dc34f) | PreBeginPlay…SetInitialState | map actors | Level.Game == NULL | fallback branch |
| 18 | GameReplicationInfo.bMatchHasBegun = true | Direct | StartMatch | — | GRI | StartMatch running | main |

### Dependency graph (confirmed vs hypothetical)

Confirmed edges:
- `SpawnActor` → `GameInfo.PreBeginPlay` → `GRI creation` (PreBeginPlay creates GRI)
- `GameInfo.PreBeginPlay` → `Level.Game assignment` (PreBeginPlay precedes assignment)
- `Level.Game assignment` → `InitGame` (assignment precedes eventInitGame/InitGame)
- `InitGame` → `AddMutator` → `BaseMutator chain` (InitGame calls AddMutator)
- `InitGame` → `BaseMutator` available
- `GameInfo.Login` → `BaseMutator.ModifyLogin` (Login reads BaseMutator → requires InitGame)
- `GameInfo.Login` → `NewPlayer.GameReplicationInfo = GameReplicationInfo` (Login reads GRI → requires PreBeginPlay)
- `SpawnPlayActor` → `eventLogin` → `Login` (SpawnPlayActor reads Level.Game at +0x410 → requires Level.Game assigned)
- `GameInfo.RestartPlayer` → `BaseMutator.PlayerChangedClass` / `AddDefaultInventory` → `BaseMutator.GetDefaultWeapon` (requires InitGame)
- `GameInfo.RestartPlayer` → `Pawn spawn` → `Possess` → `AddDefaultInventory`
- `Actor.PreBeginPlay` → `Level.Game.BaseMutator.CheckRelevance` (requires Level.Game + BaseMutator)

Hypothetical edges (separately labeled):
- `GRI` → `PlayerReplicationInfo` (GRI.PostNetBeginPlay iterates PRI; PRI creation timing unresolved)
- `Mutator` → `Pawn` relevance (Actor.PreBeginPlay CheckRelevance may destroy game-relevant actors if BaseMutator==none; static hypothesis, no crash demonstrated)

## DefaultGameType CDO / Map Follow-up

- `ALevelInfo.DefaultGameType` FString at `+0x404`, `Count` at `+0x408`, `Game` at `+0x410`. `+0x408` is FString.Count, not GameCount.
- Engine.u `LevelInfo`: `var() string DefaultGameType;` (line 43460), NO `defaultproperties` block (lines 43354-43553). property_id 15366.
- `property_defaults` DB table: 0 rows. No CDO default record.
- 109 `.fuk` maps: zero ASCII `DefaultGameType`, zero Unicode GameInfo-class strings. Limited string search only; serialization-level absence not proven.
- No native write site to `+0x404`; no script assignment.
- **CDO default:** UNRESOLVED (no defaultproperties block; CDO binary not parsed). Do NOT infer empty from absence of defaultproperties alone.
- **Map-authored values:** UNRESOLVED at serialization level (limited scan only).
- **Effective:** `DefaultGameType.Count <= 1` → class selection falls through to `Entry`/ini fallback.

## ResolveName INI Section/Key Parsing

- `UObject::ResolveName` (`0x8159c00`, Core/Inc): handles `ini:` (`0x41ae6e`) / `usr:` (`0x8462cda`) prefixes; calls `appStrnicmp`, `appStrstr`, `CreatePackage`, config-cache `GetString` with section `Engine.Engine`, key `DefaultGame`.
- `FConfigCacheIni::GetString` (`0x8125a30`, vtable `0x84569a0`).
- Config filenames `Default.ini` (`0x40c3d0`) / `DefUser.ini` (`0x40c3fc`); `UGameEngine::Init` initializes config cache.
- Range `0x8159da0–0x8159ec5` partially annotated: `appStrstr(name, L".")` branch at `0x8462cda`.
- **Exact section/key split:** PARTIALLY RESOLVED — mechanism identified (ini: prefix → ResolveName → GetString(section Engine.Engine, key DefaultGame/DefaultServerGame)), but precise delimiter parsing and config-file precedence within ResolveName not fully annotated.
- `Default.ini` `[Engine.Engine]`: `DefaultGame=GameTypes.AWPGameInfo` (line 34), `DefaultServerGame=MultiGame.xDeathMatch` (line 35). PL: `DefaultGame=PLGame.PLGameInfo`.

## Unresolved Questions

1. CDO serialized DefaultGameType default — no defaultproperties block; CDO not parsed.
2. Map-authored DefaultGameType at serialization level — limited string scan only.
3. DefaultGameType population mechanism — no write site found.
4. Exact ResolveName section/key delimiter parsing and config precedence — partially annotated.
5. GRI → PlayerReplicationInfo timing — PRI creation not traced.
6. Actor.PreBeginPlay `Level.Game.BaseMutator` when BaseMutator==none — graceful none-handling, no crash demonstrated.
7. xDeathMatch/xTeamGame v5100 bodies unavailable.

## Final Research Status

`LEVEL_STARTUP_DEPENDENCIES_RESOLVED_WITH_LIMITATIONS` — dependency graph and timeline reconstructed from verified evidence; CDO/map DefaultGameType provenance and exact ResolveName parsing remain limitations.

Batch 09: NOT STARTED. Phase 3: NOT AUTHORIZED. 733 pending Phase 2D identities: untouched.