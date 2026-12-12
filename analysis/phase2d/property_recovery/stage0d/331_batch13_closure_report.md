# Batch 13 Closure Report

## 1. Executive Summary

- Batch 13 processed exactly **50** verified PENDING identities (`1864`-`1937`).
- The pair-based universe is **1,133**; Batch 13 advances the cumulative total from **600** to **650**, leaving **483** PENDING.
- Source resolution: **28 BOTH_TREES, 0 STP_ONLY, 22 KIZOKY_ONLY, 0 NEITHER_TREE**.
- Parser V2.1 executed **78** tree runs and produced **463** statement rows: **458 PARSED** and **5 UNPARSED**.
- DB/V21 reconciliation: **270 DB properties, 304 V21 properties, 264 exact, 6 DB-only, 40 V21-only**.
- Class classifications: **29 EXACT_MATCH, 0 DB_ONLY, 0 V21_ONLY, 21 BOTH_DIFFER**.
- All **6** DB-only identities have exactly one approved classification: **4 UNRESOLVED_INHERITANCE_HYPOTHESIS, 2 UNEXPLAINED**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 14 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batch 13 only.
- Not authorized: Batch 14 and later; Phase 3.
- Historical Batches 01-12 are sealed and immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value |
|---|---:|
| Identity universe, pair key `(class_id, package_id)` | 1133 |
| Distinct `class_id` with property rows | 1133 |
| Class IDs associated with more than one package ID | 0 |
| Property rows | 10354 |
| Processed before Batch 13 | 600 |
| Batch 13 selected | 50 |
| Processed after Batch 13 | 650 |
| PENDING before Batch 13 | 533 |
| PENDING after Batch 13 | 483 |
| Universe check | 650 + 483 = 1,133 |
| Batch 13 overlap with Batches 01-12 | 0 |
| Batch 13 membership in verified PENDING | 50 / 50 |

**Pair-key finding.** The pair-based universe is 1,133 and the distinct `class_id` count is also 1,133; 0 class IDs span more than one package ID. The Batch 12 phrase "distinct class_id with property rows" is therefore shorthand for the pair-based universe in this dataset, not a counting discrepancy. The historical Batch 12 report was not modified.

## 4. Batch 13 Membership

The 50 selected identities are the first 50 `PENDING` rows of `307` in ascending `(class_id, package_id)` order. The 51st PENDING row is `1938 PlagueProjectile`.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 1864 | AWDynaFOV | GameTypes | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 1865 | AWGameSP | GameTypes | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1867 | DialogLoader | GameTypes | 3 | 2 | 1 | 2 | 1 | BOTH_DIFFER |
| 1869 | ACTION_SaveGame | GameTypes | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1870 | AWWrapHUD | GameTypes | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1871 | AWDudePlayer | GameTypes | 13 | 13 | 13 | 0 | 0 | EXACT_MATCH |
| 1872 | AWTrigger | GameTypes | 4 | 6 | 4 | 0 | 2 | BOTH_DIFFER |
| 1873 | PreLoader | GameTypes | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1874 | TriggerCounter | GameTypes | 2 | 3 | 2 | 0 | 1 | BOTH_DIFFER |
| 1875 | AWPGameInfo | GameTypes | 1 | 3 | 1 | 0 | 2 | BOTH_DIFFER |
| 1876 | ACTION_AdjustStat | GameTypes | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 1877 | GameSinglePlayerDemo | GameTypes | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1878 | CreditsGameInfoP2 | GameTypes | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1879 | AchievementProgressMessage | GameTypes | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1880 | ACTION_UnlockAchievement | GameTypes | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1881 | ACTION_SwitchDudeInventory | GameTypes | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1884 | AchievementUnlockMessage | GameTypes | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1886 | ACTION_EnemyHealth | GameTypes | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1887 | ACTION_AbortKillCount | GameTypes | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1889 | ACTION_KillCounter | GameTypes | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1894 | AWMover | GameTypes | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1904 | RifleWeapon | Inventory | 22 | 24 | 22 | 0 | 2 | BOTH_DIFFER |
| 1907 | UrethraAmmoInv | Inventory | 4 | 3 | 3 | 1 | 0 | BOTH_DIFFER |
| 1908 | DualCatableWeapon | Inventory | 27 | 29 | 27 | 0 | 2 | BOTH_DIFFER |
| 1909 | LauncherProjectile | Inventory | 13 | 13 | 12 | 1 | 1 | BOTH_DIFFER |
| 1910 | ShovelAmmoInv | Inventory | 3 | 6 | 3 | 0 | 3 | BOTH_DIFFER |
| 1911 | GrenadeWeapon | Inventory | 13 | 14 | 13 | 0 | 1 | BOTH_DIFFER |
| 1912 | UrethraWeapon | Inventory | 7 | 14 | 7 | 0 | 7 | BOTH_DIFFER |
| 1913 | GrenadeProjectile | Inventory | 9 | 11 | 9 | 0 | 2 | BOTH_DIFFER |
| 1914 | ShotGunBulletAmmoInv | Inventory | 4 | 8 | 4 | 0 | 4 | BOTH_DIFFER |
| 1915 | DualGrenadeWeapon | Inventory | 13 | 13 | 13 | 0 | 0 | EXACT_MATCH |
| 1916 | ShovelWeapon | Inventory | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 1917 | FootAmmoInv | Inventory | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1918 | LauncherSeekingProjectileTrad | Inventory | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 1919 | NapalmProjectile | Inventory | 5 | 6 | 5 | 0 | 1 | BOTH_DIFFER |
| 1921 | RifleProjectile | Inventory | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1922 | RadarInv | Inventory | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 1923 | ShockerWeapon | Inventory | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 1924 | NPCUrethraWeapon | Inventory | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 1925 | BouncyProjectile | Inventory | 1 | 2 | 1 | 0 | 1 | BOTH_DIFFER |
| 1926 | PistolBulletAmmoInv | Inventory | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 1927 | CatRocket | Inventory | 7 | 10 | 7 | 0 | 3 | BOTH_DIFFER |
| 1928 | MachineGunBulletAmmoInv | Inventory | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 1929 | FlavinPickup | Inventory | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1930 | MrDKNadeWeapon | Inventory | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1933 | BatonAmmoInv | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1934 | HandsWeapon | Inventory | 8 | 6 | 6 | 2 | 0 | BOTH_DIFFER |
| 1935 | MultiPickup | Inventory | 2 | 3 | 2 | 0 | 1 | BOTH_DIFFER |
| 1936 | CowHeadProjectile | Inventory | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 1937 | GasCanWeapon | Inventory | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |

