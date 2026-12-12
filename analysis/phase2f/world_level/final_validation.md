# Phase 2F-2 — Final Validation

Generated at end of phase. Every check below was executed against the artifacts on disk;
results are transcribed from the run output, not asserted.

**Result: 15 / 15 checks PASS. 0 failures.**

---

## Deliverable inventory

26 numbered artifacts plus 8 Mermaid diagrams in `analysis/phase2f/world_level/`.

| Artifact | Rows | Status |
|---|---|---|
| `00_preflight_evidence_quality.json` | 6 checks | OK |
| `01_world_level_class_inventory.csv` | 391 | OK |
| `02_map_level_catalog.csv` | 109 | OK |
| `03_travel_function_inventory.csv` | 365 | OK |
| `04_destination_catalog.csv` | 222 | OK |
| `05_trigger_class_catalog.csv` | 52 | OK |
| `06_trigger_event_matrix.csv` | 61 | OK |
| `07_navigation_class_catalog.csv` | 105 | OK |
| `08_level_transition_matrix.csv` | 183 | OK |
| `09_cross_level_state_transfer.csv` | 4 | OK |
| `09b_travel_state_writers.csv` | 12 | OK |
| `10_url_construction_evidence.csv` | 42 | OK |
| `11_day_errand_integration.csv` | 32 | OK, superseded by 21/22 for caller semantics |
| `12_navigation_graph.csv` | 104 | OK |
| `13_travel_call_edges.csv` | 76 | OK |
| `14_cross_version_class_comparison.csv` | 391 | OK |
| `15_world_domain_statistics.json` | 25 keys | OK |
| `16_confidence_ledger.csv` | 15 | OK |
| `17_unresolved_items.csv` | 5479 | OK |
| `18_validation_checks.csv` | 11 | OK, 11/11 PASS |
| `18b_destination_unresolved.csv` | 0 | OK, empty by design |
| `19_gameinfo_url_defaults.csv` | 20 | OK |
| `20_daybase_version_field_comparison.csv` | 18 | OK |
| `21_sendplayer_to_callers.csv` | 30 | OK |
| `22_errand_confirmed_travel.csv` | 8 | OK |
| `20_world_level_final_report.md` | 19 sections | OK |
| `diagrams/*.mmd` | 8 | OK |

## Check results

| # | Check | Result | Evidence |
|---|---|---|---|
| 1 | All expected deliverables exist | PASS | 26 numbered artifacts |
| 2 | D15 and D20 statistics agree | PASS | 7 figures verified in both directions |
| 3 | DayBase comparison cites actual class evidence | PASS | 3 URL fields `Str`, object-table evidenced, `NOT_EXTRACTED` |
| 4 | SendPlayerTo callers not all mislabeled as errand | PASS | 21 = 30 `SEND_PLAYER_TO_CALLER`; 22 = 8 `ERRAND_CONFIRMED_TRAVEL` |
| 5 | Errand-confirmed travel has direct evidence | PASS | all 8 rows carry errand tokens from their bodies |
| 6 | No original caller silently discarded | PASS | all 30 original callers present in 21 |
| 7 | All five required D16 claims present | PASS | 15 claims total, 5/5 required |
| 8 | D19 architecture and D20 agree | PASS | `GameSinglePlayer → suburbs-3` in both |
| 9 | All referenced Mermaid diagrams exist | PASS | 8 present, 8 referenced |
| 10 | All cited evidence files exist | PASS | 19 cited files verified |
| 11 | No artifact silently overwritten | PASS | 33 artifacts hashed, 0 changed since audit |
| 12 | Game package hashes unchanged | PASS | 41 `.u` files in `System/` verify against `.work/input_system_u.md5`; all mtimes 2023-12-26 |
| 13 | Phase 2D database unchanged | PASS | sqlite3 md5 matches pre-phase |
| 14 | D18 internal checks pass | PASS | 11/11 |
| 15 | Phase 2E artifacts intact | PASS | 35 files in `phase2e/weapons_combat` |

## Preserved findings

