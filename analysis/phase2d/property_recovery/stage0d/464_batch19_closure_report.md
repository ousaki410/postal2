# Batch 19 Closure Report

## 1. Executive Summary

- Batch 19 processed exactly **50** verified PENDING identities (`2574`-`2634`).
- The pair-based universe is **1,133**; Batch 19 advances the cumulative total from **900** to **950**, leaving **183** PENDING.
- Source resolution: **27 BOTH_TREES, 0 STP_ONLY, 23 KIZOKY_ONLY, 0 NEITHER_TREE**.
- Parser V2.1 executed **77** tree runs and produced **561** statement rows: **561 PARSED** and **0 UNPARSED**.
- DB/V21 reconciliation: **285 DB properties, 534 V21 properties, 285 exact, 0 DB-only, 249 V21-only**.
- Class classifications: **35 EXACT_MATCH, 0 DB_ONLY, 0 V21_ONLY, 15 BOTH_DIFFER**.
- All **0** DB-only identities require attribution; **0 UNEXPLAINED**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 20 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batches 19-23 and Global Closure.
- Not authorized: Phase 3.
- Historical Batches 01-18 are sealed and immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value |
|---|---:|
| Identity universe, pair key `(class_id, package_id)` | 1,133 |
| Distinct `class_id` with property rows | 1,133 |
| Class IDs associated with more than one package ID | 0 |
| Property rows | 10,354 |
| Processed before Batch 19 | 900 |
| Batch 19 selected | 50 |
| Processed after Batch 19 | 950 |
| PENDING before Batch 19 | 233 |
| PENDING after Batch 19 | 183 |
| Universe check | 950 + 183 = 1,133 |
| Batch 19 overlap with Batches 01-18 | 0 |
| Batch 19 membership in verified PENDING | 50 / 50 |

## 4. Batch 19 Membership

The 50 selected identities are the first 50 `PENDING` rows of `440` in ascending `(class_id, package_id)` order. The 51st PENDING identity is `2635 ACTION_IfShellMenu`.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 2574 | MenuConnecting | Shell | 6 | 8 | 6 | 0 | 2 | BOTH_DIFFER |
| 2576 | ExpansionMenuStart | Shell | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2577 | WorkshopMapListCW | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2578 | MenuAdminGameType | Shell | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 2579 | MenuInput | Shell | 22 | 31 | 22 | 0 | 9 | BOTH_DIFFER |
| 2580 | MenuTheyHateMe | Shell | 4 | 7 | 4 | 0 | 3 | BOTH_DIFFER |
| 2581 | MenuHolidays | Shell | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2582 | MenuSeekrit | Shell | 11 | 25 | 11 | 0 | 14 | BOTH_DIFFER |
| 2583 | ACTION_ShellMenu | Shell | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2585 | WorkshopGameModsPage | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2586 | DebugShellMapListCW_StartNew | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2589 | MenuAdminMessage | Shell | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2590 | ShellSliderControl | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2591 | DLCList | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2592 | AW7MenuNightmare | Shell | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2593 | MenuEula | Shell | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2594 | MenuAdminKickBan | Shell | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 2595 | xPatchCW | Shell | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 2597 | MenuPassword | Shell | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2598 | P2DebugMenu_AWP | Shell | 8 | 63 | 8 | 0 | 55 | BOTH_DIFFER |
| 2599 | ShellHSliderControl | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2600 | MenuUpgrade | Shell | 5 | 7 | 5 | 0 | 2 | BOTH_DIFFER |
| 2601 | MenuDLCLaunch | Shell | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 2603 | P2DebugMenu_AW | Shell | 8 | 63 | 8 | 0 | 55 | BOTH_DIFFER |
| 2604 | P2DebugMenu_P2 | Shell | 8 | 63 | 8 | 0 | 55 | BOTH_DIFFER |
| 2605 | WorkshopGameCW | Shell | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2606 | MenuMulti | Shell | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 2607 | MenuImageBuy | Shell | 6 | 8 | 6 | 0 | 2 | BOTH_DIFFER |
| 2608 | MenuImageBusted | Shell | 6 | 8 | 6 | 0 | 2 | BOTH_DIFFER |
| 2610 | MenuAdminLogin | Shell | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 2611 | MenuDisconnectConfirmation | Shell | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2612 | ShellTrigger | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2613 | MenuQuitExitConfirmation | Shell | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2614 | MenuControlsEditAdvTeamSay | Shell | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2615 | MenuControlsEditAdvSay | Shell | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2616 | MenuDemoArrested | Shell | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2617 | MenuPerformanceWizard | Shell | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 2618 | MenuDemoTimedOut | Shell | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2619 | MenuDifficultyPatch | Shell | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2620 | MenuEnhanced | Shell | 4 | 6 | 4 | 0 | 2 | BOTH_DIFFER |
| 2621 | MenuOptions | Shell | 8 | 30 | 8 | 0 | 22 | BOTH_DIFFER |
| 2622 | MenuGame | Shell | 12 | 27 | 12 | 0 | 15 | BOTH_DIFFER |
| 2623 | xPatchMenuWelcome | Shell | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2626 | MenuImageH2P | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2627 | MenuControlsEditMulti | Shell | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 2628 | P2DebugMenu_Main | Shell | 12 | 12 | 12 | 0 | 0 | EXACT_MATCH |
| 2629 | MenuGameMulti | Shell | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 2631 | MenuGameMode | Shell | 1 | 8 | 1 | 0 | 7 | BOTH_DIFFER |
| 2632 | MenuSave | Shell | 5 | 9 | 5 | 0 | 4 | BOTH_DIFFER |
| 2634 | MenuAdmin | Shell | 14 | 14 | 14 | 0 | 0 | EXACT_MATCH |

