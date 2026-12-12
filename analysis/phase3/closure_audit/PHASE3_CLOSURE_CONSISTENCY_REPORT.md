# Phase 3.2 Closure Consistency Audit

**Project:** POSTAL 2 v5100 static reverse-engineering baseline  
**Phase audited:** 3.2 — WP01 Player State Persistence + WP02 Native Actor Lifecycle  
**Audit date:** 2026-12-07  
**Audit mode:** read-only static audit; no game process, no save-file access, no protected-source modification  
**Historical inventory audited:** 40 artifacts under `analysis/phase3/` (excluding `closure_audit/`)  
**Overall verdict:** **WP01/WP02 research closure upheld as `CLOSED_WITH_UNRESOLVED_EVIDENCE`; the closure report and verification-register layer are `NONCONFORMANT` and require errata.**

---

## 1. Executive Summary

The audit reconciles the reported Phase 3.2 closure package against the actual files, evidence registers and validation records. The workstream evidence is materially sound: WP01 and WP02 contain 47 and 50 unique evidence rows, their CSVs are structurally valid, their manifests verify, and all 45 recorded work-package validation checks pass. The closure **reporting layer**, however, is not consistent with those artifacts.

The ten material findings are:

1. **The 93/96 deliverable claim is unsupported.** The actual historical inventory is **40 files**: planning 9, WP01 11, WP02 11, verification register 7, global integrity 1, and the final report 1. The report's own category table sums to 124, its Grand Total row is 12/9/93, and its executive summary says 96. No arithmetic path yields 93 or 96.
2. **Appendix A names files that do not exist.** Seven WP01 names in the 12-file list are absent everywhere under `analysis/phase3/`; one more (the planning strategy) exists only under `planning/`. The actual WP01 directory contains 11 files, seven of which are not named in Appendix A. The verification summary §2 repeats the same 12-file list and says all are present.
3. **The evidence total is 97, not 89/50/58.** WP01 has 47 rows (41 confirmed, 1 partially confirmed, 5 unresolved), WP02 has 50 rows (40 confirmed, 4 partially confirmed, 6 unresolved). The report's 41 and 48 are not row totals; its 50 headline contradicts its own 41+48 parenthetical; the summary's 58 has no provenance.
4. **The validation total is 77, not 22/28/37.** Planning 23/23, WP01 23/23, WP02 22/22, global 9/9 — all PASS. There is no FAIL row in any actual validation CSV. The summary's "21/22 PASS, 1 FAIL" and the report's 28/28, 6/6 and 37 are stale or contradictory.
5. **The Phase 2 reconciliation register is not a reconciliation.** The Phase 2 matrix contains 75 claims; the register contains 55 rows; **0 of 55 register claim texts match the Phase 2 matrix** (exact or ≥0.80 similarity). CLM-0047 and CLM-0048 are missing, as are 18 later claims.
6. **The register is contaminated with an unsupported "satellite" claim family.** 34 of 55 rows use satellite/ballot vocabulary that occurs nowhere in the Phase 2 matrix, the decompiled source, or the WP01/WP02 evidence. All 34 have no evidence ID; five are marked CONFIRMED.
7. **Only 3 of 17 CONFIRMED register claims are directly grounded.** Nine have no evidence ID, three cite unrelated evidence, one (CLM-0053) cites conditional evidence, and one (CLM-0008) cites partially relevant evidence. Examples: CLM-0002 (slot bytes) cites E002 (action-slot routing), CLM-0003 cites E003 (TryAutoSave), CLM-0004 cites E004 (TryQuickSave).
8. **The SaveGame overclaims are specific and correctable.** The script→Exec→SaveGame→SavePackage chain is supported, as are the vtable +0xe0 call site, Pre/PostSaveGame dispatch sites, filename construction and slot-class byte writes. Per-property serialization, file existence/content, cross-session identity, inventory coverage, and "slot execution order" are not established. The sentence "SaveString serializes 投资 and satellite data" has no source or evidence basis.
9. **The lifecycle claims conflate three layers.** Dispatch sites, event invocation, and sequenced exits are different claims. Site-level evidence is strong; unconditional statements such as "Controller destruction destroys PRI", "DestroyActor dispatches Destroyed/LostChild on every path", and "PRI is destroyed before super.Destroyed" are not supported as runtime claims.
10. **The register files and `ride_23` are structurally unreliable.** 28 of 165 register data rows have widths different from their headers; the changelog has a 12-column header but extra/unheadered fields (nine rows with 13, one with 15, one with 9); the master register is 24 rows, not the claimed 13; `ride_23` verifies only 2 of 22 hash entries (17 mismatches, 3 missing/directory/typo entries).

**Closure decision:** the WP01/WP02 research status remains `CLOSED_WITH_UNRESOLVED_EVIDENCE`. The final report and register layer are **not accepted as a consistent closure record** until the errata in §12 are applied. Phase 3.3 was not started and no new phase authorization was requested.

---

## 2. Scope, Method and Constraints

### 2.1 Scope

The audit covers every artifact under `analysis/phase3/` except the new `closure_audit/` directory:

