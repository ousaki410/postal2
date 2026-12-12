# Batch 21 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total identity universe (pair key) | distinct `(class_id, package_id)` with at least one properties row | 1133 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 21 | 20 batches x 50 identities (01-20) | 1000 | Batch 01-20 worklists |
| Batch 21 selection | first 50 PENDING records in `484` | 50 | `492_batch21_worklist.csv` |
| Processed after Batch 21 | 1000 + 50 | 1050 | Batch 01-21 worklists |
| PENDING before Batch 21 | identities with `assigned_batch=PENDING` in 484 | 133 | `484_batch20_post_remaining_class_manifest.csv` |
| PENDING after Batch 21 | identities with `assigned_batch=PENDING` in 506 | 83 | `506_batch21_post_remaining_class_manifest.csv` |
| Universe reconciliation | 1050 processed + 83 PENDING | 1,133 | worklists + 506 |

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 373 | `properties` table / `502` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 381 | `495` / `502` |
| Exact match | property in both DB and V21 | 351 | `502` |
| DB-only | property in DB but not V21 | 22 | `502` |
| V21-only | property in V21 but not DB | 30 | `502` |
| Property detail rows | exact + DB-only + V21-only | 403 | `503` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `373 = 351 + 22`
- `381 = 351 + 30`
- `403 = 351 + 22 + 30`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 40 | 80.0% |
| `DB_ONLY` | 1 | 2.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 9 | 18.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 0 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 21 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **22** |

The single `SOURCE_TREE_ALTERNATIVE_CONFIRMED` item is `UBrowserBannerAd.URL`, an active class-level declaration at line 8 of both reference trees that Parser V2.1 missed because the first statement is bundled with the preceding `#exec TEXTURE IMPORT` directive.

The 21 `UNEXPLAINED` items are declarations that occur only inside block comments in both v1407 reference trees. Their names and `raw_declaration` text are present in the compiled `UTBrowser.u` package and in the DB, confirming the properties themselves; their active source provenance in the reference trees remains unresolved.

## 6. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 50 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 0 |
| `NEITHER_TREE` | 0 |

## 7. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 100 (50 STP + 50 Kizoky) |
| Statement evidence rows | 717 |
| `PARSED` statements | 717 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 754 |
| Unique `(class_id, tree, name)` triples | 754 |
| Classes with at least one parsed var statement | 49 / 50 |

`UBrowserBannerAd` returned 0 parsed statements because its first statement follows an `#exec TEXTURE IMPORT` directive; the direct declaration `var string URL;` is recorded through source inspection in `505`.

## 8. Post-Remaining Manifest Window

`506_batch21_post_remaining_class_manifest.csv` has 433 data rows:

- 50 each of `BATCH_15` through `BATCH_21`
- 83 `PENDING`

This is the historical rolling 433-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 1050 processed + 83 PENDING = 1,133.
