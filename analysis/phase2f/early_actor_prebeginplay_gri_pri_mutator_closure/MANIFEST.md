# MANIFEST DELIVERABLES — EARLY ACTOR PREBEGINPLAY GRI PRI MUTATOR CLOSURE

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Target directory:** `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/`

**Total deliverables:** 15
**List presentation order:** alphabetical by filename

## Deliverables List

| # | File | Description | Evidence Grade |
|---|---|---|---|
| 1 | `CLASS_DEPENDENCY_GRAPH_1.md` | Class dependency graph with inheritance and direct references | `DEPENDENCY_CONFIRMED` |
| 2 | `CLASS_DEPENDENCY_GRAPH_2.md` | BaseMutator chain dependency to player flow | `DEPENDENCY_CONFIRMED` |
| 3 | `EARLY_ACTOR_PREBEGINPLAY_GRI_PRI_MUTATOR_CLOSURE.md` | Main closure document with conclusions | `V5100_DIRECT`, `ENGINE_SOURCE_DIRECT`, `BINARY_STATIC_DIRECT`, `STATIC_INFERENCE`, `UNRESOLVED` |
| 4 | `GRITREE_ACTOR.md` | Ground truth Actor class hierarchy and timing order | `CLASS_ID_MATCH`, `INHERITANCE_GRAPH_COMPILED` |
| 5 | `GRITREE_GAMINFO.md` | Ground truth GameInfo class hierarchy | `CLASS_ID_MATCH`, `SOURCE_CORROBORATION` |
| 6 | `GRITREE_TWPGameInfo.md` | Ground truth TWPGameInfo inheritance chain | `CLASS_ID_MATCH`, `SOURCE_CORROBORATION` |
| 7 | `GUARD_EXPOSURE_SCENARIOS.md` | Actor.PreBeginPlay guard exposure matrix | `TIMING_OBSERVED_DIRECT`, `EXPOSURE_DETERMINED`, `NULL_RECEIVER_SEMANTICS_UNRESOLVED` |
| 8 | `INVESTIGATIVE_RESOLUTION_MAPPING.md` | Mapping of investigative threads to closure findings | `V5100_CORROBORATED`, `TIMING_OBSERVED_DIRECT` |
| 9 | `MUTATOR_READINESS_MATRIX.md` | Time when BaseMutator becomes set ready | `TIMING_OBSERVED_DIRECT`, `DEPENDENCY_CONFIRMED` |
| 10 | `NULL_RECEIVER_SCENARIOS.md` | Null-receiver scenarios for `Level.Game.BaseMutator.CheckRelevance(self)` | `TIMING_OBSERVED_DIRECT`, `NULL_RECEIVER_SEMANTICS_UNRESOLVED` |
| 11 | `PRI_CREATION_TIMING.md` | PRI spawn timing and relationship to GRI | `TIMING_OBSERVED_DIRECT` |
| 12 | `PLACEHOW_PREDICATE_EXPLANATION.md` | Sequence of locations guide for PreBeginPlay to Land | `TIMING_OBSERVED_DIRECT` |
| 13 | `RESTARTPLAYER_DEPENDENCY_BREAKDOWN.md` | GameInfo.RestartPlayer dependencies | `DEPENDENCY_CONFIRMED`, `TIMING_ORDER_CONFIRMED` |
| 14 | `TIMING_MATRIX.md` | Comprehensive timing timeline for GRI/PRI/Mutator readiness | `TIMING_OBSERVED_DIRECT`, `TIMING_ORDER_CONFIRMED` |
| 15 | `VALCON_COUNT_RECONCILIATION.md` | Reconciliation of validation count discrepancy | `V5100_CREDENTIAL_REPORT` |

## Evidence Attribution

- **Direct evidence grades:** `V5100_DIRECT`, `V5100_CORROBORATED`, `ENGINE_SOURCE_DIRECT`, `BINARY_STATIC_DIRECT`, `TIMING_OBSERVED_DIRECT`.
- **Inference grades:** `STATIC_INFERENCE`, `HISTORICAL_CORROBORATION`, `CLASS_ID_MATCH`, `SOURCE_CORROBORATION`, `INHERITANCE_GRAPH_COMPILED`, `EVIDENCE_GRADE`.
- **Unresolved markers:** `NULL_RECEIVER_SEMANTICS_UNRESOLVED`, `DEPENDENCY_RACE_UNRESOLVED`.
- **Order status:** `ORDER_DIRECTLY_CONFIRMED`, `ORDER_CORROBORATED`, `ORDER_INFERRED`, `ORDER_UNRESOLVED`.
- **Status marks:** `ASSET_SCOPE_CAN_VETO_RELEVANCE`, `ASSET_STRUCTURE_CAN_VETO_RELEVANCE`, `GUARD_EXPOSURE_DEFERRED`.

## Validation Summary

- **Binary verification:** SHA-256 `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`, BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`, 54,057,265 bytes (unchanged start).
- **Read-only study:** No new extraction, database writes, or modification of prior deliverables.
- **Validation count corrected:** V5100 CSV shows 32 PASS / 6 SKIP (corrects prior narrative 34 PASS / 4 SKIP).
- **Batch/Phase status:** Batch 09 not started; Phase 3 not authorized; 733 pending Phase 2D identities untouched.
- **Scratch removal:** All temporary work lives in `/tmp/opencode/early_prebeginplay_gri_pri_mutator/` (removed on completion).

## Research Status

**Final research status:** `EARLY_INIT_DEPENDENCIES_RESOLVED_WITH_LIMITATIONS`

- Early GameInfo/GRI/Mutator Player state synchronization order fully analyzed.
- Guard exposure points identified (GRI, map actors in fallback; safe for PlayerController/PRI/Pawn).
- PRI creation and assignment timing confirmed.
- TWPGameInfo explicit Super chain explained (explicit ancestor target).
- Null-receiver semantics unresolved: cannot prove base behavior without runtime testing or native code inspection.
- BaseMutator readiness timeline complete.
- Previous validation count discrepancy reconciled.

---

**Manifest generation date:** Sat Nov 28 2026
**Manifest validation fingerprint:** 15 deliverables
**All deliverables under `/home/ou/Projects/postal_rebuilt/analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/`**