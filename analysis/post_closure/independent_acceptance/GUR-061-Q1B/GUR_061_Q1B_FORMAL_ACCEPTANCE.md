# GUR-061 — Q1b Formal Closure and Evidence Package

**Project:** POSTAL 2 v5100 Reverse Engineering  
**Program:** Post-Closure Research  
**Task:** GUR-061 Q1b — local travel vs. `UPendingLevel` construction  
**Baseline commit:** `9cd357f98e3e7b8116b73721c4001267323b3c49`  
**Date:** 2026-12-15  
**Mode:** Bounded, read-only static verification of the existing ELF/DWARF baseline. No game execution, `.usa` access, runtime/network testing, dynamic injection, new UELib extraction, parser/importer modification, global CFG reconstruction, or whole-ELF disassembly was performed.  
**Result:** Q1b static question `ANSWERED` — a single-machine local travel URL takes a direct `LoadMap` branch and does not construct/populate `UNetPendingLevel` or write `[Engine+0x118]`.  
**GUR-061 retained:** `OPEN_BLOCKED_BY_NATIVE` / disposition `PRESERVED` / notes `Not reconstructed`.  
**Research completeness:** not upgraded (`MECHANISM_PARTIAL` retained).

---

## 1. Scope and authorization

This is a separate, additive Q1b evidence/acceptance package. It records the formal static closure of the Q1b sub-question and the targeted update of the Q1b row in
`analysis/post_closure/gur_061_static_research/GUR-061_READONLY_STATIC_RESEARCH.md`.

Authorized scope (exactly):

1. Re-verify the existing ELF/DWARF baseline by hash and symbol boundary.
2. Re-verify `UGameEngine::Browse` branch order and both direct `LoadMap` call sites.
3. Re-verify `FURL::IsInternal` and `FURL::IsLocalInternal`.
4. Re-verify the construction conditions for a single-machine local `FURL`.
5. Re-inventory the `GIsClient` read/write sites relevant to `Browse`.
6. Update the Q1b row and Q1b-related notes in the static research report package.
7. Regenerate the target package `MANIFEST.sha256`.
8. Keep GUR-061 `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` / `Not reconstructed`; do not upgrade research completeness.

Out of scope and untouched: runtime observation, `.usa`/save execution, network testing, PCE-WS-03 sealed packages, Phase 2/3 sealed deliveries, the global unresolved register, WP05, and Phase 3.3.

This package is operator-performed verification, not a second-party independent audit.

---

## 2. Baseline

| Item | Value | Result |
|---|---|---|
| Git baseline | `9cd357f98e3e7b8116b73721c4001267323b3c49` (`main` = `origin/main` at baseline) | MATCH |
| ELF | `game/POSTAL 2/System/postal2-bin` — `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | MATCH |
| Disassembly baseline | `/tmp/opencode/postal2_disasm.txt` — `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151` | MATCH |
| Canonical DB | `database/postal2_reverse.sqlite3` — `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | MATCH |
| Parser V2.1 | `analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py` — `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` | MATCH |
| Global unresolved register | `analysis/phase3/global_reconciliation_closure_readiness/06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` — `d29b3f8a2ef2e90a9279f12ab2ce26e1a68d9f2edbb88500db33068c4ece740b`; 89 data rows | MATCH |

The ELF and disassembly hashes are freshly recomputed for this package; they are not copied from an earlier report.

---

## 3. Q1b answer

**Question:** Does a single-machine local travel URL construct or populate `UPendingLevel`?

**Static answer:** **No**, for the ordinary single-machine local URL class defined by `FURL::IsLocalInternal()`.

- `UGameEngine::Browse` (`0x81d31a0`–`0x81d4170`) first handles `?restart`, then `?load=`, then `FURL::IsLocalInternal()`.
- `?load=` takes CS1: it builds a save `FURL` and calls `LoadMap` via `[vtable+0xdc]` at `0x81d3d3c`, with the third argument (`UPendingLevel*`) set to `NULL`.
- Ordinary local travel takes CS2: `FURL::IsLocalInternal()` returns true at `0x81d3826`, and `Browse` calls `LoadMap` via `[vtable+0xdc]` at `0x81d387b`, again with the third argument (`UPendingLevel*`) set to `NULL`.
- The `UNetPendingLevel` construction at `0x81d3b05` and the `[Engine+0x118]` write at `0x81d3b0d` are reached only after `IsLocalInternal()` returns false **and** `IsInternal()` is true **and** `GIsClient` is nonzero.
- Consequently, a local URL does not reach the pending-level branch, does not construct `UNetPendingLevel`, does not write `[Engine+0x118]`, and does not populate `Success`/`SentJoin`/`FilesNeeded` (those writers are network pending callbacks only).
- `GIsClient` is set to 1 in `main`, but that is irrelevant to the local URL class because the local check precedes the `GIsClient` gate.

