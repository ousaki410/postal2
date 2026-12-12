# Batch 23 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total identity universe (pair key) | distinct `(class_id, package_id)` with at least one properties row | 1133 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 23 | 22 batches x 50 identities (01-22) | 1100 | Batch 01-22 worklists |
| Batch 23 selection | remaining 33 PENDING records in `528` | 33 | `536_batch23_worklist.csv` |
| Processed after Batch 23 | 1100 + 33 | 1133 | Batch 01-23 worklists |
| PENDING before Batch 23 | identities with `assigned_batch=PENDING` in 528 | 33 | `528_batch22_post_remaining_class_manifest.csv` |
| PENDING after Batch 23 | identities with `assigned_batch=PENDING` in 550 | 0 | `550_batch23_post_remaining_class_manifest.csv` |
| Universe reconciliation | 1133 processed + 0 PENDING | 1,133 | worklists + 550 |

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 33 classes | 156 | `properties` table / `546` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 158 | `539` / `546` |
| Exact match | property in both DB and V21 | 142 | `546` |
| DB-only | property in DB but not V21 | 14 | `546` |
| V21-only | property in V21 but not DB | 16 | `546` |
| Property detail rows | exact + DB-only + V21-only | 172 | `547` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `156 = 142 + 14`
- `158 = 142 + 16`
- `172 = 142 + 14 + 16`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 28 | 84.85% |
| `DB_ONLY` | 0 | 0.00% |
| `V21_ONLY` | 0 | 0.00% |
| `BOTH_DIFFER` | 5 | 15.15% |
| **Total** | **33** | **100.00%** |

## 5. DB-Only Attribution Distribution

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

All 14 DB-only items are struct members exposed as class properties by the DB: `NotifyInfo` (2) in `NotifyProperties`, and `LODLevel` (5) plus `AttachSocket` (7) in `MeshEditProps`. Struct membership cannot be confirmed as a class-level var; each remains `UNRESOLVED_INHERITANCE_HYPOTHESIS`.

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 33 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 0 |
| `NEITHER_TREE` | 0 |

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 66 (33 STP + 33 Kizoky) |
| Statement evidence rows | 293 |
| `PARSED` statements | 293 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 314 |
| Unique `(class_id, tree, name)` triples | 314 |
| Classes with at least one parsed var statement | 33 / 33 |

## 8. Post-Remaining Manifest Window

`550_batch23_post_remaining_class_manifest.csv` has 333 data rows:

- 50 each of `BATCH_17` through `BATCH_22`
- 33 `BATCH_23`
- 0 `PENDING`

This is the historical rolling 333-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 1133 processed + 0 PENDING = 1,133.
