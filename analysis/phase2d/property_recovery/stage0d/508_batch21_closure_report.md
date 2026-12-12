# Batch 21 Closure Report

## 1. Executive Summary

- Batch 21 processed exactly **50** verified PENDING identities (`2715`-`2783`).
- The pair-based universe is **1,133**; Batch 21 advances the cumulative total from **1000** to **1050**, leaving **83** PENDING.
- Source resolution: **50 BOTH_TREES, 0 STP_ONLY, 0 KIZOKY_ONLY, 0 NEITHER_TREE**.
- Parser V2.1 executed **100** tree runs and produced **717** statement rows: **717 PARSED** and **0 UNPARSED**.
- DB/V21 reconciliation: **373 DB properties, 381 V21 properties, 351 exact, 22 DB-only, 30 V21-only**.
- Class classifications: **40 EXACT_MATCH, 1 DB_ONLY, 0 V21_ONLY, 9 BOTH_DIFFER**.
- All **22** DB-only identities have exactly one approved classification: **1 SOURCE_TREE_ALTERNATIVE_CONFIRMED, 21 UNEXPLAINED, 0 UNRESOLVED_INHERITANCE_HYPOTHESIS**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 22 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batches 19-23 and Global Closure.
- Not authorized: Phase 3.
- Historical Batches 01-20 are sealed and immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value |
|---|---:|
| Identity universe, pair key `(class_id, package_id)` | 1,133 |
| Distinct `class_id` with property rows | 1,133 |
| Class IDs associated with more than one package ID | 0 |
| Property rows | 10,354 |
| Processed before Batch 21 | 1000 |
| Batch 21 selected | 50 |
| Processed after Batch 21 | 1050 |
| PENDING before Batch 21 | 133 |
| PENDING after Batch 21 | 83 |
| Universe check | 1050 + 83 = 1,133 |
| Batch 21 overlap with Batches 01-20 | 0 |
| Batch 21 membership in verified PENDING | 50 / 50 |

## 4. Batch 21 Membership

The 50 selected identities are the first 50 `PENDING` rows of `484` in ascending `(class_id, package_id)` order. The 51st PENDING identity is `2784 UTStartGameCW`.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 2715 | UBrowserGSpyFact | UBrowser | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2717 | UBrowserUpdateServerLink | UBrowser | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2718 | UBrowserScreenshotCW | UBrowser | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2719 | UBrowserLocalFact | UBrowser | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2720 | UBrowserGSpyLink | UBrowser | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 2721 | UBrowserHTTPLink | UBrowser | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 2722 | UBrowserLocalLink | UBrowser | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2723 | UBrowserRootWindow | UBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2724 | UBrowserOpenWindow | UBrowser | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2725 | UBrowserEditFavoriteWindow | UBrowser | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2726 | UBrowserRulesGrid | UBrowser | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2727 | UBrowserGSpyBanner | UBrowser | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2728 | UBrowserBrowserButton | UBrowser | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2729 | UBrowserIRCWindow | UBrowser | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2730 | UBrowserRightClickAdminMenu | UBrowser | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2732 | UBrowserBannerAd | UBrowser | 1 | 0 | 0 | 1 | 0 | DB_ONLY |
| 2733 | UBrowserIRCSystemMenu | UBrowser | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 2735 | UBrowserIRCChannelMenu | UBrowser | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2736 | UBrowserBannerBar | UBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2737 | UBrowserIRCPrivateMenu | UBrowser | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2740 | UDebugMapList | UDebugMenu | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2741 | UDebugVideoClient | UDebugMenu | 17 | 21 | 17 | 0 | 4 | BOTH_DIFFER |
| 2742 | UDebugOpenCW | UDebugMenu | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2744 | UDebugMapListCW | UDebugMenu | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2745 | UDebugMenuBar | UDebugMenu | 1 | 17 | 1 | 0 | 16 | BOTH_DIFFER |
| 2746 | UDebugRootWindow | UDebugMenu | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2747 | UDebugOpenWindow | UDebugMenu | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2752 | UTBrowserServerList | UTBrowser | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 2753 | UMenuMutatorList | UTBrowser | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2755 | UMenuTeamBannerWindow | UTBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2756 | UMenuMapList | UTBrowser | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2758 | UTBotConfigCW | UTBrowser | 21 | 18 | 18 | 3 | 0 | BOTH_DIFFER |
| 2759 | UMenuGameSettingsBase | UTBrowser | 18 | 9 | 9 | 9 | 0 | BOTH_DIFFER |
| 2760 | UMenuScreenshotCW | UTBrowser | 5 | 7 | 5 | 0 | 2 | BOTH_DIFFER |
| 2761 | UMenuServerSetupPage | UTBrowser | 40 | 31 | 31 | 9 | 0 | BOTH_DIFFER |
| 2762 | UMenuTeamsCW | UTBrowser | 31 | 31 | 31 | 0 | 0 | EXACT_MATCH |
| 2763 | UTBrowserServerGrid | UTBrowser | 12 | 16 | 12 | 0 | 4 | BOTH_DIFFER |
| 2764 | UMenuStartMatchClientWindow | UTBrowser | 14 | 16 | 14 | 0 | 2 | BOTH_DIFFER |
| 2765 | UMenuRosterCW | UTBrowser | 21 | 21 | 21 | 0 | 0 | EXACT_MATCH |
| 2767 | UMenuMutatorFrameCW | UTBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2768 | UTServerSetupPage | UTBrowser | 19 | 19 | 19 | 0 | 0 | EXACT_MATCH |
| 2769 | UMenuMapListCW | UTBrowser | 13 | 13 | 13 | 0 | 0 | EXACT_MATCH |
| 2772 | UTSettingsCWindow | UTBrowser | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 2773 | UTTeamSettingsCWindow | UTBrowser | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 2774 | UTTDMSettingsCWindow | UTBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2775 | UMenuMutatorCW | UTBrowser | 21 | 21 | 21 | 0 | 0 | EXACT_MATCH |
| 2777 | UTDMSettingsCWindow | UTBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2780 | UMenuMapListFrameCW | UTBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2782 | ngWorldSecretClient | UTBrowser | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 2783 | UTMenuBotmatchCW | UTBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |

Packages: `UTBrowser` 23, `UBrowser` 20, `UDebugMenu` 7.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 50 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 0 |
| `NEITHER_TREE` | 0 |

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 100 (50 STP + 50 Kizoky) |
| Statement evidence rows | 717 |
| `PARSED` statements | 717 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 754 |
| Unique `(class_id, tree, name)` triples | 754 |
| Classes with at least one parsed var statement | 49 / 50 |

`UBrowserBannerAd` returned 0 parsed statements because its first statement follows an `#exec TEXTURE IMPORT` directive. The direct declaration `var string URL;` is confirmed in both reference trees and is recorded as `SOURCE_TREE_ALTERNATIVE_CONFIRMED` in `505`.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 373 |
| V21 properties | 381 |
| Exact matches | 351 |
| DB-only | 22 |
| V21-only | 30 |
| Property detail rows | 403 |

Arithmetic:

- `373 = 351 + 22`
- `381 = 351 + 30`
- `403 = 351 + 22 + 30`

## 8. DB-Only Attribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 0 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 21 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **22** |

By class:
| UMenuGameSettingsBase | 9 |
| UMenuServerSetupPage | 9 |
| UTBotConfigCW | 3 |
| UBrowserBannerAd | 1 |
| **Total** | **22** |

The single confirmed item is `UBrowserBannerAd.URL`: both reference trees declare `var string URL;` at line 8, but Parser V2.1 bundles the first statement with the preceding `#exec TEXTURE IMPORT` directive and returns no statement for the file. This is a parser limitation, not a source ambiguity.

The 21 `UNEXPLAINED` items are `UTBotConfigCW` (3), `UMenuGameSettingsBase` (9), and `UMenuServerSetupPage` (9). Their declarations occur only inside block comments in both v1407 reference trees. Their names and `raw_declaration` text are present in the compiled `UTBrowser.u` package and in the DB, so they are genuine compiled properties rather than importer false positives; the active source provenance in the reference trees remains unresolved. They are retained as `UNEXPLAINED` and are not forced into a confirmed class.

## 9. V21-Only Properties