Packages: `GameTypes` 21, `Inventory` 29.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 28 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 22 |
| `NEITHER_TREE` | 0 |

STP is primary for the 28 `BOTH_TREES` classes; Kizoky is primary for the 22 Kizoky-only classes. Historical reference evidence is corroboration only, never direct v5100 evidence.

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 78 (28 STP + 50 Kizoky) |
| Statement evidence rows | 463 |
| `PARSED` statements | 458 |
| `UNPARSED` statements | 5 |
| Expanded member-name instances | 463 |
| Unique `(class_id, tree, name)` triples | 463 |

The 5 `UNPARSED` statements are array-type declarations preserved in `318`, `319`, and `320`:

- `DialogLoader` (1867, STP and Kizoky) line 31
- `UrethraWeapon` (1912, Kizoky) line 72
- `MultiPickup` (1935, STP and Kizoky) line 14

They are not counted as V21 properties. No decode failures occurred.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 270 |
| V21 properties | 304 |
| Exact matches | 264 |
| DB-only | 6 |
| V21-only | 40 |
| Property detail rows | 310 |

Arithmetic:

- `270 = 264 + 6`
- `304 = 264 + 40`
- `310 = 264 + 6 + 40`

Class classification distribution:

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 29 | 58.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 21 | 42.0% |
| **Total** | **50** | **100.0%** |

## 8. DB-Only Attribution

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

By class:

| Class | DB-only identities |
|---|---:|
| DialogLoader | 2 |
| HandsWeapon | 2 |
| LauncherProjectile | 1 |
| UrethraAmmoInv | 1 |

Evidence summary:

- `DialogLoader.dialog`, `DialogLoader.strClass`, `HandsWeapon.Item`, and `HandsWeapon.ItemClass` are struct-member declarations flattened into the DB property table. They are declared in both reference trees with exact struct/file/line locators, but cannot be confirmed as class-level vars; all are `UNRESOLVED_INHERITANCE_HYPOTHESIS`.
- `UrethraAmmoInv.set` and `LauncherProjectile.higher` have no class-level, parent, or struct declaration in either reference tree. The tokens occur only in comments; both remain `UNEXPLAINED`. v1407 evidence is corroboration only, not direct v5100 evidence.
- Detailed evidence: `328_batch13_db_only_attribution.csv` (6 rows) and `332_batch13_db_only_attribution_classification_audit.csv` (6 rows).

## 9. V21-Only Properties

V21-only properties are source declarations not present in the DB. They are not DB identities and do not require DB-only attribution.

| Class | V21-only |
|---|---:|
| UrethraWeapon | 7 |
| ShotGunBulletAmmoInv | 4 |
| CatRocket | 3 |
| ShovelAmmoInv | 3 |
| AWPGameInfo | 2 |
| AWTrigger | 2 |
| DualCatableWeapon | 2 |
| GrenadeProjectile | 2 |
| MachineGunBulletAmmoInv | 2 |
| PistolBulletAmmoInv | 2 |
| RifleWeapon | 2 |
| ShovelWeapon | 2 |
| BouncyProjectile | 1 |
| DialogLoader | 1 |
| GrenadeWeapon | 1 |
| LauncherProjectile | 1 |
| MultiPickup | 1 |
| NapalmProjectile | 1 |
| TriggerCounter | 1 |
| **Total** | **40** |