**Runtime caveat:** The branch logic is static. This package does not observe a running session, does not prove that a particular user action produced a particular URL at runtime, and does not upgrade any `NOT_VERIFIABLE` item.

---

## 4. `Browse` branch order

`UGameEngine::Browse` boundary: `0x81d31a0`–`0x81d4170`; the next symbol is `UGameEngine::Init` at `0x81d4170`.

| Order | Condition | Address | Action |
|---|---|---|---|
| 1 | `URL.HasOption("restart")` | call `0x81d3981`; test `0x81d3986` | If true: `LastURL = URL` at `0x81d39b3`, then jump to the local check at `0x81d381c`. If false: go to `0x81d3c1e`. |
| 2 | `URL.GetOption("load=")` | call `0x81d3c31`; test `0x81d3c36` | If non-null: build save URL at `0x81d3ca5`, `FURL Tmp(LastURL, SaveURL, 1)` at `0x81d3cf3`, **CS1** `LoadMap` at `0x81d3d3c`, then `LastURL = Tmp` at `0x81d3d51` and return. If null: go to `0x81d3823`. |
| 3 | `URL.IsLocalInternal()` | call `0x81d3826`; test `0x81d382b` | If true: **CS2** `LoadMap` at `0x81d387b` and return. If false: go to `0x81d3a48`. |
| 4 | `URL.IsInternal()` | call `0x81d3a48`; test `0x81d3a50` | If false: go to `0x81d3bbf` → `appLaunchURL` at `0x81d3fc8`. |
| 5 | `GIsClient` | load `0x81d3a58`; test `0x81d3a5e` | If zero: go to `0x81d3bbf` → `ServerOpen` at `0x81d3c05`. |
| 6 | Pending-level branch | `0x81d3af0`–`0x81d3b0d` | Allocate object, call `UNetPendingLevel::UNetPendingLevel` at `0x81d3b05`, store to `[Engine+0x118]` at `0x81d3b0d`. |

Equivalent pseudo-code (reconstructed from disassembly and DWARF line numbers; not original source text):

```cpp
if (URL.HasOption("restart")) {
    LastURL = URL;                                         // 0x81d39b3
}
else if (const wchar_t* Load = URL.GetOption("load=")) {   // 0x81d3c31
    // build save URL, FURL Tmp(LastURL, SaveURL, 1)        // 0x81d3cf3
    if (LoadMap(Tmp, &TmpCopy, NULL, NULL, Error)) {        // CS1: 0x81d3d3c
        LastURL = Tmp;                                     // 0x81d3d51
    }
    return ...;
}

if (URL.IsLocalInternal()) {                               // 0x81d3826
    return LoadMap(URL, &URL, NULL, TravelInfo, Error);    // CS2: 0x81d387b
}
else if (URL.IsInternal() && GIsClient) {                  // 0x81d3a48 / 0x81d3a58
    GPendingLevel = new UNetPendingLevel(this, URL);       // 0x81d3b05 / 0x81d3b0d
    ...
}
else if (URL.IsInternal()) {
    Error = LocalizeError("ServerOpen", "Open");           // 0x81d3c05
    return false;
}
else {
    appLaunchURL(...);                                     // 0x81d3fc8
    return false;
}
```

DWARF line mapping used above:

| `UnGame.cpp` line | Key address | Meaning |
|---|---|---|
| 1160 | `0x81d3981` | `HasOption("restart")` |
| 1164 | `0x81d39b3` | `LastURL = URL` |
| 1167 | `0x81d3c31` | `GetOption("load=")` |
| 1177 | `0x81d3cf3` | save `FURL` construction |
| 1179 | `0x81d3d3c` | **CS1** `LoadMap` |
| 1181 | `0x81d3d51` | `LastURL = Tmp` |
| 1209 | `0x81d3826` | `IsLocalInternal()` |
| 1213 | `0x81d387b` | **CS2** `LoadMap` |
| 1216 | `0x81d3a48` / `0x81d3a58` | `IsInternal()` + `GIsClient` |
| 1222 | `0x81d3b05` / `0x81d3b0d` | `UNetPendingLevel` / `Engine+0x118` |
| 1232 | `0x81d3bbf` | non-local dispatch |
| 1236 | `0x81d3c05` | `ServerOpen` |
| 1245 | `0x81d3fc8` | `appLaunchURL` |

