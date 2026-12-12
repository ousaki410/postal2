# Batch 23 Closure Report

## 1. Executive Summary

- Batch 23 processed the final **33** verified PENDING identities (`2868`-`2912`).
- The pair-based universe is **1,133**; Batch 23 advances the cumulative total from **1100** to **1133**, leaving **0** PENDING.
- Source resolution: **33 BOTH_TREES, 0 STP_ONLY, 0 KIZOKY_ONLY, 0 NEITHER_TREE**.
- Parser V2.1 executed **66** tree runs and produced **293** statement rows: **293 PARSED** and **0 UNPARSED**.
- DB/V21 reconciliation: **156 DB properties, 158 V21 properties, 142 exact, 14 DB-only, 16 V21-only**.
- Class classifications: **28 EXACT_MATCH, 0 DB_ONLY, 0 V21_ONLY, 5 BOTH_DIFFER**.
- All **14** DB-only identities are `UNRESOLVED_INHERITANCE_HYPOTHESIS` struct members (`NotifyInfo` 2, `LODLevel` 5, `AttachSocket` 7).
- All **33 / 33** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Global closure has not yet been produced; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batches 19-23 and Global Closure.
- Not authorized: Phase 3.
- Historical Batches 01-22 are sealed and immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value |
|---|---:|
| Identity universe, pair key `(class_id, package_id)` | 1,133 |
| Distinct `class_id` with property rows | 1,133 |
| Class IDs associated with more than one package ID | 0 |
| Property rows | 10,354 |
| Processed before Batch 23 | 1100 |
| Batch 23 selected | 33 |
| Processed after Batch 23 | 1133 |
| PENDING before Batch 23 | 33 |
| PENDING after Batch 23 | 0 |
| Universe check | 1133 + 0 = 1,133 |
| Batch 23 overlap with Batches 01-22 | 0 |
| Batch 23 membership in verified PENDING | 33 / 33 |

## 4. Batch 23 Membership

The 33 selected identities are all remaining `PENDING` rows of `528` in ascending `(class_id, package_id)` order. There is no 34th PENDING identity.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 2868 | UWindowMessageBox | UWindow | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 2869 | UWindowCheckbox | UWindow | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2870 | UWindowTextAreaControl | UWindow | 11 | 15 | 11 | 0 | 4 | BOTH_DIFFER |
| 2873 | UWindowComboButton | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2874 | UWindowMessageBoxCW | UWindow | 11 | 21 | 11 | 0 | 10 | BOTH_DIFFER |
| 2876 | UWindowSBRightButton | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2877 | UWindowSBLeftButton | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2878 | UWindowSBDownButton | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2879 | UWindowSBUpButton | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2880 | UWindowConsoleClientWindow | UWindow | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2881 | UWindowHSliderControl | UWindow | 17 | 19 | 17 | 0 | 2 | BOTH_DIFFER |
| 2883 | UWindowEditBoxHistory | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2884 | UWindowVSplitter | UWindow | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 2885 | UWindowHSplitter | UWindow | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 2887 | UWindowLayoutRow | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2889 | UWindowScrollingDialogClient | UWindow | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 2891 | UWindowLayoutCell | UWindow | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2893 | UWindowRadioGroup | UWindow | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2896 | UWindowComboRightButton | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2897 | UWindowComboLeftButton | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2898 | UWindowMessageBoxArea | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2899 | UWindowLayoutControl | UWindow | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 2900 | UWindowProgressBar | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2902 | UWindowSmallCloseButton | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2903 | UWindowControlFrame | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2905 | UWindowSmallCancelButton | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2906 | UWindowSmallOKButton | UWindow | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2907 | NotifyProperties | UnrealEd | 5 | 3 | 3 | 2 | 0 | BOTH_DIFFER |
| 2908 | MeshEditProps | UnrealEd | 28 | 16 | 16 | 12 | 0 | BOTH_DIFFER |
| 2909 | AnimEditProps | UnrealEd | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2910 | SequEditProps | UnrealEd | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2911 | SkelPrefsEditProps | UnrealEd | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2912 | UnrealEdEngine | UnrealEd | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |

Packages: `UWindow` 27, `UnrealEd` 6.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 33 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 0 |
| `NEITHER_TREE` | 0 |

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 66 (33 STP + 33 Kizoky) |
| Statement evidence rows | 293 |
| `PARSED` statements | 293 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 314 |
| Unique `(class_id, tree, name)` triples | 314 |
| Classes with at least one parsed var statement | 33 / 33 |

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 156 |
| V21 properties | 158 |
| Exact matches | 142 |
| DB-only | 14 |
| V21-only | 16 |
| Property detail rows | 172 |

Arithmetic:

- `156 = 142 + 14`
- `158 = 142 + 16`
- `172 = 142 + 14 + 16`

## 8. DB-Only Attribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 14 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **14** |

By class:
| MeshEditProps | 12 |
| NotifyProperties | 2 |
| **Total** | **14** |

By struct:
| AttachSocket | 7 |
| LODLevel | 5 |
| NotifyInfo | 2 |
| **Total** | **14** |

The 14 DB-only items are all struct members exposed as class properties by the DB:

