# Phase 2D Batch 09 Execution Summary

## 1. Authorization and Scope

- Authorized: Phase 2D property recovery, Batch 09 only.
- Executed: Batch 09 only. Batch 10 was not started; Phase 3 remains unauthorized.
- Batches 01-08 and all prior Phase 2D/2E/2F/2G/Integration A artifacts were treated as immutable.
- SQLite access was read-only (`mode=ro&immutable=1`). No DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification was made.
- No fresh UELib extraction and no game execution.

## 2. Universe Reconciliation

| Metric | Value |
|---|---:|
| Universe: distinct `(class_id, package_id)` with properties | 1,133 |
| Total property rows in DB | 10,354 |
| Processed before Batch 09 (Batches 01-08) | 400 |
| Batch 09 processed | 50 |
| Processed after Batch 09 | 450 |
| PENDING before Batch 09 | 733 |
| PENDING after Batch 09 | 683 |
| Final reconciliation | 450 + 683 = 1,133 |

`217_batch08_post_remaining_class_manifest.csv` has 883 data rows: 50 `BATCH_06` + 50 `BATCH_07` + 50 `BATCH_08` + 733 `PENDING`. `240_batch09_post_remaining_class_manifest.csv` has the same 883 rows with the first 50 `PENDING` rows changed to `BATCH_09`: 50 + 50 + 50 + 50 + 683 = 883. This is the historical rolling window, not the full 1,133-identity universe.

`217` SHA-256: `8d2d311188ecb56301da089eaf6155c56ef06558ee2e05039019abe53e9e8a48`.

## 3. Exact Batch 09 Membership

Selection rule: first 50 `PENDING` rows of `217` in ascending `(class_id, package_id)` order. All are package `postal2__Engine__892b95e71d76` and resolve to `BOTH_TREES`; STP is primary.

| # | class_id | class_name |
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

- 51st `PENDING` row: `1450 SubActionCameraEffect` (excluded).
- Overlap with Batches 01-08: **0**.
- Membership in the verified PENDING population: **50 / 50**.

## 4. Deliverables

All 22 Batch 09 artifacts were created in `analysis/phase2d/property_recovery/stage0d/`:

| No. | File | Data rows / type |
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

Key hashes:

| File | SHA-256 |
|---|---|
| `226_batch09_worklist.csv` | `2616bd6f90b90081f9729d48b3b530418b6fa4b255fa22bf846efc92d2166e95` |
| `227_batch09_frozen_input_manifest.sha256` | `f4c479eebdbe6688f9a8bed13d558ac027b6df5064b16f5af224ff494db0a85a` |
| `239_batch09_db_only_attribution.csv` | `57ebd954ee5a90ff0da937f2e67d5971d19b5624afe3d4af5068f61f41b1b105` |
| `240_batch09_post_remaining_class_manifest.csv` | `1f6ba8270ae338a8cdc811d3eeb907457303f86a85deb4cb651345f5c6439a78` |
| `243_batch09_db_only_attribution_classification_audit.csv` | `3922fad79b46f4023a1761d61fe3f1e6145060c56f35be8970f1945e89f93752` |
| `246_batch09_complete_artifact_inventory.csv` | `bc28e9bfd979ce7845d52901e5472270cddf1ea3296a9749e7d44538fcbf2f66` |
| `247_batch09_canonical_manifest.sha256` | `23860154210d30c7cef41f87500877786feea3f322d16ef0b2ca7e5b87179eb8` |

## 5. Classification Totals

Property reconciliation:

| Metric | Value |
|---|---:|
| DB properties | 428 |
| Parser V2.1 properties | 404 |
| Exact matches | 360 |
| DB-only | 68 |
| V21-only | 44 |
| Property detail rows | 472 |

Class classification:

| Classification | Count |
|---|---:|
| `EXACT_MATCH` | 38 |
| `DB_ONLY` | 7 |
| `V21_ONLY` | 4 |
| `BOTH_DIFFER` | 1 |
| **Total** | **50** |

DB-only attribution (68 identities, one classification each):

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

