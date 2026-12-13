# GUR-061 — Small-Scope Independent Acceptance

**Project:** POSTAL 2 v5100 Reverse Engineering  
**Program:** Post-Closure Research  
**Audit target:** `analysis/post_closure/gur_061_static_research/` (4 files; target package is read-only for this audit)  
**Audit output root:** `analysis/post_closure/independent_acceptance/GUR-061/`  
**Audit baseline commit:** `99ee886c6c361fe8a5a8a4ca843b476b4574d91f`  
**Audit baseline tree:** `cf3d78a954618b189d1e7f79e85be1c81fc9c5d0`  
**Prior baselines:** `a1b74fee06056aad2641463a7f36b2373ccf69d8` (initial research package), `52d8f89687a8a0f64daf16191cfc8bbf641005ab` (vtable correction)  
**Audit date:** 2026-12-13  
**Mode:** Independent, read-only, bounded static review. No game execution, `.usa` access, runtime/network testing, dynamic injection, fresh UELib extraction, parser/importer modification, global CFG reconstruction, or whole-ELF disassembly dump was performed.

**Overall audit status:** `PARTIAL`  
**Target completion status retained:** `MECHANISM_PARTIAL`  
**GUR-061 retained:** `OPEN_BLOCKED_BY_NATIVE` / disposition `PRESERVED` / notes `Not reconstructed`  
**New blocking FAILs:** `0`  
**New minor findings:** `2` (`F-01`, `F-02`)

---

## 1. Scope and method

This is a small-scope acceptance of the three residual documentation corrections requested after the prior review, plus a focused re-check of the corrected vtable citation and the two status boundaries that must not be upgraded:

1. `UPL-008` must not claim "no UPendingLevel involvement"; it must record only that `SetClientTravel` itself does not write `GPendingLevel`, with downstream `Tick → Browse` unresolved.
2. The report's native-helper heading must be scope-bounded, not an absolute "no native helper exists".
3. `UPL-002` must describe the `Browse` construction branch and its guards, not assert that it is network-only while the single-player URL condition is unresolved.
4. The `[vtable+0xd8]` target must be re-derived independently from the ELF and must resolve to `UGameEngine::Browse`, not `UEngine::edcamMouseControl`.
5. `Q1b` must remain `OPEN` and `NIT-008` must remain `NO_HELPER_LOCATED_WITHIN_REVIEWED_SCOPE`; neither may be silently upgraded.
6. The target package, manifests, protected baselines, GUR-061 row, Phase 3 closure, and sealed PCE-WS-03 packages must be unchanged.

This audit does **not** re-certify every sentence of the research report. It spot-checks the corrected claims and the core native evidence needed to determine whether the corrections are technically supported.

---

## 2. Requested corrections — independent result

| Check | Target | Observed after correction | Result |
|-------|--------|---------------------------|--------|
| RC-01 | `01_UPENDING_LEVEL_CONSTRUCTION.csv`, UPL-008 notes | Note now states: "SetClientTravel itself does not write [Engine+0x118] (GPendingLevel); downstream Tick → Browse (0x81dd631 → 0x81d31a0) and Browse's internal branch conditions are not fully resolved in this research." | **PASS** |
| RC-02 | Report §3 heading | `## 3. Native inventory transfer — no native helper located within reviewed scope` | **PASS** |
| RC-03 | `01_UPENDING_LEVEL_CONSTRUCTION.csv`, UPL-002 notes | Note now describes the construction as a branch inside `UGameEngine::Browse`, guarded by `FURL::IsInternal()`/`GIsClient`, with the single-player URL condition unresolved; the previous "Network download/join path only" text is gone. | **PASS** |
| RC-04 | Residual old phrasing | Repository grep finds no `no UPendingLevel involvement`, no `no native helper exists`, and no `Network download/join path only` in the target package. | **PASS** |
| RC-05 | Report §2 / UPL-010 vtable correction | The report and CSV now use vptr address point `0x847cca8 = 0x847cca0 + 8`; slot `+0xd8` reads `0x847cd80 → 0x081d31a0 (Browse)`; `+0xdc` reads `0x847cd84 → 0x081d6b60 (LoadMap)`. | **PASS** |
| RC-06 | UPL-009 status | UPL-009 now calls `UGameEngine::Browse` and records the unresolved local-URL branch condition; status is `OPEN`. | **PASS** |
| RC-07 | Q1b status in report §5 | Q1b remains `OPEN (within reviewed scope)`; no upgrade to CONFIRMED. | **PASS** |
| RC-08 | NIT-008 status | NIT-008 remains `NO_HELPER_LOCATED_WITHIN_REVIEWED_SCOPE`; not changed to an absolute negative. | **PASS** |

