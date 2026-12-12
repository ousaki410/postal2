# Batch 15 Closure Report

## 1. Executive Summary

- Batch 15 processed exactly **50** verified PENDING identities (`2169`-`2245`).
- The pair-based universe is **1,133**; Batch 15 advances the cumulative total from **700** to **750**, leaving **383** PENDING.
- Source resolution: **26 BOTH_TREES, 0 STP_ONLY, 24 KIZOKY_ONLY, 0 NEITHER_TREE**.
- Parser V2.1 executed **76** tree runs and produced **533** statement rows: **532 PARSED** and **1 UNPARSED**.
- DB/V21 reconciliation: **298 DB properties, 321 V21 properties, 290 exact, 8 DB-only, 31 V21-only**.
- Class classifications: **34 EXACT_MATCH, 0 DB_ONLY, 0 V21_ONLY, 16 BOTH_DIFFER**.
- All **8** DB-only identities have exactly one approved classification: **1 SOURCE_TREE_ALTERNATIVE_CONFIRMED, 4 UNRESOLVED_INHERITANCE_HYPOTHESIS, 3 UNEXPLAINED**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 16 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batch 15 only.
- Not authorized: Batch 16 and later; Phase 3.
- Historical Batches 01-14 are sealed and immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value |
|---|---:|
| Identity universe, pair key `(class_id, package_id)` | 1,133 |
| Distinct `class_id` with property rows | 1,133 |
| Class IDs associated with more than one package ID | 0 |
| Property rows | 10,354 |
| Processed before Batch 15 | 700 |
| Batch 15 selected | 50 |
| Processed after Batch 15 | 750 |
| PENDING before Batch 15 | 433 |
| PENDING after Batch 15 | 383 |
| Universe check | 750 + 383 = 1,133 |
| Batch 15 overlap with Batches 01-14 | 0 |
| Batch 15 membership in verified PENDING | 50 / 50 |

**Pair-key finding.** The pair-based universe is 1,133 and the distinct `class_id` count is also 1,133; 0 class IDs span more than one package ID. The prior wording remains shorthand for the pair-based universe in this dataset.

## 4. Batch 15 Membership

The 50 selected identities are the first 50 `PENDING` rows of `351` in ascending `(class_id, package_id)` order. The 51st PENDING identity is `2246 CTFSquadAI`.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 2169 | ACTION_PawnHealth | MoreGame | 10 | 9 | 9 | 1 | 0 | BOTH_DIFFER |
| 2170 | ACTION_SendPlayer | MoreGame | 5 | 6 | 5 | 0 | 1 | BOTH_DIFFER |
| 2171 | ACTION_DoorMover | MoreGame | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2172 | ChangeViewTrigger | MoreGame | 6 | 7 | 6 | 0 | 1 | BOTH_DIFFER |
| 2173 | ACTION_PropAnimated | MoreGame | 3 | 4 | 3 | 0 | 1 | BOTH_DIFFER |
| 2175 | ErrandGoalGetPickup | MoreGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2176 | ACTION_P2Screen | MoreGame | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2177 | TriggeredProjector | MoreGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2178 | ErrandGoalGetInvClass | MoreGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2180 | ACTION_IfDynamicVariable | MoreGame | 3 | 5 | 3 | 0 | 2 | BOTH_DIFFER |
| 2181 | ACTION_ChangeNPCValue | MoreGame | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2182 | TriggeredHint | MoreGame | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2183 | PickupSpawner | MoreGame | 9 | 9 | 9 | 0 | 0 | EXACT_MATCH |
| 2185 | ACTION_AttachActor | MoreGame | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2186 | ActorModifier | MoreGame | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2187 | AnimatingFlag | MoreGame | 7 | 6 | 6 | 1 | 0 | BOTH_DIFFER |
| 2188 | ACTION_AIDisturbance | MoreGame | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2189 | ErrandGoalCompleteSuberrands | MoreGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2190 | Strippers | MoreGame | 3 | 4 | 3 | 0 | 1 | BOTH_DIFFER |
| 2191 | TriggeredPopupMsg | MoreGame | 1 | 2 | 1 | 0 | 1 | BOTH_DIFFER |
| 2195 | TriggeredBlockingVolume | MoreGame | 1 | 8 | 1 | 0 | 7 | BOTH_DIFFER |
| 2196 | ErrandGoalGiveInventory | MoreGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2197 | ACTION_DisplayHudMsg | MoreGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2198 | ACTION_Errand | MoreGame | 3 | 4 | 3 | 0 | 1 | BOTH_DIFFER |
| 2199 | ACTION_ChangeTag | MoreGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2201 | ACTION_StealPlayerInventory | MoreGame | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2202 | ACTION_SuppressWeaponChangeSound | MoreGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2203 | ACTION_SetSaveAllowed | MoreGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2204 | ACTION_SetRagdollsAllowed | MoreGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2206 | ACTION_SetPauseAllowed | MoreGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2208 | ACTION_SetDynamicVariable | MoreGame | 5 | 6 | 4 | 1 | 2 | BOTH_DIFFER |
| 2209 | ErrandGoalUseUpInventory | MoreGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2211 | ACTION_SetMood | MoreGame | 1 | 2 | 1 | 0 | 1 | BOTH_DIFFER |
| 2213 | ACTION_IfPlayerWeaponState | MoreGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2214 | ACTION_VolumeTrigger | MoreGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2216 | ACTION_Notify | MoreGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2217 | ErrandGoalTag | MoreGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2218 | ACTION_ResizeActor | MoreGame | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2219 | LineOfSightHint | MoreGame | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2234 | MpTeamInfo | MultiBase | 18 | 14 | 14 | 4 | 0 | BOTH_DIFFER |
| 2235 | SquadAI | MultiBase | 19 | 24 | 19 | 0 | 5 | BOTH_DIFFER |
| 2236 | GameObjective | MultiBase | 19 | 23 | 19 | 0 | 4 | BOTH_DIFFER |
| 2237 | GameObject | MultiBase | 13 | 13 | 13 | 0 | 0 | EXACT_MATCH |
| 2238 | CTFFlag | MultiBase | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 2240 | DeathMatch | MultiBase | 49 | 52 | 48 | 1 | 4 | BOTH_DIFFER |
| 2241 | TeamGame | MultiBase | 13 | 13 | 13 | 0 | 0 | EXACT_MATCH |
| 2242 | MpPawn | MultiBase | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 2243 | MpPlayer | MultiBase | 13 | 13 | 13 | 0 | 0 | EXACT_MATCH |
| 2244 | MpScriptedSequence | MultiBase | 15 | 15 | 15 | 0 | 0 | EXACT_MATCH |
| 2245 | AssaultPath | MultiBase | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |

Packages: `MoreGame` 39, `MultiBase` 11.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 26 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 24 |
| `NEITHER_TREE` | 0 |

STP is primary for the 26 `BOTH_TREES` and 0 `STP_ONLY` classes; Kizoky is primary for the 24 Kizoky-only classes. Historical reference evidence is corroboration only, never direct v5100 evidence.

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 76 (26 STP + 50 Kizoky) |
| Statement evidence rows | 533 |
| `PARSED` statements | 532 |
| `UNPARSED` statements | 1 |
| Expanded member-name instances | 554 |
| Unique `(class_id, tree, name)` triples | 554 |

The 1 `UNPARSED` statement is the inline array-of-struct declaration preserved in `362`, `363`, and `364`:

- `ACTION_StealPlayerInventory` (2201, Kizoky), parser start line 10, raw statement includes `... > ItemsToSteal` (parser reason: declarator not a simple identifier).

It is not counted as a V21 property. No decode failures occurred.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 298 |
| V21 properties | 321 |
| Exact matches | 290 |
| DB-only | 8 |
| V21-only | 31 |
| Property detail rows | 329 |

Arithmetic:

- `298 = 290 + 8`
- `321 = 290 + 31`
- `329 = 290 + 8 + 31`

Class classification distribution:

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 34 | 68.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 16 | 32.0% |
| **Total** | **50** | **100.0%** |

## 8. DB-Only Attribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 1 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 4 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 3 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **8** | |

By class:

| Class | DB-only identities |
|---|---:|
| MpTeamInfo | 4 |
| ACTION_PawnHealth | 1 |
| ACTION_SetDynamicVariable | 1 |
| AnimatingFlag | 1 |
| DeathMatch | 1 |

Evidence summary:

- `AnimatingFlag.CycleTime` is declared at line 26 in both reference trees (`var() float CycleTime;`) but was not recovered by the class-level var scan because the first var statement is bundled with preceding `#exec`/comment content; classified `SOURCE_TREE_ALTERNATIVE_CONFIRMED`.
- `MpTeamInfo.Class`, `MpTeamInfo.ClassName`, and `MpTeamInfo.Grudges` are members of `struct TeamIntInfo` (lines 27-29) in both trees; `DeathMatch.weapclass` is a member of `struct GameWeaponClassStruct` (line 71); all four are `UNRESOLVED_INHERITANCE_HYPOTHESIS`.
- `ACTION_PawnHealth.ACTION_KillPawns`, `ACTION_SetDynamicVariable.multiply`, and `MpTeamInfo.swat` occur only in comments; no class-level, parent, or struct declaration was found; all three are `UNEXPLAINED`.
- Detailed evidence: `372_batch15_db_only_attribution.csv` (8 rows) and `376_batch15_db_only_attribution_classification_audit.csv` (8 rows).

## 9. V21-Only Properties

V21-only properties are source declarations not present in the DB. They are not DB identities and do not require DB-only attribution.

| Class | V21-only |
|---|---:|
| TriggeredBlockingVolume | 7 |
| SquadAI | 5 |
| DeathMatch | 4 |
| GameObjective | 4 |
| ACTION_IfDynamicVariable | 2 |
| ACTION_SetDynamicVariable | 2 |
| ACTION_Errand | 1 |
| ACTION_PropAnimated | 1 |
| ACTION_SendPlayer | 1 |
| ACTION_SetMood | 1 |
| ChangeViewTrigger | 1 |
| Strippers | 1 |
| TriggeredPopupMsg | 1 |
| **Total** | **31** |