- `NotifyProperties`: `NotifyInfo` members `NotifyFrame` and `OldRevisionNum` (2).
- `MeshEditProps`: `LODLevel` members `DistanceFactor`, `ReductionFactor`, `Hysteresis`, `MaxInfluences`, `SwitchRedigest` (5), and `AttachSocket` members `A_Translation`, `A_Rotation`, `AttachAlias`, `BoneName`, `Test_Scale`, `TestMesh`, `TestStaticMesh` (7).

Each declaration is active in both reference trees, and each name is present in compiled `UnrealEd.u`. Struct membership cannot be confirmed as a class-level var; all 14 remain `UNRESOLVED_INHERITANCE_HYPOTHESIS`.

## 9. V21-Only Properties

| Class | V21-only |
|---|---:|
| UWindowMessageBoxCW | 10 |
| UWindowTextAreaControl | 4 |
| UWindowHSliderControl | 2 |
| **Total** | **16** |

These are source declarations absent from the DB; they are not DB identities and do not require DB-only attribution.

## 10. Standardized Validation Accounting

All suites were executed separately with actual counts; no count was forced.

<!-- SUITE_TABLE_START -->
| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 33 | 33 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 106 | 106 | 0 | 0 | 0 |
| D | Historical preservation validation | 22 | 22 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 11 | 11 | 0 | 0 | 0 |
| F | Full sealing harness | 94 | 94 | 0 | 0 | 0 |
| **Total** | **All suites** | **282** | **282** | **0** | **0** | **0** |
<!-- SUITE_TABLE_END -->

## 11. Historical Preservation

- `225`, `247`, `269`, `292`, `314`, `336`, `358`, `380`, `403`, `425`, `447`, `469`, `491`, `513`, `535` canonical manifests verified.
- `270`, `381`, `418`, `440`, `462` stale hashes preserved.
- No Batch 01-22 artifact was rewritten, normalized, regenerated, or rehashed.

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

All work was performed in `/tmp/opencode/phase2d_batch23/`. The scratch directory is removed before completion; final seal verification is executed after cleanup.

## 14. Limitations and Discrepancies

1. **33 BOTH_TREES classes**: both own reference trees were parsed; STP is the primary tree.
2. **14 struct-member DB-only identities**: `NotifyInfo` (2), `LODLevel` (5), and `AttachSocket` (7) members are exposed as class properties by the DB; retained as `UNRESOLVED_INHERITANCE_HYPOTHESIS`.
3. **0 parser-limitation DB-only identities**: no active class-level declaration was missed by Parser V2.1 in this batch.
4. **0 UNEXPLAINED DB-only identities** in Batch 23.
5. **16 V21-only properties**: source declarations not present in the DB; they are not DB identities and do not require DB-only attribution.
6. **0 parser-unparsed statements**: all 293 statement rows are `PARSED`.
7. **Rolling 333-row window**: `550` is not the full universe; the universe is reconciled separately as 1133 processed + 0 PENDING = 1,133.
8. **Global closure not yet produced**: Batch 23 sealing is complete, but the ten global-closure deliverables and global manifest remain to be generated.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 536 | `536_batch23_worklist.csv` | 33 |
| 537 | `537_batch23_frozen_input_manifest.sha256` | 113 entries |
| 538 | `538_batch23_source_resolution.csv` | 33 |
| 539 | `539_batch23_parser_v2_1_evidence.csv` | 66 |
| 540 | `540_batch23_statement_evidence.csv` | 293 |
| 541 | `541_batch23_struct_member_evidence.csv` | 293 |
| 542 | `542_batch23_stp_inventory.csv` | 33 |
| 543 | `543_batch23_kizoky_inventory.csv` | 33 |
| 544 | `544_batch23_tree_comparison.csv` | 33 |
| 545 | `545_batch23_consolidated_properties.csv` | 33 |
| 546 | `546_batch23_db_reconciliation.csv` | 33 |
| 547 | `547_batch23_property_detail.csv` | 172 |
| 548 | `548_batch23_substantive_validation.csv` | 33 |
| 549 | `549_batch23_db_only_attribution.csv` | 14 |
| 550 | `550_batch23_post_remaining_class_manifest.csv` | 333 |
| 551 | `551_batch23_statistical_definitions.md` | Markdown |
| 552 | `552_batch23_closure_report.md` | Markdown |
| 553 | `553_batch23_db_only_attribution_classification_audit.csv` | 14 |
| 554 | `554_batch23_struct_member_statistical_closure.md` | Markdown |
| 555 | `555_batch23_final_archival_addendum.md` | Markdown |
| 556 | `556_batch23_complete_artifact_inventory.csv` | 21 |
| 557 | `557_batch23_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 23: ACCEPTED · COMPLETE AND SEALED**

| State | Value |
|---|---:|
| Processed | **1133 / 1,133** |
| Coverage | **100.00%** |
| PENDING | **0** |
| Batches 01-23 | Sealed |
| Global closure | Pending |
| Phase 3 | Not authorized |

**Mandatory sequencing enforced.** Batch 23 is sealed; global closure may now be produced. Phase 3 remains unauthorized.
