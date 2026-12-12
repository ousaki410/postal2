# Batch 12 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total v5100 classes with property rows | `COUNT(DISTINCT class_id) FROM properties` | 1,133 | `database/postal2_reverse.sqlite3` |
| Total property rows | `COUNT(*) FROM properties` | 10,354 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 12 | 11 batches x 50 identities (01-11) | 550 | Batch 01-11 worklists |
| Batch 12 selection | first 50 PENDING rows in ascending `(class_id, package_id)` | 50 | `293_batch12_worklist.csv` |
| Processed after Batch 12 | 550 + 50 | 600 | Batch 01-12 worklists |
| PENDING before Batch 12 | identities with `assigned_batch=PENDING` in 285 | 583 | `285_batch11_post_remaining_class_manifest.csv` |
| PENDING after Batch 12 | identities with `assigned_batch=PENDING` in 307 | 533 | `307_batch12_post_remaining_class_manifest.csv` |
| Universe reconciliation | 600 processed + 533 PENDING | 1,133 | worklists + 307 |

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 219 | `properties` table / `303` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 318 | `296` / `303` |
| Exact match | property in both DB and V21 | 213 | `303` |
| DB-only | property in DB but not V21 | 6 | `303` |
| V21-only | property in V21 but not DB | 105 | `303` |
| Property detail rows | exact + DB-only + V21-only | 324 | `304` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `219 = 213 + 6`
- `318 = 213 + 105`
- `324 = 213 + 6 + 105`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 37 | 74.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 13 | 26.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 6 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **6** |

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 41 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 9 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for all 41 `BOTH_TREES` classes; Kizoky for the 9 Kizoky-only classes.
- Source-resolution artifact: `295_batch12_source_resolution.csv` (50 rows).
- Parser V2.1: `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py`, SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 91 (41 STP + 50 Kizoky) |
| Statement evidence rows | 379 |
| `PARSED` statements | 379 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 439 |
| Unique `(class_id, tree, name)` triples | 439 |

Batch 12 has no `UNPARSED` statements and no parser errors. The 9 `KIZOKY_ONLY` classes have no STP reference source; all 41 `BOTH_TREES` classes were parsed in both trees.

## 8. Post-Remaining Manifest Window

`307_batch12_post_remaining_class_manifest.csv` has 883 data rows:

- 50 `BATCH_06`
- 50 `BATCH_07`
- 50 `BATCH_08`
- 50 `BATCH_09`
- 50 `BATCH_10`
- 50 `BATCH_11`
- 50 `BATCH_12`
- 533 `PENDING`

This is the historical rolling 883-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 600 processed + 533 PENDING = 1,133.