| Class | V21-only |
|---|---:|
| UDebugMenuBar | 16 |
| UDebugVideoClient | 4 |
| UTBrowserServerGrid | 4 |
| UMenuScreenshotCW | 2 |
| UMenuStartMatchClientWindow | 2 |
| UTBrowserServerList | 2 |
| **Total** | **30** |

These are source declarations absent from the DB; they are not DB identities and do not require DB-only attribution.

## 10. Standardized Validation Accounting

All suites were executed separately with actual counts; no count was forced.

<!-- SUITE_TABLE_START -->
| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 155 | 155 | 0 | 0 | 0 |
| D | Historical preservation validation | 20 | 20 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 11 | 11 | 0 | 0 | 0 |
| F | Full sealing harness | 94 | 94 | 0 | 0 | 0 |
| **Total** | **All suites** | **346** | **346** | **0** | **0** | **0** |
<!-- SUITE_TABLE_END -->

## 11. Historical Preservation

- `225`, `247`, `269`, `292`, `314`, `336`, `358`, `380`, `403`, `425`, `447`, `469`, `491` canonical manifests verified.
- `270`, `381`, `418`, `440`, `462` stale hashes preserved.
- No Batch 01-20 artifact was rewritten, normalized, regenerated, or rehashed.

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

All work was performed in `/tmp/opencode/phase2d_batch21/`. The scratch directory is removed before completion; final seal verification is executed after cleanup.

## 14. Limitations and Discrepancies

1. **50 BOTH_TREES classes**: both own reference trees were parsed; STP is the primary tree.
2. **1 parser limitation**: `UBrowserBannerAd` returned 0 statements because of the preceding `#exec` directive; `URL` is confirmed by direct source inspection and classified `SOURCE_TREE_ALTERNATIVE_CONFIRMED`.
3. **21 UNEXPLAINED DB-only properties**: declarations occur only inside block comments in both v1407 trees; the compiled `UTBrowser.u` package and DB confirm the properties, but active source provenance remains unresolved.
4. **30 V21-only properties**: source declarations not present in the DB; they are not DB identities and do not require DB-only attribution.
5. **0 parser-unparsed statements**: all 717 statement rows are `PARSED`.
6. **Rolling 433-row window**: `506` is not the full universe; the universe is reconciled separately as 1050 processed + 83 PENDING = 1,133.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 492 | `492_batch21_worklist.csv` | 50 |
| 493 | `493_batch21_frozen_input_manifest.sha256` | 147 entries |
| 494 | `494_batch21_source_resolution.csv` | 50 |
| 495 | `495_batch21_parser_v2_1_evidence.csv` | 100 |
| 496 | `496_batch21_statement_evidence.csv` | 717 |
| 497 | `497_batch21_struct_member_evidence.csv` | 717 |
| 498 | `498_batch21_stp_inventory.csv` | 50 |
| 499 | `499_batch21_kizoky_inventory.csv` | 50 |
| 500 | `500_batch21_tree_comparison.csv` | 50 |
| 501 | `501_batch21_consolidated_properties.csv` | 50 |
| 502 | `502_batch21_db_reconciliation.csv` | 50 |
| 503 | `503_batch21_property_detail.csv` | 403 |
| 504 | `504_batch21_substantive_validation.csv` | 50 |
| 505 | `505_batch21_db_only_attribution.csv` | 22 |
| 506 | `506_batch21_post_remaining_class_manifest.csv` | 433 |
| 507 | `507_batch21_statistical_definitions.md` | Markdown |
| 508 | `508_batch21_closure_report.md` | Markdown |
| 509 | `509_batch21_db_only_attribution_classification_audit.csv` | 22 |
| 510 | `510_batch21_struct_member_statistical_closure.md` | Markdown |
| 511 | `511_batch21_final_archival_addendum.md` | Markdown |
| 512 | `512_batch21_complete_artifact_inventory.csv` | 21 |
| 513 | `513_batch21_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 21: ACCEPTED · COMPLETE AND SEALED**

| State | Value |
|---|---:|
| Processed | **1050 / 1,133** |
| Coverage | **92.67%** |
| PENDING | **83** |
| Batches 01-21 | Sealed |
| Batches 22-23 | Not started |
| Phase 3 | Not authorized |

**Mandatory sequencing enforced.** Batch 22 has not been started, and Phase 3 remains unauthorized.
