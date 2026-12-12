# Batch 15 Final Archival Addendum

## 1. Verified Population Arithmetic

| Metric | Value | Verification |
|---|---:|---|
| Universe (pair-based identities with properties) | 1,133 | DB read-only query |
| Distinct `class_id` with properties | 1,133 | DB read-only query |
| Class IDs spanning multiple packages | 0 | DB read-only query |
| Processed before Batch 15 | 700 | Batches 01-14 x 50 |
| Batch 15 selection | 50 | `359_batch15_worklist.csv` |
| Processed after Batch 15 | 750 | 700 + 50 |
| PENDING before Batch 15 | 433 | `351_batch14_post_remaining_class_manifest.csv` |
| PENDING after Batch 15 | 383 | `373_batch15_post_remaining_class_manifest.csv` |
| Universe check | 750 + 383 = 1,133 | exact |
| Batch 15 overlap with Batches 01-14 | 0 | set comparison |
| Batch 15 membership in verified PENDING | 50 / 50 | set comparison |

## 2. Manifest Window

`373_batch15_post_remaining_class_manifest.csv` has 733 data rows:

- 50 `BATCH_09`
- 50 `BATCH_10`
- 50 `BATCH_11`
- 50 `BATCH_12`
- 50 `BATCH_13`
- 50 `BATCH_14`
- 50 `BATCH_15`
- 383 `PENDING`

The 733-row manifest is the historical rolling window, not the full 1,133-identity universe.

## 3. Verified Hashes

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `358_batch14_canonical_manifest.sha256` | `3c2538eb4e0547516776fcd9bda38ff3b367ce72d102a2d2086193735e9ff098` | 2462 |
| `351_batch14_post_remaining_class_manifest.csv` | `8de86b649e02685cd9df866a72a1771af24bda3d280da4a46f8bd42c66343bc1` | 147137 |
| `373_batch15_post_remaining_class_manifest.csv` | `c0fd7c473a9cef7e69ecca177b618285c93ae240a7e14f63639a8e9c404ff9af` | 138458 |

## 4. DB-Only Attribution Summary

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 4 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 3 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **8** |

The 4 inheritance hypotheses are struct members flattened into DB properties: three in `MpTeamInfo.TeamIntInfo` and one in `DeathMatch.GameWeaponClassStruct`; locators are recorded in `372` and `376`. The single `SOURCE_TREE_ALTERNATIVE_CONFIRMED` identity is `AnimatingFlag.CycleTime`, directly declared at line 26 in both reference trees but missed by the class-level var scan. The 3 `UNEXPLAINED` identities are `ACTION_PawnHealth.ACTION_KillPawns`, `ACTION_SetDynamicVariable.multiply`, and `MpTeamInfo.swat`; no class-level, parent, or struct declaration was found in the available reference trees.

## 5. Historical Preservation

- Batches 01-14 artifacts were not rewritten, normalized, regenerated, or rehashed.
- `225`, `247`, `269`, `292`, `314`, `336`, and `358` canonical manifests were re-verified; all covered historical hashes match.
- `270_batch10_validation_count_reconciliation.md` remains unchanged.
- The DB and binary were not modified.
- Parser V2.1 was not modified.

## 6. Final Decision

**Batch 15: FULLY CLOSED.**

- 50 identities processed; 750 cumulative; 383 PENDING remain.
- All 50 classes have evidence-based outcomes.
- All 8 DB-only identities have exactly one approved classification.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines are unchanged.
- **Mandatory stop enforced: do NOT start Batch 16. Phase 3 remains unauthorized.**
