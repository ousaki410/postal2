# Integration A Conformance Remediation Report

**Phase:** Phase 2 Integration A — player lifecycle, GRI/PRI, Pawn spawn and mutator dependency audit
**Mode:** read-only static remediation; no game execution, no save access, no SQLite DML

## 1. Scope and status

Overall remediation status: **PARTIAL**. All required remediated artifacts were produced and integrity-checked, but several evidence questions remain unresolved and are reported as NOT_VERIFIABLE rather than promoted to facts.

| Area | Status | Basis |
|---|---|---|
| Original artifact preservation | PASS | All 15 originals match their pre-remediation SHA-256 and byte sizes. |
| CSV schema and traceability | PASS | 12 corrected data CSVs plus the validation CSV parse, have uniform widths, and carry the 9-column trace block. |
| Evidence re-verification | PARTIAL | Script and key binary locators re-checked; native lifecycle dispatch and some runtime predicates remain unresolved. |
| Original validation claim (34 PASS) | FAIL | The original file does not reproduce 34 PASS rows as written; only 24 parsed status cells contain PASS and V021 is missing. |
| Runtime ordering / null-receiver semantics | NOT_VERIFIABLE | Static remediation only; no runtime observation was permitted. |

NO BLANKET PASS. Every PASS below is tied to an executed check or a direct source/binary locator; unresolved items remain unresolved.

## 2. Preservation result

All 15 original files in `analysis/phase2_integration_a/player_lifecycle_gri_pri_pawn_mutator/` were left byte-identical. No original file was edited, renamed, moved, or reformatted. The 13 CSV originals were parsed, their headers and widths checked, and their defects recorded; the Markdown report is readable UTF-8 text; the manifest is readable text but is not a valid `sha256sum` manifest. The original `14_sha256_manifest.sha256` contains 11 CSV entries (05 and 07 are missing), reuses the same bogus 65-character hash for five files (08-12), and none of its listed hashes matches the actual files. It was preserved unchanged and is documented in `ORIGINAL_ARTIFACT_PRESERVATION.csv`.

## 3. Before/after row counts

Original counts are logical data lines after treating literal two-character `\n` sequences as line separators. `Exact-width rows` counts rows whose parsed field count equals the original intended header width; the remainder are malformed or garbage.

| File | Original data lines | Original exact-width rows | Original defect | Remediated data rows | Remediated columns (original + 9 trace) |
|---|---:|---:|---|---:|---:|
| `01_startup_prerequisite_reconciliation.csv` | 8 | 5 | 3 rows at 10 fields; header has 9 | 12 | 18 |
| `02_playercontroller_creation_callpath.csv` | 14 | 11 | 3 rows at 13/14/16 fields; header has 12 | 15 | 21 |
| `03_login_postlogin_lifecycle_timeline.csv` | 17 | 15 | 2 rows at 12 fields; header has 11 | 18 | 20 |
| `04_gri_pri_relationship_matrix.csv` | 34 | 15 | 19 rows at 11/13 fields; literal \n separators | 15 | 21 |
| `05_pri_creation_assignment_trace.csv` | 9 | 4 | 5 rows at 10/11/13/14 fields; literal \n separators | 12 | 21 |
| `06_restartplayer_pawn_spawn_callpath.csv` | 14 | 9 | 5 rows at 13/14/16 fields; literal \n separators | 16 | 21 |
| `07_pawn_possess_relationship_timeline.csv` | 34 | 3 | 31 rows at 7-13 fields; extensive garbage text | 15 | 21 |
| `08_default_inventory_and_player_modification.csv` | 17 | 8 | 9 rows at 9/11/13 fields; literal \n separators | 15 | 19 |
| `09_mutator_player_lifecycle_interception.csv` | 17 | 7 | 10 rows at 11/12 fields; literal \n separators | 15 | 19 |
| `10_player_lifecycle_scenario_matrix.csv` | 8 | 4 | header has trailing empty 18th field; 4 rows at intended 17 fields, others 16/18/21/41 | 7 | 26 |
| `11_unresolved_player_lifecycle_questions.csv` | 43 | 1 | Only 8 identifiable UQ records; most lines are garbage fragments | 8 | 18 |
| `12_cross_system_lifecycle_edges.csv` | 872 | 1 | 871 logical fragments; extensive garbage text | 21 | 21 |
| `13_validation_checks.csv` | 39 | 6 | V021 missing; only 24 status cells contain PASS; 10 statuses displaced; 1 row has 9 fields | 96 | 7 |

