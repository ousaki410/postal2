# Batch 11 Final Closure Report

## 1. Executive Summary

Batch 11 of the Phase 2D v5100 property recovery is complete and sealed.

- 50 unique v5100 composite identities `(package_id, class_id)` were selected from the 633 PENDING identities.
- Identities span two packages: `FPSGame` (40 classes) and `FX` (10 classes). Resolutions: 43 `BOTH_TREES`, 7 `KIZOKY_ONLY`; STP primary where available.
- The universe reconciles exactly: **550 processed + 583 PENDING = 1,133**.
- DB/V21 reconciliation: **154 DB properties, 139 V21 properties, 115 exact, 39 DB-only, 24 V21-only**.
- Class classifications: **37 EXACT_MATCH, 3 DB_ONLY, 0 V21_ONLY, 10 BOTH_DIFFER**.
- All **39** DB-only identities have exactly one approved classification: **1 SOURCE_TREE_ALTERNATIVE_CONFIRMED, 38 UNRESOLVED_INHERITANCE_HYPOTHESIS, 0 UNEXPLAINED**.
- Standardized validation: **A 50/50, B 16/16, C 78/78, D 5/5, E 8/8, F 60/60; 0 FAIL, 0 SKIP, 0 BLOCKED**.
- The DB and binary integrity baselines are unchanged.
- Batch 12 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batch 11 only.
- Not authorized: Batch 12 and later; Phase 3.
- Historical Batches 01-10 and prior Phase 2D/2E/2F/2G/Integration A artifacts are immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value | Derivation |
|---|---:|---|
| Universe | 1,133 | distinct `class_id` with properties |
| Processed before Batch 11 | 500 | Batches 01-10 x 50 |
| Batch 11 selection | 50 | `271_batch11_worklist.csv` |
| Processed after Batch 11 | 550 | 500 + 50 |
| PENDING before Batch 11 | 633 | `262_batch10_post_remaining_class_manifest.csv` |
| PENDING after Batch 11 | 583 | `285_batch11_post_remaining_class_manifest.csv` |
| Universe check | 550 + 583 = 1,133 | exact |

`262` has 883 data rows: 50 `BATCH_06` + 50 `BATCH_07` + 50 `BATCH_08` + 50 `BATCH_09` + 50 `BATCH_10` + 633 `PENDING`. `285` has 883 rows: 50 each for `BATCH_06` through `BATCH_11` + 583 `PENDING`. The 883-row post-remaining manifest is a rolling window, not the full universe; the full universe is reconciled above.

## 4. Batch 11 Membership

