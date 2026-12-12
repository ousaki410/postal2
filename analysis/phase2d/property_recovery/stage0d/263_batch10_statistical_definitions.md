# Batch 10 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total v5100 classes with property rows | `COUNT(DISTINCT class_id) FROM properties` | 1,133 | `database/postal2_reverse.sqlite3` |
| Total property rows | `COUNT(*) FROM properties` | 10,354 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 10 | 9 batches x 50 identities (01-09) | 450 | Batch 01-09 worklists |
| Batch 10 selection | first 50 PENDING rows in ascending `(class_id, package_id)` | 50 | `248_batch10_worklist.csv` |
| Processed after Batch 10 | 450 + 50 | 500 | Batch 01-10 worklists |
| PENDING before Batch 10 | identities with `assigned_batch=PENDING` in 240 | 683 | `240_batch09_post_remaining_class_manifest.csv` |
| PENDING after Batch 10 | identities with `assigned_batch=PENDING` in 262 | 633 | `262_batch10_post_remaining_class_manifest.csv` |
| Universe reconciliation | 500 processed + 633 PENDING | 1,133 | worklists + 262 |

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | properties in DB for the 50 classes | 228 | `properties` table / `258` |
| V21 property count | class-level `var` declarations parsed by Parser V2.1 | 323 | `251` / `258` |
| Exact match | property in both DB and V21 | 191 | `258` |
| DB-only | property in DB but not V21 | 37 | `258` |
| V21-only | property in V21 but not DB | 132 | `258` |
| Property detail rows | exact + DB-only + V21-only | 360 | `259` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `{dbtot} = {exactt} + {dbot}`
- `{v21tot} = {exactt} + {vont}`
- `{exactt+dbot+vont} = {exactt} + {dbot} + {vont}`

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
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 0 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 36 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **37** |

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 44 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 6 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for all classes present in STP; Kizoky for the 6 Kizoky-only classes.
- Source-resolution artifact: `250_batch10_source_resolution.csv` (50 rows).
- Parser V2.1: `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py`, SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 94 ({n_both*2} STP + {n_kizonly} Kizoky) |
| Statement evidence rows | 581 |
| `PARSED` statements | 580 |
| `UNPARSED` statements | 1 |
| Expanded member-name instances | 590 |
| Unique `(class_id, tree, name)` triples | 590 |

The 1 `UNPARSED` statement (`PawnSpawner`, Kizoky tree) is recorded in `252` but is not counted as a V21 property.

## 8. Post-Remaining Manifest Window

`262_batch10_post_remaining_class_manifest.csv` has 883 data rows:

- 50 `BATCH_06`
- 50 `BATCH_07`
- 50 `BATCH_08`
- 50 `BATCH_09`
- 50 `BATCH_10`
- 633 `PENDING`

This is the historical rolling 883-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 500 processed + 633 PENDING = 1,133.
