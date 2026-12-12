# CLASS DEPENDENCY GRAPH 2 — MUTATOR TO PLAYER FLOW

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Purpose:** Show how BaseMutator chain connects InitGame flow to player flows (Login, Restart, etc.).

## BaseMutator Chain Dependency

```
GameInfo.InitGame (Engine.GameInfo)
    └── AddMutator(mutClass)
        ├── DynamicLoadObject(mutname, Class'Core.Class')
        ├── Spawn(mutClass)           [SpawnActor → Actor.Reset → Actor.BeginPlay → Actor.PostBeginPlay]
        └── BaseMutator = mut (if first) or BaseMutator.AddMutator(mut) (subsequent)
```

Actor spawn calls through Bounds result in:
- First mutator sets `BaseMutator = mut[1]`.
- Second mutator calls `BaseMutator.AddMutator(mut[2])`, which chain extends.

The `AddMutator` chain completes during `InitGame`. Once init finishes, `BaseMutator != None`.

## Player Flow Dependencies

### Login Path

```
GameInfo.Login
    ├── AccessControl.PreLogin        [prerequisite]
    ├── BaseMutator.ModifyLogin(Portal, Options)   ← BaseMutator ✓
    ├── Parse options (team, etc.)
    ├── Spawn(PlayerControllerClass)            ← Controller spawns
    └── NewPlayer.GameReplicationInfo = GameReplicationInfo   ← GRI already assigned [InitGame→PreBeginPlay]
```

- Login calls `BaseMutator.ModifyLogin` (requires BaseMutator ready).
- `BaseMutator` is ready because InitGame completed before Login.

### PostLogin → RestartPlayer Path

```
RestartPlayer
    ├── FindPlayerStart(aPlayer, TeamNum)           ← NavigationPoints ✓
    ├── BaseMutator.PlayerChangedClass(aPlayer)     ← BaseMutator ✓
    ├── Spawn(DefaultPawnClass for Pawn)            ← Pawn spawns
    ├── Player.Possess(Pawn)                        ← Possession
    └── AddDefaultInventory(Pawn)                   ← BaseMutator.GetDefaultWeapon ✓
```

- Both `PlayerChangedClass` and `AddDefaultInventory.GetDefaultWeapon` require BaseMutator ready.
- BaseMutator ready because InitGame completed before RestartPlayer.

## GRI <-> PRI Integration

```
GRI = Spawn(GameReplicationInfoClass) [within GameInfo.PreBeginPlay]
    └── inherits Actor → runs Actor.PreBeginPlay (with BaseMutator=None — empty yet)

GameInfo.Login
    └── NewPlayer.GameReplicationInfo = GRI        ← GRI assigned to controller

Controller.PostBeginPlay
    └── Spawn(PlayerReplicationInfoClass)           ← PRI spawns
        ├── inherits Actor → runs Actor.PreBeginPlay (BaseMutator ready)
        └── InitPlayerReplicationInfo()             ← sets PRI.name

GRI.PostNetBeginPlay
    └── foreach PRI (PlayerReplicationInfo) AddPRI(PRI)   ← GRI stores PRI in PRIArray
```

## Timing Alignment Summary

| Actor spawn site | Spawn ordering | BaseMutator state | Guard safe? |
|---|---|---|---|
| GRI in GameInfo.PreBeginPlay | 1 (after SpawnActor call?) | None (before first AddMutator) | Guard exposed (BaseMutator=None before init done) |
| Mutators in InitGame | 2-4 (during InitGame) | Built chain (so Build promised) | Guard safe (BaseMutator ready after InitGame) |
| PlayerController in Login | 5 | Built (InitGame done) | Guard safe |
| PRI in Controller.PostBeginPlay | 6 | Built | Guard safe |
| Pawn in RestartPlayer | 7 | Built | Guard safe |

## Dependency Edges

1. `InitGame` → `AddMutator` → `BaseMutator` ready (set).
2. `Login` → `BaseMutator.ModifyLogin` (base reassurance).
3. `RestartPlayer` → `BaseMutator.PlayerChangedClass` (base used).
4. `RestartPlayer` → `AddDefaultInventory` → `BaseMutator.GetDefaultWeapon` (base used).
5. `GRI` created in `InitGame` (PreBeginPlay) — NOT a base dependent actor.
6. `PRI` created after `Login` — NOT a base dependent actor.
7. `GRI.PostNetBeginPlay` → `AddPRI` (uses PRI array property).

## Actor Guard Alignment

| Actor | Inheriting Actor.PreBeginPlay? | BaseMutator ready at guard? |
|---|---|---|
| GRI | Yes (inherits Actor) | **NO** — spawned before InitGame (InitGame spawns mutators to do BaseMutator) |
| Mutator | Yes | **YES** — spawned during InitGame after BaseMutator set |
| PlayerController | Yes | **YES** — spawned after InitGame completes |
| PRI | Yes | **YES** — spawned after InitGame completes |
| Pawn | Yes | **YES** — spawned after InitGame completes |

## References

- `postal2__Engine__892b95e71d76/GameInfo/InitGame` (body; not decompiled here, but logic follows prior phase closures).
- `postal2__Engine__892b95e71d76/GameInfo/AddMutator.uc` (spawn call chain).
- `postal2__Engine__892b95e71d76/GameInfo/Login.uc` (base mutator dependency).
- `postal2__Engine__892b95e71d76/GameInfo/RestartPlayer.uc` (base mutator usage).
- Closure summary timing (mutator readiness).
</content