# Batch 16 Closure Report

## 1. Executive Summary

- Batch 16 processed exactly **50** verified PENDING identities (`2246`-`2429`).
- The pair-based universe is **1,133**; Batch 16 advances the cumulative total from **750** to **800**, leaving **333** PENDING.
- Source resolution: **40 BOTH_TREES, 0 STP_ONLY, 10 KIZOKY_ONLY, 0 NEITHER_TREE**.
- Parser V2.1 executed **90** tree runs and produced **446** statement rows: **446 PARSED** and **0 UNPARSED**.
- DB/V21 reconciliation: **235 DB properties, 245 V21 properties, 229 exact, 6 DB-only, 16 V21-only**.
- Class classifications: **41 EXACT_MATCH, 0 DB_ONLY, 0 V21_ONLY, 9 BOTH_DIFFER**.
- All **6** DB-only identities have exactly one approved classification: **0 SOURCE_TREE_ALTERNATIVE_CONFIRMED, 5 UNRESOLVED_INHERITANCE_HYPOTHESIS, 1 UNEXPLAINED**.
- All **50 / 50** substantive validation checks pass; 0 FAIL, 0 SKIP, 0 BLOCKED.
- The DB and binary integrity baselines are unchanged.
- Batch 17 was not started; Phase 3 remains unauthorized.

## 2. Authorization and Scope

- Authorized: Phase 2D Batch 16 only.
- Not authorized: Batch 17 and later; Phase 3.
- Historical Batches 01-15 are sealed and immutable.
- Read-only DB access; no DB/WAL/SHM, binary, ELF, `.u` package, resource, Parser V2.1, or importer modification.
- No fresh UELib extraction; no game execution.

## 3. Universe Reconciliation

| Metric | Value |
|---|---:|
| Identity universe, pair key `(class_id, package_id)` | 1,133 |
| Distinct `class_id` with property rows | 1,133 |
| Class IDs associated with more than one package ID | 0 |
| Property rows | 10,354 |
| Processed before Batch 16 | 750 |
| Batch 16 selected | 50 |
| Processed after Batch 16 | 800 |
| PENDING before Batch 16 | 383 |
| PENDING after Batch 16 | 333 |
| Universe check | 800 + 333 = 1,133 |
| Batch 16 overlap with Batches 01-15 | 0 |
| Batch 16 membership in verified PENDING | 50 / 50 |

**Pair-key finding.** The pair-based universe is 1,133 and the distinct `class_id` count is also 1,133; 0 class IDs span more than one package ID. The prior wording remains shorthand for the pair-based universe in this dataset.

## 4. Batch 16 Membership

The 50 selected identities are the first 50 `PENDING` rows of `373` in ascending `(class_id, package_id)` order. Selection positions in `373` are data rows 351-400. The 51st PENDING identity is `2430 P2EVendingMachineInteraction`.