**Requested-correction verdict:** all three requested fixes are present, internally consistent with their neighboring rows, and free of the three previously identified contradictory phrases.

---

## 3. Vtable correction — independent ELF re-derivation

### 3.1 Byte-level read

ELF32 `PT_LOAD` mapping used: vaddr `0x08048000` → file offset `0x00000000`. Independent reads:

| Symbol / slot | Virtual address | File offset | Bytes | DWORD | Target |
|---------------|-----------------|-------------|-------|-------|--------|
| `UGameEngine` vtable symbol | `0x847cca0` | `0x434ca0` | `00000000` | `0x00000000` | offset-to-top |
| vptr address point (+8) | `0x847cca8` | `0x434ca8` | `b0011508` | `0x081501b0` | first virtual slot |
| old, incorrect read (`symbol+0xd8`) | `0x847cd78` | `0x434d78` | `e0601c08` | `0x081c60e0` | `UEngine::edcamMouseControl` |
| corrected `vptr+0xd8` | `0x847cd80` | `0x434d80` | `a0311d08` | `0x081d31a0` | `UGameEngine::Browse` |
| corrected `vptr+0xdc` | `0x847cd84` | `0x434d84` | `606b1d08` | `0x081d6b60` | `UGameEngine::LoadMap` |

`nm -n -C` independently confirms:

- `081d31a0 T UGameEngine::Browse(FURL, TMap<FString, FString> const*, FString&)`
- `081d6b60 T UGameEngine::LoadMap(FURL const&, FURL*, UPendingLevel*, TMap<FString, FString> const*, FString&)`
- `081c60e0 W UEngine::edcamMouseControl(UViewport*)`

The prior error is reproduced exactly: using the vtable **symbol** as the vptr reads `0x847cd78` and lands on `edcamMouseControl`. The object vptr is the address point `symbol + 8`; adding `0xd8` to that yields `0x847cd80 → Browse`.

**Result:** `PASS`.

### 3.2 Tick call site

Disassembly at the local-travel branch:

```text
81dd5a7:  mov    eax,DWORD PTR [ebx]        ; ebx = UGameEngine; eax = vptr
81dd5bd:  mov    ecx,DWORD PTR [edi+0x120]  ; viewport TravelURL data
81dd5c3:  mov    edx,DWORD PTR [edi+0x118]  ; viewport TravelType
81dd5c9:  mov    esi,DWORD PTR [eax+0xd8]   ; slot = Browse
...
81dd605:  call   FURL::FURL(...)             ; temporary FURL
...
81dd631:  call   esi                         ; call UGameEngine::Browse
81dd63c:  call   FURL::~FURL()
81dd652:  call   FStringNoInit::operator=(L"") ; clear viewport TravelURL
```

**Result:** the call target is `UGameEngine::Browse`; the branch does not call a no-op stub. `PASS`.

### 3.3 Browse internal call sites and guards

| Check | Evidence | Result |
|-------|----------|--------|
| Local/internal test | `0x81d3826 call FURL::IsLocalInternal`; `0x81d382b test eax,eax`; `0x81d382d je 0x81d3a48` | **PASS** |
| Local `LoadMap` call | `0x81d387b call DWORD PTR [eax+0xdc]` (inside the `IsLocalInternal != 0` branch) | **PASS** |
| Non-local internal/client test | `0x81d3a48 call FURL::IsInternal`; `0x81d3a58 mov edi,[0x85941d8]` (`GIsClient`); `0x81d3a60 je 0x81d3bbf` | **PASS** |
| `UNetPendingLevel` construction | `0x81d3b05 call 0x830c8b0`; `0x81d3b0d mov [eax+0x118],esi` (`GPendingLevel`) | **PASS** |
| Additional `IsInternal` branch | `0x81d3bbf call FURL::IsInternal`; `0x81d3bc9 je 0x81d3f41` | **PASS** |
| Second `LoadMap` call | `0x81d3d3c call DWORD PTR [eax+0xdc]` | **PASS** |
| Q1b status | Whether a single-player local URL satisfies the Browse branch conditions to construct `UNetPendingLevel` or reach either `LoadMap` site is not exhaustively enumerated in the target or this audit. | **OPEN retained** |

