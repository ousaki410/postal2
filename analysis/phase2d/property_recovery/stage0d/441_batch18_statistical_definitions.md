# Batch 18 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total identity universe (pair key) | distinct `(class_id, package_id)` with at least one properties row | 1133 | `database/postal2_reverse.sqlite3` |
| Total distinct `class_id` with property rows | `COUNT(DISTINCT class_id) FROM properties` | 1133 | `database/postal2_reverse.sqlite3` |
| Class IDs associated with more than one package ID | `class_id` grouped through `classes` | 0 | `database/postal2_reverse.sqlite3` |
| Total property rows | `COUNT(*) FROM properties` | 10354 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 18 | 17 batches x 50 identities (01-17) | 850 | Batch 01-17 worklists |
| Batch 18 selection | first 50 PENDING records in `418` | 50 | `426_batch18_worklist.csv` |
| Processed after Batch 18 | 850 + 50 | 900 | Batch 01-18 worklists |
| PENDING before Batch 18 | identities with `assigned_batch=PENDING` in 418 | 283 | `418_batch17_post_remaining_class_manifest.csv` |
| PENDING after Batch 18 | identities with `assigned_batch=PENDING` in 440 | 233 | `440_batch18_post_remaining_class_manifest.csv` |
| Universe reconciliation | 900 processed + 233 PENDING | 1,133 | worklists + 440 |

**Identity-key note.** The established key is `(class_id, package_id)`. The pair-based universe is 1133; the distinct `class_id` count is also 1133; 0 class IDs are associated with more than one package ID. The pair-based and distinct-`class_id` counts remain equal because no class ID spans multiple packages.

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 768 | `properties` table / `436` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 1,217 | `429` / `436` |
| Exact match | property in both DB and V21 | 751 | `436` |
| DB-only | property in DB but not V21 | 17 | `436` |
| V21-only | property in V21 but not DB | 466 | `436` |
| Property detail rows | exact + DB-only + V21-only | 1,234 | `437` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `768 = 751 + 17`
- `1,217 = 751 + 466`
- `1,234 = 751 + 17 + 466`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 21 | 42.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 29 | 58.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 16 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **17** |

The 16 `UNRESOLVED_INHERITANCE_HYPOTHESIS` identities are struct-member declarations across four classes: `MenuControlsEdit` (9), `xPatchPageClassic` (3), `MenuVideo` (2), and `DLCListCW` (2). They have 26 exact declaration locators in `439` and `443`, but struct-member flattening does not establish class-level ownership. The single `SOURCE_TREE_ALTERNATIVE_CONFIRMED` identity is `ShellLookAndFeel.NormalTextColor`, declared at class scope in both own reference trees at line 22; the parser bundles the first var with preceding `#exec`/comment content and therefore omits it from the class-level scan.

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 26 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 24 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for the 26 `BOTH_TREES` classes; Kizoky for the 24 Kizoky-only classes.
- Source-resolution artifact: `428_batch18_source_resolution.csv` (50 rows).
- Parser V2.1: `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py`, SHA-256 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 76 (26 STP + 50 Kizoky) |
| Statement evidence rows | 1,479 |
| `PARSED` statements | 1,479 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 1,620 |
| Unique `(class_id, tree, name)` triples | 1,620 |

All 76 available source files have a parser run record. No decode failures occurred. No declaration was left `UNPARSED`.

## 8. Post-Remaining Manifest Window

`440_batch18_post_remaining_class_manifest.csv` has 583 data rows:

- 50 `BATCH_12`
- 50 `BATCH_13`
- 50 `BATCH_14`
- 50 `BATCH_15`
- 50 `BATCH_16`
- 50 `BATCH_17`
- 50 `BATCH_18`
- 233 `PENDING`

This is the historical rolling 583-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 900 processed + 233 PENDING = 1,133.
