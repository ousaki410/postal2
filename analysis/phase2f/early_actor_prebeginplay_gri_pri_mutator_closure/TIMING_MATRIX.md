# COMPREHENSIVE STARTUP TIMING MATRIX

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Purpose:** Establish precise ordering between Actor spawning and readiness of `Level.Game` and `BaseMutator`.

## Timeline Overview

```
LoadMap → Level.SpawnActor (GameInfo) → Level.Game = ..., Level.Game = integer
  ├─ 1. GameInfo.PreBeginPlay → Spawns GRI (Actor, Guard window used with both none)
  ├─ 2. InitGame (InitGame body) → AddMutator(mutClass) = spawn mutator actors (Actor inheritance)
  └─ Player/Client flows:
      ├─ Login → Spawn PlayerController (BaseMutator ready)
      │   └─ PlayerController.PostBeginPlay → Spawn PRI (BaseMutator ready)
      └─ RestartPlayer → Spawn Pawn (BaseMutator ready)
       + GRI PostNetBeginPlay → PRI registration into GRI.PRIArray
```

## Detailed Timing by Phase

### Phase A — Level Initialization (LoadMap)

| Phase | Action | Level.Game | BaseMutator | GameReplicationInfo | Guard exposure risk |
|---|---|---|---|---|---|
| A.1 | Level.SpawnActor(GameInfo) | none (pre-gameinfo check) | none | none | Not exposed (GameInfo.PreBeginPlay override, Actor guard not called) |
| A.2 | Event/GameInfo thread of executors (init) | none | none | none | Not exposed |
| A.3 | Level.Game assignment (0x81dd156) | mutated | none | none | Not exposed |
| A.4 | GameInfo.PreBeginPlay start | mutated | none | none | Safety: GRI spawn, but GRI guard runs via inherited Actor.PreBeginPlay after spawn (defined later) |
| A.5 | **GRI Spawn** (Spawn(GameReplicationInfoClass)) | mutated | none | **CREATED** | Guard: GRI inherits Actor → runs guard with **Level.Game = mutated, BaseMutator = none** |
| A.6 | GameInfo.InitGame (InitGame body) | mutated | none (first mutator not yet) | populated | InitGame spawns mutators via AddMutator: |
| A.7 | First AddMutator call (via Line) | mutated | mutated (baseMutator ← first spawned mutator) | populated | Guard safe for spawned mutator (BaseMutator already assigned) |
| A.8 | Additional AddMutator calls (ownership) | mutated | mutated (chain built) | populated | Guard safe for subsequent mutators |
| A.9 | InitGame completes | mutated | mutated (chain built) | populated | BaseMutator = mutated (ready for readers) |

### Phase B — Player Path (Login)

| Phase | Action | Level.Game | BaseMutator | GameReplicationInfo | PRI state | Guard exposure risk |
|---|---|---|---|---|---|---|
| B.1 | AccessControl.PreLogin | mutated | mutated | populated | none | Guard safe (no actor spawn here) |
| B.2 | GameInfo.Login starts | mutated | mutated | populated | none | Guard safe |
| B.3 | PlayerController spawn (Spawn(PlayerControllerClass)) | mutated | mutated | populated | none | Guard safe (PRI after this stage) |
| B.4 | Controller.PostBeginPlay spawns PRI (Spawn(PlayerReplicationInfoClass)) | mutated | mutated | populated | **CREATED** | Guard safe (BaseMutator ready) |
| B.5 | GameInfo.Login assigns GRI to PlayerController (line 77) | mutated | mutated | **ASSIGNED** | exists | Guard safe |
| B.6 | Login conditional returns (full set or delayed) | mutated | mutated | populated | exists | Guard safe |

### Phase C — Post-Login (RestartPlayer)

| Phase | Action | Level.Game | BaseMutator | GameReplicationInfo | PRI state | Guard exposure risk |
|---|---|---|---|---|---|---|
| C.1 | GameInfo.PostLogin (event) | mutated | mutated | populated | exists | Guard safe |
| C.2 | GameInfo.StartMatch (double-pass loop) | mutated | mutated | populated | exists | Guard safe |
| C.3 | PlayerController / Pause call RestartPlayer | mutated | mutated | populated | exists | Guard safe |
| C.4 | GameInfo.RestartPlayer spawns Pawn (Spawn(DefaultPawnClass)) | mutated | mutated | populated | exists | Guard safe |
| C.5 | AddDefaultInventory calls BaseMutator.GetDefaultWeapon | mutated | mutated | populated | exists | Guard safe |
| C.6 | GRI.PostNetBeginPlay discovers PRI via foreach and calls AddPRI | mutated | mutated | populated | **REGISTERED** | Guard safe |

