# Batch 17 Closure Report

## 1. Executive Summary

- Batch 17 processed exactly **50** verified PENDING identities (`2430`-`2519`).
- The pair-based universe is **1,133**; Batch 17 advances the cumulative total from **800** to **850**, leaving **283** PENDING.
- Source resolution: **1 BOTH_TREES, 0 STP_ONLY, 49 KIZOKY_ONLY, 0 NEITHER_TREE**.
- Parser V2.1 executed **51** tree runs and produced **468** statement rows: **465 PARSED** and **3 UNPARSED**.
- DB/V21 reconciliation: **458 DB properties, 446 V21 properties, 400 exact, 58 DB-only, 46 V21-only**.
- Class classifications: **36 EXACT_MATCH, 0 DB_ONLY, 0 V21_ONLY, 14 BOTH_DIFFER**.
- All **58** DB-only identities have exactly one approved classification: **0 SOURCE_TREE_ALTERNATIVE_CONFIRMED, 58 UNRESOLVED_INHERITANCE_HYPOTHESIS, 0 UNEXPLAINED**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 18 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batch 17 only.
- Not authorized: Batch 18 and later; Phase 3.
- Historical Batches 01-16 are sealed and immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value |
|---|---:|
| Identity universe, pair key `(class_id, package_id)` | 1,133 |
| Distinct `class_id` with property rows | 1,133 |
| Class IDs associated with more than one package ID | 0 |
| Property rows | 10,354 |
| Processed before Batch 17 | 800 |
| Batch 17 selected | 50 |
| Processed after Batch 17 | 850 |
| PENDING before Batch 17 | 333 |
| PENDING after Batch 17 | 283 |
| Universe check | 850 + 283 = 1,133 |
| Batch 17 overlap with Batches 01-16 | 0 |
| Batch 17 membership in verified PENDING | 50 / 50 |

**Pair-key finding.** The pair-based universe is 1,133 and the distinct `class_id` count is also 1,133; 0 class IDs span more than one package ID. The prior wording remains shorthand for the pair-based universe in this dataset.

## 4. Batch 17 Membership

The 50 selected identities are the first 50 `PENDING` rows of `396` in ascending `(class_id, package_id)` order. Selection positions in `396` are data rows 351-400. The 51st PENDING identity is `2520 ShellMenuChoice`.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 2430 | P2EVendingMachineInteraction | Postal2Extras | 36 | 37 | 32 | 4 | 5 | BOTH_DIFFER |
| 2431 | P2EHandsWeapon | Postal2Extras | 26 | 20 | 20 | 6 | 0 | BOTH_DIFFER |
| 2432 | P2EWeaponSelectionMenu | Postal2Extras | 26 | 20 | 20 | 6 | 0 | BOTH_DIFFER |
| 2433 | P2EAIController | Postal2Extras | 33 | 19 | 19 | 14 | 0 | BOTH_DIFFER |
| 2434 | P2EUtils | Postal2Extras | 5 | 1 | 1 | 4 | 0 | BOTH_DIFFER |
| 2436 | P2EWeedFireEmitter | Postal2Extras | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2437 | P2EWeedActor | Postal2Extras | 11 | 11 | 11 | 0 | 0 | EXACT_MATCH |
| 2438 | CrackolaTrigger | Postal2Extras | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2439 | CrackolaUseTrigger | Postal2Extras | 5 | 7 | 5 | 0 | 2 | BOTH_DIFFER |
| 2444 | EasterBunny | Postal2Holidays | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 2445 | SkeletonBase | Postal2Holidays | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 2446 | LeprechaunGaryInteraction | Postal2Holidays | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2447 | EasterEgg | Postal2Holidays | 23 | 11 | 11 | 12 | 0 | BOTH_DIFFER |
| 2448 | SkeletonController | Postal2Holidays | 8 | 12 | 8 | 0 | 4 | BOTH_DIFFER |
| 2449 | SkeletonKamikazeController | Postal2Holidays | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2450 | SkeletonMeleeController | Postal2Holidays | 6 | 23 | 6 | 0 | 17 | BOTH_DIFFER |
| 2451 | LeprechaunController | Postal2Holidays | 32 | 32 | 32 | 0 | 0 | EXACT_MATCH |
| 2452 | SkeletonProjectileZombie | Postal2Holidays | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2453 | LeprechaunGary | Postal2Holidays | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 2455 | SkeletonMaceController | Postal2Holidays | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2456 | PotOfGold | Postal2Holidays | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 2458 | SkeletonMelee | Postal2Holidays | 1 | 3 | 1 | 0 | 2 | BOTH_DIFFER |
| 2459 | LeprechaunGaryInv | Postal2Holidays | 16 | 16 | 16 | 0 | 0 | EXACT_MATCH |
| 2460 | SkeletonKamikaze | Postal2Holidays | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2461 | PotOfGoldNode | Postal2Holidays | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2465 | SkeletonSwordShield | Postal2Holidays | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2467 | GaryGhostController | Postal2Holidays | 10 | 12 | 10 | 0 | 2 | BOTH_DIFFER |
| 2468 | PotOfGoldBeacon | Postal2Holidays | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2469 | EasterEggFragment | Postal2Holidays | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2471 | SkeletonExplosion | Postal2Holidays | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2476 | SkeletonMace | Postal2Holidays | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2478 | SkeletonSwordShieldController | Postal2Holidays | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2479 | BoneSplat | Postal2Holidays | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2494 | EnemyHealthBarManager | PostalArcade | 24 | 24 | 24 | 0 | 0 | EXACT_MATCH |
| 2495 | ACTION_AddEnemyHealthBarInteraction | PostalArcade | 22 | 22 | 22 | 0 | 0 | EXACT_MATCH |
| 2496 | DisplayManager | PostalArcade | 13 | 1 | 1 | 12 | 0 | BOTH_DIFFER |
| 2497 | ACTION_ChangeSkin | PostalArcade | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2498 | ACTION_FindTarget | PostalArcade | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2499 | ACTION_ShootWeapon | PostalArcade | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2500 | ACTION_SayList | PostalArcade | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 2501 | ArcadePawnSpawner | PostalArcade | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2502 | ACTION_ChangePosition | PostalArcade | 7 | 8 | 7 | 0 | 1 | BOTH_DIFFER |
| 2505 | ArcadePointPlus | PostalArcade | 13 | 13 | 13 | 0 | 0 | EXACT_MATCH |
| 2508 | ACTION_ChangeLoggingStatus | PostalArcade | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2509 | ACTION_WaitForTimerVariable | PostalArcade | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2510 | ACTION_Nothing | PostalArcade | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2512 | ArcadeURL | PostalArcade | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2515 | ACTION_SetActorHidden | ReopeningJune2016Scr | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2516 | ACTION_LinkSkelAnim | ReopeningJune2016Scr | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2519 | ShellRootWindow | Shell | 39 | 52 | 39 | 0 | 13 | BOTH_DIFFER |

