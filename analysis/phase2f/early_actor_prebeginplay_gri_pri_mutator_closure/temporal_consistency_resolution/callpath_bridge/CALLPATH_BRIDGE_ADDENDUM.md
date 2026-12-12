# CALLPATH BRIDGE ADDENDUM — GRI SPAWN CALL PATH RESOLUTION

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Date:** Sat Nov 28 2026
**Target directory:** `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/temporal_consistency_resolution/callpath_bridge/`

## Executive Conclusion

**Final Status:** `CALL_PATH_PROVEN_SYNCHRONOUS` → **GRI temporal conclusion: `PROVEN_BEFORE_LEVEL_GAME_ASSIGNMENT`**

The call path bridge is **proven**. The previous report's classification of `__NFUN_278__` as `UNRESOLVED_NATIVE_CALL` is **corrected**. The native function identity is resolved through decompiler metadata and binary symbol correlation.

---

## A. Script Call Site Resolution

### Exact Call Site
- **Function:** `GameInfo.PreBeginPlay`
- **Package:** Engine (`postal2__Engine__892b95e71d76`)
- **Source:** `decompiled_functions/postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc:13`
- **Expression:** `GameReplicationInfo = __NFUN_278__(GameReplicationInfoClass);`

### UFunction Identity
- **Native function index:** 278 (explicit in decompiled native declaration)
- **Decompiled native declaration:** `decompiled_functions/postal2__Engine__892b95e71d76/Actor/Spawn.uc:10`
  ```uc
  // Export UActor::execSpawn(FFrame&, void* const)
  native(278) final function Spawn()
  ```
- **Database record:** function_id 11157, `Engine.Actor.Spawn`, native_status=native, body_status=has_body
- **Native registration identity:** `native(278)` in UnrealScript maps to native function table index 278

### Native Implementation
- **ELF symbol:** `_ZN6AActor9execSpawnER6FFramePv` at **0x8281090**
- **Signature:** `AActor::execSpawn(FFrame&, void* const)`
- **Evidence:** Binary symbol name matches; decompiled Spawn.uc comment: `// Export UActor::execSpawn(FFrame&, void* const)`

**Resolution:** `__NFUN_278__` **IS** the `Actor.Spawn` intrinsic. The numeric suffix 278 is the native function table index, confirmed by the decompiler's explicit `native(278)` annotation.

---

## B. Native Implementation to SpawnActor Call Chain

### Edge E001: Script → Native
- **Caller:** `GameInfo.PreBeginPlay` (script bytecode)
- **Callee:** `AActor::execSpawn` at 0x8281090
- **Mechanism:** Script `CALL_NATIVE` instruction invoking native table index 278
- **Argument:** `GameReplicationInfoClass` pushed as first parameter

