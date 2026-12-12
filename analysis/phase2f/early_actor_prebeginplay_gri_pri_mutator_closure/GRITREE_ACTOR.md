# GAMEINFO.PREBEGINPLAY GRI CREATION TIMING

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Source:** `postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc` (V5100_DIRECT) + binary static offsets (TIMING_OBSERVED_DIRECT)

**Purpose:** Establish safe GRI creation scope and timing relative to `Level.Game` and `BaseMutator`.

## Core Creation Line (engine side)

From `postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc`:

```uc
function PreBeginPlay()
{
    StartTime = 0.0000000;          // self field initialization
    SetGameSpeed(GameSpeed);        // self field initialization
    GameReplicationInfo = __NFUN_278__(GameReplicationInfoClass);   // line 13: GRI CREATED
    InitGameReplicationInfo();      // initializes GRI fields (bTeamGame, GameName, etc.)
    InitLogging();                  // logging
    return;
}
```

- **Line 13**: `GameReplicationInfo = __NFUN_278__(GameReplicationInfoClass);`
- **Function**: `GameInfo.PreBeginPlay` (event).
- **Call**: `__NFUN_278__(GameReplicationInfoClass)` → native `SpawnActor` call via `Spawn` function.
- **Spawn type**: `ULevel::SpawnActor(GameReplicationInfoClass, ...)` → full Actor lifecycle: `Actor.PreBeginPlay` → `Actor.BeginPlay` → `Actor.PostBeginPlay` → `SetInitialState`.

## When GRI Created

- GRI is SPAWNED as an Actor inside `GameInfo.PreBeginPlay`.
- During GRI's `Actor.PreBeginPlay`, `Level.Game` IS NOT YET ASSIGNED (relative to initialization, as observed in binary offsets: `0x81dd156` is `ULevel::Level.Game` assignment, which branches later in LoadMap path).
- Therefore, GRI's `Actor.PreBeginPlay` accesses `Level.Game.BaseMutator.CheckRelevance(self)` while:
  - `Level.Game` = `none`, AND
  - `BaseMutator` = `none` (not set until InitGame).
  Thus, GRI is the FIRST Actor-subclass to be exposed to the `Level.Game.BaseMutator` guard with both pointers unverified.

## Safe Dependencies During GRI Creation

From the GRI creation call chain (`Spawn` → `ULevel::SpawnActor` → `Actor.PreBeginPlay`):

| Dependency | Available? | Evidence |
|---|---|---|
| `self` (GRI fields) | YES | GRI gameplay states set via `InitGameReplicationInfo` (lines: `GameReplicationInfo.bTeamGame = ...`) |
| `Level` | YES | Actor owns `Level` pointer; SpawnActor copies Level from caller |
| `GameReplicationInfoClass` | YES | Class default parameter on `Spawn` line |
| `Level.Game` | NO | `Level.Game` not yet assigned (assignment site after PreBeginPlay in LoadMap stack) |
| `Level.Game.BaseMutator` | NO | `BaseMutator` not set until InitGame |
| `bGameRelevant` | INHERITED | `bGameRelevant` from Actor; default unknown (property_defaults table empty) |
| `TimeSeconds` | YES | Accessible to spawn-time components if needed |

Thus, while `GameInfo.PreBeginPlay` reads only `GameReplicationInfoClass` and writes to `self`, the GRI's inherited `Actor.PreBeginPlay` (triggered during the same `Spawn` call) is the exposure point for `Level.Game.BaseMutator`.

## GRI Lifecycle Sequence

1. **Entry**: `GameInfo.SpawnActor` / native spawn → `Level.SpawnActor(GameInfoClass)`
2. **GameInfo.PreBeginPlay**: Spawns `GameReplicationInfo` via `Spawn`.
3. **GRI Actor.PreBeginPlay**: Executes inherited Actor guard:
   - Checks `bGameRelevant` (pre-filter).
   - Checks `Level.NetMode` vs `NM_Client`.
   - Calls `Level.Game.BaseMutator.CheckRelevance(GRI)`.
   - Destroys if guard true.
4. **GRI Actor.BeginPlay**: GRI sets `StartTime`, `SecondCount` (via `PostBeginPlay`).
5. **GRI Actor.PostBeginPlay**:
   - Clears server strings when `Level.NetMode == NM_Client`.
   - Sets `SecondCount = Level.TimeSeconds`.
   - Calls `ULevel::Level.GameReplicationInfo.InitializeTimeRemaining(1.0, true)`.
6. **GRI Actor.PostNetBeginPlay**:
   - Iterates all PRI and calls `GRI.AddPRI(PRI)` for registration.
7. **Assign to GameInfo**: `GameStats` or other assignments consume `GameInfo.GameReplicationInfo`.

## Timing Alignment (relative to other primary actors)

| Actor | Lifecycle | Created by | When `Level.Game`? | When `BaseMutator`? | Exposed to Guard? |
|---|---|---|---|---|---|
| GameInfo | PreBeginPlay override | SpawnActor | AFTER spawn; before InitGame | NOT assigned yet | GameInfo.PreBeginPlay does not call Actor.PreBeginPlay; NOT exposed |
| GameReplicationInfo | Pre/Begin/Post/PostNet | Spawn in GameInfo.PreBeginPlay | NOT assigned yet | NOT set yet | YES (inherits Actor → exposed) |
| PlayerController | Spawn in Login | Spawn (PlayerControllerClass) | Assigned (before Login) | Assigned (InitGame) | Safe (BaseMutator ready) |
| PlayerReplicationInfo | Spawn in Controller.PostBeginPlay | Spawn (PlayerReplicationInfoClass) | Assigned | Assigned | Safe |
| Mutator | Spawn in InitGame | Spawn in GameInfo.AddMutator | Assigned | Set during AddMutator chain | Safe (base constituent) |
| Pawn | Spawn in RestartPlayer | Spawn (default/fallback class) | Assigned | Assigned (InitGame) | Safe |

Thus, GRI is uniquely exposed to the guard while both `Level.Game` and `BaseMutator` are NOT ready.

## Execution Context

This timing is relevant for (a) GRI-ground guard failures and (b) map-author actors spawned before or during InitGame who are hit by fallback predisplays (`0x81dc34f` loop). The fallback hits actors with `bScriptInitialized == false`; it picks up `PreBeginPlay` as one of its callbacks, which can reach the same guard window when `Level.Game` = `none` and `BaseMutator` = `none`.

## Evidence Grade

- `TIMING_OBSERVED_DIRECT` — GRI creation line explicitly in PreBeginPlay source and confirmed to precede InitGame.
- `ASSET_SCOPE_CAN_VETO_RELEVANCE` — only `Spawn` target is `GameReplicationInfoClass`; no other objects spawned in same context.
- `GUARD_EXPOSURE_POINT` — GRI's inherited Actor.PreBeginPlay is the exact call point, while `Level.Game` and `BaseMutator` are not ready.

## References

- `postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc` — GRI creation line.
- `game/POSTAL 2/System/postal2-bin` — binary offsets to PlaceHow guards: `Level.UIHierarchy = NULL` at 81dd156, `Level.Game` assignment at 81dd156, InitGame at 81db8aa (CallSite-L2OOT-LTD).
- Restructured timing analysis (closure summary timing table).
</content>