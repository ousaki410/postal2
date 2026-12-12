# Batch 22 Closure Report

## 1. Executive Summary

- Batch 22 processed exactly **50** verified PENDING identities (`2784`-`2867`).
- The pair-based universe is **1,133**; Batch 22 advances the cumulative total from **1050** to **1100**, leaving **33** PENDING.
- Source resolution: **50 BOTH_TREES, 0 STP_ONLY, 0 KIZOKY_ONLY, 0 NEITHER_TREE**.
- Parser V2.1 executed **100** tree runs and produced **1080** statement rows: **1080 PARSED** and **0 UNPARSED**.
- DB/V21 reconciliation: **525 DB properties, 583 V21 properties, 511 exact, 14 DB-only, 72 V21-only**.
- Class classifications: **33 EXACT_MATCH, 0 DB_ONLY, 0 V21_ONLY, 17 BOTH_DIFFER**.
- All **14** DB-only identities have exactly one approved classification: **5 SOURCE_TREE_ALTERNATIVE_CONFIRMED, 8 UNRESOLVED_INHERITANCE_HYPOTHESIS, 1 UNEXPLAINED**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 23 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batches 19-23 and Global Closure.
- Not authorized: Phase 3.
- Historical Batches 01-21 are sealed and immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value |
|---|---:|
| Identity universe, pair key `(class_id, package_id)` | 1,133 |
| Distinct `class_id` with property rows | 1,133 |
| Class IDs associated with more than one package ID | 0 |
| Property rows | 10,354 |
| Processed before Batch 22 | 1050 |
| Batch 22 selected | 50 |
| Processed after Batch 22 | 1100 |
| PENDING before Batch 22 | 83 |
| PENDING after Batch 22 | 33 |
| Universe check | 1100 + 33 = 1,133 |
| Batch 22 overlap with Batches 01-21 | 0 |
| Batch 22 membership in verified PENDING | 50 / 50 |

## 4. Batch 22 Membership

The 50 selected identities are the first 50 `PENDING` rows of `506` in ascending `(class_id, package_id)` order. The 51st PENDING identity is `2868 UWindowMessageBox`.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 2784 | UTStartGameCW | UTBrowser | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2786 | UMenuStartGameClientWindow | UTBrowser | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2790 | UMenuMutatorWindow | UTBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2791 | UMenuMapListWindow | UTBrowser | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2816 | UTServerAdmin | UTServerAdmin | 42 | 42 | 42 | 0 | 0 | EXACT_MATCH |
| 2817 | UTServerAdminSpectator | UTServerAdmin | 11 | 9 | 7 | 4 | 2 | BOTH_DIFFER |
| 2820 | WebRequest | UWeb | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2821 | WebConnection | UWeb | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 2822 | WebApplication | UWeb | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2824 | WebServer | UWeb | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 2827 | UWindowWindow | UWindow | 46 | 50 | 41 | 5 | 9 | BOTH_DIFFER |
| 2828 | UWindowList | UWindow | 15 | 15 | 15 | 0 | 0 | EXACT_MATCH |
| 2829 | UWindowRootWindow | UWindow | 22 | 39 | 21 | 1 | 18 | BOTH_DIFFER |
| 2830 | UWindowLookAndFeel | UWindow | 63 | 62 | 62 | 1 | 0 | BOTH_DIFFER |
| 2831 | UWindowVScrollbar | UWindow | 11 | 13 | 11 | 0 | 2 | BOTH_DIFFER |
| 2832 | UWindowTabControlItem | UWindow | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 2833 | UWindowPulldownMenuItem | UWindow | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 2834 | UWindowDialogControl | UWindow | 11 | 16 | 11 | 0 | 5 | BOTH_DIFFER |
| 2835 | UWindowComboControl | UWindow | 11 | 15 | 11 | 0 | 4 | BOTH_DIFFER |
| 2836 | UWindowDynamicTextRow | UWindow | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2837 | UWindowMenuBarItem | UWindow | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2838 | UWindowPageControlPage | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2839 | WindowConsole | UWindow | 25 | 35 | 25 | 0 | 10 | BOTH_DIFFER |
| 2840 | UWindowFramedWindow | UWindow | 16 | 20 | 16 | 0 | 4 | BOTH_DIFFER |
| 2841 | UWindowButton | UWindow | 5 | 15 | 5 | 0 | 10 | BOTH_DIFFER |
| 2843 | UWindowListControl | UWindow | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2844 | UWindowPulldownMenu | UWindow | 7 | 6 | 6 | 1 | 0 | BOTH_DIFFER |
| 2845 | UWindowHTMLTextRow | UWindow | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2846 | UWindowComboListItem | UWindow | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2847 | UWindowWin95LookAndFeel | UWindow | 20 | 19 | 19 | 1 | 0 | BOTH_DIFFER |
| 2848 | UWindowEditControl | UWindow | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 2849 | UWindowHScrollbar | UWindow | 11 | 13 | 11 | 0 | 2 | BOTH_DIFFER |
| 2850 | UWindowComboList | UWindow | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 2851 | UWindowEditBox | UWindow | 21 | 21 | 21 | 0 | 0 | EXACT_MATCH |
| 2852 | UWindowDynamicTextArea | UWindow | 18 | 20 | 18 | 0 | 2 | BOTH_DIFFER |
| 2853 | UWindowHTMLTextArea | UWindow | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2854 | UWindowTabControlTabArea | UWindow | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 2855 | UWindowMenuBar | UWindow | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2856 | UWindowGrid | UWindow | 12 | 12 | 12 | 0 | 0 | EXACT_MATCH |
| 2857 | UWindowTabControl | UWindow | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 2858 | UWindowURLTextArea | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2859 | UWindowRadioButton | UWindow | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2860 | UWindowListBoxItem | UWindow | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2861 | UWindowGridColumn | UWindow | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2862 | UWindowBitmap | UWindow | 7 | 9 | 7 | 0 | 2 | BOTH_DIFFER |
| 2863 | UWindowClientWindow | UWindow | 4 | 3 | 3 | 1 | 0 | BOTH_DIFFER |
| 2864 | UWindowDialogClientWindow | UWindow | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2865 | UWindowPageWindow | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2866 | UWindowHotkeyWindowList | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2867 | UWindowListBox | UWindow | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |

Packages: `UWindow` 40, `UTBrowser` 4, `UWeb` 4, `UTServerAdmin` 2.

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
| Statement evidence rows | 1080 |
| `PARSED` statements | 1080 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 1150 |
| Unique `(class_id, tree, name)` triples | 1150 |
| Classes with at least one parsed var statement | 50 / 50 |

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 525 |
| V21 properties | 583 |
| Exact matches | 511 |
| DB-only | 14 |
| V21-only | 72 |
| Property detail rows | 597 |

Arithmetic:

- `525 = 511 + 14`
- `583 = 511 + 72`
- `597 = 511 + 14 + 72`

## 8. DB-Only Attribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 5 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 8 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 1 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **14** |

By class:
| UWindowWindow | 5 |
| UTServerAdminSpectator | 4 |
| UWindowClientWindow | 1 |
| UWindowLookAndFeel | 1 |
| UWindowPulldownMenu | 1 |
| UWindowRootWindow | 1 |
| UWindowWin95LookAndFeel | 1 |
| **Total** | **14** |

The 8 `UNRESOLVED_INHERITANCE_HYPOTHESIS` items are struct members of `PlayerMessage` in `UTServerAdminSpectator` (4) and `MouseCursor` in `UWindowWindow` (4). The DB exposes them as class properties; struct membership cannot be confirmed as a class-level var.

The 5 `SOURCE_TREE_ALTERNATIVE_CONFIRMED` items are `UWindowWindow.WinLeft`, `UWindowRootWindow.MouseWindow`, `UWindowPulldownMenu.Selected`, `UWindowWin95LookAndFeel.SBUpUp`, and `UWindowClientWindow.bNoClientBorder`. Each is an active class-level declaration in both reference trees; Parser V2.1 missed them because the first statement follows `#exec TEXTURE IMPORT` directives.

The single `UNEXPLAINED` item is `UWindowLookAndFeel.bevels`. The DB and compiled `UWindow.u` confirm a `Texture` property, but both reference trees contain only a comment mentioning "bevels" and a separate `Texture Misc` declaration. The rename is not confirmed; the item remains unresolved.

## 9. V21-Only Properties

| Class | V21-only |
|---|---:|
| UWindowRootWindow | 18 |
| UWindowButton | 10 |
| WindowConsole | 10 |
| UWindowWindow | 9 |
| UWindowDialogControl | 5 |
| UWindowComboControl | 4 |
| UWindowFramedWindow | 4 |
| UTServerAdminSpectator | 2 |
| UWindowBitmap | 2 |
| UWindowDynamicTextArea | 2 |
| UWindowEditControl | 2 |
| UWindowHScrollbar | 2 |
| UWindowVScrollbar | 2 |
| **Total** | **72** |