Packages: `Shell` 50.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 27 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 23 |
| `NEITHER_TREE` | 0 |

STP is primary for the 27 `BOTH_TREES` classes; Kizoky is primary for the 23 Kizoky-only classes. Historical reference evidence is corroboration only, never direct v5100 evidence.

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 77 (27 STP + 50 Kizoky) |
| Statement evidence rows | 561 |
| `PARSED` statements | 561 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 713 |
| Unique `(class_id, tree, name)` triples | 713 |

All 77 available source files have a parser run record. No decode failures occurred.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 285 |
| V21 properties | 534 |
| Exact matches | 285 |
| DB-only | 0 |
| V21-only | 249 |
| Property detail rows | 534 |

Arithmetic:

- `285 = 285 + 0`
- `534 = 285 + 249`
- `534 = 285 + 0 + 249`

## 8. DB-Only Attribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 0 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **0** |

No DB-only identity exists in Batch 19. Every DB property is present in the Parser V2.1 class-level name union.

## 9. V21-Only Properties

V21-only properties are source declarations not present in the DB. They are not DB identities and do not require DB-only attribution.

| Class | V21-only |
|---|---:|
| P2DebugMenu_AW | 55 |
| P2DebugMenu_AWP | 55 |
| P2DebugMenu_P2 | 55 |
| MenuOptions | 22 |
| MenuGame | 15 |
| MenuSeekrit | 14 |
| MenuInput | 9 |
| MenuGameMode | 7 |
| MenuSave | 4 |
| MenuTheyHateMe | 3 |
| MenuConnecting | 2 |
| MenuEnhanced | 2 |
| MenuImageBusted | 2 |
| MenuImageBuy | 2 |
| MenuUpgrade | 2 |
| **Total** | **249** |

## 10. Standardized Validation Accounting

All suites were executed separately with actual counts; no count was forced.

<!-- SUITE_TABLE_START -->
| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 129 | 129 | 0 | 0 | 0 |
| D | Historical preservation validation | 17 | 17 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 10 | 10 | 0 | 0 | 0 |
| F | Full sealing harness | 94 | 94 | 0 | 0 | 0 |
| **Total** | **All suites** | **316** | **316** | **0** | **0** | **0** |
<!-- SUITE_TABLE_END -->

