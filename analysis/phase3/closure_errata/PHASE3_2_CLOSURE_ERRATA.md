# Phase 3.2 Closure Errata

**Errata date:** 2026-12-07  
**Scope:** Phase 3.2 reporting, accounting, claim mapping, terminology, and status reconciliation  
**Mode:** Read-only source inspection; no game execution; no `.usa` file access; no Phase 3.3 work  
**Governing principle:** Correct the reporting layer without rewriting research history. Preserve unresolved mechanisms as unresolved.

---

## 1. Purpose and Authority

This errata corrects the Phase 3.2 closure record. It was authorized as a separate correction layer after the prior closure audit found that the underlying workstreams were closed with unresolved evidence but the reporting and reconciliation layer was nonconformant.

The errata does five things:

1. Reconciles the 40 actual historical files and the 7 claimed-missing WP01 filenames.
2. Reconciles the 97 evidence records, the 77 recorded validation checks, and the 55-row Phase 3 register against the 75-claim Phase 2 matrix.
3. Rechecks the 22-entry `ride_23` manifest without inventing corrections.
4. Splits SaveGame into ten independent mechanisms and native lifecycle into explicit evidence layers.
5. Publishes one status vector that separates corrected reporting from unresolved research.

This errata does **not**:

- create, delete, rename, move, or rewrite a historical artifact;
- recreate a missing deliverable;
- declare an unresolved mechanism resolved;
- authorize Phase 3.3;
- request `NEW_PHASE_512` authorization;
- open a `.usa` file or run the game.

Authority is limited to the new directory `analysis/phase3/closure_errata/`. All protected inputs remain read-only.

## 2. Scope and Protected Inputs

The historical Phase 3 inventory is **40 files / 351,172 bytes**:

| Group | Files | Bytes | Protected status |
|---|---:|---:|---|
| Phase 3 root, `FINAL_PROGRESS_REPORT.md` | 1 | 23,416 | Read-only |
| `planning/` | 9 | 46,265 | Read-only |
| `workstreams/P3-WP01-player-state-persistence/` | 11 | 116,923 | Read-only |
| `workstreams/P3-WP02-native-actor-lifecycle/` | 11 | 95,904 | Read-only |
| `verification_register/` | 7 | 67,401 | Read-only |
| `global_integrity/` | 1 | 1,263 | Read-only |
| **Total** | **40** | **351,172** | |

The protected non-report inputs are:

| Input | SHA-256 |
|---|---|
| `game/POSTAL 2/System/postal2-bin` | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` |
| `database/postal2_reverse.sqlite3` | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` |
| `/tmp/opencode/postal2_disasm.txt` | `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151` |

The prior workstream directories, planning directory, verification register, global-integrity directory, root final report, closure audit, and Phase 2 final architecture are protected history. The errata writes only the eleven files enumerated in section 16.

## 3. Method and Evidence Hierarchy

Mapping and reconciliation use the following order. Text similarity is the **last** test, not the first.

1. **Hash and byte identity** — artifact SHA-256 and size.
2. **Locator identity** — package/class/function/line, ELF VA, vtable slot, FName global, or SQL locator.
3. **Identifier identity** — evidence ID, trace ID, validation ID, register claim ID.
4. **Semantic identity** — proposition, subsystem, and mechanism.
5. **Text similarity** — only after the four higher layers fail to resolve a candidate.

Three denominator distinctions are kept separate throughout:

- **Raw records** — physical evidence or validation rows.
- **Unique IDs** — distinct `evidence_id` or `check_id` values.
- **Unique source records** — distinct `(source_artifact, source_sha256)` pairs.

A raw-record total is not a unique-source total. A recorded `PASS` is not an independent re-execution. An ID collision is not a semantic mapping.

## 4. Preservation Gate

The preservation gate passed before and after errata generation:

| Manifest / control | Result |
|---|---|
| `closure_audit/CLOSURE_AUDIT_MANIFEST.sha256` | 8/8 verified |
| `workstreams/P3-WP01-player-state-persistence/P3_WP01_SHA256_MANIFEST.sha256` | 10/10 verified |
| `workstreams/P3-WP02-native-actor-lifecycle/P3_WP02_SHA256_MANIFEST.sha256` | 10/10 verified |
| `planning/PHASE3_PLANNING_SHA256_MANIFEST.sha256` | 8/8 verified |
| `phase2_final_architecture/PHASE2_FINAL_ARCHITECTURE_SHA256_MANIFEST.sha256` | 24/24 verified |
| `verification_register/ride_23` | 2/22 verified; historical defect preserved |
| 40 historical files vs closure-audit baseline | 40/40 SHA-256 and size matches |

The `ride_23` result of 2/22 is a property of the historical register, not a change introduced by this errata. The exact original strings are preserved in `05_RIDE23_RECONCILIATION.csv`; no historical line was edited.

