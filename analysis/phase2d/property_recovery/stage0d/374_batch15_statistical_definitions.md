# Batch 15 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total identity universe (pair key) | distinct `(class_id, package_id)` with at least one properties row | 1133 | `database/postal2_reverse.sqlite3` |
| Total distinct `class_id` with property rows | `COUNT(DISTINCT class_id) FROM properties` | 1133 | `database/postal2_reverse.sqlite3` |
| Class IDs associated with more than one package ID | `class_id` grouped through `classes` | 0 | `database/postal2_reverse.sqlite3` |
| Total property rows | `COUNT(*) FROM properties` | 10354 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 15 | 14 batches x 50 identities (01-14) | 700 | Batch 01-14 worklists |
| Batch 15 selection | first 50 PENDING records in `351` | 50 | `359_batch15_worklist.csv` |
| Processed after Batch 15 | 700 + 50 | 750 | Batch 01-15 worklists |
| PENDING before Batch 15 | identities with `assigned_batch=PENDING` in 351 | 433 | `351_batch14_post_remaining_class_manifest.csv` |
| PENDING after Batch 15 | identities with `assigned_batch=PENDING` in 373 | 383 | `373_batch15_post_remaining_class_manifest.csv` |
| Universe reconciliation | 750 processed + 383 PENDING | 1,133 | worklists + 373 |

**Identity-key note.** The established key is `(class_id, package_id)`. The pair-based universe is 1133; the distinct `class_id` count is also 1133; 0 class IDs are associated with more than one package ID. The pair-based and distinct-`class_id` counts remain equal because no class ID spans multiple packages.

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 298 | `properties` table / `369` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 321 | `362` / `369` |
| Exact match | property in both DB and V21 | 290 | `369` |
| DB-only | property in DB but not V21 | 8 | `369` |
| V21-only | property in V21 but not DB | 31 | `369` |
| Property detail rows | exact + DB-only + V21-only | 329 | `370` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `298 = 290 + 8`
- `321 = 290 + 31`
- `329 = 290 + 8 + 31`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 34 | 68.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 16 | 32.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 4 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 3 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **8** |

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 26 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 24 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for the 26 `BOTH_TREES` and 0 `STP_ONLY` classes; Kizoky for the 24 Kizoky-only classes.
- Source-resolution artifact: `361_batch15_source_resolution.csv` (50 rows).
- Parser V2.1: `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py`, SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 76 (26 STP + 50 Kizoky) |
| Statement evidence rows | 533 |
| `PARSED` statements | 532 |
| `UNPARSED` statements | 1 |
| Expanded member-name instances | 554 |
| Unique `(class_id, tree, name)` triples | 554 |

Batch 15 has 1 `UNPARSED` statement, the inline array-of-struct declaration in `ACTION_StealPlayerInventory` (2201, Kizoky, parser start line 10). It is preserved in `362`, `363`, and `364`; its struct members are not counted as recovered class-level properties. No decode failures occurred.

## 8. Post-Remaining Manifest Window

`373_batch15_post_remaining_class_manifest.csv` has 733 data rows:

- 50 `BATCH_09`
- 50 `BATCH_10`
- 50 `BATCH_11`
- 50 `BATCH_12`
- 50 `BATCH_13`
- 50 `BATCH_14`
- 50 `BATCH_15`
- 383 `PENDING`

This is the historical rolling 733-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 750 processed + 383 PENDING = 1,133.
