# Batch 16 Final Archival Addendum

## 1. Verified Population Arithmetic

| Metric | Value | Verification |
|---|---:|---|
| Universe (pair-based identities with properties) | 1,133 | DB read-only query |
| Distinct `class_id` with properties | 1,133 | DB read-only query |
| Class IDs spanning multiple packages | 0 | DB read-only query |
| Processed before Batch 16 | 750 | Batches 01-15 x 50 |
| Batch 16 selection | 50 | `382_batch16_worklist.csv` |
| Processed after Batch 16 | 800 | 750 + 50 |
| PENDING before Batch 16 | 383 | `373_batch15_post_remaining_class_manifest.csv` |
| PENDING after Batch 16 | 333 | `396_batch16_post_remaining_class_manifest.csv` |
| Universe check | 800 + 333 = 1,133 | exact |
| Batch 16 overlap with Batches 01-15 | 0 | set comparison |
| Batch 16 membership in verified PENDING | 50 / 50 | set comparison |

## 2. Manifest Window

`396_batch16_post_remaining_class_manifest.csv` has 683 data rows:

- 50 `BATCH_10`
- 50 `BATCH_11`
- 50 `BATCH_12`
- 50 `BATCH_13`
- 50 `BATCH_14`
- 50 `BATCH_15`
- 50 `BATCH_16`
- 333 `PENDING`

The 683-row manifest is the historical rolling window, not the full 1,133-identity universe.

## 3. Verified Hashes

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `380_batch15_canonical_manifest.sha256` | `ad586d8acb6612bb4aeda6a0343d061361dd9fa39c0d8dacf942f24eb93f2760` | 2463 |
| `373_batch15_post_remaining_class_manifest.csv` | `c0fd7c473a9cef7e69ecca177b618285c93ae240a7e14f63639a8e9c404ff9af` | 138458 |
| `396_batch16_post_remaining_class_manifest.csv` | `f01650e4a31f5408496cf9bcf4981448aeb1e075faf7a45227ffa0db0c630668` | 129093 |
| `381_batch15_parser_tree_run_reconciliation.md` | `6ef9e40abc4b780867209f5369113f8e8461ea4480ec6c62f6c8bc3fe023973a` | 17281 |

## 4. DB-Only Attribution Summary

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

The 5 inheritance hypotheses are DB-only names corresponding to struct members flattened into DB properties: `Pos` and `Scale` each occur in both `DrawInfo` and `ButtonInfo`, while `TextOffset`, `TextScale`, and `Text` occur in `ButtonInfo`. The DB-only names map to those declarations with exact locators in `395` and `399`. The single `UNEXPLAINED` identity is `ProtestSignAmmoInv.BatonHit`, which occurs only in a block comment and has no class-level, parent, or struct declaration in the available reference trees.

## 5. Historical Preservation

- Batches 01-15 artifacts were not rewritten, normalized, regenerated, or rehashed.
- `225`, `247`, `269`, `292`, `314`, `336`, `358`, and `380` canonical manifests were re-verified; all covered historical hashes match.
- `270_batch10_validation_count_reconciliation.md` remains unchanged.
- `381_batch15_parser_tree_run_reconciliation.md` remains unchanged.
- The DB and binary were not modified.
- Parser V2.1 was not modified.

## 6. Final Decision

**Batch 16: FULLY CLOSED.**

- 50 identities processed; 800 cumulative; 333 PENDING remain.
- All 50 classes have evidence-based outcomes.
- All 6 DB-only identities have exactly one approved classification.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines are unchanged.
- **Mandatory stop enforced: do NOT start Batch 17. Phase 3 remains unauthorized.**
