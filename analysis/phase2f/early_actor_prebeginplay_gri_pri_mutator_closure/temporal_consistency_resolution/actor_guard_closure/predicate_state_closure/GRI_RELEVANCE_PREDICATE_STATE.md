# GRI RELEVANCE PREDICATE STATE CLOSURE

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Date:** Sun Nov 29 2026  
**Target directory:** `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/temporal_consistency_resolution/actor_guard_closure/predicate_state_closure/`  
**Study type:** Read-only static reverse-engineering. No game execution, no runtime observation, no modification of binary/packages/database/maps/configs/saves.  
**Binary:** `game/POSTAL 2/System/postal2-bin`, SHA-256 `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`, BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`, size 54,057,265 bytes  
**Database:** `database/postal2_reverse.sqlite3`, SHA-256 `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`

---

## Executive Summary

This deliverable closes the GRI relevance-predicate state for `Actor.PreBeginPlay` during GRI initialization in POSTAL 2 v5100. The predicate under study is:

```
!bGameRelevant && (Level.NetMode != NM_Client)
```

which is the left (INNER_AND) operand of the full guard:

```
if ( (!bGameRelevant && (int(Level.NetMode) != int(NM_Client))) && !(Level.Game.BaseMutator.CheckRelevance(self)) )
    Destroy();
```

Operator identities are accepted as established: `__NFUN_129__` = `!`, `__NFUN_130__` = `&&` (short-circuit), `__NFUN_155__` = `!=` (int). These were resolved in prior work via Core package native declarations and are not repeated here.

### Final Decisions

| Decision | Value | Rationale |
|---|---|---|
| `bGameRelevant` (GRI / Actor) | `UNKNOWN` | No v5100 direct CDO evidence. `property_defaults` table is empty. No v5100 Actor class-level `defaultproperties` dump exists. `Actor.defaultproperties` (v1407 ref + v5100 parsed) does **not** set `bGameRelevant`. `AActor::InternalConstructor` (0x81a29f0) does not initialize it. CDO value depends on allocation zeroing, which is not directly evidenced for v5100. Per protocol: record `UNKNOWN` with exact blocker; do not infer from v1407 alone. |
| `Level.NetMode` at GRI.PreBeginPlay | Scenario-dependent | Client: `NM_Client` (3), PROVEN via explicit binary write at `UGameEngine::LoadMap` 0x81dae7f before GameInfo spawn at 0x81dd14e. Non-client (standalone/dedicated/listen): `≠NM_Client`, PROVEN because the only pre-spawn write to NetMode is the client branch writing 3; `ULevel::Listen` writes 2/1 **after** GameInfo spawn and `Level.Game` assignment. Exact non-client value UNKNOWN (zero-init not proven; `ALevelInfo::InternalConstructor` at 0x81a2bb0 does not set it). |
| BaseMutator expression (`Level.Game.BaseMutator.CheckRelevance(self)`) | `CONDITION_DEPENDENT` | Client: `PROVEN_SKIPPED` — `Level.NetMode == NM_Client` makes the INNER_AND `false`, short-circuiting before the dereference. Non-client: `CONDITION_DEPENDENT` — INNER_AND proceeds to `!bGameRelevant`; dereference reached only if `bGameRelevant == false` (UNKNOWN). |
| GRI protection from null-receiver dereference | `UNRESOLVED` | Scenario-dependent. Proven protected on client (short-circuit prevents dereference). Unresolved on non-client (depends on UNKNOWN `bGameRevalid`). No universal result can be forced. |
| Native null-receiver semantics | `NULL_RECEIVER_SEMANTICS_UNRESOLVED` | Retained from prior classification. Independent of predicate state; not claimed as crash or safe return. |

**Key constraint honored:** No universal result is forced when startup modes differ. Client and non-client outcomes remain separate.

---

## 1. Predicate Expression

### 1.1 Resolved Guard Expression

```uc
if ( (!bGameRelevant && (int(Level.NetMode) != int(NM_Client))) && !(Level.Game.BaseMutator.CheckRelevance(self)) )
    Destroy();
```

### 1.2 Evaluation Tree with Short-Circuit

```
Root: OUTER_AND (&&) [short-circuit — proven via AndAnd_BoolBool native(130)]
├── LEFT: INNER_AND (&&) [short-circuit]
│   ├── LEFT: NOT bGameRelevant
│   └── RIGHT: NETMODE_NEQ (int(Level.NetMode) != int(NM_Client))
└── RIGHT: NOT_CHECKRELEVANCE
    └── NOT (Level.Game.BaseMutator.CheckRelevance(self))   ← NULL-receiver dereference when Level.Game == NULL
