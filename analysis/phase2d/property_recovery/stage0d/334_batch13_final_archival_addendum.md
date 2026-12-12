# Batch 13 Final Archival Addendum

## 1. Verified Population Arithmetic

| Metric | Value | Verification |
|---|---:|---|
| Universe (pair-based identities with properties) | 1,133 | DB read-only query |
| Distinct `class_id` with properties | 1,133 | DB read-only query |
| Class IDs spanning multiple packages | 0 | DB read-only query |
| Processed before Batch 13 | 600 | Batches 01-12 x 50 |
| Batch 13 selection | 50 | `315_batch13_worklist.csv` |
| Processed after Batch 13 | 650 | 600 + 50 |
| PENDING before Batch 13 | 533 | `307_batch12_post_remaining_class_manifest.csv` |
| PENDING after Batch 13 | 483 | `329_batch13_post_remaining_class_manifest.csv` |
| Universe check | 650 + 483 = 1,133 | exact |
| Batch 13 overlap with Batches 01-12 | 0 | set comparison |
| Batch 13 membership in verified PENDING | 50 / 50 | set comparison |

## 2. Manifest Window

`329_batch13_post_remaining_class_manifest.csv` has 833 data rows:

- 50 `BATCH_07`
- 50 `BATCH_08`
- 50 `BATCH_09`
- 50 `BATCH_10`
- 50 `BATCH_11`
- 50 `BATCH_12`
- 50 `BATCH_13`
- 483 `PENDING`

The 833-row manifest is the historical rolling window, not the full 1,133-identity universe.

## 3. Verified Hashes

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `285_batch11_post_remaining_class_manifest.csv` | `79caab5ff3db43e014816b365113ad65c758a32e9cb7ef2331b0eba0f844f596` | 164131 |
| `307_batch12_post_remaining_class_manifest.csv` | `090f0de67734c9d7d3f7f8f6d6bb7ddd2cd1ae014c059219e1b2eacdfe68c866` | 164181 |
| `329_batch13_post_remaining_class_manifest.csv` | `b98af9998bedbf21a576b782050ebc238b114052ddc166e1797ddd38c4fd7a54` | 156146 |

## 4. DB-Only Attribution Summary

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 4 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 2 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **6** |

The 4 inheritance hypotheses are struct-member declarations flattened into DB properties in `DialogLoader` (2) and `HandsWeapon` (2); locators are recorded in `328` and `332`. The 2 `UNEXPLAINED` identities are `UrethraAmmoInv.set` and `LauncherProjectile.higher`; no class-level, parent, or struct declaration was found in either reference tree.

## 5. Historical Preservation

- Batches 01-12 artifacts were not rewritten, normalized, regenerated, or rehashed.
- `225_batch08_canonical_manifest.sha256`, `247_batch09_canonical_manifest.sha256`, `269_batch10_canonical_manifest.sha256`, `292_batch11_canonical_manifest.sha256`, and `314_batch12_canonical_manifest.sha256` were re-verified; all covered historical hashes match.
- `270_batch10_validation_count_reconciliation.md` remains unchanged.
- The DB and binary were not modified.
- Parser V2.1 was not modified.

## 6. Final Decision

**Batch 13: FULLY CLOSED.**

- 50 identities processed; 650 cumulative; 483 PENDING remain.
- All 50 classes have evidence-based outcomes.
- All 6 DB-only identities have exactly one approved classification.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines are unchanged.
- **Mandatory stop enforced: do NOT start Batch 14. Phase 3 remains unauthorized.**