The remediated CSVs preserve the original intended header columns and append a prefixed 9-column traceability block (`trace_*`). The prefix avoids a name collision with original `source_locator` columns.

## 4. Evidence-backed corrections

The following corrections replace malformed or unsupported original records. Each is traceable through `REMEDIATION_EVIDENCE_TRACEABILITY.csv`.

| Correction | Evidence |
|---|---|
| GameInfo spawn is followed by `Level.Game` assignment and a null test before `eventInitGame` | `postal2-bin` @ `0x81dd14e`, `0x81dd156`, `0x81db86d`, `0x81db8aa` |
| GRI is created and assigned in `GameInfo.PreBeginPlay` | `GameInfo/PreBeginPlay.uc:13` |
| PRI is created and assigned in `Controller.PostBeginPlay` inside the line-13 gate, then named via `InitPlayerReplicationInfo` | `Controller/PostBeginPlay.uc:13-16`; `Controller/InitPlayerReplicationInfo.uc:12-14` |
| `Login.uc:77` writes `PlayerController.GameReplicationInfo`, not a PRI field | `GameInfo/Login.uc:77`; DB PRI property query returns zero `GameReplicationInfo` fields |
| PRI registers itself with GRI and GRI registers iterated PRIs | `PlayerReplicationInfo/PostNetBeginPlay.uc:14-16`; `GameReplicationInfo/PostNetBeginPlay.uc:14-16` |
| PRI removes itself from GRI on destruction; `RemovePRI` scans and removes one element | `PlayerReplicationInfo/Destroyed.uc:14-18`; `GameReplicationInfo/RemovePRI.uc:13-37` |
| `PostLogin` calls `RestartPlayer` only when `bDelayedStart` is set, the match is not waiting, the controller is a PlayerController, and `Pawn == none` | `GameInfo/PostLogin.uc:20-33` (original report reversed the Pawn predicate) |
| `StartMatch` restarts controllers with `Pawn == none` and `CanRestartPlayer()`, plus a Standalone-only non-PlayerController path | `GameInfo/StartMatch.uc:30-44,58-68` (original report said “controllers with Pawn”) |
| `RestartPlayer` has primary spawn at line 42, fallback at line 48, failure return at 51-55, Possess at 60, inventory at 64 | `GameInfo/RestartPlayer.uc:40-64` |
| `Controller.Possess` calls `Pawn.PossessedBy`, then writes `Controller.Pawn`; `Pawn.PossessedBy` writes both `Pawn.Controller` and (conditionally) `Pawn.PlayerReplicationInfo` | `Controller/Possess.uc:13-14`; `Pawn/PossessedBy.uc:13-20` |
| `Mutator.ModifyPlayer` has a confirmed engine caller at `SetPlayerDefaults.uc:19`, reached via `AddDefaultInventory.uc:26` during `RestartPlayer.uc:64` | `GameInfo/SetPlayerDefaults.uc:19`; `GameInfo/AddDefaultInventory.uc:26`; `GameInfo/RestartPlayer.uc:64` |
| `Mutator.PlayerChangedClass` is conditional, not unconditional | `GameInfo/RestartPlayer.uc:35-38` |
| `CheckRelevance` is an operand of the `Actor.PreBeginPlay` line-12 conditional; null-receiver semantics are unresolved | `Actor/PreBeginPlay.uc:12`; `Mutator/CheckRelevance.uc:14,18` |

Re-verification of the eight previously established lifecycle findings:

