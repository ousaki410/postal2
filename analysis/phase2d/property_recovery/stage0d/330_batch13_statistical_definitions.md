# Batch 13 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total identity universe (pair key) | distinct `(class_id, package_id)` with at least one properties row | 1133 | `database/postal2_reverse.sqlite3` |
| Total distinct `class_id` with property rows | `COUNT(DISTINCT class_id) FROM properties` | 1133 | `database/postal2_reverse.sqlite3` |
| Class IDs associated with more than one package ID | `class_id` grouped by properties/classes | 0 | `database/postal2_reverse.sqlite3` |
| Total property rows | `COUNT(*) FROM properties` | 10354 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 13 | 12 batches x 50 identities (01-12) | 600 | Batch 01-12 worklists |
| Batch 13 selection | first 50 PENDING rows in ascending `(class_id, package_id)` | 50 | `315_batch13_worklist.csv` |
| Processed after Batch 13 | 600 + 50 | 650 | Batch 01-13 worklists |
| PENDING before Batch 13 | identities with `assigned_batch=PENDING` in 307 | 533 | `307_batch12_post_remaining_class_manifest.csv` |
| PENDING after Batch 13 | identities with `assigned_batch=PENDING` in 329 | 483 | `329_batch13_post_remaining_class_manifest.csv` |
| Universe reconciliation | 650 processed + 483 PENDING | 1,133 | worklists + 329 |

**Identity-key note.** The established key is `(class_id, package_id)`. The pair-based universe is 1133; the distinct `class_id` count is also 1133; 0 class IDs are associated with more than one package ID. The prior Batch 12 phrase "distinct class_id with property rows" is therefore accurate shorthand for the pair-based universe in this dataset, not a counting discrepancy. The historical Batch 12 report is unchanged.

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 270 | `properties` table / `325` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 304 | `318` / `325` |
| Exact match | property in both DB and V21 | 264 | `325` |
| DB-only | property in DB but not V21 | 6 | `325` |
| V21-only | property in V21 but not DB | 40 | `325` |
| Property detail rows | exact + DB-only + V21-only | 310 | `326` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `270 = 264 + 6`
- `304 = 264 + 40`
- `310 = 264 + 6 + 40`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 29 | 58.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 21 | 42.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 4 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 2 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **6** |

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 28 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 22 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for all 28 `BOTH_TREES` classes; Kizoky for the 22 Kizoky-only classes.
- Source-resolution artifact: `317_batch13_source_resolution.csv` (50 rows).
- Parser V2.1: `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py`, SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 78 (28 STP + 50 Kizoky) |
| Statement evidence rows | 463 |
| `PARSED` statements | 458 |
| `UNPARSED` statements | 5 |
| Expanded member-name instances | 463 |
| Unique `(class_id, tree, name)` triples | 463 |

Batch 13 has 5 `UNPARSED` statements, all array-type declarations that Parser V2.1 could not disambiguate. They are preserved in `318`, `319`, and `320`; they are not counted as recovered properties. No decode failures occurred.

## 8. Post-Remaining Manifest Window

`329_batch13_post_remaining_class_manifest.csv` has 833 data rows:

- 50 `BATCH_07`
- 50 `BATCH_08`
- 50 `BATCH_09`
- 50 `BATCH_10`
- 50 `BATCH_11`
- 50 `BATCH_12`
- 50 `BATCH_13`
- 483 `PENDING`

This is the historical rolling 833-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 650 processed + 483 PENDING = 1,133.