`FURL::IsLocalInternal` (`0x82ed7a0`) calls `FURL::IsInternal` (`0x82ed720`) and, if true, checks `[URL+0x10] <= 1` (port field). `FURL::IsInternal` compares the URL protocol against `FURL::DefaultProtocol` (`0x8741c8c`). The target's `OPEN` status is therefore the correct boundary: the local branch exists and is guard-dependent, but the audit does not promote it to a universal single-player runtime claim.

---

## 4. Core claim spot-check

| ID | Claim area | Independent observation | Result |
|----|------------|------------------------|--------|
| CL-01 | `UPendingLevel` ctor `0x830bf90` | Calls `ULevelBase` ctor `0x81f7330`; installs vtable `0x849c1e8` and `[+0x28]=0x849c270`; zeroes `[+0x9c]`, `[+0xa0]`, `[+0xa4]`; direct xref from `UDemoPlayPendingLevel` ctor at `0x8302f2c`. | **PASS** |
| CL-02 | `UNetPendingLevel` ctor `0x830c8b0` | Calls `ULevelBase` ctor `0x81f7330` directly; installs vtable `0x84a00c8`; zeroes the `Error` FString fields; called from `Browse` at `0x81d3b05` and stored at `0x81d3b0d`. | **PASS** |
| CL-03 | Pending field writers | `SentJoin` at `0x830bc97` (`[ebx+0x90]=1`); `Success` at `0x830dd53` (`[eax+0x8c]=1`); `FilesNeeded` increment at `0x830daa0`; decrement at `0x830c6bc`. | **PASS** |
| CL-04 | Tick pending gate | `0x81ddbb8` reads `[Engine+0x118]`; checks `+0x8c != 0`, `+0x98 == 0`, `+0x90 == 0`; calls `[vtable+0xdc]` at `0x81ddc52` only when the gate passes. | **PASS** |
| CL-05 | Tick local branch | Calls `UGameEngine::Browse` via `[vtable+0xd8]` at `0x81dd631`; temporary `FURL` is destroyed and viewport `TravelURL` is cleared afterward. | **PASS** |
| CL-06 | Browse local/pending branches | Local `LoadMap` at `0x81d387b`; pending construction at `0x81d3b05`; second `LoadMap` at `0x81d3d3c`; guards as recorded above. Local URL conditions remain unresolved. | **PASS (OPEN retained)** |
| CL-07 | `ExportTravel` behavior | `0x81d68c1 test BYTE PTR [ebp+0x1a8],0x8` (`bTravel`); logs `0x8479c00` "Exporting travelling actor of class %s"; logs `0x8479c50`; iterates properties with `0x81d696c test BYTE PTR [eax+0x3e],0x1`. | **PASS** |
| CL-08 | `SpawnPlayActor` `TravelPreAccept` dispatch | Early calls `0x81f2fd7`/`0x81f2fe5` and accepted-list call `0x81f3302` target `AActor::eventTravelPreAccept` (`0x81f3d70`); that thunk loads `[vtable+0x14]` (ProcessEvent) and calls `FindFunctionChecked(TravelPreAccept)`. | **PASS** |
| CL-09 | `SpawnPlayActor` `TravelPostAccept` dispatch | Calls `0x81f3385`/`0x81f339c` target `AActor::eventTravelPostAccept` (`0x81f3d20`); that thunk loads the ProcessEvent slot at `[vtable+0x14]`, **not** `[vtable+0x10]`. The target report/CSV label this as `[vtable+0x10]`. | **MINOR FAIL — F-01** |
| CL-10 | `ExportTravel` call-site description | Four static `call 0x81d6860` instructions exist in `Tick`, in two logical regions: initial call `0x81dde0b` plus inventory-chain loop `0x81dde30`, and initial call `0x81ddfca` plus inventory-chain loop `0x81ddfe8`. The report's "two sites" is defensible for the two regions, but its parenthetical mixes initial and loop addresses and omits `0x81dde30`. | **MINOR PARTIAL — F-02** |
| CL-11 | Native inventory helper | No independent native inventory-transfer helper was located within the reviewed scope (`ExportTravel`, `SpawnPlayActor`, Tick/Browse entry points). This remains a scope-bounded negative finding. | **PASS (NO_HELPER_LOCATED_WITHIN_REVIEWED_SCOPE retained)** |
| CL-12 | Pointer identity / conservation | No instance is proven to retain pointer identity across travel; `FindInventoryType`-based recovery and new-instance creation remain compatible with the evidence. | **NOT_VERIFIABLE retained** |

