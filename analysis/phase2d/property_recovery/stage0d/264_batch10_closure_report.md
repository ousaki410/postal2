# Batch 10 Final Closure Report

## 1. Executive Summary

Batch 10 of the Phase 2D v5100 property recovery is complete and sealed.

- 50 unique v5100 composite identities `(package_id, class_id)` were selected from the 683 PENDING identities.
- Identities span two packages: `Engine` (44 classes) and `FPSGame` (6 classes). Resolutions: 44 `BOTH_TREES`, 6 `KIZOKY_ONLY`; STP primary where available.
- The universe reconciles exactly: **500 processed + 633 PENDING = 1,133**.
- DB/V21 reconciliation: **228 DB properties, 323 V21 properties, 191 exact, 37 DB-only, 132 V21-only**.
- Class classifications: **29 EXACT_MATCH, 0 DB_ONLY, 0 V21_ONLY, 21 BOTH_DIFFER**.
- All **37** DB-only identities have exactly one approved classification: **1 SOURCE_TREE_ALTERNATIVE_CONFIRMED, 36 UNEXPLAINED**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 11 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batch 10 only.
- Not authorized: Batch 11 and later; Phase 3.
- Historical Batches 01-09 and prior Phase 2D/2E/2F/2G/Integration A artifacts are immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value | Derivation |
|---|---:|---|
| Universe | 1,133 | distinct `(class_id, package_id)` with properties |
| Processed before Batch 10 | 450 | Batches 01-09 x 50 |
| Batch 10 selection | 50 | `248_batch10_worklist.csv` |
| Processed after Batch 10 | 500 | 450 + 50 |
| PENDING before Batch 10 | 683 | `240_batch09_post_remaining_class_manifest.csv` |
| PENDING after Batch 10 | 633 | `262_batch10_post_remaining_class_manifest.csv` |
| Universe check | 500 + 633 = 1,133 | exact |

`240` has 883 data rows: 50 `BATCH_06` + 50 `BATCH_07` + 50 `BATCH_08` + 50 `BATCH_09` + 683 `PENDING`. `262` has 883 rows: 50 `BATCH_06` + 50 `BATCH_07` + 50 `BATCH_08` + 50 `BATCH_09` + 50 `BATCH_10` + 633 `PENDING`. The 883-row post-remaining manifest is a rolling window, not the full universe; the full universe is reconciled above.

## 4. Batch 10 Membership

The 50 selected identities are the first 50 `PENDING` rows of `240` in ascending `(class_id, package_id)` order.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 1450 | SubActionCameraEffect | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 1451 | ShadowBitmapMaterial | 6 | 10 | 5 | 1 | 5 | BOTH_DIFFER |
| 1454 | OpacityModifier | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1455 | KTire | 13 | 13 | 13 | 0 | 0 | EXACT_MATCH |
| 1456 | MotionBlur | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1457 | KConeLimit | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1458 | MeshEmitter | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1460 | Cubemap | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1461 | ConstantColor | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1464 | ColorModifier | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1465 | AnimNotify_MatSubAction | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1466 | AnimNotify_Script | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1467 | AnimNotify_Sound | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1468 | AnimNotify_DestroyEffect | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1469 | AnimNotify_Effect | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 1472 | CameraOverlay | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1481 | ScriptedAction | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1483 | Spawner | 3 | 17 | 3 | 0 | 14 | BOTH_DIFFER |
| 1484 | PawnSpawner | 1 | 76 | 1 | 0 | 75 | BOTH_DIFFER |
| 1488 | ScriptedSequence | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1490 | FPSController | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1491 | FontInfo | 8 | 12 | 8 | 0 | 4 | BOTH_DIFFER |
| 1492 | TriggerLight | 7 | 9 | 7 | 0 | 2 | BOTH_DIFFER |
| 1493 | FPSButtonInfo | 11 | 9 | 9 | 2 | 0 | BOTH_DIFFER |
| 1494 | SoundThing | 22 | 9 | 9 | 13 | 0 | BOTH_DIFFER |
| 1495 | FPSConsole | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1496 | FPSConsoleExt | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 1497 | FPSPlayer | 1 | 15 | 1 | 0 | 14 | BOTH_DIFFER |
| 1498 | SplitMover | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 1499 | ACTION_MoveStaticMesh | 16 | 10 | 10 | 6 | 0 | BOTH_DIFFER |
| 1500 | ACTION_ForceMoveLatent | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1502 | SunCorona | 7 | 3 | 3 | 4 | 0 | BOTH_DIFFER |
| 1506 | ACTION_StopMusic | 2 | 3 | 2 | 0 | 1 | BOTH_DIFFER |
| 1507 | ACTION_ShakeCamera | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 1508 | ShadowProjector | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 1509 | SlotInfoMgr | 5 | 1 | 1 | 4 | 0 | BOTH_DIFFER |
| 1510 | ACTION_MoveToPoint | 2 | 3 | 2 | 0 | 1 | BOTH_DIFFER |
| 1511 | SoundVolume | 8 | 2 | 2 | 6 | 0 | BOTH_DIFFER |
| 1512 | ACTION_ChangeWeapon | 1 | 3 | 1 | 0 | 2 | BOTH_DIFFER |
| 1513 | ACTION_FadeView | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1514 | ACTION_ForceMoveToPoint | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1515 | ACTION_PlaySound | 5 | 11 | 5 | 0 | 6 | BOTH_DIFFER |
| 1516 | SongThing | 12 | 13 | 11 | 1 | 2 | BOTH_DIFFER |
| 1517 | TriggeredCondition | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 1519 | InputTrackerInteraction | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1522 | ACTION_PlayMusic | 3 | 4 | 3 | 0 | 1 | BOTH_DIFFER |
| 1525 | ACTION_SpawnActor | 5 | 6 | 5 | 0 | 1 | BOTH_DIFFER |
| 1526 | ACTION_SetViewTarget | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1527 | ACTION_NavigationPoint | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 1528 | ACTION_Loop | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |

- 51st PENDING row: `1529 ACTION_PlayAmbientSound` (not included).
- Overlap with Batches 01-09: **0**.
- Every member is in the verified PENDING population: **yes**.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 44 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 6 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for all 44 `BOTH_TREES` classes; Kizoky for the 6 `KIZOKY_ONLY` classes.
- Source-resolution artifact: `250_batch10_source_resolution.csv` (50 rows).
- Parser V2.1 SHA-256: `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 94 |
| Statement evidence rows | 581 |
| `PARSED` statements | 580 |
| `UNPARSED` statements | 1 |

The 1 `UNPARSED` statement (`PawnSpawner`, Kizoky tree) is recorded in `252` but is not counted as a V21 property; the DB does not contain a matching name, so it does not create a DB-only gap.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 228 |
| V21 properties | 323 |
| Exact matches | 191 |
| DB-only | 37 |
| V21-only | 132 |
| Property detail rows | 360 |

Arithmetic:

- `{dbtot} = {exactt} + {dbot}`
- `{v21tot} = {exactt} + {vont}`
- `{exactt+dbot+vont} = {exactt} + {dbot} + {vont}`

Class classification distribution:

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 29 | 58.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 21 | 42.0% |
| **Total** | **50** | **100.0%** |

## 8. DB-Only Attribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 0 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 36 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **37** |

By class:

| Class | DB-only identities |
|---|---:|
| SoundThing | 13 |
| ACTION_MoveStaticMesh | 6 |
| SoundVolume | 6 |
| SlotInfoMgr | 4 |
| SunCorona | 4 |
| FPSButtonInfo | 2 |
| ShadowBitmapMaterial | 1 |
| SongThing | 1 |
| **Total** | **37** |

Evidence summary:

- 1 identity (`ShadowBitmapMaterial.TextureInterfaces`) is a direct class-level declaration in both trees and is `SOURCE_TREE_ALTERNATIVE_CONFIRMED`. Parser V2.1 did not recover this declaration; it was confirmed by direct source inspection (`ShadowBitmapMaterial.uc:6` in both trees).
- 36 identities have no class-level, parent, or struct declaration found in either source tree and retain `UNEXPLAINED`. These are properties present in the DB importer output that do not correspond to any declaration in the available source trees; a missing SQLite row does not prove a property is absent, and version-reference evidence is corroboration, not direct v5100 evidence.
- Detailed evidence: `261_batch10_db_only_attribution.csv` (37 rows) and `265_batch10_db_only_attribution_classification_audit.csv` (37 rows).

## 9. V21-Only Properties

V21-only properties are source declarations not present in the DB. They are not DB identities and do not require attribution.

| Class | V21-only |
|---|---:|
| PawnSpawner | 75 |
| FPSPlayer | 14 |
| Spawner | 14 |
| ACTION_PlaySound | 6 |
| ShadowBitmapMaterial | 5 |
| FontInfo | 4 |
| ACTION_ChangeWeapon | 2 |
| ACTION_NavigationPoint | 2 |
| SongThing | 2 |
| SubActionCameraEffect | 2 |
| TriggerLight | 2 |
| ACTION_MoveToPoint | 1 |
| ACTION_PlayMusic | 1 |
| ACTION_SpawnActor | 1 |
| ACTION_StopMusic | 1 |
| **Total** | **132** |

## 10. Substantive Validation

| Status | Count |
|---|---:|
| PASS | 50 |
| FAIL | 0 |
| SKIP | 0 |
| BLOCKED | 0 |

Checks performed: row counts; identity uniqueness; Batch 10 selection; 240/262 preservation; classification totals; 261/265 key equality; evidence locators; SHA-256 manifests; historical preservation; DB/binary integrity; SQLite `quick_check`; scratch cleanup.

## 11. Historical Preservation and Stale Hash

No historical Batch 01-09 artifact was rewritten, normalized, regenerated, or rehashed. `247_batch09_canonical_manifest.sha256` was re-verified; all covered historical hashes match.

Verified reference hashes:

| Artifact | SHA-256 |
|---|---|
| `240_batch09_post_remaining_class_manifest.csv` | `1f6ba8270ae338a8cdc811d3eeb907457303f86a85deb4cb651345f5c6439a78` |
| `247_batch09_canonical_manifest.sha256` | `23860154210d30c7cef41f87500877786feea3f322d16ef0b2ca7e5b87179eb8` |

## 12. Integrity Verification

| Artifact | Baseline | Observed | Status |
|---|---|---|---|
| DB | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | same | PASS |
| Binary | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | same | PASS |
| BuildID | `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` | same | PASS |
| Binary size | 54,057,265 bytes | same | PASS |
| SQLite `quick_check` | ok | ok | PASS |

## 13. Scratch Cleanup

All work was performed in `/tmp/opencode/phase2d_batch10/`. The scratch directory is removed before completion; no scratch artifacts are left in the project.

## 14. Limitations and Discrepancies

1. **36 unexplained DB-only identities**: no class-level, parent, or struct declaration found in either source tree. Retained `UNEXPLAINED`; not a blocker.
2. **1 parser-unparsed statement**: `PawnSpawner` (Kizoky) uses a multi-line comment block preceding declarations; recorded but not counted as a V21 property.
3. **`ShadowBitmapMaterial.TextureInterfaces`**: direct class-level declaration in source that Parser V2.1 did not recover; confirmed by direct source inspection and classified `SOURCE_TREE_ALTERNATIVE_CONFIRMED` with the parser limitation recorded.
4. **Rolling 883-row window**: `262` is not the full universe; the universe is reconciled separately as 500 processed + 633 PENDING = 1,133.
5. **Batch 10 naming/schema**: artifacts 248-269 are recovered by convention from Batch 09 (226-247), documented as such.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 248 | `248_batch10_worklist.csv` | 50 |
| 249 | `249_batch10_frozen_input_manifest.sha256` | 128 entries |
| 250 | `250_batch10_source_resolution.csv` | 50 |
| 251 | `251_batch10_parser_v2_1_evidence.csv` | 94 |
| 252 | `252_batch10_statement_evidence.csv` | 581 |
| 253 | `253_batch10_struct_member_evidence.csv` | 580 |
| 254 | `254_batch10_stp_inventory.csv` | 50 |
| 255 | `255_batch10_kizoky_inventory.csv` | 50 |
| 256 | `256_batch10_tree_comparison.csv` | 50 |
| 257 | `257_batch10_consolidated_properties.csv` | 50 |
| 258 | `258_batch10_db_reconciliation.csv` | 50 |
| 259 | `259_batch10_property_detail.csv` | 360 |
| 260 | `260_batch10_substantive_validation.csv` | 50 |
| 261 | `261_batch10_db_only_attribution.csv` | 37 |
| 262 | `262_batch10_post_remaining_class_manifest.csv` | 883 |
| 263 | `263_batch10_statistical_definitions.md` | Markdown |
| 264 | `264_batch10_closure_report.md` | Markdown |
| 265 | `265_batch10_db_only_attribution_classification_audit.csv` | 37 |
| 266 | `266_batch10_struct_member_statistical_closure.md` | Markdown |
| 267 | `267_batch10_final_archival_addendum.md` | Markdown |
| 268 | `268_batch10_complete_artifact_inventory.csv` | 21 |
| 269 | `269_batch10_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 10: COMPLETE AND SEALED.**

- 50 identities processed; 500 cumulative; 633 PENDING remain.
- 1,133-identity universe reconciled exactly.
- 37 DB-only identities classified with the approved vocabulary; 36 unresolved.
- All substantive and sealing validations pass.
- DB/binary integrity baselines unchanged; historical artifacts preserved.
- Batch 11 not started; Phase 3 unauthorized.

**Mandatory stop enforced.**
