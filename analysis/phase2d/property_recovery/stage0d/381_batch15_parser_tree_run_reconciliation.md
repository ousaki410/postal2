# Batch 15 Parser Tree-Run Provenance Reconciliation

Generated: 2026-12-02
Status: read-only audit addendum
Classification: **`REPORTING_COUNT_ERROR`**

## 1. Scope and Method

This addendum resolves the reported discrepancy between the Batch 15 source-resolution counts and the Parser V2.1 tree-run counts. It is read-only with respect to artifacts `359`–`380`:

- no artifact in `359`–`380` was modified;
- no manifest was regenerated;
- Parser V2.1 was **not** rerun;
- no Batch 16 or Phase 3 work was started.

The reconstruction joins four existing records on `class_id`:

| Record | Role | Rows |
|---|---|---:|
| `359_batch15_worklist.csv` | Selected identities and available source paths | 50 |
| `361_batch15_source_resolution.csv` | STP/Kizoky resolution and primary tree | 50 |
| `362_batch15_parser_v2_1_evidence.csv` | Actual Parser V2.1 run record per class/tree | 76 |
| `360_batch15_frozen_input_manifest.sha256` | Frozen input inventory and hashes | 102 entries (76 source files) |

`363_batch15_statement_evidence.csv` and `364_batch15_struct_member_evidence.csv` were read only to separate statement-row counts from file-run counts.

## 2. Reconstruction Rule

For each identity:

- `BOTH_TREES` means one STP source file and one Kizoky source file are available; two parser runs are expected.
- `KIZOKY_ONLY` means one Kizoky source file is available; one parser run is expected.
- `STP_ONLY` would mean one STP source file and no Kizoky file; none occur in Batch 15.
- `NEITHER_TREE` would mean no source file; none occur in Batch 15.

The expected run count is therefore:

- STP: 26 `BOTH_TREES` + 0 `STP_ONLY` = **26**
- Kizoky: 26 `BOTH_TREES` + 24 `KIZOKY_ONLY` = **50**
- Total: **76**

## 3. Fifty-Identity Mapping and Actual Run Records

`P/U/N` means parsed statement count / unparsed statement count / recovered name count from `362`. `YES` means a run exists with at least one parsed statement and no unparsed statement; `PARTIAL` means at least one parsed statement and at least one unparsed statement; `—` means the tree is unavailable and no run record exists.

