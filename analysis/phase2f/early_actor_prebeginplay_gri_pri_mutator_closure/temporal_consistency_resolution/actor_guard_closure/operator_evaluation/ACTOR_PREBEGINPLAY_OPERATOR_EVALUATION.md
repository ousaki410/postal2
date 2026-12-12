# ACTOR.PREBEGINPLAY OPERATOR AND EVALUATION-ORDER CLOSURE

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Date:** Sat Nov 28 2026
**Target directory:** `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/temporal_consistency_resolution/actor_guard_closure/operator_evaluation/`

## Executive Conclusion

| Question | Answer |
|---|---|
| Explicit `Level.Game != None` guard? | **ABSENT** |
| Effective evaluation protection (short-circuit)? | **PROVEN** — outer `&&` short-circuits |
| BaseMutator expression evaluation for GRI? | **`BASEMUTATOR_EXPRESSION_CONDITIONALLY_EVALUATED`** |
| Outer GameInfo.BaseMutator during nested GRI.PreBeginPlay? | **`PROVEN_NONE`** |
| Native null-receiver semantics? | `NULL_RECEIVER_SEMANTICS_UNRESOLVED` (separate) |

---

## Investigation A — Operator Identity Resolution

### Resolved Operators (via Core package native declarations)

| Macro | Native Index | Core Declaration | Operator Symbol | Operand Types | Evidence |
|---|---|---|---|---|---|
| `__NFUN_129__` | 129 | `Object/Not_PreBool.uc:native(129) static final preoperator !()` | `!` (logical NOT) | `bool` → `bool` | **RESOLVED** — Core package |
| `__NFUN_130__` | 130 | `Object/AndAnd_BoolBool.uc:native(130) static final operator(30) &&()` | `&&` (logical AND, short-circuit) | `bool`, `bool` → `bool` | **RESOLVED** — Core package |
| `__NFUN_155__` | 155 | `Object/NotEqual_IntInt.uc:native(155) static final operator(26) !=()` | `!=` (integer inequality) | `int`, `int` → `bool` | **RESOLVED** — Core package |

**Source locators:**
- `decompiled_functions/postal2__Core__7b466767cc9a/Object/Not_PreBool.uc:1`
- `decompiled_functions/postal2__Core__7b466767cc9a/Object/AndAnd_BoolBool.uc:1`
- `decompiled_functions/postal2__Core__7b466767cc9a/Object/NotEqual_IntInt.uc:1`

**Mapping confirmed:** The `__NFUN_*` numeric suffixes correspond exactly to the native function table indices in the Core package operator declarations. Not inferred from suffix alone — verified by declaration match.

---

## Investigation B — Reconstructed Expression

### Original Decompiled Expression
```uc
if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bGameRelevant), __NFUN_155__(int(Level.NetMode), int(NM_Client))), __NFUN_129__(Level.Game.BaseMutator.CheckRelevance(self))))
    Destroy();
```

### Resolved Expression (with operator identities)
```uc
if ( (!bGameRelevant && (int(Level.NetMode) != int(NM_Client))) && !(Level.Game.BaseMutator.CheckRelevance(self)) )
    Destroy();
```

### Expression Tree with Evaluation Order
```
Root: OUTER_AND (&&) [short-circuit]
├── LEFT: INNER_AND (&&) [short-circuit]
│   ├── LEFT: NOT bGameRelevant
│   └── RIGHT: NETMODE_NEQ (int(Level.NetMode) != int(NM_Client))
└── RIGHT: NOT_CHECKRELEVANCE
    └── NOT (Level.Game.BaseMutator.CheckRelevance(self))
```

### Short-Circuit Behavior (Proven)
- `AndAnd_BoolBool` (`&&`) is the standard UnrealScript short-circuit logical AND operator
- Native index 130, operator token 30 (`&&`)
- **Left operand fully evaluated before right operand**
- **Right operand skipped if left operand is `false`**

---

## Investigation C — GRI Path Evaluation

### GRI Temporal State at PreBeginPlay
| Variable | Value | Source |
|---|---|---|
| `Level.Game` | `NULL` | Proven: call-path bridge + Level.Game assignment at 0x81dd156 after outer SpawnActor |
| `Level.NetMode` | Unknown at script level | Not directly observable in static evidence |
| `bGameRelevant` (GRI) | Unknown default | `property_defaults` table empty; no defaultproperties block |
| `GameInfo.BaseMutator` | `NULL` | Proven: InitGame not yet run; AddMutator chain not built |

### Evaluation Trace for GRI

**Step 1: Evaluate `!bGameRelevant` (LEFT of INNER_AND)**
- Result depends on `bGameRelevant` default for GRI
- GRI inherits `bGameRelevant` from Actor; default not established in evidence

**Step 2: If Step 1 is `true`, evaluate `int(Level.NetMode) != int(NM_Client)` (RIGHT of INNER_AND)**
- `Level.NetMode` value at this point not directly observable
- At LoadMap startup (pre-login), likely `NM_Standalone` or `NM_DedicatedServer`, not `NM_Client`
- If `Level.NetMode != NM_Client`, this evaluates to `true`

