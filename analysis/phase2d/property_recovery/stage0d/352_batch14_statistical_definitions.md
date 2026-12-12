# Batch 14 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total identity universe (pair key) | distinct `(class_id, package_id)` with at least one properties row | 1133 | `database/postal2_reverse.sqlite3` |
| Total distinct `class_id` with property rows | `COUNT(DISTINCT class_id) FROM properties` | 1133 | `database/postal2_reverse.sqlite3` |
| Class IDs associated with more than one package ID | `class_id` grouped through `classes` | 0 | `database/postal2_reverse.sqlite3` |
| Total property rows | `COUNT(*) FROM properties` | 10354 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 14 | 13 batches x 50 identities (01-13) | 650 | Batch 01-13 worklists |
| Batch 14 selection | first 50 PENDING records in `329` | 50 | `337_batch14_worklist.csv` |
| Processed after Batch 14 | 650 + 50 | 700 | Batch 01-14 worklists |
| PENDING before Batch 14 | identities with `assigned_batch=PENDING` in 329 | 483 | `329_batch13_post_remaining_class_manifest.csv` |
| PENDING after Batch 14 | identities with `assigned_batch=PENDING` in 351 | 433 | `351_batch14_post_remaining_class_manifest.csv` |
| Universe reconciliation | 700 processed + 433 PENDING | 1,133 | worklists + 351 |

**Identity-key note.** The established key is `(class_id, package_id)`. The pair-based universe is 1133; the distinct `class_id` count is also 1133; 0 class IDs are associated with more than one package ID. The pair-based and distinct-`class_id` counts remain equal because no class ID spans multiple packages.

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 182 | `properties` table / `347` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 199 | `340` / `347` |
| Exact match | property in both DB and V21 | 176 | `347` |
| DB-only | property in DB but not V21 | 6 | `347` |
| V21-only | property in V21 but not DB | 23 | `347` |
| Property detail rows | exact + DB-only + V21-only | 205 | `348` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `182 = 176 + 6`
- `199 = 176 + 23`
- `205 = 176 + 6 + 23`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 33 | 66.0% |
| `DB_ONLY` | 1 | 2.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 16 | 32.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 3 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 3 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **6** |

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 32 |
| `STP_ONLY` | 6 |
| `KIZOKY_ONLY` | 12 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for the 32 `BOTH_TREES` and 6 `STP_ONLY` classes; Kizoky for the 12 Kizoky-only classes.
- Source-resolution artifact: `339_batch14_source_resolution.csv` (50 rows).
- Parser V2.1: `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py`, SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 82 (38 STP + 44 Kizoky) |
| Statement evidence rows | 318 |
| `PARSED` statements | 317 |
| `UNPARSED` statements | 1 |
| Expanded member-name instances | 319 |
| Unique `(class_id, tree, name)` triples | 319 |

Batch 14 has 1 `UNPARSED` statement, the inline array-of-struct declaration in `ClientBeaconReceiver` (2164, STP, parser start line 7). It is preserved in `340`, `341`, and `342`; its struct members are not counted as recovered class-level properties. No decode failures occurred.

## 8. Post-Remaining Manifest Window

`351_batch14_post_remaining_class_manifest.csv` has 783 data rows:

- 50 `BATCH_08`
- 50 `BATCH_09`
- 50 `BATCH_10`
- 50 `BATCH_11`
- 50 `BATCH_12`
- 50 `BATCH_13`
- 50 `BATCH_14`
- 433 `PENDING`

This is the historical rolling 783-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 700 processed + 433 PENDING = 1,133.
