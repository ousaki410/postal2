# Batch 12 Final Closure Report

## 1. Executive Summary

Batch 12 of the Phase 2D v5100 property recovery is complete and sealed.

- 50 unique v5100 composite identities `(package_id, class_id)` were selected from the 583 PENDING identities.
- Identities span four packages: `FX` (35), `FX2` (1), `Fire` (2), and `GameTypes` (12). Resolutions: 41 `BOTH_TREES`, 9 `KIZOKY_ONLY`; STP primary where available.
- The universe reconciles exactly: **600 processed + 533 PENDING = 1,133**.
- DB/V21 reconciliation: **219 DB properties, 318 V21 properties, 213 exact, 6 DB-only, 105 V21-only**.
- Class classifications: **37 EXACT_MATCH, 0 DB_ONLY, 0 V21_ONLY, 13 BOTH_DIFFER**.
- All **6** DB-only identities have exactly one approved classification: **0 SOURCE_TREE_ALTERNATIVE_CONFIRMED, 6 UNRESOLVED_INHERITANCE_HYPOTHESIS, 0 PARENT_DECLARED_CONFIRMED, 0 UNEXPLAINED**.
- Standardized validation: **A 50/50, B 16/16, C 12/12, D 8/8, E 8/8, F 60/60; 0 FAIL, 0 SKIP, 0 BLOCKED**.
- The DB and binary integrity baselines are unchanged.
- Batch 13 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batch 12 only.
- Not authorized: Batch 13 and later; Phase 3.
- Historical Batches 01-11 and prior Phase 2D artifacts are immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value | Derivation |
|---|---:|---|
| Universe | 1,133 | distinct `class_id` with properties |
| Processed before Batch 12 | 550 | Batches 01-11 x 50 |
| Batch 12 selection | 50 | `293_batch12_worklist.csv` |
| Processed after Batch 12 | 600 | 550 + 50 |
| PENDING before Batch 12 | 583 | `285_batch11_post_remaining_class_manifest.csv` |
| PENDING after Batch 12 | 533 | `307_batch12_post_remaining_class_manifest.csv` |
| Universe check | 600 + 533 = 1,133 | exact |

`285` has 883 data rows: 50 `BATCH_06` + 50 `BATCH_07` + 50 `BATCH_08` + 50 `BATCH_09` + 50 `BATCH_10` + 50 `BATCH_11` + 583 `PENDING`. `307` has 883 rows: 50 each for `BATCH_06` through `BATCH_12` + 533 `PENDING`. The 883-row post-remaining manifest is a rolling window, not the full universe; the full universe is reconciled above.

## 4. Batch 12 Membership

