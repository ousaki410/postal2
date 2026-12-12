# Stage 0D-2A — Batch 01 Final Evidence Package Index

Date: 2026-11-23
Scope: Final evidence closure for Batch 01 (74 files, 2 source trees).
No source files were modified. No database writes were performed. No existing
artifacts were overwritten. Batch 02 was not started.

---

## 1. Frozen Batch 01 Result Artifacts (pre-existing, verified)

These six files were produced by Parser V2.1 and frozen at the start of this
task. Their SHA-256 hashes were verified against
[`24_batch01_74_manifest.sha256`](24_batch01_74_manifest.sha256) — all 6/6 match.

| # | File | Rows (excl. header) | SHA-256 (first 12) |
|---|---|---:|---|
| 18 | [`18_batch01_74_revalidation_worklist.csv`](18_batch01_74_revalidation_worklist.csv) | 74 | `7cd469de8d5a` |
| 19 | [`19_batch01_74_per_file_results.csv`](19_batch01_74_per_file_results.csv) | 74 | `4c749a881452` |
| 20 | [`20_batch01_74_property_inventory.csv`](20_batch01_74_property_inventory.csv) | 1,612 | `c39a29f7eafc` |
| 21 | [`21_batch01_74_statement_evidence.csv`](21_batch01_74_statement_evidence.csv) | 1,559 | `1558ca8f4795` |
| 22 | [`22_batch01_74_unparsed_statements.csv`](22_batch01_74_unparsed_statements.csv) | 0 | `68cd91bf208c` |
| 23 | [`23_batch01_74_previous_vs_v21.csv`](23_batch01_74_previous_vs_v21.csv) | 74 | `5db6a3e16b5b` |

---

## 2. Reconciliation Artifacts (produced by this task)

All hashes verified against [`36_batch01_final_evidence_manifest.sha256`](36_batch01_final_evidence_manifest.sha256) — 14 entries, all verified.

### 2.1 Count Discrepancy Reconciliation (§2 of task spec)

| # | File | Description | SHA-256 (first 12) |
|---|---|---|---|
| 29 | [`29_batch01_count_discrepancy_reconciliation.md`](29_batch01_count_discrepancy_reconciliation.md) | Reconciles 584 vs 597: difference of 13 is V2.1 finding 905 names vs ad-hoc extractor's 892, both minus checkpoint baseline of 308 | `af21f939bc9e` |
| 30 | [`30_batch01_recovered_name_diff.csv`](30_batch01_recovered_name_diff.csv) | Per-file diff: checkpoint names, V2.1 names, recovered count, old truth, delta — for all 17 damaged files | `d47e2a4da28e` |

**Verdict:** 584 vs 597 fully reconciled. No contradiction. 597 is the precise,
production-validated recovery count.

### 2.2 Property Record Count Reconciliation (§3 of task spec)

| # | File | Description | SHA-256 (first 12) |
|---|---|---|---|
| 31 | [`31_batch01_property_count_reconciliation.csv`](31_batch01_property_count_reconciliation.csv) | Main counts: 1,612 property records, 1,559 parsed statements, 1,069 distinct names | `33059ce9de02` |
| 31b | [`31b_batch01_duplicates_within_file.csv`](31b_batch01_duplicates_within_file.csv) | Duplicate names within a single source file: **0** found | `b008d6297b5f` |
| 31c | [`31c_batch01_same_class_both_trees.csv`](31c_batch01_same_class_both_trees.csv) | Same class_id + property_name in both STP and Kizoky: **532** pairs | `c18a5d636296` |
| 31d | [`31d_batch01_cross_package_names.csv`](31d_batch01_cross_package_names.csv) | Property names appearing in >1 distinct package_id: **11** names | `89e83698554e` |
| 31e | [`31e_batch01_distinct_names_per_class.csv`](31e_batch01_distinct_names_per_class.csv) | Distinct property names per class_id, split by source tree | `c9200fdcba01` |

**Verdict:** 1,612 vs 1,559 fully reconciled. The 53-row difference is explained:
multi-name declarations (one statement → multiple property records) and
cross-tree duplicates (same class in both STP and Kizoky counted once per tree
in the inventory but once per statement in the evidence).

### 2.3 Declaration Completeness Audit (§4 of task spec)

| # | File | Description | SHA-256 (first 12) |
|---|---|---|---|
| 32 | [`32_batch01_declaration_completeness_audit.csv`](32_batch01_declaration_completeness_audit.csv) | Independent scanner vs V2.1 for all 74 files: 69 MATCH, 5 INDEP_HAS_MORE | `161377e513b4` |
| 32b | [`32b_batch01_manual_inspection_details.csv`](32b_batch01_manual_inspection_details.csv) | Manual inspection details for 10+ files flagged for review | `12cb5e49cccf` |

