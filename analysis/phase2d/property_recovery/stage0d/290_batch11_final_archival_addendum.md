# Batch 11 Final Archival Addendum

## 1. Verified Population Arithmetic

| Metric | Value | Verification |
|---|---:|---|
| Universe (distinct class_id with properties) | 1,133 | DB read-only query |
| Processed before Batch 11 | 500 | Batches 01-10 x 50 |
| Batch 11 selection | 50 | `271_batch11_worklist.csv` |
| Processed after Batch 11 | 550 | 500 + 50 |
| PENDING before Batch 11 | 633 | `262_batch10_post_remaining_class_manifest.csv` |
| PENDING after Batch 11 | 583 | `285_batch11_post_remaining_class_manifest.csv` |
| Universe check | 550 + 583 = 1,133 | exact |
| Batch 11 overlap with Batches 01-10 | 0 | set comparison |
| Batch 11 membership in verified PENDING | 50 / 50 | set comparison |

## 2. Manifest Window

`285_batch11_post_remaining_class_manifest.csv` has 883 data rows:

- 50 `BATCH_06`
- 50 `BATCH_07`
- 50 `BATCH_08`
- 50 `BATCH_09`
- 50 `BATCH_10`
- 50 `BATCH_11`
- 583 `PENDING`

The 883-row manifest is the historical rolling window, not the full 1,133-identity universe.

## 3. Verified Hashes

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `240_batch09_post_remaining_class_manifest.csv` | `1f6ba8270ae338a8cdc811d3eeb907457303f86a85deb4cb651345f5c6439a78` | 164,031 |
| `262_batch10_post_remaining_class_manifest.csv` | `0c95732a3970726a8f421ff70a64c34e96061a85493b8d33555e8a66627f6cc6` | 164,081 |
| `285_batch11_post_remaining_class_manifest.csv` | `79caab5ff3db43e014816b365113ad65c758a32e9cb7ef2331b0eba0f844f596` | 164,131 |

## 4. DB-Only Attribution Summary

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 38 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **39** |

The single source-tree confirmation is `SoundRepeater.SoundThingTag`, declared at class level in both trees (`SoundRepeater.uc:38`); Parser V2.1 recovered zero statements because an `#exec` directive precedes the declaration. The 38 inheritance hypotheses are struct-member declarations flattened into DB properties; locators are recorded in `284` and `288`.

## 5. Historical Preservation

- Batches 01-10 artifacts were not rewritten, normalized, regenerated, or rehashed.
- `247_batch09_canonical_manifest.sha256` and `269_batch10_canonical_manifest.sha256` were re-verified; all covered historical hashes match.
- The DB and binary were not modified.
- Parser V2.1 was not modified.

## 6. Final Decision

**Batch 11: FULLY CLOSED.**

- 50 identities processed; 550 cumulative; 583 PENDING remain.
- All 50 classes have evidence-based outcomes.
- All 39 DB-only identities have exactly one approved classification.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines are unchanged.
- **Mandatory stop enforced: do NOT start Batch 12. Phase 3 remains unauthorized.**
