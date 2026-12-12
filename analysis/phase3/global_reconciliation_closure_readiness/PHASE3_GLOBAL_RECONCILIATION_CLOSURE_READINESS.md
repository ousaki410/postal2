# Phase 3 Global Reconciliation & Closure Readiness Audit

**Project:** POSTAL 2 v5100 static reverse-engineering baseline
**Audit date:** 2026-12-10
**Mode:** Static, read-only, additive-only
**Authorized output:** `analysis/phase3/global_reconciliation_closure_readiness/`
**Final classification:** `READY_FOR_ADMINISTRATIVE_CLOSURE_WITH_UNRESOLVED_EVIDENCE`

---

## 1. Executive Summary

This audit reconciled the complete Phase 3 record across Phase 3.0 planning, work packages WP01–WP04, the Phase 3.2 closure errata, the WP04 targeted acceptance errata, the WP04 supplemental audit, the WP04 scope correction, the micro independent acceptance, and the existing verification register. It did not re-execute any work package, modify any historical artifact, or perform any runtime, save-file, database, binary, parser, or game-resource operation.

**Headline results**

| Dimension | Result |
|---|---|
| Audited packages | 14 |
| Observed files | 160 = 148 content + 12 package manifests |
| Manifest entries | 140 |
| Manifest entries verified | 138 (98.6%) |
| Manifest failures | 2, both WP03 stale entries (`WP03-STALE-01/02`) |
| Manifest missing / unlisted / duplicate entries | 0 / 0 / 0 |
| Protected baselines | 4/4 match; 14/14 directory snapshots before = after |
| WP01 / WP02 / WP03 status | `CLOSED_WITH_UNRESOLVED_EVIDENCE` (all three) |
| WP04 status | `PARTIAL` (report's `CLOSED_WITH_UNRESOLVED_EVIDENCE` does not govern) |
| WP04 errata / scope correction | `ERRATA_COMPLETE_WITH_UNRESOLVED_EVIDENCE` / `SCOPE_CORRECTION_COMPLETE_WITH_UNRESOLVED_EVIDENCE` |
| Supplemental audit / micro audit | `PARTIAL` / `PASS` (micro PASS is scoped only) |
| Core evidence accounting | 97 raw rows / 97 unique IDs (WP01+WP02) |
| Work-package trace layer | 174 raw rows / 171 unique IDs (WP01 47, WP02 50, WP03 47/44, WP04 30) |
| Core validation accounting | 77 recorded checks / 77 unique IDs / 77 PASS |
| Layered validation rows | 307: 284 PASS, 17 `NOT_VERIFIABLE`, 6 historical `FAIL` |
| Global unresolved register | 89 entries: F1 13, F2 18, F3 7, F4 26, F5 20, F6 5 |
| Phase 2 claim mapping | 6 `MAPPED`, 5 `PARTIALLY_MAPPED`, 49 `UNMAPPED_ID_COLLISION`, 15 `UNMAPPED_NO_REGISTER_ROW`; 20 absent IDs; 0 exact text matches |
| Runtime outcomes verified | 0 |
| Closure gates | 4 `PASS`, 5 `PASS_WITH_EXCEPTIONS`, 1 `PARTIAL`, 0 `FAIL`, 0 `BLOCKED` |
| New mechanism FAILs introduced by this audit | 0 |

**Research completeness verdict:** `STRUCTURALLY_COMPLETE_WITH_PARTIAL_SEMANTIC_TRACEABILITY`. Artifact presence, protected baselines, status preservation and core evidence-ID accounting are complete. Semantic closure is intentionally partial: 59 work-package unresolved items, 89 global unresolved entries, no runtime outcomes, and a Phase 2 claim crosswalk that is only 6 fully plus 5 partially mapped out of 75.

**Why this classification:** There is no closure-blocking artifact, baseline, or authorization failure. WP01, WP02 and WP03 are closed with unresolved evidence; WP04 remains `PARTIAL` with its runtime and scope remainders explicitly registered. The two WP03 manifest failures are historical, documented, and cannot be repaired without editing a protected manifest. The only partial gate is cross-phase semantic traceability, which is a documented limitation rather than a missing deliverable. The record is therefore ready for administrative closure *with* unresolved evidence, not for a claim of technical completeness.

---

## 2. Authorization, Scope and Method

### 2.1 Authorization honored

This audit was authorized to perform reconciliation and closure-readiness assessment only. It read existing reports, CSVs, source files, disassembly, and read-only hash/locator data. It wrote only inside the new output directory.

Not performed:

- No modification, deletion, rename or re-hashing of any historical file or manifest.
- No database, WAL, SHM, ELF, Parser V2.1, disassembly or game-resource modification.
- No `.usa` file read, creation or modification.
- No game launch, runtime test, gameplay experiment or network test.
- No full CFG reconstruction.
- No re-execution of WP01–WP04 as new work packages.
- No authorization or creation of WP05 / Phase 3.3 work.

### 2.2 Evidence basis

The audit used the existing record as evidence, not as authority:

- Phase 3.0 planning: 9 files, 8-entry manifest, 22 planning questions.
- WP01: 11 files, 47 evidence rows, 12 unresolved items.
- WP02: 11 files, 50 evidence rows, 10 unresolved items.
- WP03: 31 files, 47 raw trace rows / 44 unique trace IDs / 34 groups, 24 unresolved items.
- WP04: 23 files, 30 evidence rows, 13 unresolved items, 18 acceptance items.
- Closure errata: 11 files, 97-row evidence accounting, 77-check validation accounting, 75-claim Phase 2 mapping, ride_23, SaveGame and native-lifecycle layers.
- WP04 errata / supplemental / scope correction / micro audit: 7 / 8 / 8 / 9 files.
- Existing verification register: 7 files, 55 Phase 2 claim rows, 24 master rows, 32 remaining-unresolved rows.

### 2.3 Counting rules

1. **Layers are not additive.** The 97-row closure-errata evidence layer covers WP01+WP02. The 174-row work-package trace layer covers WP01–WP04. They overlap WP01/WP02 and must never be summed.
2. **Raw rows, unique IDs, evidence groups and source artifacts are different units.** WP03 is reported as 47/44/34 precisely because the historical report mixed these units.
3. **Manifest verification is structural, not semantic proof.** A passing manifest entry means the file bytes match; it does not validate the file's conclusions.
4. **Historical FAILs remain FAILs.** A corrected current statement does not retroactively turn a historical FAIL into PASS.
5. **Report status is not acceptance authority.** WP04's report says `CLOSED_WITH_UNRESOLVED_EVIDENCE`; the independent/errata chain leaves it `PARTIAL`.

---

## 3. Protected Baseline Integrity

### 3.1 Required baselines

| Check | Artifact | Expected SHA-256 | Observed | Status |
|---|---|---|---|---|
| BL-01 | `database/postal2_reverse.sqlite3` | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | matches | PASS |
| BL-02 | `game/POSTAL 2/System/postal2-bin` | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | matches | PASS |
| BL-03 | Parser V2.1 `12_pilot_var_parser_v2_1.py` | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` | matches | PASS |
| BL-04 | `/tmp/opencode/postal2_disasm.txt` | `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151` | matches | PASS |

The database WAL is 0 bytes; the SHM companion is present at 32,768 bytes and is not itself a research baseline. The database file hash match shows no committed database change.

### 3.2 Directory drift

All 14 audited packages were snapshotted before this audit and re-hashed at generation time. Every package has identical before/after file sets and per-file hashes: 0 added, 0 removed, 0 changed. Aggregate directory hashes are recorded in `09_PROTECTED_BASELINE_AUDIT.csv` (`DIR-01`–`DIR-14`).

| Package | Files before | Files after | Drift |
|---|---:|---:|---|
| Planning | 9 | 9 | none |
| Verification register | 7 | 7 | none |
| WP01 | 11 | 11 | none |
| WP02 | 11 | 11 | none |
| WP03 | 31 | 31 | none |
| WP04 | 23 | 23 | none |
| Closure errata | 11 | 11 | none |
| Closure audit | 9 | 9 | none |
| Global integrity | 1 | 1 | none |
| WP04 errata | 7 | 7 | none |
| WP04 scope correction | 8 | 8 | none |
| WP04 original audit | 15 | 15 | none |
| WP04 supplemental audit | 8 | 8 | none |
| WP04 micro audit | 9 | 9 | none |

No `.usa` file was found and no POSTAL 2 process was running.

---

## 4. Inventory and Manifest Audit

### 4.1 Package inventory

| Package | Observed files | Manifest entries | Verified | Failed | Historical status | Current effective status |
|---|---:|---:|---:|---:|---|---|
| Planning | 9 | 8 | 8 | 0 | PASS | PASS |
| Verification register | 7 | none | — | — | NONCONFORMANT (reporting) | Superseded by closure errata |
| WP01 | 11 | 10 | 10 | 0 | CLOSED_WITH_UNRESOLVED_EVIDENCE | CLOSED_WITH_UNRESOLVED_EVIDENCE |
| WP02 | 11 | 10 | 10 | 0 | CLOSED_WITH_UNRESOLVED_EVIDENCE | CLOSED_WITH_UNRESOLVED_EVIDENCE |
| WP03 | 31 | 30 | 28 | 2 | CLOSED_WITH_UNRESOLVED_EVIDENCE | CLOSED_WITH_UNRESOLVED_EVIDENCE |
| WP04 | 23 | 22 | 22 | 0 | Report: CLOSED_WITH_UNRESOLVED_EVIDENCE | **PARTIAL** |
| Closure errata | 11 | 10 | 10 | 0 | ERRATA_COMPLETE_WITH_UNRESOLVED_EVIDENCE | same |
| Closure audit | 9 | 8 | 8 | 0 | NONCONFORMANT (reporting) | Evidence consumed |
| Global integrity | 1 | none | — | — | 9/9 PASS (narrow) | PASS (narrow) |
| WP04 errata | 7 | 6 | 6 | 0 | ERRATA_COMPLETE_WITH_UNRESOLVED_EVIDENCE | same |
| WP04 original audit | 15 | 14 | 14 | 0 | PARTIAL | PARTIAL |
| WP04 supplemental | 8 | 7 | 7 | 0 | PARTIAL | PARTIAL |
| WP04 scope correction | 8 | 7 | 7 | 0 | SCOPE_CORRECTION_COMPLETE_WITH_UNRESOLVED_EVIDENCE | same |
| WP04 micro audit | 9 | 8 | 8 | 0 | PASS (scoped) | PASS (scoped) |

### 4.2 Manifest statistics

- 12 package manifests; all 12 exclude themselves correctly.
- 140 entries covering 140 of 148 content files.
- 8 content files are outside manifest coverage because their packages have no manifest: verification register (7) and global integrity (1).
- 138 entries verify; 2 fail; 0 missing files; 0 unlisted files; 0 duplicate entries.
- The 2 failures are the known WP03 stale entries:
  - `WP03-STALE-01`: `20_EVIDENCE_TRACEABILITY.csv`, historical `2091841a…` → current `6f55570a…`, cause `CONFIRMED_APPEND`.
  - `WP03-STALE-02`: WP03 report, historical `944a91a6…` → current `86107b55…`, cause `CONFIRMED_EDIT`.
- The original WP03 manifest was not edited. `sha256sum -c` therefore still reports 28/30.

### 4.3 Inventory discrepancies preserved

- Phase 3.2 narrative claimed WP01 had 12 files; the directory has 11. Seven WP01 names were claimed but do not exist; they are recorded as claimed-missing, not as files deleted by this audit.
- WP02 was described as 9 non-manifest files; 11 files are present.
- WP03 has 31 files, WP04 23 files; both match their directories.
- The old "93/96 deliverables" headline is not a valid count for the 14-package audited set. The measured set is 160 files.

---

## 5. Evidence and Validation Reconciliation

### 5.1 Work-package evidence

| Scope | Raw rows | Unique IDs | Confirmed | Partially confirmed | Unresolved | Notes |
|---|---:|---:|---:|---:|---:|---|
| WP01 | 47 | 47 | 41 | 1 | 5 | IDs E001–E046 plus E029A |
| WP02 | 50 | 50 | 40 | 4 | 6 | IDs E001–E050 |
| WP03 | 47 | 44 | 40 | 6 | 1 | 34 groups; TR-040 missing; TR-042/043/044 duplicated |
| WP04 | 30 | 30 | 26 | 2 | 2 | IDs TR-WP04-001–030 |
| **WP trace total** | **174** | **171** | **147** | **13** | **14** | **Layered; not additive with the 97-row core** |

### 5.2 Core closure-errata evidence layer

The closure errata independently recounted **97 raw evidence rows / 97 unique IDs / 39 unique source records** for WP01+WP02, plus 24 aggregate rows. The historical headline of **89** is an 8-row undercount. The 97-row layer is authoritative for the WP01+WP02 evidence denominator; the 174-row work-package layer is authoritative for per-WP trace inspection.

### 5.3 Evidence-count differences

| Historical claim | Measured value | Disposition |
|---|---|---|
| 89 total Phase 3.2 evidence rows | 97 WP01+WP02 rows | Historical headline superseded |
| WP01 12 files | 11 files | Report-layer discrepancy |
| WP01 28/28 or 6/6 validation checks | 23 checks, all PASS | 23/23 governs |
| WP02 9 files / 20 checks | 11 files / 22 checks | 22/22 governs |
| WP02 21-of-22 with 1 FAIL | 22/22 PASS, 0 FAIL | Historical narrative rejected |
| WP03 43 evidence rows (report line 9) | 47 raw rows | Measured value governs |
| WP03 45 unique traces (report line 376) | 44 unique; 45 is max suffix | Historical FAIL retained |
| WP03 30 evidence groups | 34 groups | Historical FAIL retained |
| WP04 30 traces | 30 traces | No discrepancy |

### 5.4 Validation layers

| Layer | Rows | PASS | NOT_VERIFIABLE | FAIL |
|---|---:|---:|---:|---:|
| Planning | 23 | 23 | 0 | 0 |
| WP01 | 23 | 23 | 0 | 0 |
| WP02 | 22 | 22 | 0 | 0 |
| WP03 | 81 | 74 | 7 | 0 |
| WP04 | 12 | 12 | 0 | 0 |
| WP04 errata | 16 | 15 | 1 | 0 |
| WP04 original audit | 23 | 16 | 5 | 2 |
| WP04 supplemental audit | 18 | 13 | 1 | 4 |
| WP04 scope correction | 17 | 17 | 0 | 0 |
| WP04 micro audit | 14 | 14 | 0 | 0 |
| Closure errata | 49 | 46 | 3 | 0 |
| Global integrity | 9 | 9 | 0 | 0 |
| **Layered total** | **307** | **284** | **17** | **6** |

The core 77-check register (planning 23 + WP01 23 + WP02 22 + global 9) is separately reproduced at **77/77 PASS**. The 307-row total is a layered inventory, not a single denominator.

### 5.5 Non-WP reconciliation layers

- **ride_23:** 22 entries → 2 `VERIFIED`, 17 `NOT_VERIFIED` (hash mismatch), 2 `LOCATOR_NOT_VERIFIABLE`, 1 `SOURCE_MISSING`. Not additive with WP evidence rows.
- **SaveGame:** 10 mechanisms; 0/10 runtime outcomes verified; the executive binding/order claim is withdrawn.
- **Native lifecycle:** 30 claims; 0/30 completed destruction proven; PRI/GRI cleanup is conditional.
- **Phase 2 claim mapping:** 75 claims; 6 `MAPPED`, 5 `PARTIALLY_MAPPED`, 49 `UNMAPPED_ID_COLLISION`, 15 `UNMAPPED_NO_REGISTER_ROW`; 55 register rows represented once; 20 Phase 2 IDs absent; 0 exact text matches.
- **Phase 2 Integration C:** 406 traces / 164 nodes / 75 edges. This is a different unit system from WP03's 47 raw / 44 unique / 34 groups and must never be added.

---

## 6. Work Package Status Reconciliation

### WP01 — Player State Persistence

**Current effective status:** `CLOSED_WITH_UNRESOLVED_EVIDENCE`

- 47 evidence rows: 41 CONFIRMED, 1 PARTIALLY_CONFIRMED, 5 UNRESOLVED.
- 12 unresolved items (UR-01–UR-12), including per-property serializer path, `.usa` existence, object identity, `PostLoadGame` runtime success, property declarations, `CurrentClothes`, 183 inventory classes, array persistence, KParams exclusion, `SaveResult` meaning, `?load=` mapping, and death→respawn→save ordering.
- 23/23 validation checks PASS.
- Historical narrative's 12-file and 28-check claims do not reproduce; they remain report-layer discrepancies. The research status is unchanged.

### WP02 — Native Actor Lifecycle

**Current effective status:** `CLOSED_WITH_UNRESOLVED_EVIDENCE`

- 50 evidence rows: 40 CONFIRMED, 4 PARTIALLY_CONFIRMED, 6 UNRESOLVED.
- 10 unresolved items (UR-01–UR-10), including FName `0x13d`, every-path `Destroyed` dispatch, `execSpawn` bridge, `__NFUN_530__`, other `RemovePRI` callers, `LostChild` handler/out-param, `PostScriptDestroyed` guard, every-path pre-destruction dispatch, and `AActor::Destroy` cleanup.
- 22/22 validation checks PASS; the report's "20 checks" and the verification summary's "21/22 with 1 FAIL" are both rejected.
- 0/30 native-lifecycle claims have completed destruction proven; PRI/GRI continuity remains conditional.

### WP03 — Day / Level Transition State Continuity

**Current effective status:** `CLOSED_WITH_UNRESOLVED_EVIDENCE`

- 47 raw trace rows / 44 unique trace IDs / 34 evidence groups.
- 40 CONFIRMED, 6 PARTIALLY_CONFIRMED, 1 UNRESOLVED.
- 24 unresolved items (UR-01–UR-24).
- 81 validation rows: 74 PASS, 7 NOT_VERIFIABLE, 0 FAIL.
- Manifest 28/30 with two confirmed post-manifest changes; historical manifest preserved.
- `TriggersArr` correction: line 16 is `WindowsArr.Remove`; the 27-line function has 0 `TriggersArr` occurrences; `NO_CLEAR_IN_THIS_FUNCTION` and `RETENTION_UNPROVEN` govern.

### WP04 — Native Travel Callback Ordering / Map-Load Boundary

**Current effective status:** `PARTIAL`

- 30 evidence rows: 26 CONFIRMED, 2 PARTIALLY_CONFIRMED, 2 UNRESOLVED.
- 13 unresolved items (UR-WP04-01–13).
- 18 acceptance items: 8 PASS, 4 PARTIAL, 2 FAIL (historical), 4 NOT_VERIFIABLE.
- Current effective model: `TICK_FUNCTION_LOCAL`, `BROWSE_IMPLEMENTATION_LOCAL`, `TRAVEL_SUBSYSTEM_WIDE`.
- The report's `CLOSED_WITH_UNRESOLVED_EVIDENCE` acceptance is not used to upgrade WP04. The errata, supplemental audit and scope correction all leave the overall status at `PARTIAL`.

**Non-upgrade statement:** no work package moved up. The audit did not convert any `NOT_VERIFIABLE` item into PASS and did not convert any historical FAIL into PASS.

---

## 7. Cross-Work-Package Dependency Matrix

`04_CROSS_WORK_PACKAGE_DEPENDENCY_MATRIX.csv` records 18 evidence-based relations. Result distribution: 9 CONFIRMED, 8 PARTIAL, 1 NOT_VERIFIABLE.

| Relation | Type | Confirmation | Meaning |
|---|---|---|---|
| WP01 ↔ WP02 | SHARES_MECHANISM | PARTIAL | SaveGame object iteration and destruction/bDeleteMe exclusion share evidence, but exact membership is unproven. |
| WP03 → WP01 | DEPENDS_ON / HANDOFF | PARTIAL | WP03's day-state work depends on the full save serialization contract; UR-19/UR-22 are explicit handoffs. |
| WP01 ↔ WP04 | SHARES_MECHANISM | NOT_VERIFIABLE | PostLoadGame vs PostTravel ordering is the same runtime question in both packages; statically unresolvable. |
| WP04 → WP01 | CONFIRMS | CONFIRMED | PostTravel script-level existence and day commit are confirmed; order is not. |
| WP04 → WP02 | DEPENDS_ON | CONFIRMED dispatch / PARTIAL membership | SpawnPlayActor accepted-list dispatch is the basis for WP04 callbacks; membership rule remains open. |
| WP02 ↔ WP04 | SHARES_MECHANISM | PARTIAL | Actor lifecycle during travel callbacks is coupled; event names and guards remain open. |
| WP02 ↔ WP03 | SHARES_MECHANISM | PARTIAL | Destruction/recreation across day and level transitions; death/respawn state is open. |
| WP03 → WP04 | CONSTRAINS | PARTIAL | Day commit sequence constrains travel observation; joint IncrementDay/deferred firing is unresolved. |
| WP03 → WP04 | SHARES_SOURCE | CONFIRMED | WP04 consumed the 47/44/34 WP03 baseline and independently reproduced it. |
| WP04 → WP03 | SUPERSEDES | CONFIRMED | The single Tick staging→LoadMap arrow is superseded by the TB-01–TB-08 branch matrix. |
| WP04 errata → WP04 | SUPERSEDES | CONFIRMED | Expanded branch matrix and 18-item disposition replace the report simplification. |
| WP04 scope → WP04 errata | SUPERSEDES | CONFIRMED | TB-04 narrowed to `TICK_FUNCTION_LOCAL`; Browse callsites registered. |
| Micro audit → scope correction | CONFIRMS | PASS (scoped) | Confirms the addendum only. |
| Closure errata → WP01 / WP02 | CONFIRMS | CONFIRMED | Reporting-layer correction; research status unchanged. |
| WP01 ↔ WP02 | INDEPENDENT | CONFIRMED | No direct research dependency; only shared native baseline. |
| All → Phase 2 | TRACES_TO | PARTIAL | 6 mapped, 5 partial, 49 ID collisions, 15 no-row. |

**Confirmed cross-WP findings**

- The Tick `+0xd8` target was independently reproduced as `0x81d31a0` (`UGameEngine::Browse`), bounds `0x81d31a0`–`0x81d4170`.
- Browse contains two LoadMap callsites: CS1 `0x81d3d3c` (`UnGame.cpp:1179`, entry unresolved) and CS2 `0x81d387b` (`UnGame.cpp:1213`, `IsLocalInternal()!=0` gate). They remain separate.
- WP04's accepted-list dispatch depends on WP02's SpawnPlayActor evidence; this is a real dependency, not a name coincidence.
- WP03's day-commit model and WP04's travel model overlap at `PostTravel`/`bChangeDayPostTravel`, but neither proves runtime order.

---

## 8. Errata and Historical Disposition

`05_ERRATA_AND_HISTORICAL_DISPOSITION.csv` contains 51 rows: D01–D18, TB-01–TB-09, SV13, SC-01–SC-05, WP03-STALE-01/02, ERR-T01–T10, and six historical FAIL anchors.

### 8.1 D01–D18

- PASS: D01–D05, D07, D08, D15 (8).
- PARTIAL: D06, D09, D12, D18 (4).
- NOT_VERIFIABLE: D10, D11, D16, D17 (4).
- FAIL (historical): D13, D14 (2).

D13 and D14 are **not** current mechanism failures. They are historical claims that were rejected: D13's 45/30 trace counts are replaced by 47/44/34; D14's TriggersArr statement is replaced by `NO_CLEAR_IN_THIS_FUNCTION` + `RETENTION_UNPROVEN`.

### 8.2 TB-01–TB-09

Confirmed: TB-01, TB-03, TB-04 (function-local), TB-06, TB-07, TB-08. Partial: TB-02, TB-05, TB-09. TB-04's historical global reading is the SV13 failure; the current statement is limited to `TICK_FUNCTION_LOCAL`.

### 8.3 Scope IDs

- SC-01: historical overbroad claim → `REMEDIATED` (`TICK_FUNCTION_LOCAL`).
- SC-02: single Tick LoadMap site → `CONFIRMED`.
- SC-03: Browse internal callsites → `CONFIRMED` (was a gap).
- SC-04: Tick→Browse dispatch identity → `CONFIRMED_DISPATCH_TARGET`.
- SC-05: subsystem-wide enumeration → `NOT_VERIFIABLE`.

### 8.4 Historical FAILs preserved

The following are explicitly retained and never converted to PASS:

- `D13` — WP03 historical 45/30 count.
- `D14` — TriggersArr historical assertion.
- `SV13` — TB-04 global exclusivity statement (remediated by scope correction, FAIL retained).
- `WP03-STALE-01` / `WP03-STALE-02` — WP03 manifest 28/30.
- `SV06` — WP03 manifest internal consistency.
- `SV10` — historical 45 not reproducible as distinct count.
- `SV11` — historical 30 groups not reproducible.
- `AUD-V20` — WP03 headline counts literal reproducibility.
- `AUD-V21` — TriggersArr line 16 assertion.

Historical FAILs and current effective conclusions are separate columns in `05`; no row rewrites a FAIL as PASS.

---

## 9. Global Unresolved Evidence Register

`06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` contains **89 entries** derived from **59 work-package unresolved items** plus errata/global gaps. Original IDs are preserved.

### 9.1 Classification distribution

| Code | Class | Count | Meaning |
|---|---|---:|---|
| F1 | `RUNTIME_ONLY_NOT_VERIFIABLE` | 13 | Requires authorized runtime observation. |
| F2 | `DECOMPILER_HELPER_AMBIGUITY` | 18 | Helper token/predicate identity is unresolved. |
| F3 | `DATA_OR_ASSET_MISSING` | 7 | Property, name-table, map or inventory data is missing. |
| F4 | `ORDER_RELATION_UNPROVEN` | 26 | Ordering, identity, membership or conservation is unproven. |
| F5 | `HISTORICAL_RECORD_DISCREPANCY` | 20 | Historical counts, overclaims, manifests or mapping are inconsistent. |
| F6 | `AUTHORIZATION_LIMIT` | 5 | Requires separate authorization (save files, WP05, etc.). |
| **Total** | | **89** | |

### 9.2 Work-package source counts

- WP01: 12 URs.
- WP02: 10 URs.
- WP03: 24 URs.
- WP04: 13 URs.
- Total: 59.

Duplicates across work packages are cross-linked, not deleted: object identity (WP01 UR-03 / WP03 UR-18 / WP04 UR-12), IncrementDay joint firing (WP03 UR-14 / WP04 UR-08), TriggersArr (WP03 D14 / WP04 UR-09), and the helper-token family.

### 9.3 Mandatory unresolved items carried

**Static, potentially resolvable**

- `__NFUN_129__` polarity and the DudePlayer compound predicate.
- Pre-destruction FName `0x13d` and `__NFUN_279__`/`__NFUN_530__` identity.
- PendingLevel construction and native inventory transfer.
- PRI/GRI lifecycle completion and other `RemovePRI` callers.
- Helper-token mapping, object identity, conservation and subsystem-wide LoadMap enumeration.
- Enum equivalence and accepted-list membership.

**Runtime-only**

- PostLoadGame / PostTravel / TravelPostAccept order.
- Remote ClientTravel RPC delivery.
- Runtime LoadMap success and travel-callback success.
- Death→respawn→save→day ordering.
- Mermaid rendering (environment limitation).

**Record/authorization**

- `.usa` existence/content (not authorized).
- WP03 manifest stale entries (protected; must not be edited).
- Phase 2 mapping collisions/absences.
- Phase 3.3 / WP05 not authorized.

---

## 10. Cross-Phase Traceability

`07_CROSS_PHASE_TRACEABILITY_REVIEW.csv` contains 24 rows. Key results:

### 10.1 Phase 2 → Phase 3

- Phase 2 final claim matrix: 75 claims.
- Phase 3 verification register: 55 rows; 20 Phase 2 IDs absent (`CLM-0047`, `CLM-0048`, `CLM-0058`–`CLM-0075`).
- Closure-errata mapping: 6 `MAPPED`, 5 `PARTIALLY_MAPPED`, 49 `UNMAPPED_ID_COLLISION`, 15 `UNMAPPED_NO_REGISTER_ROW`.
- 55 register rows are represented once.
- 0 exact text matches; ID reuse is not semantic mapping.
- No claim was forced into an unsupported match.

### 10.2 Unit separation

| Dataset | Traces | Nodes | Edges / groups | Unit |
|---|---:|---:|---:|---|
| Phase 2 Integration C canonical | 406 | 164 | 75 edges | Graph traces/nodes/edges |
| WP03 evidence | 47 raw | — | 34 groups | Trace rows / unique IDs / groups |
| WP04 evidence | 30 | — | — | Trace rows |
| WP02 claims | — | — | 30 claims | Native-lifecycle claims |
| WP01 evidence | 47 | — | — | Evidence rows |

These totals are **not additive** and are not alternative counts of the same population. In particular, Integration C's 406/164/75 and WP03's 47/44/34 answer different questions.

### 10.3 Phase 2 baselines

- Integration A: 33/33.
- Integration B: 28/28.
- Integration C: 38/38.
- Integration C Round-2 remediation: 15/15.
- Phase 2 final architecture: 24/24.
- Planning source inventory: 37/37 paths and hashes.

---

## 11. Validation and Manifest Audit

`08_VALIDATION_AND_MANIFEST_AUDIT.csv` records every package separately. Global structural results:

- 160 observed files.
- 12 package manifests, all self-excluding.
- 140 entries, 138 verified, 2 failed, 0 missing, 0 unlisted, 0 duplicate entries.
- 119 CSVs; all parse. Five verification-register CSVs have row-width/status-column defects (historical; not modified).
- One table has duplicate primary IDs: WP03 `20_EVIDENCE_TRACEABILITY.csv` (`TR-WP03-042/043/044`).
- 307 layered validation rows: 284 PASS, 17 NOT_VERIFIABLE, 6 historical FAIL.

The 6 FAILs are exactly the historical audit findings (`AUD-V20`, `AUD-V21`, `SV06`, `SV10`, `SV11`, `SV13`). No new validation FAIL was created by this audit.

---

## 12. Ten Closure Gates

| Gate | Criterion | Status | Blocking? |
|---|---|---|---|
| G01 | Inventory completeness: all packages/content present, no missing artifact | `PASS` | No |
| G02 | Manifest integrity: self-exclusion and entry recomputation, with documented exceptions | `PASS_WITH_EXCEPTIONS` | No |
| G03 | Protected baseline integrity: 4/4 hashes and zero directory drift | `PASS` | No |
| G04 | Evidence accounting: measured, unique-ID checked, layers separated | `PASS_WITH_EXCEPTIONS` | No |
| G05 | Validation accounting: measured per layer, historical totals not used as proof | `PASS_WITH_EXCEPTIONS` | No |
| G06 | Status non-upgrade and historical FAIL preservation | `PASS` | No |
| G07 | Unresolved evidence registration: all 59 WP items + errata gaps, classified | `PASS_WITH_EXCEPTIONS` | No |
| G08 | Cross-WP dependency consistency: evidence-based, directional | `PASS_WITH_EXCEPTIONS` | No |
| G09 | Cross-phase traceability: no fabricated equivalence | `PARTIAL` | No |
| G10 | Authorization and read-only compliance: no prohibited operation | `PASS` | No |

**Gate summary:** 4 PASS, 5 PASS_WITH_EXCEPTIONS, 1 PARTIAL, 0 FAIL, 0 BLOCKED.

G09 is the only PARTIAL gate. It is non-blocking for administrative closure because all 75 Phase 2 claims have an explicit disposition, the unresolved portion is registered, and no claim was silently upgraded. It remains a traceability limitation, not a missing deliverable or a baseline defect.

---

## 13. Research Completeness Assessment

### 13.1 Structural completeness

| Dimension | Result | Assessment |
|---|---|---|
| Packages present | 14/14 | Complete |
| Files present | 160/160 observed, 0 missing/unlisted | Complete |
| Manifest verification | 138/140 (98.6%) | Complete with 2 known historical exceptions |
| Protected baselines | 4/4 + 14/14 directory snapshots | Complete |
| Core evidence ID uniqueness | 97/97 | Complete |
| WP trace ID uniqueness | 171/174 (WP03 duplicates) | Complete with documented duplicates |
| Status preservation | 100% | Complete |
| Runtime outcomes | 0 verified | Not complete by authorization |
| Phase 2 semantic mapping | 11/75 mapped or partial (14.7%) | Partial |

### 13.2 What is established

- The save request/routing chain, SavePackage invocation, filename/slot encoding, PostSaveGame dispatch, and the load reconstruction path at script/call-site level.
- Native spawn/destroy entry points and their script dispatch sites; the limits are event names, guards and completed destruction.
- Day commit writers, `PostTravel`, `PostLevelChange`, `RestoreDayAndErrands`, travel flags, and the array-clearing body excluding `TriggersArr`.
- Tick staging → Browse `+0xd8` → Browse internal LoadMap callsites, and the separate PendingLevel → LoadMap `+0xdc` path.
- SpawnPlayActor accepted-list pre/post-accept dispatch loops at static level.

### 13.3 What is not established

- Any runtime ordering, remote RPC delivery, runtime LoadMap success, or death/respawn sequence.
- Per-property serializer identity, object identity/conservation, PendingLevel construction, and full PRI/GRI cleanup.
- `__NFUN_*` helper identities and several compound predicates.
- Complete Phase 2 semantic mapping (49 collisions, 15 no-row, 20 absent, 0 exact matches).

**Verdict:** `STRUCTURALLY_COMPLETE_WITH_PARTIAL_SEMANTIC_TRACEABILITY`. This is not "100% complete" and must not be reported as such.

---

## 14. Final Closure Readiness Classification

**Classification:** `READY_FOR_ADMINISTRATIVE_CLOSURE_WITH_UNRESOLVED_EVIDENCE`

### 14.1 Why this status

- **Not `BLOCKED`:** no prohibited operation is required to finish the audit; all required artifacts and baselines are available and intact.
- **Not `NOT_READY`:** all 14 packages are present, all required deliverables exist, core evidence and validation accounting reproduce, and no closure-blocking integrity failure exists.
- **Not `CONDITIONALLY_READY`:** the known exceptions (WP03 stale manifest entries, WP04 `PARTIAL`, partial Phase 2 mapping) cannot be "fixed" within the authorized read-only scope without editing protected history. They are carried, not preconditions.
- **`READY_FOR_ADMINISTRATIVE_CLOSURE_WITH_UNRESOLVED_EVIDENCE`:** the record is administratively complete and internally reconciled, while the evidence boundary remains explicit.

### 14.2 Conditions carried, not preconditions

1. WP03 manifest 28/30 (two historical stale entries; original manifest untouched).
2. WP04 overall `PARTIAL` (runtime order, remote delivery, runtime success, Browse-internal per-session branches).
3. Phase 2 claim mapping partial (49 collisions, 15 no-row, 20 absent, 0 exact matches).
4. 89 global unresolved entries, including 15 runtime-required and 5 authorization-limited.
5. No runtime outcome was verified; no `.usa` file was accessed.

### 14.3 Recommendation

Close Phase 3 **administratively** with unresolved evidence. Archive the 12 deliverables, the global unresolved register, and the gate table as the closure record. Do not represent the closure as technical completeness. Do not authorize WP05 / Phase 3.3 on the basis of this audit; that requires a separate explicit authorization.

---

## 15. Separately Authorized Follow-Up Work

None of the following is authorized or performed by this audit. Each requires separate explicit authorization.

1. **Runtime campaign:** save/load success, PostLoadGame/PostTravel order, TravelPre/PostAccept order, remote ClientTravel delivery, LoadMap success, death→respawn→save→day ordering, Mermaid rendering.
2. **Decompiler helper mapping:** `__NFUN_129__` polarity, `__NFUN_130__/114__/119__/154__/279__/281__/530__`, the DudePlayer compound predicate, and the LoadMap guard local.
3. **Data extraction:** property declarations absent from SQLite, map URL/package resolution, inventory list entries, PersistentSave fields, FName `0x13d`, LostChild handler/out-param.
4. **Phase 2 semantic mapping:** replace the 49 ID collisions, add rows for the 15 no-row claims and 20 absent IDs, and produce text-level equivalence evidence. Do not fabricate matches.
5. **WP03 manifest errata:** a separately authorized preflight-errata decision on the two stale entries. The original manifest must remain untouched unless that separate authorization explicitly permits a new errata manifest.
6. **Save-file inspection:** `.usa` existence/content only under explicit authorization.
7. **WP05 / Phase 3.3:** not authorized by this audit.

---

## 16. Deliverables and Verification

This audit produced exactly 12 files in `analysis/phase3/global_reconciliation_closure_readiness/`:

1. `PHASE3_GLOBAL_RECONCILIATION_CLOSURE_READINESS.md`
2. `01_WORK_PACKAGE_INVENTORY.csv`
3. `02_EVIDENCE_STATUS_RECONCILIATION.csv`
4. `03_CLAIM_TRACEABILITY_CROSSWALK.csv`
5. `04_CROSS_WORK_PACKAGE_DEPENDENCY_MATRIX.csv`
6. `05_ERRATA_AND_HISTORICAL_DISPOSITION.csv`
7. `06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv`
8. `07_CROSS_PHASE_TRACEABILITY_REVIEW.csv`
9. `08_VALIDATION_AND_MANIFEST_AUDIT.csv`
10. `09_PROTECTED_BASELINE_AUDIT.csv`
11. `10_PHASE3_CLOSURE_READINESS_GATE.csv`
12. `MANIFEST.sha256`

`MANIFEST.sha256` covers the other 11 files and excludes itself. Verify from inside the output directory with:

```bash
sha256sum -c MANIFEST.sha256
```

Expected result: **11/11 OK**.

---

## 17. Final Response Matrix (14 Required Items)

| # | Item | Result |
|---:|---|---|
| 1 | Closure readiness | `READY_FOR_ADMINISTRATIVE_CLOSURE_WITH_UNRESOLVED_EVIDENCE` |
| 2 | Research completeness | `STRUCTURALLY_COMPLETE_WITH_PARTIAL_SEMANTIC_TRACEABILITY` (not 100%) |
| 3 | WP01–WP04 statuses | WP01 `CLOSED_WITH_UNRESOLVED_EVIDENCE`; WP02 same; WP03 same; WP04 `PARTIAL` |
| 4 | Manifest statistics | 12 manifests, 140 entries, 138 verified, 2 failed (WP03 stale), 0 missing/unlisted/duplicate |
| 5 | Evidence-count differences | 97 vs 89 core; WP03 47/44/34 vs 43/45; 174 WP trace rows vs 97 closure rows; 77 vs 22/28/37/6 validation |
| 6 | Historical vs current FAILs | D13, D14, SV13, SV06, SV10, SV11, AUD-V20, AUD-V21, WP03-MANIFEST retained as historical; current effective statements separate |
| 7 | Cross-WP confirmation | 18 relations: 9 CONFIRMED, 8 PARTIAL, 1 NOT_VERIFIABLE; key Tick→Browse and SpawnPlayActor dependencies confirmed at static level |
| 8 | Unresolved counts/classes | 59 WP-level URs → 89 global entries; F1 13, F2 18, F3 7, F4 26, F5 20, F6 5 |
| 9 | Traceability | Phase 2: 75 claims, 55 register rows, 6/5/49/15, 20 absent, 0 exact text matches; Integration C units kept separate |
| 10 | Baselines | DB, ELF, Parser V2.1, disassembly all match; 14/14 directories zero drift |
| 11 | Ten gates | 4 PASS, 5 PASS_WITH_EXCEPTIONS, 1 PARTIAL (G09), 0 FAIL, 0 BLOCKED |
| 12 | New FAILs | 0 new mechanism/validation FAILs; 1 new PARTIAL traceability gate; no historical FAIL converted to PASS |
| 13 | Phase 3 closure recommendation | Administrative closure with unresolved evidence; no technical-completeness claim |
| 14 | Separately authorized follow-up | Runtime campaign, helper mapping, data extraction, Phase 2 semantic mapping, WP03 manifest errata, `.usa` inspection; WP05 not authorized |

**Audit conclusion:** The Phase 3 record is reconciled, baseline-intact, and ready for administrative closure with unresolved evidence. The correct closure statement is the classification above, paired with WP04 `PARTIAL` and the 89-entry unresolved register.