| Area | Files | Purpose |
|---|---:|---|
| Phase 3.0 planning | 9 | Scope, priorities, methods, dependencies, source inventory |
| P3-WP01 | 11 | Save/load and player-state persistence evidence |
| P3-WP02 | 11 | Native actor lifecycle evidence |
| Verification register | 7 | Cross-workstream registers and `ride_23` |
| Global integrity | 1 | Environment/protected-source checks |
| Phase 3 root | 1 | `FINAL_PROGRESS_REPORT.md` |
| **Total** | **40** | Historical inventory |

### 2.2 Method

- Recomputed SHA-256 and size for all 40 files.
- Parsed every CSV and counted rows, columns, widths, IDs and statuses.
- Reconciled the final report's Appendix A against the actual filenames.
- Recomputed evidence totals and category distributions from the two traceability CSVs.
- Recomputed validation totals from the planning, WP01, WP02 and global CSV files.
- Compared the 55 register claims against the 75-claim Phase 2 matrix by claim ID and text similarity.
- Verified the three workstream manifests and all 22 `ride_23` entries.
- Searched the decompiled source and evidence registers for the disputed terms `投资`, `investment`, `satellite`, `SaveString` and `Executive SaveGame binding`.
- Checked protected-source hashes, `.usa` files, game processes and Phase 3.3 artifacts.
- Did not execute the game, read a save file, or modify any historical artifact.

### 2.3 Constraints and limits

- This is a documentation/evidence consistency audit, not a new reverse-engineering pass.
- No runtime execution was performed; all "supported" findings remain static observations.
- The audit does not re-derive ELF instructions or rerun the original SQL queries; it checks the recorded evidence against the recorded claims.
- The audit does not modify the historical artifacts; all outputs are under `analysis/phase3/closure_audit/`.

---

## 3. Deliverable Reconciliation

### 3.1 Headline counts

| Claim | Claimed | Actual | Verdict |
|---|---:|---:|---|
| Total deliverables (Appendix A) | 93 | 40 | **UNSUPPORTED** |
| Total deliverables (executive summary) | 96 | 40 | **UNSUPPORTED** |
| WP01 files | 12 | 11 | 7 names missing; 1 in wrong directory |
| WP02 files | 9 | 11 | 2 actual files omitted |
| Planning files | 9 (misattributed) | 9 | Count correct, appendix placement wrong |
| Verification-register files | 7 | 7 | Correct |
| Global-integrity files | 1 | 1 | Correct |
| Appendix A named artifacts | 29 | 40 | Incomplete |

The report's category table is arithmetically impossible:

```
Reports 2 + CSV matrices 9 + evidence traceability 89 + unresolved 11
+ validation CSVs 4 + manifests 2 + verification registers 7 = 124
```

The Grand Total row then says `12 | 9 | 93`. The executive summary says 96. The actual count is 40. `93` appears to be a stale composite rather than a file count; no table or directory supports it.

### 3.2 Appendix A defects

- **Seven WP01 files do not exist anywhere under `analysis/phase3/`:** `01_P3_WP01_SCOPE_INVENTORY.csv`, `02_P3_WP01_TARGETS.csv`, `03_P3_WP01_SOURCE_INVENTORY.csv`, `04_P3_WP01_MANIFEST.csv`, `05_P3_WP01_BOOKKEEPING.csv`, `06_P3_WP01_PRIORITIES.csv`, `07_P3_WP01_VALIDATION.csv`.
- **One file is in the wrong section:** `PHASE3_VERIFICATION_STRATEGY.md` is listed under WP01 but exists only in `planning/`.
- **Seven actual WP01 files are omitted:** `01_SAVE_REQUEST_AND_SERIALIZER_CALLGRAPH.csv` through `07_SAVE_LOAD_UNRESOLVED_REGISTER.csv`.
- **Two actual WP02 files are omitted:** `07_P3_WP02_EVIDENCE_TRACEABILITY.csv` and `09_P3_WP02_VALIDATION.csv`.
- **Line-count claims are wrong:** the WP01 report is 319 lines (claimed 2,872); the WP02 report is 228 lines (claimed 3,687); the planning strategy is 100 lines (claimed 1,354).
- **Manifest claims are wrong:** FINAL Appendix A and the verification summary call WP01 a "12-file manifest" and WP02 a "9-file manifest"; both actual manifests have 10 entries and verify 10/10. The WP01 workstream report correctly says 10 non-manifest deliverables; the WP02 report says 9 (actual 10).

The WP01 and WP02 workstream reports list their actual deliverable filenames (WP01: 9 CSVs + report; WP02: 9 CSVs + report). The verification summary §2, however, repeats the stale 12/9 lists and states that all are present and verified. The WP02 report also says its validation CSV has 20 checks (actual 22) and calls the manifest a 9-entry non-manifest list (actual 10). The inventory defect is therefore in the final report's Appendix A and the verification summary, not in the workstream directories.

### 3.3 Actual inventory status

| Status | Count |
|---|---:|
| Listed in Appendix A and present at the implied path | 21 |
| Present but not listed in Appendix A | 18 |
| Listed in Appendix A, absent | 7 |
| Listed in the wrong section | 1 |
| **Total records in `01_DELIVERABLE_RECONCILIATION.csv`** | **47** |

The 47 records are 40 actual files plus the 7 claimed-but-missing files. Per-file paths, sizes, hashes, line counts and appendix status are in `01_DELIVERABLE_RECONCILIATION.csv`.

---

## 4. Evidence Accounting

### 4.1 Totals and certainty

