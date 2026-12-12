# Batch 18 Closure Report

## 1. Executive Summary

- Batch 18 processed exactly **50** verified PENDING identities (`2520`-`2573`).
- The pair-based universe is **1,133**; Batch 18 advances the cumulative total from **850** to **900**, leaving **233** PENDING.
- Source resolution: **26 BOTH_TREES, 0 STP_ONLY, 24 KIZOKY_ONLY, 0 NEITHER_TREE**.
- Parser V2.1 executed **76** tree runs and produced **1,479** statement rows: **1,479 PARSED** and **0 UNPARSED**.
- DB/V21 reconciliation: **768 DB properties, 1,217 V21 properties, 751 exact, 17 DB-only, 466 V21-only**.
- Class classifications: **21 EXACT_MATCH, 0 DB_ONLY, 0 V21_ONLY, 29 BOTH_DIFFER**.
- All **17** DB-only identities have exactly one approved classification: **1 SOURCE_TREE_ALTERNATIVE_CONFIRMED, 16 UNRESOLVED_INHERITANCE_HYPOTHESIS, 0 UNEXPLAINED**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 19 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batch 18 only.
- Not authorized: Batch 19 and later; Phase 3.
- Historical Batches 01-17 are sealed and immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value |
|---|---:|
| Identity universe, pair key `(class_id, package_id)` | 1,133 |
| Distinct `class_id` with property rows | 1,133 |
| Class IDs associated with more than one package ID | 0 |
| Property rows | 10,354 |
| Processed before Batch 18 | 850 |
| Batch 18 selected | 50 |
| Processed after Batch 18 | 900 |
| PENDING before Batch 18 | 283 |
| PENDING after Batch 18 | 233 |
| Universe check | 900 + 233 = 1,133 |
| Batch 18 overlap with Batches 01-17 | 0 |
| Batch 18 membership in verified PENDING | 50 / 50 |

**Pair-key finding.** The pair-based universe is 1,133 and the distinct `class_id` count is also 1,133; 0 class IDs span more than one package ID. The prior wording remains shorthand for the pair-based universe in this dataset.

## 4. Batch 18 Membership

