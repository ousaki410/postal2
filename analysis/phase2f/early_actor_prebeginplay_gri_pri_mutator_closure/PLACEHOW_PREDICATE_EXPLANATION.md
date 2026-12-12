# SEQUENCE OF LOCATIONS GUIDE: PREBEGINPLAY TO LAND

POSTAL 2 v5100 — (Early Actor PreBeginPlay GRI/PRI/Mutator Closure — pre-GameMode transition of Init(GameMode) by state)

## Overview

Pre-GameMode PreBeginPlay / Mini-GamePostBegin across various engine stages in POSTAL 2 v5100 centralization explores patterns regarding **WHAT** gets initialized first: dynamic spawn objects (GRI, Mutators) vs static mapping actors. This module focuses on the state transition `InitGame` (initMode). This guide is a STRONG evidence reference — this section does NOT involve cross-referencing NATIVE machine code bytes (no compiled J9 evidence, no DISRUPTION). Instead, we list a sequence of calls discovered and their revealed impact on `Level.Game` and `BaseMutator`.

## Why This Matters

The question at hand:

> **Is there a race condition between GRI initialization in GameInfo.PreBeginPlay and Level.Game assignment, and how does this affect BaseMutator readiness for actors that inherit from Actor?**

Important context:
- GRI inherits from Actor; therefore GRI inherits Actor.PreBeginPlay (guard expression).
- GameInfo.PreBeginPlay spawns GRI via `Spawn(GameReplicationInfoClass)`.
- GRI's PreBeginPlay runs BEFORE InitGame (mutator chain built) and before Level.Game is assigned (pre-assigned state unknown).
- Some actors are spawned BEFORE InitGame, and some actors spawn AFTER InitGame.

Distinguishing calls helps understand whether Guard scenarios exist where `Level.Game` or `BaseMutator` are not yet assigned.

## Results

Proximal timelines reveal a short isolate interactive timeline pattern:

- GameInfo's Stage 1: GameInfo.SpawnActor success event triggers **GameInfo.PreBeginPlay**, which spawns GRI via `Spawn(GameReplicationInfoClass, ...)`. While this proceeding, `Level.Game` is not yet assigned (See Tuple: `Level.Game` assignment at 0x81dd156, which occurs after `InitGame` call site.
- GameInfo's Stage 2: After `Level.Game` assignment, game begins `InitGame` (0x81db8aa). InitGame calls `AddMutator` functions to establish the mutator chain. The first `AddMutator` call sets `BaseMutator` to the first spawned mutator (mut link), marking a transition. Subsequent calls extend the chain.

We observe that **GRI's PreBeginPlay runs (and thus spawns GRI Spawning's spawn events) BEFORE `BaseMutator` is set**, which is the race we investigate. This is the crucial Phase 1 Template.

Now we must align this with actors lev. **PreBeginPlay calls on non-init-actors are subject to the same race conditions: map actors that spawn before InitGame will see `BaseMutator` as None.**

## Replay Caveat

No direct reference to options or target URL is examined here. The sequential arrangement above defines the common pattern for InitDoes_setup as defaulted. The Guard in Actor.PreBeginPlay identifies the race as a ``bGameRelevant`` coupling check (guard expression referencing `Level.Game.BaseMutator.CheckRelevance(self)`).

## References

- `postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc` (GRI creation line).
- `postal2__Engine__892b95e71d76/GameInfo/Login.uc` (Spawn calls); `GameInfo.RestartPlayer.uc` (restart flows).
- Context from closure summary (timing tables and obligations).
</content>