| Scope | Claimed rows | Actual rows | Confirmed | Partially confirmed | Unresolved |
|---|---:|---:|---:|---:|---:|
| WP01 | 41 | **47** | 41 | 1 | 5 |
| WP02 | 48 | **50** | 40 | 4 | 6 |
| **Total** | **89** | **97** | **81** | **5** | **11** |

The report uses `41` for WP01 and `48` for WP02 as if they were row totals. In reality `41` is the WP01 CONFIRMED count, and WP02 has 50 rows. The executive summary's `50 evidence rows (41 WP01, 48 WP02)` is internally impossible because 41+48 = 89. The verification summary's `58` has no source. The actual total is 97.

The 97 IDs are unique: WP01 47 unique, WP02 50 unique, zero overlap, zero duplicates. The report's claim that evidence IDs do not overlap is correct.

### 4.2 Category distribution

The report's §3.1 category table does not describe the actual traceability CSVs. Its WP01 categories sum to 55 while claiming 41 rows; its WP02 categories sum to 45 while claiming 48 rows. Major differences:

| Category | WP01 claimed | WP01 actual | WP02 claimed | WP02 actual |
|---|---:|---:|---:|---:|
| `SCRIPT_DIRECT` | 8 | **21** | 10 | **19** |
| `BINARY_DIRECT` | 6 | **2** | 8 | **10** |
| `CALLSITE_DIRECT` | 5 | **1** | 6 | **4** |
| `NATIVE_DISPATCH_DIRECT` | 8 | **4** | 10 | **9** |
| `PROPERTY_DECLARATION` | 4 | **8** | 2 | **0** |
| `SERIALIZATION_DIRECT` | 7 | **3** | — | — |
| `DESERIALIZATION_DIRECT` | 4 | **3** | — | — |
| `PROPERTY_ASSIGNMENT` | 3 | **0** | 3 | **0** |
| `OBJECT_DESTRUCTION_REQUEST` | 3 | **0** | 3 | **1** |
| `STATE_TRANSITION_DIRECT` | 5 | **0** | — | **1** |
| `INFERRED_DEPENDENCY` | 0 | **2** | 0 | **2** |
| `UNRESOLVED` (as category) | 0 | **2** | 0 | **3** |

The full per-category reconciliation is in `03_EVIDENCE_ACCOUNTING.csv`.

### 4.3 Traceability coverage

- WP01 report cites 14 evidence IDs; all 14 resolve, 0 dangling.
- WP02 report cites 37 evidence IDs; all 37 resolve, 0 dangling.
- `PHASE3_EVIDENCE_CHANGELOG.csv` covers only 11 WP01 IDs (E001–E011) and 0 WP02 IDs. It is not a complete changelog of 97 evidence rows.
- The evidence register is structurally valid for WP01/WP02; the problem is the reporting layer above it.

---

## 5. Validation Accounting

### 5.1 Actual checks

| Source | Checks | PASS | FAIL | Notes |
|---|---:|---:|---:|---|
| Planning | 23 | 23 | 0 | Manifest 8/8 verifies |
| WP01 | 23 | 23 | 0 | Manifest 10/10 verifies |
| WP02 | 22 | 22 | 0 | Manifest 10/10 verifies |
| Global integrity | 9 | 9 | 0 | Protected hashes match |
| **Total** | **77** | **77** | **0** | All recorded checks pass |
| WP01+WP02 only | 45 | 45 | 0 | The work-package total |

### 5.2 Reported numbers vs actual

| Claim | Claimed | Actual | Verdict |
|---|---:|---:|---|
| Total validation checks | 22 | 77 | 22 is only WP02 |
| WP01 checks (one section) | 28 | 23 | Stale |
| WP01 checks (another section) | 6 | 23 | Stale |
| Core checks (WP01+WP02+global) | 37 | 54 | Uses stale WP01=6 |
| WP02 result | 21/22 PASS, 1 FAIL | 22/22 PASS | No FAIL exists |
| WP02 workstream report | 20 checks | 22 | Stale |

The `PHASE3_VERIFICATION_SUMMARY.md` claims `P3-WP02-V01` FAIL (8/9) and 21/22 PASS. The actual WP02 CSV says `V01 PASS 8/8`; the WP01 CSV says `V01 PASS 9/9`. The summary's explanation even attributes the failure to `P3-WP01-V01`, which also passes. There is no non-PASS row in any validation CSV. The summary also says "22 validation checks (all PASS)" in §1, declares "Overall Status: FAIL" in the same section, and says "21/22 PASS" in §11.

The number 38 is not a validation count. It appears in FINAL Appendix A as the claimed line count of the missing `02_P3_WP01_TARGETS.csv`; the only `38/38` in the historical record is the Integration C manifest size in planning `P3V-015`/`P3V-021`. It is therefore excluded from this reconciliation.

Two validation-scope weaknesses remain even though the checks pass:

- `P3-WP02-V21` reports 9/9 while the WP02 manifest has 10 entries; the report entry is not covered by that check.
- `P3-WP02-V20` reports "0 cited; 0 dangling" — a vacuous matrix-reference check.

The 9/9 global-integrity result validates the environment and protected hashes, not the consistency of the closure report or register.

---

## 6. SaveGame Claim Consistency

### 6.1 What the evidence supports