## 10. Standardized Validation Accounting

Executed with `python3 /tmp/opencode/phase2d_batch13/harness_b13.py <artifact_dir> pre`; counts are the actual harness results, not forced values.

| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 12 | 12 | 0 | 0 | 0 |
| D | Historical preservation validation | 9 | 9 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 8 | 8 | 0 | 0 | 0 |
| F | Full sealing harness | 74 | 74 | 0 | 0 | 0 |
| **All suites** | **Separated** | **169** | **169** | **0** | **0** | **0** |

## 11. Historical Preservation and Stale Hash

- `225_batch08_canonical_manifest.sha256`: 23/23 entries verified.
- `247_batch09_canonical_manifest.sha256`: 21/21 entries verified.
- `269_batch10_canonical_manifest.sha256`: 21/21 entries verified.
- `292_batch11_canonical_manifest.sha256`: 21/21 entries verified.
- `314_batch12_canonical_manifest.sha256`: 21/21 entries verified.
- `270_batch10_validation_count_reconciliation.md`: SHA-256 unchanged.
- Batch 12's six suites remain recorded as 154 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED; the historical report was not edited.
- No Batch 01-12 artifact was rewritten, normalized, regenerated, or rehashed.

## 12. Integrity Verification

| Item | Value |
|---|---|
| DB SHA-256 | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` |
| Binary SHA-256 | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` |
| BuildID | `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` |
| Binary size | 54,057,265 bytes |
| SQLite `quick_check` | `ok` |
| Parser V2.1 SHA-256 | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` |

## 13. Scratch Cleanup

All work was performed in `/tmp/opencode/phase2d_batch13/`. The scratch directory is removed before completion; no scratch artifacts are left in the project. Final seal verification is executed after scratch cleanup.

## 14. Limitations and Discrepancies

1. **22 KIZOKY_ONLY classes**: no STP reference source is available; evidence is Kizoky-only and labeled accordingly.
2. **4 struct-member flattenings**: DB properties include struct members from class-local structs in `DialogLoader` and `HandsWeapon`. They are declared in source with exact locators but are not class-level vars.
3. **2 UNEXPLAINED DB-only identities**: `UrethraAmmoInv.set` and `LauncherProjectile.higher`; no class-level, parent, or struct declaration was found in either reference tree.
4. **40 V21-only properties**: source declarations not present in the DB; they are not DB identities and do not require DB-only attribution.
5. **5 parser-unparsed statements**: array-type declarations preserved but not counted as recovered properties.
6. **Rolling 833-row window**: `329` is not the full universe; the universe is reconciled separately as 650 processed + 483 PENDING = 1,133.
7. **Identity-key wording**: pair-based and distinct-`class_id` counts both equal 1,133 because no class ID spans multiple packages; prior wording is shorthand, not a discrepancy.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 315 | `315_batch13_worklist.csv` | 50 |
| 316 | `316_batch13_frozen_input_manifest.sha256` | 104 entries |
| 317 | `317_batch13_source_resolution.csv` | 50 |
| 318 | `318_batch13_parser_v2_1_evidence.csv` | 78 |
| 319 | `319_batch13_statement_evidence.csv` | 463 |
| 320 | `320_batch13_struct_member_evidence.csv` | 463 |
| 321 | `321_batch13_stp_inventory.csv` | 50 |
| 322 | `322_batch13_kizoky_inventory.csv` | 50 |
| 323 | `323_batch13_tree_comparison.csv` | 50 |
| 324 | `324_batch13_consolidated_properties.csv` | 50 |
| 325 | `325_batch13_db_reconciliation.csv` | 50 |
| 326 | `326_batch13_property_detail.csv` | 310 |
| 327 | `327_batch13_substantive_validation.csv` | 50 |
| 328 | `328_batch13_db_only_attribution.csv` | 6 |
| 329 | `329_batch13_post_remaining_class_manifest.csv` | 833 |
| 330 | `330_batch13_statistical_definitions.md` | Markdown |
| 331 | `331_batch13_closure_report.md` | Markdown |
| 332 | `332_batch13_db_only_attribution_classification_audit.csv` | 6 |
| 333 | `333_batch13_struct_member_statistical_closure.md` | Markdown |
| 334 | `334_batch13_final_archival_addendum.md` | Markdown |
| 335 | `335_batch13_complete_artifact_inventory.csv` | 21 |
| 336 | `336_batch13_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 13: ACCEPTED · COMPLETE AND SEALED**

| State | Value |
|---|---:|
| Processed | **650 / 1,133** |
| Coverage | **57.37%** |
| PENDING | **483** |
| Batches 01-13 | Sealed |
| Batch 14-23 | Not started |
| Phase 3 | Not authorized |

**Mandatory stop enforced.** Batch 14 has not been selected or started, and Phase 3 remains unauthorized.