Packages: `Postal2Holidays` 24, `PostalArcade` 14, `Postal2Extras` 9, `ReopeningJune2016Scr` 2, `Shell` 1.

Selection provenance (canonical keys and original manifest positions) is recorded in the Batch 17 preflight evidence and summarized by the first/last positions above.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 1 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 49 |
| `NEITHER_TREE` | 0 |

STP is primary for the 1 `BOTH_TREES` and 0 `STP_ONLY` classes; Kizoky is primary for the 49 Kizoky-only classes. Historical reference evidence is corroboration only, never direct v5100 evidence.

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 51 (1 STP + 50 Kizoky) |
| Statement evidence rows | 468 |
| `PARSED` statements | 465 |
| `UNPARSED` statements | 3 |
| Expanded member-name instances | 485 |
| Unique `(class_id, tree, name)` triples | 485 |

All 51 available source files have a parser run record. No decode failures occurred. The three `UNPARSED` statements are nested generic declarators (`InitBaseEquipment` and `BackStack`) and are preserved in `408`.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 458 |
| V21 properties | 446 |
| Exact matches | 400 |
| DB-only | 58 |
| V21-only | 46 |
| Property detail rows | 504 |

Arithmetic:

- `458 = 400 + 58`
- `446 = 400 + 46`
- `504 = 400 + 58 + 46`

Class classification distribution:

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 36 | 72.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 14 | 28.0% |
| **Total** | **50** | **100.0%** |

## 8. DB-Only Attribution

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

Evidence summary:

- All 58 DB-only identities are struct-member declarations in the Kizoky reference tree, across seven classes. Exact locators are in `417` and `421`.
- The 59 declaration locators exceed the 58 identities because `P2EAIController.Anim` appears in both `AnimInfo` and `AttackInfo`.
- No DB-only identity was promoted to `PARENT_DECLARED_CONFIRMED`; struct-member flattening remains an inheritance hypothesis without stronger ownership evidence. No identity is `UNEXPLAINED`.

## 9. V21-Only Properties

V21-only properties are source declarations not present in the DB. They are not DB identities and do not require DB-only attribution.

| Class | V21-only |
|---|---:|
| SkeletonMeleeController | 17 |
| ShellRootWindow | 13 |
| P2EVendingMachineInteraction | 5 |
| SkeletonController | 4 |
| CrackolaUseTrigger | 2 |
| GaryGhostController | 2 |
| SkeletonMelee | 2 |
| ACTION_ChangePosition | 1 |
| **Total** | **46** |

## 10. Standardized Validation Accounting