| # | class_id | package_id | class_name | resolution | STP source | STP run (P/U/N) | STP parsed | Kizoky source | Kizoky run (P/U/N) | Kizoky parsed |
|---:|---:|---|---|---|---|---|---:|---|---|---:|
| 1 | 2169 | postal2__MoreGame__e151c5d370cf | ACTION_PawnHealth | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_PawnHealth.uc | 9/0/9 | YES |
| 2 | 2170 | postal2__MoreGame__e151c5d370cf | ACTION_SendPlayer | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ACTION_SendPlayer.uc | 5/0/5 | YES | ref/v1407-kizoky/MoreGame/Classes/ACTION_SendPlayer.uc | 6/0/6 | YES |
| 3 | 2171 | postal2__MoreGame__e151c5d370cf | ACTION_DoorMover | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_DoorMover.uc | 4/0/4 | YES |
| 4 | 2172 | postal2__MoreGame__e151c5d370cf | ChangeViewTrigger | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ChangeViewTrigger.uc | 7/0/7 | YES |
| 5 | 2173 | postal2__MoreGame__e151c5d370cf | ACTION_PropAnimated | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_PropAnimated.uc | 4/0/4 | YES |
| 6 | 2175 | postal2__MoreGame__e151c5d370cf | ErrandGoalGetPickup | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ErrandGoalGetPickup.uc | 2/0/2 | YES | ref/v1407-kizoky/MoreGame/Classes/ErrandGoalGetPickup.uc | 2/0/2 | YES |
| 7 | 2176 | postal2__MoreGame__e151c5d370cf | ACTION_P2Screen | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ACTION_P2Screen.uc | 3/0/3 | YES | ref/v1407-kizoky/MoreGame/Classes/ACTION_P2Screen.uc | 3/0/3 | YES |
| 8 | 2177 | postal2__MoreGame__e151c5d370cf | TriggeredProjector | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/TriggeredProjector.uc | 1/0/1 | YES |
| 9 | 2178 | postal2__MoreGame__e151c5d370cf | ErrandGoalGetInvClass | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ErrandGoalGetInvClass.uc | 1/0/1 | YES | ref/v1407-kizoky/MoreGame/Classes/ErrandGoalGetInvClass.uc | 1/0/1 | YES |
| 10 | 2180 | postal2__MoreGame__e151c5d370cf | ACTION_IfDynamicVariable | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_IfDynamicVariable.uc | 5/0/5 | YES |
| 11 | 2181 | postal2__MoreGame__e151c5d370cf | ACTION_ChangeNPCValue | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ACTION_ChangeNPCValue.uc | 4/0/4 | YES | ref/v1407-kizoky/MoreGame/Classes/ACTION_ChangeNPCValue.uc | 4/0/4 | YES |
| 12 | 2182 | postal2__MoreGame__e151c5d370cf | TriggeredHint | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/TriggeredHint.uc | 3/0/3 | YES | ref/v1407-kizoky/MoreGame/Classes/TriggeredHint.uc | 3/0/3 | YES |
| 13 | 2183 | postal2__MoreGame__e151c5d370cf | PickupSpawner | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/PickupSpawner.uc | 9/0/9 | YES |
| 14 | 2185 | postal2__MoreGame__e151c5d370cf | ACTION_AttachActor | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_AttachActor.uc | 5/0/5 | YES |
| 15 | 2186 | postal2__MoreGame__e151c5d370cf | ActorModifier | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ActorModifier.uc | 4/0/4 | YES |
| 16 | 2187 | postal2__MoreGame__e151c5d370cf | AnimatingFlag | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/AnimatingFlag.uc | 6/0/6 | YES | ref/v1407-kizoky/MoreGame/Classes/AnimatingFlag.uc | 6/0/6 | YES |
| 17 | 2188 | postal2__MoreGame__e151c5d370cf | ACTION_AIDisturbance | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ACTION_AIDisturbance.uc | 4/0/4 | YES | ref/v1407-kizoky/MoreGame/Classes/ACTION_AIDisturbance.uc | 4/0/4 | YES |
| 18 | 2189 | postal2__MoreGame__e151c5d370cf | ErrandGoalCompleteSuberrands | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ErrandGoalCompleteSuberrands.uc | 1/0/1 | YES |
| 19 | 2190 | postal2__MoreGame__e151c5d370cf | Strippers | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/Strippers.uc | 4/0/4 | YES |
| 20 | 2191 | postal2__MoreGame__e151c5d370cf | TriggeredPopupMsg | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/TriggeredPopupMsg.uc | 2/0/2 | YES |
| 21 | 2195 | postal2__MoreGame__e151c5d370cf | TriggeredBlockingVolume | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/TriggeredBlockingVolume.uc | 2/0/8 | YES |
| 22 | 2196 | postal2__MoreGame__e151c5d370cf | ErrandGoalGiveInventory | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ErrandGoalGiveInventory.uc | 2/0/2 | YES | ref/v1407-kizoky/MoreGame/Classes/ErrandGoalGiveInventory.uc | 2/0/2 | YES |
| 23 | 2197 | postal2__MoreGame__e151c5d370cf | ACTION_DisplayHudMsg | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ACTION_DisplayHudMsg.uc | 2/0/2 | YES | ref/v1407-kizoky/MoreGame/Classes/ACTION_DisplayHudMsg.uc | 2/0/2 | YES |
| 24 | 2198 | postal2__MoreGame__e151c5d370cf | ACTION_Errand | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ACTION_Errand.uc | 3/0/3 | YES | ref/v1407-kizoky/MoreGame/Classes/ACTION_Errand.uc | 4/0/4 | YES |
| 25 | 2199 | postal2__MoreGame__e151c5d370cf | ACTION_ChangeTag | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_ChangeTag.uc | 2/0/2 | YES |
| 26 | 2201 | postal2__MoreGame__e151c5d370cf | ACTION_StealPlayerInventory | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_StealPlayerInventory.uc | 3/1/3 | PARTIAL |
| 27 | 2202 | postal2__MoreGame__e151c5d370cf | ACTION_SuppressWeaponChangeSound | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_SuppressWeaponChangeSound.uc | 1/0/1 | YES |
| 28 | 2203 | postal2__MoreGame__e151c5d370cf | ACTION_SetSaveAllowed | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_SetSaveAllowed.uc | 1/0/1 | YES |
| 29 | 2204 | postal2__MoreGame__e151c5d370cf | ACTION_SetRagdollsAllowed | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_SetRagdollsAllowed.uc | 1/0/1 | YES |
| 30 | 2206 | postal2__MoreGame__e151c5d370cf | ACTION_SetPauseAllowed | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_SetPauseAllowed.uc | 1/0/1 | YES |
| 31 | 2208 | postal2__MoreGame__e151c5d370cf | ACTION_SetDynamicVariable | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_SetDynamicVariable.uc | 6/0/6 | YES |
| 32 | 2209 | postal2__MoreGame__e151c5d370cf | ErrandGoalUseUpInventory | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ErrandGoalUseUpInventory.uc | 2/0/2 | YES |
| 33 | 2211 | postal2__MoreGame__e151c5d370cf | ACTION_SetMood | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_SetMood.uc | 2/0/2 | YES |
| 34 | 2213 | postal2__MoreGame__e151c5d370cf | ACTION_IfPlayerWeaponState | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ACTION_IfPlayerWeaponState.uc | 1/0/1 | YES | ref/v1407-kizoky/MoreGame/Classes/ACTION_IfPlayerWeaponState.uc | 1/0/1 | YES |
| 35 | 2214 | postal2__MoreGame__e151c5d370cf | ACTION_VolumeTrigger | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_VolumeTrigger.uc | 1/0/1 | YES |
| 36 | 2216 | postal2__MoreGame__e151c5d370cf | ACTION_Notify | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ACTION_Notify.uc | 1/0/1 | YES | ref/v1407-kizoky/MoreGame/Classes/ACTION_Notify.uc | 1/0/1 | YES |
| 37 | 2217 | postal2__MoreGame__e151c5d370cf | ErrandGoalTag | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/ErrandGoalTag.uc | 1/0/1 | YES | ref/v1407-kizoky/MoreGame/Classes/ErrandGoalTag.uc | 1/0/1 | YES |
| 38 | 2218 | postal2__MoreGame__e151c5d370cf | ACTION_ResizeActor | KIZOKY_ONLY | — | — | — | ref/v1407-kizoky/MoreGame/Classes/ACTION_ResizeActor.uc | 3/0/3 | YES |
| 39 | 2219 | postal2__MoreGame__e151c5d370cf | LineOfSightHint | BOTH_TREES | ref/v1407-stp/MoreGame/Classes/LineOfSightHint.uc | 4/0/4 | YES | ref/v1407-kizoky/MoreGame/Classes/LineOfSightHint.uc | 4/0/4 | YES |
| 40 | 2234 | postal2__MultiBase__4f4f384732a1 | MpTeamInfo | BOTH_TREES | ref/v1407-stp/MultiBase/Classes/MpTeamInfo.uc | 14/0/14 | YES | ref/v1407-kizoky/MultiBase/Classes/MpTeamInfo.uc | 14/0/14 | YES |
| 41 | 2235 | postal2__MultiBase__4f4f384732a1 | SquadAI | BOTH_TREES | ref/v1407-stp/MultiBase/Classes/SquadAI.uc | 20/0/24 | YES | ref/v1407-kizoky/MultiBase/Classes/SquadAI.uc | 20/0/24 | YES |
| 42 | 2236 | postal2__MultiBase__4f4f384732a1 | GameObjective | BOTH_TREES | ref/v1407-stp/MultiBase/Classes/GameObjective.uc | 21/0/23 | YES | ref/v1407-kizoky/MultiBase/Classes/GameObjective.uc | 21/0/23 | YES |
| 43 | 2237 | postal2__MultiBase__4f4f384732a1 | GameObject | BOTH_TREES | ref/v1407-stp/MultiBase/Classes/GameObject.uc | 13/0/13 | YES | ref/v1407-kizoky/MultiBase/Classes/GameObject.uc | 13/0/13 | YES |
| 44 | 2238 | postal2__MultiBase__4f4f384732a1 | CTFFlag | BOTH_TREES | ref/v1407-stp/MultiBase/Classes/CTFFlag.uc | 8/0/8 | YES | ref/v1407-kizoky/MultiBase/Classes/CTFFlag.uc | 8/0/8 | YES |
| 45 | 2240 | postal2__MultiBase__4f4f384732a1 | DeathMatch | BOTH_TREES | ref/v1407-stp/MultiBase/Classes/DeathMatch.uc | 50/0/52 | YES | ref/v1407-kizoky/MultiBase/Classes/DeathMatch.uc | 50/0/52 | YES |
| 46 | 2241 | postal2__MultiBase__4f4f384732a1 | TeamGame | BOTH_TREES | ref/v1407-stp/MultiBase/Classes/TeamGame.uc | 13/0/13 | YES | ref/v1407-kizoky/MultiBase/Classes/TeamGame.uc | 13/0/13 | YES |
| 47 | 2242 | postal2__MultiBase__4f4f384732a1 | MpPawn | BOTH_TREES | ref/v1407-stp/MultiBase/Classes/MpPawn.uc | 8/0/8 | YES | ref/v1407-kizoky/MultiBase/Classes/MpPawn.uc | 8/0/8 | YES |
| 48 | 2243 | postal2__MultiBase__4f4f384732a1 | MpPlayer | BOTH_TREES | ref/v1407-stp/MultiBase/Classes/MpPlayer.uc | 13/0/13 | YES | ref/v1407-kizoky/MultiBase/Classes/MpPlayer.uc | 13/0/13 | YES |
| 49 | 2244 | postal2__MultiBase__4f4f384732a1 | MpScriptedSequence | BOTH_TREES | ref/v1407-stp/MultiBase/Classes/MpScriptedSequence.uc | 15/0/15 | YES | ref/v1407-kizoky/MultiBase/Classes/MpScriptedSequence.uc | 15/0/15 | YES |
| 50 | 2245 | postal2__MultiBase__4f4f384732a1 | AssaultPath | BOTH_TREES | ref/v1407-stp/MultiBase/Classes/AssaultPath.uc | 8/0/8 | YES | ref/v1407-kizoky/MultiBase/Classes/AssaultPath.uc | 8/0/8 | YES |

