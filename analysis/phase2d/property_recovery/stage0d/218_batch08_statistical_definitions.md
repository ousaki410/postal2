# Batch 08 Statistical Definitions

## 1. Population Metrics

| Metric | Definition | Unit | Source | Dedup Rule |
|---|---|---|---|---|
| Total V5100 classes with property rows | `COUNT(DISTINCT class_id) FROM properties` | classes | database/postal2_reverse.sqlite3 | distinct class_id |
| Total property rows | `COUNT(*) FROM properties` | rows | database | none |
| PENDING before Batch 08 | unique (package_id, class_id) with assigned_batch=PENDING in 175 | identities | 175_batch07_post_remaining_class_manifest.csv | distinct (package_id, class_id) |
| PENDING after Batch 08 | unique (package_id, class_id) with assigned_batch=PENDING in 217 | identities | 217_batch08_post_remaining_class_manifest.csv | distinct (package_id, class_id) |
| Cumulative processed | sum of all batch worklist sizes | identities | worklists 01-08 | distinct (package_id, class_id) |

## 2. Property Classification Metrics

| Metric | Definition | Unit | Source |
|---|---|---|---|
| DB property count | properties in DB for a class | properties | properties table |
| V21 property count | class-level var declarations parsed by Parser V2.1 | properties | 209_batch08_consolidated_properties.csv |
| Exact match | property in both DB and V21 | properties | 213_batch08_db_reconciliation.csv |
| DB-only | property in DB but not V21 | properties | 213_batch08_db_reconciliation.csv |
| V21-only | property in V21 but not DB | properties | 213_batch08_db_reconciliation.csv |

## 3. Reconciliation Arithmetic

For each class: `db_property_count = exact_match + db_only`
For each class: `v21_property_count = exact_match + v21_only`
Total: `sum(db) = sum(exact) + sum(db_only)`
Total: `sum(v21) = sum(exact) + sum(v21_only)`

## 4. Attribution Vocabulary

- OLD_IMPORTER_FALSE_POSITIVE
- PARENT_DECLARED_CONFIRMED
- SOURCE_TREE_ALTERNATIVE_CONFIRMED
- COMPILER_OR_NATIVE_METADATA_CONFIRMED
- TYPE_OR_NAME_NORMALIZATION_CONFIRMED
- UNRESOLVED_INHERITANCE_HYPOTHESIS
- UNEXPLAINED