These are source declarations absent from the DB; they are not DB identities and do not require DB-only attribution.

## 10. Standardized Validation Accounting

All suites were executed separately with actual counts; no count was forced.

<!-- SUITE_TABLE_START -->
| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 157 | 157 | 0 | 0 | 0 |
| D | Historical preservation validation | 21 | 21 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 11 | 11 | 0 | 0 | 0 |
| F | Full sealing harness | 94 | 94 | 0 | 0 | 0 |
| **Total** | **All suites** | **349** | **349** | **0** | **0** | **0** |
<!-- SUITE_TABLE_END -->

## 11. Historical Preservation

- `225`, `247`, `269`, `292`, `314`, `336`, `358`, `380`, `403`, `425`, `447`, `469`, `491`, `513` canonical manifests verified.
- `270`, `381`, `418`, `440`, `462` stale hashes preserved.
- No Batch 01-21 artifact was rewritten, normalized, regenerated, or rehashed.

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

All work was performed in `/tmp/opencode/phase2d_batch22/`. The scratch directory is removed before completion; final seal verification is executed after cleanup.

## 14. Limitations and Discrepancies

1. **50 BOTH_TREES classes**: both own reference trees were parsed; STP is the primary tree.
2. **8 struct-member DB-only identities**: `PlayerMessage` (4) and `MouseCursor` (4) members are exposed as class properties by the DB; retained as `UNRESOLVED_INHERITANCE_HYPOTHESIS`.
3. **5 parser-limitation DB-only identities**: active declarations missed because of preceding `#exec` directives; classified `SOURCE_TREE_ALTERNATIVE_CONFIRMED`.
4. **1 UNEXPLAINED DB-only identity**: `UWindowLookAndFeel.bevels` is confirmed in the DB and compiled package, but its source provenance is unresolved.
5. **72 V21-only properties**: source declarations not present in the DB; they are not DB identities and do not require DB-only attribution.
6. **0 parser-unparsed statements**: all 1080 statement rows are `PARSED`.
7. **Rolling 383-row window**: `528` is not the full universe; the universe is reconciled separately as 1100 processed + 33 PENDING = 1,133.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 514 | `514_batch22_worklist.csv` | 50 |
| 515 | `515_batch22_frozen_input_manifest.sha256` | 147 entries |
| 516 | `516_batch22_source_resolution.csv` | 50 |
| 517 | `517_batch22_parser_v2_1_evidence.csv` | 100 |
| 518 | `518_batch22_statement_evidence.csv` | 1080 |
| 519 | `519_batch22_struct_member_evidence.csv` | 1080 |
| 520 | `520_batch22_stp_inventory.csv` | 50 |
| 521 | `521_batch22_kizoky_inventory.csv` | 50 |
| 522 | `522_batch22_tree_comparison.csv` | 50 |
| 523 | `523_batch22_consolidated_properties.csv` | 50 |
| 524 | `524_batch22_db_reconciliation.csv` | 50 |
| 525 | `525_batch22_property_detail.csv` | 597 |
| 526 | `526_batch22_substantive_validation.csv` | 50 |
| 527 | `527_batch22_db_only_attribution.csv` | 14 |
| 528 | `528_batch22_post_remaining_class_manifest.csv` | 383 |
| 529 | `529_batch22_statistical_definitions.md` | Markdown |
| 530 | `530_batch22_closure_report.md` | Markdown |
| 531 | `531_batch22_db_only_attribution_classification_audit.csv` | 14 |
| 532 | `532_batch22_struct_member_statistical_closure.md` | Markdown |
| 533 | `533_batch22_final_archival_addendum.md` | Markdown |
| 534 | `534_batch22_complete_artifact_inventory.csv` | 21 |
| 535 | `535_batch22_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 22: ACCEPTED · COMPLETE AND SEALED**

| State | Value |
|---|---:|
| Processed | **1100 / 1,133** |
| Coverage | **97.09%** |
| PENDING | **33** |
| Batches 01-22 | Sealed |
| Batch 23 | Not started |
| Phase 3 | Not authorized |

**Mandatory sequencing enforced.** Batch 23 has not been started, and Phase 3 remains unauthorized.
