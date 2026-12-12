# ACTOR.PREBEGINPLAY GUARD EXPOSURE SCENARIOS

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Source:** `postal2__Engine__892b95e71d76/Actor/PreBeginPlay.uc` (V5100_DIRECT) + `game/POSTAL 2/System/postal2-bin` offsets (TIMING_OBSERVED_DIRECT)

**Purpose:** Analyze which actors encounter the `Level.Game.BaseMutator.CheckRelevance(self)` guard under what conditions, and match to readiness timelines.

## Actual Guard Expression (source side)

From `postal2__Engine__892b95e71d76/Actor/PreBeginPlay.uc`:

```uc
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

Guard expression summary:
- Quoted: `__NFUN_130__(__NFUN_130__(__NFUN_129__(bGameRelevant), __NFUN_155__(int(Level.NetMode), int(NM_Client))), __NFUN_129__(Level.Game.BaseMutator.CheckRelevance(self)))`
- (Operator identity speculation ignored due to decompiler ambiguity; only structure visible.)

Constraint facts:
- Sub-expression: `Level.Game.BaseMutator.CheckRelevance(self)` (requires `Level.Game != none` AND `BaseMutator != none`).
- Visible source does NOT show explicit `Level.Game != none` or `BaseMutator != none` guard prior to dereference.

## Exposed Actors (Guard reachable)

### Confirmed Exposed

| Actor | Spawn Call Site | Exec Actor.PreBeginPlay? | Level.Game ready? | BaseMutator ready? | Exposure scenario |
|---|---|---|---|---|---|
| GRI | `GameInfo.PreBeginPlay` → `Spawn` | Yes (inherited from Actor) | NO (pre-assigned) | NO (pre-chain built) | BOTH undeferenced BOTH; `Level.Game` = none AND `BaseMutator` = none |
| Map actors (spawned before InitGame) | `Level.SpawnActor` (map start) | Yes (if no override) | MAYBE (depends on spawn timing after Level.Game) | NO (InitGame not yet reached) | BaseMutator still none; could be exposed in `GameInfo`==none fallback loop |

### Not Exposed (countersafe)

| Actor | PreBeginPlay override status | Guard reachable | Reason |
|---|---|---|---|
| GameInfo | Full override, no super | NO | PreBeginPlay runs own spawn, not Actor.PreBeginPlay |
| P2GameInfoSingle (decompiled) | Override inherits `GameInfo` PreBeginPlay chain (no Actor super in spawn path) | NO | Inherits GameInfo, not Actor |
| P2GameInfo (inherit Data) | Inherits GameInfo, no Actor super in spawn path | NO | Same as above |
| DeathMatch (PostGameInfo-inherited) | Inherits GameInfo override, no Actor super in spawn path | NO | Same pattern |
| P2TeamGameInfo | Inherits GameInfo override, no Actor super in spawn path | NO | Same pattern |

Secondary exposure path:
- Fallback loop (`0x81dc34f` in `ULevel::LoadMap`) only hits actors with `bScriptInitialized == false`.
- In this fallback, `Level.Game == NULL` and `BaseMutator == none`.
- If such actor has no `PreBeginPlay` override, its `Actor.PreBeginPlay` runs through fallback callback.

## Guard Exposure Matrix by Actor Lifecycle

| Actor | SpawnSite | SpawnSite runs pre-AssignGameInfo? | BaseMutator ready at spawn? | Actor guards reach? | Explanation |
|---|---|---|---|---|---|
| GRI | GameInfo.PreBeginPlay | YES | NO | YES | GRI inherits Actor.AdePreBeginPlay; guard runs in PreBeginPlay context while both variables undeferenced |
| Mutator | `GameInfo.AddMutator` (called in InitGame) | NO | DURING to Rapid after first AddMutator | YES (inherited) | Mutator spawns AFTER InitGame finishes mutator chain; guard safe |
| PlayerController | `GameInfo.Login` | NO | YES | YES | GameInfo.Set is ready; InitGame done; base mutator known |
| PRI | `Controller.PostBeginPlay` | NO | YES | YES | InitGame done; that base mutator known before actor's PreBeginPlay. No base dependency after PreBeginPlay. |
| Pawn | `GameInfo.RestartPlayer` | NO | YES | YES | InitGame done; base mutator ready; removal safe |

## Exposed vs Protected Call Points

### Exposure (unsafe if guard deref fails)

| CallSite | Guard type | Exposure window |
|---|---|---|
| `GameInfo.PreBeginPlay` → `Spawn` (GRI) | Actor.PreBeginPlay inherited | Pre InitGame; pre Level.Game assign; pre BaseMutator |
| `Level.LoadMap` major loop (`0x81dc34f`) | Actor.PreBeginPlay fallback callback | Fallback only when GameInfo not set |

### Protection (safe to reach guard)

| CallSite | Reason |
|---|---|
| `GameInfo.Login` (modifies base precedence) | Assumes base ready: Login not called until InitGame done; base mutator chain set |
| `GameInfo.RestartPlayer` (moves actor into map) | Assumes base ready: RestartPlayer only called after InitGame; final base ready |
| `Controller.PostBeginPlay` (PRI spawn) | Assumes base ready: InitGame done before player login; base mutator known |

## Null-Receiver Guard Handling Scenarios

### Case A: `Level.Game == none`

- If evaluation reaches `Level.Game.BaseMutator` while `Level.Game` = `none`, evaluation is an unprotected dereference in visible source.
- No independent `Level.Game != none` guard present in actor bodies.
- If short-circuit evaluates nothing else as false/don't care, this may not cause failure.
- If short-circuit evaluates after nominal guard part, this may still be reachable.

### Case B: `Level.Game != none`, `BaseMutator == none`

- If evaluation reaches `CheckRelevance(self)` on a none `BaseMutator`, call is a null-receiver method call.
- No visible contract or documented behavior for such call; speculative behavior unknown.

### Risk Matrix by Actor

| Actor | Level.Game none at guard? | BaseMutator none at guard? | Guard path allowed? Reliability concerns? |
|---|---|---|---|---|
| GRI | YES | YES | POSSIBLE | Debated: aGameRelevant evaluator and short-circuit evaluation unknown; null receiver semantics unresolved; `NULL_RECEIVER_SEMANTICS_UNRESOLVED` |
| Map actors (pre-InitGame) | MAYBE (depends on spawn site relative to GameInfo assignment) | YES | POSSIBLE | Similar to GRI |
| PlayerController | NO | NO | SAFE | Guard runs after InitGame; `BaseMutator` set |
| PRI | NO | NO | SAFE | Same as PlayerController |
| Mutator | MAYBE (depends on InitGame progress) | MAYBE (chain mutations mid-chain) | POTENTIAL UNKNOWN | Mutator spawns during InitGame; partial guard not yet known if catch triggers CheckRelevance |
| TWPGameInfo (PreBeginPlay override) | NO | NO | NOT REACHABLE | GameInfo PreBeginPlay override runs own logic, no Actor super, no guard |

## Global Timing Continuum

| Timeline | Level.Game | BaseMutator | GameReplicationInfo | AddMutator | Ready Set? |
|---|---|---|---|---|---|
| GameInfo.SpawnActor (Level spawn) | none | none | none | none | NOT READY |
| GameInfo.PreBeginPlay → GRI Spawn | none | none | created | none | NOT READY |
| InitGame → Mutator chain built | none | mutated (first AddMutator) | created | mutated (first) | UNSTABLE |
| InitGame complete | mutated | mutated (chain built) | created | mutated (all) | READY |
| Player Controller spawn | mutated | mutated | assigned | mutated | READY |
| PRI spawn | mutated | mutated | assigned | mutated | READY |
| Pawn spawn | mutated | mutated | assigned | mutated | READY |

- Only GRI and map actors spawned (in any path) before InitGame complete have the `Level.Game` and `BaseMutator` exposed guard path.

## Evidence Grade

- `TIMING_OBSERVED_DIRECT` — Guard expression present in Actor.PreBeginPlay source.
- `EXPOSURE_DETERMINED` — Identification of GRI as unique exposed actor to guard without safety guard based on InitGame timing.
- `NULL_RECEIVER_SEMANTICS_UNRESOLVED` — Cannot prove guard failure path; speculative behavior unknown.

## References

- `postal2__Engine__892b95e71d76/Actor/PreBeginPlay.uc` — Guard definition.
- `game/POSTAL 2/System/postal2-bin` — Fallback loop offset `0x81dc34f` (LoadMap disassembly).
- Closure summary timing matrix.
</content>