Environment checks at baseline and at final validation: **0** `.usa` files, **0** running game processes, **0** Phase 3.3 artifacts. The protected binary, database, and disassembly hashes match the values in section 2.

## 5. Historical Source Inventory

The inventory is derived from the filesystem, not from the historical report's 93/96 claim. The 40 files are the complete protected Phase 3.2 set. Their hashes and byte sizes are recorded in `01_DELIVERABLE_STATUS_RECONCILIATION.csv`.

| Group | Count | Reconciliation role |
|---|---:|---|
| Root final report | 1 | Executive reporting layer |
| Planning | 9 | Scope, method, dependency, acceptance, source inventory, validation |
| WP01 | 11 | Save/load request, serialization, identity, restoration, evidence, validation |
| WP02 | 11 | Spawn, destruction, possession, PRI/GRI, evidence, validation |
| Verification register | 7 | Changelog, dependency, reconciliation, unresolved, master, summary, `ride_23` |
| Global integrity | 1 | Environment/hash checks |
| **Total** | **40** | |

The historical claims of **93** files (FINAL line 393) and **96** files (executive summary) are not derivable from any table and are withdrawn. The errata denominator is **40/40 actual files**.

## 6. Deliverable Inventory Reconciliation

`01_DELIVERABLE_STATUS_RECONCILIATION.csv` has exactly **47 records**:

- **40 `ACTUAL_FILE`** records, each with current SHA-256, byte size, physical line count, appendix path status, and appendix count basis.
- **7 `CLAIMED_MISSING_FILE`** records, each classified with one of the authorized categories.

Missing-item classification:

| Classification | Count | Items |
|---|---:|---|
| `FILENAME_NOT_FOUND` | 5 | `01_P3_WP01_SCOPE_INVENTORY.csv`, `02_P3_WP01_TARGETS.csv`, `03_P3_WP01_SOURCE_INVENTORY.csv`, `05_P3_WP01_BOOKKEEPING.csv`, `06_P3_WP01_PRIORITIES.csv` |
| `ALTERNATE_LOCATION_FOUND` | 2 | `04_P3_WP01_MANIFEST.csv` -> `P3_WP01_SHA256_MANIFEST.sha256` (10 entries, text); `07_P3_WP01_VALIDATION.csv` -> `09_P3_WP01_VALIDATION.csv` (23 checks, all PASS) |
| `PATH_NOT_FOUND` | 0 | — |
| `NOT_A_DELIVERABLE` | 0 | — |
| `HISTORICAL_REFERENCE_ONLY` | 0 | — |
| `NOT_VERIFIABLE` | 0 | — |

The two alternates are **not equivalent** to the claimed CSV names. The manifest alternate is a text-format manifest with 10 entries, not the claimed 8-path/8-hash CSV. The validation alternate has 23 checks, not the claimed 6. They are recorded as functional locations, not as recreations of the missing files.

Appendix count reconciliation:

| Artifact | Appendix claim | Actual count | Basis | Match |
|---|---:|---:|---|---|
| `planning/PHASE3_VERIFICATION_STRATEGY.md` | 1,354 lines | 100 lines | physical lines | NO |
| `verification_register/PHASE3_PHASE2_CLAIM_RECONCILIATION.csv` | 57 | 55 data rows (56 physical lines) | data rows | NO |
| `verification_register/PHASE3_VERIFICATION_MASTER_REGISTER.csv` | 13 | 24 data rows | data rows | NO |
| `workstreams/P3-WP01-.../P3_WP01_PLAYER_STATE_PERSISTENCE_REPORT.md` | 2,872 lines | 319 lines | physical lines | NO |
| `workstreams/P3-WP01-.../P3_WP01_SHA256_MANIFEST.sha256` | 12 entries | 10 entries | physical lines | NO |
| `workstreams/P3-WP02-.../P3_WP02_NATIVE_ACTOR_LIFECYCLE_REPORT.md` | 3,687 lines | 229 lines | splitlines (228 newline terminators; no trailing newline) | NO |
| `workstreams/P3-WP02-.../P3_WP02_SHA256_MANIFEST.sha256` | 9 entries | 10 entries | physical lines | NO |

Twelve artifacts have appendix counts that match; 21 have no appendix count claim; 7 do not match. Absence of a file is recorded as absence. The errata does **not** claim deletion, because the available evidence cannot distinguish "never created" from "removed before the preservation baseline".

## 7. Evidence Accounting

The authoritative evidence denominator is **97 raw rows**:

| Scope | Raw rows | CONFIRMED | PARTIALLY_CONFIRMED | UNRESOLVED |
|---|---:|---:|---:|---:|
| WP01 | 47 | 41 | 1 | 5 |
| WP02 | 50 | 40 | 4 | 6 |
| **Total** | **97** | **81** | **5** | **11** |