---

## 5. `FURL` predicates and local URL construction

### 5.1 `FURL::IsInternal` — `0x82ed720` (`UnURL.cpp:408`)

```cpp
bool FURL::IsInternal() const
{
    return appStricmp(Protocol, DefaultProtocol) == 0;
}
```

Evidence:

```text
82ed746  mov  edx, ds:0x8741c90          ; DefaultProtocol.ArrayNum
82ed758  cmovne eax, ds:0x8741c8c       ; DefaultProtocol.Data
82ed75f  cmp  DWORD PTR [ecx+0x4], 0    ; this->Protocol.ArrayNum
82ed76e  call appStricmp
82ed77c  sete al
```

`DefaultProtocol` is written by `FURL::StaticInit` (`0x82ed380`, `UnURL.cpp:29`) from `Default.ini [URL] Protocol`. `Default.ini` sets:

```ini
Protocol=postal2
Host=
Port=7777
Map=Index.fuk
```

So `IsInternal()` is **not** an empty-protocol test; it is a case-insensitive comparison against `postal2`.

### 5.2 `FURL::IsLocalInternal` — `0x82ed7a0` (`UnURL.cpp:419`)

```cpp
bool FURL::IsLocalInternal() const
{
    return IsInternal() && Host.ArrayNum <= 1;
}
```

Evidence:

```text
82ed7ca  call FURL::IsInternal
82ed7d3  test edx, edx
82ed7d5  je   0x82ed7e0
82ed7d9  cmp  DWORD PTR [ebx+0x10], 1   ; Host.ArrayNum
82ed7dd  setbe al
```

`Host` is at `FURL+0xc`; `Host.ArrayNum` is at `FURL+0x10`. An empty host has `ArrayNum` 0 or 1, so it satisfies `<= 1`.

### 5.3 Absolute `FURL` construction (`0x82ee500`, `UnURL.cpp:112`)

For `ETravelType=0`, the constructor starts from the default `FURL` values:

- `Protocol` from `0x8741c8c` (default `postal2`)
- `Host` from `0x8741c50` (default empty)
- `Port` from `0x8741c28`
- `Map` from `0x8741c68`
- `Portal` from `0x8741c44`
- `Op` empty; `Valid=1`

Then it parses the URL text:

- A plain map name such as `Index.fuk` writes `Map` only (`0x82ef091` path).
- `?load=...` adds an option; it does not change `Protocol` or `Host`.
- `Protocol` is overwritten only by the colon-prefix path at `0x82eeca4` (text before `:`), e.g. `unreal://...`.
- `Host` is overwritten only by the leading `//` path at `0x82eec1c` → `0x82ef174`, e.g. `//host/map`.

Therefore an absolute single-machine map URL keeps `Protocol=postal2` and empty `Host`.

### 5.4 Relative/save `FURL` construction (`0x82eea70`, `UnURL.cpp:219`/`207`/`210`/`196`/`226`)

For `ETravelType=2` (relative), the constructor copies from `Base`:

- `Protocol` from `Base+0x0`
- `Host` from `Base+0xc`
- `Map` from `Base+0x1c`
- `Portal` from `Base+0x34`
- `Port` from `Base+0x18`
- then copies/filters the option array

`ETravelType=1` (save) asserts `Base != NULL` and reaches the same copy path at `0x82ef3e5` → `0x82eead1`.

In `UGameEngine::Tick`, the local-travel `FURL` is built as `FURL(&LastURL, TravelURL, TravelType)` at `0x81dd605`, after loading `Browse` from `[vtable+0xd8]` at `0x81dd5c9` and calling it at `0x81dd631`. `LastURL` is initialized from an empty/default `FURL` in `UGameEngine::UGameEngine` at `0x81d222f`, and `UGameEngine::LoadMap` writes `LastURL` at `0x81dcb5e`. Thus a relative single-machine URL inherits `postal2` and empty `Host` from `LastURL`.

### 5.5 Actual single-player callers

- `FPSGameInfo.SendPlayerEx` hardcodes `ClientTravel(URL, 2, bTravelItems)` (`decompiled_functions/postal2__FPSGame__a3749870bd4c/FPSGameInfo/SendPlayerEx.uc`).
- `P2GameInfoSingle.SendPlayerEx` sets a local `TravelType=0` for `?load=`/quit paths, but its superclass `FPSGameInfo.SendPlayerEx` hardcodes `ClientTravel(URL, 2, bTravelItems)`; the native call remains Type=2.
- `P2GameInfoSingle.SendPlayerTo` calls `SendPlayerEx(Player, URL)`.
- Both the absolute `Type=0` and relative `Type=2` forms preserve `postal2` + empty `Host` for ordinary map URLs.

