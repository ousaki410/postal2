# EARLY ACTOR PREBEGINPLAY GUARD & GRI/PRI/MUTATOR INITIALIZATION ORDER CLOSURE

POSTAL 2 v5100 — Early Initialization Safety and Player-State Integration Study

## Executive Conclusion

Final status: `EARLY_INIT_DEPENDENCIES_RESOLVED_WITH_LIMITATIONS`.

This read-only static study reconciles the early GameInfo/GRI/Mutator/PlayerController/Pawn startup dependency model and resolves the critical Actor.PreBeginPlay `Level.Game.BaseMutator.CheckRelevance(self)` guard question.

Key findings:

1. **Actor.PreBeginPlay guard (unresolved null-receiver):** `Engine.Actor.PreBeginPlay` contains
   `if (__NFUN_130__(__NFUN_130__(__NFUN_129__(bGameRelevant), __NFUN_155__(int(Level.NetMode), int(NM_Client))), __NFUN_129__(Level.Game.BaseMutator.CheckRelevance(self)))) Destroy();`.
   The expression dereferences `Level.Game.BaseMutator.CheckRelevance(self)`. The visible UnrealScript does NOT show an independent `Level.Game != none` or `BaseMutator != none` guard before that dereference, and the short-circuit operator structure cannot be reliably reconstructed from the decompiled source alone. Therefore:
   - Case A (`Level.Game == none`): null dereference of `none.BaseMutator` possible IF evaluation reaches CheckRelevance. Guard not independently confirmed.
   - Case B (`Level.Game != none`, `BaseMutator == none`): call `none.CheckRelevance(self)` possible IF reached. Guard not independently confirmed.
   - Null-receiver semantics: `NULL_RECEIVER_SEMANTICS_UNRESOLVED` (cannot prove graceful behavior or crash from static decompiled source; runtime observation prohibited).

2. **GRI creation is the exposure point:** `GameInfo.PreBeginPlay` (line 13) executes
   `GameReplicationInfo = __NFUN_278__(GameReplicationInfoClass)` where `__NFUN_278__` = `Spawn` (confirmed by identical token in SpawnProjectile/Summon/AddMutator). `Spawn` natively invokes `ULevel::SpawnActor`, so GRI IS spawned through the full per-Actor SpawnActor lifecycle — including `Actor.PreBeginPlay`.

