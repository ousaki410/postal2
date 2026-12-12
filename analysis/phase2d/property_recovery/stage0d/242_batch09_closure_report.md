# Batch 09 Final Closure Report

## 1. Executive Summary

Batch 09 of the Phase 2D v5100 property recovery is complete and sealed.

- 50 unique v5100 composite identities `(package_id, class_id)` were selected from the 733 PENDING identities.
- All 50 are in the `Engine` package (`postal2__Engine__892b95e71d76`) and resolve to `BOTH_TREES`; STP is primary.
- The universe reconciles exactly: **450 processed + 683 PENDING = 1,133**.
- DB/V21 reconciliation: **428 DB properties, 404 V21 properties, 360 exact, 68 DB-only, 44 V21-only**.
- Class classifications: **38 EXACT_MATCH, 7 DB_ONLY, 4 V21_ONLY, 1 BOTH_DIFFER**.
- All **68** DB-only identities have exactly one approved classification: **67 UNRESOLVED_INHERITANCE_HYPOTHESIS, 1 SOURCE_TREE_ALTERNATIVE_CONFIRMED**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 10 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batch 09 only.
- Not authorized: Batch 10 and later; Phase 3.
- Historical Batches 01-08 and prior Phase 2D/2E/2F/2G/Integration A artifacts are immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value | Derivation |
|---|---:|---|
| Universe | 1,133 | distinct `(class_id, package_id)` with properties |
| Processed before Batch 09 | 400 | Batches 01-08 x 50 |
| Batch 09 selection | 50 | `226_batch09_worklist.csv` |
| Processed after Batch 09 | 450 | 400 + 50 |
| PENDING before Batch 09 | 733 | `217_batch08_post_remaining_class_manifest.csv` |
| PENDING after Batch 09 | 683 | `240_batch09_post_remaining_class_manifest.csv` |
| Universe check | 450 + 683 = 1,133 | exact |

`217` has 883 data rows: 50 `BATCH_06` + 50 `BATCH_07` + 50 `BATCH_08` + 733 `PENDING`. The 883-row post-remaining manifest is a rolling window, not the full universe; the full universe is reconciled above.

## 4. Batch 09 Membership

The 50 selected identities are the first 50 `PENDING` rows of `217` in ascending `(class_id, package_id)` order.

| class_id | class_name | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---:|---:|---:|---:|---:|---|
| 1379 | InventorySpot | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1381 | FileLog | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1382 | StaticMeshActor | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1383 | FluidSurfaceInfo | 42 | 43 | 42 | 0 | 1 | V21_ONLY |
| 1384 | Projector | 25 | 27 | 25 | 0 | 2 | V21_ONLY |
| 1386 | KarmaParamsCollision | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1387 | KarmaParams | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 1388 | WarpZoneMarker | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1391 | MusicTrigger | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 1393 | LineOfSightTrigger | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 1394 | VolumeTimer | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1398 | AnimNotify_Trigger | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1399 | TexOscillator | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 1400 | BeamEmitter | 37 | 30 | 30 | 7 | 0 | DB_ONLY |
| 1403 | StationaryWeapons | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1404 | TerrainInfo | 66 | 28 | 28 | 38 | 0 | DB_ONLY |
| 1405 | Engine | 17 | 53 | 17 | 0 | 36 | V21_ONLY |
| 1406 | ParticleMaterial | 16 | 13 | 13 | 3 | 0 | DB_ONLY |
| 1407 | FluidSurfaceOscillator | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 1408 | I3DL2Listener | 32 | 32 | 32 | 0 | 0 | EXACT_MATCH |
| 1410 | LevelSummary | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 1411 | AIMarker | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1413 | PathNode | 1 | 2 | 1 | 0 | 1 | V21_ONLY |
| 1415 | KCarWheelJoint | 15 | 15 | 15 | 0 | 0 | EXACT_MATCH |
| 1418 | SparkEmitter | 14 | 10 | 10 | 4 | 0 | DB_ONLY |
| 1419 | SpriteEmitter | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1420 | Combiner | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1421 | TexRotator | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 1423 | FinalBlend | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 1424 | FadeColor | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1425 | TerrainMaterial | 6 | 3 | 3 | 3 | 0 | DB_ONLY |
| 1426 | ScriptedTexture | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 1427 | Note | 1 | 0 | 0 | 1 | 0 | DB_ONLY |
| 1428 | GameEngine | 18 | 17 | 13 | 5 | 4 | BOTH_DIFFER |
| 1429 | DemoRecSpectator | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1430 | DecorationList | 8 | 1 | 1 | 7 | 0 | DB_ONLY |
| 1431 | KarmaParamsRBFull | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1432 | KarmaParamsSkel | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1434 | Scout | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1439 | TexScaler | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1440 | TexPanner | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1441 | TexMatrix | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1442 | TexCoordSource | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1443 | SubActionTrigger | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1444 | SubActionSceneSpeed | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1445 | SubActionOrientation | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1446 | SubActionGameSpeed | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1447 | SubActionFOV | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1448 | SubActionFade | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1449 | SubActionCameraShake | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |

- Package: `postal2__Engine__892b95e71d76` for all 50.
- 51st PENDING row: `1450 SubActionCameraEffect` (not included).
- Overlap with Batches 01-08: **0**.
- Every member is in the verified PENDING population: **yes**.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 50 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 0 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for all 50.
- Source-resolution artifact: `228_batch09_source_resolution.csv` (50 rows).
- Parser V2.1: `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py`, SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 100 (50 STP + 50 Kizoky) |
| Statement evidence rows | 740 |
| `PARSED` statements | 734 |
| `UNPARSED` statements | 6 |
| Expanded member-name instances | 811 |
| Unique `(class_id, tree, name)` triples | 811 |

The 6 `UNPARSED` statements are `Combiner` (1420) `Material1`, `Material2`, and `Mask`, in both trees, due to the `editinlineuse` modifier. They are recorded in `230` but are not counted as V21 properties; the DB does not contain those three names, so they do not create a DB-only gap.

`Note` (1427) is a second parser limitation: the `#exec` preamble causes Parser V2.1 to return 0 statements, but `Text` is a direct class-level declaration at `Note.uc:11` (STP) and `Note.uc:12` (Kizoky). It is confirmed by direct source inspection and classified `SOURCE_TREE_ALTERNATIVE_CONFIRMED` with the limitation recorded in `243`.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 428 |
| V21 properties | 404 |
| Exact matches | 360 |
| DB-only | 68 |
| V21-only | 44 |
| Property detail rows | 472 |

Arithmetic:

- `428 = 360 + 68`
- `404 = 360 + 44`
- `472 = 360 + 68 + 44`

Class classification distribution:

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 38 | 76.0% |
| `DB_ONLY` | 7 | 14.0% |
| `V21_ONLY` | 4 | 8.0% |
| `BOTH_DIFFER` | 1 | 2.0% |
| **Total** | **50** | **100.0%** |

## 8. DB-Only Attribution

| Classification | Count |
|---|---:|
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 67 |
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **68** |

By class:

| Class | DB-only identities |
|---|---:|
| TerrainInfo | 38 |
| BeamEmitter | 7 |
| DecorationList | 7 |
| GameEngine | 5 |
| SparkEmitter | 4 |
| ParticleMaterial | 3 |
| TerrainMaterial | 3 |
| Note | 1 |
| **Total** | **68** |

Evidence summary:

- 67 identities are struct members (or struct members with a same-named ancestor declaration) and retain `UNRESOLVED_INHERITANCE_HYPOTHESIS`.
- 1 identity (`Note.Text`) is a direct class-level declaration in both trees and is `SOURCE_TREE_ALTERNATIVE_CONFIRMED`.
- Six identities (`TerrainInfo.Location`, `TerrainInfo.Rotation`, `TerrainInfo.StaticMesh`, `TerrainInfo.Texture`, `DecorationList.DrawScale`, `DecorationList.StaticMesh`) also have a same-named ancestor declaration in `Actor`, but their struct-member evidence is a competing explanation, so they remain unresolved. For `DecorationList.DrawScale`, the DB type `range` matches the struct member, while `Actor.DrawScale` is `float`.
- Detailed evidence: `239_batch09_db_only_attribution.csv` (68 rows) and `243_batch09_db_only_attribution_classification_audit.csv` (68 rows).

## 9. V21-Only Properties

V21-only properties are source declarations not present in the DB. They are not DB identities and do not require attribution.

| Class | V21-only |
|---|---:|
| Engine | 36 |
| GameEngine | 4 |
| Projector | 2 |
| FluidSurfaceInfo | 1 |
| PathNode | 1 |
| **Total** | **44** |

## 10. Substantive Validation

| Status | Count |
|---|---:|
| PASS | 50 |
| FAIL | 0 |
| SKIP | 0 |
| BLOCKED | 0 |

Checks performed:

- Row counts: `226` 50; `228` 50; `229` 100; `230` 740; `231` 734; `232` 50; `233` 50; `234` 50; `235` 50; `236` 50; `237` 472; `238` 50; `239` 68; `240` 883; `243` 68.
- Identity uniqueness: 50 unique identities in `226`; `240` `BATCH_09` set equals `226`; 0 overlap with Batches 01-08.
- Classification totals: 38 + 7 + 4 + 1 = 50; 67 + 1 = 68.
- Evidence references: every DB-only identity in `236` has a row in `239` and `243`.
- SHA-256 manifests: `227`, `246`, and `247` verified.
- Historical preservation: `217` actual hash `8d2d311188ecb56301da089eaf6155c56ef06558ee2e05039019abe53e9e8a48`; `219` stale hash documented and preserved; no historical artifact edited.
- DB/binary integrity: hashes match the baselines.
- SQLite `quick_check`: ok.
- Scratch cleanup: `/tmp/opencode/phase2d_batch09/` removed.