Integrity checks:

- **97/97** evidence IDs are unique; there are no duplicate IDs and no WP01/WP02 ID overlap.
- **97/97** `(source_artifact, locator)` records are unique.
- The 97 rows resolve to **39 unique source records** (artifact + SHA-256): 22 WP01 + 18 WP02 - 1 shared source.
- **46/97** rows cite the shared source `game/POSTAL 2/System/postal2-bin` (17 WP01 + 29 WP02).
- **64/97** rows cite a source record used by more than one row; **33/97** cite a single-use source record.

Evidence-category distribution (all 97 raw rows):

| Category | Rows |
|---|---:|
| `SCRIPT_DIRECT` | 40 |
| `NATIVE_DISPATCH_DIRECT` | 13 |
| `BINARY_DIRECT` | 12 |
| `PROPERTY_DECLARATION` | 8 |
| `CALLSITE_DIRECT` | 5 |
| `UNRESOLVED` | 5 |
| `INFERRED_DEPENDENCY` | 4 |
| `SERIALIZATION_DIRECT` | 3 |
| `DESERIALIZATION_DIRECT` | 3 |
| `OBJECT_CREATION_DIRECT` | 2 |
| `OBJECT_DESTRUCTION_REQUEST` | 1 |
| `STATE_TRANSITION_DIRECT` | 1 |
| **Total** | **97** |

### Origin of the 89 figure

The historical **89** is not an alternative valid total. It is **41 + 48**:

- **41** is the WP01 **CONFIRMED** subset, not the 47 WP01 row total.
- **48** is a stale WP02 row total; the current WP02 file has **50** rows.
- **41 + 48 = 89**; the actual total is **47 + 50 = 97**.

The errata therefore reports **97/97 raw rows**, **81/81 CONFIRMED rows**, **5/5 PARTIALLY_CONFIRMED rows**, and **11/11 UNRESOLVED rows**. It does not force 89 to equal 97.

## 8. Validation Accounting

The historical validation denominator is **77 recorded checks**:

| Scope | Checks | Recorded PASS | Independently reproduced | Recorded only | Not verifiable | Vacuous / scope gap |
|---|---:|---:|---:|---:|---:|---:|
| Planning | 23 | 23 | 14 | 9 | 0 | 0 |
| WP01 | 23 | 23 | 19 | 4 | 0 | 0 |
| WP02 | 22 | 22 | 18 | 2 | 0 | 2 |
| Global | 9 | 9 | 7 | 0 | 2 | 0 |
| **Total** | **77** | **77** | **58** | **15** | **2** | **2** |

The 77 rows have **77 unique check IDs** but only **51 unique check descriptions**. Twenty-one descriptions repeat, accounting for 26 extra rows. Therefore **77 recorded checks are not 77 independent semantic checks**. The WP01 + WP02 core is **45** checks; WP01 + WP02 + global is **54** checks.

The independent reproduction column is an errata assessment, not a historical status:

- **58/77** checks were reproduced from their source artifacts.
- **15/77** are recorded only; they were not independently re-executed in this layer.
- **2/77** (`GLOBAL-CORE-08`, `GLOBAL-CORE-09`) are manual/vague statements that cannot be independently reproduced.
- **1/77** (`P3-WP02-V20`) is vacuous: "0 cited; 0 dangling" because no matrix evidence references were found.
- **1/77** (`P3-WP02-V21`) has a scope gap: it reports 9/9 while the manifest has 10 entries including the WP02 report.

The historical count claims do not agree with the files:

- WP01 report claims **28/28** and also **6/6**; the actual file has **23/23** checks.
- WP02 report claims **20** checks; the actual file has **22/22**.
- WP02 report claims **9** non-manifest deliverables; the actual manifest has **10** entries.
- `P3-WP02-V21` claims **9/9**; the manifest has **10/10**.
- **38** is the Appendix A line-count claim for the missing `02_P3_WP01_TARGETS.csv`. It is **not** a validation-check total. The only `38/38` in validation is the Integration C manifest size in planning `P3V-015`/`P3V-021`.
- The `22` headline is only the WP02 count, not the total. The `37` core count uses a stale WP01 count of 6.

All 77 recorded rows say `PASS`; there is no recorded `FAIL`. That does **not** establish 77 independent passes, because 26 rows are non-first occurrences of repeated descriptions and 15 rows were not re-executed.

## 9. Phase 2 Claim Semantic Mapping

The denominator mismatch is structural:

- Phase 2 matrix: **75 claims**.
- Phase 3 register: **55 rows**.
- Phase 2 claim IDs absent from the register: **20** (`CLM-0047`, `CLM-0048`, and `CLM-0058` through `CLM-0075`).
- Exact text matches between the 55 register rows and the 75 Phase 2 claims: **0/55**.