| Claim | Evidence | Status |
|---|---|---|
| Script `SaveGame` issues `ConsoleCommand("SaveGame <slot>")` and stores the bool | E001 | Supported (script request only) |
| SAVEGAME branch calls `UGameEngine::SaveGame` through vtable `+0xe0` (`0x81d6420`) | E008 | Supported at call site; no RTTI, no execution order |
| `SaveGame` iterates the engine object array and dispatches `PreSaveGame` | E009 | Supported at dispatch site; membership unknown |
| After `SavePackage`, flushes cache and dispatches `PostSaveGame` | E014 | Supported at dispatch site; membership/return handling unknown |
| Constructs `%s/Save%i.usa` and writes slot-class bytes `0x5/0x6/0x7` to `LevelInfo+0x3d4` for slots 20/21/22 | E010 | Supported byte-write/format evidence |
| Calls `UObject::SavePackage`; constructs `ULinkerSave` | E011/E012 | Supported at invocation/constructor level |
| Per-property serialization path | E042 | **Unresolved** |
| `.usa` file existence/content/load | E043 | **Unresolved** |
| Cross-session object identity | E044 | **Unresolved** |
| Full inventory-class coverage | E045 | **Unresolved** |

### 6.2 What must be withdrawn or rewritten

1. **"executive SaveGame binding ensures slot execution order via vtable +0xe0."** E008 proves an indirect call edge from the console branch to `UGameEngine::SaveGame`. It does not prove slot selection, priority, or execution order. Rewrite as: "the SAVEGAME branch reaches `UGameEngine::SaveGame` through vtable `+0xe0`; ordering remains unresolved."
2. **"SaveString serializes 投资 and satellite data to file."** `SaveString` has zero rows in the WP01/WP02 evidence; the evidenced serializer entry is `SavePackage` (E011/E012). `投资` ("investment") and `satellite` have zero occurrences in the decompiled source and zero evidence rows. Delete the sentence.
3. **"SaveGame serializes 投资项目 to LevelInfo+0x3d4 slots 20/21/22."** E010 is a slot-class byte write and filename construction, not object/property serialization. The register also cites E002 (action-slot routing) instead of E010. Rewrite as: "SaveGame writes a slot-class byte to `LevelInfo+0x3d4` for slots 20/21/22; per-property serialization is unresolved."

The correct closure wording is:

> The static call chain from the script save request to `UObject::SavePackage` is confirmed. Save-file creation, per-property encoding, cross-session object identity, full inventory coverage, and execution ordering of the slot/binding paths are not confirmed.

The complete 14-claim split is in `05_SAVEGAME_CLAIM_CONSISTENCY.csv`.

---

## 7. Native Lifecycle Claim Consistency

### 7.1 Three different claim layers

The WP02 evidence supports three different kinds of statements, which the closure report often conflates:

1. **Dispatch site / call site** — the instruction that loads an FName and calls `FindFunctionChecked`/`ProcessEvent`, or the call to a native routine. This is what most WP02 evidence proves.
2. **Invocation / handler execution** — the event actually resolving to a script function and that body running for a given actor. Static evidence does not prove this.
3. **Sequenced exit / runtime order** — the ordered completion of multiple stages, including early returns and branch conditions. Static dispatch order does not prove this.

### 7.2 Supported at the recorded layer

| Claim | Evidence | Layer |
|---|---|---|
| `SpawnActor` constructs via `StaticConstructObject` and stores the result | E001 | Native call site |
| `PreBeginPlay` dispatch; `bDeleteMe` abort after it | E002/E003 | Dispatch site |
| `BeginPlay` dispatch after the first check; `bDeleteMe` abort | E004/E005 | Dispatch site |
| `PostBeginPlay` dispatch; native `+0x110` call; `SetInitialState` dispatch | E006/E008/E009 | Dispatch site |
| `AActor::execDestroy` routes to `ULevel::DestroyActor` via `+0xac` | E013/E014 | Call site |
| Unidentified pre-destruction event at FName index `0x13d` | E015 | Dispatch site (name/body unresolved) |
| `PostScriptDestroyed` at `+0xb0`; player-controller cleanup body | E017/E018 | Native call/body |
| `Destroyed` FName `"Destroyed"` dispatch | E019 | Dispatch site (branch unresolved) |
| `LostChild` FName `"LostChild"` dispatch with out-param | E020 | Dispatch site (handler/out-param unresolved) |
| `AActor::Destroy` does not dispatch the script `Destroyed` event | E024 | Body scan (indirect helper not fully excluded) |
| `bDeleteMe` → `ConditionalDestroy` → `AActor::Destroy` | E021/E022/E023 | Call site |
| `PRI.Destroyed` calls `GRI.RemovePRI(self)` before `super(Actor).Destroyed` | E039 | Script body/source order |
| `RemovePRI` linear search and array removal | E040 | Script body |
| `Pawn.Destroyed` authority-only inventory cleanup | E028/E046 | Script body |

### 7.3 Overstated or unresolved

