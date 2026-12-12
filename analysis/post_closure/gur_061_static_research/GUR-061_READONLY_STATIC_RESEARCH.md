# GUR-061 — Read-Only Static Research Report

**Project:** POSTAL 2 v5100 Reverse Engineering  
**Program:** Post-Closure Research  
**Task ID:** GUR-061  
**Authorization:** APPROVED — READ-ONLY STATIC RESEARCH (user authorization for bounded delivery)  
**Research mode:** Bounded Read-Only Static Analysis; no game execution, `.usa`, runtime/network testing, dynamic injection, new UELib extraction, parser/importer modification, global CFG reconstruction, or whole-ELF disassembly dump.  
**Target GUR:** GUR-061 — "Where is UPendingLevel constructed/populated, and how is inventory transferred natively?"  
**Output root:** `analysis/post_closure/gur_061_static_research/`  
**Completion status:** `MECHANISM_PARTIAL` (read-only reconnaissance; scope definition only)  
**Related unresolved register:** `analysis/phase3/global_reconciliation_closure_readiness/06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv`, row GUR-061 / UR-WP04-06  
**Pre-existing baseline reused:** `analysis/phase3/workstreams/P3-WP04-native-travel-callback-map-load/` (WP04 native travel baseline) and `/tmp/opencode/postal2_disasm.txt` (55 MB ELF disassembly baseline).  
**Isolation:** This directory is additive and separate; the sealed PCE-WS-03 package (9 files) and Phase 2/3 historical deliveries are untouched and read-only.

---

## 0. Research boundary and constraints

The research is bounded and read-only. It does **not** create WP05 or Phase 3.3, does **not** edit the authoritative GUR-061 row in `06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv`, and does **not** alter any sealed historical delivery. Any status change to GUR-061 requires a separate governance action.

The two constituent questions of GUR-061 are:

1. **Where is `UPendingLevel` constructed/populated?**
2. **How is inventory transferred natively?**

This report answers both from static ELF disassembly and existing decompiled script sources only.

---

## 1. UPendingLevel construction and population

### 1.1 Class layout (from DWARF `ptype`)

| Class | Offset | Field | Size | Notes |
|-------|--------|-------|------|-------|
| `ULevelBase` | +0x9c | — | 4 | base class; `UPendingLevel` shares this layout |
| `UPendingLevel` | +0x8c | `Success` | 4 (UBOOL) | set to 1 by `UNetPendingLevel::NotifyReceivedText` |
| `UPendingLevel` | +0x90 | `SentJoin` | 4 (UBOOL) | set to 1 by `UNetPendingLevel::SendJoin` |
| `UPendingLevel` | +0x94 | `LonePlayer` | 4 (UBOOL) | initialised to 0; no writer located in this research |
| `UPendingLevel` | +0x98 | `FilesNeeded` | 4 (INT) | incremented by `NotifyReceivedText`, decremented by `NotifyReceivedFile` |
| `UPendingLevel` | +0x9c | `Error` (FString) | 12 | initialised empty |
| `UNetPendingLevel` | +0x3c | `UNetDriver*` | 4 | created in ctor via `StaticLoadClass`/`StaticConstructObject` |
| `UGameEngine` | +0x118 | `GPendingLevel` (`UPendingLevel*`) | 4 | written by `Browse`, read by `Tick` pending branch |

### 1.2 Construction sites (only two)

| Site | Function | Address | Pending level type | Context |
|------|----------|---------|--------------------|---------|
| A | `UGameEngine::Browse` → `UNetPendingLevel::UNetPendingLevel(UEngine*, FURL const&)` | `0x81d3b05` calls `0x830c8b0` | `UNetPendingLevel` | network download / join path; instance stored to `[Engine+0x118]` (GPendingLevel) |
| B | `UDemoPlayPendingLevel::UDemoPlayPendingLevel(UEngine*, FURL const&)` → `UPendingLevel::UPendingLevel(UEngine*, FURL const&)` | `0x8302f2c` calls `0x830bf90` | `UPendingLevel` (via demo subclass) | demo playback path; the **only direct xref** to `UPendingLevel` ctor |

### 1.3 Constructor behaviour (`UPendingLevel::UPendingLevel`, `0x830bf90`)

The ctor performs only:
- `ULevelBase` base-class construction (`ULevelBase::ULevelBase(UEngine*, FURL const&)` at `0x81f7330`)
- vtable install at `[ebx]` = `0x849c1e8`, secondary vtable slot at `[ebx+0x28]` = `0x849c270`
- Zero-initialisation of `[ebx+0x9c]` (`Error` pointer), `[ebx+0xa0]`, `[ebx+0xa4]`

