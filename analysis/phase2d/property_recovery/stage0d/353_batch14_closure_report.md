# Batch 14 Closure Report

## 1. Executive Summary

- Batch 14 processed exactly **50** verified PENDING identities (`1938`-`2166`).
- The pair-based universe is **1,133**; Batch 14 advances the cumulative total from **650** to **700**, leaving **433** PENDING.
- Source resolution: **32 BOTH_TREES, 6 STP_ONLY, 12 KIZOKY_ONLY, 0 NEITHER_TREE**.
- Parser V2.1 executed **82** tree runs and produced **318** statement rows: **317 PARSED** and **1 UNPARSED**.
- DB/V21 reconciliation: **182 DB properties, 199 V21 properties, 176 exact, 6 DB-only, 23 V21-only**.
- Class classifications: **33 EXACT_MATCH, 1 DB_ONLY, 0 V21_ONLY, 16 BOTH_DIFFER**.
- All **6** DB-only identities have exactly one approved classification: **3 UNRESOLVED_INHERITANCE_HYPOTHESIS, 3 UNEXPLAINED**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 15 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batch 14 only.
- Not authorized: Batch 15 and later; Phase 3.
- Historical Batches 01-13 are sealed and immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value |
|---|---:|
| Identity universe, pair key `(class_id, package_id)` | 1,133 |
| Distinct `class_id` with property rows | 1,133 |
| Class IDs associated with more than one package ID | 0 |
| Property rows | 10,354 |
| Processed before Batch 14 | 650 |
| Batch 14 selected | 50 |
| Processed after Batch 14 | 700 |
| PENDING before Batch 14 | 483 |
| PENDING after Batch 14 | 433 |
| Universe check | 700 + 433 = 1,133 |
| Batch 14 overlap with Batches 01-13 | 0 |
| Batch 14 membership in verified PENDING | 50 / 50 |

**Pair-key finding.** The pair-based universe is 1,133 and the distinct `class_id` count is also 1,133; 0 class IDs span more than one package ID. The prior wording remains shorthand for the pair-based universe in this dataset.

## 4. Batch 14 Membership

The 50 selected identities are the first 50 `PENDING` rows of `329` in ascending `(class_id, package_id)` order. The 51st PENDING identity is `2169 ACTION_PawnHealth`.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 1938 | PlagueProjectile | Inventory | 13 | 12 | 12 | 1 | 0 | BOTH_DIFFER |
| 1940 | LauncherSeekingProjectile | Inventory | 20 | 19 | 19 | 1 | 0 | BOTH_DIFFER |
| 1942 | LauncherWeapon | Inventory | 19 | 20 | 19 | 0 | 1 | BOTH_DIFFER |
| 1944 | DonutInv | Inventory | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1945 | BoxLauncherProjectile | Inventory | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1947 | ScissorsProjectile | Inventory | 8 | 9 | 8 | 0 | 1 | BOTH_DIFFER |
| 1949 | CrackInv | Inventory | 4 | 5 | 4 | 0 | 1 | BOTH_DIFFER |
| 1951 | NapalmWeapon | Inventory | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 1952 | PlagueWeapon | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1953 | MolotovProjectile | Inventory | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1954 | BoxLauncherWeapon | Inventory | 4 | 8 | 4 | 0 | 4 | BOTH_DIFFER |
| 1955 | KevlarInv | Inventory | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1957 | ClothesInv | Inventory | 10 | 15 | 10 | 0 | 5 | BOTH_DIFFER |
| 1958 | ScissorsWeapon | Inventory | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 1959 | ShockerAmmoInv | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1960 | BoxLauncherProjectile2 | Inventory | 2 | 1 | 1 | 1 | 0 | BOTH_DIFFER |
| 1961 | FistsWeapon | Inventory | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 1962 | PlagueBounceProjectile | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1966 | KevlarPickup | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1969 | MrDKNade | Inventory | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1974 | MatchesWeapon | Inventory | 1 | 2 | 1 | 0 | 1 | BOTH_DIFFER |
| 1978 | PistolWeapon | Inventory | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1981 | CowHeadWeapon | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1982 | HandsWeaponLeft | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1984 | ShotGunWeapon | Inventory | 1 | 2 | 1 | 0 | 1 | BOTH_DIFFER |
| 1985 | MachineGunWeapon | Inventory | 2 | 3 | 2 | 0 | 1 | BOTH_DIFFER |
| 1986 | ClipboardWeapon | Inventory | 6 | 7 | 6 | 0 | 1 | BOTH_DIFFER |
| 1987 | RocketBeeper | Inventory | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1988 | GunRadarPlugInv | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1993 | FootWeapon | Inventory | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 1996 | ShotGunProjectile | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2001 | PizzaPickup | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2002 | KrotchyInv | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2005 | DonutPickup | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2006 | ACTION_Piss | Inventory | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2009 | VRReduxInv | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2011 | PizzaInv | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2012 | MedKitPickup | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2014 | FastFoodInv | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2026 | CatnipInv | Inventory | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2029 | DogTreatInv | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2039 | xLauncherCatSilencer | Inventory | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2041 | CrackColaInv | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2150 | ProtestSignWeaponBase | Inventory | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2161 | UdpLink | IpDrv | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2162 | UdpServerQuery | IpDrv | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 2163 | UdpBeacon | IpDrv | 7 | 7 | 7 | 0 | 0 | EXACT_MATCH |
| 2164 | ClientBeaconReceiver | IpDrv | 3 | 0 | 0 | 3 | 0 | DB_ONLY |
| 2165 | UdpServerUplink | IpDrv | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 2166 | TcpLink | IpDrv | 3 | 4 | 3 | 0 | 1 | BOTH_DIFFER |