## 11. Historical Preservation and Stale Hash

- `225_batch08_canonical_manifest.sha256`: verified.
- `247_batch09_canonical_manifest.sha256`: verified.
- `269_batch10_canonical_manifest.sha256`: verified.
- `292_batch11_canonical_manifest.sha256`: verified.
- `314_batch12_canonical_manifest.sha256`: verified.
- `336_batch13_canonical_manifest.sha256`: verified.
- `358_batch14_canonical_manifest.sha256`: verified.
- `380_batch15_canonical_manifest.sha256`: verified.
- `403_batch16_canonical_manifest.sha256`: verified.
- `425_batch17_canonical_manifest.sha256`: verified.
- `447_batch18_canonical_manifest.sha256`: verified.
- `270_batch10_validation_count_reconciliation.md`: SHA-256 unchanged.
- `381_batch15_parser_tree_run_reconciliation.md`: SHA-256 unchanged.
- No Batch 01-18 artifact was rewritten, normalized, regenerated, or rehashed.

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

All work was performed in `/tmp/opencode/phase2d_batch19/`. The scratch directory is removed before completion; final seal verification is executed after cleanup.

## 14. Limitations and Discrepancies

1. **23 KIZOKY_ONLY classes**: no STP reference source is available; evidence is Kizoky-only and labeled accordingly.
2. **27 BOTH_TREES classes**: both own reference trees were parsed; STP is the primary tree.
3. **0 DB-only identities**: no DB-only attribution is required.
4. **249 V21-only properties**: source declarations not present in the DB; they are not DB identities and do not require DB-only attribution.
5. **0 parser-unparsed statements**: all 561 statement rows are `PARSED`.
6. **Rolling 533-row window**: `462` is not the full universe; the universe is reconciled separately as 950 processed + 183 PENDING = 1,133.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 448 | `448_batch19_worklist.csv` | 50 |
| 449 | `449_batch19_frozen_input_manifest.sha256` | 103 entries |
| 450 | `450_batch19_source_resolution.csv` | 50 |
| 451 | `451_batch19_parser_v2_1_evidence.csv` | 77 |
| 452 | `452_batch19_statement_evidence.csv` | 561 |
| 453 | `453_batch19_struct_member_evidence.csv` | 561 |
| 454 | `454_batch19_stp_inventory.csv` | 50 |
| 455 | `455_batch19_kizoky_inventory.csv` | 50 |
| 456 | `456_batch19_tree_comparison.csv` | 50 |
| 457 | `457_batch19_consolidated_properties.csv` | 50 |
| 458 | `458_batch19_db_reconciliation.csv` | 50 |
| 459 | `459_batch19_property_detail.csv` | 534 |
| 460 | `460_batch19_substantive_validation.csv` | 50 |
| 461 | `461_batch19_db_only_attribution.csv` | 0 |
| 462 | `462_batch19_post_remaining_class_manifest.csv` | 533 |
| 463 | `463_batch19_statistical_definitions.md` | Markdown |
| 464 | `464_batch19_closure_report.md` | Markdown |
| 465 | `465_batch19_db_only_attribution_classification_audit.csv` | 0 |
| 466 | `466_batch19_struct_member_statistical_closure.md` | Markdown |
| 467 | `467_batch19_final_archival_addendum.md` | Markdown |
| 468 | `468_batch19_complete_artifact_inventory.csv` | 21 |
| 469 | `469_batch19_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 19: ACCEPTED · COMPLETE AND SEALED**

| State | Value |
|---|---:|
| Processed | **950 / 1,133** |
| Coverage | **83.85%** |
| PENDING | **183** |
| Batches 01-19 | Sealed |
| Batches 20-23 | Not started |
| Phase 3 | Not authorized |

**Mandatory sequencing enforced.** Batch 20 has not been started, and Phase 3 remains unauthorized.
