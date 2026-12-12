# Batch 10 Final Archival Addendum

## 1. Verified Population Arithmetic

| Metric | Value | Verification |
|---|---:|---|
| Universe (distinct class_id/package_id with properties) | 1,133 | DB read-only query |
| Processed before Batch 10 | 450 | Batches 01-09 x 50 |
| Batch 10 selection | 50 | `248_batch10_worklist.csv` |
| Processed after Batch 10 | 500 | 450 + 50 |
| PENDING before Batch 10 | 683 | `240_batch09_post_remaining_class_manifest.csv` |
| PENDING after Batch 10 | 633 | `262_batch10_post_remaining_class_manifest.csv` |
| Universe check | 500 + 633 = 1,133 | exact |
| Batch 10 overlap with Batches 01-09 | 0 | set comparison |
| Batch 10 membership in verified PENDING | 50 / 50 | set comparison |

## 2. Manifest Window

`262_batch10_post_remaining_class_manifest.csv` has 883 data rows:

- 50 `BATCH_06`
- 50 `BATCH_07`
- 50 `BATCH_08`
- 50 `BATCH_09`
- 50 `BATCH_10`
- 633 `PENDING`

The 883-row manifest is the historical rolling window, not the full 1,133-identity universe.

## 3. Verified Hashes

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `240_batch09_post_remaining_class_manifest.csv` | `1f6ba8270ae338a8cdc811d3eeb907457303f86a85deb4cb651345f5c6439a78` | 164,031 |
| `262_batch10_post_remaining_class_manifest.csv` | `0c95732a3970726a8f421ff70a64c34e96061a85493b8d33555e8a66627f6cc6` | 164,081 |

### 3.1 Batch 10 artifact hashes (248-266)

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `248_batch10_worklist.csv` | `9ef942627dc0d9e56832d9e5cbaca7f82b94bf54279d6bfc142ce4eca6316d0d` | 9,696 |
| `250_batch10_source_resolution.csv` | `f6514576d39b8faf5e5f2373a6db49420d1021cbcc013a0909c9c0816d5a7fd5` | 8,687 |
| `251_batch10_parser_v2_1_evidence.csv` | `80fd94855ba05dc5264eb0091e9750141563fbfe25c7f6d003a88c4a5aa99727` | 17,526 |
| `252_batch10_statement_evidence.csv` | `9c41df3a0b19582fc3d84312182baf5de174b55ceb2fb19bafe2117ca1eaa09b` | 105,637 |
| `253_batch10_struct_member_evidence.csv` | `4d7f55cd53c5b07ab599af00c52a5a1cf66c3ad29bfb138734a7ae9ef755bc49` | 27,732 |
| `254_batch10_stp_inventory.csv` | `ad0220022d0bb53069f18822839ff9cfbf75daa069308a11e973b2dd71e32545` | 5,043 |
| `255_batch10_kizoky_inventory.csv` | `c74a7a3bba68f07a62b9d785005005ada0d9e2d278ed899e21d993a7835cf036` | 5,846 |
| `256_batch10_tree_comparison.csv` | `8c3a6dbf9f264fb55bb2f730ba128b9e6bb96016f9496f6197945d1432897e53` | 5,730 |
| `257_batch10_consolidated_properties.csv` | `54e1b716a074e633b27fb2c31928068896317e9563f0d7993f97793ce70490fd` | 8,626 |
| `258_batch10_db_reconciliation.csv` | `14c647c5f31ec2a7e48ab2a91a82a8165f1d72ceb01ce572b696d5729d8377e8` | 9,242 |
| `259_batch10_property_detail.csv` | `b3939f975708de099793d9bb5aa2d3a67b976345183ee0142a1189f123e5cba5` | 15,541 |
| `260_batch10_substantive_validation.csv` | `9ede8cd6fb4a58c74c2d56d900bf0c89d3e96c28f03758d903bbea4defa60a25` | 10,196 |
| `261_batch10_db_only_attribution.csv` | `67d56d2a004c93ea9147fea1e941ae77d522514b9f9a346be9676eb1e33658da` | 4,563 |
| `262_batch10_post_remaining_class_manifest.csv` | `0c95732a3970726a8f421ff70a64c34e96061a85493b8d33555e8a66627f6cc6` | 164,081 |
| `263_batch10_statistical_definitions.md` | `1e14b7f339eabd88a570dbc6e7c1fdbd0396f24eb226f56a4ed06a79f47745ad` | 3,733 |
| `264_batch10_closure_report.md` | `25e4db3cf9aa0634032981506940c29c26a3ca8d7e122cb87c8af8b94e3db407` | 13,314 |
| `265_batch10_db_only_attribution_classification_audit.csv` | `f0e6da390f3e892024fa1dcfce69ddd30373bd7eec3439c95ebe3d6ade92bbb6` | 4,075 |
| `266_batch10_struct_member_statistical_closure.md` | `992b1f9bd36335e42212da929ad4c96fa9f0ddbc086128b1aa02a8c2f9719a86` | 2,541 |
| `267_batch10_final_archival_addendum.md` | `9907ccbc5b9bd1374081b0cca800cecaa4c8841d90c027ad3f911399f4cfb388` | 5,156 |

## 4. DB-Only Attribution Summary

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 0 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 36 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **37** |

The single source-tree confirmation is `ShadowBitmapMaterial.TextureInterfaces`, declared at class level in both trees (`ShadowBitmapMaterial.uc:6`); Parser V2.1 missed it, so it was confirmed by direct source inspection.

The 36 unresolved identities have no class-level, parent, or struct declaration found in either source tree and retain `UNEXPLAINED`.

## 5. Historical Preservation

- Batches 01-09 artifacts were not rewritten, normalized, regenerated, or rehashed.
- `247_batch09_canonical_manifest.sha256` was re-verified; all covered historical hashes match.
- The DB and binary were not modified.
- Parser V2.1 was not modified.

## 6. Final Decision

**Batch 10: FULLY CLOSED.**

- 50 identities processed; 500 cumulative; 633 PENDING remain.
- All 50 classes have evidence-based outcomes.
- All 37 DB-only identities have exactly one approved classification.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines are unchanged.
- **Mandatory stop enforced: do NOT start Batch 11. Phase 3 remains unauthorized.**