Packages: `Inventory` 44, `IpDrv` 6.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 32 |
| `STP_ONLY` | 6 |
| `KIZOKY_ONLY` | 12 |
| `NEITHER_TREE` | 0 |

STP is primary for the 32 `BOTH_TREES` and 6 `STP_ONLY` classes; Kizoky is primary for the 12 Kizoky-only classes. Historical reference evidence is corroboration only, never direct v5100 evidence.

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 82 (38 STP + 44 Kizoky) |
| Statement evidence rows | 318 |
| `PARSED` statements | 317 |
| `UNPARSED` statements | 1 |
| Expanded member-name instances | 319 |
| Unique `(class_id, tree, name)` triples | 319 |

The 1 `UNPARSED` statement is the inline array-of-struct declaration preserved in `340`, `341`, and `342`:

- `ClientBeaconReceiver` (2164, STP), parser start line 7, raw statement `var struct BeaconInfo { ... } Beacons[32];`

It is not counted as a V21 property. No decode failures occurred.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 182 |
| V21 properties | 199 |
| Exact matches | 176 |
| DB-only | 6 |
| V21-only | 23 |
| Property detail rows | 205 |

Arithmetic:

- `182 = 176 + 6`
- `199 = 176 + 23`
- `205 = 176 + 6 + 23`

Class classification distribution:

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 33 | 66.0% |
| `DB_ONLY` | 1 | 2.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 16 | 32.0% |
| **Total** | **50** | **100.0%** |

`ClientBeaconReceiver` is the single `DB_ONLY` class because its inline `BeaconInfo` declaration was parser-unparsed; its three DB properties are attributed below as struct-member flattenings.

## 8. DB-Only Attribution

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

By class:

| Class | DB-only identities |
|---|---:|
| ClientBeaconReceiver | 3 |
| BoxLauncherProjectile2 | 1 |
| LauncherSeekingProjectile | 1 |
| PlagueProjectile | 1 |

Evidence summary:

- `ClientBeaconReceiver.Addr`, `ClientBeaconReceiver.Time`, and `ClientBeaconReceiver.Text` are members of the inline `BeaconInfo` struct (`var struct BeaconInfo { ... } Beacons[32];`). They are declared in the STP source with exact file/line locators but cannot be confirmed as class-level vars; all three are `UNRESOLVED_INHERITANCE_HYPOTHESIS`.
- `PlagueProjectile.higher` and `BoxLauncherProjectile2.higher` occur only in comments, not in class-level, parent, or struct declarations; both are `UNEXPLAINED`.
- `LauncherSeekingProjectile.but` occurs only in comments in the class and parent source, not in a declaration; it is `UNEXPLAINED`.
- Detailed evidence: `350_batch14_db_only_attribution.csv` (6 rows) and `354_batch14_db_only_attribution_classification_audit.csv` (6 rows).

## 9. V21-Only Properties

V21-only properties are source declarations not present in the DB. They are not DB identities and do not require DB-only attribution.

| Class | V21-only |
|---|---:|
| ClothesInv | 5 |
| BoxLauncherWeapon | 4 |
| FootWeapon | 2 |
| NapalmWeapon | 2 |
| ScissorsWeapon | 2 |
| ClipboardWeapon | 1 |
| CrackInv | 1 |
| LauncherWeapon | 1 |
| MachineGunWeapon | 1 |
| MatchesWeapon | 1 |
| ScissorsProjectile | 1 |
| ShotGunWeapon | 1 |
| TcpLink | 1 |
| **Total** | **23** |

## 10. Standardized Validation Accounting

Executed with `python3 /tmp/opencode/phase2d_batch14/harness_b14.py <artifact_dir> pre`; counts are the actual harness results, not forced values.

| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 12 | 12 | 0 | 0 | 0 |
| D | Historical preservation validation | 10 | 10 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 9 | 9 | 0 | 0 | 0 |
| F | Full sealing harness | 81 | 81 | 0 | 0 | 0 |
| **All suites** | **Separated** | **178** | **178** | **0** | **0** | **0** |

## 11. Historical Preservation and Stale Hash

- `225_batch08_canonical_manifest.sha256`: 23/23 entries verified.
- `247_batch09_canonical_manifest.sha256`: 21/21 entries verified.
- `269_batch10_canonical_manifest.sha256`: 21/21 entries verified.
- `292_batch11_canonical_manifest.sha256`: 21/21 entries verified.
- `314_batch12_canonical_manifest.sha256`: 21/21 entries verified.
- `336_batch13_canonical_manifest.sha256`: 21/21 entries verified.
- `270_batch10_validation_count_reconciliation.md`: SHA-256 unchanged.
- Batch 13's six suites remain recorded as 169 PASS; its post-cleanup seal validation remains 122 PASS. The historical report was not edited.
- No Batch 01-13 artifact was rewritten, normalized, regenerated, or rehashed.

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

All work was performed in `/tmp/opencode/phase2d_batch14/`. The scratch directory is removed before completion; no scratch artifacts are left in the project. Final seal verification is executed after scratch cleanup.

## 14. Limitations and Discrepancies

1. **12 KIZOKY_ONLY classes**: no STP reference source is available; evidence is Kizoky-only and labeled accordingly.
2. **6 STP_ONLY classes**: no Kizoky reference source is available; evidence is STP-only and labeled accordingly.
3. **3 struct-member flattenings**: `ClientBeaconReceiver` DB properties include members of an inline `BeaconInfo` struct. They are declared in source with exact locators but are not class-level vars.
4. **3 UNEXPLAINED DB-only identities**: `PlagueProjectile.higher`, `BoxLauncherProjectile2.higher`, and `LauncherSeekingProjectile.but`; no class-level, parent, or struct declaration was found in the available reference trees.
5. **23 V21-only properties**: source declarations not present in the DB; they are not DB identities and do not require DB-only attribution.
6. **1 parser-unparsed statement**: the inline `BeaconInfo` array-of-struct declaration in `ClientBeaconReceiver`; preserved but not counted as a recovered class-level property.
7. **Rolling 783-row window**: `351` is not the full universe; the universe is reconciled separately as 700 processed + 433 PENDING = 1,133.
8. **Identity-key wording**: pair-based and distinct-`class_id` counts both equal 1,133 because no class ID spans multiple packages; prior wording is shorthand, not a discrepancy.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 337 | `337_batch14_worklist.csv` | 50 |
| 338 | `338_batch14_frozen_input_manifest.sha256` | 108 entries |
| 339 | `339_batch14_source_resolution.csv` | 50 |
| 340 | `340_batch14_parser_v2_1_evidence.csv` | 82 |
| 341 | `341_batch14_statement_evidence.csv` | 318 |
| 342 | `342_batch14_struct_member_evidence.csv` | 318 |
| 343 | `343_batch14_stp_inventory.csv` | 50 |
| 344 | `344_batch14_kizoky_inventory.csv` | 50 |
| 345 | `345_batch14_tree_comparison.csv` | 50 |
| 346 | `346_batch14_consolidated_properties.csv` | 50 |
| 347 | `347_batch14_db_reconciliation.csv` | 50 |
| 348 | `348_batch14_property_detail.csv` | 205 |
| 349 | `349_batch14_substantive_validation.csv` | 50 |
| 350 | `350_batch14_db_only_attribution.csv` | 6 |
| 351 | `351_batch14_post_remaining_class_manifest.csv` | 783 |
| 352 | `352_batch14_statistical_definitions.md` | Markdown |
| 353 | `353_batch14_closure_report.md` | Markdown |
| 354 | `354_batch14_db_only_attribution_classification_audit.csv` | 6 |
| 355 | `355_batch14_struct_member_statistical_closure.md` | Markdown |
| 356 | `356_batch14_final_archival_addendum.md` | Markdown |
| 357 | `357_batch14_complete_artifact_inventory.csv` | 21 |
| 358 | `358_batch14_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 14: ACCEPTED · COMPLETE AND SEALED**

| State | Value |
|---|---:|
| Processed | **700 / 1,133** |
| Coverage | **61.78%** |
| PENDING | **433** |
| Batches 01-14 | Sealed |
| Batch 15-23 | Not started |
| Phase 3 | Not authorized |

**Mandatory stop enforced.** Batch 15 has not been selected or started, and Phase 3 remains unauthorized.