The 50 selected identities are the first 50 `PENDING` rows of `418` in ascending `(class_id, package_id)` order. Selection positions in `418` are data rows 351-400. The 51st PENDING identity is `2574 MenuConnecting`.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 2520 | ShellMenuChoice | Shell | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2521 | ShellInputControl | Shell | 3 | 7 | 3 | 0 | 4 | BOTH_DIFFER |
| 2522 | ShellTextControl | Shell | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2523 | ShellBitmapSocial | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2524 | MenuControlsEdit | Shell | 22 | 36 | 13 | 9 | 23 | BOTH_DIFFER |
| 2525 | ShellLookAndFeel | Shell | 55 | 58 | 54 | 1 | 4 | BOTH_DIFFER |
| 2526 | ShellWrappedTextControl | Shell | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2527 | xWeaponList | Shell | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2528 | ShellInputBox | Shell | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2529 | ShellMapListItem | Shell | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2530 | MenuPerformanceAdvanced | Shell | 61 | 104 | 61 | 0 | 43 | BOTH_DIFFER |
| 2531 | xPatchMenuBase | Shell | 13 | 21 | 13 | 0 | 8 | BOTH_DIFFER |
| 2532 | MenuGameSettings | Shell | 33 | 81 | 33 | 0 | 48 | BOTH_DIFFER |
| 2533 | ShellBitmap | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2534 | ShellInputIcon | Shell | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2535 | WorkshopStartMatchCW | Shell | 35 | 39 | 35 | 0 | 4 | BOTH_DIFFER |
| 2536 | MenuStart | Shell | 3 | 45 | 3 | 0 | 42 | BOTH_DIFFER |
| 2537 | MenuImage | Shell | 9 | 10 | 9 | 0 | 1 | BOTH_DIFFER |
| 2538 | MenuControlsEditGamepad2 | Shell | 2 | 52 | 2 | 0 | 50 | BOTH_DIFFER |
| 2539 | ShellBitmapAchievementIcon | Shell | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2540 | MenuAudio | Shell | 35 | 55 | 35 | 0 | 20 | BOTH_DIFFER |
| 2541 | xPatchMenuViewmodels | Shell | 10 | 21 | 10 | 0 | 11 | BOTH_DIFFER |
| 2542 | MenuVideo | Shell | 48 | 96 | 46 | 2 | 50 | BOTH_DIFFER |
| 2543 | WorkshopStartGameCW | Shell | 12 | 12 | 12 | 0 | 0 | EXACT_MATCH |
| 2544 | MenuImageKeys | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2546 | xPatchPageBase | Shell | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2547 | xPatchPageClassic | Shell | 76 | 80 | 73 | 3 | 7 | BOTH_DIFFER |
| 2548 | MenuReticle | Shell | 13 | 36 | 13 | 0 | 23 | BOTH_DIFFER |
| 2549 | xPatchMenuWeapons | Shell | 48 | 52 | 48 | 0 | 4 | BOTH_DIFFER |
| 2550 | MenuCheats | Shell | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 2551 | MenuAchievementList | Shell | 16 | 19 | 16 | 0 | 3 | BOTH_DIFFER |
| 2552 | ShellMapListCW | Shell | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 2553 | CharacterWindow | Shell | 9 | 11 | 9 | 0 | 2 | BOTH_DIFFER |
| 2554 | MenuPlayer | Shell | 31 | 31 | 31 | 0 | 0 | EXACT_MATCH |
| 2555 | MenuCheatsMore | Shell | 10 | 11 | 10 | 0 | 1 | BOTH_DIFFER |
| 2556 | MenuLoadSave | Shell | 8 | 17 | 8 | 0 | 9 | BOTH_DIFFER |
| 2557 | xPatchPageWeapons | Shell | 31 | 37 | 31 | 0 | 6 | BOTH_DIFFER |
| 2558 | BaseMenuBig | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2559 | MenuMain | Shell | 9 | 46 | 9 | 0 | 37 | BOTH_DIFFER |
| 2560 | xPatchPageMain | Shell | 32 | 32 | 32 | 0 | 0 | EXACT_MATCH |
| 2561 | MenuCheatsEvenMore | Shell | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 2564 | DLCListCW | Shell | 3 | 1 | 1 | 2 | 0 | BOTH_DIFFER |
| 2565 | MenuControlsEditGamepad | Shell | 1 | 23 | 1 | 0 | 22 | BOTH_DIFFER |
| 2567 | MenuControls | Shell | 22 | 37 | 22 | 0 | 15 | BOTH_DIFFER |
| 2568 | WorkshopGameMapListPage | Shell | 5 | 7 | 5 | 0 | 2 | BOTH_DIFFER |
| 2569 | WorkshopGameMapListCW | Shell | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2570 | MenuSelectors | Shell | 23 | 46 | 23 | 0 | 23 | BOTH_DIFFER |
| 2571 | DLCTabCW | Shell | 14 | 16 | 14 | 0 | 2 | BOTH_DIFFER |
| 2572 | MenuError | Shell | 3 | 5 | 3 | 0 | 2 | BOTH_DIFFER |
| 2573 | DLCMainCW | Shell | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |

Packages: `Shell` 50.

Selection provenance (canonical keys and original manifest positions) is recorded in the Batch 18 preflight evidence and summarized by the first/last positions above.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 26 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 24 |
| `NEITHER_TREE` | 0 |

STP is primary for the 26 `BOTH_TREES` classes; Kizoky is primary for the 24 Kizoky-only classes. Historical reference evidence is corroboration only, never direct v5100 evidence.

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 76 (26 STP + 50 Kizoky) |
| Statement evidence rows | 1,479 |
| `PARSED` statements | 1,479 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 1,620 |
| Unique `(class_id, tree, name)` triples | 1,620 |

All 76 available source files have a parser run record. No decode failures occurred. No declaration was left `UNPARSED`.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 768 |
| V21 properties | 1,217 |
| Exact matches | 751 |
| DB-only | 17 |
| V21-only | 466 |
| Property detail rows | 1,234 |

Arithmetic:

- `768 = 751 + 17`
- `1,217 = 751 + 466`
- `1,234 = 751 + 17 + 466`