### 5.6 Local URL class boundary

The Q1b conclusion applies to URLs that satisfy:

```text
Protocol == DefaultProtocol ("postal2")
and
Host.ArrayNum <= 1 (empty host)
```

An explicit non-default scheme (e.g. `unreal://host/map`) or an explicit non-empty host (e.g. `postal2://host/map`) is outside the single-machine local URL class. Such URLs can reach the `IsInternal()`/`GIsClient` branch or `appLaunchURL`; they are not the Q1b local case.

---

## 6. `GIsClient` inventory

`GIsClient` is at `0x85941d8`. The ELF has 15 references:

| Address | Function | Access |
|---|---|---|
| `0x810bbb4` | `main` | write `1` |
| `0x810c9af` | `main` | write |
| `0x810d009` | `main` | read |
| `0x810d04b` | `main` | read |
| `0x811f533` | `FFeedbackContextAnsi::YesNof` | read |
| `0x817742f` | `ULinker::ULinker` | read |
| `0x81c330f` | `UEngine::InitAudio` | read |
| `0x81c3500` | `UEngine::InitSteam` | read |
| `0x81d1aad` | `UGameEngine::GetMaxTickRate` | read |
| **`0x81d3a58`** | **`UGameEngine::Browse`** | **read** |
| `0x81d4232` | `UGameEngine::Init` | read |
| `0x81d452b` | `UGameEngine::Init` | read |
| `0x81d542a` | `UGameEngine::Exec` | read |
| `0x81d555d` | `UGameEngine::Exec` | read |
| `0x81dcb63` | `UGameEngine::LoadMap` | read |

The only `Browse` reference is the post-`IsInternal` gate at `0x81d3a58`. Neither `FURL::IsInternal` nor `FURL::IsLocalInternal` references `GIsClient`.

---

## 7. Disposition

| Item | Prior status | Q1b result |
|---|---|---|
| `Browse` branch order and two direct `LoadMap` paths | `PARTIAL` | `CONFIRMED (static)` |
| `FURL::IsInternal` semantics | `UNRESOLVED` | `CONFIRMED (static)` |
| `FURL::IsLocalInternal` semantics | `UNRESOLVED` | `CONFIRMED (static)` |
| `GIsClient` inventory / `Browse` read | `PARTIAL` | `CONFIRMED (static)` |
| Single-machine local URL construction | `OPEN` | `CONFIRMED (static)` |
| Local travel vs. `UNetPendingLevel` / `[Engine+0x118]` | `OPEN` | `CONFIRMED (static)` — not constructed/written |
| Runtime branch observation | `NOT_TESTED` | `NOT_PROVEN` — retained |
| GUR-061 overall row | `OPEN_BLOCKED_BY_NATIVE` | **UNCHANGED** |
| Research completeness | `MECHANISM_PARTIAL` | **UNCHANGED** |
| Q2 native inventory transfer / pointer identity | `OPEN` | **NOT ADDRESSED** — unchanged |

The Q1b row in `GUR-061_READONLY_STATIC_RESEARCH.md` §5 is updated from `OPEN (within reviewed scope)` to `CONFIRMED (static)`. The Q1b-related notes in `01_UPENDING_LEVEL_CONSTRUCTION.csv` (`UPL-001`, `UPL-002`, `UPL-008`, `UPL-009`) are updated for consistency.

The authoritative GUR-061 row in `06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` is **not edited**; it remains `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` / `Not reconstructed`. No closure, work-package, or research-completeness status is promoted.

`B-01` in the earlier `GUR-061-F01-F02` re-acceptance package (`Q1b local-travel unresolved` / `OPEN_RETAINED`) is a historical boundary of that package. It is superseded by `Q1B-F01`–`Q1B-F06` here, without editing the earlier package.

Likewise, `RC-07`, `VAL-04`, and `B-01` in the historical `GUR-061` acceptance package record the earlier instruction to keep Q1b `OPEN`. That instruction is superseded for the Q1b sub-question by this explicitly authorized closure; the historical package is not edited and its manifest is not regenerated.

---

## 8. Target package changes

Target root: `analysis/post_closure/gur_061_static_research/`.