| class_id | class_name | package | DB | V21 | Exact | DB-only | V21-only | Classification |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 2246 | CTFSquadAI | MultiBase | 1 | 3 | 1 | 0 | 2 | BOTH_DIFFER |
| 2247 | RosterEntry | MultiBase | 10 | 11 | 10 | 0 | 1 | BOTH_DIFFER |
| 2248 | TeamAI | MultiBase | 7 | 9 | 7 | 0 | 2 | BOTH_DIFFER |
| 2249 | MpPlayerReplicationInfo | MultiBase | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2250 | MatchIntro | MultiBase | 17 | 17 | 17 | 0 | 0 | EXACT_MATCH |
| 2251 | CTFGame | MultiBase | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2252 | CTFTeamAI | MultiBase | 1 | 3 | 1 | 0 | 2 | BOTH_DIFFER |
| 2253 | RestingFormation | MultiBase | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2255 | Cheerleaders | MultiBase | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2257 | MpHUDBase | MultiBase | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2258 | DMRoster | MultiBase | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2259 | CTFMessage | MultiBase | 8 | 8 | 8 | 0 | 0 | EXACT_MATCH |
| 2262 | LevelGameRules | MultiBase | 6 | 6 | 6 | 0 | 0 | EXACT_MATCH |
| 2264 | GBMessage | MultiBase | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2267 | DMMutator | MultiBase | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2269 | SnipingVolume | MultiBase | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2270 | WillowWhisp | MultiBase | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2272 | CTFBase | MultiBase | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2273 | BotAdvanced | MultiBase | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2274 | GBMessage2 | MultiBase | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2280 | CTFMessage2 | MultiBase | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 2282 | CheerLeaderMusic | MultiBase | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2289 | TeamVoicePack | MultiGame | 29 | 29 | 29 | 0 | 0 | EXACT_MATCH |
| 2290 | MpHUD | MultiGame | 36 | 36 | 36 | 0 | 0 | EXACT_MATCH |
| 2292 | TeamHUD | MultiGame | 13 | 13 | 13 | 0 | 0 | EXACT_MATCH |
| 2293 | xGrabBag | MultiGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2294 | GBHUD | MultiGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2295 | TimeMessage | MultiGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2296 | GBScoreboard | MultiGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2297 | DMScoreboard | MultiGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2298 | CTFScoreboard | MultiGame | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2299 | TeamSwapMesh | MultiGame | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2300 | CTFHUD | MultiGame | 4 | 4 | 4 | 0 | 0 | EXACT_MATCH |
| 2305 | xDeathMessage | MultiGame | 2 | 4 | 2 | 0 | 2 | BOTH_DIFFER |
| 2306 | xCTFGame | MultiGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2312 | KillerMessagePlus | MultiGame | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2349 | MpGary | MultiStuff | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2354 | MutLowGrav | MultiStuff | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2384 | ProtestSignAmmoInv | P2R | 4 | 3 | 3 | 1 | 0 | BOTH_DIFFER |
| 2386 | ProtestSignPickup | P2R | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2387 | CarExplodable_Taxi | P2R | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2388 | CarExplodable_CC | P2R | 2 | 2 | 2 | 0 | 0 | EXACT_MATCH |
| 2395 | CatGrenadePawn | People | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2396 | DogPawn | People | 9 | 14 | 9 | 0 | 5 | BOTH_DIFFER |
| 2397 | AWDogController | People | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2399 | ElephantPawn | People | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2400 | CowPawn | People | 3 | 3 | 3 | 0 | 0 | EXACT_MATCH |
| 2403 | PostalDudeNPC | People | 1 | 1 | 1 | 0 | 0 | EXACT_MATCH |
| 2428 | xATFRUSVendingMachine | Postal2Extras | 5 | 5 | 5 | 0 | 0 | EXACT_MATCH |
| 2429 | P2EInteraction | Postal2Extras | 15 | 10 | 10 | 5 | 0 | BOTH_DIFFER |

Packages: `MultiBase` 22, `MultiGame` 14, `People` 6, `P2R` 4, `MultiStuff` 2, `Postal2Extras` 2.

Selection provenance (canonical keys and original manifest positions) is recorded in the Batch 16 preflight evidence and summarized by the first/last positions above.

## 5. Source Resolution

| Resolution | Count |
|---|---:|
| `BOTH_TREES` | 40 |
| `STP_ONLY` | 0 |
| `KIZOKY_ONLY` | 10 |
| `NEITHER_TREE` | 0 |

STP is primary for the 40 `BOTH_TREES` and 0 `STP_ONLY` classes; Kizoky is primary for the 10 Kizoky-only classes. Historical reference evidence is corroboration only, never direct v5100 evidence.

## 6. Parser V2.1 Execution

| Metric | Value |
|---|---:|
| Tree runs | 90 (40 STP + 50 Kizoky) |
| Statement evidence rows | 446 |
| `PARSED` statements | 446 |
| `UNPARSED` statements | 0 |
| Expanded member-name instances | 456 |
| Unique `(class_id, tree, name)` triples | 456 |