Class classification distribution:

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 21 | 42.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 29 | 58.0% |
| **Total** | **50** | **100.0%** |

## 8. DB-Only Attribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 16 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **17** |

By class:

| Class | DB-only identities |
|---|---:|
| MenuControlsEdit | 9 |
| xPatchPageClassic | 3 |
| DLCListCW | 2 |
| MenuVideo | 2 |
| ShellLookAndFeel | 1 |
| **Total** | **17** |

Evidence summary:

- The 16 `UNRESOLVED_INHERITANCE_HYPOTHESIS` identities are struct-member declarations across four classes: `MenuControlsEdit`, `xPatchPageClassic`, `MenuVideo`, and `DLCListCW`. Exact locators are in `439` and `443`.
- The 26 declaration locators exceed the 16 identities because `MenuControlsEdit` has 17 active declarations (the Kizoky `strLabel` declaration is commented out), `MenuVideo` has 4, `xPatchPageClassic` has 3, and `DLCListCW` has 2.
- The single `SOURCE_TREE_ALTERNATIVE_CONFIRMED` identity is `ShellLookAndFeel.NormalTextColor`, a class-level `var() Color` declaration in both own reference trees at line 22. The parser bundles the first var with preceding `#exec`/comment content and therefore omits it from the class-level scan.
- No DB-only identity was promoted to `PARENT_DECLARED_CONFIRMED`; struct-member flattening remains an inheritance hypothesis without stronger ownership evidence. No identity is `UNEXPLAINED`.

## 9. V21-Only Properties

V21-only properties are source declarations not present in the DB. They are not DB identities and do not require DB-only attribution.

| Class | V21-only |
|---|---:|
| MenuControlsEditGamepad2 | 50 |
| MenuVideo | 50 |
| MenuGameSettings | 48 |
| MenuPerformanceAdvanced | 43 |
| MenuStart | 42 |
| MenuMain | 37 |
| MenuControlsEdit | 23 |
| MenuReticle | 23 |
| MenuSelectors | 23 |
| MenuControlsEditGamepad | 22 |
| MenuAudio | 20 |
| MenuControls | 15 |
| xPatchMenuViewmodels | 11 |
| MenuLoadSave | 9 |
| xPatchMenuBase | 8 |
| xPatchPageClassic | 7 |
| xPatchPageWeapons | 6 |
| ShellInputControl | 4 |
| ShellLookAndFeel | 4 |
| WorkshopStartMatchCW | 4 |
| xPatchMenuWeapons | 4 |
| MenuAchievementList | 3 |
| CharacterWindow | 2 |
| DLCTabCW | 2 |
| MenuError | 2 |
| WorkshopGameMapListPage | 2 |
| MenuCheatsMore | 1 |
| MenuImage | 1 |
| **Total** | **466** |

## 10. Standardized Validation Accounting

All suites were executed separately with actual counts; no count was forced.

<!-- SUITE_TABLE_START -->
| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 64 | 64 | 0 | 0 | 0 |
| D | Historical preservation validation | 16 | 16 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 10 | 10 | 0 | 0 | 0 |
| F | Full sealing harness | 94 | 94 | 0 | 0 | 0 |
| **Total** | **All suites** | **250** | **250** | **0** | **0** | **0** |
<!-- SUITE_TABLE_END -->

## 11. Historical Preservation and Stale Hash

- `225_batch08_canonical_manifest.sha256`: 23/23 entries verified.
- `247_batch09_canonical_manifest.sha256`: 21/21 entries verified.
- `269_batch10_canonical_manifest.sha256`: 21/21 entries verified.
- `292_batch11_canonical_manifest.sha256`: 21/21 entries verified.
- `314_batch12_canonical_manifest.sha256`: 21/21 entries verified.
- `336_batch13_canonical_manifest.sha256`: 21/21 entries verified.
- `358_batch14_canonical_manifest.sha256`: 21/21 entries verified.
- `380_batch15_canonical_manifest.sha256`: 21/21 entries verified.
- `403_batch16_canonical_manifest.sha256`: 21/21 entries verified.
- `425_batch17_canonical_manifest.sha256`: 21/21 entries verified.
- `270_batch10_validation_count_reconciliation.md`: SHA-256 unchanged.
- `381_batch15_parser_tree_run_reconciliation.md`: SHA-256 unchanged.
- No Batch 01-17 artifact was rewritten, normalized, regenerated, or rehashed.