| File | Before | After | Status |
|---|---|---|---|
| `GUR-061_READONLY_STATIC_RESEARCH.md` | 19,689 / `3523e845d34d4295cf75c6da5077cd813a28885cefbc1710c01ee776da05af10` | 20,895 / `e39cf9342034e488bdacbbe017ce203ef852d6789cff3d840d4587908766c745` | MODIFIED (Q1b closure) |
| `01_UPENDING_LEVEL_CONSTRUCTION.csv` | 4,113 / `d9b1498eb6086577cd00d3cd539a96c7a08902515f30405b23c670bec3ecbbf1` | 4,321 / `06129d8c0009ec475b151889a45351730430b14db4dad60ecd2075e58b9eea07` | MODIFIED (Q1b notes) |
| `02_NATIVE_INVENTORY_TRANSFER.csv` | 4,077 / `219217e071260e4c0e7f682553c7407f05f267d271cc770df3de5d8b1e8ace62` | 4,077 / `219217e071260e4c0e7f682553c7407f05f267d271cc770df3de5d8b1e8ace62` | UNCHANGED |
| `MANIFEST.sha256` | 320 / `bf661081755d6da7f5181281f189190d989cff81c3dafd9a16e026de27bc8430` | 320 / `c8fbec35c772e1f583318c9d2b947bb994bbe117c292aea2562cc200bd834a5b` | REGENERATED |

Manifest verification: 3/3 entries verify; the manifest self-excludes. The manifest SHA-256 is recorded but not self-covered.

---

## 9. Boundary and baseline checks

| Check | Expected | Observed | Result |
|---|---|---|---|
| GUR-061 register row (line 62) | `OPEN_BLOCKED_BY_NATIVE` / `PRESERVED` / `Not reconstructed` | Exact row unchanged | PASS |
| Global unresolved register hash | `d29b3f8a2ef2e90a9279f12ab2ce26e1a68d9f2edbb88500db33068c4ece740b` | Matches | PASS |
| Global unresolved register cardinality | 89 data rows | 89 | PASS |
| ELF baseline | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | Matches | PASS |
| Disassembly baseline | `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151` | Matches | PASS |
| Canonical DB | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | Matches | PASS |
| Parser V2.1 | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` | Matches | PASS |
| PCE-WS-03 packages | unchanged since baseline | no diff | PASS |
| Phase 2/3 sealed packages | unchanged since baseline | no diff | PASS |
| Prior GUR-061 acceptance package | unchanged since baseline | no diff | PASS |
| GUR-061-F01-F02 package | unchanged since baseline | no diff | PASS |
| WP05 / Phase 3.3 | must not exist | none found | PASS |
| GUR-061 status | not upgraded | `OPEN_BLOCKED_BY_NATIVE` retained | PASS |
| Research completeness | not upgraded | `MECHANISM_PARTIAL` retained | PASS |
| Q1b report row | `CONFIRMED (static)` | present | PASS |

---

## 10. Limitations

- Static branch analysis only; no runtime execution or observation.
- No proof that a particular user action produced a particular URL at runtime.
- No network, `.usa`, save-game, or pointer-identity testing.
- No native inventory-transfer helper analysis; Q2 is outside this package.
- The URL construction analysis covers the default single-machine class (`postal2`, empty host); explicit non-default schemes or hosts are outside the class.
- The conclusion assumes the `[URL] Protocol`/`Host` defaults are not overridden at runtime by command line or configuration; such an override can change the branch class.
- The package is operator-performed verification, not a second-party independent audit.

---

## 11. Artifacts in this package

| File | Purpose |
|---|---|
| `GUR_061_Q1B_FORMAL_ACCEPTANCE.md` | This report |
| `01_Q1B_EVIDENCE_VERIFICATION.csv` | Evidence/address verification matrix |
| `02_Q1B_BRANCH_CASES.csv` | URL-class and branch-case matrix |
| `03_Q1B_BASELINE_AND_BOUNDARY_CHECKS.csv` | Baseline, boundary, and governance checks |
| `04_Q1B_FINDINGS_AND_DISPOSITION.csv` | Findings and disposition |
| `05_GISCLIENT_XREF_INVENTORY.csv` | `GIsClient` reference inventory |
| `MANIFEST.sha256` | SHA-256 manifest covering the six files above; self-excluded |

**Reproduction commands (baseline review):**

```bash
BIN='game/POSTAL 2/System/postal2-bin'
sha256sum "$BIN" /tmp/opencode/postal2_disasm.txt
objdump -d -C -Mintel --start-address=0x81d31a0 --stop-address=0x81d4170 "$BIN"
objdump -d -C -Mintel --start-address=0x82ed720 --stop-address=0x82ed7f0 "$BIN"
addr2line -e "$BIN" -f -C 0x81d3826 0x81d387b 0x81d3a48 0x81d3a58 0x81d3b05 0x81d3b0d
```
