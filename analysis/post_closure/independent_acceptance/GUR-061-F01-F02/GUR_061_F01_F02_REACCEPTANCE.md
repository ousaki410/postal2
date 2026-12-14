# GUR-061 — F-01/F-02 Targeted Correction and Re-Acceptance

**Project:** POSTAL 2 v5100 Reverse Engineering  
**Program:** Post-Closure Research  
**Task:** GUR-061 F-01/F-02 Targeted Correction and Re-Acceptance  
**Correction baseline commit:** `cd57e66cb5165b13465fcf3dfbddd780d07a0770`  
**Prior acceptance baseline (target state):** `99ee886c6c361fe8a5a8a4ca843b476b4574d91f`  
**Prior acceptance package commit:** `7f43633c`  
**Date:** 2026-12-14  
**Mode:** Bounded, read-only re-verification after targeted documentation correction. No game execution, `.usa` access, runtime/network testing, dynamic injection, new UELib extraction, parser/importer modification, global CFG reconstruction, or whole-ELF disassembly was performed.

**Result:** `F-01 CLOSED`, `F-02 CLOSED`; boundaries `B-01`–`B-04` retained.  
**GUR-061 retained:** `OPEN_BLOCKED_BY_NATIVE` / disposition `PRESERVED` / notes `Not reconstructed`.  
**Research completeness:** not upgraded.

-- -

## 1. Scope and authorization

This package records the two minor corrections recommended by the prior independent acceptance
(`analysis/post_closure/independent_acceptance/GUR-061/06_FINDINGS_AND_DISPOSITION.csv`) and a
bounded read-only re-verification of the revised package.

Authorized scope (exactly):

1. Correct `TravelPostAccept`'s vtable-slot citation from `[vtable+0x10]` to `[vtable+0x14]` in
   the report and the two CSV locations (`NIT-002`, `NIT-005`).
2. Clarify the `ExportTravel` call-site description as two logical regions comprising four static
   call instructions.
3. Regenerate the target package `MANIFEST.sha256`.
4. Perform a bounded read-only re-verification of the revised files and boundaries.
5. Keep GUR-061 `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` / `Not reconstructed`; do not upgrade
   research completeness.

Out of scope and untouched: PCE-WS-03 sealed packages, Phase 2/3 sealed deliveries, the global
unresolved register, WP05, and Phase 3.3.

-- -

## 2. F-01 — `TravelPostAccept` vtable slot

### 2.1 Correction applied

| Location | Before | After |
|---|---|---|
| `GUR-061_READONLY_STATIC_RESEARCH.md` §3.2 | `TravelPostAccept` (`[vtable+0x10]`) | `TravelPostAccept` (`[vtable+0x14]`) |
| `02_NATIVE_INVENTORY_TRANSFER.csv` `NIT-002` | `TravelPostAccept [vtable+0x10]` | `TravelPostAccept [vtable+0x14]` |
| `02_NATIVE_INVENTORY_TRANSFER.csv` `NIT-005` | `SpawnPlayActor [vtable+0x10]` | `SpawnPlayActor [vtable+0x14]` |

The report sentence now also states: "Both callbacks dispatch through the ProcessEvent slot; the
event wrapper selects the callback by FName." This records the reason both callbacks share the
`+0x14` index.

### 2.2 Independent technical basis

The prior acceptance established at `AActor::eventTravelPostAccept` (`0x81f3d20`):

```text
81f3d29:  mov    eax,DWORD PTR [ebx]      ; object vptr
81f3d2b:  mov    esi,DWORD PTR [eax+0x14] ; ProcessEvent slot
81f3d2e:  mov    eax,ds:0x86372f0        ; TravelPostAccept FName global
81f3d42:  call   UObject::FindFunctionChecked
81f3d5e:  call   esi                     ; virtual ProcessEvent
```

For an `AActor` instance (`vtable+0x14` = `0x0818c4b0` `AActor::ProcessEvent`; at the `UObject`
base layout `+0x14` = `0x0813d5e0` `UObject::ProcessEvent`). Slot `+0x10` is a destructor variant
(`0x0817d900` / `0x08152320`), not `ProcessEvent`. `eventTravelPreAccept` (`0x81f3d70`) uses the
same `[eax+0x14]` index.

This re-acceptance checks that the corrected citations now match that established evidence; it
does not re-disassemble the ELF.

### 2.3 Verification

- Report §3.2 now cites `[vtable+0x14]` for both `TravelPreAccept` and `TravelPostAccept`.
- `NIT-002` now cites `TravelPostAccept [vtable+0x14]`.
- `NIT-005` caller_xref now cites `SpawnPlayActor [vtable+0x14]`.
- Package-wide `grep -rn 'vtable+0x10'` over `analysis/post_closure/gur_061_static_research/`
  returns no matches.

**Status: F-01 CLOSED.**

-- -

## 3. F-02 — `ExportTravel` call-site description

### 3.1 Correction applied

`GUR-061_READONLY_STATIC_RESEARCH.md` §3.1 now reads:

> `ExportTravel(FOutputDevice&, AActor*)` is invoked from `Tick` in two logical regions comprising
> four static call instructions: main actor list (initial call `0x81ddfca`; inventory-chain loop
> call `0x81ddfe8`) and actor inventory chain (initial call `0x81dde0b`; inventory-chain loop call
> `0x81dde30`).

`NIT-001` caller_xref was completed for consistency from three addresses to all four:

| Before | After |
|---|---|
| `Tick 0x81ddfca / 0x81dde0b / 0x81ddfe8` | `Tick 0x81dde0b / 0x81dde30 / 0x81ddfca / 0x81ddfe8` |

### 3.2 Verification against the prior acceptance finding