### 4.1 Why `[vtable+0x10]` is wrong for `TravelPostAccept`

`AActor::eventTravelPostAccept` at `0x81f3d20`:

```text
81f3d29:  mov    eax,DWORD PTR [ebx]      ; object vptr (AActor instance)
81f3d2b:  mov    esi,DWORD PTR [eax+0x14] ; ProcessEvent slot
81f3d2e:  mov    eax,ds:0x86372f0        ; TravelPostAccept FName global
81f3d42:  call   UObject::FindFunctionChecked
81f3d5e:  call   esi                     ; virtual ProcessEvent(Function, null, null)
```

The thunk dispatches through the object's own vptr. For an `AActor` instance the vtable symbol is `0x846fd80` and the address point is `0x846fd88`; slot `+0x10` is `0x0817d900` (an `AActor` destructor variant, not `ProcessEvent`), while slot `+0x14` is `0x0818c4b0` = `AActor::ProcessEvent`. At the `UObject` base layout (`0x8463c00`, address point `0x8463c08`), the same index `+0x14` is `0x0813d5e0` = `UObject::ProcessEvent`, and `+0x10` is `0x08152320` (a `UObject` destructor variant). In both layouts `+0x14` is the ProcessEvent slot; `+0x10` is not. The same `+0x14` index is used by `eventTravelPreAccept` at `0x81f3d70` (`0x81f3d7b mov esi,[eax+0x14]`).

Therefore the correct dispatch citation for both callbacks is `[vtable+0x14]` (ProcessEvent), with the event wrapper selecting `TravelPreAccept` or `TravelPostAccept` by FName. The target's `TravelPreAccept ([vtable+0x14])` is correct; `TravelPostAccept ([vtable+0x10])` is a citation error.

---

## 5. Findings

| Finding | Severity | Location | Description | Impact | Disposition |
|---------|----------|----------|-------------|--------|-------------|
| `F-01` | Minor factual / citation | Report §3.2 line 143; `02_NATIVE_INVENTORY_TRANSFER.csv` NIT-002 and NIT-005 | `TravelPostAccept` is cited as `[vtable+0x10]`; the actual event thunk loads the ProcessEvent slot at `[vtable+0x14]` (for an `AActor`, `AActor::ProcessEvent` `0x0818c4b0`). Slot `+0x10` is a destructor slot. | Does not change the Q2 conclusion that the callbacks are native dispatch carriers and not an inventory serialiser; weakens precision of the callback citation. | **OPEN — separate correction recommended** |
| `F-02` | Minor editorial | Report §3.1 line 132 | `ExportTravel` is described as invoked at "two sites". This is defensible as two logical regions, but the parenthetical mixes initial calls (`0x81dde0b`, `0x81ddfca`) with inventory-chain loop calls (`0x81dde30`, `0x81ddfe8`) and omits `0x81dde30`; four static call instructions exist. | No effect on the text-export conclusion; only the illustrative address list is incomplete. | **OPEN — optional editorial clarification** |

Machine-readable findings and retained boundaries: `06_FINDINGS_AND_DISPOSITION.csv` (`F-01`, `F-02`, `B-01`–`B-04`).

No new blocking FAILs were found in the three requested corrections, the corrected `[vtable+0xd8]` resolution, the Q1b boundary, or the NIT-008 boundary.

---

## 6. Artifact integrity and governance

### 6.1 Target package