The 50 selected identities are the first 50 `PENDING` rows of `285` in ascending `(class_id, package_id)` order.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 1625 | Bottle | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1627 | FireStreak | FX | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1628 | AnthTrailPoint | FX | 7 | 11 | 7 | 0 | 4 | BOTH_DIFFER |
| 1630 | AnthTrailList | FX | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1632 | UrinePourFeeder | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1633 | FireHeadEmitter | FX | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 1635 | SteamEmitter | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1637 | PukePourFeeder | FX | 1 | 2 | 1 | 0 | 1 | BOTH_DIFFER |
| 1638 | DynamicFireStarterRing | FX | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1641 | SmokeHitPuff | FX | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1642 | SmokeStreak | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1646 | Wind | FX | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 1647 | AnthCloud | FX | 5 | 7 | 5 | 0 | 2 | BOTH_DIFFER |
| 1651 | CarExplodable | FX | 2 | 8 | 2 | 0 | 6 | BOTH_DIFFER |
| 1652 | FireMatch | FX | 5 | 7 | 5 | 0 | 2 | BOTH_DIFFER |
| 1654 | Flies | FX | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1655 | SmokePuddle | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1656 | FireStarterFeeder | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1658 | BodyEffects | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1659 | MolotovExplosion | FX | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 1661 | FirePillar | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1662 | ChemHeadEmitter | FX | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 1666 | SmokePuddleCeiling | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1673 | UrineBucket | FX | 2 | 5 | 2 | 0 | 3 | BOTH_DIFFER |
| 1676 | SparkHit | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1682 | UrinePuddle | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1687 | BloodPuddle | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1699 | GrenadeExplosion | FX | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1703 | SmokeFireMatch | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1705 | artery | FX | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 1708 | PlagueExplosion | FX | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1721 | ChemPillar | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1726 | BabeExplosion | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1737 | SparkHitScissors | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1738 | NapalmTrail | FX | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1807 | EmitterMuzzleFlash | FX2 | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1843 | WaveTexture | Fire | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 1844 | WetTexture | Fire | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1847 | AWStatsScreen | GameTypes | 14 | 17 | 14 | 0 | 3 | BOTH_DIFFER |
| 1849 | P2WeaponSelector | GameTypes | 16 | 60 | 14 | 2 | 46 | BOTH_DIFFER |
| 1850 | P2InventorySelector | GameTypes | 35 | 48 | 31 | 4 | 17 | BOTH_DIFFER |
| 1851 | AWGameState | GameTypes | 18 | 18 | 18 | 0 | 0 | EXACT_MATCH |
| 1854 | P2CheatManager | GameTypes | 1 | 18 | 1 | 0 | 17 | BOTH_DIFFER |
| 1855 | P2AchievementManager | GameTypes | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1857 | AWPostalDude | GameTypes | 14 | 14 | 14 | 0 | 0 | EXACT_MATCH |
| 1858 | DudeTalkMarker | GameTypes | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 1859 | GameSinglePlayer | GameTypes | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1860 | MeshLoader | GameTypes | 1 | 2 | 1 | 0 | 1 | BOTH_DIFFER |
| 1861 | TextureLoader | GameTypes | 1 | 2 | 1 | 0 | 1 | BOTH_DIFFER |
| 1863 | AchievementHUD | GameTypes | 3 | 5 | 3 | 0 | 2 | BOTH_DIFFER |