`04_PHASE2_CLAIM_SEMANTIC_MAPPING.csv` uses a **75-row claim-centric edge table**. Every Phase 2 claim has a disposition, and all **55/55** register rows are represented exactly once. One-to-many and many-to-one relations are explicit.

Claim dispositions:

| Disposition | Count | Meaning |
|---|---:|---|
| `MAPPED` | 6 | A supported semantic mapping exists |
| `PARTIALLY_MAPPED` | 5 | Only part of the proposition is supported |
| `UNMAPPED_ID_COLLISION` | 49 | Same ID, different proposition; no safe semantic mapping |
| `UNMAPPED_NO_REGISTER_ROW` | 15 | No register row and no safe alternative mapping |
| **Total** | **75** | |

Register-row dispositions (the 55 rows represented inside the 75-row table):

| Disposition | Count |
|---|---:|
| `ID_COLLISION_ONLY` | 46 |
| `MAPPED_TO_OTHER_ID` | 6 |
| `MAPPED_SAME_ID` | 1 |
| `PROCEDURAL_ITEM` | 2 |
| **Total register rows** | **55** |

Separately, **20/75** Phase 2 claims have no register row. Fifteen are `UNMAPPED_NO_REGISTER_ROW`; five are mapped or partially mapped through another register row's evidence.

Mapping confidence is deliberately conservative: **9 HIGH, 5 MEDIUM, 3 LOW, 58 NONE**. The 49 ID collisions are not counted as mappings. The 2 procedural register items are not treated as claims.

Representative corrections:

- Register `CLM-0049` (E028: Pawn.Destroyed -> Controller.PawnDied) maps to Phase 2 `CLM-0054`, not Phase 2 `CLM-0049`.
- Register `CLM-0050` (E039: PRI.Destroyed -> RemovePRI before super) and `CLM-0052` (E040: RemovePRI body) support Phase 2 `CLM-0004`/`CLM-0014`.
- Register `CLM-0051` (E024: AActor::Destroy negative scan) supports Phase 2 `CLM-0064`/`CLM-0065`, with timing still unresolved.
- Register `CLM-0002` cites E002 (action-slot routing), which supports Phase 2 `CLM-0056`/`CLM-0057`/`CLM-0058`; it does not support the register's own save-data wording.
- Register `CLM-0046` is the one same-ID match, but only partially: E010 proves a slot-class byte write and filename construction, not the script intrinsic bridge. Phase 2 `CLM-0046` remains inferred/excluded.

Register quality is not repaired by the mapping table. Of 55 rows, **43** have no evidence ID; the status distribution is **33 `UNRESOLVED`, 17 `CONFIRMED`, 2 `PARTIALLY_CONFIRMED`, 2 `NOT_AUTHORIZED`, 1 `INFERRED`**. Nine of the 17 `CONFIRMED` rows have no evidence ID. **34** rows use satellite-domain vocabulary absent from the Phase 2 matrix and source evidence (29 `UNRESOLVED`, 5 `CONFIRMED`).

The mapping is **partial**, not a full reconciliation. It corrects the ID-based cross-links without pretending that the register is a faithful Phase 2 projection.

## 10. `ride_23` Reconciliation

`05_RIDE23_RECONCILIATION.csv` has exactly **22 rows**, one per original line. All 22 `original_line` values are byte-for-byte identical to the historical file.

| Status | Count | Meaning |
|---|---:|---|
| `VERIFIED` | 2 | Recorded digest reproduces from the current file |
| `NOT_VERIFIED` | 17 | Recorded digest does not match current content |
| `LOCATOR_NOT_VERIFIABLE` | 2 | Directory entry or typo path has no file content to hash |
| `SOURCE_MISSING` | 1 | Recorded path does not exist |
| **Total** | **22** | |

Only **2/22** entries verify:

- `database/postal2_reverse.sqlite3` — SHA-256 matches.
- `game/POSTAL 2/System/postal2-bin` — SHA-256 matches.

The **17 hash mismatches** comprise six `.uc` files (`SaveGame.uc`, `LoadGame.uc`, `Pawn/Died.uc`, `PRI/Destroyed.uc`, `Controller/Destroyed.uc`, `GameInfo/Login.uc`), the planning strategy, the verification summary, both workstream reports, both workstream manifests, and all five register CSVs. Current SHA-256 values are recorded for every existing file; no historical digest was rewritten.

The three non-file entries are:

- `decompiled_functions/Postal2Game/P2GameInfoSingle` — a directory, recorded with a 40-hex digest; no file content exists to hash.
- `Actor/Destro yed.uc` — a typo path containing a space; the observed file is `Actor/Destroyed.uc`, but the recorded path does not resolve.
- `PH3PLAN-V01.lua` — no file at the recorded path.

