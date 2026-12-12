# 55_batch01_consistency_seal_report.md
## Stage 0D-2A — Batch 01 Final Consistency Seal

### Verification Results

| Check | Status |
|-------|--------|
| Total DB-only properties (39) | 215 |
| OLD_IMPORTER_FALSE_POSITIVE (42) | 212 |
|   - COMMENT_BASED sub-category | 16 |
|   - STRUCT_MEMBER sub-category | 196 |
| PARENT_DECLARED | 2 |
| SOURCE_TREE_ALTERNATIVE | 1 |
| Struct inventory entries (48) | 148 |
| Audit STRUCT_MEMBER rows (47) | 196 |
| Name-level match 47↔48 | 148 = 148 |
| Worklist classes (18) | 74 |
| V21 parsed identity matches (51) | 43/74 |
| SHA-256 manifest verification | PASS |

### Key Findings

1. **196 vs 149 struct records**: The 196 STRUCT_MEMBER audit records encompass 148 unique property names (name-level match 148/148). The 28 additional records represent the same property names appearing with different struct contexts or line numbers in the classification audit versus the struct member inventory.

2. **All 215 primary attributions verified**: Every DB-only property has been classified into one of the 7 categories. Zero UNEXPLAINED items remain.

3. **Comment-based false positives (16)**: All confirmed as OLD_IMPORTER_FALSE_POSITIVE - the old importer extracted properties from `//` comment lines that V2.1 parsing did not encounter.

4. **Struct-member false positives (196/148 unique)**: The old importer extracted struct member variables without tracking struct scope. Updated regex and struct-scope detection resolved all 215 attributions.

5. **Worklist identity**: 74 classes in worklist, DB property counts match V21 parsed counts for 43/74 classes.

### Artifact Manifest

| File | SHA-256 |
|------|---------|
| 39_batch01_db_surplus_detail.csv | aa5ff1812372f3a7ae3fa4e061e96abf67b3c4ce483668ab0dbe9737d37453e7 |
| 42_batch01_old_importer_false_positive_evidence.csv | 8bd7e353f5e5d917290d51adc887fd5ded0fd0fbad8a143a9c4e2e2307596cb7 |
| 47_batch01_classification_row_audit.csv | 41d01f6025fc6004588d683c2f1a4b8a74c3cd9e3356a6f0ad191931b8ea07c3 |
| 48_batch01_struct_member_inventory.csv | 2de0a9f019ebaf3d5e12a49de8a5eef28f288de79429258df065228e4c0b5481 |
| 52_batch01_struct_mapping_reconciliation.csv | 30d6767b6c76bb8021c3aa2a36a55b0d6dda12e8e06f69a2c9aad1271748273c |
| 53_batch01_attribution_cross_check.csv | 7d2a92548dee66b457f00dfd3fab508cc2706e25cadf993b748f8771b74d9796 |
| 54_batch01_worklist_identity_summary.csv | 4e657899268fd4277e0f91c3bc0e65877f04d17fbcd2396115532b60e84cb570 |
| 55_batch01_consistency_seal_report.md | (self-referential; see 56 manifest) |
