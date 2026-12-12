# Batch 09 Final Archival Addendum

## 1. Verified Population Arithmetic

| Metric | Value | Verification |
|---|---:|---|
| Universe (distinct class_id/package_id with properties) | 1,133 | DB read-only query |
| Processed before Batch 09 | 400 | Batches 01-08 x 50 |
| Batch 09 selection | 50 | `226_batch09_worklist.csv` |
| Processed after Batch 09 | 450 | 400 + 50 |
| PENDING before Batch 09 | 733 | `217_batch08_post_remaining_class_manifest.csv` |
| PENDING after Batch 09 | 683 | `240_batch09_post_remaining_class_manifest.csv` |
| Universe check | 450 + 683 = 1,133 | exact |
| Batch 09 overlap with Batches 01-08 | 0 | set comparison |
| Batch 09 membership in verified PENDING | 50 / 50 | set comparison |

## 2. Manifest Window

`240_batch09_post_remaining_class_manifest.csv` has 883 data rows:

- 50 `BATCH_06`
- 50 `BATCH_07`
- 50 `BATCH_08`
- 50 `BATCH_09`
- 683 `PENDING`

The 883-row manifest is the historical rolling window, not the full 1,133-identity universe. The full universe is reconciled in Section 1 and in `242_batch09_closure_report.md`.

## 3. Verified Hashes

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `217_batch08_post_remaining_class_manifest.csv` | `8d2d311188ecb56301da089eaf6155c56ef06558ee2e05039019abe53e9e8a48` | 164,865 |
| `226_batch09_worklist.csv` | `2616bd6f90b90081f9729d48b3b530418b6fa4b255fa22bf846efc92d2166e95` | 9,596 |
| `240_batch09_post_remaining_class_manifest.csv` | `1f6ba8270ae338a8cdc811d3eeb907457303f86a85deb4cb651345f5c6439a78` | 164,031 |

### 3.1 Batch 09 artifact hashes (226-244)

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `226_batch09_worklist.csv` | `2616bd6f90b90081f9729d48b3b530418b6fa4b255fa22bf846efc92d2166e95` | 9,596 |
| `227_batch09_frozen_input_manifest.sha256` | `f4c479eebdbe6688f9a8bed13d558ac027b6df5064b16f5af224ff494db0a85a` | 16,189 |
| `228_batch09_source_resolution.csv` | `accff812ea2a576c93923805e25a6664f48fb0a4e5f3b605b830033262d2aeac` | 8,601 |
| `229_batch09_parser_v2_1_evidence.csv` | `e918682c1c89de1aaccc3974983bd8db8fced6e453694e138498879a2f6ae9da` | 20,502 |
| `230_batch09_statement_evidence.csv` | `a65f668450ba6ad605c97d64cad1a300ed5894fabc9ea52d4e3fb11cc799eed7` | 119,789 |
| `231_batch09_struct_member_evidence.csv` | `018320107a0c4014c520767783ab4b44e8b7e64c4390ea0fb3e8dea67220f24d` | 35,547 |
| `232_batch09_consolidated_properties.csv` | `36e99bffaf44ba09f8400199b02eb27cea53ef0bca2321684b30587dc79e27b3` | 10,004 |
| `233_batch09_stp_inventory.csv` | `fc194d5e82b1e91fbe0961121f821f7c15ade9226a4cfff2b828181a2c36375c` | 6,608 |
| `234_batch09_kizoky_inventory.csv` | `cbeedd47fdb1e07986b03acba2ea4bc964802b845b2f85de7d180cb440b5bb47` | 6,794 |
| `235_batch09_tree_comparison.csv` | `3eacfec55641e18087bd50df2aee619852448665a3f5b17f160d8e035dbb6c13` | 6,725 |
| `236_batch09_db_reconciliation.csv` | `96e6d89d1cc3551366c366a045aa343646e6268fc446c89b317cf193330fdb1e` | 10,408 |
| `237_batch09_property_detail.csv` | `555ed01ef48928926942618d80c82af3435b0798359f3b16c7c011687fa4a37f` | 19,501 |
| `238_batch09_substantive_validation.csv` | `35e91d55265ba3bca08d18603207f9e891324407fde23fdf1e04fc08bf98d2ce` | 11,577 |
| `239_batch09_db_only_attribution.csv` | `57ebd954ee5a90ff0da937f2e67d5971d19b5624afe3d4af5068f61f41b1b105` | 20,407 |
| `240_batch09_post_remaining_class_manifest.csv` | `1f6ba8270ae338a8cdc811d3eeb907457303f86a85deb4cb651345f5c6439a78` | 164,031 |
| `241_batch09_statistical_definitions.md` | `5bdd2688b9439cb26aa1fdcb8d7ca547aa928bac22d96e4ab2c7edf270752d7d` | 5,067 |
| `242_batch09_closure_report.md` | `c9253b8b820ad6dba25192698cae9a17fe10c59e022927c9c13c082f4be70be9` | 14,438 |
| `243_batch09_db_only_attribution_classification_audit.csv` | `3922fad79b46f4023a1761d61fe3f1e6145060c56f35be8970f1945e89f93752` | 20,407 |
| `244_batch09_struct_member_statistical_closure.md` | `6d37e265179a79778b29397b2f29edae261a13a71f944dc4718e1369cbf935dc` | 2,636 |

## 4. Stale-Hash Finding (Preserved, Not Rewritten)

`219_batch08_final_closure_report.md` records the SHA-256 of `217` as:

`9bffd5245345bc0cc6d6e1ee8e66d2992a29c870d98d7038eab7beacd36b9322`

The actual SHA-256 is:

`8d2d311188ecb56301da089eaf6155c56ef06558ee2e05039019abe53e9e8a48`

`223_batch08_final_archival_addendum.md`, `224_batch08_complete_artifact_inventory.csv`, and `225_batch08_canonical_manifest.sha256` agree with the actual hash. `219` is preserved byte-identically. This is a historical documentation inconsistency, not a data-integrity failure and not a stop condition.

## 5. DB-Only Attribution Summary

| Classification | Count |
|---|---:|
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 67 |
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **68** |

The 67 unresolved identities are struct members (or struct members with a same-named ancestor declaration) and retain an unresolved classification. The single source-tree confirmation is `Note.Text`, declared at class level in both trees; Parser V2.1 missed it because of the `#exec` preamble.

## 6. Historical Preservation

- Batches 01-08 artifacts were not rewritten, normalized, regenerated, or rehashed.
- `219_batch08_final_closure_report.md` was not edited.
- `215_batch08_substantive_validation.csv` was not edited; its historical original hash remains `NOT_VERIFIABLE`, with the correction history preserved in `222_batch08_scenemanager_validation_correction_history.md`.
- The DB and binary were not modified.
- Parser V2.1 was not modified.
- One transient parser output, `parser_v2/latest_results_v2_1.json`, was refreshed by a direct CLI smoke test. It is not listed in any `.sha256` manifest or artifact inventory and is not a sealed historical artifact. This is recorded in `resume_batch09/batch09_preflight_summary.md`.

## 7. Final Decision

**Batch 09: FULLY CLOSED.**

- 50 identities processed; 450 cumulative; 683 PENDING remain.
- All 50 classes have evidence-based outcomes.
- All 68 DB-only identities have exactly one approved classification.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines are unchanged.
- The stale `219` hash is documented separately and preserved.

**Mandatory stop enforced: do NOT start Batch 10. Phase 3 remains unauthorized.**
