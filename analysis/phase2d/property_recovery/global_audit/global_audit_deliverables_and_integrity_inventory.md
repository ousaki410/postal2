# Global Audit Deliverables and Integrity Inventory (Batches 01 - 08)

## 1. Executive Summary

This report provides the complete inventory of all deliverables produced during the Global Property Provenance Audit (Batches 01–08), along with their SHA-256 integrity hashes for archival verification. All deliverables reside in `analysis/phase2d/property_recovery/global_audit/`.

## 2. Markdown Report Deliverables

| # | Filename | Size | SHA-256 | Description |
|---|---|---|---|---|
| 1 | `global_audit_canonical_identity_validation.md` | 2,792 B | `4be6f07381f6fbd4693d61c3458b0c0c2346a61f669a9d13ff639f23b8522292` | Canonical identity uniqueness verification (546 records, zero duplicates) |
| 2 | `global_audit_parent_change_reconciliation.md` | 7,867 B | `3837021775c540d5f67ef36d17bb22f4a78cc4ee589213035d2aba47ab38da90` | Historical parent-confirmation changes (28→14 reconciliation) |
| 3 | `global_audit_struct_inheritance_evidence.md` | 6,931 B | `ae522693c801093813b8dec7f7a6a20199b268cc93961c747a36217c6b7c0282` | Struct member vs inheritance classification evidence (184 records) |
| 4 | `global_audit_alternate_tree_integrity_validation.md` | 3,859 B | `1077d0d1238439cbc0fac972a749aa24f67cd0a5ce85800d8febd7e2196d3f32` | Alternate-tree confirmation integrity (235 records, 100% PASS) |
| 5 | `global_audit_population_terminology_clarification.md` | 5,833 B | `320f320d496cf0c854dd7c07284971d8b6a3d5fdec466706718ca1624beae5e7` | Population terminology standardization (546 vs 547 resolution) |
| 6 | `global_audit_final_statistics_recalculation.md` | 6,138 B | `201fc61338ed33d78eae27051e2f661bce75e10646e239957c912f12729ecb71` | Final global statistics recalculation and cross-verification |
| 7 | `global_audit_provenance_summary.md` | 3,360 B | `68e7bc9a9a7f66b6c15bcdbd0597d13b16f7df724074c908bd71266ec89aa653` | Executive provenance summary with classification distribution |
| 8 | `global_audit_struct_member_closure.md` | 2,074 B | `538ad1b4ffef27a5db6622cccd8eb0236c82ba4303c12c3a07f0f9db013a487a` | Struct member statistical closure report (184 records) |
| 9 | `global_audit_unresolved_prioritization.md` | 2,168 B | `30aca048002919073e90d0982f4a5fad5c217c8b5ba2293d3740751f69bf7de9` | Unresolved property prioritization matrix |
| 10 | `global_audit_alternate_tree_declaration_report.md` | 3,849 B | `ee32c7c9b4b7da3538814ccdd4c2a14a171e6fb2497a3b15fe2e112c6e65deb2` | Alternate-tree declaration audit report |
| 11 | `global_audit_parent_changes_summary.md` | 10,808 B | `83872f7eb9234bf4ec447d91948e1fcdc2b0273c4697b4babc75c43511059743` | Parent confirmation changes summary (detailed) |
| 12 | `global_audit_historical_attribution_changes.md` | 68,646 B | `b5bbfc56e84087185771f31aa2b2cee620fad2257a22d657482d79415be2c4e9` | Full historical attribution change documentation |
| 13 | `global_audit_batch05_correction_history.md` | 1,427 B | `7866c8d5c8ed9eed23ceec5301193a12eb58c98c96aa7bbc0b2ba287c9580192` | Batch 05 correction history documentation |
| 14 | `global_audit_deliverables_and_integrity_inventory.md` | — | — | This file |
| 15 | `global_audit_final_acceptance_and_seal.md` | — | — | Final acceptance and archival seal (pending creation) |

## 3. CSV Data Deliverables

