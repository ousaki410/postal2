# INVESTIGATIVE RESOLUTION MAPPING

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Purpose:** Map the investigative threads initiated in prior phases into closure-level findings and identify outstanding questions.

## Investigation A — Actor.PreBeginPlay Guard and Null Semantics

**Initial question:**
> Is `Level.Game.BaseMutator.CheckRelevance(self)` protected by a guard, and if not, what are the null-receiver semantics?

**Findings:**
- Guard expression: `__NFUN_130__(... , __NFUN_129__(Level.Game.BaseMutator.CheckRelevance(self))))` in Actor.PreBeginPlay.
- Visible UnrealScript does NOT show independent `Level.Game != none` or `BaseMutator != none` guard.
- Short-circuit operator structure not reliably reconstructable from decompiled source; operator identity speculation omitted.
- GRI inherits Actor → its PreBeginPlay runs via inherited Actor guard.
- GRI runs Actor.PreBeginPlay DURING GameInfo.PreBeginPlay, which runs BEFORE `Level.Game` assignment (0x81dd156) and BEFORE `BaseMutator` set (via InitGame → AddMutator).
- Therefore, GRI's guard can reach `Level.Game.BaseMutator` while `BaseMutator` is expected to be `none`.

**Status:**
- Exposed path confirmed: GRI's inherited Actor guard can reach BaseMutator before it is set.
- Null-receiver semantics: `NULL_RECEIVER_SEMANTICS_UNRESOLVED` — static evidence insufficient.
- Guard semantics (whether short-circuit prevents reaching the deref) not determinable from decompiled source alone.

---

## Investigation B — GameInfo and GRI Creation Lifecycle Reconciliation

**Initial question:**
> Does GameInfo.GRI creation race with Level.Game and/or BaseMutator readiness, and is this safe?

**Findings:**
- GRI creation occurs in GameInfo.PreBeginPlay line: `GameReplicationInfo = Spawn(GameReplicationInfoClass)`.
- `Spawn` native `ULevel::SpawnActor` — full Actor lifecycle triggered.
- GRI inherits Actor → its inherited Actor.PreBeginPlay runs during this step.
- GameInfo.PreBeginPlay runs BEFORE `Level.Game` assignment (binary offset evidence: assign at 0x81dd156; InitGame at 0x81db8aa; PreBeginPlay within this path but before those call sites).
- BaseMutator set in InitGame via AddMutator chain (after PostBeginPlay of GRI).
- Therefore, GRI's Actor.PreBeginPlay guard runs with `Level.Game` = mutated (not None) BUT BaseMutator = none (still building).

**Status:**
- Race path confirmed (GRI → Spawn → Actor guard → BaseMutator none).
- Will the guard reach the deref depends on unresolved short-circuit semantics (null receiver semantics).

---

## Investigation C — PlayerReplicationInfo Creation and Assignment

**Initial question:**
> When is PRI created, and is it subject to the same BaseMutator guard?

**Findings:**
- PRI spawned in Controller.PostBeginPlay via: `PlayerReplicationInfo = Spawn(PlayerReplicationInfoClass, self, ...)`
- Spawn occurs during PlayerController's PostBeginPlay, which runs during (or after) GameInfo.Login.
- Login calls `BaseMutator.ModifyLogin` (requires BaseMutator ready).
- InitGame completes before Login; BaseMutator set via AddMutator.
- Therefore, PRI run Actor.PreBeginPlay with BaseMutator ready — not exposed.

**Status:**
- PRI creation safe: no guard exposure; BaseMutator ready when PRI Actor guard runs.

---

## Investigation D — Mutator Initialization and Actor Relevance Guard

**Initial question:**
> When is BaseMutator ready, and what actors can see a ready BaseMutator?

**Findings:**
- `GameInfo.AddMutator` spawns mutator actors via `Spawn(mutClass)`.
- AddMutator calls are made DURING InitGame—after GameInfo.PreBeginPlay and before (or during) GRI cycle.
- First AddMutator sets `BaseMutator` = first spawned mutator; subsequent calls extend chain.
- Mutator actors inherit Actor.PreBeginPlay but spawn DURING InitGame, after BaseMutator chain started (and thus BaseMutator not None).
- Therefore, mutator spawn guard sees BaseMutator ready.

**Status:**
- BaseMutator ready after first AddMutator call; actors spawned after InitGame (PlayerController, PRI, Pawn) safe.
- GRI spawned before InitGame, not safe.

---

## Investigation E — PlayerController Login, PostLogin and PRI Integration

**Initial question:**
> Does Login call BaseMutator, and does PRI integrate before or after Login?

**Findings:**
- GameInfo.Login line 26: `BaseMutator.ModifyLogin(Portal, Options)` — reads BaseMutator (requires InitGame).
- PlayerController spawned in Login (line 68).
- PRI spawned in Controller.PostBeginPlay (player login side).
- GRI assigned to controller in Login (line 77), before PRI spawn.
- PostLogin reads PRI (via `GameStats.ConnectEvent(NewPlayer.PlayerReplicationInfo)`).
- PRI registration into GRI.PRIArray happens in GRI.PostNetBeginPlay.

**Status:**
- BaseMutator reads in Login, prior to PRI creation, ordering correct.
- PRI integration complete before or during PostLogin.