| Finding | Source artifact | Confidence |
|---|---|---|
| `GameSinglePlayer → suburbs-3` (retail single-player first day) | `19_gameinfo_url_defaults.csv` | CONFIRMED |
| `custest.fuk` absent from inspected retail `Maps` | `02_map_level_catalog.csv`, `19` | UNKNOWN (target) |
| `Suburbs-demo.fuk` absent from inspected retail `Maps` | `02_map_level_catalog.csv`, `19` | UNKNOWN (target) |
| `AWGameSP.StartNextDayURL` → absent target | `19_gameinfo_url_defaults.csv` | UNKNOWN (target) |
| v5100 `DayBase` declares `StartDayURL`/`FinishedDayURL`/`JailURL` as `Str` | `20_daybase_version_field_comparison.csv` | CONFIRMED |
| Those 3 fields missing from Phase 2D extraction | `20_daybase_version_field_comparison.csv` | CONFIRMED (gap) |
| 222 stored Telepad URLs, all cross-level, all resolve | `04_destination_catalog.csv` | CONFIRMED |

## Corrections applied during finalization

1. **`11_day_errand_integration.csv` mislabeled callers.** Its `ERRAND_TO_TRAVEL_CALL`
   category was produced by matching the token `SendPlayerTo(`, which finds every caller
   rather than errand-related ones. The complete 30-caller inventory is preserved in
   `21_sendplayer_to_callers.csv` as `SEND_PLAYER_TO_CALLER`; the 8 with direct errand
   evidence are separated into `22_errand_confirmed_travel.csv`. No row was discarded and
   the original artifact remains on disk.

2. **The DayBase cross-version conclusion was inverted.** Earlier inference held that
   `StartDayURL`/`FinishedDayURL`/`JailURL` were kizoky-only. They are declared on v5100
   `DayBase` and were missing from the Phase 2D property extraction. Evidence: the shipped
   package object table lists `StrProperty'Postal2Game.DayBase.StartDayURL'` (and the other
   two). Neither `obj get` nor the decompiled header could have settled this — `obj get`
   reports only explicitly-serialised defaults, and `DayBase.uc` is a stub with no `var`
   declarations. Classification: `NOT_EXTRACTED`, not `VERIFIED_REMOVED`.

3. **`15_world_domain_statistics.json` and `18_validation_checks.csv` were stale.** Both
   predated the map-catalog schema change (`code_reference_count` → `strong_reference_count`
   / `weak_mention_count`) and the `gameinfo` statistics. Regenerated. The `diagram_count`
   check was also looking in the wrong directory and reporting a false FAIL; fixed.

## Deliberately not claimed

- That any map is reachable merely because its name appears in code.
- That `custest.fuk` or `Suburbs-demo.fuk` never existed in any distribution.
- That intra-level teleport is impossible (no same-level URL observed, but the negative is
  not proven — classified CORROBORATED).
- That cross-version behaviour is unchanged (`VERIFIED_CHANGED = 0` reflects a
  presence/signature comparison, not a source diff).
- That the call graph is complete (`function_calls` is empty; `__NFUN_*` unresolved).

## Read-only guarantees

| Input | Guarantee |
|---|---|
| `database/postal2_reverse.sqlite3` | `mode=ro`; write probe rejected; md5 `e45ab61…` verified via `.work/input_db_only.md5` |
| `game/POSTAL 2/System/*.u` | read via UELib only; 41 files verified via `.work/input_system_u.md5` |
| `game/POSTAL 2/Maps/*.fuk` | read via UELib only; 109 files verified via `.work/input_maps_fuk.md5` |
| `ref/v1407-stp/`, `ref/v1407-kizoky/` | read only |
| `analysis/phase2e/*` | untouched; 35 files in `weapons_combat`, 23 in `npc_ai` |

Note on hashing method: an earlier aggregate digest of `System/*.u` could not be reproduced
because its derivation was never recorded (a raw `cat` digest does not match it). It has been
replaced by per-file manifests, which are verifiable with `md5sum -c`. No `.u` file has an
mtime later than the 2023-12-26 install, so nothing was rewritten during this phase.

No Phase 3 work was started.
