# Batch 22 Final Archival Addendum

## 1. Verified Population Arithmetic

| Metric | Value | Verification |
|---|---:|---|
| Universe (pair-based identities with properties) | 1,133 | DB read-only query |
| Processed before Batch 22 | 1050 | Batches 01-21 x 50 |
| Batch 22 selection | 50 | `514_batch22_worklist.csv` |
| Processed after Batch 22 | 1100 | 1050 + 50 |
| PENDING before Batch 22 | 83 | `506_batch21_post_remaining_class_manifest.csv` |
| PENDING after Batch 22 | 33 | `528_batch22_post_remaining_class_manifest.csv` |
| Universe check | 1100 + 33 = 1,133 | exact |
| Batch 22 overlap with Batches 01-21 | 0 | set comparison |
| Batch 22 membership in verified PENDING | 50 / 50 | set comparison |

## 2. Manifest Window

`528_batch22_post_remaining_class_manifest.csv` has 383 data rows: 50 each of `BATCH_16` through `BATCH_22`, plus 33 `PENDING`.

## 3. Verified Hashes

| Artifact | SHA-256 | Bytes |
|---|---|---:|
| `513_batch21_canonical_manifest.sha256` | `16ab8788965b449ce22b3e197aef64e3e09db8150fcce52bf72b863a00616608` | 2468 |
| `506_batch21_post_remaining_class_manifest.csv` | `56facb3e421f2132bc6667ae7a061855a91ae4923d24cac633bae28ffc9dfc8a` | 83151 |
| `528_batch22_post_remaining_class_manifest.csv` | `d70e9bd17917db398df389a6003401f4c06701dd757b2783436709596bf700da` | 73947 |
| `381_batch15_parser_tree_run_reconciliation.md` | `6ef9e40abc4b780867209f5369113f8e8461ea4480ec6c62f6c8bc3fe023973a` | 17281 |

## 4. DB-Only Attribution Summary

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 5 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 8 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 1 |
| **Total** | **14** |

By class:
| UWindowWindow | 5 |
| UTServerAdminSpectator | 4 |
| UWindowClientWindow | 1 |
| UWindowLookAndFeel | 1 |
| UWindowPulldownMenu | 1 |
| UWindowRootWindow | 1 |
| UWindowWin95LookAndFeel | 1 |
| **Total** | **14** |

The 8 struct-member items remain `UNRESOLVED_INHERITANCE_HYPOTHESIS`. The 5 active declarations missed by the parser remain `SOURCE_TREE_ALTERNATIVE_CONFIRMED`. `UWindowLookAndFeel.bevels` remains `UNEXPLAINED` because its active source provenance is not confirmed.

## 5. Historical Preservation

- Batches 01-21 artifacts were not rewritten, normalized, regenerated, or rehashed.
- All prior canonical manifests re-verified.
- The DB and binary were not modified.
- Parser V2.1 was not modified.

## 6. Final Decision

**Batch 22: FULLY CLOSED.**

- 50 identities processed; 1100 cumulative; 33 PENDING remain.
- All 50 classes have evidence-based outcomes.
- All 50 substantive validation checks pass.
- Historical artifacts and integrity baselines are unchanged.
- **Mandatory sequencing enforced: do not start Batch 23 until Batch 22 is sealed.**