3. **GRI runs Actor.PreBeginPlay while Level.Game == none and BaseMutator == none:** GameInfo.PreBeginPlay runs BEFORE `Level.Game` assignment (0x81dd156) and BEFORE `InitGame` (which sets BaseMutator via AddMutator). GRI extends `ReplicationInfo → Info → Actor` (Actor subclass, no local PreBeginPlay override), so GRI's inherited `Actor.PreBeginPlay` executes during GRI's spawn, at a time when `Level.Game` is not yet assigned and `BaseMutator` is not yet set. This is the precise scenario where the `Level.Game.BaseMutator.CheckRelevance(self)` dereference is exercised with both pointers potentially none. Whether this is safe depends on the unresolved null-receiver / short-circuit semantics (see #1).

4. **PRI creation:** `Controller.PostBeginPlay` executes
   `PlayerReplicationInfo = __NFUN_278__(PlayerReplicationInfoClass, self, ...)` (Spawn). PRI is an Actor (`PlayerReplicationInfo → ReplicationInfo → Info → Actor`). `Controller.InitPlayerReplicationInfo` (called from Controller.PostBeginPlay) sets the PRI name, assuming PRI already exists. PRI creation occurs during player login (after GameInfo.InitGame), so `Level.Game` and `BaseMutator` are already ready — PRI's own Actor.PreBeginPlay is NOT exposed to the none-BaseMutator window. `Pawn.PossessedBy` copies `C.PlayerReplicationInfo` to the Pawn. `GRI.PostNetBeginPlay` iterates all PRI and `AddPRI(PRI)` into `GRI.PRIArray`.

5. **Mutator readiness:** `GameInfo.InitGame` calls `AddMutator(MutatorClass)` (default) and `AddMutator(LeftOpt, true)` per URL Mutator option. Each `AddMutator` spawns a mutator via `Spawn(mutClass)` and links it into `BaseMutator`. Therefore `BaseMutator` is assigned and the chain built DURING InitGame — AFTER PreBeginPlay (where GRI is created) and AFTER `Level.Game` assignment. Any code reading BaseMutator before InitGame sees `none`.

6. **Safe vs exposed actors:** GameInfo's own PreBeginPlay/PostBeginPlay do NOT call Actor.PreBeginPlay (full overrides, no super to Actor.PreBeginPlay) and do not read BaseMutator — safe. `Actor.PreBeginPlay` (inherited by map actors, GRI, PlayerController, PRI, Pawn) is the exposed path:
   - GRI: exposed (spawned in GameInfo.PreBeginPlay, before BaseMutator).
   - PlayerController/PRI/Pawn: spawned during Login/PostBeginPlay, after InitGame → BaseMutator set → not exposed.

7. **TWPGameInfo explicit Super:** `TWPGameInfo.InitGame` (PLGame.TWPGameInfo) contains `super(P2GameInfoSingle).InitGame(Options, Error)`. DB inventory says `TWPGameInfo extends AWPGameInfo`, but no `AWPGameInfo.InitGame` override body exists (AWPGameInfo inherits GameInfo.InitGame). The explicit call directly targets `P2GameInfoSingle.InitGame`, an ancestor but NOT the immediate parent → `EXPLICIT_ANCESTOR_SUPER_DISPATCH_CONFIRMED`. It does not "bypass" a meaningful AWPGameInfo implementation (none exists), but it does skip the AWPGameInfo link in the chain.

8. **Previous validation-count reconciliation:** The prior narrative (38 total / 34 PASS / 0 FAIL / 4 SKIP) is INCORRECT. Direct count of `gameinfo_init_dependency_startup_integration/12_validation_checks.csv`: **38 data rows, 32 PASS, 0 FAIL, 6 SKIP** (V28–V33). The narrative overstated PASS by 2 and understated SKIP by 2.

9. **Level-wide fallback loop (`0x81dc34f`):** runs only when `Level.Game == NULL`; processes actors with `bScriptInitialized == false`; dispatches PreBeginPlay/BeginPlay/PostBeginPlay/BroadcastLocalized/SetInitialState. It is the GameInfo-missing fallback path, not a normal second initialization. In this fallback path, map actors' Actor.PreBeginPlay CAN run while `Level.Game == NULL` and `BaseMutator == none` — the same guard exposure.

## Scope and Methodology

Strictly read-only static reverse engineering. Existing evidence only: decompiled UnrealScript bodies, class declarations, package/property metadata, `.ini` files, ELF binary, debug symbols, prior research deliverables. Scratch confined to `/tmp/opencode/early_prebeginplay_gri_pri_mutator/` (removed on completion). No game execution, no fresh extraction, no database writes, no modification of prior deliverables.

Binary: `game/POSTAL 2/System/postal2-bin`, ELF i386 unstripped, SHA-256 `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`, BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`, 54,057,265 bytes (verified unchanged).

Evidence grades: `V5100_DIRECT`, `ENGINE_SOURCE_DIRECT`, `BINARY_STATIC_DIRECT`, `V5100_CORROBORATED`, `HISTORICAL_CORROBORATION`, `STATIC_INFERENCE`, `UNRESOLVED`. Ordering statuses: `ORDER_DIRECTLY_CONFIRMED`, `ORDER_CORROBORATED`, `ORDER_INFERRED`, `ORDER_UNRESOLVED`. Dependency statuses: `DEPENDENCY_CONFIRMED`, `DEPENDENCY_CORROBORATED`, `DEPENDENCY_INFERRED`, `DEPENDENCY_UNRESOLVED`, `NO_DEPENDENCY_FOUND_IN_INSPECTED_PATH`. Null-receiver statuses: `NULL_RECEIVER_GUARD_CONFIRMED`, `NULL_RECEIVER_DISPATCH_HANDLING_CONFIRMED`, `NULL_RECEIVER_FAILURE_PATH_CONFIRMED`, `NULL_RECEIVER_SEMANTICS_UNRESOLVED`. Race statuses: `DEPENDENCY_RACE_CONFIRMED`, `DEPENDENCY_RACE_GUARDED`, `DEPENDENCY_RACE_NOT_FOUND_IN_INSPECTED_PATH`, `DEPENDENCY_RACE_UNRESOLVED`.

## Verified Binary Identity

- Path: `game/POSTAL 2/System/postal2-bin`
- Format: ELF 32-bit i386, not stripped, with debug information
- SHA-256 (before): `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`
- SHA-256 (after): `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` (unchanged)
- BuildID: `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` (unchanged)
- File size: 54,057,265 bytes (unchanged)

## Investigation A — Actor.PreBeginPlay Guard and Null Semantics

### Actual Actor.PreBeginPlay body (Engine.Actor.PreBeginPlay, V5100_DIRECT)

```
event PreBeginPlay()
{
    // End:0x52
    if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bGameRelevant), __NFUN_155__(int(Level.NetMode), int(NM_Client))), __NFUN_129__(Level.Game.BaseMutator.CheckRelevance(self))))
    {
        __NFUN_279__();   // Destroy()
    }
    return;
}
```

Decompiled operator mapping (best-effort, source-visible): `__NFUN_129__(x)` appears to be logical NOT (`!x`, 1 arg); `__NFUN_130__(a,b)` a 2-arg boolean combinator; `__NFUN_155__(a,b)` and `__NFUN_122__(a,b)` 2-arg comparisons. The exact operator identities (AND vs OR, == vs !=) cannot be assigned with certainty from decompiled source alone, so the precise short-circuit structure is not reliably reconstructable.

### What is directly observable

The guard expression contains the sub-expression `Level.Game.BaseMutator.CheckRelevance(self)`, which requires:
1. `Level.Game != none` (to read `.BaseMutator`), AND
2. `Level.Game.BaseMutator != none` (to call `.CheckRelevance(self)`), AND
3. `CheckRelevance` itself executes on a valid BaseMutator instance.

The visible UnrealScript does NOT show a separate `if (Level.Game != none)` or `if (BaseMutator != none)` guard preceding this sub-expression. Whether short-circuit evaluation of the surrounding boolean prevents reaching it when `Level.Game == none` or `BaseMutator == none` depends on operator identities and evaluation order that the decompiler does not preserve.

### Case A — Level.Game == none

If evaluation reaches `Level.Game.BaseMutator`, reading `.BaseMutator` off a none `Level.Game` is an unprotected dereference in the visible source. No independent `Level.Game != none` test is visible. Whether short-circuit prevents reaching this point (e.g. `bGameRelevant == true` terminating an AND-chain early) is operator-dependent and not provable statically.

### Case B — Level.Game != none, BaseMutator == none

If evaluation reaches `CheckRelevance(self)` on a none `BaseMutator`, this is a null-receiver method call. The visible source does not show a `BaseMutator != none` test. Whether this is safe depends on UnrealScript null-receiver dispatch semantics (return false? Accessed None error? crash?) which are not established by available static evidence.

### Null receiver semantics

No compiled bytecode, VM dispatch native, or "Accessed None" handler for `CheckRelevance` on a none receiver is available in the existing decompiled/native evidence. Therefore:
- `NULL_RECEIVER_GUARD_CONFIRMED`: NO — no guard confirmed.
- `NULL_RECEIVER_DISPATCH_HANDLING_CONFIRMED`: NO — no dispatch handling confirmed.
- `NULL_RECEIVER_FAILURE_PATH_CONFIRMED`: NO — no failure path confirmed.
- `NULL_RECEIVER_SEMANTICS_UNRESOLVED`: YES — cannot prove graceful behavior or crash.

### Inherited PreBeginPlay implementations

| Class | Local PreBeginPlay override? | Super to Actor.PreBeginPlay? | Actor.PreBeginPlay reachable? |
|---|---|---|---|
| GameInfo | YES (full override, no super) | NO | NO |
| GameReplicationInfo | NO (no override body) | N/A (inherits Actor) | YES |
| PlayerController | not inspected for override | — | likely YES (inherits) |
| Map-authored Actor | varies | — | YES if not overridden |

GameInfo's `PreBeginPlay` is a complete override that does NOT call `super(Actor).PreBeginPlay()` — so GameInfo itself never executes the BaseMutator guard in PreBeginPlay. GRI, PlayerController, PRI, Pawn (and map actors without overrides) inherit Actor.PreBeginPlay and ARE exposed.

### Guard matrix

| Class/actor | Level.Game state at PreBeginPlay | BaseMutator state at PreBeginPlay | Actor.PreBeginPlay path | Guard evidence | Conclusion |
|---|---|---|---|---|---|
| GameInfo | none (PreBeginPlay precedes assignment) | none (PreBeginPlay precedes InitGame) | overridden, no super to Actor.PreBeginPlay | PreBeginPlay body (V5100_DIRECT) | Not exposed — GameInfo.PreBeginPlay does not call Actor.PreBeginPlay and does not read BaseMutator |
| GameReplicationInfo | none (spawned in GameInfo.PreBeginPlay) | none (spawned before InitGame) | inherited Actor.PreBeginPlay (no override) | PreBeginPlay body; GRI spawn line; no GRI PreBeginPlay override | EXPOSED — runs guard while both pointers none; safety depends on unresolved null-receiver/short-circuit semantics |
| Map-authored ordinary Actor | varies (spawn-time dependent) | varies (before or after InitGame) | inherited Actor.PreBeginPlay (if not overridden) | PreBeginPlay body; fallback loop 0x81dc34f | EXPOSED in fallback loop (Level.Game==NULL, BaseMutator==none); guarded in normal path only if spawned after InitGame |
| PlayerController | assigned (spawned in Login, after InitGame) | set (InitGame done) | inherited Actor.PreBeginPlay | Login spawn; InitGame AddMutator | Not exposed — BaseMutator ready |
| PlayerReplicationInfo | assigned (spawned in Controller.PostBeginPlay) | set (InitGame done) | inherited Actor.PreBeginPlay | Controller.PostBeginPlay PRI spawn | Not exposed — BaseMutator ready |
| Pawn | assigned (spawned in RestartPlayer) | set (InitGame done) | inherited Actor.PreBeginPlay | RestartPlayer Pawn spawn | Not exposed — BaseMutator ready |

## Investigation B — GameInfo and GRI Creation Lifecycle Reconciliation

### GameInfo.PreBeginPlay (complete, verified)

```
function PreBeginPlay()
{
    StartTime = 0.0000000;          // self field
    SetGameSpeed(GameSpeed);        // self field
    GameReplicationInfo = __NFUN_278__(GameReplicationInfoClass);   // GRI CREATED (Spawn)
    InitGameReplicationInfo();      // initializes GRI fields
    InitLogging();
    return;
}
```

- `__NFUN_278__` = `Spawn` (confirmed by identical token usage: `SpawnProjectile: __NFUN_278__(ProjectileClass,,, Start, Dir)`, `Summon: Outer.__NFUN_278__(NewClass,,, ...)`, `AddMutator: mut = __NFUN_278__(mutClass)`, `Login: __NFUN_278__(PlayerControllerClass,,, ...)`). `Spawn` is the script spawn function that natively invokes `ULevel::SpawnActor`.
- GRI creation is a `Spawn` → `ULevel::SpawnActor` → full per-Actor lifecycle (PreBeginPlay … SetInitialState).
- Order: GRI created DURING GameInfo.PreBeginPlay, which runs BEFORE `Level.Game` assignment (0x81dd156) and BEFORE `eventInitGame`/`InitGame` (0x81db8aa).
- Assignment target: `GameInfo.GameReplicationInfo` property (`var GameReplicationInfo GameReplicationInfo`).
- `__NFUN_278__` returns a spawned Actor instance (runtime object), not a CDO or Class — confirmed by subsequent field writes `GameReplicationInfo.bTeamGame = ...` in InitGameReplicationInfo.

### GRI creation call path

`GameInfo.PreBeginPlay` → `Spawn(GameReplicationInfoClass)` (`__NFUN_278__`) → `ULevel::SpawnActor` (0x81f20a0) → GRI Actor allocated → GRI `Actor.PreBeginPlay` (inherited) → … → `GRI` instance returned → assigned to `GameInfo.GameReplicationInfo` → `InitGameReplicationInfo()` sets `bTeamGame`, `GameName`, `GameClass`, `MaxLives`.

**Timing of GRI's own PreBeginPlay:** GRI's `Actor.PreBeginPlay` executes as part of GRI's SpawnActor lifecycle, i.e. DURING `GameInfo.PreBeginPlay`, BEFORE the `GameReplicationInfo = ...` assignment completes and BEFORE `Level.Game` is assigned and BEFORE `BaseMutator` is set.

### GRI class hierarchy

`GameReplicationInfo → ReplicationInfo → Info → Actor` (all Engine package; GRI class_id 1308, non-native, parent_class_name=ReplicationInfo). GRI IS an Actor → receives full Actor lifecycle. GRI has NO local `PreBeginPlay` override (no `PreBeginPlay.uc` body; functions present: PostBeginPlay, PostNetBeginPlay, AddPRI, RemovePRI, Reset, Timer). GRI inherits `Actor.PreBeginPlay`. GRI properties include `PRIArray` (array of PlayerReplicationInfo), `FlagHolder` (PlayerReplicationInfo), `bTeamGame`, `GameName`, `GameClass`, `MaxLives`, `bMatchHasBegun`, etc. `bGameRelevant` is NOT declared on GRI/ReplicationInfo — inherited from `Actor.bGameRelevant` (`var bool bGameRelevant;`), default value not observable (property_defaults table empty, no defaultproperties block parsed).

### GRI access dependencies (during creation, before Level.Game/BaseMutator ready)

| Accessed during GRI creation/init | Available? | Source |
|---|---|---|
| `self` (GRI fields) | YES | PreBeginPlay body |
| `Level` | YES (actor has Level) | implicit |
| `Level.Game` | NO (not yet assigned) | assignment at 0x81dd156 is later |
| `Level.Game.BaseMutator` | NO (BaseMutator not set) | set in InitGame |
| `GameReplicationInfoClass` | YES (class default) | PreBeginPlay line 13 |
| `bTeamGame`, `GameName`, etc. | set by InitGameReplicationInfo | after creation |

GRI creation itself does NOT read `Level.Game` or `BaseMutator`. The only exposure is GRI's inherited `Actor.PreBeginPlay` guard, which DOES read them.

## Investigation C — PlayerReplicationInfo Creation and Assignment

### PRI creation site

`Engine.Controller.PostBeginPlay`:
```
PlayerReplicationInfo = __NFUN_278__(PlayerReplicationInfoClass, self,, vect(0.0000000, 0.0000000, 0.0000000), rot(0, 0, 0));
```
(`__NFUN_278__` = Spawn.) Controller properties: `var PlayerReplicationInfo PlayerReplicationInfo; var class PlayerReplicationInfoClass;`.

- PRI IS an Actor (`PlayerReplicationInfo → ReplicationInfo → Info → Actor`).
- PRI is spawned via `Spawn` → `ULevel::SpawnActor` → full Actor lifecycle including PRI's own `Actor.PreBeginPlay`.
- Timing: Controller.PostBeginPlay runs during PlayerController's spawn, which occurs in `GameInfo.Login` (after GameInfo.InitGame). Therefore `Level.Game` IS assigned and `BaseMutator` IS set when PRI is created. PRI's Actor.PreBeginPlay is NOT exposed to the none-BaseMutator window.

### PRI initialization

`Engine.Controller.InitPlayerReplicationInfo()` (called from Controller.PostBeginPlay):
```
if (PlayerReplicationInfo.PlayerName == "")
    PlayerReplicationInfo.SetPlayerName(Class'Engine.GameInfo'.default.DefaultPlayerName);
