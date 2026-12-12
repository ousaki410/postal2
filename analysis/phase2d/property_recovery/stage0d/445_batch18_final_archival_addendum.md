# Batch 18 Final Archival Addendum

## 1. Verified Population Arithmetic

| Metric | Value | Verification |
|---|---:|---|
| Universe (pair-based identities with properties) | 1,133 | DB read-only query |
| Distinct `class_id` with properties | 1,133 | DB read-only query |
| Class IDs spanning multiple packages | 0 | DB read-only query |
| Processed before Batch 18 | 850 | Batches 01-17 x 50 |
| Batch 18 selection | 50 | `426_batch18_worklist.csv` |
| Processed after Batch 18 | 900 | 850 + 50 |
| PENDING before Batch 18 | 283 | `418_batch17_post_remaining_class_manifest.csv` |
| PENDING after Batch 18 | 233 | `440_batch18_post_remaining_class_manifest.csv` |
| Universe check | 900 + 233 = 1,133 | exact |
| Batch 18 overlap with Batches 01-17 | 0 | set comparison |
| Batch 18 membership in verified PENDING | 50 / 50 | set comparison |

## 2. Manifest Window

`440_batch18_post_remaining_class_manifest.csv` has 583 data rows:

- 50 `BATCH_12`
- 50 `BATCH_13`
- 50 `BATCH_14`
- 50 `BATCH_15`
- 50 `BATCH_16`
- 50 `BATCH_17`
- 50 `BATCH_18`
- 233 `PENDING`

The 583-row manifest is the historical rolling window, not the full 1,133-identity universe. It removes the 50 `BATCH_11` rows from `418` and advances the first 50 PENDING rows (`2520`-`2573`) to `BATCH_18`.

## 3. Verified Hashes

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `425_batch17_canonical_manifest.sha256` | `6d9c8e534b82a5f2b5f27f63ebb31ccba74ca4ccefc14e5c5d5147f3be67d7f1` | 2467 |
| `418_batch17_post_remaining_class_manifest.csv` | `7570f090f2bc3dd8538eacc6ae10bbe82dacb1e81d54c1461ba705344d0ace65` | 119628 |
| `440_batch18_post_remaining_class_manifest.csv` | `cebbd2d96f08a9fc3c82c99c38ce0648112f30a4e40ccdbb81ab711646999ec4` | 109947 |
| `381_batch15_parser_tree_run_reconciliation.md` | `6ef9e40abc4b780867209f5369113f8e8461ea4480ec6c62f6c8bc3fe023973a` | 17281 |

## 4. DB-Only Attribution Summary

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

By class:

| Class | DB-only identities |
|---|---:|
| MenuControlsEdit | 9 |
| xPatchPageClassic | 3 |
| DLCListCW | 2 |
| MenuVideo | 2 |
| ShellLookAndFeel | 1 |
| **Total** | **17** |

The 16 `UNRESOLVED_INHERITANCE_HYPOTHESIS` identities are struct-member declarations across four classes: `MenuControlsEdit`, `xPatchPageClassic`, `MenuVideo`, and `DLCListCW`. They have 26 exact declaration locators in `439` and `443`. Struct-member flattening does not prove class-level ownership, so no identity was promoted to `PARENT_DECLARED_CONFIRMED` or another classification. The single `SOURCE_TREE_ALTERNATIVE_CONFIRMED` identity is `ShellLookAndFeel.NormalTextColor`, confirmed at class scope in both own reference trees at line 22.

## 5. Historical Preservation

- Batches 01-17 artifacts were not rewritten, normalized, regenerated, or rehashed.
- `225`, `247`, `269`, `292`, `314`, `336`, `358`, `380`, `403`, and `425` canonical manifests were re-verified; all covered historical hashes match.
- `270_batch10_validation_count_reconciliation.md` remains unchanged.
- `381_batch15_parser_tree_run_reconciliation.md` remains unchanged.
- The DB and binary were not modified.
- Parser V2.1 was not modified.

## 6. Final Decision

**Batch 18: FULLY CLOSED.**

- 50 identities processed; 900 cumulative; 233 PENDING remain.
- All 50 classes have evidence-based outcomes.
- All 17 DB-only identities have exactly one approved classification.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines are unchanged.
- **Mandatory stop enforced: do NOT start Batch 19. Phase 3 remains unauthorized.**
