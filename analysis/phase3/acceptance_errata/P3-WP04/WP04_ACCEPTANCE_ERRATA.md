# P3-WP04 Targeted Acceptance Errata

**Final status:** `ERRATA_COMPLETE_WITH_UNRESOLVED_EVIDENCE`
**Mode:** Static, read-only source examination; additive deliverables only in `analysis/phase3/acceptance_errata/P3-WP04/`.
**Non-upgrade rule honored:** this errata does **not** equal WP04 acceptance. The independent audit's historical verdicts are preserved; WP04 overall acceptance remains **PARTIAL** (see §7). Runtime items remain `NOT_VERIFIABLE`/`PARTIAL` and were not upgraded.

## 1. Authorization and boundaries honored

Performed: read-only inspection of WP04/WP03/audit directories, ELF/disassembly/script sources; additive writes only in the errata directory; recounts and locator checks. Not performed: any modification to WP03/WP04/WP01/WP02/Phase 2 artifacts, database/game-resource/ELF modification, `.usa` access, game execution/runtime/network testing, full CFG reconstruction, re-execution of WP04 as a new work package. Items requiring unauthorized operations are recorded `NOT_VERIFIABLE` and stopped.

## 2. Protected baselines (before = after)

| Input | Expected | Observed | Match |
|---|---|---|---|
| Database `database/postal2_reverse.sqlite3` | `a2180db5…a55bb3` | same | YES |
| ELF `game/POSTAL 2/System/postal2-bin` | `324c3916…94bb29` | same | YES |
| Parser V2.1 `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py` | `4246ec91…f52aa60` | same | YES |

Directory snapshots (independent recount, not historical claims): **WP03 = 31 files** (incl. `P3_WP03_SHA256_MANIFEST.sha256`), **WP04 = 23 files** (5 protected preflight + 17 deliverables + manifest), **independent audit = 15 files** (14 content + manifest). Full per-file SHA-256 snapshot was taken before errata work and repeated after; **zero mismatches** in all three directories and all three baselines (EV02/EV03). Where historical reports state different counts, both values are recorded side-by-side in `02_WP03_TRACE_COUNT_RECONCILIATION.csv` and §4 below; no historical record was overwritten.

## 3. Item A — TriggersArr source reconciliation (`01_…csv`, 10 claims)

Re-read in full: `decompiled_functions/Postal2Game/GameState/RemovePersistanceForNewDay.uc` (27 lines, SHA-256 `c1117be9…6399`). Lines 13–16 clear `GottenPickups`, `PawnsArr`, `DoorsArr`, `WindowsArr`; line 16 is `WindowsArr.Remove(0, WindowsArr.Length)`. Whole-file search: **`TriggersArr` occurrences = 0**.

Conclusions kept strictly separate:

- `CLEAR_CONFIRMED` — **rejected for this function**: no direct evidence of any `TriggersArr` clear exists in it. Every historical “explicitly cleared at line 16” statement (appended traces TR-WP03-042/C044 and TR-WP03-045/C047; all three preflight addenda; RECONCILIATION_COMPLETE checks) is therefore **false as stated** (`NO_CLEAR_IN_THIS_FUNCTION`).
- `NO_CLEAR_IN_THIS_FUNCTION` — **governs**: original WP03 body statements (TR-WP03-019, report lines 235/275 no-clear half, OC-12/OC-13, FL-05), WP04's verified-body treatment (TR-WP04-020), and the audit (AUD-BASE01) are correct on this point.
- `RETENTION_UNPROVEN` — the original WP03 inference “therefore survives a new-day wipe” is **not** upgraded: `PreLevelChange` packaging is behind the unresolved `__NFUN_129__` gate (UR-WP04-01) and `PostLevelChange` wipes/restores in a specific order, so system-wide retention across a given travel remains unproven either way.

Protected preflight files were not edited; a preflight erratum remains a separate authorization (UR-WP04-09 stands).

## 4. Item B — WP03 trace-count reconciliation (`02_…csv`, 9 metrics)

Source: `…/P3-WP03-…/20_EVIDENCE_TRACEABILITY.csv`. Header excluded; 47 data rows; no blank records.

| Metric | Historical | Measured (governing) | Status |
|---|---|---|---|
| Data rows | 43 implied → 45 | **47** | measured |
| Unique trace identifiers | 45 | **44** (TR-WP03-040 absent; 042/043/044 duplicated ×2) | `NOT_REPRODUCIBLE` |
| Evidence groups (`unique_evidence_group`, distinct non-empty) | 30 | **34** | `NOT_REPRODUCIBLE` |
| Unique claim IDs | — | 47 (C001..C047) | measured |
| Max trace numeric suffix | 45 | 45 | endpoint only |

The 45/30 pair is **not reproducible under any documented counting rule**: 45 is the maximum suffix/range endpoint, not a distinct-ID count (44 actual, because 040 is absent). For 30, two undocumented candidate filters coincidentally yield 30 (first-41-row prefix; excluding 3 integrity groups + `UE-HELPERS`), but neither rule appears in WP03/preflight sources, so per authorization neither was adopted to force the historical number. Measured **47 / 44 / 34** govern henceforth; historical values remain preserved in the original reports. Duplicated trace IDs require `(trace_id, claim_id)` pairs for identity (C040–C042 vs C044–C046 collisions).

