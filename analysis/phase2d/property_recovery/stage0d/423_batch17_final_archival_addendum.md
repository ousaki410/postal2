# Batch 17 Final Archival Addendum

## 1. Verified Population Arithmetic

| Metric | Value | Verification |
|---|---:|---|
| Universe (pair-based identities with properties) | 1,133 | DB read-only query |
| Distinct `class_id` with properties | 1,133 | DB read-only query |
| Class IDs spanning multiple packages | 0 | DB read-only query |
| Processed before Batch 17 | 800 | Batches 01-16 x 50 |
| Batch 17 selection | 50 | `404_batch17_worklist.csv` |
| Processed after Batch 17 | 850 | 800 + 50 |
| PENDING before Batch 17 | 333 | `396_batch16_post_remaining_class_manifest.csv` |
| PENDING after Batch 17 | 283 | `418_batch17_post_remaining_class_manifest.csv` |
| Universe check | 850 + 283 = 1,133 | exact |
| Batch 17 overlap with Batches 01-16 | 0 | set comparison |
| Batch 17 membership in verified PENDING | 50 / 50 | set comparison |

## 2. Manifest Window

`418_batch17_post_remaining_class_manifest.csv` has 633 data rows:

- 50 `BATCH_11`
- 50 `BATCH_12`
- 50 `BATCH_13`
- 50 `BATCH_14`
- 50 `BATCH_15`
- 50 `BATCH_16`
- 50 `BATCH_17`
- 283 `PENDING`

The 633-row manifest is the historical rolling window, not the full 1,133-identity universe.

## 3. Verified Hashes

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `403_batch16_canonical_manifest.sha256` | `b90d5e2edcda8c228ba63288610afc11962c7057ae4fa8557a9bf15e2305ca9a` | 2462 |
| `396_batch16_post_remaining_class_manifest.csv` | `f01650e4a31f5408496cf9bcf4981448aeb1e075faf7a45227ffa0db0c630668` | 129093 |
| `418_batch17_post_remaining_class_manifest.csv` | `7570f090f2bc3dd8538eacc6ae10bbe82dacb1e81d54c1461ba705344d0ace65` | 119628 |
| `381_batch15_parser_tree_run_reconciliation.md` | `6ef9e40abc4b780867209f5369113f8e8461ea4480ec6c62f6c8bc3fe023973a` | 17281 |

## 4. DB-Only Attribution Summary

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 58 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **58** |

By class:

| Class | DB-only identities |
|---|---:|
| P2EAIController | 14 |
| DisplayManager | 12 |
| EasterEgg | 12 |
| P2EHandsWeapon | 6 |
| P2EWeaponSelectionMenu | 6 |
| P2EUtils | 4 |
| P2EVendingMachineInteraction | 4 |

All 58 DB-only identities are struct-member declarations in seven classes: `P2EVendingMachineInteraction`, `P2EHandsWeapon`, `P2EWeaponSelectionMenu`, `P2EAIController`, `P2EUtils`, `EasterEgg`, and `DisplayManager`. They have 59 exact declaration locators in `417` and `421`. Struct-member flattening does not prove class-level ownership, so no identity was promoted to `PARENT_DECLARED_CONFIRMED` or another classification.

## 5. Historical Preservation

- Batches 01-16 artifacts were not rewritten, normalized, regenerated, or rehashed.
- `225`, `247`, `269`, `292`, `314`, `336`, `358`, `380`, and `403` canonical manifests were re-verified; all covered historical hashes match.
- `270_batch10_validation_count_reconciliation.md` remains unchanged.
- `381_batch15_parser_tree_run_reconciliation.md` remains unchanged.
- The DB and binary were not modified.
- Parser V2.1 was not modified.

## 6. Final Decision

**Batch 17: FULLY CLOSED.**

- 50 identities processed; 850 cumulative; 283 PENDING remain.
- All 50 classes have evidence-based outcomes.
- All 58 DB-only identities have exactly one approved classification.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines are unchanged.
- **Mandatory stop enforced: do NOT start Batch 18. Phase 3 remains unauthorized.**