1. **"Controller destruction destroys PRI."** `Controller.Destroyed` lines 24–32 contain conditional calls: when `PlayerReplicationInfo != none`, `Team.RemoveFromTeam(self)` is called only if the inner guard (apparently `!bOnlySpectator && Team != none`) passes, while `PlayerReplicationInfo.__NFUN_279__()` is called for any non-null PRI. The decompiled body returns early for `ROLE_Authority` at lines 12–16, so this cleanup block is skipped on that path. Whether `__NFUN_279__` is `Destroy`, what the helper/operator semantics are, and the runtime order remain unresolved. The WP02 evidence row E041 records the helper as `PRI.Destroy()`; that identification is the point at issue. Rewrite as: "`Controller.Destroyed` contains conditional `Team.RemoveFromTeam(self)` and `PlayerReplicationInfo.__NFUN_279__()` calls; the authority branch, helper identity, guard semantics and runtime execution remain unresolved."
2. **"`ULevel::DestroyActor` dispatches `Destroyed` and `LostChild`."** Both dispatch sites exist, but the branch condition reaching `Destroyed` is unresolved, and the `LostChild` handler/out-param identity is unknown. Add "dispatch sites; branch conditions unresolved."
3. **"PRI is destroyed before `super.Destroyed`."** This is source order inside `PRI.Destroyed`, not runtime sequencing. Say "source order."
4. **"The full five-stage spawn sequence executes in order."** The sites are ordered in the binary, but `bDeleteMe` checks can abort between stages, and the handler bodies are not traced. Say "ordered dispatch sites with abort checks."
5. **"Native `+0x110` is `SetInitialState`."** E008 resolves `+0x110` to `AActor::PostBeginPlay` for the base vtable; subclasses may override. `SetInitialState` is a separate script dispatch (E009). Do not label `+0x110` as `SetInitialState`.
6. **"No other `RemovePRI` caller exists."** E043 is limited to extracted Engine source; native and other packages were not searched. Say "no other direct caller in the extracted Engine source."
7. **`Controller.Destroyed` helper `__NFUN_530__`, the `Destroyed` branch, the `LostChild` handler/out-param, and the `execSpawn` bridge remain unresolved.** They must not be promoted by narrative repetition.

The complete 20-claim split is in `06_NATIVE_LIFECYCLE_CLAIM_CONSISTENCY.csv`.

---

## 8. Phase 2 Reconciliation Failure

### 8.1 The register does not match the Phase 2 matrix

| Metric | Value |
|---|---:|
| Claims in Phase 2 matrix (`16_FINAL_CLAIM_EVIDENCE_MATRIX.csv`) | **75** |
| Rows in Phase 3 reconciliation register | **55** |
| Exact claim-text matches | **0 / 55** |
| Matches at ≥0.80 similarity | **0 / 55** |
| Phase 2 claim IDs absent from the register | **20** |
| Register claims with no evidence ID (`-`) | **43 / 55** |
| Register claims marked CONFIRMED | **17** |
| CONFIRMED claims with no evidence ID | **9** |
| CONFIRMED claims with directly matching evidence | **3** |
| CONFIRMED claims with conditional or partially relevant evidence | **2** |
| Satellite-domain rows (all with no evidence ID) | **34** (29 UNRESOLVED, 5 CONFIRMED) |

Missing IDs include `CLM-0047`, `CLM-0048`, and all of `CLM-0058`–`CLM-0075`. CLM-0047 and CLM-0048 are directly relevant to WP01 (post-load restoration and travel restore distinction), so their absence is not a harmless subset choice.

The register's claim text is a different claim set, not a paraphrase. Examples:

| Claim ID | Phase 2 matrix claim | Phase 3 register claim |
|---|---|---|
| CLM-0001 | Controller.Possess dispatches Pawn.PossessedBy | Player state persistence at respawn |
| CLM-0002 | Pawn.Controller is set to the possessing controller | SaveGame serializes 投资项目 to LevelInfo+0x3d4 |
| CLM-0003 | PRI registers with GRI.PRIArray through AddPRI | Short@Path post-Respawn state retrieval |
| CLM-0004 | PRI removal through RemovePRI before super.Destroyed | SaveGame dispatches PreSaveGame/PostSaveGame |
| CLM-0049 | ACTION_NextDayNoSend calls IncrementDay | Pawn.Destroyed calls Controller.PawnDied |
| CLM-0050 | Day increment is script-invoked | PRI destroyed before super.Destroyed |
| CLM-0051 | ProcessServerTravel calls ClientTravel | AActor.Destroyed native dispatch timing |

The final report's Phase 2 table repeats this misnumbering: only `CLM-0001` and `CLM-0046` keep their Phase 2 topic; the other eight rows attach Phase 2 IDs to different claims. `CLM-0001` also misstates the Phase 2 treatment as Pending when the matrix says `CONFIRMED`. The verification summary §5 repeats the same misnumbered table and says 9 claims were reconciled while listing 10 rows. For example, `CLM-0049` is the next-day action in Phase 2, not Pawn.Destroyed; `CLM-0050` is day increment, not PRI removal; `CLM-0051` is server travel, not `AActor.Destroyed`.

### 8.2 Evidence mapping

Of the 12 register rows that cite an evidence ID:

- Three are directly grounded: `CLM-0049`→E028, `CLM-0050`→E039, `CLM-0052`→E040.
- One is conditional: `CLM-0053`→E041 (the `Controller.Destroyed` calls are inside conditional blocks and the helper identity is unresolved).
- Two are partially relevant: `CLM-0008`→E008 (SaveGame call site does not prove restoration), `CLM-0051`→E024 (supports "AActor::Destroy does not dispatch"; only part of the claim).
- Six are wrong or insufficient: `CLM-0001`→WP02-E001 (spawn), `CLM-0002`→E002 (action routing), `CLM-0003`→E003 (TryAutoSave), `CLM-0004`→E004 (TryQuickSave), `CLM-0005`→E005 (TryCheckpointSave), `CLM-0046`→E010 (SpawnActor constructor path, not the execSpawn bridge).