## Guard Exposure Matrix Summary

| Actor/actor set | Spawn location | Spawn ordering | Level.Game | BaseMutator | Actor guard reaches exposed window? |
|---|---|---|---|---|---|
| GameInfo | Level.SpawnActor | 1 (before anything) | mutated (after spawn) | none (later) | Not exposed (PreBeginPlay override, no super to Actor) |
| GRI (GameReplicationInfo) | GameInfo.PreBeginPlay | 2 (during GRI) | mutated (after assignment at 81dd156) | none (before InitGame completes) | YES — inherited Actor guard runs with both pointers potentially none (null receiver semantics unresolved) |
| Mutator(s) | InitGame + AddMutator | 3-4 (during InitGame) | mutated | mutated but not yet for checking? BaseMutator chain built before CheckRelevance calls | Guard runs but safe because BaseMutator ready (SpawnActor lifecycle after mutator chain built) |
| PlayerController | GameInfo.Login | 5 (During login flow) | mutated | mutated | Safe (PRI after this stage) |
| PRI (PlayerReplicationInfo) | Controller.PostBeginPlay | 6 (After login) | mutated | mutated | Safe (PRI's Actor guard not accessed by game; InitPlayerReplicationInfo reads PRI exists after spawn) |
| Pawn | GameInfo.RestartPlayer | 7 (After restart) | mutated | mutated | Safe (Spawn and AddInventory both after BaseMutator ready) |

## Dependency Edges (timeline order confirmed)

- Spawn → GameInfo.PreBeginPlay → GRI spawn → GRI guard (exposed)
- GameInfo.SpawnActor → Level.Game assignment (0x81dd156)
- InitGame → AddMutator → Mutator spawning + chain building
- InitGame → **BaseMutator** tagging (through AddMutator)
- InitGame → BaseMutator.Ready (after all AddMutator calls complete)
- Login → PlayerController spawn → Controller.PostBeginPlay → PRI spawn
- Login → PlayerController.GameReplicationInfo = GRI (GRI already assigned)
- RestartPlayer → Pawn spawn → AddDefaultInventory (BaseMutator.GetDefaultWeapon)
- GRI.PostNetBeginPlay → AddPRI (PRI registration)

## Exposure Highlight (GRI)

- GRI spawn happens DURING GameInfo.PreBeginPlay, which runs BEFORE Level.Game is assigned (offset shows assignment at 81dd156 > InitGame in 81db8aa > PreBeginPlay body).
- When GRI's Actor.PreBeginPlay runs, `Level.Game` points to valid GameInfo instance (`Level.Game != none`), BUT BaseMutator chain isn't fully set (after InitGame).
- So `Level.Game.BaseMutator` has `BaseMutator = none`. If guard expression reaches this dereference, it's a **null receiver** method call whose semantics we cannot prove from static evidence.

## Dependencies acyclic (as far as visible scope)

- Actor spawns are forward-moving:
  - Spawn GRI → InitGame → Mutator spawning → Player flows → Restart flows → GRI.PostNetBeginPlay (composite registration) — no cycles/loops.
- BaseMutator chain is static (native additions).
- No dynamic reconfiguration during the early initialization window under study.

## Key Timing Range

- Early init window enforced by InitGame blocking and RegisterGameStates completion.
  - Start of GRI spawn < InitGame < End of Player flows (by PostLogin).
  - BaseMutator readiness < Player flows initiation.

## Evidence Grade

- `TIMING_OBSERVED_DIRECT` — GRI creation line line in PreBeginPlay + binary offset sequencing.
- `TIMING_ORDER_CONFIRMED` — Spawn ordering and guard reachability mapping.
- `DEPENDENCY_RACE_CHECKED` — Guard exposure confirmed; decompiler ambiguity means precise short-circuit semantics not proven.

## References

- Source bodies:
  - `postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc`
  - `postal2__Engine__892b95e71d76/GameInfo/Login.uc`
  - `postal2__Engine__892b95e71d76/Controller/PostBeginPlay.uc`
  - `postal2__Engine__892b95e71d76/GameInfo/RestartPlayer.uc`
- Binary offsets:
  - `Level.Game` assignment at 0x81dd156
  - InitGame call at 0x81db8aa (CallSite-L2OOT-LTD)
  - LoadMap major loop (fallback) at 0x81dc34f
- DB classes table for GameInfo, GameReplicationInfo, Controller.
</content>