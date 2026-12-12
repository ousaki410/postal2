# NULL RECEIVER SCENARIOS FOR ACTOR.PREBEGINPLAY GUARD

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Purpose:** Enumerate all observed and potential `Level.Game.BaseMutator.CheckRelevance(self)` null-receiver scenarios, including generic UnrealScript assumptions, with evidence status.

## Guard Expression (Source)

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

**Constraint:** The guard expression contains `Level.Game.BaseMutator.CheckRelevance(self)` (requires two dereferences: `Level.Game != none` AND `BaseMutator != none`; then invokes `CheckRelevance` method on such BaseMutator). The visible UnrealScript does NOT show independent guards before the deref.

## Scenarios by Actor

### 1. GRI (GameReplicationInfo) — Primary Reporting Case

**Timing context:**
- Spawned in GameInfo.PreBeginPlay (line 13).
- `GameInfo.PreBeginPlay` executes `Spawn(GameReplicationInfoClass)` using `Spawn` (native `SpawnActor`).
- Before Spawning InitGame has already been reached; so InitGame includes AddMutator actions, but GRI's GRI.Entity.Ex_actor is spawned during PreBeginPlay and runs Actor guard before InitGame completion.

**Null scenario:**
- `Level.Game` = mutated (not None; due to init phases).
- `BaseMutator` = none (by timeline, InitGame modifies BaseMutator via AddMutator chain, but GRI spawn occurs before that chain is complete; first AddMutator sets BaseMutator to first spawned mutator).
- Therefore: deref reaches: `Level.Game.BaseMutator` → `BaseMutator` is None → call on None receiver.

**Evidence status:**
- Guard expression reaches extension of this actor inherits Actor.PreBeginPlay (via inheritance chain `GameReplicationInfo → ReplicationInfo → Info → Actor`).
- Timing evidence: GRI spawns in PreBeginPlay before InitGame's `AddMutator`s (based on prior phase timeline).
- Null receiver semantics: `NULL_RECEIVER_SEMANTICS_UNRESOLVED` — cannot prove from decompiler or bytecode that engine gracefully handles `none` receiver; runtime behavior not familiar.

**Conclusion:**
- Scenario: EXPOSURE — GRI's inherited Actor guard can receive null BaseMutator while running under GameInfo before InitGame's AddMutator chaining sets `BaseMutator` to non-None.
- No safety guard observed; exposure path may exist if evaluation reaches the subexpression.

---

### 2. Map author actors — Subset of actors spawned before InitGame

**Timing context:**
- Actors spawned `Level.SpawnActor` during prelude (e.g. decorations, triggers placed by map editor).
- Some of these actors may have no override of PreBeginPlay; they inherit Actor.PreBeginPlay.
- The LoadMap fallback loop (`0x81dc34f`) runs when `Level.Game == NULL` (GameInfo will be None or Spawned) and subsets actors in `bScriptInitialized == false`.
- This loop includes callbacks: PreBeginPlay, BeginPlay, PostBeginPlay, BroadcastLocalized, SetInitialState.

**Null scenario:**
- `Level.Game == None` (no GameInfo object at all).
- Standard PreBeginPlay of map actor executes `Level.Game.BaseMutator.CheckRelevance(self)`.

**Evidence status:**
- Binary evidence: fallback loop code sandbox outlines that State: `PreBeginPlay`, `BeginPlay`, `PostBeginPlay`, `BroadcastLocalized` are used (names not path-confined; but fabled to check `bScriptInitialized`).
- Static induced scenario — Run time may or may not happen; LoadMap may succeed before Spawn init, and `bScriptInitialized` prevents repeated init.
- Null receiver semantics: `NULL_RECEIVER_SEMANTICS_UNRESOLVED`.

**Conclusion:**
- Scenario: POTENTIAL EXPOSURE — map actor on fallback runs their guard when Level.Game/ BaseMutator may be None.
- Guard path depends on inspection task; may or may not be invoked for any spawned in early window.

---

### 3. P2GameInfo and subclasses — Direct guard isolation