All 90 available source files have a parser run record. No decode failures occurred.

## 7. DB Reconciliation

| Metric | Value |
|---|---:|
| DB properties | 235 |
| V21 properties | 245 |
| Exact matches | 229 |
| DB-only | 6 |
| V21-only | 16 |
| Property detail rows | 251 |

Arithmetic:

- `235 = 229 + 6`
- `245 = 229 + 16`
- `251 = 229 + 6 + 16`

Class classification distribution:

| Classification | Count | Percentage |
|---|---:|---:|
| `EXACT_MATCH` | 41 | 82.0% |
| `DB_ONLY` | 0 | 0.0% |
| `V21_ONLY` | 0 | 0.0% |
| `BOTH_DIFFER` | 9 | 18.0% |
| **Total** | **50** | **100.0%** |

## 8. DB-Only Attribution

| Classification | Count |
|---|---:|
| `SOURCE_TREE_ALTERNATIVE_CONFIRMED` | 0 |
| `UNRESOLVED_INHERITANCE_HYPOTHESIS` | 5 |
| `PARENT_DECLARED_CONFIRMED` | 0 |
| `UNEXPLAINED` | 1 |
| `OLD_IMPORTER_FALSE_POSITIVE` | 0 |
| `COMPILER_OR_NATIVE_METADATA_CONFIRMED` | 0 |
| `TYPE_OR_NAME_NORMALIZATION_CONFIRMED` | 0 |
| **Total** | **6** |

By class:

| Class | DB-only identities |
|---|---:|
| P2EInteraction | 5 |
| ProtestSignAmmoInv | 1 |

Evidence summary:

- `P2EInteraction.Pos` and `P2EInteraction.Scale` occur as members of both `DrawInfo` and `ButtonInfo`; `TextOffset`, `TextScale`, and `Text` occur in `ButtonInfo`. Exact locators are in `395` and `399`.
- `ProtestSignAmmoInv.BatonHit` occurs only in a block comment (lines 3-88; declaration text at line 4); no class-level, parent, or struct declaration was found; it remains `UNEXPLAINED`.

## 9. V21-Only Properties

V21-only properties are source declarations not present in the DB. They are not DB identities and do not require DB-only attribution.

| Class | V21-only |
|---|---:|
| DogPawn | 5 |
| CTFMessage2 | 2 |
| CTFSquadAI | 2 |
| CTFTeamAI | 2 |
| TeamAI | 2 |
| xDeathMessage | 2 |
| RosterEntry | 1 |
| **Total** | **16** |

## 10. Standardized Validation Accounting

All suites were executed separately with actual counts; no count was forced.

| Suite | Scope | Total | PASS | FAIL | SKIP | BLOCKED |
|---|---|---:|---:|---:|---:|---:|
| A | Substantive identity/property validation | 50 | 50 | 0 | 0 | 0 |
| B | CSV schema and row-width validation | 16 | 16 | 0 | 0 | 0 |
| C | Source-locator and attribution validation | 12 | 12 | 0 | 0 | 0 |
| D | Historical preservation validation | 14 | 14 | 0 | 0 | 0 |
| E | Integrity and manifest validation | 9 | 9 | 0 | 0 | 0 |
| F | Full sealing harness | 82 | 82 | 0 | 0 | 0 |
| **Total** | **All suites** | **183** | **183** | **0** | **0** | **0** |

## 11. Historical Preservation and Stale Hash

- `225_batch08_canonical_manifest.sha256`: 23/23 entries verified.
- `247_batch09_canonical_manifest.sha256`: 21/21 entries verified.
- `269_batch10_canonical_manifest.sha256`: 21/21 entries verified.
- `292_batch11_canonical_manifest.sha256`: 21/21 entries verified.
- `314_batch12_canonical_manifest.sha256`: 21/21 entries verified.
- `336_batch13_canonical_manifest.sha256`: 21/21 entries verified.
- `358_batch14_canonical_manifest.sha256`: 21/21 entries verified.
- `380_batch15_canonical_manifest.sha256`: 21/21 entries verified.
- `270_batch10_validation_count_reconciliation.md`: SHA-256 unchanged.
- `381_batch15_parser_tree_run_reconciliation.md`: SHA-256 unchanged.
- Batch 15's six suites remain recorded as 183 PASS; its post-cleanup seal validation remains 183 PASS. The historical report was not edited.
- No Batch 01-15 artifact was rewritten, normalized, regenerated, or rehashed.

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

