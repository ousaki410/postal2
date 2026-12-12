# Phase 2D Batch 09 Preflight Summary

## 1. Authorization and Scope

- Authorized scope: Phase 2D property recovery, Batch 09 only.
- Batch 09 execution is authorized; Batch 10 and later remain unauthorized.
- Phase 3 remains unauthorized.
- Historical Batches 01-08 and all prior Phase 2D/2E/2F/2G/Integration A artifacts are immutable.
- Read-only access to the SQLite database; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction and no game execution.

## 2. Reconstructed Methodology

### 2.1 Universe

The property-recovery universe is the set of distinct `(class_id, package_id)` identities having at least one row in the `properties` table:

```sql
SELECT COUNT(*) FROM (
  SELECT DISTINCT class_id, package_id FROM properties
);
```

Verified universe: **1,133 identities**.

### 2.2 Batch size and selection rule

- Batch size: **50** identities.
- Selection rule: first 50 `PENDING` rows from the previous post-remaining manifest, in ascending `(class_id, package_id)` order.
- Processed before Batch 09: **400** identities (Batches 01-08, 8 x 50).
- PENDING before Batch 09: **733** identities.
- Reconciliation: **400 + 733 = 1,133** (exact, no overlap).

### 2.3 Source precedence

- Primary tree: `ref/v1407-stp`.
- Fallback tree: `ref/v1407-kizoky`.
- STP evidence is primary. Kizoky evidence is recorded as alternate-tree evidence and is never relabeled as direct v5100 evidence.
- All 50 Batch 09 identities resolve to `BOTH_TREES`; primary tree is STP for all 50.

### 2.4 Classification vocabulary

Only the approved vocabulary is used:

- `SOURCE_TREE_ALTERNATIVE_CONFIRMED`
- `UNRESOLVED_INHERITANCE_HYPOTHESIS`
- `UNEXPLAINED`
- `PARENT_DECLARED_CONFIRMED`
- `OLD_IMPORTER_FALSE_POSITIVE`
- `COMPILER_OR_NATIVE_METADATA_CONFIRMED`
- `TYPE_OR_NAME_NORMALIZATION_CONFIRMED`

No new classification is introduced.

### 2.5 Attribution precedence used for Batch 09

1. Direct class-level `var` declaration in the target class source -> `SOURCE_TREE_ALTERNATIVE_CONFIRMED`.
2. Struct-member declaration only -> `UNRESOLVED_INHERITANCE_HYPOTHESIS` (struct membership is a competing explanation, even when a same-named ancestor declaration exists).
3. Ancestor class-level declaration only -> `PARENT_DECLARED_CONFIRMED`.
4. No declaration evidence -> `UNEXPLAINED`.

This is the conservative rule established by the Batch 08 attribution audit (`220_batch08_db_only_attribution_classification_audit.csv`) and the global audit: a struct-member match does not qualify as direct class-level confirmation.

## 3. Identity Reconciliation

### 3.1 Source manifest 217

`analysis/phase2d/property_recovery/stage0d/217_batch08_post_remaining_class_manifest.csv`

| Metric | Value |
|---|---|
| Data rows | 883 |
| `BATCH_06` rows | 50 |
| `BATCH_07` rows | 50 |
| `BATCH_08` rows | 50 |
| `PENDING` rows | 733 |
| Ordering violations (ascending class_id) | 0 |
| Actual SHA-256 | `8d2d311188ecb56301da089eaf6155c56ef06558ee2e05039019abe53e9e8a48` |

The 883-row manifest is the historical rolling window (Batches 06-08 plus all remaining PENDING), not the full 1,133-identity universe. The full universe is reconciled separately from the worklists and the DB.

### 3.2 Stale-hash finding

`219_batch08_final_closure_report.md` records the SHA-256 of `217` as:

`9bffd5245345bc0cc6d6e1ee8e66d2992a29c870d98d7038eab7beacd36b9322`

The actual SHA-256 is:

`8d2d311188ecb56301da089eaf6155c56ef06558ee2e05039019abe53e9e8a48`

`223_batch08_final_archival_addendum.md`, `224_batch08_complete_artifact_inventory.csv`, and `225_batch08_canonical_manifest.sha256` agree with the actual hash. `219` is preserved byte-identically; the discrepancy is recorded in `245_batch09_final_archival_addendum.md`. This is a finding, not permission to rewrite `219`.

### 3.3 Batch 09 membership

First 50 `PENDING` rows of `217`:

| Selection seq | class_id | class_name |
|---:|---:|---|
| 1 | 1379 | InventorySpot |
| 2 | 1381 | FileLog |
| 3 | 1382 | StaticMeshActor |
| 4 | 1383 | FluidSurfaceInfo |
| 5 | 1384 | Projector |
| 6 | 1386 | KarmaParamsCollision |
| 7 | 1387 | KarmaParams |
| 8 | 1388 | WarpZoneMarker |
| 9 | 1391 | MusicTrigger |
| 10 | 1393 | LineOfSightTrigger |
| 11 | 1394 | VolumeTimer |
| 12 | 1398 | AnimNotify_Trigger |
| 13 | 1399 | TexOscillator |
| 14 | 1400 | BeamEmitter |
| 15 | 1403 | StationaryWeapons |
| 16 | 1404 | TerrainInfo |
| 17 | 1405 | Engine |
| 18 | 1406 | ParticleMaterial |
| 19 | 1407 | FluidSurfaceOscillator |
| 20 | 1408 | I3DL2Listener |
| 21 | 1410 | LevelSummary |
| 22 | 1411 | AIMarker |
| 23 | 1413 | PathNode |
| 24 | 1415 | KCarWheelJoint |
| 25 | 1418 | SparkEmitter |
| 26 | 1419 | SpriteEmitter |
| 27 | 1420 | Combiner |
| 28 | 1421 | TexRotator |
| 29 | 1423 | FinalBlend |
| 30 | 1424 | FadeColor |
| 31 | 1425 | TerrainMaterial |
| 32 | 1426 | ScriptedTexture |
| 33 | 1427 | Note |
| 34 | 1428 | GameEngine |
| 35 | 1429 | DemoRecSpectator |
| 36 | 1430 | DecorationList |
| 37 | 1431 | KarmaParamsRBFull |
| 38 | 1432 | KarmaParamsSkel |
| 39 | 1434 | Scout |
| 40 | 1439 | TexScaler |
| 41 | 1440 | TexPanner |
| 42 | 1441 | TexMatrix |
| 43 | 1442 | TexCoordSource |
| 44 | 1443 | SubActionTrigger |
| 45 | 1444 | SubActionSceneSpeed |
| 46 | 1445 | SubActionOrientation |
| 47 | 1446 | SubActionGameSpeed |
| 48 | 1447 | SubActionFOV |
| 49 | 1448 | SubActionFade |
| 50 | 1449 | SubActionCameraShake |

- Package for all 50: `postal2__Engine__892b95e71d76`.
- 51st PENDING row: `1450 SubActionCameraEffect` (not included).
- Overlap with Batches 01-08: **0**.
- Every member is present in the verified PENDING population: **yes**.

## 4. Availability and Integrity

| Check | Result |
|---|---|
| `ref/v1407-stp` present | yes |
| `ref/v1407-kizoky` present | yes |
| Batch 09 source files found in both trees | 50 / 50 |
| Parser V2.1 present | `parser_v2/12_pilot_var_parser_v2_1.py` |
| Parser V2.1 SHA-256 | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` |
| DB SHA-256 | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` |
| Binary SHA-256 | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` |
| Binary BuildID | `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` |
| Binary size | 54,057,265 bytes |
| Binary path | `game/POSTAL 2/System/postal2-bin` |
| SQLite `quick_check` | ok |
| DB access mode | read-only, `immutable=1` |

## 5. Stop-Condition Review

| Stop condition | Status |
|---|---|
| Unreconciled universe | clear: 1,133 = 400 + 733 |
| Non-deterministic PENDING | clear: deterministic first-50 rule |
| Historical batch overlap | clear: 0 overlap |
| Unrecoverable schema | clear: Batch 08 schema sequence 203-225 recovered |
| Parser V2.1 inconsistency | clear: parser hash verified; no modification |
| Ambiguous source precedence | clear: STP primary, Kizoky fallback |
| Integrity baseline change | clear: DB/binary hashes unchanged |
| SQLite read-only failure | clear: read-only queries succeed |
| Unsupported classification | clear: approved vocabulary only |
| Need to modify historical artifacts/DB | none; new Batch 09 artifacts only |

One documented discrepancy exists: the stale `217` hash in `219`. It is preserved and reconciled in `245`, not rewritten.

## 6. Transient Parser Output Note

A direct CLI smoke test of Parser V2.1 refreshed the parser's transient output file:

`analysis/phase2d/property_recovery/stage0d/parser_v2/latest_results_v2_1.json`

This file is **not** listed in `204_batch08_frozen_input_manifest.sha256`, `224_batch08_complete_artifact_inventory.csv`, `225_batch08_canonical_manifest.sha256`, or any other `.sha256` manifest. It is a working output of the parser's `main()` entry point, not a sealed historical artifact. No sealed artifact was modified. The parser script itself was not modified.

## 7. Inferred Batch 09 Artifact Map

Batch 09 never existed historically; the following filenames and schemas are inferred by convention from the Batch 08 sequence 203-225. They are documented as **recovered by convention, not historical fact**.

| Number | Inferred artifact |
|---|---|
| 226 | `226_batch09_worklist.csv` |
| 227 | `227_batch09_frozen_input_manifest.sha256` |
| 228 | `228_batch09_source_resolution.csv` |
| 229 | `229_batch09_parser_v2_1_evidence.csv` |
| 230 | `230_batch09_statement_evidence.csv` |
| 231 | `231_batch09_struct_member_evidence.csv` |
| 232 | `232_batch09_consolidated_properties.csv` |
| 233 | `233_batch09_stp_inventory.csv` |
| 234 | `234_batch09_kizoky_inventory.csv` |
| 235 | `235_batch09_tree_comparison.csv` |
| 236 | `236_batch09_db_reconciliation.csv` |
| 237 | `237_batch09_property_detail.csv` |
| 238 | `238_batch09_substantive_validation.csv` |
| 239 | `239_batch09_db_only_attribution.csv` |
| 240 | `240_batch09_post_remaining_class_manifest.csv` |
| 241 | `241_batch09_statistical_definitions.md` |
| 242 | `242_batch09_closure_report.md` |
| 243 | `243_batch09_db_only_attribution_classification_audit.csv` |
| 244 | `244_batch09_struct_member_statistical_closure.md` |
| 245 | `245_batch09_final_archival_addendum.md` |
| 246 | `246_batch09_complete_artifact_inventory.csv` |
| 247 | `247_batch09_canonical_manifest.sha256` |

## 8. Preflight Decision

**PREFLIGHT PASS.** Batch 09 membership is frozen; the universe is reconciled; no stop condition is triggered. Proceed with Batch 09 execution and seal only. Do not start Batch 10.