All suites were executed separately with actual counts; no count was forced.

| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 116 | 116 | 0 | 0 | 0 |
| D | Historical preservation validation | 16 | 16 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 9 | 9 | 0 | 0 | 0 |
| F | Full sealing harness | 82 | 82 | 0 | 0 | 0 |
| **Total** | **All suites** | **289** | **289** | **0** | **0** | **0** |

## 11. Historical Preservation and Stale Hash

- `225_batch08_canonical_manifest.sha256`: 23/23 entries verified.
- `247_batch09_canonical_manifest.sha256`: 21/21 entries verified.
- `269_batch10_canonical_manifest.sha256`: 21/21 entries verified.
- `292_batch11_canonical_manifest.sha256`: 21/21 entries verified.
- `314_batch12_canonical_manifest.sha256`: 21/21 entries verified.
- `336_batch13_canonical_manifest.sha256`: 21/21 entries verified.
- `358_batch14_canonical_manifest.sha256`: 21/21 entries verified.
- `380_batch15_canonical_manifest.sha256`: 21/21 entries verified.
- `403_batch16_canonical_manifest.sha256`: 21/21 entries verified.
- `270_batch10_validation_count_reconciliation.md`: SHA-256 unchanged.
- `381_batch15_parser_tree_run_reconciliation.md`: SHA-256 unchanged.
- No Batch 01-16 artifact was rewritten, normalized, regenerated, or rehashed.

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

All work was performed in `/tmp/opencode/phase2d_batch17/`. The scratch directory is removed before completion; no scratch artifacts are left in the project. Final seal verification is executed after scratch cleanup.

## 14. Limitations and Discrepancies

1. **49 KIZOKY_ONLY classes**: no STP reference source is available; evidence is Kizoky-only and labeled accordingly.
2. **0 STP_ONLY classes**: none in this batch.
3. **58 struct-member flattenings** across seven classes: `P2EVendingMachineInteraction`, `P2EHandsWeapon`, `P2EWeaponSelectionMenu`, `P2EAIController`, `P2EUtils`, `EasterEgg`, and `DisplayManager`; declared in source with exact locators but not class-level vars.
4. **0 UNEXPLAINED DB-only identities**: every DB-only identity has a struct-member locator.
5. **46 V21-only properties**: source declarations not present in the DB; they are not DB identities and do not require DB-only attribution.
6. **3 parser-unparsed statements**: nested generic declarators `InitBaseEquipment` and `BackStack`; preserved, not treated as absent.
7. **Rolling 633-row window**: `418` is not the full universe; the universe is reconciled separately as 850 processed + 283 PENDING = 1,133.
8. **Identity-key wording**: pair-based and distinct-`class_id` counts both equal 1,133 because no class ID spans multiple packages; prior wording is shorthand, not a discrepancy.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 404 | `404_batch17_worklist.csv` | 50 |
| 405 | `405_batch17_frozen_input_manifest.sha256` | 77 entries |
| 406 | `406_batch17_source_resolution.csv` | 50 |
| 407 | `407_batch17_parser_v2_1_evidence.csv` | 51 |
| 408 | `408_batch17_statement_evidence.csv` | 468 |
| 409 | `409_batch17_struct_member_evidence.csv` | 468 |
| 410 | `410_batch17_stp_inventory.csv` | 50 |
| 411 | `411_batch17_kizoky_inventory.csv` | 50 |
| 412 | `412_batch17_tree_comparison.csv` | 50 |
| 413 | `413_batch17_consolidated_properties.csv` | 50 |
| 414 | `414_batch17_db_reconciliation.csv` | 50 |
| 415 | `415_batch17_property_detail.csv` | 504 |
| 416 | `416_batch17_substantive_validation.csv` | 50 |
| 417 | `417_batch17_db_only_attribution.csv` | 58 |
| 418 | `418_batch17_post_remaining_class_manifest.csv` | 633 |
| 419 | `419_batch17_statistical_definitions.md` | Markdown |
| 420 | `420_batch17_closure_report.md` | Markdown |
| 421 | `421_batch17_db_only_attribution_classification_audit.csv` | 58 |
| 422 | `422_batch17_struct_member_statistical_closure.md` | Markdown |
| 423 | `423_batch17_final_archival_addendum.md` | Markdown |
| 424 | `424_batch17_complete_artifact_inventory.csv` | 21 |
| 425 | `425_batch17_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 17: ACCEPTED · COMPLETE AND SEALED**

| State | Value |
|---|---:|
| Processed | **850 / 1,133** |
| Coverage | **75.02%** |
| PENDING | **283** |
| Batches 01-17 | Sealed |
| Batch 18-23 | Not started |
| Phase 3 | Not authorized |

**Mandatory stop enforced.** Batch 18 has not been selected or started, and Phase 3 remains unauthorized.