```

Short-circuit behavior: left operand fully evaluated before right operand; right operand skipped if left operand is `false`.

---

## 2. Temporal State at GRI.PreBeginPlay

Proven from call-path bridge and binary evidence:

| Variable | Value at GRI.PreBeginPlay | Classification | Source |
|---|---|---|---|
| `Level.Game` | `NULL` | PROVEN | `ULevel::SpawnActor` at 0x81dd14e creates GameInfo; `Level.Game` assigned at 0x81dd156 **after** outer SpawnActor returns; GRI spawned nested inside GameInfo.PreBeginPlay during the outer SpawnActor |
| `GameInfo.BaseMutator` | `NULL` | PROVEN | `InitGame` not yet run; `AddMutator` chain not built; first `BaseMutator` write in `GameInfo.AddMutator` during `InitGame` |
| `bGameRelevant` (GRI) | UNKNOWN | UNKNOWN | See Section 3 |
| `Level.NetMode` | Scenario-dependent | See Section 4 | See Section 4 |

GRI inherits `Actor.PreBeginPlay` unchanged (no `PreBeginPlay` override on GRI/ReplicationInfo/Info).

---

## 3. bGameRelevant Provenance

### 3.1 Evidence Summary

| Source | bGameRelevant Set? | Evidence Status | Locator |
|---|---|---|---|
| `Actor.defaultproperties` (v1407 ref) | NOT SET | PROVEN (ref source) | `ref/v1407-stp/Engine/Classes/Actor.uc` |
| `Actor.defaultproperties` (v5100 Kizoky) | NOT SET | PROVEN (parsed v5100) | `analysis/phase2d/property_recovery/stage0d/parser_v2/batch01_v21_full_results.json` (Actor, kizoky tree) |
| `GameReplicationInfo.defaultproperties` (STP/Kizoky) | NOT SET (sets `bAlwaysRelevant=True` only) | PROVEN (parsed v5100) | `analysis/phase2d/property_recovery/stage0d/178_batch07_parsed_properties.json` |
| `AActor::InternalConstructor` (0x81a29f0) | Does not initialize | PROVEN (binary disassembly) | `game/POSTAL 2/System/postal2-bin` |
| `property_defaults` table (database) | EMPTY (0 rows) | NOT_ESTABLISHED | `database/postal2_reverse.sqlite3` |
| `DB properties` (class_id 1272 = Actor) | property_id 15020, `var bool bGameRelevant;` | PROVEN (declaration only) | `database/postal2_reverse.sqlite3` |

### 3.2 Blocker

**bGameRelevant CDO value for v5100 is UNAVAILABLE.** The `property_defaults` table in `database/postal2_reverse.sqlite3` is empty (0 rows). No v5100 Actor class-level `defaultproperties` dump was recovered by UELib extraction. `AActor::InternalConstructor` does not initialize `bGameRelevant`. The CDO value therefore depends on allocation zeroing (memory zero-initialized → bool false), which is standard UnrealScript behavior but is **not directly evidenced** for v5100 from available artifacts. Per protocol: record `UNKNOWN` with this exact blocker; do not infer from v1407 alone.

### 3.3 Corroborating (non-proof) Evidence

- `Splat.defaultproperties` sets `bGameRelevant=true` (both STP and Kizoky trees), demonstrating that `bGameRelevant` **can** be set in defaultproperties when intended — its absence on Actor/GRI is therefore deliberate, not an extraction omission.
- Mutator class documentation comments reference `bGameRelevant==true` exceptions, confirming the field is used in the codebase but not defaulted on Actor/GRI.

---

## 4. NetMode Startup State Matrix

### 4.1 NetMode Write Sites (Binary)

| Address | Context | Value Written | Timing Relative to GRI.PreBeginPlay |
|---|---|---|---|
| `0x81dae7f` | `UGameEngine::LoadMap` client branch | `3` (`NM_Client`) | **BEFORE** GameInfo spawn at 0x81dd14e; converges at 0x81daec0 → class resolution → spawn |
| `0x81f84f1` | `ULevel::Listen` | `2` (`NM_ListenServer`) if `Engine->Client != NULL`, else `1` (`NM_DedicatedServer`) | **AFTER** GameInfo spawn and `Level.Game` assignment at 0x81dd156 |
| `ALevelInfo::InternalConstructor` (0x81a2bb0) | LevelInfo construction | Does NOT set NetMode | N/A — no initialization |

### 4.2 Execution Order (Client Path)

1. `UGameEngine::LoadMap` enters client branch
2. `0x81dae7f`: `LevelInfo->NetMode = 3` (`NM_Client`)
3. `0x81daeb3`: `FURL::GetOption(L"load", ...)` — option presence branches but both paths converge at 0x81daec0
4. URL processing, class resolution (`0x81dcf82` → `StaticLoadClass`)
5. `0x81dd14e`: `ULevel::SpawnActor` creates GameInfo
6. GameInfo.PreBeginPlay runs → spawns GRI → GRI.Actor.PreBeginPlay executes (**Level.Game == NULL**, **Level.NetMode == NM_Client**)
7. `0x81dd156`: `Level.Game = GameInfo` (assigned AFTER GRI.PreBeginPlay)
8. `0x81db8aa`: `eventInitGame` dispatched

### 4.3 Execution Order (Non-Client Path)

1. `UGameEngine::LoadMap` does **not** take the client branch at 0x81dae7f
2. No NetMode write occurs before GameInfo spawn
3. `0x81dd14e`: GameInfo spawned
4. GRI.PreBeginPlay executes (**Level.Game == NULL**, **Level.NetMode ≠ NM_Client** because never written to 3 pre-spawn)
5. `0x81dd156`: `Level.Game = GameInfo`
6. Later: `ULevel::Listen` may write NetMode = 2/1 (after GRI.PreBeginPlay, no effect on predicate)

---

## 5. Predicate Evaluation per Startup Scenario

### 5.1 Client-Only Startup

| Component | Value | Status |
|---|---|---|
| `Level.NetMode` | `NM_Client` (3) | PROVEN (binary write 0x81dae7f before spawn) |
| `int(Level.NetMode) != int(NM_Client)` | `false` | PROVEN |
| `!bGameRelevant` | UNKNOWN (depends on bGameRelevant) | UNKNOWN |
| INNER_AND `!bGameRelevant && (Level.NetMode != NM_Client)` | `false` (short-circuits at NetMode comparison) | PROVEN |
| BaseMutator expression evaluated? | **NO** — PROVEN_SKIPPED | PROVEN |
| Null-receiver dereference reached? | **NO** | PROVEN |

### 5.2 Non-Client Startup (Standalone / Dedicated / Listen)

| Component | Value | Status |
|---|---|---|
| `Level.NetMode` | `≠ NM_Client` (exact value UNKNOWN) | PROVEN ≠NM_Client; exact value UNKNOWN |
| `int(Level.NetMode) != int(NM_Client)` | `true` | PROVEN (since value is never 3 pre-spawn) |
| `!bGameRelevant` | UNKNOWN | UNKNOWN |
| INNER_AND `!bGameRelevant && (Level.NetMode != NM_Client)` | `= !bGameRelevant` | CONDITION_DEPENDENT |
| BaseMutator expression evaluated? | **CONDITION_DEPENDENT** — reached iff `bGameRelevant == false` | CONDITION_DEPENDENT |
| Null-receiver dereference reached? | **CONDITION_DEPENDENT** — iff `bGameRelevant == false` | CONDITION_DEPENDENT |

---

## 6. Final Classifications

| Classification | Value | Evidence |
|---|---|---|
| `bGameRelevant` | `UNKNOWN` | No v5100 direct CDO evidence; `property_defaults` empty; defaultproperties doesn't set it; native constructor doesn't initialize |
| `Level.NetMode` | Scenario-dependent: `NM_Client` (client) / `≠NM_Client` (non-client) | Client: PROVEN via binary write; Non-client: PROVEN ≠NM_Client, exact value UNKNOWN |
| BaseMutator expression | `CONDITION_DEPENDENT` | Client: PROVEN_SKIPPED; Non-client: CONDITION_DEPENDENT |
| GRI protection | `UNRESOLVED` | Client: PROVEN protected; Non-client: CONDITION_DEPENDENT on UNKNOWN bGameRelevant |
| Native null-receiver semantics | `NULL_RECEIVER_SEMANTICS_UNRESOLVED` | Retained; independent of predicate state |

---

## 7. Integrity Verification

| Artifact | SHA-256 | Status |
|---|---|---|
| Binary `game/POSTAL 2/System/postal2-bin` | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | PASS (unchanged) |
| Database `database/postal2_reverse.sqlite3` | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | PASS (unchanged) |
| `01_gri_bgamerelevant_provenance.csv` | (see `03_sha256_manifest.sha256`) | NEW |
| `02_netmode_startup_state_matrix.csv` | (see `03_sha256_manifest.sha256`) | NEW |
| `03_sha256_manifest.sha256` | (self-referential manifest) | NEW |
| All prior deliverables | — | PASS (byte-identical, not modified) |
| Batch 09 | — | NOT STARTED (untouched) |
| 733 Phase 2D PENDING identities | — | UNTOUCHED |
| Phase 3 | — | NOT AUTHORIZED (not initiated) |
| Scratch artifacts (`/tmp/opencode/predicate_state/`) | — | REMOVED on completion |

---

## 8. Evidence Locators

| Evidence | Locator |
|---|---|
| Actor.PreBeginPlay guard expression | `decompiled_functions/postal2__Engine__892b95e71d76/Actor/PreBeginPlay.uc:12` |
| `__NFUN_129__` = `!` | `decompiled_functions/postal2__Core__7b466767cc9a/Object/Not_PreBool.uc:1` |
| `__NFUN_130__` = `&&` (short-circuit) | `decompiled_functions/postal2__Core__7b466767cc9a/Object/AndAnd_BoolBool.uc:1` |
| `__NFUN_155__` = `!=` (int) | `decompiled_functions/postal2__Core__7b466767cc9a/Object/NotEqual_IntInt.uc:1` |
| `bGameRelevant` declaration (Actor, property_id 15020) | `database/postal2_reverse.sqlite3` properties table |
| Actor defaultproperties (no bGameRelevant) | `ref/v1407-stp/Engine/Classes/Actor.uc`; `analysis/phase2d/property_recovery/stage0d/parser_v2/batch01_v21_full_results.json` |
| GRI defaultproperties (no bGameRelevant) | `analysis/phase2d/property_recovery/stage0d/178_batch07_parsed_properties.json` |
| LevelInfo defaultproperties (no NetMode) | `analysis/phase2d/property_recovery/stage0d/178_batch07_parsed_properties.json`; `ref/v1407-stp/Engine/Classes/LevelInfo.uc` |
| `AActor::InternalConstructor` (no bGameRelevant init) | `game/POSTAL 2/System/postal2-bin` at 0x81a29f0 |
| `ALevelInfo::InternalConstructor` (no NetMode init) | `game/POSTAL 2/System/postal2-bin` at 0x81a2bb0 |
| Client NetMode write (NM_Client=3) | `game/POSTAL 2/System/postal2-bin` at 0x81dae7f |
| Listen NetMode write (NM_ListenServer=2 / NM_DedicatedServer=1) | `game/POSTAL 2/System/postal2-bin` at 0x81f84f1 |
| GameInfo spawn | `game/POSTAL 2/System/postal2-bin` at 0x81dd14e |
| `Level.Game` assignment | `game/POSTAL 2/System/postal2-bin` at 0x81dd156 |
| `eventInitGame` dispatch | `game/POSTAL 2/System/postal2-bin` at 0x81db8aa |
| `ULevel::Listen` call | `game/POSTAL 2/System/postal2-bin` at 0x81db57b |
| Call-path bridge (Level.Game NULL at GRI.PreBeginPlay) | `temporal_consistency_resolution/callpath_bridge/03_temporal_bridge_validation.csv` TC008–TC009 |
| Prior operator resolution | `temporal_consistency_resolution/actor_guard_closure/operator_evaluation/ACTOR_PREBEGINPLAY_OPERATOR_EVALUATION.md` |

---

## 9. Notes

- The `&&` operator is short-circuit (proven via `AndAnd_BoolBool` native(130)). This is the sole mechanism protecting the `Level.Game.BaseMutator.CheckRelevance(self)` dereference from being reached when `Level.Game == NULL`.
- On the client path, NetMode=NM_Client is written **before** GameInfo spawn, guaranteeing the INNER_AND short-circuits at the NetMode comparison regardless of `bGameRelevant`. This is the only scenario where GRI protection is PROVEN.
- On non-client paths, `Level.NetMode ≠ NM_Client` is guaranteed (NetMode is never written to 3 pre-spawn), so the INNER_AND proceeds to `!bGameRelevant`. Since `bGameRelevant` is UNKNOWN, GRI protection on non-client paths is UNRESOLVED.
- No universal protection result can be forced across startup modes, per study constraints.