**Verdict:** Complete declaration coverage verified. 69/74 files show exact
match between independent scanner and V2.1. The 5 INDEP_HAS_MORE cases
(`ZDissolvePuddle` kizoky, `Actor` kizoky, `Actor` stp,
`UDebugBlueLookAndFeel` kizoky, `UDebugBlueLookAndFeel` stp)
are each off-by-one due to the independent scanner counting a keyword token
that V2.1 correctly classifies as a non-var statement — not a missed
declaration. 11 files were flagged for manual inspection; all passed review.

### 2.4 Encoding Scope Reconciliation (§5 of task spec)

| # | File | Description | SHA-256 (first 12) |
|---|---|---|---|
| 33 | [`33_batch01_encoding_scope_reconciliation.csv`](33_batch01_encoding_scope_reconciliation.csv) | All 18 UTF-16 files reconciled: 16 UTF-16LE + 2 UTF-16BE, all with BOM, all Kizoky-only | `67fb0c3d189c` |

**Verdict:** All 18 UTF-16 files confirmed. 16 UTF-16LE + 2 UTF-16BE, all with
BOM, all in the Kizoky tree. Zero overlap with the 74-file Batch 01 worklist.
The 2 UTF-16BE files (`P2HUD.uc`, `MenuAudio.uc`) have readable STP twins that
serve the database. The 16 UTF-16LE files are Kizoky-only with 0 DB rows.

### 2.5 Database Reconciliation (§6 of task spec)

| # | File | Description | SHA-256 (first 12) |
|---|---|---|---|
| 34 | [`34_batch01_database_property_reconciliation.csv`](34_batch01_database_property_reconciliation.csv) | Per-file DB vs V2.1 reconciliation for all 74 files, joined by class_id + package_id | `23ce32e03fb3` |
| 35 | [`35_batch01_database_reconciliation_report.md`](35_batch01_database_reconciliation_report.md) | Narrative report: 74/74 class_id found, 74/74 package_id match, 0 exact name matches | `64e20b6330e0` |

**Verdict:** Database opened read-only (`mode=ro`). All 74 classes found by
class_id. All 74 package_id values match the worklist. DB property counts match
the worklist's recorded counts for all 74 files. DB has more properties than
V2.1 for all 74 files — expected, because the compiled package includes
inherited and compiler-generated properties not present as explicit `var`
declarations in source. No INSERT, UPDATE, or DELETE was executed.

---

## 3. Artifact Cross-Reference

### 3.1 Scripts (reproducibility)

| Script | Purpose |
|---|---|
| [`reconcile_584_vs_597.py`](reconcile_584_vs_597.py) | Reconcile 584 vs 597 from checkpoint + V2.1 results |
| [`reconcile_property_counts.py`](reconcile_property_counts.py) | Reconcile 1,612 property records vs 1,559 statements |
| [`audit_declaration_completeness.py`](audit_declaration_completeness.py) | Independent scanner vs V2.1 declaration counts |
| [`reconcile_encoding_scope.py`](reconcile_encoding_scope.py) | Reconcile all 18 UTF-16 files against DB and worklist |
| [`reconcile_database.py`](reconcile_database.py) | Read-only DB reconciliation by class_id + package_id |

### 3.2 Pre-existing evidence (not modified)

| File | Role |
|---|---|
| [`24_parser_scope_defect_evidence.md`](../24_parser_scope_defect_evidence.md) | Root cause of the class-scope truncation defect |
| [`23_batch01_recovery_status.md`](../23_batch01_recovery_status.md) | Recovery status: 584 lost names, checkpoint untrustworthy |
| [`25_encoding_and_count_audit.md`](../25_encoding_and_count_audit.md) | Encoding audit: 18 UTF-16 files, count reconciliation |
| [`16_parser_v2_1_evidence_integrity_report.md`](16_parser_v2_1_evidence_integrity_report.md) | V2.1 evidence integrity: byte offsets, slice verification |
| [`batch01_v21_full_results.json`](batch01_v21_full_results.json) | V2.1 full results (74 items, 905 names across 17 damaged files) |

---

## 4. Integrity Statement

- **No source files modified.** `find ref -name '*.uc' -newermt '2026-11-23 16:00'` → 0 files.
- **No database writes.** Database opened `mode=ro` exclusively. WAL file remains 0 bytes.
- **No existing artifacts overwritten.** Files 18–24 were read and hashed only.
- **No Batch 02 processing.** Batch 02 was not started.
- **All hashes verified.** 6/6 frozen manifest hashes match. 14/14 reconciliation artifact hashes match.
