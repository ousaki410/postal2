# NETMODE PRE-SPAWN INITIALIZATION AUDIT

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Date:** Sun Nov 29 2026  
**Target directory:** `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/temporal_consistency_resolution/actor_guard_closure/predicate_state_closure/netmode_initialization_audit/`  
**Study type:** Read-only static reverse-engineering. No game execution, no runtime observation, no modification of binary/packages/database/maps/configs/saves.  
**Binary:** `game/POSTAL 2/System/postal2-bin`, SHA-256 `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`, BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`, size 54,057,265 bytes  
**Database:** `database/postal2_reverse.sqlite3`, SHA-256 `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`

---

## Executive Summary

This deliverable reassesses the claim that "non-client `Level.NetMode != NM_Client` is proven because no pre-spawn write of value 3 was found." The reassessment concludes that **this claim is NOT proven**. On non-client startup paths, `Level.NetMode` is never explicitly written before the outer GameInfo `SpawnActor` call at `0x81dd14e`, and its initial value cannot be established from available static evidence.

### Reassessed Final Conclusions

| Question | Answer |
|---|---|
| Is `Level.NetMode` initial value proven? | **NO** — `NETMODE_NOT_ESTABLISHED` |
| Is non-client `NetMode != NM_Client` actually proven? | **NO** — cannot be proven; NetMode is never written on non-client paths before GameInfo spawn |
| Which startup paths are proven protected by short-circuit? | **Client only** — `PROVEN_NM_CLIENT` |
| Which paths may evaluate BaseMutator while Level.Game is NULL? | **All non-client paths** — `NETMODE_NOT_ESTABLISHED`, so BaseMutator expression result is `UNKNOWN` |
| Do native null-receiver semantics remain unresolved? | **YES** — `NULL_RECEIVER_SEMANTICS_UNRESOLVED` (unchanged) |

---

## 1. NetMode Field Identity

### 1.1 Owning Object and Class

| Attribute | Value |
|---|---|
| Owning class | `ALevelInfo` (class_id 1277, package `Engine`) |
| Field name | `NetMode` |
| Field offset | `0x3dc` (1 byte) |
| Field type | `byte` (enum `ENetMode`: `NM_Standalone=0`, `NM_DedicatedServer=1`, `NM_ListenServer=2`, `NM_Client=3`) |
| Declaration | `var enum ENetMode { NM_Standalone, NM_DedicatedServer, NM_ListenServer, NM_Client } NetMode;` |

### 1.2 Relationship to Address Written at 0x81dae7f

The instruction at `0x81dae7f` is:
```
mov BYTE PTR [eax+0x3dc],0x3
```

Where `eax` is the return value of `ULevel::GetLevelInfo()` (called at `0x81dae7a`), which returns the `ALevelInfo*` pointer stored at `ULevel+0x2c`. Therefore `eax+0x3dc` is `ALevelInfo.NetMode`. The value written is `0x3` = `NM_Client`.

**Confirmed:** The write at `0x81dae7f` targets `ALevelInfo.NetMode` at offset `0x3dc`, writing `NM_Client` (3).

---

## 2. Initial Field State Analysis

### 2.1 Field Declaration and Type Evidence

| Source | Evidence |
|---|---|
| Database `properties` table | class_id 1277 (`LevelInfo`), property `NetMode`, type not explicitly stored as enum but declaration confirmed via parsed class source |
| Parsed class source (STP/Kizoky) | `analysis/phase2d/property_recovery/stage0d/178_batch07_parsed_properties.json` — `LevelInfo.defaultproperties` does **not** set `NetMode` |
| Reference source | `ref/v1407-stp/Engine/Classes/LevelInfo.uc` — `var enum ENetMode { ... } NetMode;` with no default assignment |
| `property_defaults` table | EMPTY (0 rows) — no CDO default values in database |

### 2.2 Native Constructor Analysis

| Constructor | Address | Initializes NetMode? |
|---|---|---|
| `UObject::UObject` | `0x8150690` | Only sets vtable pointer; does not zero object memory |
| `UObject::UObject(EStaticConstructor,...)` | `0x81506a0` | Initializes specific UObject header fields (offsets 0x4, 0x8, 0xc, 0x10, 0x14, 0x18, 0x1c, 0x20, 0x24) but NOT the full object; NetMode at 0x3dc is not touched |
| `AActor::InternalConstructor` | `0x81a29f0` | Calls `UObject::UObject`, sets vtable; does not initialize `bGameRelevant` or any Actor field |
| `ALevelInfo::InternalConstructor` | `0x81a2bb0` | Calls `UObject::UObject`, sets vtable at `0x846ed08`; **does NOT initialize `NetMode`** or any LevelInfo field |

### 2.3 Memory Allocation Analysis

`UObject::StaticAllocateObject` at `0x81591d0`:
- Allocates object memory via the global allocator (function pointer from class vtable at offset `0x7c`)
- **Does NOT call `memset` or `appMemset` on the entire allocated object**
- Only initializes specific UObject header fields after allocation
- Allocated memory contains whatever garbage was previously in that heap region

`UObject::InitProperties` at `0x8158260`:
- Called at `0x815963a` during `StaticAllocateObject`
- Copies CDO data via `memcpy` if a Class Default Object exists (offsets 0x28 through end of CDO)
- Zero-initializes only properties with flag `0x20` (CPF_RepNotify) via `memset`
- `NetMode` is a plain `byte` enum property without CPF_RepNotify → **NOT zeroed by this memset**
- CDO data copy would copy the CDO's `NetMode` byte, but the CDO's own `NetMode` value is also unknown (CDO creation has the same initialization problem)

### 2.4 Defaultproperties Analysis

| Source | NetMode Set? |
|---|---|
| `LevelInfo.defaultproperties` (STP) | NOT SET |
| `LevelInfo.defaultproperties` (Kizoky) | NOT SET |

### 2.5 Initial Value Conclusion

**`Level.NetMode` initial value is NOT ESTABLISHED.** No evidence path establishes a known initial value:
- Allocator does not zero memory
- No constructor initializes NetMode
- No defaultproperties sets NetMode
- `property_defaults` table is empty
- `InitProperties` memset does not cover NetMode (no CPF_RepNotify flag)
- CDO memcpy depends on CDO's own unknown NetMode value

---

## 3. NetMode Write Sites (Complete Binary Search)

A comprehensive binary search for all instructions writing to `ALevelInfo.NetMode` (offset `0x3dc`) found exactly **one** write site in the entire binary:

| Address | Context | Value | Timing vs GameInfo Spawn (0x81dd14e) |
|---|---|---|---|
| `0x81dae7f` | `UGameEngine::LoadMap` client branch | `0x3` (`NM_Client`) | **BEFORE** GameInfo spawn at `0x81dd14e` |

No other instruction in the binary writes to offset `0x3dc` of any register that could be an `ALevelInfo` pointer. The `ULevel::Listen` write at `0x81f84f1` (writing `NM_ListenServer=2` or `NM_DedicatedServer=1`) occurs **AFTER** GameInfo spawn and `Level.Game` assignment at `0x81dd156`, so it cannot affect `GRI.PreBeginPlay`.

---

## 4. Startup Path Enumeration

### 4.1 Control Flow Before GameInfo Spawn

The relevant code sequence in `UGameEngine::LoadMap`:

1. Level loaded via `StaticLoadObject` at `0x81d732d`
2. `ULevel::GetLevelInfo()` called at `0x81d734f` to obtain `ALevelInfo*`
3. Various LevelInfo fields set (e.g., byte at `+0x3d4`, NOT `NetMode` at `+0x3dc`)
4. **Client branch:** `if (URL.HasOption(L"client"))` → write `NetMode = 3` at `0x81dae7f`
5. `FURL::GetOption(L"load", ...)` at `0x81daeb3` — both branches converge
6. URL processing and class resolution (`0x81dcf82` → `StaticLoadClass`)
7. **GameInfo spawn** at `0x81dd14e` — outer `ULevel::SpawnActor`
8. `Level.Game` assigned at `0x81dd156` (AFTER GameInfo spawn returns)
9. GRI spawned inside GameInfo.PreBeginPlay (during outer SpawnActor)
10. `eventInitGame` at `0x81db8aa`

### 4.2 Path Classification Matrix

| Startup Path | Control Flow Branch | NetMode Write Before Spawn? | NetMode Value at GRI.PreBeginPlay | Classification |
|---|---|---|---|---|
| Network client | `URL.HasOption(L"client")` = true → takes client branch | YES — `0x81dae7f` writes `0x3` (`NM_Client`) | `NM_Client` (3) | `PROVEN_NM_CLIENT` |
| Standalone | `URL.HasOption(L"client")` = false → skips client branch | NO — no NetMode write before spawn | Unknown (allocator garbage) | `NETMODE_NOT_ESTABLISHED` |
| Dedicated server | `URL.HasOption(L"client")` = false → skips client branch | NO — no NetMode write before spawn | Unknown (allocator garbage) | `NETMODE_NOT_ESTABLISHED` |
| Listen server | `URL.HasOption(L"client")` = false → skips client branch | NO — no NetMode write before spawn (Listen writes after spawn) | Unknown (allocator garbage) | `NETMODE_NOT_ESTABLISHED` |

---

## 5. GRI Predicate Re-Evaluation

### 5.1 Predicate Expression

```
!bGameRelevant && (Level.NetMode != NM_Client)
```

This is the INNER_AND left operand of the full guard:
```
if ( (!bGameRelevant && (int(Level.NetMode) != int(NM_Client))) && !(Level.Game.BaseMutator.CheckRelevance(self)) )
    Destroy();