## 11. Historical Preservation and Stale Hash

`219_batch08_final_closure_report.md` records the SHA-256 of `217` as `9bffd5245345bc0cc6d6e1ee8e66d2992a29c870d98d7038eab7beacd36b9322`. The actual hash is `8d2d311188ecb56301da089eaf6155c56ef06558ee2e05039019abe53e9e8a48`. `223`, `224`, and `225` agree with the actual hash. `219` is preserved byte-identically; the discrepancy is recorded in `245_batch09_final_archival_addendum.md`.

No historical Batch 01-08 artifact was rewritten, normalized, regenerated, or rehashed. `215_batch08_substantive_validation.csv` was not edited; its original hash remains `NOT_VERIFIABLE`, with the correction history preserved in `222_batch08_scenemanager_validation_correction_history.md`.

## 12. Integrity Verification

| Artifact | Baseline | Observed | Status |
|---|---|---|---|
| DB | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | same | PASS |
| Binary | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | same | PASS |
| BuildID | `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` | same | PASS |
| Binary size | 54,057,265 bytes | same | PASS |
| SQLite `quick_check` | ok | ok | PASS |

## 13. Scratch Cleanup

All work was performed in `/tmp/opencode/phase2d_batch09/`. The scratch directory is removed before completion; no scratch artifacts are left in the project.

## 14. Limitations and Discrepancies

1. **67 unresolved DB-only identities**: struct membership is a competing explanation; the conservative classification is retained. This is not a blocker.
2. **Note parser limitation**: Parser V2.1 returns 0 statements for `Note.uc` because of the `#exec` preamble; `Text` was confirmed by direct source inspection.
3. **6 UNPARSED Combiner statements**: `Material1`, `Material2`, `Mask` use `editinlineuse`; they are recorded but not counted as V21 properties.
4. **Note DB parent empty**: the DB has no `parent_class_name` for `Note`, while the source declares `class Note extends Actor`. This does not affect the own-class `Text` attribution.
5. **Rolling 883-row window**: `240` is not the full universe; the full universe is reconciled separately.
6. **Batch 09 naming/schema**: Batch 09 never existed historically; filenames and schemas 226-247 are recovered by convention from Batch 08 and documented as such.
7. **Stale `219` hash**: preserved and documented; not a stop condition.
8. **Transient parser output**: `parser_v2/latest_results_v2_1.json` was refreshed by a direct CLI smoke test; it is not in any manifest or inventory and is not a sealed historical artifact.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 226 | `226_batch09_worklist.csv` | 50 |
| 227 | `227_batch09_frozen_input_manifest.sha256` | 128 entries |
| 228 | `228_batch09_source_resolution.csv` | 50 |
| 229 | `229_batch09_parser_v2_1_evidence.csv` | 100 |
| 230 | `230_batch09_statement_evidence.csv` | 740 |
| 231 | `231_batch09_struct_member_evidence.csv` | 734 |
| 232 | `232_batch09_consolidated_properties.csv` | 50 |
| 233 | `233_batch09_stp_inventory.csv` | 50 |
| 234 | `234_batch09_kizoky_inventory.csv` | 50 |
| 235 | `235_batch09_tree_comparison.csv` | 50 |
| 236 | `236_batch09_db_reconciliation.csv` | 50 |
| 237 | `237_batch09_property_detail.csv` | 472 |
| 238 | `238_batch09_substantive_validation.csv` | 50 |
| 239 | `239_batch09_db_only_attribution.csv` | 68 |
| 240 | `240_batch09_post_remaining_class_manifest.csv` | 883 |
| 241 | `241_batch09_statistical_definitions.md` | Markdown |
| 242 | `242_batch09_closure_report.md` | Markdown |
| 243 | `243_batch09_db_only_attribution_classification_audit.csv` | 68 |
| 244 | `244_batch09_struct_member_statistical_closure.md` | Markdown |
| 245 | `245_batch09_final_archival_addendum.md` | Markdown |
| 246 | `246_batch09_complete_artifact_inventory.csv` | 21 |
| 247 | `247_batch09_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 09: COMPLETE AND SEALED.**

- 50 identities processed; 450 cumulative; 683 PENDING remain.
- 1,133 universe reconciled exactly.
- All 68 DB-only identities classified with approved vocabulary.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines unchanged.
- Batch 10 not started; Phase 3 unauthorized.

**Mandatory stop enforced.**