return;
```
Assumes PRI already exists (reads `PlayerReplicationInfo.PlayerName`). Sets PRI name if empty.

### PRI assignment to PlayerController

Direct property assignment `PlayerReplicationInfo = <spawned PRI>` in Controller.PostBeginPlay. The PlayerController owns the authoritative PRI reference.

`Pawn.PossessedBy`:
```
PlayerReplicationInfo = C.PlayerReplicationInfo;
```
When a Pawn is possessed by a Controller, the Pawn copies the Controller's PRI reference. `Pawn.UnPossessed`: `PlayerReplicationInfo = none`.

### GRI/PRI relationship

- `GRI.PRIArray` — array property `var array PRIArray;` on GameReplicationInfo.
- `GRI.AddPRI(PRI)`: `PRIArray[PRIArray.Length] = PRI;` — appends PRI to GRI's array.
- `GRI.PostNetBeginPlay`: `foreach PRI (Class'Engine.PlayerReplicationInfo') AddPRI(PRI);` — registers all existing PRI objects with GRI at network begin-play.
- `GRI.FlagHolder` — `var PlayerReplicationInfo FlagHolder;`.
- `Controller.Destroyed`: `PlayerReplicationInfo.__NFUN_279__()` (Destroy PRI when controller destroyed).
- Relationship: PlayerController owns PRI (authoritative reference); GRI maintains a player list (PRIArray) populated in PostNetBeginPlay; PRI exists before GRI's PostNetBeginPlay registration.

### PRI lifecycle ordering

1. PlayerController spawned (GameInfo.Login) → PlayerController `Actor.PreBeginPlay` (BaseMutator ready — safe)
2. PlayerController.PostBeginPlay → spawn PRI (`Spawn(PlayerReplicationInfoClass)`) → PRI `Actor.PreBeginPlay` (BaseMutator ready — safe) → `InitPlayerReplicationInfo()` sets PRI name
3. GameInfo.Login assigns `NewPlayer.GameReplicationInfo = GameReplicationInfo` (GRI, created earlier in GameInfo.PreBeginPlay)
4. `GRI.PostNetBeginPlay` → `AddPRI` for each PRI → GRI.PRIArray populated
5. `Pawn.PossessedBy` → Pawn.PlayerReplicationInfo = Controller.PlayerReplicationInfo

### PRI before/during/after Login

- PRI does NOT exist before Login (created in Controller.PostBeginPlay, which is during/after Login's PlayerController spawn).
- PRI exists by end of PlayerController.PostBeginPlay.
- GRI registration of PRI occurs at GRI.PostNetBeginPlay (after Login).

### Multiplayer vs single-player

`Controller.PostBeginPlay` PRI spawn is not client/server-branched in the visible body. `GRI.PostBeginPlay` clears server strings when `Level.NetMode == NM_Client`. `GRI.PostNetBeginPlay` (PRI registration) is network-relevant. Client-side PRI may be replicated rather than locally spawned — not directly evidenced in available bodies; marked scenario-dependent.

## Investigation D — Mutator Initialization and Actor Relevance Guard

### GameInfo.InitGame mutator chain (verified)

```
AddMutator(MutatorClass);                              // default mutator, line 24
...
AddMutator(LeftOpt, true);                             // per URL Mutator option, line 115
```

`Engine.GameInfo.AddMutator`:
```
mutClass = Class<Mutator>(DynamicLoadObject(mutname, Class'Core.Class'));
mut = __NFUN_278__(mutClass);                          // spawn mutator actor
if (BaseMutator == none) BaseMutator = mut;
else BaseMutator.AddMutator(mut);                      // chain
```

- Mutators ARE spawned Actors (`Spawn(mutClass)` → ULevel::SpawnActor → full lifecycle).
- Created DURING `GameInfo.InitGame` — AFTER `Level.Game` assignment and AFTER GameInfo.PreBeginPlay (where GRI is created).
- `P2GameInfoSingle.AddMutator` overrides: rejects non-P2GameMod `mutClass` (error, return), then `super(GameInfo).AddMutator(...)`.
- `DeathMatch.InitGame`: `AddMutator(MutList[i], false)` per mutator list entry.

### Mutator readiness milestones (separate)

| Milestone | When established | Evidence |
|---|---|---|
| `BaseMutator != none` | after first AddMutator in InitGame | AddMutator body line 46-48 |
| Mutator chain fully constructed | after all AddMutator calls in InitGame (default + URL + per-mode) | InitGame lines 24, 115; DeathMatch AddMutator loop |
| Mutator initialization callbacks complete | after each spawned mutator's own PreBeginPlay/PostBeginPlay | SpawnActor lifecycle |
| Mutator able to process actors / CheckRelevance | after BaseMutator != none AND chain built | AddMutator; Actor.PreBeginPlay |

### Actor relevance timing

`Actor.PreBeginPlay` reads `Level.Game.BaseMutator.CheckRelevance(self)`. This is reached:
- BEFORE GameInfo.InitGame for: GRI (spawned in GameInfo.PreBeginPlay), and any map actor spawned before InitGame.
- AFTER GameInfo.InitGame for: PlayerController, PRI, Pawn (spawned during Login/RestartPlayer).

### Dependency race

Sequence possible in inspected control flow:
1. `Actor.PreBeginPlay` executes (GRI, spawned in GameInfo.PreBeginPlay).
2. `Level.Game` exists? NO — not yet assigned at that point.
3. `Level.Game.BaseMutator` is none? YES — both Level.Game and BaseMutator are none.
4. `Actor.PreBeginPlay` attempts `CheckRelevance`? The guard expression references it; whether evaluation reaches the dereference depends on unresolved short-circuit/null-receiver semantics.

Status: `DEPENDENCY_RACE_UNRESOLVED` — the race window exists (GRI's PreBeginPlay runs with both pointers none), but whether it manifests as a failure depends on null-receiver semantics not established by static evidence. Not `DEPENDENCY_RACE_CONFIRMED` (no crash observed — runtime prohibited), not `DEPENDENCY_RACE_GUARDED` (no independent guard confirmed).

## Investigation E — PlayerController Login, PostLogin and PRI Integration

### PreLogin

`Engine.GameInfo.PreLogin` (event):
```
bSpectator = ParseOption(Options, "SpectatorOnly") == "true";
AccessControl.PreLogin(Options, Address, Error, FailCode, bSpectator);
return;
```
- Caller: native login dispatch (precedes Login).
- `AccessControl.PreLogin` can reject (sets Error/FailCode).
- GameInfo is already initialized (Level.Game assigned, InitGame done, BaseMutator set) by the time a remote/local player logs in.
- GRI and Mutators assumed available (Login reads them).

### Login

`Engine.GameInfo.Login` (event, verified full body):
- `BaseMutator.ModifyLogin(Portal, Options)` — reads BaseMutator (requires InitGame done)
- Parses Name/Team/Password/options
- `FindPlayerStart` → StartSpot
- `PlayerControllerClass` resolved via `DynamicLoadObject(PlayerControllerClassName, Class'Core.Class')` if none
- `NewPlayer = __NFUN_278__(PlayerControllerClass,,, StartSpot.Location, StartSpot.Rotation)` — SPAWN PlayerController
- `NewPlayer.GameReplicationInfo = GameReplicationInfo` — assigns GRI (created in GameInfo.PreBeginPlay)
- `NewPlayer.__NFUN_113__('Spectating')`
- Name/team handling
- `DesiredPawnClass` from URL `Class` option
- `ChangeTeam`
- `NumPlayers++`
- BroadcastLocalized (server)
- If `bDelayedStart`: `'PlayerWaiting'` state, return
- Else: iterate existing Pawns to find a matching unpossessed player pawn → if found, `NewPlayer.__NFUN_279__()` (Destroy new controller), possess existing pawn, return existing controller
- Returns NewPlayer

Ordering within Login: BaseMutator read → PlayerController spawn → GRI assignment → team/ID → optional broadcast → delayed-start or existing-pawn reuse → return.

### PostLogin

- Dispatched natively (`ENGINE_PostLogin` FName `0x86372b0`, call at `0x81f2f44` inside `ULevel::SpawnPlayActor`) after `eventLogin` returns NewPlayer.
- `Engine.GameInfo.PostLogin`:
  - `GameStats.ConnectEvent(NewPlayer.PlayerReplicationInfo)` — reads PRI (requires PRI created in Controller.PostBeginPlay)
  - `bDelayedStart`/`StartMatch`/`RestartPlayer` if `NewPlayer.Pawn != none`
  - `ClientSetMusic`, HUD/Scoreboard class load, `ClientSetHUD`
  - `NewPlayer.Pawn.ClientSetRotation` if Pawn
  - `ConsoleCommand("adminlogin ...")`
- Relationship: PostLogin follows successful Controller creation; PRI exists (created in Controller.PostBeginPlay); GRI already assigned to controller in Login.

### Login/PRI/GRI timing matrix

| Stage | Object | PRI state | GRI state | Mutator state | Ordering confidence |
|---|---|---|---|---|---|
| AccessControl.PreLogin | — | none | created (PreBeginPlay) | set (InitGame) | ORDER_DIRECTLY_CONFIRMED (before Login) |
| GameInfo.Login | PlayerController spawned | none | assigned to controller | read (ModifyLogin) | ORDER_DIRECTLY_CONFIRMED |
| Controller.PostBeginPlay | PRI spawned | created + named | assigned | set | ORDER_DIRECTLY_CONFIRMED |
| GRI assignment to controller | — | exists | GRI reference | set | ORDER_DIRECTLY_CONFIRMED |
| PostLogin | — | read (GameStats.ConnectEvent) | exists | set | ORDER_DIRECTLY_CONFIRMED |
| GRI.PostNetBeginPlay | PRI registered in PRIArray | registered | PRIArray populated | set | ORDER_DIRECTLY_CONFIRMED (network begin play) |

## Investigation F — Pawn Creation, RestartPlayer and Possession Dependencies

### GameInfo.RestartPlayer (verified)

```
if (bRestartLevel && (NetMode==DedicatedServer || NetMode==ListenServer)) return;
TeamNum = ... (from aPlayer.PlayerReplicationInfo.Team);
StartSpot = FindPlayerStart(aPlayer, TeamNum);
if (StartSpot == none) { log; return; }
if (aPlayer.PreviousPawnClass != none || aPlayer.PawnClass != aPlayer.PreviousPawnClass)
    BaseMutator.PlayerChangedClass(aPlayer);   // reads BaseMutator