## 5. Item C — Tick travel branch matrix (`03_…csv`, TB-01..TB-08)

`UGameEngine::Tick` at `0x81dd270`. No full CFG was built; only the WP04-involved travel region was branch-checked. Supplementary model:

```
Viewports[0] staged URL
 ├─ TB-01 ?RESTART compare (0x81dd579/580)
 │    └─ equal -> TB-02 restart prep (0x81dde98) -> join TB-04 at 0x81dd594
 ├─ TB-03 +0x128 != 0 (0x81dd586/58e) -> 0x81ddda8 items/pending handling (PARTIAL)
 └─ TB-03 zero -> TB-04 FURL(staged string,type) -> Browse vcall +0xd8 (0x81dd631)
        -> destroy FURL, clear TravelURL (0x81dd652)
Pre-staged routing TB-05 (Num/empty-compare, PARTIAL) -> pending entry TB-06 (0x81dd720)
Pending gate TB-07: Success!=0 AND FilesNeeded==0 AND SentJoin==0
 └─ TB-08 LoadMap vcall +0xdc at 0x81ddc52 (only on all-pass fallthrough)
```

**Effect on the WP04 model:** WP04's single “Tick consumes staging → gate → LoadMap” arrow is superseded. Staged requests are consumed via **Browse** (zero-items) or the items branch, while `LoadMap` is reached only through the separate pending-level sub-path. “Branch may reach a call” is never read as “runtime executed it.” Offsets are cited with DWARF field identities where recoverable; uninterpreted downstream semantics (TB-02 map fields, TB-03 destination, TB-05 alternate entries) are recorded as unresolved instead of being named by guess.

## 6. Item D — Acceptance disposition (summary; `04_…csv`, 18 items)

PASS: source preservation, artifact structure, native entry, LoadMap callsite, SetClientTravel enumeration, static SpawnPlayActor ordering, Level selection, graph endpoints. PARTIAL: Tick branch coverage (expanded by this errata, downstream still partial), PostTravel dispatch interpretation (located-search only), day-state ordering (joint firing unknown), trace-count headline **FAIL**, TriggersArr historical statement **FAIL**, research completeness. NOT_VERIFIABLE (explicitly **not upgraded** despite confirmed static chains): PostLoadGame/PostTravel runtime order, remote ClientTravel RPC delivery, runtime LoadMap success, Mermaid rendering.
Two dispositions use `FAIL` against the *historical claims* (D13 counts, D14 TriggersArr); the corrected governing statements installed by this errata are the measured `47/44/34` counts and `NO_CLEAR_IN_THIS_FUNCTION` + `RETENTION_UNPROVEN`. Overall WP04 acceptance is unchanged: **PARTIAL**.

## 7. Unresolved items carried forward

UR-WP04-01 (`__NFUN_129__` polarity), UR-WP04-02 (DudePlayer compound predicate), UR-WP04-03 (PostLoadGame/PostTravel runtime order), UR-WP04-04 (remote RPC delivery), UR-WP04-05 (runtime success), UR-WP04-06 (PendingLevel construction/native transfer), UR-WP04-07 (LoadMap guard naming), UR-WP04-08 (IncrementDay joint firing), UR-WP04-09 (preflight erratum authorization), UR-WP04-10 (enum-literal equivalence), UR-WP04-11 (helper-token mapping; Tick downstream semantics TB-02/TB-03/TB-05), UR-WP04-12 (object identity), UR-WP04-13 (accepted-list membership), plus PRI/GRI continuity and Mermaid rendering (audit NOT_VERIFIABLE items).

## 8. Validation (`05_ERRATA_VALIDATION.csv`, 16 checks)

Executed independently (not copied from WP04 totals): **PASS 15, FAIL 0, NOT_VERIFIABLE 1** (inherited Mermaid rendering). Checks cover authorized-files-only directory contents, before/after SHA-256 equality for WP03/WP04/audit + DB/ELF/Parser, whole-file TriggersArr basis, reproducible counting rules, per-row Tick disassembly locators, 18-item disposition coverage, legal status enums, header/width consistency, ID uniqueness, manifest correctness and self-exclusion, and absence of unauthorized modification or runtime/save access. File existence alone was never scored as correctness.

## 9. Deliverables and final status

7 files in `analysis/phase3/acceptance_errata/P3-WP04/`: this report, `01`–`05` CSVs, and `MANIFEST.sha256` (6 entries, excludes itself; no auxiliary files were necessary). Original WP03/WP04/audit directories and DB/ELF/Parser baselines are byte-identical before and after (zero mismatches).

**Final status: `ERRATA_COMPLETE_WITH_UNRESOLVED_EVIDENCE`.** WP04's independent acceptance remains **PARTIAL**; this errata corrects the record (TriggersArr, WP03 counts, Tick branches) without upgrading any runtime or delivery claim.