The `Success` (`+0x8c`), `SentJoin` (`+0x90`), `LonePlayer` (`+0x94`), and `FilesNeeded` (`+0x98`) fields lie **below** the `ULevelBase` sub-object boundary visible in the ctor; they are zeroed implicitly by the base-class/zero-fill path and explicitly populated only later by the network pending Tick/receive callbacks (see §1.4). No writer to `+0x8c/+0x90/+0x98` was located in any single-player local-travel code path.

### 1.4 Field population (network pending path only)

| Field | Offset | Writer | Address | Semantics |
|-------|--------|--------|---------|-----------|
| `SentJoin` | `+0x90` | `UNetPendingLevel::SendJoin` | `0x830bc97`: `mov [ebx+0x90],1` | join flag set when joining |
| `Success` | `+0x8c` | `UNetPendingLevel::NotifyReceivedText` | `0x830dd53`: `mov [eax+0x8c],1` | download/text handshake succeeded |
| `FilesNeeded` | `+0x98` | `UNetPendingLevel::NotifyReceivedText` | `0x830daa0`: `add [eax+0x98],1` | file count incremented on text notification |
| `FilesNeeded` | `+0x98` | `UNetPendingLevel::NotifyReceivedFile` | `0x830c6bc`: `sub [eax+0x98],1` | file count decremented on received file |

The Tick pending gate at `0x81ddbb8` proceeds to `LoadMap` (vtable `+0xdc` call at `0x81ddc52`) only when `Success != 0 && FilesNeeded == 0 && SentJoin == 0`; otherwise it keeps waiting.

### 1.5 Single-player local travel does **not** construct/populate `UPendingLevel`

- `UGameEngine::SetClientTravel` (`0x81d6320`) writes the travel URL into the viewport fields `+0x118` (TravelType), `+0x11c` (TravelURL string), `+0x120`, `+0x124`, `+0x128` (bTravelItems). It does **not** touch `[Engine+0x118]` (GPendingLevel).
- `UGameEngine::Tick` local-travel branch (`0x81dd594`–`0x81dd6ff`) reads the viewport TravelURL, constructs a temporary `FURL`, calls `[vtable+0xd8]` (= `UEngine::edcamMouseControl`, a no-op stub returning 0; see §2), destroys the temporary `FURL`, and **clears** the viewport TravelURL. It never reads or writes GPendingLevel.
- `UGameEngine::Tick` pending branch (`0x81dd730`) reads `[Engine+0x118]` (GPendingLevel); when NULL it jumps to `0x81dd910` — the independent no-pending path. Local travel follows this no-pending path.

**Conclusion (Q1):** `UPendingLevel` is constructed only in the network `Browse` path (`UNetPendingLevel`) and the demo playback path (`UDemoPlayPendingLevel` → base ctor). Single-player local travel does **not** construct or populate `UPendingLevel`; it follows the pending==NULL branch in `Tick`. `Success`/`SentJoin`/`FilesNeeded` are populated only by the network pending receive callbacks, not by local travel.

---

## 2. The `[vtable+0xd8]` virtual call in Tick local travel

### 2.1 Vtable resolution

`UGameEngine` vtable base: `0x847cca0`. Slot byte offset `0xd8` reads from file address `0x847cd78`, which contains `e0 60 1c 08` = `0x081c60e0`.

Symbol at `0x081c60e0`: `UEngine::edcamMouseControl(UViewport*)`.

Disassembly:
```
081c60e0 <_ZN7UEngine17edcamMouseControlEP9UViewport>:
 81c60e0:	31 c0                	xor    eax,eax     ; return 0
 81c60e2:	c3                   	ret
```

This is an **empty stub / no-op**: it takes no observable action on `this` or its argument, returns 0, and its return value is never checked by the caller.

### 2.2 Call context (`UGameEngine::Tick`, local travel branch)

```
81dd5bd:  mov    ecx, [edi+0x120]   ; viewport->TravelURL.data
81dd5c3:  mov    edx, [edi+0x118]   ; viewport->TravelType
81dd5c9:  mov    esi, [eax+0xd8]    ; UGameEngine vptr -> vtable+0xd8 = edcamMouseControl
81dd5de:  mov    eax, [edi+0x11c]   ; viewport->TravelURL (FString object)  ; or empty string if data is NULL
...
81dd605:  call   FURL::FURL(FURL*, wchar_t const*, ETravelType)  ; temporary FURL on stack
...
81dd626:  mov    [esp], ebx         ; UGameEngine this
81dd629:  mov    [esp+0x4], eax     ; &temporary FURL
81dd62d:  mov    [esp+0x8], ecx     ; string pointer
81dd631:  call   esi                ; call UEngine::edcamMouseControl (no-op)
81dd633:  mov    eax, [ebp-0xdc]    ; temporary FURL address
81dd63c:  call   FURL::~FURL()      ; destroy temporary FURL
81dd641:  lea    eax, [edi+0x11c]   ; &viewport->TravelURL
81dd652:  call   FStringNoInit::operator=(L"")  ; viewport->TravelURL = L""
```