| # | Filename | Size | SHA-256 | Records | Description |
|---|---|---|---|---|---|
| 1 | `global_audit_master_ledger.csv` | 94,851 B | `5a3b27d7258111a9c8b4e7c9029960f26ed8707b646b8a43d17615f4fcb4bf1a` | 546 | Canonical master ledger with all DB-only property records |
| 2 | `01_db_only_master_ledger.csv` | 97,214 B | `f845ab605b95dd240bb47ff881e5b9129a191269e529303bbb33c6d3e0ca1271` | 547 | Raw DB-only master ledger (pre-deduplication) |
| 3 | `global_audit_historical_attribution_change_table.csv` | 94,664 B | `eeed49ec91c2238e02b3b546ef01aeb9c5f0517f16f9ec1bd985b2e2562c7f68` | 547 | Historical attribution change table (all batches) |
| 4 | `global_audit_alternate_tree_declaration_audit.csv` | 81,156 B | `1743f05ac90b4c4c195bb9fe942f563a7f551e583b2337bb6f204edc5a0790d9` | 235 | Alternate-tree declaration audit with source evidence |
| 5 | `global_audit_parent_confirmation_changes.csv` | 10,264 B | `2778e3a8c09a8faf1cf0bbabadb9aeaaa1fb8f28ad40f9a28e47992d7ec5299b` | 28 | Parent confirmation changes (historical→current) |

## 4. Python Verification Scripts

| # | Filename | Size | SHA-256 | Purpose |
|---|---|---|---|---|
| 1 | `run_global_audit.py` | 30,151 B | `d3ba983999aa2c13fdfd96f17b7c1820ca130ace5e56a12b1129e1b63fc67102` | Main global audit engine — extracts, classifies, and writes master ledger |
| 2 | `verify_canonical_identities.py` | 6,791 B | `1034033edba8ad2b5a31d85db9c6cd60781d3328c948c14392aa331765dcf222` | Canonical identity uniqueness verification script |
| 3 | `verify_28_parent_records.py` | 10,131 B | `055fb953a0cc40121799f878d1de696cd61bb8eadde1d7cf81e276c45e74e55a` | Historical parent-confirmation records verification |
| 4 | `verify_235_alternate_tree.py` | 8,980 B | `940eaa1f990ac74657c085a337ded0385b39b8933d4da15d561ae8de289bf460` | Alternate-tree declaration integrity verification (235 records) |
| 5 | `reconcile_parent_confirmations.py` | 8,261 B | `4c52e5a9c5237e915d3c7d555af5035675cc774962565d85245e329d46c4c071` | Parent confirmation reconciliation script |
| 6 | `update_parent_change_table.py` | 6,854 B | `5b71aca8381d97a4a2b5869bacbabbfae9a77c79d255d48ce4050518b4f9ce82` | Parent change table update script |
| 7 | `generate_historical_change_table.py` | 10,395 B | `6d1111bd075993287e1e25cc42433600e453c5fc7b33d7211b8968dd18b87930` | Historical attribution change table generator |

## 5. Deliverable Count Summary

| Type | Count | Total Size |
|---|---|---|
| Markdown Reports (.md) | 15 (including 2 pending) | ~233 KB |
| CSV Data Files (.csv) | 5 | ~378 KB |
| Python Scripts (.py) | 7 | ~81 KB |
| **TOTAL** | **27** | **~692 KB** |

## 6. Integrity Verification Protocol

All SHA-256 hashes were computed using `sha256sum` on the final versions of each file. The hashes serve as:

1. **Archival Integrity**: Any future modification to a deliverable will produce a different hash, immediately flagging tampering or corruption.
2. **Reproducibility**: Re-running the verification scripts against the database and source trees should produce identical output files with matching hashes.
3. **Chain of Custody**: Each deliverable's hash is recorded in this inventory, establishing a verifiable chain of custody from source data to final report.

## 7. Source Data References

| Source | Path | Role |
|---|---|---|
| Database | `database/postal2_reverse.sqlite3` | Read-only property/class/package data |
| STP Source Tree | `ref/v1407-stp/` | Primary UnrealScript source tree |
| Kizoky Source Tree | `ref/v1407-kizoky/` | Alternate UnrealScript source tree |
| Parser V2.1 | `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py` | UnrealScript source parser |
| Batch Attribution Files | `analysis/phase2d/property_recovery/stage0d/` | Individual batch DB-only attribution CSVs |

## 8. Verification Verdict

**PASS** — All 25 completed deliverables (13 markdown reports, 5 CSV data files, 7 Python scripts) have been inventoried with SHA-256 integrity hashes. Two additional markdown reports (this file and the final acceptance seal) are pending creation and will be hashed upon completion. The deliverable inventory is complete and ready for archival.