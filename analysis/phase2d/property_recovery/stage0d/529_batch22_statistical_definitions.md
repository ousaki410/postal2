# Batch 22 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total identity universe (pair key) | distinct `(class_id, package_id)` with at least one properties row | 1133 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 22 | 21 batches x 50 identities (01-21) | 1050 | Batch 01-21 worklists |
| Batch 22 selection | first 50 PENDING records in `506` | 50 | `514_batch22_worklist.csv` |
| Processed after Batch 22 | 1050 + 50 | 1100 | Batch 01-22 worklists |
| PENDING before Batch 22 | identities with `assigned_batch=PENDING` in 506 | 83 | `506_batch21_post_remaining_class_manifest.csv` |
| PENDING after Batch 22 | identities with `assigned_batch=PENDING` in 528 | 33 | `528_batch22_post_remaining_class_manifest.csv` |
| Universe reconciliation | 1100 processed + 33 PENDING | 1,133 | worklists + 528 |

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | distinct properties in DB for the 50 classes | 525 | `properties` table / `524` |
| V21 property count | distinct class-level `var` names parsed by Parser V2.1 (union of trees) | 583 | `517` / `524` |
| Exact match | property in both DB and V21 | 511 | `524` |
| DB-only | property in DB but not V21 | 14 | `524` |
| V21-only | property in V21 but not DB | 72 | `524` |
| Property detail rows | exact + DB-only + V21-only | 597 | `525` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `525 = 511 + 14`
- `583 = 511 + 72`
- `597 = 511 + 14 + 72`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 33 | 66.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 17 | 34.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 5 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 8 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 1 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **14** |

The 8 `UNRESOLVED_INHERITANCE_HYPOTHESIS` items are struct members of `PlayerMessage` (4) and `MouseCursor` (4) that the DB exposes as class properties; struct membership cannot be confirmed as a class-level var.

The 5 `SOURCE_TREE_ALTERNATIVE_CONFIRMED` items are active class-level declarations in both reference trees that Parser V2.1 missed because the first statement is bundled with preceding `#exec TEXTURE IMPORT` directives.

The single `UNEXPLAINED` item is `UWindowLookAndFeel.bevels`: the DB and compiled `UWindow.u` confirm a `Texture` property, but both reference trees contain only a comment mentioning "bevels" and a separate `Texture Misc` declaration; the rename is not confirmed.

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
| Statement evidence rows | 1080 |
| `PARSED` statements | 1080 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 1150 |
| Unique `(class_id, tree, name)` triples | 1150 |
| Classes with at least one parsed var statement | 50 / 50 |

## 8. Post-Remaining Manifest Window

`528_batch22_post_remaining_class_manifest.csv` has 383 data rows:

- 50 each of `BATCH_16` through `BATCH_22`
- 33 `PENDING`

This is the historical rolling 383-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 1100 processed + 33 PENDING = 1,133.