Unresolved count: **67** DB-only identities retain `UNRESOLVED_INHERITANCE_HYPOTHESIS` because struct membership is a competing explanation. The single confirmed identity is `Note.Text` (1427), a direct class-level `var` in both trees (`SOURCE_TREE_ALTERNATIVE_CONFIRMED`).

## 6. Validation

- `238_batch09_substantive_validation.csv`: **50 / 50 PASS**; 0 FAIL, 0 SKIP, 0 BLOCKED.
- Full sealing harness: **70 / 70 PASS**, covering row counts, identity uniqueness, Batch 09 selection, 217/240 preservation, classification totals, 239/243 key equality, evidence locators, 227/246/247 hash verification, historical 225 verification, DB/binary hashes, and SQLite `quick_check`.
- Evidence locators: 144 references in `239` and 142 in `243` all resolve to a source line containing `var` and the property name.
- `240` preserves `217` row order and all fields except the 50 `PENDING` -> `BATCH_09` assignments (0 other diffs).
- `226` uses the 12-column Batch 08 worklist schema and matches the corresponding `217` rows field-for-field.

## 7. Integrity

| Artifact | Baseline | Observed | Status |
|---|---|---|---|
| DB SHA-256 | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | same | PASS |
| Binary SHA-256 | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | same | PASS |
| BuildID | `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` | same | PASS |
| Binary size | 54,057,265 bytes | same | PASS |
| SQLite `quick_check` | ok | ok | PASS |

## 8. Historical Preservation

- No Batch 01-08 artifact was rewritten, normalized, regenerated, or rehashed.
- `225_batch08_canonical_manifest.sha256` was re-verified; all covered historical hashes match.
- `219_batch08_final_closure_report.md` was not edited. Its recorded `217` hash (`9bffd524...`) is stale; the actual hash (`8d2d3111...`) is documented in `245` and in the preflight summary. `223`, `224`, and `225` agree with the actual hash.
- `215_batch08_substantive_validation.csv` was not edited; its original hash remains `NOT_VERIFIABLE`, with the correction history preserved in `222`.
- `parser_v2/latest_results_v2_1.json` was refreshed by a direct CLI smoke test. It is not listed in any manifest or artifact inventory and is not a sealed historical artifact. Parser V2.1 itself was not modified.

## 9. Scratch Cleanup

All scratch work was confined to `/tmp/opencode/phase2d_batch09/`. The directory was removed after sealing. No scratch artifacts remain in the project.

## 10. Methodology Discrepancies and Limitations

1. **67 unresolved DB-only identities**: struct-member evidence competes with ancestor declarations; the conservative classification is retained.
2. **`Note` parser limitation**: the `#exec` preamble causes Parser V2.1 to return 0 statements for `Note.uc`; `Text` was confirmed by direct source inspection (`Note.uc:11` STP, `:12` Kizoky).
3. **6 `UNPARSED` `Combiner` statements**: `Material1`, `Material2`, `Mask` use `editinlineuse`; they are recorded in `230` but are not counted as V21 properties and do not create a DB-only gap.
4. **`Note` DB parent empty**: the DB has no `parent_class_name`, while the source declares `class Note extends Actor`. This does not affect the own-class `Text` attribution.
5. **Rolling 883-row window**: `240` is not the full universe; the universe is reconciled separately as 450 processed + 683 PENDING = 1,133.
6. **Batch 09 numbering**: 226-247 are recovered by convention from Batch 08 (203-225), not historical fact.
7. **Stale `219` hash**: preserved and documented; not a stop condition.
8. **Transient parser output**: `parser_v2/latest_results_v2_1.json` was refreshed by a smoke test and is not a sealed artifact.

No methodology blocker was encountered.

## 11. Final Decision

**BATCH 09: COMPLETE AND SEALED.**

- 50 identities processed; 450 cumulative; 683 PENDING remain.
- 1,133-identity universe reconciled exactly.
- 68 DB-only identities classified with the approved vocabulary; 67 unresolved.
- All substantive and sealing validations pass.
- DB/binary integrity baselines unchanged; historical artifacts preserved.
- **Mandatory stop enforced: do NOT start Batch 10. Phase 3 remains unauthorized.**