## 10. Standardized Validation Accounting

The six suites executed separately after sealing. All 183 checks passed with 0 FAIL, 0 SKIP, and 0 BLOCKED.

| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 16 | 16 | 0 | 0 | 0 |
| D | Historical preservation validation | 11 | 11 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 9 | 9 | 0 | 0 | 0 |
| F | Full sealing harness | 81 | 81 | 0 | 0 | 0 |
| **Total** | **All suites** | **183** | **183** | **0** | **0** | **0** |

## 11. Historical Preservation and Stale Hash

- `225_batch08_canonical_manifest.sha256`: 23/23 entries verified.
- `247_batch09_canonical_manifest.sha256`: 21/21 entries verified.
- `269_batch10_canonical_manifest.sha256`: 21/21 entries verified.
- `292_batch11_canonical_manifest.sha256`: 21/21 entries verified.
- `314_batch12_canonical_manifest.sha256`: 21/21 entries verified.
- `336_batch13_canonical_manifest.sha256`: 21/21 entries verified.
- `358_batch14_canonical_manifest.sha256`: 21/21 entries verified.
- `270_batch10_validation_count_reconciliation.md`: SHA-256 unchanged.
- Batch 14's six suites remain recorded as 177 PASS; its post-cleanup seal validation remains 177 PASS. The historical report was not edited.
- No Batch 01-14 artifact was rewritten, normalized, regenerated, or rehashed.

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

All work was performed in `/tmp/opencode/phase2d_batch15/`. The scratch directory is removed before completion; no scratch artifacts are left in the project. Final seal verification is executed after scratch cleanup.

## 14. Limitations and Discrepancies

1. **24 KIZOKY_ONLY classes**: no STP reference source is available; evidence is Kizoky-only and labeled accordingly.
2. **0 STP_ONLY classes**: none in this batch.
3. **4 struct-member flattenings**: `MpTeamInfo.TeamIntInfo` members and `DeathMatch.GameWeaponClassStruct.weapclass`. They are declared in source with exact locators but are not class-level vars.
4. **3 UNEXPLAINED DB-only identities**: `ACTION_PawnHealth.ACTION_KillPawns`, `ACTION_SetDynamicVariable.multiply`, and `MpTeamInfo.swat`; no class-level, parent, or struct declaration was found in the available reference trees.
5. **31 V21-only properties**: source declarations not present in the DB; they are not DB identities and do not require DB-only attribution.
6. **1 parser-unparsed statement**: the inline array-of-struct declaration in `ACTION_StealPlayerInventory`; preserved but not counted as a recovered class-level property.
7. **Rolling 733-row window**: `373` is not the full universe; the universe is reconciled separately as 750 processed + 383 PENDING = 1,133.
8. **Identity-key wording**: pair-based and distinct-`class_id` counts both equal 1,133 because no class ID spans multiple packages; prior wording is shorthand, not a discrepancy.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 359 | `359_batch15_worklist.csv` | 50 |
| 360 | `360_batch15_frozen_input_manifest.sha256` | 102 entries |
| 361 | `361_batch15_source_resolution.csv` | 50 |
| 362 | `362_batch15_parser_v2_1_evidence.csv` | 76 |
| 363 | `363_batch15_statement_evidence.csv` | 533 |
| 364 | `364_batch15_struct_member_evidence.csv` | 533 |
| 365 | `365_batch15_stp_inventory.csv` | 50 |
| 366 | `366_batch15_kizoky_inventory.csv` | 50 |
| 367 | `367_batch15_tree_comparison.csv` | 50 |
| 368 | `368_batch15_consolidated_properties.csv` | 50 |
| 369 | `369_batch15_db_reconciliation.csv` | 50 |
| 370 | `370_batch15_property_detail.csv` | 329 |
| 371 | `371_batch15_substantive_validation.csv` | 50 |
| 372 | `372_batch15_db_only_attribution.csv` | 8 |
| 373 | `373_batch15_post_remaining_class_manifest.csv` | 733 |
| 374 | `374_batch15_statistical_definitions.md` | Markdown |
| 375 | `375_batch15_closure_report.md` | Markdown |
| 376 | `376_batch15_db_only_attribution_classification_audit.csv` | 8 |
| 377 | `377_batch15_struct_member_statistical_closure.md` | Markdown |
| 378 | `378_batch15_final_archival_addendum.md` | Markdown |
| 379 | `379_batch15_complete_artifact_inventory.csv` | 21 |
| 380 | `380_batch15_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 15: ACCEPTED · COMPLETE AND SEALED**

| State | Value |
|---|---:|
| Processed | **750 / 1,133** |
| Coverage | **66.20%** |
| PENDING | **383** |
| Batches 01-15 | Sealed |
| Batch 16-23 | Not started |
| Phase 3 | Not authorized |

**Mandatory stop enforced.** Batch 16 has not been selected or started, and Phase 3 remains unauthorized.
