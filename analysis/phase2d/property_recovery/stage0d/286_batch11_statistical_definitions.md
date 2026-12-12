# Batch 11 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total v5100 classes with property rows | `COUNT(DISTINCT class_id) FROM properties` | 1,133 | `database/postal2_reverse.sqlite3` |
| Total property rows | `COUNT(*) FROM properties` | 10,354 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 11 | 10 batches x 50 identities (01-10) | 500 | Batch 01-10 worklists |
| Batch 11 selection | first 50 PENDING rows in ascending `(class_id, package_id)` | 50 | `271_batch11_worklist.csv` |
| Processed after Batch 11 | 500 + 50 | 550 | Batch 01-11 worklists |
| PENDING before Batch 11 | identities with `assigned_batch=PENDING` in 262 | 633 | `262_batch10_post_remaining_class_manifest.csv` |
| PENDING after Batch 11 | identities with `assigned_batch=PENDING` in 285 | 583 | `285_batch11_post_remaining_class_manifest.csv` |
| Universe reconciliation | 550 processed + 583 PENDING | 1,133 | worklists + 285 |

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 154 | `properties` table / `281` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 139 | `274` / `281` |
| Exact match | property in both DB and V21 | 115 | `281` |
| DB-only | property in DB but not V21 | 39 | `281` |
| V21-only | property in V21 but not DB | 24 | `281` |
| Property detail rows | exact + DB-only + V21-only | 178 | `282` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `154 = 115 + 39`
- `139 = 115 + 24`
- `178 = 115 + 39 + 24`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 37 | 74.0% |
| `DB_ONLY` | 3 | 6.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 10 | 20.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 38 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **39** |

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 43 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 7 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for all 43 `BOTH_TREES` classes; Kizoky for the 7 Kizoky-only classes.
- Source-resolution artifact: `273_batch11_source_resolution.csv` (50 rows).
- Parser V2.1: `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py`, SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 93 (86 STP + 7 Kizoky) |
| Statement evidence rows | 249 |
| `PARSED` statements | 249 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 253 |
| Unique `(class_id, tree, name)` triples | 253 |

Batch 11 has no `UNPARSED` statements. `SoundRepeater` has a class-level `var` that V21 did not recover (swallowed by an `#exec` directive); it is attributed by direct source inspection.

## 8. Post-Remaining Manifest Window

`285_batch11_post_remaining_class_manifest.csv` has 883 data rows:

- 50 `BATCH_06`
- 50 `BATCH_07`
- 50 `BATCH_08`
- 50 `BATCH_09`
- 50 `BATCH_10`
- 50 `BATCH_11`
- 583 `PENDING`

This is the historical rolling 883-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 550 processed + 583 PENDING = 1,133.