| # | Finding | Status | Evidence / limitation |
|---|---|---|---|
| 1 | GameInfo spawn and lifecycle | PARTIAL | LoadMap spawn call and `Level.Game` write are direct binary evidence; synchronous PreBeginPlay/BeginPlay/PostBeginPlay dispatch is prior-phase evidence and was not re-traced. |
| 2 | `Level.Game` is assigned from the SpawnActor result | PASS | `0x81dd14e` call; `0x81dd156` write to `0x410(%ebx)`. |
| 3 | `InitGame` runs after the assignment | PASS | `0x81dd156` -> `0x81dd16c` read -> `jne 0x81db491` -> `0x81db86d` null test -> `0x81db8aa` `eventInitGame`. |
| 4 | GRI is created in `GameInfo.PreBeginPlay` | PASS | `GameInfo/PreBeginPlay.uc:13`. |
| 5 | GRI `PreBeginPlay` is synchronous inside `SpawnActor` | NOT_VERIFIABLE | Prior-phase inference only; native lifecycle dispatch was not re-traced in this remediation. |
| 6 | Login path | PASS | `Login.uc:26,64-68,77,143`; `0x81f2dab` eventLogin; `0x81f2df4` SetPlayer; `0x81f2f44/0x81f2f70` PostLogin FName dispatch. |
| 7 | RestartPlayer path | PASS | `PostLogin.uc:31-33`; `StartMatch.uc:30-44,58-68`; `RestartPlayer.uc:35-64`. |
| 8 | Mutator interception points | PARTIAL | Call sites confirmed for ModifyLogin, PlayerChangedClass, GetDefaultWeapon, CheckRelevance, CheckReplacement, ModifyPlayer, AddMutator and Destroyed. Runtime effects, subclass overrides, and null-receiver behavior remain unresolved. |

## 5. Validation results

Total checks: 96. Status counts: PASS=94, PARTIAL=0, FAIL=0, NOT_VERIFIABLE=2.

| Status | Count |
|---|---:|
| PASS | 94 |
| PARTIAL | 0 |
| FAIL | 0 |
| NOT_VERIFIABLE | 2 |

The original artifact set asserted 34 PASS checks (V001-V034). That claim is **not reproducible as written**: the CSV has 39 check IDs, V021 is missing, only 24 parsed status cells contain `PASS`, 10 rows have the status column displaced, and V025 contains `NO_MOVEMENT_REQUIRED` in the status column. The remediated file records the checks actually executed in this run; it does not inherit the original PASS labels.

The two NOT_VERIFIABLE checks are deliberate: (a) auxiliary SQLite WAL/SHM byte-identity has no pre-query baseline, although the main DB hash is unchanged and no DML was issued; (b) non-execution of the game and non-modification of saves cannot be proven from the filesystem alone, although no game process was launched and no save was read or written.

## 6. Manifest and integrity

`REMEDIATION_SHA256_MANIFEST.sha256` covers the 17 evidence-bearing deliverables: the 12 corrected data CSVs, `13_validation_checks.csv`, this report, `REMEDIATION_EVIDENCE_TRACEABILITY.csv`, `REMEDIATION_VALIDATION_SUMMARY.csv`, and `ORIGINAL_ARTIFACT_PRESERVATION.csv`. The manifest cannot include its own hash; the closing command is `sha256sum -c REMEDIATION_SHA256_MANIFEST.sha256`. The manifest was generated after all other deliverables were finalized, and that command returned success for all 17 listed files.

Baseline hashes re-verified: database `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`; executable `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`; Parser V2.1 `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60`.

## 7. Limitations and unresolved items

- Static analysis only; no runtime ordering, null-receiver behavior, or network behavior was observed.
- Native actor lifecycle dispatch (`SpawnActor` -> PreBeginPlay/BeginPlay/PostBeginPlay) remains prior-phase evidence, not a direct re-trace.
- `PlayerController/PreBeginPlay.uc` is absent from the inspected decompiled subset; its guard behavior is unresolved (UQ-03).
- Non-client `Level.NetMode` initialization (UQ-05), `bGameRelevant` CDO default (UQ-06), null-receiver semantics (UQ-07), and a distinct late-join path (UQ-08) remain unresolved.
- `__NFUN_*` placeholders are not promoted to native identities unless a declaration was found; `__NFUN_278__` is confirmed as `Actor.Spawn` by `Actor/Spawn.uc:10`.
- Scenario matrix rows are statically encoded branch scenarios, not runtime sessions. No network or late-join scenario is asserted.
- The original manifest is invalid and the original validation CSV is malformed; both are documented, not repaired in place.

## 8. Scope confirmation

Integration B and Integration C were **not started**. Phase 3 was **not started**. No game process was launched; no save file was read or written; no game resource was modified. All new files are confined to `analysis/phase2_integration_a/conformance_remediation/`.