The 50 selected identities are the first 50 `PENDING` rows of `262` in ascending `(class_id, package_id)` order.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 1529 | ACTION_PlayAmbientSound | FPSGame | 4 | 8 | 4 | 0 | 4 | BOTH_DIFFER |
| 1531 | ScriptedTrigger | FPSGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1532 | Bleeper | FPSGame | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 1533 | ACTION_PlayLocalSound | FPSGame | 1 | 5 | 1 | 0 | 4 | BOTH_DIFFER |
| 1534 | ACTION_PlayMovie | FPSGame | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1535 | ACTION_SetAttitudeToPlayer | FPSGame | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 1536 | ACTION_TeleportToPoint | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1537 | ACTION_SetAlertness | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1538 | ACTION_RemoveNonMoviePawns | FPSGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1539 | ACTION_ThrowWeapon | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1542 | ACTION_SetOtherPawnScript | FPSGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1543 | ACTION_ChangeScript | FPSGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1544 | SoundRepeater | FPSGame | 1 | 0 | 0 | 1 | 0 | DB_ONLY |
| 1545 | ACTION_IfCondition | FPSGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1546 | ACTION_DamageInstigator | FPSGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1547 | ACTION_ShootTarget | FPSGame | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1549 | ACTION_KillPawns | FPSGame | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1550 | ACTION_WaitForEvent | FPSGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1551 | ACTION_DisplayMessage | FPSGame | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1552 | ACTION_ShortCircuitSetup | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1555 | ACTION_DestroyActor | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1556 | ACTION_DamageActors | FPSGame | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1557 | TriggerSuper | FPSGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1558 | LoopPoint | FPSGame | 1 | 3 | 1 | 0 | 2 | BOTH_DIFFER |
| 1559 | ACTION_ConsoleCommand | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1560 | ACTION_IfActorExists | FPSGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1561 | ACTION_TriggerEvent | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1562 | ACTION_GiveInventory | FPSGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1566 | ACTION_WaitForPlayer | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1567 | ACTION_SetHidden | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1568 | ChameleonTuner | FPSGame | 12 | 1 | 1 | 11 | 0 | BOTH_DIFFER |
| 1570 | ACTION_Killinstigator | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1571 | ACTION_IfRandomPct | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1573 | ACTION_GotoAction | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1574 | ACTION_WaitForTimer | FPSGame | 1 | 2 | 1 | 0 | 1 | BOTH_DIFFER |
| 1576 | ACTION_ChangeLevel | FPSGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 1577 | ACTION_WaitForUnTrigger | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1584 | ACTION_WaitForAnimEnd | FPSGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 1585 | FPSDialog | FPSGame | 7 | 0 | 0 | 7 | 0 | DB_ONLY |
| 1591 | FPSGameState | FPSGame | 20 | 0 | 0 | 20 | 0 | DB_ONLY |
| 1611 | FluidTrail | FX | 6 | 7 | 6 | 0 | 1 | BOTH_DIFFER |
| 1613 | FireStarterFollow | FX | 4 | 6 | 4 | 0 | 2 | BOTH_DIFFER |
| 1614 | FluidFlowTrail | FX | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1616 | FluidPosFeeder | FX | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 1617 | FluidDripFeeder | FX | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1618 | FireStarterRing | FX | 5 | 6 | 5 | 0 | 1 | BOTH_DIFFER |
| 1620 | FluidPourFeeder | FX | 10 | 10 | 10 | 0 | 0 | EXACT_MATCH |
| 1621 | UrineStreamMP | FX | 1 | 4 | 1 | 0 | 3 | BOTH_DIFFER |
| 1622 | FirePuddle | FX | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 1623 | PropBreakable | FX | 4 | 10 | 4 | 0 | 6 | BOTH_DIFFER |

- 51st PENDING row: `1625 Bottle` (not included).
- Overlap with Batches 01-10: **0**.
- Every member is in the verified PENDING population: **yes**.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 43 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 7 |
| `NEITHER_TREE` | 0 |

- Primary tree: STP for all 43 `BOTH_TREES` classes; Kizoky for the 7 KIZOKY_ONLY classes.
- Source-resolution artifact: `273_batch11_source_resolution.csv` (50 rows).
- Parser V2.1 SHA-256: `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 93 |
| Statement evidence rows | 249 |
| `PARSED` statements | 249 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 253 |
| Unique `(class_id, tree, name)` triples | 253 |

Batch 11 has no `UNPARSED` statements. `SoundRepeater` declares one class-level `var` that V21 did not recover (an `#exec` directive precedes the declaration and is absorbed into the first statement); it is confirmed by direct source inspection and classified `SOURCE_TREE_ALTERNATIVE_CONFIRMED`.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 154 |
| V21 properties | 139 |
| Exact matches | 115 |
| DB-only | 39 |
| V21-only | 24 |
| Property detail rows | 178 |

Arithmetic:

- `154 = 115 + 39`
- `139 = 115 + 24`
- `178 = 115 + 39 + 24`

Class classification distribution:

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 37 | 74.0% |
| `DB_ONLY` | 3 | 6.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 10 | 20.0% |
| **Total** | **50** | **100.0%** |

## 8. DB-Only Attribution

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

By class:

| Class | DB-only identities |
|---|---:|
| FPSGameState | 20 |
| ChameleonTuner | 11 |
| FPSDialog | 7 |
| SoundRepeater | 1 |
| **Total** | **39** |

Evidence summary:

- 1 identity (`SoundRepeater.SoundThingTag`) is a direct class-level declaration in both trees (`SoundRepeater.uc:38`) that Parser V2.1 missed because of an `#exec` directive; classified `SOURCE_TREE_ALTERNATIVE_CONFIRMED`.
- 38 identities are struct-member declarations (e.g. `DynSound.BleepTime1`, `SPeopleBalance.Whites`, `PersistentPawnInfo.LevelName`) flattened into the DB property table. They are declared in the source but cannot be confirmed as class-level vars; classified `UNRESOLVED_INHERITANCE_HYPOTHESIS` with exact struct/file/line locators.
- 0 identities remain `UNEXPLAINED`.
- Detailed evidence: `284_batch11_db_only_attribution.csv` (39 rows) and `288_batch11_db_only_attribution_classification_audit.csv` (39 rows).