| Item | Observed | Result |
|------|----------|--------|
| File count | exactly 4 files | **PASS** |
| Manifest entries | 3 files covered; `MANIFEST.sha256` self-excluded | **PASS** |
| Manifest verification | 3/3 SHA-256 entries verify | **PASS** |
| Report SHA-256 | `1961cd2dbc706609959e6cbd2f84d7a822b3b229e6de0592d96f471ba39a46cd` | **MATCH** |
| `01_UPENDING_LEVEL_CONSTRUCTION.csv` SHA-256 | `d9b1498eb6086577cd00d3cd539a96c7a08902515f30405b23c670bec3ecbbf1` | **MATCH** |
| `02_NATIVE_INVENTORY_TRANSFER.csv` SHA-256 | `becc5a11d2d4cd7924884df08a0502b3e361c67cdccb1bf53eecbb4ee66d1ee6` | **MATCH** |
| `MANIFEST.sha256` SHA-256 | `63793bdb0815cbf7e8731294e04a9069270772a627616868f03629d8bcf39787` | **RECORDED** |
| Target unchanged vs baseline | `git diff 99ee886c -- analysis/post_closure/gur_061_static_research` is empty | **PASS** |
| Commit scope vs `a1b74fee` | 2 commits; 4 modified files; 0 added files in target | **PASS** |

### 6.2 Governance baselines

| Review item | Expected | Observed | Result |
|-------------|----------|----------|--------|
| GUR-061 authoritative row | `OPEN_BLOCKED_BY_NATIVE`; `PRESERVED`; `Not reconstructed` | Exact row unchanged at line 62 of `06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` | **PASS** |
| Global unresolved register | 89 data rows; SHA-256 `d29b3f8a2ef2e90a9279f12ab2ce26e1a68d9f2edbb88500db33068c4ece740b` | 89 data rows; hash matches | **PASS** |
| Phase 3 administrative closure | `P3-AC-2026-12-10`; WP04 `PARTIAL`; 89 entries | CDM-16 `wp04_status = PARTIAL`; CDM-17 89 entries | **PASS** |
| WP04 unresolved register | `UR-WP04-06` `OPEN_BLOCKED_BY_NATIVE` | Row present; boundary retained | **PASS** |
| Sealed PCE-WS-03 target | 9 files; 8/8 manifest-covered | 9 files; manifest verifies 8/8 | **PASS** |
| Sealed PCE-WS-03 acceptance | 10 files; 9/9 manifest-covered | 10 files; manifest verifies 9/9 | **PASS** |
| Database baseline | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | Match | **PASS** |
| ELF baseline | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | Match | **PASS** |
| Parser V2.1 baseline | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` | Match | **PASS** |
| WP03 disassembly baseline | `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151` | Match | **PASS** |
| WP05 / Phase 3.3 | must not exist | No such directory found | **PASS** |
| Audit edits to target | none | No target file modified by this audit | **PASS** |

---

## 7. Verdict

- The three requested residual corrections are **accepted** (`RC-01`–`RC-03` PASS).
- The corrected `UGameEngine` vtable address point and `[vtable+0xd8] → UGameEngine::Browse` resolution are **accepted**.
- `Q1b` remains **OPEN**; the local single-player URL condition inside `Browse` is not exhaustively resolved.
- `NIT-008` remains **`NO_HELPER_LOCATED_WITHIN_REVIEWED_SCOPE`**; it is not an absolute proof of absence across the entire ELF.
- The package is **not** a fully self-consistent final delivery because of `F-01` (callback slot citation) and `F-02` (ExportTravel call-site description wording).
- `GUR-061` remains **`OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` / `Not reconstructed`**; no status upgrade is made by this audit.

**Overall:** `PARTIAL` — requested corrections pass; one minor factual citation error and one minor editorial mismatch remain. No blocking failure of the corrected vtable or the Q1b/NIT-008 boundaries was found.

**Recommended next action (separate authorization):** correct `F-01` in the three locations (`[vtable+0x10]` → `[vtable+0x14]` for `TravelPostAccept`), optionally clarify `F-02` (two logical regions / four static calls), regenerate `MANIFEST.sha256`, and run a one-pass re-verification. Do not change GUR-061 status without a separate governance action.