if (aPlayer.PawnClass != none)
    aPlayer.Pawn = __NFUN_278__(aPlayer.PawnClass,,, StartSpot.Location, StartSpot.Rotation);  // SPAWN Pawn
if (aPlayer.Pawn == none)
    aPlayer.Pawn = __NFUN_278__(DefaultPlayerClass,,, ...);  // fallback
if (aPlayer.Pawn == none) { log; aPlayer.__NFUN_113__('Dead'); return; }
aPlayer.Pawn.LastStartSpot = StartSpot;
aPlayer.Pawn.LastStartTime = Level.TimeSeconds;
aPlayer.PreviousPawnClass = aPlayer.Pawn.Class;
aPlayer.Possess(aPlayer.Pawn);              // possession
aPlayer.PawnClass = aPlayer.Pawn.Class;
aPlayer.Pawn.PlayTeleportEffect(true, true);
aPlayer.ClientSetRotation(aPlayer.Pawn.Rotation);
AddDefaultInventory(aPlayer.Pawn);           // reads BaseMutator.GetDefaultWeapon
TriggerEvent(StartSpot.Event, StartSpot, aPlayer.Pawn);
```

- `AddDefaultInventory`: `WeapClass = BaseMutator.GetDefaultWeapon();` — reads BaseMutator (requires InitGame).
- Dependencies: BaseMutator (InitGame done), Level.Game (self = GameInfo, assigned), StartSpot (FindPlayerStart).
- `DeathMatch.RestartPlayer` override: latecomer / `bOutOfLives` / `TooManyBots` early-return checks, then `super(GameInfo).RestartPlayer(aPlayer)`.
- `Pawn.RestartPlayer` (Engine): empty stub (`return`).

### Ordering answers

1. Pawn creation depends on completed PRI? NO direct PRI dependency in RestartPlayer (reads PlayerReplicationInfo.Team for TeamNum, but PRI exists by then).
2. Pawn creation depends on GRI? NO direct GRI dependency.
3. Pawn creation depends on BaseMutator? YES (`BaseMutator.PlayerChangedClass`, `BaseMutator.GetDefaultWeapon` via AddDefaultInventory) → requires InitGame.
4. Mutator class-change hook before or after Pawn creation? BEFORE (`BaseMutator.PlayerChangedClass(aPlayer)` precedes Pawn spawn).
5. Possess only after successful Pawn creation? YES (`aPlayer.Possess(aPlayer.Pawn)` after the none-guard).
6. Default inventory when? AFTER possession (`AddDefaultInventory(aPlayer.Pawn)`).
7. DeathMatch conditions: latecomer/outOfLives/bot → early return.
8. RestartPlayer before PostLogin? RestartPlayer is called FROM PostLogin (if Pawn already exists) or StartMatch — so generally after Login/PostLogin, but `StartMatch` loops controllers and calls RestartPlayer independently.
9. Single-player vs multiplayer: DeathMatch override adds conditions; core path shared.

## Investigation G — TWPGameInfo Explicit Super Chain

### TWPGameInfo.InitGame (PLGame.TWPGameInfo, verified full body)

```
event InitGame()
{
    local string Options;
    super(P2GameInfoSingle).InitGame(Options, Error);   // explicit ancestor super
    bIsSecondWeek = Class'PLGame.TWPGameInfo'.default.bIsSecondWeek;
    HackScriptedSequences();
    return;
}
```

### Inheritance chain

- DB inventory: `TWPGameInfo extends AWPGameInfo` (package PLGame).
- `AWPGameInfo → GameSinglePlayer → P2GameInfoSingle → P2GameInfo → FPSGameInfo → GameInfo → Info → Actor`.
- No `AWPGameInfo.InitGame` override body exists (AWPGameInfo inherits GameInfo.InitGame).
- `P2GameInfoSingle.InitGame` calls `super(GameInfo).InitGame(Options, Error)` then SlotInfoMgr/mode-flags/BaseMod=P2GameMod(BaseMutator).

### Explicit Super target analysis

- `super(P2GameInfoSingle).InitGame(...)` explicitly names `P2GameInfoSingle`, an ancestor two links above the immediate parent (`AWPGameInfo`).
- It directly invokes `P2GameInfoSingle.InitGame`, which calls `super(GameInfo).InitGame`.
- `AWPGameInfo` has NO InitGame override → nothing is "bypassed" in terms of distinct implementation, but the call skips the AWPGameInfo link in the inheritance chain.
- Dispatch status: `EXPLICIT_ANCESTOR_SUPER_DISPATCH_CONFIRMED`.

### Interpretation

Per the task guidance: do NOT call the chain inconsistent solely because the named Super target is not the immediate parent. The explicit ancestor Super is a deliberate dispatch to P2GameInfoSingle.InitGame. Whether this matches underlying script bytecode exactly cannot be confirmed (decompiler representation) → `DECOMPILER_REPRESENTATION_AMBIGUOUS` for bytecode-level confirmation, but `EXPLICIT_ANCESTOR_SUPER_DISPATCH_CONFIRMED` at source level.

## Investigation H — Previous Validation Count Reconciliation

### Prior narrative (from gameinfo_init_dependency_startup_integration report)

Claimed: Total 38 checks, PASS 34, FAIL 0, SKIP 4. Listed SKIP reasons: V28, V29, V30, V31, V32, V33 (six identifiers).

### Actual CSV count (12_validation_checks.csv, read-only, not modified)

- Header row: 1 (`check_id,check_description,method,result,evidence,reason_or_skip_condition`)
- Data rows: 38 (V01–V38)
- PASS: 32 (V01–V27, V34–V38)
- FAIL: 0
- SKIP: 6 (V28, V29, V30, V31, V32, V33)

### Discrepancy resolution

| Item | Narrative claim | Actual CSV | Match? |
|---|---|---|---|
| Total checks | 38 | 38 | YES |
| PASS count | 34 | 32 | NO (narrative +2) |
| FAIL count | 0 | 0 | YES |
| SKIP count | 4 | 6 | NO (narrative -2) |
| Listed SKIP IDs | V28–V33 (6) | V28–V33 (6) | YES (the listed IDs match, but the count said 4) |

The narrative's SKIP count (4) contradicts both its own listed SKIP identifiers (V28–V33 = 6) and the actual CSV (6 SKIPs). The narrative's PASS count (34) is also wrong (actual 32). The total (38) and FAIL (0) are correct.

Root cause: narrative arithmetic error (likely miscounted PASS/SKIP). The CSV itself is internally consistent: 32 + 0 + 6 = 38.

No modification of the prior CSV or report was made (read-only). The correct count is documented here.

## Investigation I — Level-Wide Fallback and Startup Scenarios

### Fallback loop (`0x81dc34f`, UGameEngine::LoadMap)

- Runs only when `Level.Game == NULL` (GameInfo creation failed/skipped).
- Actor filter: `bScriptInitialized == false` (`test BYTE PTR [esi+0x242],0x1`).
- Events: PreBeginPlay (`0x81dc37d`), BeginPlay (`0x81dc3e4`), PostBeginPlay (`0x81dc530`), BroadcastLocalized (`0x81dc5d5`, FName `0x8637298`), SetInitialState (`0x81dc63c`).
- Completion: clears `[LevelInfo+0x36c] & 0x7f` at `0x81dc721`.
- Flag prevents duplicate dispatch (SpawnActor already set `bScriptInitialized=true` via SetInitialState).

### Scenario-specific startup dependency graph

| Scenario | GameInfo created? | Level.Game at map-actor PreBeginPlay | BaseMutator at map-actor PreBeginPlay | Fallback loop (0x81dc34f)? | Actor.PreBeginPlay exposure |
|---|---|---|---|---|---|
| Normal single-player | YES | assigned (before most map actors spawned after GameInfo) | set (InitGame done) | NO | Guard safe if BaseMutator ready; actors spawned before InitGame exposed |
| Normal multiplayer server | YES | assigned | set | NO | same as single-player |
| Multiplayer client travel | YES (server-authoritative) | assigned | set | NO (client) | client-side actors: BaseMutator may be none (replicated) |
| Special Entry map | YES | assigned | set | NO | Entry map actors spawned normally |
| GameInfo class resolution failure | NO | none | none | YES | map actors' PreBeginPlay runs with Level.Game==none, BaseMutator==none — EXPOSED |
| GameInfo creation failure/NULL | NO | none | none | YES | same — EXPOSED |
| Level-wide fallback branch | n/a | none | none | YES | actors with bScriptInitialized==false get PreBeginPlay with none pointers — EXPOSED |
| Map travel / day transition | YES (existing GameInfo) | assigned | set | NO | P2GameInfoSingle.PostTravel runs (BaseMutator ready) |

In the fallback/resolution-failure scenarios, `Actor.PreBeginPlay` for map actors executes `Level.Game.BaseMutator.CheckRelevance(self)` with `Level.Game == none` and `BaseMutator == none` — the same unresolved null-receiver exposure as GRI.

## Integrated Startup Timeline (relevant subset)

1. LoadMap begins → LevelInfo defaults → GameInfo class selection (GAME=/DefaultGameType/ini)
2. GameInfo object creation via `ULevel::SpawnActor` (0x81f20a0)
3. GameInfo SpawnActor lifecycle: PreBeginPlay/BeginPlay/PostBeginPlay/SetInitialState (sets bScriptInitialized)
   - **GameInfo.PreBeginPlay spawns GRI** (`Spawn(GameReplicationInfoClass)`) → GRI's `Actor.PreBeginPlay` runs HERE, while `Level.Game == none` and `BaseMutator == none` ← GUARD EXPOSURE
4. `Level.Game = GameInfo` (0x81dd156)
5. `eventInitGame` (0x81db8aa) → script `InitGame`
   - `InitGame` calls `AddMutator(MutatorClass)` + URL mutators → `BaseMutator` set and chain built ← MUTATOR READY
6. Player connects → `SpawnPlayActor` (0x81f2c20) → `eventLogin` → `GameInfo.Login`
   - `Login` spawns PlayerController, assigns GRI, reads BaseMutator
   - `PlayerController.PostBeginPlay` spawns PRI (`Spawn(PlayerReplicationInfoClass)`), `InitPlayerReplicationInfo` sets name
   - `PostLogin` dispatched (0x81f2f44)
7. `StartMatch`/`RestartPlayer` → Pawn spawn, `Possess`, `AddDefaultInventory` (reads BaseMutator)
8. `GRI.PostNetBeginPlay` → `AddPRI` for each PRI → GRI.PRIArray populated
9. `GRI.bMatchHasBegun = true`

### Dependency graph (confirmed edges)

- `SpawnActor` → `GameInfo.PreBeginPlay` → `GRI spawn` (PreBeginPlay creates GRI)
- `GRI spawn` → `GRI.Actor.PreBeginPlay` → reads `Level.Game.BaseMutator` (EXPOSED: both none)
- `Level.Game assignment` → `InitGame` → `AddMutator` → `BaseMutator chain`
- `BaseMutator` → `Login.ModifyLogin`, `RestartPlayer.PlayerChangedClass`, `AddDefaultInventory.GetDefaultWeapon`, `Actor.PreBeginPlay.CheckRelevance`
- `Login` → `PlayerController spawn` → `Controller.PostBeginPlay` → `PRI spawn` → `InitPlayerReplicationInfo`
- `Login` → `NewPlayer.GameReplicationInfo = GameReplicationInfo` (GRI→controller)
- `GRI.PostNetBeginPlay` → `AddPRI` → `GRI.PRIArray`
- `RestartPlayer` → `Pawn spawn` → `Possess` → `AddDefaultInventory`

### Hypothetical edges (separately labeled)

- `GRI` ← `PRIArray` ← `PRI` (registration timing: GRI.PostNetBeginPlay after PRI creation — confirmed)
- `Actor.PreBeginPlay` null-receiver race on GRI/fallback-map-actors — `DEPENDENCY_RACE_UNRESOLVED`

## Unresolved Questions

1. Null-receiver semantics of `Level.Game.BaseMutator.CheckRelevance(self)` when Level.Game==none or BaseMutator==none — static evidence insufficient (NULL_RECEIVER_SEMANTICS_UNRESOLVED).
2. Whether GRI's inherited Actor.PreBeginPlay actually reaches the dereference (depends on bGameRelevant short-circuit + null-receiver) — DEPENDENCY_RACE_UNRESOLVED.
3. GRI.bGameRelevant default value — not observable (property_defaults empty, no defaultproperties block).
4. PRI creation is confirmed (Controller.PostBeginPlay), but client-side replicated PRI vs server-side spawned PRI not distinguished.
5. TWPGameInfo explicit Super bytecode-level confirmation — DECOMPILER_REPRESENTATION_AMBIGUOUS.
6. Exact `ResolveName` ini: section/key split — partially unresolved (carried from prior study).

## Final Research Status

`EARLY_INIT_DEPENDENCIES_RESOLVED_WITH_LIMITATIONS`.

Batch 09: NOT STARTED. Phase 3: NOT AUTHORIZED. 733 pending Phase 2D identities: untouched.