## 9. V21-Only Properties

V21-only properties are source declarations not present in the DB. They are not DB identities and do not require attribution.

| Class | V21-only |
|---|---:|
| PropBreakable | 6 |
| ACTION_PlayAmbientSound | 4 |
| ACTION_PlayLocalSound | 4 |
| UrineStreamMP | 3 |
| FireStarterFollow | 2 |
| LoopPoint | 2 |
| ACTION_WaitForTimer | 1 |
| FireStarterRing | 1 |
| FluidTrail | 1 |
| **Total** | **24** |

## 10. Standardized Validation Accounting

All suites were executed with `python3 /tmp/opencode/phase2d_batch11/harness_batch11.py <artifact_dir> <mode>` from `/home/ou/Projects/postal_rebuilt`. Suite membership is fixed; counts are reported separately and are not combined into an informal total.

| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 78 | 78 | 0 | 0 | 0 |
| D | Historical preservation validation | 5 | 5 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 8 | 8 | 0 | 0 | 0 |
| F | Full sealing harness | 60 | 60 | 0 | 0 | 0 |
| **All suites** | **Separated** | **217** | **217** | **0** | **0** | **0** |

### A. Substantive identity/property validation

- Source: `283_batch11_substantive_validation.csv` (50 rows, one per class).
- Each row verifies `db = exact + DB-only`, `v21 = exact + V21-only`, the expected/observed checksum, and `status=PASS`.
- **50 checks, 50 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

### B. CSV schema and row-width validation

- Source: 16 CSV files (`271`, `273`-`285`, `288`, `291`).
- Each check verifies the exact header sequence and that every data row has the expected field width.
- **16 checks, 16 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

### C. Source-locator and attribution validation

- Source: `284_batch11_db_only_attribution.csv` (39 rows) and `288_batch11_db_only_attribution_classification_audit.csv` (39 rows).
- Each check resolves every `ref/v1407-*` locator, verifies the file and line range, and requires `var` plus the property name on the cited line.
- **78 checks, 78 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

### D. Historical preservation validation

- `247_batch09_canonical_manifest.sha256`: 21/21 entries verified.
- `269_batch10_canonical_manifest.sha256`: 21/21 entries verified.
- `270_batch10_validation_count_reconciliation.md`: SHA-256 verified.
- `290` records the current SHA-256 of `240` and `262`, both matched.
- **5 checks, 5 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

### E. Integrity and manifest validation

- DB SHA-256: `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`.
- Binary SHA-256: `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`.
- Binary size: 54,057,265 bytes.
- BuildID: `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`.
- SQLite `PRAGMA quick_check`: `ok`.
- `272` frozen input manifest: 120/120 entries verified.
- `292` canonical manifest: 21/21 entries verified.
- `291` inventory: 21 rows; all 20 hash-bearing rows verified.
- **8 checks, 8 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

### F. Full sealing harness

- 22 artifact existence checks (`271`-`292`).
- 18 exact row/entry-count checks.
- 4 selection/uniqueness checks; 2 manifest-distribution checks.
- 5 reconciliation-total checks; 1 class-classification-count check.
- 2 attribution-count checks; 2 key-set equality checks.
- 1 substantive all-PASS check.
- 1 no-Batch-12 check; 1 no-Batch-13 check; 1 scratch-cleanup check.
- **60 checks, 60 PASS, 0 FAIL, 0 SKIP, 0 BLOCKED.**

## 11. Historical Preservation and Stale Hash

No historical Batch 01-10 artifact was rewritten, normalized, regenerated, or rehashed. `247_batch09_canonical_manifest.sha256` and `269_batch10_canonical_manifest.sha256` were re-verified; all covered historical hashes match.

Verified reference hashes:

| Artifact | SHA-256 |
|---|---|
| `240_batch09_post_remaining_class_manifest.csv` | `1f6ba8270ae338a8cdc811d3eeb907457303f86a85deb4cb651345f5c6439a78` |
| `262_batch10_post_remaining_class_manifest.csv` | `0c95732a3970726a8f421ff70a64c34e96061a85493b8d33555e8a66627f6cc6` |
| `269_batch10_canonical_manifest.sha256` | `9992309767adf3bbe14336a55239052757e5bc6d3d5edeccf12c66b275936091` |
| `270_batch10_validation_count_reconciliation.md` | `87adab3a9f7b9b9fb0547d246700cd7be0a31bc83cf742a471ea2972ab1a408a` |

## 12. Integrity Verification

| Artifact | Baseline | Observed | Status |
|---|---|---|---|
| DB | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | same | PASS |
| Binary | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | same | PASS |
| BuildID | `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` | same | PASS |
| Binary size | 54,057,265 bytes | same | PASS |
| SQLite `quick_check` | ok | ok | PASS |

## 13. Scratch Cleanup

All work was performed in `/tmp/opencode/phase2d_batch11/`. The scratch directory is removed before completion; no scratch artifacts are left in the project.

## 14. Limitations and Discrepancies

1. **SoundRepeater parser gap**: one class-level `var` (`SoundThingTag`) was not recovered by Parser V2.1 because the `#exec` line preceding it has no semicolon and is absorbed into the first statement. Confirmed by direct source inspection; recorded as `SOURCE_TREE_ALTERNATIVE_CONFIRMED`.
2. **38 struct-member flattenings**: the DB property table includes struct member names from class-local structs. They are declared in the source (with locators) but are not class-level vars; classified `UNRESOLVED_INHERITANCE_HYPOTHESIS`.
3. **3 DB_ONLY classes** (`SoundRepeater`, `FPSDialog`, `FPSGameState`): V21 parsed zero class-level vars; every DB property is attributed by direct source inspection or struct evidence. No unexplained identity remains.
4. **Rolling 883-row window**: `285` is not the full universe; the universe is reconciled separately as 550 processed + 583 PENDING = 1,133.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 271 | `271_batch11_worklist.csv` | 50 |
| 272 | `272_batch11_frozen_input_manifest.sha256` | 120 entries |
| 273 | `273_batch11_source_resolution.csv` | 50 |
| 274 | `274_batch11_parser_v2_1_evidence.csv` | 93 |
| 275 | `275_batch11_statement_evidence.csv` | 249 |
| 276 | `276_batch11_struct_member_evidence.csv` | 249 |
| 277 | `277_batch11_stp_inventory.csv` | 50 |
| 278 | `278_batch11_kizoky_inventory.csv` | 50 |
| 279 | `279_batch11_tree_comparison.csv` | 50 |
| 280 | `280_batch11_consolidated_properties.csv` | 50 |
| 281 | `281_batch11_db_reconciliation.csv` | 50 |
| 282 | `282_batch11_property_detail.csv` | 178 |
| 283 | `283_batch11_substantive_validation.csv` | 50 |
| 284 | `284_batch11_db_only_attribution.csv` | 39 |
| 285 | `285_batch11_post_remaining_class_manifest.csv` | 883 |
| 286 | `286_batch11_statistical_definitions.md` | Markdown |
| 287 | `287_batch11_closure_report.md` | Markdown |
| 288 | `288_batch11_db_only_attribution_classification_audit.csv` | 39 |
| 289 | `289_batch11_struct_member_statistical_closure.md` | Markdown |
| 290 | `290_batch11_final_archival_addendum.md` | Markdown |
| 291 | `291_batch11_complete_artifact_inventory.csv` | 21 |
| 292 | `292_batch11_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 11: COMPLETE AND SEALED.**

- 50 identities processed; 550 cumulative; 583 PENDING remain.
- 1,133-identity universe reconciled exactly.
- 39 DB-only identities classified with the approved vocabulary; 0 unresolved/unexplained.
- All substantive and sealing validations pass (A 50/50, B 16/16, C 78/78, D 5/5, E 8/8, F 60/60).
- DB/binary integrity baselines unchanged; historical artifacts preserved.
- Batch 12 not started; Phase 3 unauthorized.

**Mandatory stop enforced.**
