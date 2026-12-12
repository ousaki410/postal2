# CLASS DEPENDENCY GRAPH 1 — ANATOMY

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Purpose:** Directly map class inheritance and method dependencies among early actors.

## Leaf Node Dependencies

### 1. GRI (GameReplicationInfo)

**Direct dependencies:**
- Spawn by `GameInfo.PreBeginPlay` → uses `__NFUN_278__` = `Spawn`.
- Inherits from: `GameReplicationInfo → ReplicationInfo → Info → Actor`.
- Needs: `GameInfo.SpawnActor` context; no extra class dependencies during spawn (only class class).

**Event chain:**
- `GameInfo.PreBeginPlay.Spawn` → `ULevel::SpawnActor` → `SpawnActor` inv OK → GRI `Actor.PreBeginPlay` (inherited) → `GenerateActorEntity` → `Actor.BeginPlay` → `Actor.PostBeginPlay` → `Actor.PostNetBeginPlay`.

### 2. PlayerController

**Direct dependencies:**
- Spawn by `GameInfo.Login → NewPlayer = Spawn(PlayerControllerClass)`.
- Inherits from: `PlayerController → Controller → Actor`.
- Needs: `GameInfo.GameReplicationInfo` already assigned.

**Event chain:**
- `Spawn` → `PlayerController.Actor.PreBeginPlay` (inherited) → `Controller.PostBeginPlay` (override) → `Controller.PostBeginPlay` spawns PRI: `PlayerReplicationInfo = Spawn(PlayerReplicationInfoClass)`.

**Dependencies at spawn:**
- `Level.Game` (assigned before Login).
- `BaseMutator` (set by InitGame).
- `GameReplicationInfo` (assigned to NewPlayer line 77 in Login).

### 3. PlayerReplicationInfo

**Direct dependencies:**
- Inherits from: `PRI → ReplicationInfo → Info → Actor`.
- Spawn by `Controller.PostBeginPlay → PlayerReplicationInfo = Spawn(PlayerReplicationInfoClass)`.
- `GameInfo.Login` assigns GRI to controller (`NewPlayer.GameReplicationInfo = GameReplicationInfo`), not to PRI.

**Event chain:**
- Spawn → `PRI.Actor.PreBeginPlay` → `PRI.PostBeginPlay` (if exists) → `PRI.PostNetBeginPlay` (if exists) — note: PRI inherits `PostNetBeginPlay` from ReplicationInfo.