The errata preserves the defect. It does not regenerate `ride_23`, replace a digest, or claim the missing path was deleted.

## 11. SaveGame Executive Binding

`06_SAVEGAME_EXECUTIVE_BINDING_STATUS.csv` contains exactly **ten independent mechanisms**. The ten-row split prevents a script call, a native call edge, a serializer invocation, a byte write, and a file outcome from being collapsed into one "save" claim.

| # | Mechanism | Evidence layer | Mechanism status |
|---:|---|---|---|
| 1 | Script save request | Script request | `CONFIRMED_SCRIPT_ONLY` |
| 2 | Action-slot routing | Script routing | `CONFIRMED_SCRIPT_ONLY` |
| 3 | Console SAVEGAME dispatch to `UGameEngine::SaveGame` | Native call site | `CONFIRMED_AT_CALLSITE` |
| 4 | `PreSaveGame` dispatch | Native dispatch | `PARTIALLY_CONFIRMED` |
| 5 | `SavePackage` / `ULinkerSave` invocation | Serialization invocation | `CONFIRMED_AT_INVOCATION` |
| 6 | Filename and slot-class byte encoding | Data encoding | `CONFIRMED_AS_ENCODING` |
| 7 | `PostSaveGame` dispatch | Native dispatch | `PARTIALLY_CONFIRMED` |
| 8 | Return/result signal | Result signal | `UNRESOLVED` |
| 9 | File creation and loadability | File lifecycle | `NOT_VERIFIED` |
| 10 | Executive binding and execution order | Executive binding | `OVERSTATED` |

The ten mechanisms are an **evidence-layer index**, not a runtime order. Script naming and call-site position do not establish native execution order.

Key findings:

- **Binding claim:** FINAL line 61 says the "executive SaveGame binding ensures slot execution order via vtable +0xe0 from UGameEngine." E008 proves only an indirect call edge through vtable `+0xe0` to `0x81d6420`. No executive binding object, slot-selection algorithm, priority, queue, or ordering guarantee was decoded.
- **Order status:** one mechanism has an unsupported order claim (`SG2-10`), one is unresolved, four have binary-site order only, one has script source order only, and three have no order claim. **0/10** mechanisms have runtime order evidence.
- **Success status:** **0/10** mechanisms have a verified save outcome. Nine are `NOT_VERIFIED`; the tenth (`SG2-08`) has a stored boolean whose meaning is unresolved. A call site, a serializer invocation, a filename, or a returned bool is not a successful save.
- **Pre-save array:** E009 proves a loop and `ProcessEvent` site, but the array identity/membership at `UGameEngine+0x110` is not resolved. The WP01 report itself calls full actor membership `PARTIALLY_CONFIRMED`; the evidence CSV's broader wording is corrected here.
- **Post-save array:** E014 proves a flush and a `PostSaveGame` dispatch site; it does not prove "the same array" membership or that any handler executed.
- **Serializer scope:** E011/E012/E013 prove invocation of `SavePackage`, construction of `ULinkerSave`, and a call to `UObject::Serialize`; E042 leaves the per-property path unresolved.
- **Byte write:** E010 proves `"%s/Save%i.usa"` and byte values `0x5`/`0x6`/`0x7` at `LevelInfo+0x3d4` for slots 20/21/22. It does not prove the byte's meaning, file open/write, file content, or loadability.
- **File:** E043 confirms no direct evidence of a `.usa` file's existence, content, or load compatibility. The load-path evidence (E028-E041) proves a structural path, not a successful file operation.

The correct executive wording is: **"The SAVEGAME branch reaches `UGameEngine::SaveGame` through vtable `+0xe0`; the binding remains unresolved and no slot execution order is established."** The phrases "executive SaveGame binding ensures order", "SaveString serializes ...", and "save file exists" are withdrawn.

## 12. Native Lifecycle Claim Reconciliation

`07_NATIVE_LIFECYCLE_CLAIM_RECONCILIATION.csv` contains **30 claims**, each scored across distinct layers: direct call, native dispatch, event dispatch, callback, order, receiver/context, destruction request, completed destruction, reference cleanup, and object-lifetime semantics.

Layer totals:

- **Native dispatch:** 13/30 proven at a site, 2 unresolved, 14 not applicable, 1 proven at a call site.
- **Event dispatch:** 9/30 proven at a site, 1 not proven in the scanned body, 20 not applicable.
- **Callback:** 9/30 not observed, 9/30 proven only as a script/native body, 2 partial, 1 unresolved, 9 not applicable.
- **Completed destruction:** **0/30 proven**; 15 explicitly `NOT_PROVEN`, 1 partial, 1 unresolved, 12 not applicable, and 1 records a call site without deallocation.
- **Destruction request:** 3/30 proven as a request, 12 partial, 2 conditional, 1 unresolved, 12 not applicable.

