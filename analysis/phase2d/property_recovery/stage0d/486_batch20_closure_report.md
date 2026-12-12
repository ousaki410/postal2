# Batch 20 Closure Report

## 1. Executive Summary

- Batch 20 processed exactly **50** verified PENDING identities (`2635`-`2714`).
- The pair-based universe is **1,133**; Batch 20 advances the cumulative total from **950** to **1000**, leaving **133** PENDING.
- Source resolution: **47 BOTH_TREES, 0 STP_ONLY, 3 KIZOKY_ONLY, 0 NEITHER_TREE**.
- Parser V2.1 executed **97** tree runs and produced **818** statement rows: **818 PARSED** and **0 UNPARSED**.
- DB/V21 reconciliation: **403 DB properties, 431 V21 properties, 402 exact, 1 DB-only, 29 V21-only**.
- Class classifications: **43 EXACT_MATCH, 0 DB_ONLY, 0 V21_ONLY, 7 BOTH_DIFFER**.
- All **1** DB-only identity has exactly one approved classification: **1 UNRESOLVED_INHERITANCE_HYPOTHESIS, 0 UNEXPLAINED**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 21 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batches 19-23 and Global Closure.
- Not authorized: Phase 3.
- Historical Batches 01-19 are sealed and immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value |
|---|---:|
| Identity universe, pair key `(class_id, package_id)` | 1,133 |
| Distinct `class_id` with property rows | 1,133 |
| Class IDs associated with more than one package ID | 0 |
| Property rows | 10,354 |
| Processed before Batch 20 | 950 |
| Batch 20 selected | 50 |
| Processed after Batch 20 | 1000 |
| PENDING before Batch 20 | 183 |
| PENDING after Batch 20 | 133 |
| Universe check | 1000 + 133 = 1,133 |
| Batch 20 overlap with Batches 01-19 | 0 |
| Batch 20 membership in verified PENDING | 50 / 50 |

## 4. Batch 20 Membership

The 50 selected identities are the first 50 `PENDING` rows of `462` in ascending `(class_id, package_id)` order. The 51st PENDING identity is `2715 UBrowserGSpyFact`.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 2635 | ACTION_IfShellMenu | Shell | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2638 | MenuImageDemoDone | Shell | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2639 | MenuImageDemoExplain | Shell | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2641 | MenuPerformance | Shell | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2645 | MenuPurgeWorkshopConfirmation | Shell | 3 | 5 | 3 | 0 | 2 | BOTH_DIFFER |
| 2650 | MenuControlsEditActions | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2652 | MenuControlsEditDisplay | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2653 | MenuControlsEditInv | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2654 | MenuControlsEditMisc | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2655 | MenuControlsEditMovement | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2656 | MenuControlsEditWeapons | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2657 | MenuControlsEditWeapons2 | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2660 | SubActionSceneProps | Shell | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2667 | WorkshopMapListFrameCW | Shell | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2669 | SubActionTitle | Shell | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2674 | CameraTitle | Shell | 5 | 6 | 5 | 0 | 1 | BOTH_DIFFER |
| 2675 | CameraText | Shell | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 2677 | UBrowserPageWindow | UBrowser | 21 | 21 | 21 | 0 | 0 | EXACT_MATCH |
| 2678 | UBrowserServerListWindow | UBrowser | 59 | 60 | 59 | 0 | 1 | BOTH_DIFFER |
| 2679 | UBrowserServerPing | UBrowser | 45 | 45 | 45 | 0 | 0 | EXACT_MATCH |
| 2680 | UBrowserIRCPageBase | UBrowser | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 2681 | UBrowserIRCSystemPage | UBrowser | 16 | 16 | 16 | 0 | 0 | EXACT_MATCH |
| 2682 | UBrowserPlayerList | UBrowser | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 2683 | UBrowserIRCChannelPage | UBrowser | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2684 | UBrowserBufferedTCPLink | UBrowser | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 2685 | UBrowserIRCLink | UBrowser | 17 | 17 | 17 | 0 | 0 | EXACT_MATCH |
| 2686 | UBrowserSupersetList | UBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2687 | UBrowserSubsetList | UBrowser | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2688 | UBrowserIRCUserList | UBrowser | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2690 | UBrowserServerGrid | UBrowser | 8 | 19 | 7 | 1 | 12 | BOTH_DIFFER |
| 2691 | UBrowserMainWindow | UBrowser | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2692 | UBrowserRulesList | UBrowser | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2694 | UBrowserIRCPrivPage | UBrowser | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2695 | UBrowserInfoClientWindow | UBrowser | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2696 | UBrowserRightClickMenu | UBrowser | 14 | 14 | 14 | 0 | 0 | EXACT_MATCH |
| 2697 | UBrowserIRCSetupClient | UBrowser | 29 | 29 | 29 | 0 | 0 | EXACT_MATCH |
| 2698 | UBrowserOpenCW | UBrowser | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2699 | UBrowserServerListFactory | UBrowser | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2700 | UBrowserInfoWindow | UBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2701 | UBrowserMainClientWindow | UBrowser | 12 | 18 | 12 | 0 | 6 | BOTH_DIFFER |
| 2702 | MenuWrappedTextControl | UBrowser | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 2703 | UBrowserFavoritesFact | UBrowser | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2705 | UBrowserHTTPClient | UBrowser | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 2706 | UBrowserEditFavoriteCW | UBrowser | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 2707 | UBrowserInfoMenu | UBrowser | 3 | 5 | 3 | 0 | 2 | BOTH_DIFFER |
| 2708 | UBrowserHTTPFact | UBrowser | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2709 | UBrowserPlayerGrid | UBrowser | 11 | 16 | 11 | 0 | 5 | BOTH_DIFFER |
| 2710 | UBrowserUpdateServerTextArea | UBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2711 | UBrowserSubsetFact | UBrowser | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 2714 | UBrowserUpdateServerWindow | UBrowser | 12 | 12 | 12 | 0 | 0 | EXACT_MATCH |