This is why the headline "17 CONFIRMED" cannot be accepted at face value: only three confirmed claims have a directly matching evidence row, and two more have conditional or partially relevant support.

### 8.3 Workstream reports are not the source of the corruption

The WP01 and WP02 reports correctly cite their Phase 2 claims in the sections checked:

- WP01: CLM-0047, CLM-0048, CLM-0054, CLM-0056–CLM-0058, CLM-0064, CLM-0066–CLM-0068.
- WP02: CLM-0001–CLM-0004, CLM-0046, CLM-0054, CLM-0064.

The reconciliation register and the final report are the inconsistent layer. The research record should not be discarded wholesale; the register should be rebuilt.

---

## 9. Terminology and Structural Conformance

### 9.1 Unsupported/corrupted terminology

There are **nine CJK token occurrences across eight lines** in the historical artifacts, quoted below only to identify the corruption; none occurs in the decompiled source or the WP01/WP02 evidence CSVs. The table also records the non-CJK `satellite` term:

| Token | Meaning | Location | Finding |
|---|---|---|---|
| `投资` | investment | FINAL line 63; FINAL line 210; summary line 139 | No source/evidence basis; the evidenced concept is a slot-class byte write (E010) |
| `投资项目` | investment project | Reconciliation line 3 | No source/evidence basis; claim also cites the wrong evidence (E002) |
| `satellite` | satellite | FINAL 2 occurrences; dependency 18; reconciliation 66 — 86 occurrences over 46 lines | No occurrence in Phase 2 matrix, source or WP evidence; 34 claim rows depend on it |
| `课程` | course | FINAL line 109 ("Evid课程traceability") | Corrupted "Evidence" |
| `盘点` / `之和` | inventory count / sum of | FINAL line 289 | Garbled speculation paragraph |
| `們` | plural marker | FINAL line 423 ("ELLem們") | Corrupted class name; no such symbol |
| `夜晚` | night | Changelog line 11 | Corrupted slot label |

Other unsupported identifiers: `SaveString` (0 evidence rows; actual serializer entry is `SavePackage`), `Short@Path` (no source symbol), and `executive SaveGame binding` (no source symbol; the actual evidence is vtable `+0xe0` → `UGameEngine::SaveGame`, E008).

The correct interpretation of the disputed SaveGame sentence is:

> `UGameEngine::SaveGame` constructs a `%s/Save%i.usa` filename and writes a slot-class byte (0x5/0x6/0x7) to `LevelInfo+0x3d4` for slots 20/21/22 (E010). It then calls `UObject::SavePackage` (E011). The evidence does not document investment, satellite data, or per-property content.

### 9.2 Register CSV defects

| File | Header columns | Data rows | Malformed rows | Main defect |
|---|---:|---:|---:|---|
| `PHASE3_DEPENDENCY_STATUS.csv` | 9 | 43 | 1 | Unquoted commas shift fields |
| `PHASE3_EVIDENCE_CHANGELOG.csv` | 12 | 11 | 11 | Extra/unheadered fields (13/15/9); only 11/47 WP01 IDs |
| `PHASE3_PHASE2_CLAIM_RECONCILIATION.csv` | 10 | 55 | 3 | Claim/evidence mismatches; satellite family |
| `PHASE3_REMAINING_UNRESOLVED.csv` | 7 | 32 | 2 | Only 7 truly UNRESOLVED; 23 pending speculation |
| `PHASE3_VERIFICATION_MASTER_REGISTER.csv` | 15 | 24 | 11 | Rows are validation IDs; status column shifted in 6 rows |

In total, **28 of 165 register data rows (17.0%)** do not match their header width.

### 9.3 `ride_23` integrity

`ride_23` has 22 hash entries. Only 2 verify:

- 17 hash mismatches: six `.uc` files (`SaveGame.uc`, `LoadGame.uc`, `Pawn/Died.uc`, `PlayerReplicationInfo/Destroyed.uc`, `Controller/Destroyed.uc`, `GameInfo/Login.uc`), the planning strategy, the verification summary, both reports, both workstream manifests, and all five register CSVs.
- 3 invalid entries: a directory (`decompiled_functions/Postal2Game/P2GameInfoSingle`), a typo path (`Actor/Destro yed.uc`), and a non-existent `PH3PLAN-V01.lua`.
- The two correct entries are the protected binary and database hashes.

The final report's claim that "all verification-register files are included in `ride_23`" is technically true only as filenames; their recorded hashes are wrong. `ride_23` cannot serve as an integrity manifest.

---

## 10. Global Integrity and Protected Source

| Check | Result |
|---|---|
| `postal2-bin` SHA-256 | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` — matches baseline |
| `postal2_reverse.sqlite3` SHA-256 | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` — matches baseline |
| Disassembly SHA-256 | `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151` — matches `GLOBAL-CORE-07` and the actual file; FINAL §5.2's `dec13516e15...` is a wrong prefix |
| `.usa` save files under `game/` | 0 |
| POSTAL 2 process | none |
| Global-integrity CSV | 9/9 PASS |