```

Operator identities accepted as established: `__NFUN_129__` = `!`, `__NFUN_130__` = `&&` (short-circuit), `__NFUN_155__` = `!=` (int).

### 5.2 State at GRI.PreBeginPlay

| Variable | Value | Classification |
|---|---|---|
| `Level.Game` | `NULL` | PROVEN (assigned at 0x81dd156 after outer SpawnActor returns) |
| `GameInfo.BaseMutator` | `NULL` | PROVEN (InitGame not yet run) |
| `bGameRelevant` (GRI) | UNKNOWN | No v5100 CDO evidence |
| `Level.NetMode` | See path matrix below | See path matrix below |

### 5.3 Per-Path Predicate Evaluation

| Startup Path | `Level.NetMode` | `int(Level.NetMode) != int(NM_Client)` | `!bGameRelevant` | INNER_AND Result | BaseMutator Expression Evaluated? | Classification |
|---|---|---|---|---|---|---|
| Client | `NM_Client` (3) | `false` (PROVEN) | UNKNOWN | `false` (short-circuit at NetMode check) | **NO** — dereference never reached | `PROVEN_SKIPPED` |
| Standalone | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | `UNKNOWN` |
| Dedicated server | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | `UNKNOWN` |
| Listen server | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | UNKNOWN | `UNKNOWN` |

### 5.4 Key Reassessment

The previous claim that "non-client `NetMode != NM_Client` is proven because no pre-spawn write of value 3 was found" is **invalid**. Absence of a write of value 3 does NOT establish that the value is not 3. On non-client paths, `NetMode` contains uninitialized heap memory that could be any value, including `3` (`NM_Client`). Without proof of zero-initialization or an explicit write of a non-3 value, `NetMode != NM_Client` cannot be proven for any non-client path.

---

## 6. Null-Receiver Boundary

### 6.1 Script-Level Protection

The `&&` operator is short-circuit (proven via `AndAnd_BoolBool` native(130)). On the **client path**, this short-circuit provably prevents the `Level.Game.BaseMutator.CheckRelevance(self)` dereference from being reached. On **non-client paths**, the short-circuit behavior depends on `Level.NetMode` (UNKNOWN) and `bGameRelevant` (UNKNOWN), so the dereference may or may not be reached.

### 6.2 Native Null-Receiver Semantics

**`NULL_RECEIVER_SEMANTICS_UNRESOLVED`.** This classification is retained from prior work. Whether the UnrealScript VM crashes with "Accessed None", returns a default value, or exhibits other behavior when dereferencing `Level.Game.BaseMutator` on a NULL `Level.Game` cannot be determined from static analysis.

---

## 7. Integrity Verification

| Artifact | SHA-256 | Status |
|---|---|---|
| Binary `game/POSTAL 2/System/postal2-bin` | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | PASS (unchanged) |
| Database `database/postal2_reverse.sqlite3` | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | PASS (unchanged) |
| `NETMODE_PRESPAWN_INITIALIZATION_AUDIT.md` | (see `03_sha256_manifest.sha256`) | NEW |
| `01_netmode_field_initialization.csv` | (see `03_sha256_manifest.sha256`) | NEW |
| `02_startup_path_netmode_matrix.csv` | (see `03_sha256_manifest.sha256`) | NEW |
| `03_sha256_manifest.sha256` | (self-referential manifest) | NEW |
| All prior deliverables | — | PASS (byte-identical, not modified) |
| Batch 09 | — | NOT STARTED (untouched) |
| 733 Phase 2D PENDING identities | — | UNTOUCHED |
| Phase 3 | — | NOT AUTHORIZED (not initiated) |
| Scratch artifacts (`/tmp/opencode/predicate_state/`) | — | REMOVED |

---

## 8. Evidence Locators

| Evidence | Locator |
|---|---|
| `ALevelInfo.NetMode` field at offset `0x3dc` | `database/postal2_reverse.sqlite3` properties table; DWARF analysis; prior research |
| NetMode declaration (`var enum ENetMode NetMode`) | `ref/v1407-stp/Engine/Classes/LevelInfo.uc`; `analysis/phase2d/property_recovery/stage0d/178_batch07_parsed_properties.json` |
| `LevelInfo.defaultproperties` (no NetMode) | `analysis/phase2d/property_recovery/stage0d/178_batch07_parsed_properties.json` |
| `ALevelInfo::InternalConstructor` (no NetMode init) | `game/POSTAL 2/System/postal2-bin` at `0x81a2bb0` |
| `UObject::UObject` (no memory zeroing) | `game/POSTAL 2/System/postal2-bin` at `0x8150690` |
| `UObject::StaticAllocateObject` (no memory zeroing) | `game/POSTAL 2/System/postal2-bin` at `0x81591d0` |
| `UObject::InitProperties` (memset only for CPF_RepNotify props) | `game/POSTAL 2/System/postal2-bin` at `0x8158260` |
| Only NetMode write site (0x03 at 0x81dae7f) | `game/POSTAL 2/System/postal2-bin` at `0x81dae7f` |
| `ULevel::GetLevelInfo` returns `ALevelInfo*` at `ULevel+0x2c` | `game/POSTAL 2/System/postal2-bin` at `0x81e0380` |
| GameInfo spawn at `0x81dd14e` | `game/POSTAL 2/System/postal2-bin` |
| `Level.Game` assignment at `0x81dd156` | `game/POSTAL 2/System/postal2-bin` |
| `ULevel::Listen` NetMode write at `0x81f84f1` (AFTER spawn) | `game/POSTAL 2/System/postal2-bin` |
| `bGameRelevant` UNKNOWN | `database/postal2_reverse.sqlite3` property_id 15020; `property_defaults` empty |

---

## 9. Notes

- The single binary-wide search confirmed exactly one instruction writes to offset `0x3dc`: `0x81dae7f` writing `0x03` (`NM_Client`). No other write to `ALevelInfo.NetMode` exists in the binary.
- `ULevel::Listen` writes `NetMode = 2` or `1` at `0x81f84f1`, but this is called at `0x81db57b` which is **after** GameInfo spawn at `0x81dd14e` and `Level.Game` assignment at `0x81dd156`. It cannot affect `GRI.PreBeginPlay`.
- The `InitProperties` memset loop only zeroes properties with CPF_RepNotify flag (`0x20` at `UProperty+0x3d`). `NetMode` is a plain byte enum without this flag.
- Even if `InitProperties` copies CDO data via memcpy (covering offset `0x3dc`), the CDO's own `NetMode` value is unknown, creating a circular dependency that cannot be resolved statically.
- No universal protection result can be forced across startup modes. The previous claim of proven non-client protection is withdrawn.