## 4. Recounted Tree Runs

| Metric | Value |
|---|---:|
| Identities | 50 |
| `BOTH_TREES` | 26 |
| `KIZOKY_ONLY` | 24 |
| `STP_ONLY` | 0 |
| `NEITHER_TREE` | 0 |
| STP source files | 26 |
| Kizoky source files | 50 |
| Total available source files | 76 |
| STP Parser V2.1 run records | 26 |
| Kizoky Parser V2.1 run records | 50 |
| Total Parser V2.1 run records | 76 |
| Classes with two runs | 26 |
| Classes with one run | 24 |
| Runs with zero parsed statements | 0 |
| Runs with at least one unparsed statement | 1 |

All 76 available source files have exactly one corresponding `362` run record. There are no missing runs and no extra runs:

- 26 STP files -> 26 STP run records.
- 50 Kizoky files -> 50 Kizoky run records.
- 76 source files -> 76 run records.

The only partial file is `ACTION_StealPlayerInventory` (2201), Kizoky: `3/1/3` (three parsed statements and one unparsed inline array-of-struct declaration).

## 5. Why the Reported 39/37 Differs

The sealed Batch 15 artifacts report **26 STP + 50 Kizoky = 76**, not 39/37:

| Record | STP runs | Kizoky runs | Total | Text |
|---|---:|---:|---:|---|
| `362_batch15_parser_v2_1_evidence.csv` | 26 | 50 | 76 | one row per class/tree |
| `374_batch15_statistical_definitions.md` | 26 | 50 | 76 | "Tree runs | 76 (26 STP + 50 Kizoky)" |
| `375_batch15_closure_report.md` | 26 | 50 | 76 | "Tree runs | 76 (26 STP + 50 Kizoky)" |
| `360_batch15_frozen_input_manifest.sha256` | 26 | 50 | 76 | source-file entries |