The environment was not altered. However, the 9/9 result is narrow: it checks manifests, protected hashes, process/save-file absence, Phase 3.3 absence and timestamp stamping. It does not check the consistency of the final report, the register CSV schemas, the Phase 2 claim mapping, or `ride_23`. The "9/9 PASS" must not be read as "the closure package is consistent."

The historical artifacts are dated 2025-12-01; this audit is dated 2026-12-07, **371 days later**. The closure decision is therefore retrospective and should not be described as a same-day completion.

---

## 11. Decision Matrix

| Decision item | Status | Rationale |
|---|---|---|
| `PHASE3_0_PLANNING_STATUS` | **PASS** | 9 files present; 23/23 planning checks PASS; planning manifest 8/8 verifies. The final report misattributes the strategy file to WP01, but the planning directory itself is conformant. |
| `WP01_ARTIFACT_CONFORMANCE` | **PASS AT DIRECTORY / FAIL IN CLOSURE REPORT** | 11 files; 9 CSVs structurally valid; 23/23 checks PASS; manifest 10/10. Appendix A and summary §2 list seven non-existent files and omit seven actual ones. |
| `WP01_RESEARCH_COMPLETENESS` | **CLOSED_WITH_UNRESOLVED_EVIDENCE** | 47 rows (41 C / 1 P / 5 U); gaps E042–E046 documented. Not "complete"; per-property, file, identity, inventory and declaration gaps remain. |
| `WP02_ARTIFACT_CONFORMANCE` | **PASS AT DIRECTORY / FAIL IN CLOSURE REPORT** | 11 files; 9 CSVs structurally valid; 22/22 checks PASS; manifest 10/10. Appendix A and summary §2 omit the evidence and validation CSVs; the WP02 report says 20 checks and 9 non-manifest files. |
| `WP02_RESEARCH_COMPLETENESS` | **CLOSED_WITH_UNRESOLVED_EVIDENCE** | 50 rows (40 C / 4 P / 6 U); spawn/destroy/PRI gaps documented. Site-level evidence is strong; runtime execution and branch conditions remain unresolved. |
| `EVIDENCE_ACCOUNTING` | **FAIL** | 97 actual rows vs 89/50/58 claimed; summary §2 labels 41 WP01 rows but its 41+1+5 parenthetical sums to 47; category table sums 55/45 and does not match actual 47/50. |
| `VALIDATION_ACCOUNTING` | **FAIL** | 77 actual checks all PASS; reported 22/28/37/6 and "21/22 with 1 FAIL" are stale or false, and the WP02 report says 20. No FAIL row exists. |
| `SAVEGAME_CLAIM_CONSISTENCY` | **FAIL** | Call chain supported; "executive binding ensures order," "SaveString serializes 投资/satellite," and "serializes 投资项目 to +0x3d4" are unsupported/overstated. |
| `NATIVE_LIFECYCLE_CLAIM_CONSISTENCY` | **PARTIAL** | Dispatch/call-site evidence is sound; invocation and sequenced-exit claims are conflated; "Controller destruction destroys PRI" is conditional script-body evidence only. |
| `PHASE3_2_CLOSURE_STATUS` | **CLOSED_WITH_UNRESOLVED_EVIDENCE (research) / CLOSURE_PACKAGE_NONCONFORMANT (reporting)** | The workstream closure stands; the final report and register cannot be cited as a consistent closure record until corrected. Phase 3.3 not started. |

---

## 12. Required Errata

These are documentation/evidence-mapping corrections; they do not require new reverse-engineering work.

1. **Replace the deliverable total.** Withdraw 93 and 96; state 40 historical files with the 9/11/11/7/1/1 breakdown. Rebuild Appendix A and summary §2 from `01_DELIVERABLE_RECONCILIATION.csv`; remove the seven non-existent WP01 names and add the seven omitted WP01 files and two omitted WP02 files.
2. **Replace the evidence totals.** State 97 rows: WP01 47 (41/1/5), WP02 50 (40/4/6). Remove 89, 50, 58, and the 41/48 row-total framing; correct summary §2, which labels 41 WP01 rows but lists 41+1+5. Rebuild the category table from the traceability CSVs.
3. **Replace the validation totals.** State planning 23/23, WP01 23/23, WP02 22/22, global 9/9, total 77/77 (or 45/45 for WP01+WP02). Remove 28/28, 6/6, 22, 37 and the non-existent 21/22 FAIL; correct the WP02 report's 20-check label. Do not cite 38 as a validation count.
4. **Rebuild the Phase 2 reconciliation.** Use the 75-claim Phase 2 matrix; restore CLM-0047/0048 and the 18 later claims or explicitly define the subset. Re-link every claim to a matching evidence row; remove the 34 satellite-domain rows; do not mark a claim CONFIRMED without an evidence ID. Correct FINAL §4.1/§4.2 and summary §5, which claim CLM-0001/0046 upgrades that the register does not support and say 9 claims while listing 10.
5. **Rewrite SaveGame claims.** Apply `05_SAVEGAME_CLAIM_CONSISTENCY.csv`: keep the call-chain/byte-write/SavePackage claims; mark per-property/file/identity/inventory/order unresolved; strike the `投资`, `satellite`, `SaveString` and "executive binding ensures order" statements.
6. **Rewrite lifecycle claims.** Apply `06_NATIVE_LIFECYCLE_CLAIM_CONSISTENCY.csv`: label every claim as dispatch site, script body, call site, or runtime sequence; qualify "+0x110" as native `PostBeginPlay`; make "Controller destruction destroys PRI" conditional; keep the Destroyed branch and LostChild out-param unresolved.
7. **Regenerate the register CSVs and `ride_23`.** Fix the 28 malformed rows, add the missing changelog column, rebuild the master register as an evidence-to-claim register (or rename it), regenerate `ride_23` from actual SHA-256 values, and remove directory/typo entries.
8. **Fix the unresolved register semantics.** Separate the 7 true UNRESOLVED items from the 23 pending-speculation placeholders and 2 lowercase "speculation" rows; correct the 26/6 workstream distribution or state what population it describes.
9. **Record the retrospective audit date.** Keep the historical 2025-12-01 dates but add the 2026-12-07 closure-audit date and do not describe the audit as contemporaneous with the work.
10. **Correct the disassembly hash and add consistency checks.** Replace FINAL §5.2's `dec13516e15...` with the actual `97a3b48c...`. Extend global integrity to validate report counts against the inventory, evidence IDs against the registers, claim texts against the Phase 2 matrix, and register CSV widths. A 9/9 environment pass is not a closure-consistency pass.

