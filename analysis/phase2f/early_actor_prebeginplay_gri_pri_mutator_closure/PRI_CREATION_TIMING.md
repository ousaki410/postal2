# CONTROLLER.POSTBEGINPLAY CREATION TIMING

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Source:** `postal2__Engine__892b95e71d76/Controller/PostBeginPlay.uc` (V5100_DIRECT) + prior phase context (TIMING_OBSERVED_DIRECT)

**Purpose:** Establish timing of PRI spawn in relation to `Level.Game` and `BaseMutator` readiness.

## PRI Creation Line (engine)

From `postal2__Engine__892b95e71d76/Controller/PostBeginPlay.uc`:

```uc
event PostBeginPlay()
{
    super.PostBeginPlay();
    // End:0x5E
    if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bDeleteMe), bIsPlayer), __NFUN_154__(int(Role), int(ROLE_Authority))))
    {
        PlayerReplicationInfo = __NFUN_278__(PlayerReplicationInfoClass, self,, vect(0.0000000, 0.0000000, 0.0000000), rot(0, 0, 0));
        InitPlayerReplicationInfo();
    }
    return;
}
```

Key details:
- PRI follows logic: only spawn for authorized player controllers (Role=ROLE_Authority + player).
- Spawn via `__NFUN_278__` = `Spawn` (native `SpawnActor`), which triggers full Actor lifecycle.
- Run `InitPlayerReplicationInfo()` after spawn to set name.

## Timing Context

PRI spawn occurs DURING PlayerController's PostBeginPlay, which is entered after PlayerController is spawned via `GameInfo.Login.Spawn(PlayerControllerClass)`.

In `GameInfo.Login` (source audit from closure summary):
- Line 26: `BaseMutator.ModifyLogin(Portal, Options)` — reads BaseMutator (requires BaseMutator ready).
- Line 68: `NewPlayer = Spawn(PlayerControllerClass)` — controller spawn.
- Line 77: `NewPlayer.GameReplicationInfo = GameReplicationInfo` — GRI assignment (from GameInfo.PreBeginPlay).

Thus, PRI spawn runs:
- AFTER PlayerController spawn.
- AFTER GameInfo.Login completes (which reads BaseMutator).
- AFTER `Level.Game` assignment (before Login started).
- AFTER `BaseMutator` ready (set by InitGame before Login).

## Class Hierarchy

`PRI → ReplicationInfo → Info → Actor`.

PRI inherits Actor → uses `Actor.PreBeginPlay` (inherits Actor guard with `Level.Game.BaseMutator.CheckRelevance(self)`). Timing shows PRI Guard runs with BaseMutator ready — safe.

## Initialization Flow

From `Engin e.Controller/InitPlayerReplicationInfo.uc`:

```uc
function InitPlayerReplicationInfo()
{
    if(__NFUN_122__(PlayerReplicationInfo.PlayerName, ""))
    {
        PlayerReplicationInfo.SetPlayerName(Class'Engine.GameInfo'.default.DefaultPlayerName);
    }
    return;
}
```

Called AFTER PRI spawn, sets PRI name if empty.

## GRI/PRI Relationship

- GRI assigned to PlayerController in Login (line 77).
- PRI spawn occurs in Controller.PostBeginPlay (after Login).
- GRI.PostNetBeginPlay iterates PRI and adds to `GRI.PRIArray` via `AddPRI(PRI)`.

## State at PRI Spawn

- `Level.Game`: Assigned (mutated) — safe reference.
- `BaseMutator`: Set (mutated) — safe reference (init game complete).
- `GameReplicationInfo`: Assigned to controller — ready.

Thus, if PRI's inherited Actor guard evaluates, it sees BaseMutator ready.

## Dependencies

- PRI creation does NOT depend directly on InitGame (it depends on Login completion, which depends on InitGame).
- PRI Is NOT exposed to `BaseMutator == none` window.

## Evidence Grade

- `TIMING_OBSERVED_DIRECT` — PRI spawn line present in Controller.PostBeginPlay.
- `ASSET_SCOPE_CAN_VETO_RELEVANCE` — Spawn target is PlayerReplicationInfoClass.
- `DEPENDENCY_RACE_GUARDED` — PRI Actor guard runs after InitGame completes.

## References

- `postal2__Engine__892b95e71d76/Controller/PostBeginPlay.uc` — PRI spawn line.
- `postal2__Engine__892b95e71d76/Controller/InitPlayerReplicationInfo.uc` — PRI initialization.
- `postal2__Engine__892b95e71d76/GameInfo/Login.uc` — base dependency (ModifyLogin).
- Timing matrix in prior phase.
</content