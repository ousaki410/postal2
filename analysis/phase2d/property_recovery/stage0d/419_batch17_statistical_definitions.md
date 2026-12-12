# Batch 17 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total identity universe (pair key) | distinct `(class_id, package_id)` with at least one properties row | 1133 | `database/postal2_reverse.sqlite3` |
| Total distinct `class_id` with property rows | `COUNT(DISTINCT class_id) FROM properties` | 1133 | `database/postal2_reverse.sqlite3` |
| Class IDs associated with more than one package ID | `class_id` grouped through `classes` | 0 | `database/postal2_reverse.sqlite3` |
| Total property rows | `COUNT(*) FROM properties` | 10354 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 17 | 16 batches x 50 identities (01-16) | 800 | Batch 01-16 worklists |
| Batch 17 selection | first 50 PENDING records in `396` | 50 | `404_batch17_worklist.csv` |
| Processed after Batch 17 | 800 + 50 | 850 | Batch 01-17 worklists |
| PENDING before Batch 17 | identities with `assigned_batch=PENDING` in 396 | 333 | `396_batch16_post_remaining_class_manifest.csv` |
| PENDING after Batch 17 | identities with `assigned_batch=PENDING` in 418 | 283 | `418_batch17_post_remaining_class_manifest.csv` |
| Universe reconciliation | 850 processed + 283 PENDING | 1,133 | worklists + 418 |

**Identity-key note.** The established key is `(class_id, package_id)`. The pair-based universe is 1133; the distinct `class_id` count is also 1133; 0 class IDs are associated with more than one package ID. The pair-based and distinct-`class_id` counts remain equal because no class ID spans multiple packages.

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 458 | `properties` table / `414` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 446 | `407` / `414` |
| Exact match | property in both DB and V21 | 400 | `414` |
| DB-only | property in DB but not V21 | 58 | `414` |
| V21-only | property in V21 but not DB | 46 | `414` |
| Property detail rows | exact + DB-only + V21-only | 504 | `415` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `458 = 400 + 58`
- `446 = 400 + 46`
- `504 = 400 + 58 + 46`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 36 | 72.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 14 | 28.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 58 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **58** |

All 58 DB-only identities are struct-member declarations in the Kizoky reference tree. They have exact locators in `417` and `421`, but cannot be confirmed as class-level variables; they remain `UNRESOLVED_INHERITANCE_HYPOTHESIS`. There are 59 struct-member declaration locators because `Anim` appears in both `AnimInfo` and `AttackInfo`.

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 1 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 49 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for the 1 `BOTH_TREES` and 0 `STP_ONLY` classes; Kizoky for the 49 Kizoky-only classes.
- Source-resolution artifact: `406_batch17_source_resolution.csv` (50 rows).
- Parser V2.1: `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py`, SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 51 (1 STP + 50 Kizoky) |
| Statement evidence rows | 468 |
| `PARSED` statements | 465 |
| `UNPARSED` statements | 3 |
| Expanded member-name instances | 485 |
| Unique `(class_id, tree, name)` triples | 485 |

Batch 17 has 3 `UNPARSED` statements. All 51 available source files have a parser run record. No decode failures occurred. The `UNPARSED` declarations are preserved in `408`; they are nested generic declarators, not evidence of source absence.

## 8. Post-Remaining Manifest Window

`418_batch17_post_remaining_class_manifest.csv` has 633 data rows:

- 50 `BATCH_11`
- 50 `BATCH_12`
- 50 `BATCH_13`
- 50 `BATCH_14`
- 50 `BATCH_15`
- 50 `BATCH_16`
- 50 `BATCH_17`
- 283 `PENDING`

This is the historical rolling 633-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 850 processed + 283 PENDING = 1,133.