---

## 13. Closure Verdict

### 13.1 What stands

- The WP01 and WP02 research artifacts are present, structurally valid at the workstream level, and traceable.
- The 97 evidence rows are unique; 81 are CONFIRMED, 5 PARTIALLY_CONFIRMED, 11 UNRESOLVED.
- All 45 WP01/WP02 validation checks and all 23 planning checks pass; all 9 global-integrity checks pass.
- The protected binary and database are unchanged; no game process ran; no `.usa` file was created or read.
- The WP01/WP02 reports correctly describe their own evidence limits and Phase 2 relationships.

### 13.2 What does not stand

- The 93/96 deliverable total, the 89/50/58 evidence totals, the 22/28/37/6 validation totals, and the "21/22 with 1 FAIL" narrative; the WP02 report's 20-check/9-file labels and summary §2's 41-row/12-file claims.
- The 57-claim Phase 2 reconciliation, the 34 satellite-domain rows, and the "17 CONFIRMED" headline as currently evidenced.
- The "executive SaveGame binding ensures order," "SaveString serializes 投资/satellite," and unconditional "Controller destruction destroys PRI" claims.
- `ride_23` as an integrity manifest, the register CSVs as schema-conformant records, and FINAL §5.2's disassembly hash prefix.

### 13.3 Final status

```
WP01: CLOSED_WITH_UNRESOLVED_EVIDENCE
WP02: CLOSED_WITH_UNRESOLVED_EVIDENCE
PHASE3_0_PLANNING: PASS
EVIDENCE_ACCOUNTING: FAIL (reporting layer)
VALIDATION_ACCOUNTING: FAIL (reporting layer)
SAVEGAME_CLAIM_CONSISTENCY: FAIL (overclaims)
NATIVE_LIFECYCLE_CLAIM_CONSISTENCY: PARTIAL (layer conflation)
PHASE3_2_CLOSURE_STATUS: CLOSED_WITH_UNRESOLVED_EVIDENCE
REPORT_INTERNAL_CONSISTENCY: FAIL
CLOSURE_PACKAGE: NONCONFORMANT — ERRATA REQUIRED
PHASE3_3: NOT STARTED
NEW_PHASE_512_AUTHORIZATION: NOT REQUESTED
```

The closure should remain `CLOSED_WITH_UNRESOLVED_EVIDENCE` for the research work, but the **authoritative closure record must be corrected** before it is used as the basis for any later phase. The 40-file inventory, 97 evidence rows, 77 validation checks, 55-row register (to be rebuilt from the 75-claim Phase 2 matrix), and 2/22 `ride_23` result are the reconciled facts.

---

## 14. Audit Artifact Index

| Artifact | Contents |
|---|---|
| `PHASE3_CLOSURE_CONSISTENCY_REPORT.md` | This report |
| `01_DELIVERABLE_RECONCILIATION.csv` | 40 actual files + 7 claimed-missing files; hashes, sizes, line counts, Appendix A status |
| `02_CLAIMED_VS_ACTUAL_COUNTS.csv` | 27 headline metrics with claimed/actual values and verdicts |
| `03_EVIDENCE_ACCOUNTING.csv` | 44 rows: totals, certainty counts, category distribution and traceability coverage |
| `04_VALIDATION_ACCOUNTING.csv` | 16 rows: planning/WP01/WP02/global validation reconciliation |
| `05_SAVEGAME_CLAIM_CONSISTENCY.csv` | 14 SaveGame claims split into supported/partial/unresolved/unsupported |
| `06_NATIVE_LIFECYCLE_CLAIM_CONSISTENCY.csv` | 20 lifecycle claims split by dispatch/call/script/runtime layer |
| `07_TERMINOLOGY_AND_CONFORMANCE.csv` | 12 terminology findings + 20 structural/traceability findings |
| `CLOSURE_AUDIT_MANIFEST.sha256` | SHA-256 manifest of the eight files above |

The audit was read-only with respect to the historical Phase 3 record; no historical file was overwritten.
