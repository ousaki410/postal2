# MUTATOR READINESS MATRIX

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Source:** `postal2__Engine__892b95e71d76/GameInfo/AddMutator.uc` + `GameInfo.InitGame` (V5100_DIRECT) + prior phase analysis (TIMING_OBSERVED_DIRECT)

**Purpose:** Establish when BaseMutator chain becomes ready in relation to GRI/PRI creation.

## AddMutator Interface (engine)

From `postal2__Engine__892b95e71d76/GameInfo/AddMutator.uc`:

```uc
function AddMutator()
{
    local string mutname;

    mutClass = Class<Mutator>(DynamicLoadObject(mutname, Class'Core.Class'));
    // End:0x28
    if(__NFUN_114__(mutClass, none))
    {
        return;
    }
    // End:0x9A
    if(__NFUN_130__(__NFUN_123__(mutClass.default.GroupName, ""), __NFUN_119__(BaseMutator, none)))
    {
        mut = BaseMutator;

        // End:0x9A [Loop If]
        if(__NFUN_119__(mut, none))
        {
            // End:0x83
            if(__NFUN_122__(mut.GroupName, mutClass.default.GroupName))
            {
                return;
            }
            mut = mut.NextMutator;
            // [Loop Continue]
            goto J0x55;
        }
    }
    mut = __NFUN_278__(mutClass);  // SPAWN mutator via Spawn
    // End:0xB5
    if(__NFUN_114__(mut, none))
    {
        return;
    }
    mut.bUserAdded = bUserAdded;
    // End:0xE4
    if(__NFUN_114__(BaseMutator, none))
    {
        BaseMutator = mut;     // set base of chain
    }
    else
    {
        BaseMutator.AddMutator(mut);   // add to chain
    }
    return;
}
```

Key actions:
1. Load mutator class via `DynamicLoadObject`.
2. Spawn mutator via `__NFUN_278__(mutClass)` = `Spawn(mut)`.
3. Link into `BaseMutator` chain (acts as root or append).
4. Spawn is native `SpawnActor` call → mutator Actor is created with full Actor lifecycle.

## BaseMutator Chain Construction Timeline

From InitGame bodies:

### Generic InitGame signature

```uc
event InitGame()
    local string Options;
    local string Error;
    ...
    // Mutator chain setup:
    default mutator(s)
    default mutator(s) from URL Options (if present)
    // Latecomer early returns
```

### P2GameInfoSingle.InitGame (observed body in closure summary)

```uc
event InitGame()
{
    super(GameInfo).InitGame(Options, Error);
    // Slotted mode and P2GameMod behavior not inspected here.
    // All AddMutator(s) called below.
    AddMutator(MutatorClass);                // line 24 (default mutator)
    ...
    AddMutator(LeftOpt, true);               // line 115 (per-URL Mutator)
}
```

- `AddMutator` is called DURING InitGame but AFTER `GameInfo.PreBeginPlay` (where GRI is spawned).
- `AddMutator` bodies set `BaseMutator` and build the chain.

### BaseMutator variable handling

From AddMutator lines 46-52:

```uc
if(__NFUN_114__(BaseMutator, none))
{
    BaseMutator = mut;     // set as new root
}
else
{
    BaseMutator.AddMutator(mut);   // link into chain
}
```

Thus:
- After first `AddMutator` in InitGame: `BaseMutator` != none.
- After subsequent `AddMutator`: chain built incrementally.
- After InitGame completes: `BaseMutator` points to first (top) chain node, and all subsequent nodes are reachable via `NextMutator`.

## Mutator Readiness Timeline (relative to key actors)

