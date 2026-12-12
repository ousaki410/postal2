# Batch 20 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total identity universe (pair key) | distinct `(class_id, package_id)` with at least one properties row | 1133 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 20 | 19 batches x 50 identities (01-19) | 950 | Batch 01-19 worklists |
| Batch 20 selection | first 50 PENDING records in `462` | 50 | `470_batch20_worklist.csv` |
| Processed after Batch 20 | 950 + 50 | 1000 | Batch 01-20 worklists |
| PENDING before Batch 20 | identities with `assigned_batch=PENDING` in 462 | 183 | `462_batch19_post_remaining_class_manifest.csv` |
| PENDING after Batch 20 | identities with `assigned_batch=PENDING` in 484 | 133 | `484_batch20_post_remaining_class_manifest.csv` |
| Universe reconciliation | 1000 processed + 133 PENDING | 1,133 | worklists + 484 |

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 403 | `properties` table / `480` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 431 | `473` / `480` |
| Exact match | property in both DB and V21 | 402 | `480` |
| DB-only | property in DB but not V21 | 1 | `480` |
| V21-only | property in V21 but not DB | 29 | `480` |
| Property detail rows | exact + DB-only + V21-only | 432 | `481` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `403 = 402 + 1`
- `431 = 402 + 29`
- `432 = 402 + 1 + 29`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 43 | 86.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 7 | 14.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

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

The single DB-only identity is `UBrowserServerGrid` (struct member). It remains unresolved.

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 47 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 3 |
| `NEITHER_TREE` | 0 |

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 97 (47 STP + 50 Kizoky) |
| Statement evidence rows | 818 |
| `PARSED` statements | 818 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 851 |
| Unique `(class_id, tree, name)` triples | 851 |

## 8. Post-Remaining Manifest Window

`484_batch20_post_remaining_class_manifest.csv` has 483 data rows:

- 50 each of `BATCH_14` through `BATCH_20`
- 133 `PENDING`

This is the historical rolling 483-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 1000 processed + 133 PENDING = 1,133.