The prior acceptance (`CL-10`) recorded four static `call 0x81d6860` instructions in `Tick`, in
two logical regions:

- initial `0x81dde0b` + inventory-chain loop `0x81dde30`
- initial `0x81ddfca` + inventory-chain loop `0x81ddfe8`

The corrected report and CSV now list all four addresses with the region grouping matching that
evidence. The `ExportTravel` conclusion (textual property export only, not a native
inventory-transfer helper) is unchanged.

**Status: F-02 CLOSED.**

-- -

## 4. Target package integrity

Target root: `analysis/post_closure/gur_061_static_research/` (4 files; manifest covers 3 and
excludes itself).

| File | Before size / SHA-256 | After size / SHA-256 | Status |
|---|---|---|---|
| `GUR-061_READONLY_STATIC_RESEARCH.md` | 19,438 / `1961cd2dbc706609959e6cbd2f84d7a822b3b229e6de0592d96f471ba39a46cd` | 19,689 / `3523e845d34d4295cf75c6da5077cd813a28885cefbc1710c01ee776da05af10` | MODIFIED (F-01, F-02) |
| `01_UPENDING_LEVEL_CONSTRUCTION.csv` | 4,113 / `d9b1498eb6086577cd00d3cd539a96c7a08902515f30405b23c670bec3ecbbf1` | 4,113 / `d9b1498eb6086577cd00d3cd539a96c7a08902515f30405b23c670bec3ecbbf1` | UNCHANGED |
| `02_NATIVE_INVENTORY_TRANSFER.csv` | 4,065 / `becc5a11d2d4cd7924884df08a0502b3e361c67cdccb1bf53eecbb4ee66d1ee6` | 4,077 / `219217e071260e4c0e7f682553c7407f05f267d271cc770df3de5d8b1e8ace62` | MODIFIED (F-01, F-02 consistency) |
| `MANIFEST.sha256` | 320 / `63793bdb0815cbf7e8731294e04a9069270772a627616868f03629d8bcf39787` | 320 / `bf661081755d6da7f5181281f189190d989cff81c3dafd9a16e026de27bc8430` | REGENERATED |

Manifest verification: 3/3 entries verify; manifest self-excluded by design. Manifest SHA-256 is
recorded but not self-covered.

Working-tree diff scope: exactly three tracked files modified, all inside the target package
(`GUR-061_READONLY_STATIC_RESEARCH.md`, `02_NATIVE_INVENTORY_TRANSFER.csv`, `MANIFEST.sha256`).
No other tracked file changed.

-- -

## 5. Boundary and baseline checks

| Check | Expected | Observed | Result |
|---|---|---|---|
| GUR-061 register row (line 62) | `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` / `Not reconstructed` | Exact row unchanged | PASS |
| Global unresolved register hash | `d29b3f8a2ef2e90a9279f12ab2ce26e1a68d9f2edbb88500db33068c4ece740b` | Matches | PASS |
| Global unresolved register cardinality | 89 data rows | 89 | PASS |
| Phase 3 packages | unchanged since `99ee886c` | no diff | PASS |
| PCE-WS-03 packages | unchanged since `99ee886c` | no diff | PASS |
| Prior GUR-061 acceptance package | unchanged since `7f43633c` | no diff | PASS |
| Canonical DB | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | Matches | PASS |
| ELF baseline | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | Matches | PASS |
| Parser V2.1 baseline | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` | Matches | PASS |
| WP05 / Phase 3.3 | must not exist | none found | PASS |
| GUR-061 status | not upgraded | `OPEN_BLOCKED_BY_NATIVE` retained | PASS |
| Research completeness | not upgraded | `PARTIAL` retained | PASS |

-- -

## 6. Disposition

| Finding | Prior status | After correction |
|---|---|---|
| `F-01` (TravelPostAccept `[vtable+0x10]`) | `OPEN_SEPARATE_CORRECTION` | **CLOSED** — corrected in report §3.2, `NIT-002`, `NIT-005`; manifest regenerated |
| `F-02` (ExportTravel call-site list) | `OPEN_OPTIONAL_CLARIFICATION` | **CLOSED** — two logical regions / four static calls recorded; `NIT-001` completed |
| `B-01` (Q1b local-travel unresolved) | `OPEN_RETAINED` | Retained |
| `B-02` (native helper scope-bounded) | `SCOPE_BOUNDED_RETAINED` | Retained |
| `B-03` (GUR-061 register row) | `UNCHANGED` | Retained; no register edit |
| `B-04` (runtime not tested) | `NOT_VERIFIABLE_RETAINED` | Retained |

GUR-061 remains `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` / `Not reconstructed`. No status promotion,
no research-completeness upgrade, and no closure change is claimed.

-- -

## 7. Method and limitations

- This is a **post-correction read-only re-verification** performed by the same operator who
  applied the correction. It checks the corrected citations against the technical evidence already
  recorded in the prior independent acceptance, and it verifies package and boundary integrity.
- It does **not** re-disassemble the ELF, re-derive the vtable slots from scratch, or re-run the
  full independent acceptance.
- Static evidence only: no runtime pointer-identity or inventory-conservation proof is added.
- The corrections are documentation-precision fixes; they do not change the Q2 mechanism
  conclusion (native callbacks are dispatch carriers, not an inventory serialiser).

-- -

## 8. Artifacts in this package

| File | Purpose |
|---|---|
| `GUR_061_F01_F02_REACCEPTANCE.md` | This report |
| `01_CORRECTION_VERIFICATION.csv` | Machine-readable correction check matrix |
| `02_BOUNDARY_AND_BASELINE_CHECKS.csv` | Machine-readable boundary/baseline check matrix |
| `MANIFEST.sha256` | SHA-256 manifest covering the three files above; self-excluded |
