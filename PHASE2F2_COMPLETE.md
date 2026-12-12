# PHASE 2F-2 COMPLETE — World, Map, Level, Travel and Trigger Systems

**Status:** COMPLETE — validation passed 15/15, 0 failures.
**Scope:** evidence-based reverse engineering of POSTAL 2 v5100. No implementation, no game
modification, no database modification, no Phase 3.
**Output:** `analysis/phase2f/world_level/` — 26 numbered artifacts, 8 Mermaid diagrams,
final report and validation.

---

## What was established

| Finding | Confidence | Artifact |
|---|---|---|
| Level travel is declarative: destinations are stored strings, not computed | CONFIRMED | `04_destination_catalog.csv` |
| 222 Telepad actors across 72 maps store a literal `Map#Tag?peer` URL | CONFIRMED | `04_destination_catalog.csv` |
| All 222 resolve to a present map file; 0 intra-level destinations | CONFIRMED / CORROBORATED | `04`, `08` |
| Retail single-player starts at `suburbs-3` | CONFIRMED | `19_gameinfo_url_defaults.csv` |
| Arrival `#Tag` is resolved by `FindPlayerStart` against Teleporter tags | CONFIRMED | `03`, `07` |
| `Linkpad` is passive by design; its `Touch` is a documented stub | CONFIRMED | `04`, `07` |
| Cross-level state survives via `var travel` on `TravelInv` inventory | CONFIRMED (mechanism) | `09_cross_level_state_transfer.csv` |
| `GameState` itself travels as an inventory item | CONFIRMED | `09b_travel_state_writers.csv` |
| Triggers and navigation are separate from travel; a map marker is not a destination | CONFIRMED | `07`, `12` |
| Errand completion can trigger travel via a per-goal URL | CONFIRMED | `22_errand_confirmed_travel.csv` |
| v5100 `DayBase` declares `StartDayURL`/`FinishedDayURL`/`JailURL` as `Str` | CONFIRMED | `20_daybase_version_field_comparison.csv` |
| 6 `DayBase` properties, incl. those 3, missing from the Phase 2D extraction | CONFIRMED (gap) | `20_daybase_version_field_comparison.csv` |

## Corrections made during finalization

1. **DayBase cross-version conclusion inverted.** The fields are present in v5100 and were
   missing from the extraction. Classified `NOT_EXTRACTED`, not `VERIFIED_REMOVED`. The
   decompiled header is a stub and `obj get` reports only serialised defaults, so neither
   could have answered the question; the shipped package object table was used instead.
2. **`SendPlayerTo` caller labeling fixed.** All 30 callers are preserved as
   `SEND_PLAYER_TO_CALLER` (`21`); the 8 with direct errand evidence are separated as
   `ERRAND_CONFIRMED_TRAVEL` (`22`). Nothing discarded.
3. **Stale artifacts regenerated.** `15` and `18` predated the map-catalog schema change;
   the `diagram_count` check was looking in the wrong directory.

## Preserved as-is

- `GameSinglePlayer → suburbs-3` (retail single-player first day).
- `custest.fuk` and `Suburbs-demo.fuk` absent from the inspected retail `Maps` directory.
- `AWGameSP.StartNextDayURL` points at a target absent from that directory.
- No claim is made that those maps never existed in any distribution.

## Deliberately left UNKNOWN

- General level reachability (a map name in code is not proof).
- Call-graph completeness (`function_calls` empty; `__NFUN_*` unresolved).
- Whether intra-level teleport is truly impossible (0 observed, not proven).
- Which `DayBase` record is active on which day (per-day values not extracted).

## Read-only verification

| Input | Guarantee |
|---|---|
| `database/postal2_reverse.sqlite3` | `mode=ro`; write probe rejected; md5 unchanged |
| `game/POSTAL 2/System/*.u` | read via UELib; 41 files verified via `.work/input_system_u.md5` |
| `game/POSTAL 2/Maps/*.fuk` | read via UELib; 109 files verified via `.work/input_maps_fuk.md5` |
| `ref/v1407-stp/`, `ref/v1407-kizoky/` | read only |
| `analysis/phase2e/*` | untouched (35 + 23 files) |

## Reproduce

```bash
python3 tools/phase2f/extract_map_travel.py          # 109 maps -> .work cache
python3 tools/phase2f/extract_gameinfo_defaults.py   # shipped .u -> .work cache
python3 tools/phase2f/compare_daybase_fields.py      # -> 20_daybase_*
python3 tools/phase2f/run_world_level.py             # D01-D19 + diagrams + preflight
```

The final report (`20_world_level_final_report.md`) is hand-maintained Markdown, not
generated, so a long generator cannot truncate it. Its figures are verified against the
artifacts by `final_validation.md`; re-run those checks after any analysis change.

## Verification

`analysis/phase2f/world_level/final_validation.md` — 15/15 checks PASS.

**Phase 2F-2 is complete. No Phase 3 work has been started.**