---

## Investigation F — Pawn Creation, RestartPlayer and Possession Dependencies

**Initial question:**
> Does RestartPlayer call BaseMutator, and what dependencies does it have?

**Findings:**
- GameInfo.RestartPlayer line 37: `BaseMutator.PlayerChangedClass(aPlayer)` — reads BaseMutator.
- GameInfo.RestartPlayer line 64: `AddDefaultInventory(aPlayer.Pawn)` — may call `BaseMutator.GetDefaultWeapon`.
- Pawn creation (lines 42, 48) uses `Spawn(...)` with start point location/rotation.
- BaseMutator is set after InitGame, before RestartPlayer.
- PRI exists (assigned from controller at Login).
- GRI assigned to controller (prior initialization).

**Status:**
- All dependencies satisfied: PRI existed; BaseMutator ready; GRI referenced for additional effects.
- No Pawn's guard accesses BaseMutator (checks are handled in base mutators, not actor PreBeginPlay).

---

## Investigation G — TWPGameInfo Explicit Super Chain

**Initial question:**
> What is the meaning of `TWPGameInfo.InitGame`'s explicit ancestor super analysis?

**Findings:**
- TWPGameInfo.class cancellation: `TWPGameInfo extends AWPGameInfo` (DB).
- No AWPGameInfo.InitGame override; inherits GameInfo.InitGame.
- TWPGameInfo.InitGame explicitly calls `super(P2GameInfoSingle).InitGame` — target is an ancestor, not the immediate parent.
- Explicit ancestor super dispatch confirmed at source level.

**Status:**
- `EXPLICIT_ANCESTOR_SUPER_DISPATCH_CONFIRMED` at source.
- Bytecode-level injection confirmation not available — `DECOMPILER_REPRESENTATION_AMBIGUOUS` report.
- No meaningful code bypassed (AWPGameInfo lacks InitGame body).

---

## Investigation H — Previous Validation Count Reconciliation

**Initial question:**
> Does any misreport of validation counts exist in the previous report, and what is the true count?

**Findings:**
- CSV in prior phase (`gameinfo_init_dependency_startup_integration/12_validation_checks.csv`):
  - Headers: 1 (row).
  - Data rows: 38.
  - PASS: 32.
  - FAIL: 0.
  - SKIP: 6.
- Previous report narrative claimed: Total 38 / PASS 34 / FAIL 0 / SKIP 4.
- Discrepancy: PASS count too high by 2; SKIP count too low by 2.
- Root cause: arithmetic error in narrative; CSV is internally consistent.

**Status:**
- True count: 32 PASS / 6 SKIP (remainder 0 FAIL).
- No modification to CSV (read-only).
- Report fixed in closure section.

---

## Investigation I — Level-Wide Fallback and Startup Scenarios

**Initial question:**
> Is there a fallback loop that revisits PreBeginPlay on actors when GameInfo is missing, and thus exposes actors to BaseMutator=None?

**Findings:**
- Fallback loop (`0x81dc34f`, LoadMap) only activates when `Level.Game == NULL`.
- Actors filtered: `bScriptInitialized == false`.
- Callbacks collectively include PreBeginPlay among others.
- In fallback scenario, map actors inherit Actor and will run its guard (if they have no local PreBeginPlay override).
- Here, `Level.Game` is None (no GameInfo), BaseMutator none — exact same null-receiver exposure as GRI case.

**Status:**
- Fallback scenario exists; exposed to same risk if guard executed.

---

## Outstanding Questions (Not Resolved)

1. **Null-receiver semantics** — `NULL_RECEIVER_SEMANTICS_UNRESOLVED`: cannot prove whether engine crashes or returns false gracefully when receiving `CheckRelevance(self)` on None receiver, from static evidence.
2. **Guard short-circuit evaluation** — whether short-circuit in the guard expression prevents `CheckRelevance` execution when `bGameRelevant` is False or when conditions before `BaseMutator` check are False — cannot reconstruct operator identity from decompiled source.
3. **bGameRelevant default value** — property_defaults table empty; no defaultproperties block parsed in extraction; GRI's `bGameRelevant` default unknown.
4. **Bytecode-level confirmation** — TWPGameInfo explicit Super dispatch confirmed at source; bytecode-level precise injection not confirmed; marked `DECOMPILER_REPRESENTATION_AMBIGUOUS`.
5. **Client-side PRI vs server-side PRI** — PRI creation site is confirmed (Controller.PostBeginPlay), but client-side replicated PRI logic not distinguished.

---

## Integration Summary

- Early initialization window is clear: GRI and map actors spawned before InitGame run Actor.PreBeginPlay with BaseMutator=None.
- Post-InitGame actors (PlayerController, PRI, Pawn) are safe.
- BaseMutator chain construction is in InitGame order and makes Post-InitGame actors safe.
- Null-receiver semantics and short-circuit evaluation are unresolved — safety at runtime cannot be confirmed without runtime testing or native code inspection.
- Explicit ancestor Super in TWPGameInfo is source-level confirmed; bytecode-level injection not known.

---

## Pending Tasks

- Batch 09: Not started.
- Phase 3: Not authorized.
- Background tasks: 733 pending Phase 2D identities not acted upon due to permission scope.
</content>