All work was performed in `/tmp/opencode/phase2d_batch16/`. The scratch directory is removed before completion; no scratch artifacts are left in the project. Final seal verification is executed after scratch cleanup.

## 14. Limitations and Discrepancies

1. **10 KIZOKY_ONLY classes**: no STP reference source is available; evidence is Kizoky-only and labeled accordingly.
2. **0 STP_ONLY classes**: none in this batch.
3. **5 struct-member flattenings**: `P2EInteraction` `DrawInfo` and `ButtonInfo` members; declared in source with exact locators but not class-level vars.
4. **1 UNEXPLAINED DB-only identity**: `ProtestSignAmmoInv.BatonHit`; only a block-comment declaration exists and no class-level, parent, or struct declaration was found.
5. **16 V21-only properties**: source declarations not present in the DB; they are not DB identities and do not require DB-only attribution.
6. **0 parser-unparsed statements**: Parser V2.1 produced no `UNPARSED` statements in Batch 16.
7. **Rolling 683-row window**: `396` is not the full universe; the universe is reconciled separately as 800 processed + 333 PENDING = 1,133.
8. **Identity-key wording**: pair-based and distinct-`class_id` counts both equal 1,133 because no class ID spans multiple packages; prior wording is shorthand, not a discrepancy.

No methodology blocker was encountered.

## 15. Artifact Inventory

| Number | Filename | Data rows / type |
|---:|---|---:|
| 382 | `382_batch16_worklist.csv` | 50 |
| 383 | `383_batch16_frozen_input_manifest.sha256` | 116 entries |
| 384 | `384_batch16_source_resolution.csv` | 50 |
| 385 | `385_batch16_parser_v2_1_evidence.csv` | 90 |
| 386 | `386_batch16_statement_evidence.csv` | 446 |
| 387 | `387_batch16_struct_member_evidence.csv` | 446 |
| 388 | `388_batch16_stp_inventory.csv` | 50 |
| 389 | `389_batch16_kizoky_inventory.csv` | 50 |
| 390 | `390_batch16_tree_comparison.csv` | 50 |
| 391 | `391_batch16_consolidated_properties.csv` | 50 |
| 392 | `392_batch16_db_reconciliation.csv` | 50 |
| 393 | `393_batch16_property_detail.csv` | 251 |
| 394 | `394_batch16_substantive_validation.csv` | 50 |
| 395 | `395_batch16_db_only_attribution.csv` | 6 |
| 396 | `396_batch16_post_remaining_class_manifest.csv` | 683 |
| 397 | `397_batch16_statistical_definitions.md` | Markdown |
| 398 | `398_batch16_closure_report.md` | Markdown |
| 399 | `399_batch16_db_only_attribution_classification_audit.csv` | 6 |
| 400 | `400_batch16_struct_member_statistical_closure.md` | Markdown |
| 401 | `401_batch16_final_archival_addendum.md` | Markdown |
| 402 | `402_batch16_complete_artifact_inventory.csv` | 21 |
| 403 | `403_batch16_canonical_manifest.sha256` | 21 entries |

## 16. Final Decision

**BATCH 16: ACCEPTED · COMPLETE AND SEALED**

| State | Value |
|---|---:|
| Processed | **800 / 1,133** |
| Coverage | **70.61%** |
| PENDING | **333** |
| Batches 01-16 | Sealed |
| Batch 17-23 | Not started |
| Phase 3 | Not authorized |

**Mandatory stop enforced.** Batch 17 has not been selected or started, and Phase 3 remains unauthorized.