The central distinctions are:

- **Spawn sites are not runtime sequence.** E002-E009 establish ordered dispatch sites for `PreBeginPlay`, `BeginPlay`, `PostBeginPlay`, native `+0x110`, and `SetInitialState`; `bDeleteMe` checks can abort between them. The five-stage sequence is a binary-site order, not proof that every spawn executed every handler.
- **`+0x110` is not `SetInitialState`.** For the base `AActor` vtable, `+0x110` resolves to `AActor::PostBeginPlay`; subclass overrides remain unresolved.
- **The constructor call is not the script bridge.** E010 proves a direct `ULevel::SpawnActor` call inside `ULevel::ULevel`; E011/E044 leave the script `Spawn` intrinsic bridge unresolved.
- **Destroy request is not completed destruction.** E012/E013/E014 prove the script `Destroy` request routes through `AActor::execDestroy` to `ULevel::DestroyActor`. E021-E024 prove `bDeleteMe`, `ConditionalDestroy`, `AActor::Destroy`, touching-reference cleanup, Karma termination, and `UObject::Destroy` calls. None proves deallocation, reference-complete cleanup, or object death.
- **`AActor::Destroy` does not dispatch the script `Destroyed` event in the scanned body.** The negative scan finds no `ProcessEvent`/`FindFunctionChecked`; an indirect helper is not fully excluded. "Never" is not claimed.
- **`DestroyActor` dispatch sites are not unconditional execution.** E019 proves the `Destroyed` string/global and `ProcessEvent` site; E049 leaves the branch condition unresolved. E020 proves the `LostChild` site and out-parameter; the handler and out-parameter identity remain unresolved.
- **`PostScriptDestroyed` is a callback body.** E017/E018/E050 prove the virtual call site and the `APlayerController` body that destroys `PlayerInput`, `AdminManager`, and `CheatManager`; field names come from the debug layout, and execution for a given actor was not observed.

### PRI / Controller correction

The historical claim "Controller destruction destroys the PRI" is **overstated**. `Controller/Destroyed.uc` lines 12-16 contain a role guard that exits before the PRI block. Under the standard inequality reading of `__NFUN_150__` (`Role != ROLE_Authority`), the PRI block is on the authority path; the helper polarity is not independently decoded here.

Within the PRI block:

- `PlayerReplicationInfo.Team.RemoveFromTeam(self)` is called only inside an inner guard (source-level `!bOnlySpectator && Team != none`; helper semantics are not fully re-decoded).
- `PlayerReplicationInfo.__NFUN_279__()` is called whenever `PlayerReplicationInfo != none`.
- `__NFUN_279__` is **not symbolically resolved as `Destroy()`**. Its many call sites are destroy-like, but identity and side effects remain unresolved.
- `PRI.Destroyed` does call `GRI.RemovePRI(self)` in its script body, before `super(Actor).Destroyed`. `RemovePRI` searches `PRIArray` and removes the matching entry. Removing an array entry is not destroying the PRI object.
- The complete chain `Controller.Destroyed -> PRI.__NFUN_279__() -> PRI.Destroyed -> GRI.RemovePRI -> PRIArray.Remove` is a **source-level composition**, not an observed runtime sequence.

The required wording is: **"Controller.Destroyed contains a role guard, a conditional `Team.RemoveFromTeam(self)` call, and a `PRI.__NFUN_279__()` call whenever PRI is non-null. Whether `__NFUN_279__` is Destroy, the helper/guard semantics, and runtime execution remain unresolved."**

## 13. Terminology and Corruption Preservation

Nine CJK token occurrences remain across eight historical lines. Seven distinct tokens are preserved verbatim:

| Token | Occurrences | Historical lines |
|---|---:|---|
| `投资` | 3 | `FINAL_PROGRESS_REPORT.md` 63, 210; `PHASE3_VERIFICATION_SUMMARY.md` 139 |
| `投资项目` | 1 | `PHASE3_PHASE2_CLAIM_RECONCILIATION.csv` line 3 |
| `课程` | 1 | `FINAL_PROGRESS_REPORT.md` 109 |
| `盘点` | 1 | `FINAL_PROGRESS_REPORT.md` 289 |
| `之和` | 1 | `FINAL_PROGRESS_REPORT.md` 289 |
| `們` | 1 | `FINAL_PROGRESS_REPORT.md` 423 |
| `夜晚` | 1 | `PHASE3_EVIDENCE_CHANGELOG.csv` line 11 |
| **Total** | **9** | **8 lines** |

These are quotations of historical corruption, not new corruption introduced by the errata. The errata does **not** invent corrections or translations. Where the historical text is quoted, it is quoted exactly; no token is silently normalized.

Other terminology corrections:

- **"satellite"** appears in 34 register rows and in narrative claims, but **0** times in the Phase 2 claim matrix, decompiled source, or WP evidence rows. The satellite claim family is unsupported and is not used in closure.
- **"SaveString"** is not an evidenced serializer. The evidenced invocation is `UObject::SavePackage` -> `ULinkerSave` -> `UObject::Serialize`.
- **"executive SaveGame binding"** is not a symbol, field, or decoded structure in the evidence. The concrete edge is `UGameEngine` vtable `+0xe0` -> `0x81d6420`.
- **"Short@Path"** has no symbol in the source or evidence. The evidenced subject is action-slot routing (E002-E006).
- **93/96 files**, **89 evidence rows**, **22 validation checks**, **28/28**, **6/6**, **20**, **9**, and **38** (the missing-file line-count claim, not a validation total) are historical reporting figures that do not match the current artifacts. They are corrected by sections 6-8, not by rewriting the historical files.

## 14. Status Reconciliation

`08_PHASE3_2_FINAL_STATUS.csv` contains thirteen separate status fields, one row:

| Field | Status | Basis |
|---|---|---|
| `HISTORICAL_SOURCE_PRESERVATION` | `PASS` | 40/40 historical hashes/sizes match; five manifests verify; protected hashes unchanged |
| `DELIVERABLE_INVENTORY_RECONCILIATION` | `CORRECTED_BY_ERRATA` | 47/47 records classified: 40 actual + 7 missing |
| `EVIDENCE_ACCOUNTING` | `CORRECTED_BY_ERRATA` | 97/97 raw rows, 81/5/11 certainty, 39 source records |
| `VALIDATION_ACCOUNTING` | `CORRECTED_BY_ERRATA` | 77/77 records accounted; count and scope defects documented |
| `PHASE2_CLAIM_MAPPING` | `PARTIAL` | 75/75 claim dispositions, but only 6 mapped + 5 partial; 49 collisions; 20 absent from the register, 15 unmapped no-row |
| `RIDE23_RECONCILIATION` | `CORRECTED_BY_ERRATA` | 22/22 original lines preserved; 2 verified, 17 mismatched, 3 locator issues |
| `SAVEGAME_CLAIM_CONSISTENCY` | `CORRECTED_BY_ERRATA` | 10/10 mechanisms separated; binding/order claim withdrawn |
| `NATIVE_LIFECYCLE_CLAIM_CONSISTENCY` | `CORRECTED_BY_ERRATA` | 30/30 claims layer-scored; conditional PRI cleanup preserved |
| `WP01_STATUS` | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | Preserved from the closure audit; 5 unresolved WP01 evidence rows |
| `WP02_STATUS` | `CLOSED_WITH_UNRESOLVED_EVIDENCE` | Preserved from the closure audit; 6 unresolved WP02 evidence rows |
| `CLOSURE_REPORTING_CONFORMANCE` | `PARTIAL` | Reporting defects corrected in the errata layer; historical reports and register remain nonconformant, and mapping is incomplete |
| `PHASE3_2_ERRATA_STATUS` | `CORRECTED_BY_ERRATA` | The errata deliverable set is complete and validated |
| `PHASE3_3_AUTHORIZATION_STATUS` | `FAIL` | The Phase 3.3 authorization gate is not satisfied; no authorization was granted and no Phase 3.3 work was started |

`FAIL` on `PHASE3_3_AUTHORIZATION_STATUS` means the authorization gate is closed, not that the errata failed. The errata does not request or imply `NEW_PHASE_512` authorization.

`CLOSURE_REPORTING_CONFORMANCE` is `PARTIAL`, not `PASS`, because:

- 49/75 Phase 2 claims remain ID collisions with no safe semantic mapping;
- 20/75 Phase 2 claims have no register row; 15 of those remain unmapped;
- 20/75 Phase 2 claim IDs are absent from the register;
- 15/77 validation checks were not independently re-executed;
- 2/77 are not verifiable, 1 is vacuous, and 1 has a scope gap;
- the historical reports and register files remain unchanged and therefore remain nonconformant.

## 15. Limitations and Unresolved Items

The errata is complete as a reporting correction. It is not a new research phase, and it does not fill the following gaps:

