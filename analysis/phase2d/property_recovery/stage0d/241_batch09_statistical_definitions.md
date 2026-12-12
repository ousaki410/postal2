# Batch 09 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| Total v5100 classes with property rows | `COUNT(DISTINCT class_id) FROM properties` | 1,133 | `database/postal2_reverse.sqlite3` |
| Total property rows | `COUNT(*) FROM properties` | 10,354 | `database/postal2_reverse.sqlite3` |
| Processed before Batch 09 | 8 batches x 50 identities | 400 | Batch 01-08 worklists |
| Batch 09 selection | first 50 PENDING rows in ascending `(class_id, package_id)` | 50 | `226_batch09_worklist.csv` |
| Processed after Batch 09 | 400 + 50 | 450 | Batch 01-09 worklists |
| PENDING before Batch 09 | identities with `assigned_batch=PENDING` in 217 | 733 | `217_batch08_post_remaining_class_manifest.csv` |
| PENDING after Batch 09 | identities with `assigned_batch=PENDING` in 240 | 683 | `240_batch09_post_remaining_class_manifest.csv` |
| Universe reconciliation | 450 processed + 683 PENDING | 1,133 | worklists + 240 |

## 2. Property Classification Metrics

| Metric | Definition | Value | Source |
|---|---|---:|---|
| DB property count | properties in DB for the 50 classes | 428 | `properties` table / `236` |
| V21 property count | class-level `var` declarations parsed by Parser V2.1 | 404 | `229` / `236` |
| Exact match | property in both DB and V21 | 360 | `236` |
| DB-only | property in DB but not V21 | 68 | `236` |
| V21-only | property in V21 but not DB | 44 | `236` |
| Property detail rows | exact + DB-only + V21-only | 472 | `237` |

## 3. Reconciliation Arithmetic

For each class:

- `db_property_count = exact_match_count + db_only_count`
- `v21_property_count = exact_match_count + v21_only_count`

Batch totals:

- `428 = 360 + 68`
- `404 = 360 + 44`
- `472 = 360 + 68 + 44`

## 4. Class Classification Distribution

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 38 | 76.0% |
| `DB_ONLY` | 7 | 14.0% |
| `V21_ONLY` | 4 | 8.0% |
| `BOTH_DIFFER` | 1 | 2.0% |
| **Total** | **50** | **100.0%** |

## 5. DB-Only Attribution Distribution

| Classification | Count |
|---|---:|
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 67 |
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **68** |

All 68 DB-only identities have exactly one primary classification.

## 6. Attribution Vocabulary and Precedence

The approved vocabulary is unchanged:

- `SOURCE_TREE_ALTERNATIVE_CONFIRMED`
- `UNRESOLVED_INHERITANCE_HYPOTHESIS`
- `UNEXPLAINED`
- `PARENT_DECLARED_CONFIRMED`
- `OLD_IMPORTER_FALSE_POSITIVE`
- `COMPILER_OR_NATIVE_METADATA_CONFIRMED`
- `TYPE_OR_NAME_NORMALIZATION_CONFIRMED`

Batch 09 precedence:

1. Direct class-level `var` declaration in the target class -> `SOURCE_TREE_ALTERNATIVE_CONFIRMED`.
2. Struct-member declaration only -> `UNRESOLVED_INHERITANCE_HYPOTHESIS`.
3. Ancestor class-level declaration only -> `PARENT_DECLARED_CONFIRMED`.
4. No declaration evidence -> `UNEXPLAINED`.

Struct membership is treated as a competing explanation even when a same-named ancestor declaration exists. This is conservative and follows the Batch 08 audit precedent (`220_batch08_db_only_attribution_classification_audit.csv`) and the global audit's downgrade of parent claims when only struct-member evidence was found. The DB type evidence supports this for `DecorationList.DrawScale`: the DB type is `range`, matching the struct member, while the parent `Actor.DrawScale` is `float`.

The label `SOURCE_TREE_ALTERNATIVE_CONFIRMED` denotes a direct source-tree class-level declaration. It is not restricted to Kizoky-only declarations; the Batch 08 precedent (`Ladder.MyLadder`, declared in both trees) used the same label.

## 7. Parser V2.1 Limitations Observed

- `Combiner` (1420): 3 declarations per tree (`Material1`, `Material2`, `Mask`) use the `editinlineuse` modifier and are `UNPARSED`. They are recorded in `230` but are not counted as V21 properties. The DB does not contain these three names, so they do not create a DB-only gap. They are a source-only limitation.
- `Note` (1427): the `#exec` preamble causes Parser V2.1 to return 0 statements for `Note.uc`; `Text` is a direct class-level declaration at `Note.uc:11` (STP) and `Note.uc:12` (Kizoky). The declaration was confirmed by direct source inspection and classified `SOURCE_TREE_ALTERNATIVE_CONFIRMED` with the parser limitation recorded in `243`.
- `Note` has an empty `parent_class_name` in the DB although the source declares `class Note extends Actor`. This does not affect the `Text` attribution, which is an own-class declaration.

## 8. Post-Remaining Manifest Window

`240_batch09_post_remaining_class_manifest.csv` has 883 data rows:

- 50 `BATCH_06`
- 50 `BATCH_07`
- 50 `BATCH_08`
- 50 `BATCH_09`
- 683 `PENDING`

This is the historical rolling 883-row window, not the full 1,133-identity universe. The full universe is reconciled separately as 450 processed + 683 PENDING = 1,133.