The net effect of the local-travel branch is **consume-and-discard**: read TravelURL, build a throwaway `FURL`, invoke a no-op virtual function, destroy the `FURL`, then clear the viewport TravelURL. It does **not** call `LoadMap`, does **not** touch `GPendingLevel`, and performs **no inventory operation**.

---

## 3. Native inventory transfer — no native helper exists

### 3.1 `ExportTravel` (`0x81d6860`) — text export only

`ExportTravel(FOutputDevice&, AActor*)` is invoked from `Tick` at two sites (main actor list `0x81ddfca`; actor inventory chain `0x81dde0b` / `0x81ddfe8`). Its behaviour:

1. Tests `BYTE PTR [actor+0x1a8] & 0x8` — the `bTravel` flag. If clear, returns immediately (no export).
2. Logs the actor path name (`GetPathName`) under `Exporting travelling actor of class %s`.
3. Iterates the actor's `UProperty` fields (`TFieldIterator`); for each property flagged `bTravel` (byte `0x3e & 0x1`), writes the property name/value as text (`[%i]`, `=%s`).
4. For `UObjectProperty` fields (global `0x86366c8`), walks the object-reference array and writes each referenced actor's path name.

This is **textual property export**, not binary serialisation. It does not construct `UPendingLevel`, does not touch `GPendingLevel`, does not prove cross-travel pointer identity, and is not a native inventory-transfer helper.

### 3.2 `ULevel::SpawnPlayActor` (`0x81f2c20`) — accepted-actor list + travel callbacks

Parses `TArray<FAcceptInfo>` from URL options and, for each accepted actor, invokes `TravelPreAccept` (`[vtable+0x14]`) and `TravelPostAccept` (`[vtable+0x10]`). This is the native carrier of the travel callback sequence; it is **not** an inventory serialiser.

### 3.3 Script-layer carriers (reference semantics, not re-implemented)

From the existing decompiled `.uc` sources (read-only reference only):

- `Inventory.uc` — `TravelPreAccept()` → `GiveTo(Pawn(Owner))`; `TravelPostAccept()` → `PickupFunction(Pawn(Owner))`.
- `Actor.uc` — `bTravel` flag and `TravelPreAccept`/`TravelPostAccept` event declarations.
- `PreLevelChange.uc` — `TravelInv` packing logic.
- `SendPlayerTo.uc` — pre-travel: `TheGameState` inserted into `Player.Pawn` inventory via `AddInventory`; transfer-only pickups re-acquired via `SpawnCopy`+`PickupFunction`; then native travel; `TheGameState = none`.
- `PostTravel.uc` — post-arrival: `TheGameState` recovered from pawn inventory via `FindInventoryType(GameStateClass)`; starting inventory inserted; listed inventory taken/destroyed.

**Conclusion (Q2):** No native inventory-transfer helper function exists in the statically inspected ELF. Native-layer support is limited to the `bTravel` flag, `ExportTravel` textual property export, and `SpawnPlayActor` accepted-actor/travel-callback dispatch. Inventory transfer across levels is carried by script-layer `TravelInv` packing plus the `GameState` carrier inserted into the pawn inventory chain, not by a native serialiser.

---

## 4. Pointer identity and conservation — not provable from static evidence

Consistent with the sealed PCE-WS-03 disposition and the authoritative GUR-061 register row:

- No inventory item instance is proven to survive level travel with an identical pointer; instances are destroyed/respawned or re-looked-up by class (`FindInventoryType`).
- `GameState` is recovered after travel by class lookup, not by original-pointer restoration.
- `SpawnCopy`, `CreateInventoryByClass`, and `AddInventory` create new instances; `TakeInventoryFromPlayer`/`Destroy()` remove instances.
- No global money/ammo/inventory-membership conservation invariant is evidenced.
- The `Travel` callbacks and the `GameState` carrier are **not** accepted as proof of cross-travel pointer identity, and **not** accepted as transfer completion.

---

## 5. Findings summary