- **No runtime access.** No game process was started and no save was loaded. Runtime execution, ordering, success, and object lifetime are not observed.
- **No save-file access.** No `.usa` file was read or written. File existence, content, loadability, and cross-session restoration remain unverified.
- **No CFG reconstruction.** The SaveGame executive binding, slot selection, priority, and execution order remain unresolved. No order is inferred from event names or script call order.
- **No exhaustive native caller search.** The `RemovePRI` negative result is limited to the extracted Engine source; other packages and native call sites were not exhaustively searched.
- **No symbolic resolution of helper names.** `__NFUN_279__`, `__NFUN_530__`, `__NFUN_150__`, and related decompiler placeholders retain unresolved identities/semantics.
- **Object lifetime is incomplete.** A destruction request, a `bDeleteMe` flag, a `ConditionalDestroy` call, and `UObject::Destroy` are not proof of completed destruction or reference-complete cleanup.
- **Mapping is partial.** 49/75 claims are ID-only collisions; 20/75 have no register row (15 of those remain unmapped); 6/75 are mapped and 5/75 partially mapped. The errata does not force the remaining claims into unsupported matches.
- **Validation reproduction is partial.** 58/77 checks were reproduced; 15 were recorded only; 2 were not verifiable; 1 was vacuous; 1 had a scope gap.
- **Deletion is not claimed.** The seven missing WP01 names are absent, but the evidence cannot distinguish "never created" from "removed before baseline". The two functional alternates are not equivalent to the claimed files.
- **CJK tokens are not translated.** They are preserved as historical corruption. No correction is asserted.

These limitations are not defects in the errata. They are the remaining research boundary that the `CLOSED_WITH_UNRESOLVED_EVIDENCE` status is intended to preserve.

## 16. Deliverables and Manifest

The errata output is exactly **11 files**: **10 content files** and **1 manifest**. The manifest covers the ten content files and excludes itself.

| # | File | Type | Rows / role |
|---:|---|---|---|
| 1 | `01_DELIVERABLE_STATUS_RECONCILIATION.csv` | CSV | 47 records: 40 actual + 7 claimed-missing |
| 2 | `02_EVIDENCE_ACCOUNTING_FINAL.csv` | CSV | 97 raw evidence rows + 24 aggregate rows |
| 3 | `03_VALIDATION_ACCOUNTING_FINAL.csv` | CSV | 77 recorded checks + 21 aggregate rows |
| 4 | `04_PHASE2_CLAIM_SEMANTIC_MAPPING.csv` | CSV | 75 Phase 2 claims; 55 register rows represented |
| 5 | `05_RIDE23_RECONCILIATION.csv` | CSV | 22 original lines |
| 6 | `06_SAVEGAME_EXECUTIVE_BINDING_STATUS.csv` | CSV | 10 mechanisms |
| 7 | `07_NATIVE_LIFECYCLE_CLAIM_RECONCILIATION.csv` | CSV | 30 claims |
| 8 | `08_PHASE3_2_FINAL_STATUS.csv` | CSV | 13 status fields, 1 row |
| 9 | `09_PHASE3_2_ERRATA_VALIDATION.csv` | CSV | 49 checks: 46 PASS, 3 NOT_VERIFIABLE, 0 FAIL |
| 10 | `PHASE3_2_CLOSURE_ERRATA.md` | Markdown | This report, 17 sections |
| 11 | `PHASE3_2_CLOSURE_ERRATA_MANIFEST.sha256` | SHA-256 manifest | 10 content entries; excludes itself |

All nine CSVs are UTF-8, have unique headers, parse with Python's `csv` module, and have consistent field counts. IDs are stable within each table. There are no filler rows.

The manifest is generated over the ten content files and verified with `sha256sum -c` from inside `analysis/phase3/closure_errata/`. The expected result is **10/10 OK**.

## 17. Conclusion and Phase 3.3 Authorization

The Phase 3.2 closure record is corrected at the reporting layer:

- The inventory denominator is **40 actual files + 7 claimed-missing names**, not 93/96.
- The evidence denominator is **97 raw rows / 97 unique IDs / 39 unique source records**, not 89.
- The validation denominator is **77 recorded checks / 77 unique check IDs / 51 unique descriptions**, not 22, 28, 6, or 37.
- The Phase 2 mapping denominator is **75 claims / 55 register rows / 20 absent claims / 0 exact text matches**. The table gives every claim a disposition without forcing semantic matches.
- The `ride_23` denominator is **22 entries: 2 verified, 17 hash mismatches, 3 locator failures**.
- SaveGame is **10 mechanisms**, with the executive binding/order claim withdrawn and **0/10** runtime outcomes verified.
- Native lifecycle is **30 claims**, with completed destruction **0/30 proven** and the Controller/PRI cleanup preserved as conditional and unresolved.

Both workstreams remain:

- **WP01 = `CLOSED_WITH_UNRESOLVED_EVIDENCE`**
- **WP02 = `CLOSED_WITH_UNRESOLVED_EVIDENCE`**

The errata status is **`CORRECTED_BY_ERRATA`**. Closure reporting conformance is **`PARTIAL`** because the historical reports and register remain nonconformant and the Phase 2 mapping is incomplete.

**Phase 3.3 is not authorized.** The authorization gate is `FAIL`; no Phase 3.3 work was performed, no `NEW_PHASE_512` authorization was requested, and no `.usa` file or game runtime was accessed. Any next phase requires a separate authorization decision.