**Step 3: INNER_AND result**
- If both Step 1 and Step 2 are `true` → INNER_AND = `true`
- If either is `false` → INNER_AND = `false` (short-circuit applies)

**Step 4: OUTER_AND — evaluate `!(Level.Game.BaseMutator.CheckRelevance(self))` (RIGHT of OUTER_AND)**
- **ONLY evaluated if INNER_AND = `true`** (short-circuit of outer `&&`)
- Requires dereferencing `Level.Game.BaseMutator` — **NULL receiver access**

### GRI Evaluation Outcome
| Condition | BaseMutator Expression Evaluated? |
|---|---|
| `!bGameRelevant == false` (i.e., `bGameRelevant == true`) | **NO** — INNER_AND short-circuits at Step 1 |
| `!bGameRelevant == true` AND `Level.NetMode == NM_Client` | **NO** — INNER_AND short-circuits at Step 2 |
| `!bGameRelevant == true` AND `Level.NetMode != NM_Client` | **YES** — both INNER_AND operands true → OUTER_AND evaluates right operand |

**Conclusion:** The BaseMutator expression is **conditionally evaluated** depending on `bGameRelevant` and `Level.NetMode` values at the moment of GRI.PreBeginPlay. With available static evidence, neither value is definitively established.

**Classification:** `BASEMUTATOR_EXPRESSION_CONDITIONALLY_EVALUATED`

---

## Investigation D — GameInfo.BaseMutator During Nested GRI.PreBeginPlay

### Evidence Chain
1. **GameInfo object allocated** — `ULevel::SpawnActor` at 0x81dd14e
2. **GameInfo.PreBeginPlay runs** — inside GameInfo SpawnActor lifecycle
3. **GameInfo.PreBeginPlay spawns GRI** — nested `SpawnActor` call
4. **GRI.PreBeginPlay runs** — inside nested SpawnActor
5. **Outer GameInfo SpawnActor returns** — at 0x81dd150
6. **Level.Game assigned** — at 0x81dd156
7. **eventInitGame called** — at 0x81db8aa
8. **InitGame runs** — calls `AddMutator` chain
9. **First AddMutator sets BaseMutator** — at `GameInfo/AddMutator.uc:48`

### BaseMutator Default Value
- No `BaseMutator` default in `property_defaults` table (empty)
- No explicit initialization in GameInfo constructor/PreBeginPlay
- GameInfo.PreBeginPlay does not touch BaseMutator
- First write to BaseMutator is in `AddMutator` during InitGame

**Classification:** `PROVEN_NONE` — The outer GameInfo object's `BaseMutator` field is demonstrably `NULL` (uninitialized/None) during the entire nested GRI.PreBeginPlay execution window.

---

## Required Conclusions Summary

| Question | Answer | Evidence Level |
|---|---|---|
| Explicit `Level.Game != None` guard? | **ABSENT** | `PROVEN` — no such condition in expression |
| Effective evaluation protection (short-circuit)? | **PROVEN** — outer `&&` short-circuits | `PROVEN` — native `AndAnd_BoolBool` is short-circuit |
| BaseMutator expression evaluation for GRI? | **`BASEMUTATOR_EXPRESSION_CONDITIONALLY_EVALUATED`** | `PROVEN` — depends on `bGameRelevant` and `Level.NetMode` |
| Outer GameInfo.BaseMutator during GRI.PreBeginPlay? | **`PROVEN_NONE`** | `PROVEN` — AddMutator not yet called |
| Native null-receiver semantics? | `NULL_RECEIVER_SEMANTICS_UNRESOLVED` | `UNRESOLVED` — separate classification |

---

## Evidence Locators Summary

| Evidence | Locator |
|---|---|
| `__NFUN_129__` = `!` | `decompiled_functions/postal2__Core__7b466767cc9a/Object/Not_PreBool.uc:1` |
| `__NFUN_130__` = `&&` | `decompiled_functions/postal2__Core__7b466767cc9a/Object/AndAnd_BoolBool.uc:1` |
| `__NFUN_155__` = `!=` (int) | `decompiled_functions/postal2__Core__7b466767cc9a/Object/NotEqual_IntInt.uc:1` |
| Actor.PreBeginPlay expression | `decompiled_functions/postal2__Engine__892b95e71d76/Actor/PreBeginPlay.uc:12` |
| Level.Game assignment | Binary: `UGameEngine::LoadMap` at 0x81dd156 |
| BaseMutator first write | `decompiled_functions/postal2__Engine__892b95e71d76/GameInfo/AddMutator.uc:48` |
| GRI inherits PreBeginPlay | DB: no PreBeginPlay for GameReplicationInfo/ReplicationInfo/Info |
| Call-path bridge | `temporal_consistency_resolution/callpath_bridge/03_temporal_bridge_validation.csv` |

---

## Integrity Verification

| Artifact | Status |
|---|---|
| Database SHA-256 | PASS (`a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`) |
| Binary SHA-256 | PASS (`324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`) |
| Binary BuildID | PASS (`ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`) |
| Binary Size | PASS (54,057,265 bytes) |
| All prior deliverables | PASS (byte-identical) |
| Scratch artifacts | PASS (removed) |