| Question | Static finding | Status |
|----------|----------------|--------|
| Q1a: Where is `UPendingLevel` constructed? | `UGameEngine::Browse` → `UNetPendingLevel` ctor (`0x830c8b0`, stored to `[Engine+0x118]`); `UDemoPlayPendingLevel` ctor → base `UPendingLevel` ctor (`0x830bf90`, xref `0x8302f2c`). Only two sites. | CONFIRMED (static) |
| Q1b: Does local travel construct/populate `UPendingLevel`? | No. Local travel follows the pending==NULL branch in `Tick`; `SetClientTravel` only writes viewport TravelURL fields. | CONFIRMED (static) |
| Q1c: Who writes `Success`/`SentJoin`/`FilesNeeded`? | Network pending callbacks only: `SendJoin` (`+0x90`=1), `NotifyReceivedText` (`+0x8c`=1, `+0x98`++), `NotifyReceivedFile` (`+0x98`--). | CONFIRMED (static, network path) |
| Q2a: Is there a native inventory-transfer helper? | No. `ExportTravel` is text property export; `SpawnPlayActor` handles accepted actors + callbacks; no native serialiser located. | CONFIRMED (negative finding) |
| Q2b: How is inventory transferred? | Script-layer `TravelInv` packing + `GameState` carrier in pawn inventory chain; native `bTravel` flag + `ExportTravel` text export + `TravelPreAccept`/`TravelPostAccept` callbacks. | CONFIRMED (mechanism location) |
| Cross-travel pointer identity | Not provable statically; no instance proven to keep the same pointer across travel. | NOT_VERIFIABLE |
| Inventory conservation | Not provable statically; no global invariant evidenced. | NOT_VERIFIABLE |

---

## 6. Protected baselines (read-only, verified pre/post)

| Baseline | Expected SHA-256 | Observed SHA-256 | Result |
|----------|------------------|------------------|--------|
| Database `database/postal2_reverse.sqlite3` | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | unchanged | MATCH |
| ELF `game/POSTAL 2/System/postal2-bin` | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | unchanged | MATCH |
| Parser V2.1 `.../parser_v2/12_pilot_var_parser_v2_1.py` | `4246ec9121c38ea72150ee12adc33c6d9fef2adde3916936c4c3517a2f52aa60` | unchanged | MATCH |
| WP03 disassembly `/tmp/opencode/postal2_disasm.txt` | `97a3b48cc5541dfadd988e6267323a9720db3022efa7ac7be56ca967cc110151` | unchanged | MATCH |

No protected resource was modified by this research.

---

## 7. Governance statement

- **GUR-061 authoritative row** in `06_GLOBAL_UNRESOLVED_EVIDENCE_REGISTER.csv` is **not edited**; it remains `OPEN_BLOCKED_BY_NATIVE` / disposition `PRESERVED` / notes `Not reconstructed`.
- **No register, closure, or work-package status was changed** by this report.
- **Phase 3 administrative closure** (`P3-AC-2026-12-10`) and WP01–WP04 statuses are unchanged; WP04 remains `PARTIAL` with `UR-WP04-06` unresolved.
- **Sealed PCE-WS-03 package** (9 files, `analysis/post_closure/native_inventory_transfer/PCE-WS-03/` and `analysis/post_closure/independent_acceptance/PCE-WS-03/`) is untouched and read-only.
- **No WP05 / Phase 3.3 is created** by this delivery.
- **89-entry global unresolved evidence register** is unchanged (SHA-256 `d29b3f8a2ef2e90a9279f12ab2ce26e1a68d9f2edbb88500db33068c4ece740b`).
- This research output directory is **additive and separate**; it contains exactly the files listed in §8.
- **No runtime behaviour is confirmed.** All conclusions are bounded static evidence; `NOT_VERIFIABLE` items are not upgraded.

---

## 8. Delivery artifacts (exactly 4 files)

| # | File | Description |
|---|------|-------------|
| 1 | `GUR-061_READONLY_STATIC_RESEARCH.md` | This report (bounded static findings for GUR-061) |
| 2 | `01_UPENDING_LEVEL_CONSTRUCTION.csv` | `UPendingLevel` construction/population evidence ledger |
| 3 | `02_NATIVE_INVENTORY_TRANSFER.csv` | Native inventory-transfer evidence ledger |
| 4 | `MANIFEST.sha256` | Covers files 1–3; excludes itself |

**Manifest verification:** `sha256sum -c MANIFEST.sha256` verifies files 1–3; `MANIFEST.sha256` self-excludes; directory contains exactly 4 files.

---

## 9. Recommended future research (separate authorization required)

1. Runtime observation (game execution / `.usa` / network testing) to confirm pointer identity and inventory conservation across travel — outside current static scope.
2. Deep bounded dataflow of `UPendingLevel` construction/population and any native inventory-transfer helper — would require targeted disassembly beyond current read-only baseline reuse or new UELib extraction (both outside current authorization).
3. ELF registration-chain analysis for `__NFUN_272__` (`SetOwner`) if native registration beyond source semantics is required.
4. Exhaustive tracing of `bTakePlayerInventory` set paths, including mod/config paths and per-level conditions.

These are **not** performed by this report and require separate authorization.