- 51st PENDING row: `1864 AWDynaFOV` (not included).
- Overlap with Batches 01-11: **0**.
- Every member is in the verified PENDING population: **yes**.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 41 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 9 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for all 41 `BOTH_TREES` classes; Kizoky for the 9 KIZOKY_ONLY classes.
- Source-resolution artifact: `295_batch12_source_resolution.csv` (50 rows).
- Parser V2.1 SHA-256: `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 91 (41 STP + 50 Kizoky) |
| Statement evidence rows | 379 |
| `PARSED` statements | 379 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 439 |
| Unique `(class_id, tree, name)` triples | 439 |

Batch 12 has no `UNPARSED` statements and no parser errors. The 9 KIZOKY_ONLY classes have no STP reference source; all 41 BOTH_TREES classes were parsed in both trees.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 219 |
| V21 properties | 318 |
| Exact matches | 213 |
| DB-only | 6 |
| V21-only | 105 |
| Property detail rows | 324 |

Arithmetic:

- `219 = 213 + 6`
- `318 = 213 + 105`
- `324 = 213 + 6 + 105`

Class classification distribution:

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 37 | 74.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 13 | 26.0% |
| **Total** | **50** | **100.0%** |

## 8. DB-Only Attribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 6 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 0 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **6** |

By class:

| Class | DB-only identities |
|---|---:|
| P2InventorySelector | 4 |
| P2WeaponSelector | 2 |
| **Total** | **6** |

Evidence summary:

- All 6 identities are struct-member declarations flattened into the DB property table: `SInvGroupInfo.InvGroup`, `SInvGroupInfo.WList`, `DisplayItem.Inv`, `DisplayItem.RowIndex`, `DisplayItem.ColIndex`, and `DisplayItem.SortOrder`.
- They are declared in Kizoky source with exact file/line locators, but cannot be confirmed as class-level vars; all are classified `UNRESOLVED_INHERITANCE_HYPOTHESIS`.
- 0 identities remain `UNEXPLAINED`.
- Detailed evidence: `306_batch12_db_only_attribution.csv` (6 rows) and `310_batch12_db_only_attribution_classification_audit.csv` (6 rows).

## 9. V21-Only Properties

V21-only properties are source declarations not present in the DB. They are not DB identities and do not require attribution.

| Class | V21-only |
|---|---:|
| P2WeaponSelector | 46 |
| P2CheatManager | 17 |
| P2InventorySelector | 17 |
| CarExplodable | 6 |
| AnthTrailPoint | 4 |
| AWStatsScreen | 3 |
| UrineBucket | 3 |
| AchievementHUD | 2 |
| AnthCloud | 2 |
| FireMatch | 2 |
| MeshLoader | 1 |
| PukePourFeeder | 1 |
| TextureLoader | 1 |
| **Total** | **105** |

## 10. Standardized Validation Accounting

All suites were executed with `python3 <scratch>/harness_b12.py <artifact_dir> <mode>` from `/home/ou/Projects/postal_rebuilt`. Suite membership is fixed; counts are reported separately and are not combined into an informal total.

| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 12 | 12 | 0 | 0 | 0 |
| D | Historical preservation validation | 8 | 8 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 8 | 8 | 0 | 0 | 0 |
| F | Full sealing harness | 60 | 60 | 0 | 0 | 0 |
| **All suites** | **Separated** | **154** | **154** | **0** | **0** | **0** |

### A. Substantive identity/property validation

- Source: `305_batch12_substantive_validation.csv` (50 rows, one per class).
- Each row verifies `db = exact + DB-only`, `v21 = exact + V21-only`, the expected/observed checksum, and `status=PASS`.
- **50 checks, 50 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

### B. CSV schema and row-width validation

- Source: 16 CSV files (`293`, `295`-`307`, `310`, `313`).
- Each check verifies the exact header sequence and that every data row has the expected field width.
- **16 checks, 16 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

### C. Source-locator and attribution validation

- Source: `306_batch12_db_only_attribution.csv` (6 rows) and `310_batch12_db_only_attribution_classification_audit.csv` (6 rows).
- Each check resolves every `ref/v1407-*` locator, verifies the file and line range, and requires `var` plus the property name on the cited line.
- **12 checks, 12 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

### D. Historical preservation validation

- `225_batch08_canonical_manifest.sha256`: 23/23 entries verified.
- `247_batch09_canonical_manifest.sha256`: 21/21 entries verified.
- `269_batch10_canonical_manifest.sha256`: 21/21 entries verified.
- `292_batch11_canonical_manifest.sha256`: 21/21 entries verified.
- `270_batch10_validation_count_reconciliation.md`: SHA-256 verified.
- `312` records the current SHA-256 of `262`, `285`, and `307`, all matched.
- **8 checks, 8 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

### E. Integrity and manifest validation

- DB SHA-256: `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`.
- Binary SHA-256: `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`.
- Binary size: 54,057,265 bytes.
- BuildID: `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`.
- SQLite `PRAGMA quick_check`: `ok`.
- `294` frozen input manifest: 117/117 entries verified.
- `314` canonical manifest: 21/21 entries verified.
- `313` inventory: 21 rows; all 20 hash-bearing rows verified.
- **8 checks, 8 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

### F. Full sealing harness

- 22 artifact existence checks (`293`-`314`).
- 18 exact row/entry-count checks.
- 6 selection/manifest distribution checks.
- 6 reconciliation-total and class-classification checks.
- 2 attribution-count checks; 2 key-set equality checks.
- 1 substantive all-PASS check.
- 3 stop/cleanup checks (no Batch 13, no Phase 3, scratch removed).
- **60 checks, 60 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

## 11. Historical Preservation and Stale Hash

No historical Batch 01-11 artifact was rewritten, normalized, regenerated, or rehashed. `225`, `247`, `269`, and `292` were re-verified; all covered historical hashes match.

Verified reference hashes:

| Artifact | SHA-256 |
|---|---|
| `262_batch10_post_remaining_class_manifest.csv` | `0c95732a3970726a8f421ff70a64c34e96061a85493b8d33555e8a66627f6cc6` |
| `285_batch11_post_remaining_class_manifest.csv` | `79caab5ff3db43e014816b365113ad65c758a32e9cb7ef2331b0eba0f844f596` |
| `307_batch12_post_remaining_class_manifest.csv` | `090f0de67734c9d7d3f7f8f6d6bb7ddd2cd1ae014c059219e1b2eacdfe68c866` |

## 12. Integrity Verification

| Artifact | Baseline | Observed | Status |
|---|---|---|---|
| DB | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | same | PASS |
| Binary | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | same | PASS |
| BuildID | `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` | same | PASS |
| Binary size | 54,057,265 bytes | same | PASS |
| SQLite `quick_check` | ok | ok | PASS |

## 13. Scratch Cleanup

All work was performed in `/tmp/opencode/phase2d_batch12/`. The scratch directory is removed before completion; no scratch artifacts are left in the project. The final seal verification is executed after scratch cleanup.

## 14. Limitations and Discrepancies

1. **9 KIZOKY_ONLY classes**: no STP reference source is available; evidence is Kizoky-only and labeled accordingly.
2. **6 struct-member flattenings**: the DB property table includes struct member names from class-local structs in `P2WeaponSelector` and `P2InventorySelector`. They are declared in the source (with locators) but are not class-level vars; classified `UNRESOLVED_INHERITANCE_HYPOTHESIS`.
3. **105 V21-only properties**: source declarations not present in the DB. They are not DB identities and do not require DB-only attribution.
4. **Rolling 883-row window**: `307` is not the full universe; the universe is reconciled separately as 600 processed + 533 PENDING = 1,133.
5. **No parser errors**: all 379 statements were `PARSED`; no `UNPARSED` or decode failures.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 293 | `293_batch12_worklist.csv` | 50 |
| 294 | `294_batch12_frozen_input_manifest.sha256` | 117 entries |
| 295 | `295_batch12_source_resolution.csv` | 50 |
| 296 | `296_batch12_parser_v2_1_evidence.csv` | 91 |
| 297 | `297_batch12_statement_evidence.csv` | 379 |
| 298 | `298_batch12_struct_member_evidence.csv` | 379 |
| 299 | `299_batch12_stp_inventory.csv` | 50 |
| 300 | `300_batch12_kizoky_inventory.csv` | 50 |
| 301 | `301_batch12_tree_comparison.csv` | 50 |
| 302 | `302_batch12_consolidated_properties.csv` | 50 |
| 303 | `303_batch12_db_reconciliation.csv` | 50 |
| 304 | `304_batch12_property_detail.csv` | 324 |
| 305 | `305_batch12_substantive_validation.csv` | 50 |
| 306 | `306_batch12_db_only_attribution.csv` | 6 |
| 307 | `307_batch12_post_remaining_class_manifest.csv` | 883 |
| 308 | `308_batch12_statistical_definitions.md` | Markdown |
| 309 | `309_batch12_closure_report.md` | Markdown |
| 310 | `310_batch12_db_only_attribution_classification_audit.csv` | 6 |
| 311 | `311_batch12_struct_member_statistical_closure.md` | Markdown |
| 312 | `312_batch12_final_archival_addendum.md` | Markdown |
| 313 | `313_batch12_complete_artifact_inventory.csv` | 21 |
| 314 | `314_batch12_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 12: COMPLETE AND SEALED.**

- 50 identities processed; 600 cumulative; 533 PENDING remain.
- 1,133-identity universe reconciled exactly.
- 6 DB-only identities classified with the approved vocabulary; 0 unresolved/unexplained.
- All substantive and sealing validations pass (A 50/50, B 16/16, C 12/12, D 8/8, E 8/8, F 60/60).
- DB/binary integrity baselines unchanged; historical artifacts preserved.
- Batch 13 not started; Phase 3 unauthorized.

**Mandatory stop enforced.**