## 12. Integrity Verification

| Item | Value |
|---|---|
| DB SHA-256 | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` |
| Binary SHA-256 | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` |
| BuildID | `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` |
| Binary size | 54,057,265 bytes |
| SQLite `quick_check` | `ok` |
| Parser V2.1 SHA-256 | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` |

## 13. Scratch Cleanup

All work was performed in `/tmp/opencode/phase2d_batch18/`. The scratch directory is removed before completion; no scratch artifacts are left in the project. Final seal verification is executed after scratch cleanup.

## 14. Limitations and Discrepancies

1. **24 KIZOKY_ONLY classes**: no STP reference source is available; evidence is Kizoky-only and labeled accordingly.
2. **26 BOTH_TREES classes**: both own reference trees were parsed; STP is the primary tree.
3. **16 struct-member flattenings** across four classes: `MenuControlsEdit`, `xPatchPageClassic`, `MenuVideo`, and `DLCListCW`; declared in source with 26 exact locators but not class-level vars.
4. **1 direct class-level DB-only identity**: `ShellLookAndFeel.NormalTextColor`, confirmed in both own sources but omitted by Parser V2.1 because the first var is bundled with preceding `#exec`/comment content.
5. **0 UNEXPLAINED DB-only identities**: every DB-only identity has direct source evidence.
6. **466 V21-only properties**: source declarations not present in the DB; they are not DB identities and do not require DB-only attribution.
7. **0 parser-unparsed statements**: all 1,479 statement rows are `PARSED`; no declaration was treated as absent.
8. **Rolling 583-row window**: `440` is not the full universe; the universe is reconciled separately as 900 processed + 233 PENDING = 1,133.
9. **Identity-key wording**: pair-based and distinct-`class_id` counts both equal 1,133 because no class ID spans multiple packages; prior wording is shorthand, not a discrepancy.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 426 | `426_batch18_worklist.csv` | 50 |
| 427 | `427_batch18_frozen_input_manifest.sha256` | 102 entries |
| 428 | `428_batch18_source_resolution.csv` | 50 |
| 429 | `429_batch18_parser_v2_1_evidence.csv` | 76 |
| 430 | `430_batch18_statement_evidence.csv` | 1,479 |
| 431 | `431_batch18_struct_member_evidence.csv` | 1,479 |
| 432 | `432_batch18_stp_inventory.csv` | 50 |
| 433 | `433_batch18_kizoky_inventory.csv` | 50 |
| 434 | `434_batch18_tree_comparison.csv` | 50 |
| 435 | `435_batch18_consolidated_properties.csv` | 50 |
| 436 | `436_batch18_db_reconciliation.csv` | 50 |
| 437 | `437_batch18_property_detail.csv` | 1,234 |
| 438 | `438_batch18_substantive_validation.csv` | 50 |
| 439 | `439_batch18_db_only_attribution.csv` | 17 |
| 440 | `440_batch18_post_remaining_class_manifest.csv` | 583 |
| 441 | `441_batch18_statistical_definitions.md` | Markdown |
| 442 | `442_batch18_closure_report.md` | Markdown |
| 443 | `443_batch18_db_only_attribution_classification_audit.csv` | 17 |
| 444 | `444_batch18_struct_member_statistical_closure.md` | Markdown |
| 445 | `445_batch18_final_archival_addendum.md` | Markdown |
| 446 | `446_batch18_complete_artifact_inventory.csv` | 21 |
| 447 | `447_batch18_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 18: ACCEPTED · COMPLETE AND SEALED**

| State | Value |
|---|---:|
| Processed | **900 / 1,133** |
| Coverage | **79.44%** |
| PENDING | **233** |
| Batches 01-18 | Sealed |
| Batch 19-23 | Not started |
| Phase 3 | Not authorized |

**Mandatory stop enforced.** Batch 19 has not been selected or started, and Phase 3 remains unauthorized.
