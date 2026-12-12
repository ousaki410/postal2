# Batch 16 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total identity universe (pair key) | distinct `(class_id, package_id)` with at least one properties row | 1133 | `database/postal2_reverse.sqlite3` |
| Total distinct `class_id` with property rows | `COUNT(DISTINCT class_id) FROM properties` | 1133 | `database/postal2_reverse.sqlite3` |
| Class IDs associated with more than one package ID | `class_id` grouped through `classes` | 0 | `database/postal2_reverse.sqlite3` |
| Total property rows | `COUNT(*) FROM properties` | 10354 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 16 | 15 batches x 50 identities (01-15) | 750 | Batch 01-15 worklists |
| Batch 16 selection | first 50 PENDING records in `373` | 50 | `382_batch16_worklist.csv` |
| Processed after Batch 16 | 750 + 50 | 800 | Batch 01-16 worklists |
| PENDING before Batch 16 | identities with `assigned_batch=PENDING` in 373 | 383 | `373_batch15_post_remaining_class_manifest.csv` |
| PENDING after Batch 16 | identities with `assigned_batch=PENDING` in 396 | 333 | `396_batch16_post_remaining_class_manifest.csv` |
| Universe reconciliation | 800 processed + 333 PENDING | 1,133 | worklists + 396 |

**Identity-key note.** The established key is `(class_id, package_id)`. The pair-based universe is 1133; the distinct `class_id` count is also 1133; 0 class IDs are associated with more than one package ID. The pair-based and distinct-`class_id` counts remain equal because no class ID spans multiple packages.

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 235 | `properties` table / `392` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 245 | `385` / `392` |
| Exact match | property in both DB and V21 | 229 | `392` |
| DB-only | property in DB but not V21 | 6 | `392` |
| V21-only | property in V21 but not DB | 16 | `392` |
| Property detail rows | exact + DB-only + V21-only | 251 | `393` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `235 = 229 + 6`
- `245 = 229 + 16`
- `251 = 229 + 6 + 16`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 41 | 82.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 9 | 18.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 5 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 1 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **6** |

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 40 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 10 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for the 40 `BOTH_TREES` and 0 `STP_ONLY` classes; Kizoky for the 10 Kizoky-only classes.
- Source-resolution artifact: `384_batch16_source_resolution.csv` (50 rows).
- Parser V2.1: `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py`, SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 90 (40 STP + 50 Kizoky) |
| Statement evidence rows | 446 |
| `PARSED` statements | 446 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 456 |
| Unique `(class_id, tree, name)` triples | 456 |

Batch 16 has 0 `UNPARSED` statements. All 90 available source files have a parser run record. No decode failures occurred.

## 8. Post-Remaining Manifest Window

`396_batch16_post_remaining_class_manifest.csv` has 683 data rows:

- 50 `BATCH_10`
- 50 `BATCH_11`
- 50 `BATCH_12`
- 50 `BATCH_13`
- 50 `BATCH_14`
- 50 `BATCH_15`
- 50 `BATCH_16`
- 333 `PENDING`

This is the historical rolling 683-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 800 processed + 333 PENDING = 1,133.