**Observation:**
- P2GameInfo and its valid subclasses (P2GameInfoSingle, P2TeamGameInfo, TWPGameInfo) override `PreBeginPlay` AND DO NOT call any super to Actor.PreBeginPlay.
- Their bodies spawn only GRI and do NOT read `Level.Game` or `BaseMutator`; they rely on `GameInfo.GameReplicationInfo` for initialization.

**Null scenario:**
- Not applicable.

**Evidence status:**
- No Actor guard reachability; source shows an explicit full override — blocking.

**Conclusion:**
- Scenario: NOT EXPOSED — these GameInfo-derived classes do not inherit Actor.PreBeginPlay; they are safe from the guard.

---

### 4. PlayerController, PRI, Pawn — Safety due to timing

**Timing:**
- PlayerController is spawned AFTER GameInfo.Spawn and Login path; PRI spawns in Controller.PostBeginPlay (after Login); Pawn spawns in RestartPlayer (also after Login).
- In all three, `InitGame` completes before they are spawned.

**Null scenario:**
- The guard subexpression `Level.Game.BaseMutator.CheckRelevance(self)` may execute; however:
  - `Level.Game` is assigned (by GameInfo assign).
  - `BaseMutator` is set (via AddMutator in InitGame).
  - Thus receiver is never None.

**Evidence status:**
- AddMutator occurs in InitGame before Login → ensures BaseMutator exists before Player flow.
- Null receiver semantics: `NULL_RECEIVER_SEMANTIC_SAFETY_CONFIRMED` (they cannot call CheckRelevance on a None BaseMutator because BaseMutator is ready).
- Guard may be executed, but with a valid receiver (wrapped check).

**Conclusion:**
- Scenario: SAFE — too late for null receiver; BaseMutator is guaranteed not None when their PreBeginPlay runs.

---

### 5. Mutators (middleware actors) — Built during InitGame

**Context:**
- Mutator subtype of Actor with their own PreBeginPlay (if they override).
- Spawned in `GameInfo.AddMutator` paths; base mutators can be initialized during InitGame.

**Null scenario:**
- If a mutator spawns ANY OTHER Actor (e.g. `Spawn(Type)` inside its PreBeginPlay), that spawned actor may benefit from `BaseMutator` created during InitGame.

**Due to spawn order within InitGame:**
- AddMutator spawns are sequentially called.
- We can identify that mutator Spawns may be accompanied by `BaseMutator` still being set (first AddMutator spawns first actor; subsequent spawns see chain built).
- Generally safe.

## Null Receiver Semantics Summary

| Actor | Level.Game at guard? | BaseMutator at guard? | Guard reachable? | Null receiver likely? | Safety? |
|---|---|---|---|---|---|
| GRI | mutated | none | YES | YES (possible) | UNRESOLVED (semantics unknown) |
| Map actors (fallback) | none | none | MAYBE | YES | UNRESOLVED |
| P2GameInfo / subclasses | mutated | mutated | NO | N/A | SAFE (override blocks) |
| PlayerController | mutated | mutated | YES | No | SAFE (base ready) |
| PRI | mutated | mutated | YES | No | SAFE |
| Pawn | mutated | mutated | YES | No | SAFE |
| Mutators | mutated | mutated | YES (if they chain) | No | SAFE (call foundation) |

## Evidence Level Mapping

- **Direct static evidence:** GRI guard location in Actor over PreBeginPlay; source calls `__NFUN_129(Level.Game.BaseMutator.CheckRelevance(self))`. No independent guard.
- **Null-receiver semantics:** `NULL_RECEIVER_SEMANTICS_UNRESOLVED` — cannot ship compile-time reality from static source.
- **Exposure confirmation:** `EXPOSURE_DETECTED` for GRI (and potential fallback-case map actors) where timing shows No-BaseMutator.

## References

- Actor.PreBeginPlay source.
- `postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc` (GRI creation line).
- InitGame overview (prior phase).
- Binary fallback loop (LoadMap >= 0x81dc34f).
</content>