| Timeline event | BaseMutator value | GameReplicationInfo created? | Level.Game assigned? | Access to BaseMutator safe? |
|---|---|---|---|---|
| GameInfo.SpawnActor (Level spawn) | none (before InitGame) | NO | NO | NOT RELEVANT (GRI not yet) |
| GameInfo.PreBeginPlay → GRI spawn | none (before BaseMutator chain built) | YES (GRI spawned into GameInfo.GameReplicationInfo) | NO | GRI's inherited Actor.PreBeginPlay reads `Level.Game.BaseMutator` when BaseMutator still none |
| Feature mutator AddMutator invocation (first) | none → mutated | YES | NO (yet) | Mutator created via Spawn; no external reading of BaseMutator during spawn |
| AddMutator line 46-49 (first) | mutated → != none | YES | NO (yet) | BaseMutator now != none; accessible from this point onward |
| Remaining AddMutator calls | chain built, != none | YES | NO (yet) | BaseMutator fully set |
| GameInfo.InitGame completes | chain built, != none | YES | NO (Level.Game yet assigned) | BaseMutator ready |
| Level.Game assignment (0x81dd156) | chain built, != none | YES | mutated | BaseMutator still != none |
| PlayerController spawn (Login) | chain built, != none | YES (assigned to controller) | mutated | BaseMutator readable/modifies safe |
| GameInfo.Login.ModifyLogin (line 26) | chain built, != none | YES | mutated | BaseMutator accessible; safe |
| PRI spawn (Controller.PostBeginPlay) | chain built, != none | YES | mutated | BaseMutator accessible; safe |
| PlayerController.Possess (or temporary clone) | chain built, != none | YES | mutated | BaseMutator accessible; safe |
| GameInfo.RestartPlayer | chain built, != none | YES | mutated | BaseMutator accessible; safe |
| GRI.PostNetBeginPlay (PRI registration) | chain built, != none | YES | mutated | BaseMutator accessible; safe |

Thus, `BaseMutator` is ready BEFORE any code that reads it in player-creation paths (Login/RestartPlayer). The only blocked access window is GRI's `Actor.PreBeginPlay`.

## Mutator Lifecycle vs Actor Guard Exposure

| Actor | Spawn timing | InitGame executed? | BaseMutator ready? | Actor.PreBeginPlay guard reachable? | Guard exposure risk? |
|---|---|---|---|---|---|
| GameInfo | Spawn in LoadMap (ULevel::SpawnActor) | NO | NO (after InitGame) | No (PreBeginPlay override, no super) | Not exposed |
| GRI | Spawn in GameInfo.PreBeginPlay (via Spawn) | NO | NO (before chain built) | Yes (inherited Actor.PreBeginPlay) | Exposed (none→none) |
| Mutator(s) | Spawned in AddMutator during InitGame | DURING InitGame | DURING chain building (mutations) | Yes (if spawned before GRI's InitGame notification) | Guard run accessed after BaseMutator set (safe) |
| PlayerController | Spawned in Login during player auth | YES (InitGame done) | YES | Yes (inherited Actor.PreBeginPlay) | Safe (BaseMutator ready) |
| PRI | Spawned in PostBeginPlay (Login path) | YES (InitGame done) | YES | Yes (inherited Actor.PreBeginPlay) | Safe |
| Pawn | Spawned in RestartPlayer (PostLogin) | YES (InitGame done) | YES | Yes (inherited Actor.PreBeginPlay) | Safe |

## Dependency Edge: AddMutator → BaseMutator → later pipelines

- **AddMutator→BaseMutator**: `BaseMutator` mutated to mut instance OR `mut.NextMutator.link` during chainer—`BaseMutator` chain ready after `AddMutator` calls complete.
- **BaseMutator→Login.ModifyLogin**: `Login` calls `BaseMutator.ModifyLogin(Portal, Options)` — requires `BaseMutator != none` → InitGame before Login.
- **BaseMutator→RestartPlayer.PlayerChangedClass**: `RestartPlayer` line distinguishes previous class mismatch; calls `BaseMutator.PlayerChangedClass(aPlayer)` — base mutator known.
- **BaseMutator→RestartPlayer.AddDefaultInventory**: inherits `GameInfo.RestartPlayer` call to `AddDefaultInventory`; `AddDefaultInventory` stub sets weapon class via `BaseMutator.GetDefaultWeapon` — base mutator known if needed.

## Mutator Early Access Window

During InitGame, the mutator chain is built incrementally. If a map author spawns actor in PreBeginPlay BEFORE InitGame announces this chain's readiness, the actor's guard will search `Level.Game.BaseMutator`. However, InitGame is prelude to actor spawning; subsequent actor spawns rely on initialization to be complete.

## Evidence Grade

- `TIMING_OBSERVED_DIRECT` — AddMutator spawn call line observed in source.
- `ASSET_SCOPE_CAN_VETO_RELEVANCE` — Spawn target is mutator class.
- `GUARD_EXPOSURE_DETERMINED` — GRI's inherited Actor guard runs while BBaseMutator chain incomplete.

## References

- `postal2__Engine__892b95e71d76/GameInfo/AddMutator.uc` — AddMutator spawn chain.
- `postal2__Engine__892b95e71d76/GameInfo/InitGame.uc` (already used in prior phases).
- Prior phase transaction trace closures (LoadMap → Level.SpawnActor → GameInfo.SpawnActor → GRI spawn → AddMutator → BaseMutator set).
- Closure summary timing matrix for `BaseMutator` readiness.
</content>