Packages: `UBrowser` 33, `Shell` 17.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 47 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 3 |
| `NEITHER_TREE` | 0 |

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 97 (47 STP + 50 Kizoky) |
| Statement evidence rows | 818 |
| `PARSED` statements | 818 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 851 |
| Unique `(class_id, tree, name)` triples | 851 |

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 403 |
| V21 properties | 431 |
| Exact matches | 402 |
| DB-only | 1 |
| V21-only | 29 |
| Property detail rows | 432 |

Arithmetic:

- `403 = 402 + 1`
- `431 = 402 + 29`
- `432 = 402 + 1 + 29`

## 8. DB-Only Attribution

| Classification | Count |
|---|---:|
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 1 |
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **1** |

By class:
| UBrowserServerGrid | 1 |
| **Total** | **1** |

## 9. V21-Only Properties

| Class | V21-only |
|---|---:|
| UBrowserServerGrid | 12 |
| UBrowserMainClientWindow | 6 |
| UBrowserPlayerGrid | 5 |
| MenuPurgeWorkshopConfirmation | 2 |
| UBrowserInfoMenu | 2 |
| CameraTitle | 1 |
| UBrowserServerListWindow | 1 |
| **Total** | **29** |

## 10. Standardized Validation Accounting

All suites were executed separately with actual counts; no count was forced.

<!-- SUITE_TABLE_START -->
| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 149 | 149 | 0 | 0 | 0 |
| D | Historical preservation validation | 19 | 19 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 10 | 10 | 0 | 0 | 0 |
| F | Full sealing harness | 94 | 94 | 0 | 0 | 0 |
| **Total** | **All suites** | **338** | **338** | **0** | **0** | **0** |
<!-- SUITE_TABLE_END -->

## 11. Historical Preservation

- `225`, `247`, `269`, `292`, `314`, `336`, `358`, `380`, `403`, `425`, `447`, `469` canonical manifests verified.
- `270`, `381`, `418`, `440`, `462` stale hashes preserved.
- No Batch 01-19 artifact was rewritten, normalized, regenerated, or rehashed.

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

All work was performed in `/tmp/opencode/phase2d_batch20/`. The scratch directory is removed before completion; final seal verification is executed after cleanup.

## 14. Limitations and Discrepancies

1. **3 KIZOKY_ONLY classes**: no STP reference source is available; evidence is Kizoky-only and labeled accordingly.
2. **47 BOTH_TREES classes**: both own reference trees were parsed; STP is the primary tree.
3. **1 DB-only struct-member identity**: `UBrowserServerGrid` remains `UNRESOLVED_INHERITANCE_HYPOTHESIS`.
4. **29 V21-only properties**: source declarations not present in the DB; they are not DB identities and do not require DB-only attribution.
5. **0 parser-unparsed statements**: all 818 statement rows are `PARSED`.
6. **Rolling 483-row window**: `484` is not the full universe; the universe is reconciled separately as 1000 processed + 133 PENDING = 1,133.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 470 | `470_batch20_worklist.csv` | 50 |
| 471 | `471_batch20_frozen_input_manifest.sha256` | 123 entries |
| 472 | `472_batch20_source_resolution.csv` | 50 |
| 473 | `473_batch20_parser_v2_1_evidence.csv` | 97 |
| 474 | `474_batch20_statement_evidence.csv` | 818 |
| 475 | `475_batch20_struct_member_evidence.csv` | 818 |
| 476 | `476_batch20_stp_inventory.csv` | 50 |
| 477 | `477_batch20_kizoky_inventory.csv` | 50 |
| 478 | `478_batch20_tree_comparison.csv` | 50 |
| 479 | `479_batch20_consolidated_properties.csv` | 50 |
| 480 | `480_batch20_db_reconciliation.csv` | 50 |
| 481 | `481_batch20_property_detail.csv` | 432 |
| 482 | `482_batch20_substantive_validation.csv` | 50 |
| 483 | `483_batch20_db_only_attribution.csv` | 1 |
| 484 | `484_batch20_post_remaining_class_manifest.csv` | 483 |
| 485 | `485_batch20_statistical_definitions.md` | Markdown |
| 486 | `486_batch20_closure_report.md` | Markdown |
| 487 | `487_batch20_db_only_attribution_classification_audit.csv` | 1 |
| 488 | `488_batch20_struct_member_statistical_closure.md` | Markdown |
| 489 | `489_batch20_final_archival_addendum.md` | Markdown |
| 490 | `490_batch20_complete_artifact_inventory.csv` | 21 |
| 491 | `491_batch20_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 20: ACCEPTED · COMPLETE AND SEALED**

| State | Value |
|---|---:|
| Processed | **1000 / 1,133** |
| Coverage | **88.26%** |
| PENDING | **133** |
| Batches 01-20 | Sealed |
| Batches 21-23 | Not started |
| Phase 3 | Not authorized |

**Mandatory sequencing enforced.** Batch 21 has not been started, and Phase 3 remains unauthorized.