The 39/37 split does not occur in any sealed Batch 15 artifact as a tree-run count. The only `39` in the closure report is the MoreGame package count (`Packages: MoreGame 39, MultiBase 11`), which is unrelated to parser runs. No sealed artifact reports 37 Kizoky runs.

The 39/37 figures appear only in the post-completion narrative summary, outside the sealed artifacts. That narrative misstated the per-tree breakdown while retaining the correct total of 76. The correct breakdown is the one derivable from `359`/`361`/`362` and already recorded in `374`/`375`: **26 STP + 50 Kizoky**.

## 6. Evidence-Count Separation (463, 532, etc.)

The parser evidence counts are not file-run counts:

| Count | Meaning | Batch | Source |
|---:|---|---|---|
| 76 | Parser V2.1 file runs (26 STP + 50 Kizoky) | 15 | `362`, `360` |
| 533 | Statement evidence rows (225 STP + 308 Kizoky) | 15 | `363`, `364` |
| 532 | `PARSED` statements | 15 | `362`, `363` |
| 1 | `UNPARSED` statement | 15 | `362`, `363` |
| 554 | Expanded member-name instances | 15 | `362` |
| 463 | Statement evidence rows | **13** | `330`, `331`, `333` |

`463` is Batch 13's statement-row count, not a Batch 15 file-run count and not a Batch 15 parser-run count. Batch 15's statement-row count is `533` (`532 PARSED + 1 UNPARSED`); the file-run count remains `76`.

