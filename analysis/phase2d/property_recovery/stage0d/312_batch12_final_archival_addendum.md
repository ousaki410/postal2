# Batch 12 Final Archival Addendum

## 1. Verified Population Arithmetic

| Metric | Value | Verification |
|---|---:|---|
| Universe (distinct class_id with properties) | 1,133 | DB read-only query |
| Processed before Batch 12 | 550 | Batches 01-11 x 50 |
| Batch 12 selection | 50 | `293_batch12_worklist.csv` |
| Processed after Batch 12 | 600 | 550 + 50 |
| PENDING before Batch 12 | 583 | `285_batch11_post_remaining_class_manifest.csv` |
| PENDING after Batch 12 | 533 | `307_batch12_post_remaining_class_manifest.csv` |
| Universe check | 600 + 533 = 1,133 | exact |
| Batch 12 overlap with Batches 01-11 | 0 | set comparison |
| Batch 12 membership in verified PENDING | 50 / 50 | set comparison |

## 2. Manifest Window

`307_batch12_post_remaining_class_manifest.csv` has 883 data rows:

- 50 `BATCH_06`
- 50 `BATCH_07`
- 50 `BATCH_08`
- 50 `BATCH_09`
- 50 `BATCH_10`
- 50 `BATCH_11`
- 50 `BATCH_12`
- 533 `PENDING`

The 883-row manifest is the historical rolling window, not the full 1,133-identity universe.

## 3. Verified Hashes

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `262_batch10_post_remaining_class_manifest.csv` | `0c95732a3970726a8f421ff70a64c34e96061a85493b8d33555e8a66627f6cc6` | 164,081 |
| `285_batch11_post_remaining_class_manifest.csv` | `79caab5ff3db43e014816b365113ad65c758a32e9cb7ef2331b0eba0f844f596` | 164,131 |
| `307_batch12_post_remaining_class_manifest.csv` | `090f0de67734c9d7d3f7f8f6d6bb7ddd2cd1ae014c059219e1b2eacdfe68c866` | 164,181 |

## 4. DB-Only Attribution Summary

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 6 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **6** |

The six inheritance hypotheses are struct-member declarations flattened into DB properties in `P2WeaponSelector` (2) and `P2InventorySelector` (4); locators are recorded in `306` and `310`.

## 5. Historical Preservation

- Batches 01-11 artifacts were not rewritten, normalized, regenerated, or rehashed.
- `225_batch08_canonical_manifest.sha256`, `247_batch09_canonical_manifest.sha256`, `269_batch10_canonical_manifest.sha256`, and `292_batch11_canonical_manifest.sha256` were re-verified; all covered historical hashes match.
- `270_batch10_validation_count_reconciliation.md` remains unchanged.
- The DB and binary were not modified.
- Parser V2.1 was not modified.

## 6. Final Decision

**Batch 12: FULLY CLOSED.**

- 50 identities processed; 600 cumulative; 533 PENDING remain.
- All 50 classes have evidence-based outcomes.
- All 6 DB-only identities have exactly one approved classification.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines are unchanged.
- **Mandatory stop enforced: do NOT start Batch 13. Phase 3 remains unauthorized.**
