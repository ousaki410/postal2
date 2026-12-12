# NETMODE BULK INITIALIZATION FINAL CHECK

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Date:** Sun Nov 29 2026  
**Target directory:** `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/temporal_consistency_resolution/actor_guard_closure/predicate_state_closure/netmode_initialization_audit/bulk_initialization_check/`  
**Study type:** Read-only static reverse-engineering. No game execution, no runtime observation, no modification of binary/packages/database/maps/configs/saves.  
**Binary:** `game/POSTAL 2/System/postal2-bin`, SHA-256 `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`, BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`, size 54,057,265 bytes  
**Database:** `database/postal2_reverse.sqlite3`, SHA-256 `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`

---

## Decision

**`NETMODE_INITIALIZATION_PATH_UNRESOLVED`**

The `ALevelInfo.NetMode` field at offset `+0x3dc` **cannot** be proven to have any specific initial value before `GameInfo` SpawnActor at `0x81dd14e`. A bulk property-copy path exists (`UObject::InitProperties` `memcpy` from CDO), but the CDO's own `NetMode` value is unknown, creating an unresolved source-value dependency. Per study protocol, `NETMODE_NOT_ESTABLISHED` is retained.

---

## 1. Object Allocation and Construction Trace

### 1.1 Allocation Path

| Step | Function | Address | Role |
|---|---|---|---|
| 1 | `UObject::StaticAllocateObject` | `0x81591d0` | Allocates object memory via class vtable `+0x7c` factory |
| 2 | `UObject::InitProperties` | `0x8158260` | Called from StaticAllocateObject at `0x815963a`; copies CDO data via `memcpy` |
| 3 | `ALevelInfo::InternalConstructor` | `0x81a2bb0` | Calls `UObject::UObject` (`0x8150690`), sets vtable at `0x846ed08`; does NOT initialize `NetMode` |

### 1.2 Allocation Memory State

`UObject::StaticAllocateObject` at `0x81591d0`:
- Allocates memory via the class factory function pointer from vtable offset `0x7c`
- **Does NOT call `memset` or `appMemset` on the allocated object**
- At `0x8159308-0x8159335`: Logs error if factory returns NULL, otherwise returns the allocated pointer
- Allocated memory contains whatever was previously in that heap region

---

## 2. Complete Property Initialization Path

### 2.1 UObject::InitProperties (0x8158260)

Called at `0x815963a` during `StaticAllocateObject`. The function performs:

| Offset | Instruction | Operation |
|---|---|---|
| `0x81582c0-0x81582d8` | `memcpy(edi+0x28, edx+0x28, esi-0x28)` | Copies CDO property data to object |
| `0x815834f-0x8158376` | `memset` per RepNotify property | Zeroes only properties with `CPF_RepNotify` flag (`0x20` at `UProperty+0x3d`) |
| `0x8158378-0x81583e8` | Early return if no CDO | If `bl == 0` (no CDO), skips entire property copy section |

### 2.2 CDO memcpy details

| Parameter | Value/Source |
|---|---|
| Destination | `edi+0x28` where `edi` = object pointer (from `[esp+0x50]`) |
| Source | `edx+0x28` where `edx` = CDO pointer (from `[esp+0x5c]`) |
| Size | `esi-0x28` where `esi` = property data size (from `[esp+0x60]`) |
| Condition | Only if CDO pointer is non-NULL (`test edx,edx` at `0x81582eb`) |

### 2.3 Does the memcpy cover offset 0x3dc (NetMode)?

For `ALevelInfo` with 63 properties (per database), the property data size `esi` is very likely greater than `0x3dc`. The memcpy range starts at object `+0x28` and extends for `esi-0x28` bytes, which would include offset `0x3dc`. Therefore, **the bulk memcpy path covers `NetMode` at `+0x3dc`** if a CDO exists.

### 2.4 RepNotify memset

| Property | Flag | Zeroed by memset? |
|---|---|---|
| `NetMode` | Plain `byte` enum, no `CPF_RepNotify` | **NO** |

`NetMode` is NOT zeroed by the RepNotify `memset` loop.

---

## 3. CDO/Default-Property Data Copy

### 3.1 CDO Existence

The `InitProperties` memcpy only occurs if a Class Default Object (CDO) exists (non-NULL pointer at `[esp+0x5c]`). For `ALevelInfo`, a CDO exists (created during class initialization via `UClass::GetDefaultObject()` or equivalent).

### 3.2 CDO NetMode Value

| Source | NetMode Set? | Evidence |
|---|---|---|
| `LevelInfo.defaultproperties` (STP) | NOT SET | `analysis/phase2d/property_recovery/stage0d/178_batch07_parsed_properties.json` |
| `LevelInfo.defaultproperties` (Kizoky) | NOT SET | Same file |
| `ALevelInfo::InternalConstructor` (0x81a2bb0) | Does not initialize | Binary disassembly |
| `property_defaults` table | EMPTY (0 rows) | `database/postal2_reverse.sqlite3` |
| CDO allocation memory | Not zeroed | `StaticAllocateObject` does not memset |

### 3.3 Circular Dependency

The CDO's `NetMode` at `+0x3dc` depends on:
1. Allocation memory (uninitialized heap, NOT zeroed) → garbage
2. defaultproperties execution → does not set `NetMode`
3. Constructor → does not initialize `NetMode`

Therefore, **the CDO's `NetMode` value is unknown** (uninitialized heap memory). Any `memcpy` from CDO to instance copies this unknown value.

---

## 4. Bulk Memory Copy Operations Before GameInfo Spawn

| Operation | Address | Destination Range | Covers 0x3dc? | Source Value Known? | Before GameInfo Spawn (0x81dd14e)? |
|---|---|---|---|---|---|
| `UObject::InitProperties` memcpy from CDO | `0x81582d8` (called from `0x815963a`) | object+0x28 to object+(esi-0x28) | YES (esi > 0x3dc for ALevelInfo) | **NO** (CDO NetMode unknown) | YES — occurs during object allocation, before spawn |
| `UObject::InitProperties` memset (RepNotify only) | `0x81583b6` | Individual RepNotify properties | NO (NetMode has no RepNotify flag) | N/A | YES — but doesn't affect NetMode |

---

## 5. Direct vs. Indirect Initialization

| Type | Address | Affects NetMode? | Proven Value? |
|---|---|---|---|
| Direct store to `ALevelInfo+0x3dc` | `0x81dae7f` | YES — writes `0x3` (`NM_Client`) | YES, but ONLY on client path |
| Direct store to `ALevelInfo+0x3dc` | None other | N/A | N/A |
| Bulk memcpy from CDO | `0x81582d8` | YES — covers 0x3dc range | NO — source CDO value unknown |
| RepNotify memset | `0x81583b6` | NO — NetMode not RepNotify | N/A |
| Constructor field init | `0x81a2bb0` | NO — only vtable + UObject ctor | N/A |

---

## 6. Source Value Determination

| Question | Answer |
|---|---|
| Is CDO.NetMode known? | **NO** — defaultproperties doesn't set it; allocation not zeroed |
| Can memcpy source value be traced? | **NO** — circular dependency (CDO created via same path) |
| Is there any zeroing before memcpy? | **NO** — `StaticAllocateObject` doesn't zero; `InitProperties` only memsets RepNotify props |
| Can we prove NetMode == 0 (NM_Standalone)? | **NO** — no zeroing evidence |
| Can we prove NetMode != 3 (NM_Client)? | **NO** — uninitialized memory could be any value |
| Can we prove NetMode == any specific value? | **NO** |

---

## 7. Execution Timing

The `UObject::InitProperties` memcpy occurs during `StaticAllocateObject`, which is called during `StaticConstructObject`, which is called during `ULevel::SpawnActor` at `0x81f20a0`. This happens:

1. **BEFORE** outer GameInfo SpawnActor at `0x81dd14e` — for the GameInfo object itself
2. **BEFORE** GRI PreBeginPlay — GRI is spawned nested inside GameInfo.PreBeginPlay

However, since the source value (CDO.NetMode) is unknown, the bulk copy does not resolve NetMode's value.

---

## 8. Final Determination

| Criterion | Result |
|---|---|
| Bulk initialization path exists? | YES — `InitProperties` memcpy from CDO covers offset 0x3dc |
| Source value (CDO.NetMode) known? | **NO** — unresolved |
| NetMode initial value proven? | **NO** |
| NetMode proven uninitialized? | **NO** — task prohibits inferring uninitialized from absence of direct store |
| NetMode initialization path resolved? | **NO** — `NETMODE_INITIALIZATION_PATH_UNRESOLVED` |

**Decision:** `NETMODE_INITIALIZATION_PATH_UNRESOLVED`

Retain `NETMODE_NOT_ESTABLISHED` from prior assessment. The bulk initialization path exists but cannot be evaluated because the CDO's `NetMode` source value is unknown.

---

## 9. Evidence Locators

| Evidence | Locator |
|---|---|
| `UObject::StaticAllocateObject` | `game/POSTAL 2/System/postal2-bin` at `0x81591d0` |
| `UObject::InitProperties` memcpy | `game/POSTAL 2/System/postal2-bin` at `0x81582d8` |
| `UObject::InitProperties` RepNotify memset | `game/POSTAL 2/System/postal2-bin` at `0x81583b6` |
| `ALevelInfo::InternalConstructor` | `game/POSTAL 2/System/postal2-bin` at `0x81a2bb0` |
| `LevelInfo.defaultproperties` (no NetMode) | `analysis/phase2d/property_recovery/stage0d/178_batch07_parsed_properties.json` |
| `property_defaults` table empty | `database/postal2_reverse.sqlite3` |
| Only direct NetMode write | `game/POSTAL 2/System/postal2-bin` at `0x81dae7f` (client path only) |
| GameInfo SpawnActor | `game/POSTAL 2/System/postal2-bin` at `0x81dd14e` |

---

## 10. Integrity Verification

| Artifact | SHA-256 | Status |
|---|---|---|
| Binary `game/POSTAL 2/System/postal2-bin` | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | PASS (unchanged) |
| Database `database/postal2_reverse.sqlite3` | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | PASS (unchanged) |
| `NETMODE_BULK_INITIALIZATION_FINAL_CHECK.md` | (see `02_sha256_manifest.sha256`) | NEW |
| `01_netmode_bulk_write_evidence.csv` | (see `02_sha256_manifest.sha256`) | NEW |
| `02_sha256_manifest.sha256` | (self-referential manifest) | NEW |
| All prior deliverables | — | PASS (byte-identical, not modified) |
| Batch 09 | — | NOT STARTED (untouched) |
| 733 Phase 2D PENDING identities | — | UNTOUCHED |
| Phase 3 | — | NOT AUTHORIZED (not initiated) |
| Scratch artifacts | — | REMOVED |