## 7. Preservation and Hash Verification

The following records were verified after the audit reconstruction. Artifacts `359`–`380` remain byte-identical to their sealed state; `381` is outside the scope of `380` by design.

| Item | SHA-256 | Verification |
|---|---|---|
| `380_batch15_canonical_manifest.sha256` | `ad586d8acb6612bb4aeda6a0343d061361dd9fa39c0d8dacf942f24eb93f2760` | 21/21 entries valid |
| `379_batch15_complete_artifact_inventory.csv` | `1f76a0fd3fb6adfafba4d79aff41f05368bbc545530fb7dd7d04e696deee605a` | 21/21 rows valid |
| `358_batch14_canonical_manifest.sha256` | `3c2538eb4e0547516776fcd9bda38ff3b367ce72d102a2d2086193735e9ff098` | 21/21 entries valid |
| `351_batch14_post_remaining_class_manifest.csv` | `8de86b649e02685cd9df866a72a1771af24bda3d280da4a46f8bd42c66343bc1` | unchanged |
| `373_batch15_post_remaining_class_manifest.csv` | `c0fd7c473a9cef7e69ecca177b618285c93ae240a7e14f63639a8e9c404ff9af` | unchanged |
| `database/postal2_reverse.sqlite3` | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | unchanged |
| `game/POSTAL 2/System/postal2-bin` | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | unchanged |
| `parser_v2/12_pilot_var_parser_v2_1.py` | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` | unchanged |

The new addendum's SHA-256 is computed after writing and reported in the completion message; embedding it in this file would change the value being recorded.

## 8. Final Decision

**`REPORTING_COUNT_ERROR`**

Evidence:

1. `361` contains exactly 26 non-empty STP paths and 50 non-empty Kizoky paths.
2. `362` contains exactly 26 STP run records and 50 Kizoky run records, one per available source file.
3. `360` contains exactly 26 STP source entries and 50 Kizoky source entries.
4. The 26 `BOTH_TREES` + 24 `KIZOKY_ONLY` composition mathematically requires 26 STP and 50 Kizoky runs.
5. Sealed reports `374` and `375` both state `76 (26 STP + 50 Kizoky)`.
6. No sealed artifact contains a 39 STP / 37 Kizoky run breakdown; the 39/37 values occur only in the post-completion narrative.

The source mapping and parser run coverage are complete and internally consistent. The discrepancy is a reporting count error in the narrative summary, not a source-resolution mapping error, parser coverage error, or a legitimate counting-method difference.