### Edge E002: execSpawn → ULevel::SpawnActor
- **Caller:** `AActor::execSpawn` at 0x8281090
- **Callee:** `ULevel::SpawnActor` at 0x81f20a0
- **Call instruction:** `call *%eax` at **0x82813a6**
- **Dispatch mechanism:** Level vtable pointer loaded from `0x254(%ebx)` (where `%ebx` = Level object from actor's Level pointer at offset 0xe0)
- **Argument provenance:**
  1. Class parameter read from stack frame at 0x82810d9-0x82810e8 → stored at 0x5c(%esp)
  2. Moved to 0x70(%esp) at 0x828139a
  3. Passed as first argument to SpawnActor call
- **Synchrony:** **SYNCHRONOUS** — execSpawn does not return until SpawnActor returns

### Edge E003-E006: SpawnActor → Actor Lifecycle Dispatch
- **Caller:** `ULevel::SpawnActor` at 0x81f20a0
- **Callees (dispatched in order):**
  - `AActor::PreBeginPlay` — via `FindFunctionChecked` + vtable call at 0x81f28bc-0x81f28f1
  - `AActor::BeginPlay` — via `FindFunctionChecked` + vtable call
  - `AActor::PostBeginPlay` — via `FindFunctionChecked` + vtable call
  - `AActor::SetInitialState` — via `FindFunctionChecked` + vtable call
- **Synchrony:** **SYNCHRONOUS** — each dispatch completes before the next; SpawnActor returns only after all complete

---

## C. Spawned Class Identity Proof

The class argument `GameReplicationInfoClass` is traced through the entire call chain:

1. **Script call site:** `GameReplicationInfoClass` (GameInfo member variable) pushed as first argument to `__NFUN_278__`
2. **execSpawn entry:** Parameter extracted from FFrame at 0x82810d9-0x82810e8 → stored at stack offset 0x5c(%esp)
3. **execSpawn setup:** Value moved to 0x70(%esp) at 0x828139a
3. **SpawnActor call:** Passed as first parameter (class) at 0x82813a6 `call *%eax`
4. **SpawnActor entry:** Receives as `UClass*` first parameter (confirmed by SpawnActor signature: `UClass*`, `FName`, `FVector`, `FRotator`, `AActor*`, `int`, `int`, `AActor*`, `UMaterial*`, `TArray<FString>&`)

**Conclusion:** The spawned class is definitively `GameReplicationInfoClass`.

---

## D. Synchrony Proof

### Call/Return Relationships
1. `LoadMap` calls `SpawnActor(GameInfo)` at 0x81dd14e → **waits for return**
2. `SpawnActor(GameInfo)` constructs GameInfo → dispatches `GameInfo.PreBeginPlay` → **waits for PreBeginPlay to complete**
3. `GameInfo.PreBeginPlay` calls `execSpawn(GRI)` → **waits for execSpawn to return**
4. `execSpawn` calls `ULevel::SpawnActor(GRI)` → **waits for SpawnActor to return**
5. `SpawnActor(GRI)` constructs GRI → dispatches `GRI.PreBeginPlay` → **waits for PreBeginPlay to complete** → dispatches BeginPlay/PostBeginPlay/SetInitialState → **returns GRI pointer**
6. `execSpawn` returns GRI pointer to `GameInfo.PreBeginPlay`
7. `GameInfo.PreBeginPlay` continues → returns to `SpawnActor(GameInfo)`
8. `SpawnActor(GameInfo)` completes → **returns GameInfo pointer to LoadMap**
9. `LoadMap` writes GameInfo pointer to `Level.Game` at **0x81dd156**

### Key Synchrony Evidence
- **No async/deferred mechanism** in execSpawn or SpawnActor
- **All lifecycle dispatches** use `FindFunctionChecked` + direct vtable `call` — synchronous
- **SpawnActor returns actor pointer** only after SetInitialState completes
- **LoadMap does not proceed** to Level.Game assignment until SpawnActor returns

---

## E. Temporal Bridge Validation

### Verified Claims (from 03_temporal_bridge_validation.csv)

| Check | Claim | Status |
|---|---|---|
| TC001 | `__NFUN_278__` resolves to Actor.Spawn native(278) | **PASS** |
| TC002 | Actor.Spawn native = AActor::execSpawn at 0x8281090 | **PASS** |
| TC003 | execSpawn calls ULevel::SpawnActor at 0x81f20a0 | **PASS** |
| TC004 | GameReplicationInfoClass passed as class arg to SpawnActor | **PASS** |
| TC005 | GRI SpawnActor nested inside GameInfo SpawnActor | **PASS** |
| TC006 | GRI.PreBeginPlay before outer SpawnActor returns | **PASS** |
| TC007 | Level.Game assigned at 0x81dd156 after outer SpawnActor returns | **PASS** |
| TC008 | GRI.PreBeginPlay before Level.Game assignment | **PASS** |
| TC009 | GRI.PreBeginPlay state: Level.Game=NULL, BaseMutator=NULL | **PASS** |
| TC010 | Call path bridge PROVEN_SYNCHRONOUS | **PASS** |

**All 10 validation checks: PASS**

---

## Correction to Previous Report

**Previous report (TEMPORAL_CONSISTENCY_RESOLUTION.md):**
> `__NFUN_278__` classified as `UNRESOLVED_NATIVE_CALL`

**Corrected finding:**
> `__NFUN_278__` **RESOLVED** to `Actor.Spawn` native intrinsic (native index 278), implemented by `AActor::execSpawn` at 0x8281090, which synchronously calls `ULevel::SpawnActor` at 0x81f20a0.

The call path bridge is **fully proven** with binary evidence at every edge.

---

## Final Temporal Conclusion

**GRI.Actor.PreBeginPlay executes with `Level.Game == NULL` and `BaseMutator == NULL`.**

**Status:** `PROVEN_BEFORE_LEVEL_GAME_ASSIGNMENT` (confirmed by proven synchronous call path)

The previous report's temporal conclusion was correct, but the evidentiary bridge is now **proven**, not inferred.

---

## Integrity Verification

| Artifact | Status |
|---|---|
| Database SHA-256 | PASS (`a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`) |
| Binary SHA-256 | PASS (`324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`) |
| Binary BuildID | PASS (`ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`) |
| Binary Size | PASS (54,057,265 bytes) |
| Existing deliverables unchanged | PASS (no modifications) |
| Batch 09 / Phase 3 / 733 PENDING | UNTOUCHED |
| Scratch artifacts | REMOVED (`/tmp/opencode/gri_callpath_bridge/`) |
| New manifest (04_sha256_manifest.sha256) | PASS (all 4 deliverables verify) |

---

## Unresolved Evidence Gaps (Unrelated to Call Path)

1. **Guard operator identities** (`__NFUN_129`, `__NFUN_130`, `__NFUN_155`) — decompiler opacity
2. **Null receiver semantics** — no bytecode/VM evidence for `CheckRelevance` on NULL
3. **bGameRelevant default value** — not in property_defaults

These are **separate** from the call path question and remain `UNRESOLVED` as previously documented.

---

## Final Decision

**`CALL_PATH_PROVEN_SYNCHRONOUS`** → **GRI temporal conclusion: `PROVEN_BEFORE_LEVEL_GAME_ASSIGNMENT`**

The call path bridge is established with primary binary evidence at every step. The prior `UNRESOLVED_NATIVE_CALL` classification is corrected.