# Batch 14 Final Archival Addendum

## 1. Verified Population Arithmetic

| Metric | Value | Verification |
|---|---:|---|
| Universe (pair-based identities with properties) | 1,133 | DB read-only query |
| Distinct `class_id` with properties | 1,133 | DB read-only query |
| Class IDs spanning multiple packages | 0 | DB read-only query |
| Processed before Batch 14 | 650 | Batches 01-13 x 50 |
| Batch 14 selection | 50 | `337_batch14_worklist.csv` |
| Processed after Batch 14 | 700 | 650 + 50 |
| PENDING before Batch 14 | 483 | `329_batch13_post_remaining_class_manifest.csv` |
| PENDING after Batch 14 | 433 | `351_batch14_post_remaining_class_manifest.csv` |
| Universe check | 700 + 433 = 1,133 | exact |
| Batch 14 overlap with Batches 01-13 | 0 | set comparison |
| Batch 14 membership in verified PENDING | 50 / 50 | set comparison |

## 2. Manifest Window

`351_batch14_post_remaining_class_manifest.csv` has 783 data rows:

- 50 `BATCH_08`
- 50 `BATCH_09`
- 50 `BATCH_10`
- 50 `BATCH_11`
- 50 `BATCH_12`
- 50 `BATCH_13`
- 50 `BATCH_14`
- 433 `PENDING`

The 783-row manifest is the historical rolling window, not the full 1,133-identity universe.

## 3. Verified Hashes

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `336_batch13_canonical_manifest.sha256` | `1c6d4fb41a884a3fdd5b11666e343d68cad68ba8abeb2f6c891554082998ba4f` | 2463 |
| `329_batch13_post_remaining_class_manifest.csv` | `b98af9998bedbf21a576b782050ebc238b114052ddc166e1797ddd38c4fd7a54` | 156146 |
| `351_batch14_post_remaining_class_manifest.csv` | `8de86b649e02685cd9df866a72a1771af24bda3d280da4a46f8bd42c66343bc1` | 147137 |

## 4. DB-Only Attribution Summary

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 3 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 3 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **6** |

The 3 inheritance hypotheses are `BeaconInfo` struct members flattened into DB properties in `ClientBeaconReceiver`; locators are recorded in `350` and `354`. The 3 `UNEXPLAINED` identities are `PlagueProjectile.higher`, `BoxLauncherProjectile2.higher`, and `LauncherSeekingProjectile.but`; no class-level, parent, or struct declaration was found in the available reference trees.

## 5. Historical Preservation

- Batches 01-13 artifacts were not rewritten, normalized, regenerated, or rehashed.
- `225_batch08_canonical_manifest.sha256`, `247_batch09_canonical_manifest.sha256`, `269_batch10_canonical_manifest.sha256`, `292_batch11_canonical_manifest.sha256`, `314_batch12_canonical_manifest.sha256`, and `336_batch13_canonical_manifest.sha256` were re-verified; all covered historical hashes match.
- `270_batch10_validation_count_reconciliation.md` remains unchanged.
- The DB and binary were not modified.
- Parser V2.1 was not modified.

## 6. Final Decision

**Batch 14: FULLY CLOSED.**

- 50 identities processed; 700 cumulative; 433 PENDING remain.
- All 50 classes have evidence-based outcomes.
- All 6 DB-only identities have exactly one approved classification.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines are unchanged.
- **Mandatory stop enforced: do NOT start Batch 15. Phase 3 remains unauthorized.**
