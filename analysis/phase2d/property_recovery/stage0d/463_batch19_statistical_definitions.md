# Batch 19 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total identity universe (pair key) | distinct `(class_id, package_id)` with at least one properties row | 1133 | `database/postal2_reverse.sqlite3` |
| Total distinct `class_id` with property rows | `COUNT(DISTINCT class_id) FROM properties` | 1133 | `database/postal2_reverse.sqlite3` |
| Class IDs associated with more than one package ID | `class_id` grouped through `classes` | 0 | `database/postal2_reverse.sqlite3` |
| Total property rows | `COUNT(*) FROM properties` | 10354 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 19 | 18 batches x 50 identities (01-18) | 900 | Batch 01-18 worklists |
| Batch 19 selection | first 50 PENDING records in `440` | 50 | `448_batch19_worklist.csv` |
| Processed after Batch 19 | 900 + 50 | 950 | Batch 01-19 worklists |
| PENDING before Batch 19 | identities with `assigned_batch=PENDING` in 440 | 233 | `440_batch18_post_remaining_class_manifest.csv` |
| PENDING after Batch 19 | identities with `assigned_batch=PENDING` in 462 | 183 | `462_batch19_post_remaining_class_manifest.csv` |
| Universe reconciliation | 950 processed + 183 PENDING | 1,133 | worklists + 462 |

**Identity-key note.** The established key is `(class_id, package_id)`. The pair-based universe is 1133; the distinct `class_id` count is also 1133; 0 class IDs are associated with more than one package ID.

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 285 | `properties` table / `458` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 534 | `451` / `458` |
| Exact match | property in both DB and V21 | 285 | `458` |
| DB-only | property in DB but not V21 | 0 | `458` |
| V21-only | property in V21 but not DB | 249 | `458` |
| Property detail rows | exact + DB-only + V21-only | 534 | `459` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `285 = 285 + 0`
- `534 = 285 + 249`
- `534 = 285 + 0 + 249`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 35 | 70.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 15 | 30.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 0 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **0** |

Every one of the 285 DB properties is present in the Parser V2.1 class-level name union; there are no DB-only identities in Batch 19.

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 27 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 23 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for the 27 `BOTH_TREES` classes; Kizoky for the 23 Kizoky-only classes.
- Source-resolution artifact: `450_batch19_source_resolution.csv` (50 rows).
- Parser V2.1: `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py`, SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 77 (27 STP + 50 Kizoky) |
| Statement evidence rows | 561 |
| `PARSED` statements | 561 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 713 |
| Unique `(class_id, tree, name)` triples | 713 |

All 77 available source files have a parser run record. No decode failures occurred. No declaration was left `UNPARSED`.

## 8. Post-Remaining Manifest Window

`462_batch19_post_remaining_class_manifest.csv` has 533 data rows:

- 50 `BATCH_13`
- 50 `BATCH_14`
- 50 `BATCH_15`
- 50 `BATCH_16`
- 50 `BATCH_17`
- 50 `BATCH_18`
- 50 `BATCH_19`
- 183 `PENDING`

This is the historical rolling 533-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 950 processed + 183 PENDING = 1,133.