**Dependencies at spawn:**
- `Level.Game` (exists but not accessed).
- `BaseMutator` (exists but not accessed — guard not safe to read used in PRI's Actor.PreBeginPlay).

### 4. Pawn

**Direct dependencies:**
- Inherits from: `Pawn → Actor`. (Others not traced here.)
- Spawn by `GameInfo.RestartPlayer → NewPawn = Spawn(DefaultPawnClass)`.
- Pick aggregation: `AddDefaultInventory` uses `BaseMutator.GetDefaultWeapon`.

**Event chain:**
- `Spawn` → `Pawn.Actor.PreBeginPlay` (inherited) → `Pawn.PostBeginPlay` (inherited) → `RestartPlayer` → `Possess` → `AddDefaultInventory`.

**Dependencies at spawn:**
- `string ClassAccess to Level.Game` not accessed; `BaseMutator` used in `AddDefaultInventory.GetDefaultWeapon`, requiring InitGame completion.

## Tiered Dependency Layering (relative to GRI spawn)

### Layer 1: GRI Creation

- `GameInfo.PreBeginPlay.Spawn` (target: GameReplicationInfo).
- Exposes GRI to `GameReplicationInfo.Actor.PreBeginPlay`, which includes the `Level.Game.BaseMutator.CheckRelevance(self)` guard.
- `Level.Game = none`, `BaseMutator = none`.
- Indirection: `GameInfo.PreBeginPlay` spawns GRI via following members: `StartTimer`, `SetGameSpeed`, but NOT `Level.Game`/`BaseMutator`.

### Layer 2: Mutator Chain Construction

- InitGame path calls `AddMutator(mutClass)`.
- `AddMutator` performs `Spawn` of mutator actors (via `__NFUN_278__`).
- Those mutator actors inherit `Actor.PreBeginPlay` too; but `AddMutator` spawns them DURING `InitGame`, after `Level.Game` is assigned but before the check will see them.
- Mutator creation does NOT access `BaseMutator` except for linking (mut link only).
- Mutator guard runs later (in their own Spawns) with `BaseMutator` external chain already set, making them safe.

### Layer 3: Player Controller Path

- `GameInfo.Login` spawns PlayerController.
- Preconditions: `Level.Game != none`, `BaseMutator != none` (by InitGame completion).
- Condition in `Login`: `BaseMutator.ModifyLogin(Portal, Options)` reads BaseMutator.
- Side-effect: `NewPlayer.GameReplicationInfo = GameReplicationInfo` — GRI already assigned from Layer 1.
- Post-spawn: `PlayerController.PostBeginPlay` spawns PRI via `Spawn(PlayerReplicationInfoClass)`.

### Layer 4: PRI Path

- Already described above.
- Preconditions: same as PlayerController.
- Guarantee: InitGame completion ensures `Level.Game` and `BaseMutator` are safe for any actor guarded by Actor.

### Layer 5: Pawn Path

- `RestartPlayer` -> `Spawn(DefaultPawnClass)` -> `AddDefaultInventory(GRI, PlayerReplicationInfo)`.
- Preconditions: InitGame complete, `BaseMutator` known.
- Requirement: Weapon class resolution by `BaseMutator.GetDefaultWeapon`. (Default by engine if not found.)

## Dependency Edges (direct class references)

- `GameInfo` → `GameInfo.PreBeginPlay.Spawn(GameReplicationInfoClass)`
- `GameInfo` → `GameInfo.InitGame` → `AddMutator`
- `AddMutator` → `Spawn(MutatorClass)`
- `AddMutator` → `BaseMutator` (mutation)
- `GameInfo.Login` → `Spawn(PlayerControllerClass)`
- `GameInfo.Login` → `NewPlayer.GameReplicationInfo = GameReplicationInfo`
- `GameInfo.Login` → `BaseMutator.ModifyLogin`
- `PlayerController` → `PlayerController.PostBeginPlay -> Spawn(PlayerReplicationInfoClass)`
- `PlayerController` → `InitPlayerReplicationInfo`
- `GameInfo.RestartPlayer` → `Spawn(DefaultPawnClass)`
- `GameInfo.RestartPlayer` → `AddDefaultInventory(GRI, PRI)`
- `AddDefaultInventory` → `BaseMutator.GetDefaultWeapon`

## Class-Graph Representation

```
GameInfo (1164, Engine, parent: Info)
├── Info
│   └── Actor
│       ├── Pawn
│       └── Controller
│           └── PlayerController
└── GameInfo.PreBeginPlay.Spawn(GameReplicationInfoClass)       (GRI)
    └── GameReplicationInfo (1308, Engine, parent: ReplicationInfo.Image0)
        ├── ReplicationInfo (pool builder)
        └── PRI
            └── PRI

Engine.GameInfo.InitGame
    └── AddMutator(mutname)
        └── Spawn(MutatorClass)
            └── Mutator inherit Actor.PreBeginPlay (Guard path)

GameInfo.Login
    └── Spawn(PlayerControllerClass)
        └── PlayerController inherits Actor → PostBeginPlay
            └── Spawn(PRI)
                └── PRI inherits Actor

GameInfo.RestartPlayer
    ├── Spawn(DefaultPawnClass)
    │   └── Pawn inherits Actor
    └── AddDefaultInventory
        └── BaseMutator.GetDefaultWeapon
```

## Evidence Grade

- `DEPENDENCY_CONFIRMED` — Direct class-to-call dependency edges verified in source.
- `INHERITANCE_GRAPH_COMPILED` — Class hierarchy constructed from DB and decompiled functions.
- `TIMING_ORDER_DETERMINED` — Spawn ordering relative to gameplay sets established via source-logic.

## References

- `postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc` (line 13).
- `postal2__Engine__892b95e71d76/GameInfo/AddMutator.uc` (line 38).
- `postal2__Engine__892b95e71d76/GameInfo/Login.uc` (spawn call, line 68; ModifyLogin call, line 26).
- `postal2__Engine__892b95e71d76/Controller/PostBeginPlay.uc` (PRI spawn, line 15).
- `postal2__Engine__892b95e71d76/GameInfo/RestartPlayer.uc` (Pawn spawn, line 42; AddDefaultInventory call, line 64).
- Database `postal2_reverse.sqlite3` (classes table).
</content>