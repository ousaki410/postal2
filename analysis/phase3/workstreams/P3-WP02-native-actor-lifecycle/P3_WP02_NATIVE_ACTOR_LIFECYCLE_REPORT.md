# Phase 3.2 — WP02 Native Actor Lifecycle Verification Report

**Project:** POSTAL 2 v5100 static reverse-engineering baseline
**Phase:** 3.2 (authorized work package)
**Work package:** P3-WP02 — Native Actor Lifecycle
**Status:** `PARTIALLY_CONFIRMED` / `CLOSED_WITH_UNRESOLVED_EVIDENCE`
**Evidence rows:** 50 (`07_P3_WP02_EVIDENCE_TRACEABILITY.csv`)
**Runtime/save-file access:** none
**Protected-source modifications:** none

---

## 1. Scope and Method

This work package verifies the native actor lifecycle — spawn, possession, destruction and the PRI/GRI replication chain — using only:

- existing extracted UnrealScript bodies under `decompiled_functions/`;
- the existing SQLite declaration database `database/postal2_reverse.sqlite3` (read-only queries);
- static ELF inspection of `game/POSTAL 2/System/postal2-bin` at recorded virtual addresses;
- the existing full disassembly at `/tmp/opencode/postal2_disasm.txt` for cross-checking call sites.

No game process was started, no save file was read or written, and no protected resource was modified. A static call site proves only that the code path exists; it does not prove runtime execution, ordering or success.

The lifecycle is split into four evidence stages:
1. **Spawn** — `ULevel::SpawnActor` object creation and script hook dispatch (`PreBeginPlay` → `BeginPlay` → `PostBeginPlay` → native `+0x110` → script `SetInitialState`);
2. **Possession** — `Controller.Possess` → `Pawn.PossessedBy` (script) and the unresolved native `execSpawn` bridge;
3. **Destruction** — script `Destroy` → `AActor::execDestroy` → `ULevel::DestroyActor` → pre-destruction event → `PostScriptDestroyed` → `Destroyed` → `LostChild` → `bDeleteMe` → `ConditionalDestroy` → `AActor::Destroy` → `UObject::Destroy`;
4. **PRI/GRI replication** — `GameInfo.PreBeginPlay` spawns GRI, `Controller.PostBeginPlay` spawns PRI, `Login` assigns GRI, `PRI.Destroyed` calls `GRI.RemovePRI`, `Controller.Destroyed` destroys PRI.

---

## 2. SpawnActor Native Dispatch

`ULevel::SpawnActor` at ELF `0x81f20a0` is the native actor creation entry point.

### 2.1 Object creation
At `0x81f2392` the function calls `UObject::StaticConstructObject` (`0x815a6c0`) and stores the returned object pointer at `0x81f2397`. This is the native allocation path (`P3-WP02-E001`).

### 2.2 Script hook dispatch order
The spawn sequence dispatches four script events with `bDeleteMe` checks after each of the first three:

| Order | Hook | FName global | FindFunctionChecked | ProcessEvent | bDeleteMe guard |
|---|---|---|---|---|---|
| 1 | `PreBeginPlay` | `0x86372fc` (nm `ENGINE_PreBeginPlay`) | `0x81f2646` | `0x81f2662` | `0x81f2664` test `[esi+0x28],0x10` |
| 2 | `BeginPlay` | `0x8637300` (nm `ENGINE_BeginPlay`) | `0x81f2687` | `0x81f26a3` | `0x81f26a5` test `[esi+0x28],0x10` |
| 3 | `PostBeginPlay` | `0x86372f8` (nm `ENGINE_PostBeginPlay`) | `0x81f27c1` | `0x81f27dd` | `0x81f27df` test `[esi+0x28],0x10` |
| 4 | native `+0x110` | — | — | — | none |
| 5 | `SetInitialState` | `0x86372d8` (nm `ENGINE_SetInitialState`) | `0x81f280d` | `0x81f2829` | none |

Each dispatch loads the FName global, calls `FindFunctionChecked` (`0x81571e0`) and `ProcessEvent` (virtual slot `+0x14`). The `bDeleteMe` bit is at actor offset `0x28` bit `0x10` (inherited from the Phase 2 AActor layout).

### 2.3 Native `+0x110` call
At `0x81f27ee` the code calls `[eax+0x110]`. For the base `AActor` vtable (symbol `0x846fd80`, first slot `0x846fd88`), `+0x110` resolves to `0x81eb140` (`AActor::PostBeginPlay`). The prior Phase 2 note that this slot is a "native `SetInitialState`" is **corrected**: for `AActor` it is `PostBeginPlay`; subclasses may override (`P3-WP02-E008`).

### 2.4 Native caller
`ULevel::SpawnActor` is also called directly from the `ULevel` constructor (`0x81f881f` inside `ULevel::ULevel(UEngine*,int)`) (`P3-WP02-E010`). This is not the script `Spawn` intrinsic bridge.

### 2.5 Script Spawn intrinsic bridge — UNRESOLVED
`AActor::execSpawn` at `0x8281090` uses an indirect call at `0x82810e8` through a native-function pointer table at `0x85995c0`. No direct call to `ULevel::SpawnActor` (`0x81f20a0`) was found. The bridge remains `INFERRED` (`P3-WP02-E011`, `P3-WP02-E044`). `CLM-0046` stays at `INFERRED`.

---

## 3. Possession and Pawn/Controller Lifetime

### 3.1 Script possession order
`Controller.Possess` (line 13) calls `aPawn.PossessedBy(self)`; `Pawn.PossessedBy` (line 13) sets `Controller=C` as its first statement (`P3-WP02-E026`, `P3-WP02-E030`). This confirms `CLM-0001`, `CLM-0019`, `CLM-0020`.

### 3.2 PRI assignment
`Pawn.PossessedBy` lines 16–20 assign `PlayerReplicationInfo = C.PlayerReplicationInfo` and `OwnerName = PRI.PlayerName` when the controller has a PRI (`P3-WP02-E026`). `Controller.Possess` lines 16–19 set `PRI.bIsFemale = Pawn.bIsFemale` (`P3-WP02-E030`). This confirms `CLM-0021`.

### 3.3 UnPossession
`Pawn.UnPossessed` clears `PlayerReplicationInfo`, calls an unidentified helper, and clears `Controller` (`P3-WP02-E027`). The helper at line 12 is unresolved.

### 3.4 Controller.PostBeginPlay PRI creation
`Controller.PostBeginPlay` lines 13–16 spawn `PlayerReplicationInfo` only when `!bDeleteMe && bIsPlayer && Role==ROLE_Authority`, then calls `InitPlayerReplicationInfo` (`P3-WP02-E036`). This confirms `CLM-0009`, `CLM-0010`, `CLM-0011`.

---

## 4. Destruction Sequence

### 4.1 Script request → native dispatch
`Actor.Destroy` is declared `native(279) final function Destroy()` (`P3-WP02-E012`). `AActor::execDestroy` at `0x827a0e0` loads the actor's `XLevel` pointer (`[actor+0x84]`), reads the `ULevel` vtable, and calls `[vtable+0xac]`. The `ULevel` vtable first slot (`0x8482928`) `+0xac` holds `0x81f0900` (`ULevel::DestroyActor`) (`P3-WP02-E013`). **This corrects the prior note that the call targeted `AActor::Destroy`; it targets `ULevel::DestroyActor`.**

### 4.2 ULevel::DestroyActor — full sequence
`ULevel::DestroyActor` at `0x81f0900` executes the following in the disassembled body:

| Step | Address | Observation |
|---|---|---|
| Pre-destruction event | `0x81f0b04` imm `0x13d`; `0x81f0b0f` `FindFunctionChecked`; `0x81f0b2b` `ProcessEvent` | FName index `0x13d` — **name unresolved**; must not label `PreDestroy` (`P3-WP02-E015`, `P3-WP02-E048`). |
| bDeleteMe check | `0x81f0b2d` test `[ebx+0x28],0x10`; jne `0x81f0dd0` | Early return if actor already marked deleted (`P3-WP02-E016`). |
| PostScriptDestroyed | `0x81f0b5c` call `[eax+0xb0]` | AActor vtable `+0xb0` = `0x817ba40` (empty stub); APlayerController vtable `+0xb0` = `0x81bec00` (destroys input/admin/cheat) (`P3-WP02-E017`, `P3-WP02-E018`). |
| Destroyed dispatch | `0x81c4405` stores `"Destroyed"` (`0x8460bee`) to `0x86373d8`; `0x81f0de5` loads; `0x81f0df9` `FindFunctionChecked`; `0x81f0e15` `ProcessEvent` | FName literal is `"Destroyed"` — **reconciles** the prior `ENGINE_Destroyed` label (`P3-WP02-E019`). |
| LostChild dispatch | `0x81c444f` stores `"LostChild"` (`0x8460c1a`) to `0x86373d0`; `0x81f0e5e` loads; `0x81f0e72` `FindFunctionChecked`; `0x81f0e8e` `ProcessEvent` with out-param `[esp+0x34]` | Also dispatched by `AActor::SetOwner` at `0x819cae9`. **Resolves** the prior "second event identity unresolved" (`P3-WP02-E020`). |
| bDeleteMe set | `0x81f0d82` or `[ebx+0x28],0x10` | Actor marked deleted before conditional destroy (`P3-WP02-E021`). |
| ConditionalDestroy | `0x81f0da5` call `0x8150d40` | Hands destruction to the conditional guard (`P3-WP02-E022`). |

### 4.3 ConditionalDestroy → AActor::Destroy
`UObject::ConditionalDestroy` at `0x8150d40` tests a pending-destroy flag (`0x800000` at `[ebx+0x1c]`), sets it, then calls virtual slot `+0x30`. For the `AActor` vtable, `+0x30` resolves to `0x818c2b0` (`AActor::Destroy`) (`P3-WP02-E023`).

### 4.4 AActor::Destroy
`AActor::Destroy` at `0x818c2b0` performs touching-reference cleanup (`FArray::Remove`), calls `KTermActorKarma` (`0x8313c50`), and calls `UObject::Destroy` (`0x81512f0`). A scan of the function body finds **no `ProcessEvent`/`FindFunctionChecked` call** — the script `Destroyed` event is **not** dispatched here (`P3-WP02-E024`). This confirms that `ULevel::DestroyActor` is the native script-event dispatch point.

### 4.5 Pawn.Destroyed — authority-only inventory cleanup
`Pawn.Destroyed` (lines 14–52) destroys `Shadow`, calls `Controller.PawnDied(self)`, then **returns early for non-authority** (`Role != ROLE_Authority`). On authority it walks the `Inventory` chain and destroys each item (with a 5000-item guard), nulls `Weapon` and `Inventory`, and calls `super.Destroyed()` (`P3-WP02-E028`, `P3-WP02-E046`). This confirms `CLM-0054` and corrects the prior "authority early-return" phrasing: the early return is **for non-authority**.

### 4.6 Controller death transition
`Controller.PawnDied` ignores a pawn other than the current `Pawn`, calls `Pawn.UnPossessed()`, clears `Pawn`/`PendingMover`, then **for player controllers transitions to `Dead` state** unless `GameEnded`, otherwise destroys the controller (`P3-WP02-E029`). `PlayerController.PawnDied` adds `EndZoom()`, remote-role adjustment and `bBehindView` handling before calling super (`P3-WP02-E033`).

### 4.7 PlayerController destruction
`PlayerController.Destroyed` logs out the admin, kills the possessed pawn via `Pawn.Died(self, Suicided, ...)`, destroys the HUD and the `FreeMoves`/`SavedMoves` chains, then calls `super.Destroyed()` (`P3-WP02-E032`).

---

## 5. PRI/GRI Lifecycle Reconciliation

| Step | Source | Locator | Evidence |
|---|---|---|---|
| GRI creation | `GameInfo.PreBeginPlay` | line 13 | `GameReplicationInfo=spawn(GameReplicationInfoClass)` (`P3-WP02-E034`) |
| PRI creation | `Controller.PostBeginPlay` | lines 13–16 | Spawns PRI only when `!bDeleteMe && bIsPlayer && Role==ROLE_Authority` (`P3-WP02-E036`) |
| Login GRI assignment | `GameInfo.Login` | line 77 | `NewPlayer.GameReplicationInfo=GameReplicationInfo` (`P3-WP02-E035`) |
| GRI registers PRI | `GRI.PostNetBeginPlay` | lines 14–17 | Iterates PRI actors, calls `AddPRI` (`P3-WP02-E037`) |
| AddPRI | `GRI.AddPRI` | line 13 | `PRIArray[PRIArray.Length]=PRI` (`P3-WP02-E038`) |
| PRI destruction → GRI removal | `PRI.Destroyed` | line 16 | `GRI.RemovePRI(self)` — **the direct caller** (`P3-WP02-E039`) |
| Controller → PRI destruction | `Controller.Destroyed` | lines 24–32 | `Team.RemoveFromTeam(self); PRI.Destroy()` (`P3-WP02-E041`) |
| RemovePRI mechanism | `GRI.RemovePRI` | lines 13–37 | Linear search, not-found log, `PRIArray.Remove(i,1)` (`P3-WP02-E040`) |
| Controller helper | `Controller.Destroyed` | line 17 | `__NFUN_530__()` — **unresolved** (`P3-WP02-E042`) |
| Other RemovePRI callers | grep | — | **No other direct caller** in extracted Engine source (`P3-WP02-E043`) |

The PRI/GRI chain is: `Controller.Destroyed` → `PRI.Destroy()` → `PRI.Destroyed` → `GRI.RemovePRI(self)` → `PRIArray.Remove`. The direct `RemovePRI` caller is confirmed at `PRI.Destroyed` line 16, correcting the prior "no direct caller" note. Other removal paths (logout, team change, level transition) remain unresolved.

---

## 6. FName Global Initialization

`UEngine::Init` at `0x81c4380` initializes the destruction-relevant FName globals from wide string literals:

| Global | String address | Decoded literal | Used by |
|---|---|---|---|
| `0x86373d8` | `0x8460bee` | `"Destroyed"` | `ULevel::DestroyActor` at `0x81f0de5` |
| `0x86373d0` | `0x8460c1a` | `"LostChild"` | `ULevel::DestroyActor` at `0x81f0e5e`; `AActor::SetOwner` at `0x819cae9` |
| `0x86373dc` | `0x84726c0` | `"PlayerInput"` | — |
| `0x86373d4` | `0x8460c02` | `"GainedChild"` | — |

This **corrects** the prior labels `ENGINE_Destroyed` (now identified as `"Destroyed"`) and resolves the "second event identity unresolved" as `"LostChild"` (`P3-WP02-E047`).

---

## 7. Certainty Summary

| Certainty | Count | Meaning |
|---|---:|---|
| `CONFIRMED` | 40 | Cited source line or ELF instruction directly supports the stated mechanism. |
| `PARTIALLY_CONFIRMED` | 4 | Direct observation supports part; another part is inferred or unresolved (e.g., native `+0x110` slot identity for subclasses, pre-destruction FName name, PostScriptDestroyed field names from debug layout). |
| `UNRESOLVED` | 6 | Required evidence absent or next step prohibited (spawn bridge, pre-destruction name, Destroyed dispatch branch, controller helper, other RemovePRI callers, LostChild handler/out-param). |
| `INFERRED` | 0 | No top-level `INFERRED` rows; inferred steps are inside `PARTIALLY_CONFIRMED` or `UNRESOLVED`. |

---

## 8. Phase 2 Reconciliation

| Phase 2 claim | Phase 2 treatment | Phase 3 result | Change |
|---|---|---|---|
| `CLM-0001` Controller.Possess dispatches Pawn.PossessedBy | `CONFIRMED` | Script body confirms order; native bridge unresolved | Refined |
| `CLM-0002` Pawn.Controller set to possessing controller | `CONFIRMED` | `Pawn.PossessedBy` line 13 | Confirmed |
| `CLM-0003` PRI registers with GRI via AddPRI | `CONFIRMED` | `GRI.PostNetBeginPlay` + `AddPRI` body | Confirmed |
| `CLM-0004` PRI removal via RemovePRI before super.Destroyed | `CONFIRMED` | `PRI.Destroyed` line 16 calls `GRI.RemovePRI(self)` — **direct caller located** | Refined (corrected "no direct caller") |
| `CLM-0046` Spawn intrinsic bridged by native SpawnActor | `INFERRED` | `execSpawn` indirect; no direct call to `SpawnActor` found | Unchanged |
| `CLM-0054` Pawn.Destroyed calls Controller.PawnDied | `UNRESOLVED` | `Pawn.Destroyed` lines 20–23 confirm | Upgraded to `CONFIRMED` |
| `CLM-0064` Actor.Destroyed native dispatch timing | `UNRESOLVED` | `ULevel::DestroyActor` dispatches `Destroyed`; `AActor::Destroy` does not; pre-destruction event, `PostScriptDestroyed`, `LostChild` identified; two FNames decoded | Partially confirmed; branch conditions and pre-destruction name unresolved |

No Phase 2 claim was upgraded merely because a later report repeated it. Upgrades are backed by new direct source or ELF evidence.

---

## 9. Limitations and Stop Conditions

1. **Spawn intrinsic bridge** — `execSpawn` uses an indirect native-function pointer; the table entry was not decoded. Do not claim the bridge is confirmed.
2. **Pre-destruction event name** — FName index `0x13d` has no resolved name. Must not label it `PreDestroy`.
3. **Destroyed dispatch branch** — The control-flow path to the `Destroyed` dispatch (`0x81f0e15`) is not fully decoded. Do not claim it runs on every destruction path.
4. **Controller destruction helper** — `Controller.Destroyed` line 17 calls `__NFUN_530__()`; the helper cannot be resolved from the current extraction.
5. **Other RemovePRI callers** — Only `PRI.Destroyed` calls `RemovePRI` in the extracted Engine source. Native call sites and other packages were not searched exhaustively.
6. **LostChild handler/out-param** — No script `LostChild` handler found in the extracted source; the out-param identity at `0x81f0e8e` is not decoded.
7. **PostScriptDestroyed field names** — The three cleaned objects (offsets `0x61c`, `0x624`, `0x614`) are named `PlayerInput`, `AdminManager`, `CheatManager` from the gdb debug layout (`ptype /o APlayerController`); this is declaration-based, not runtime-verified.
8. **FName literal decoding** — The wide strings are directly decoded; the FName constructor calls are identified by symbol. This is solid binary evidence.
9. **No runtime execution** — Static dispatch sites do not prove execution, ordering or success. Do not upgrade certainty from static observation alone.

Stop conditions applied: no FName table available, CFG reconstruction beyond scope, helper resolution beyond extraction, exhaustive caller search beyond scope. Each stop is recorded rather than filled with a fabricated result.

---

## 10. Deliverables

| File | Content |
|---|---|
| `01_SPAWNACTOR_NATIVE_DISPATCH.csv` | 11-stage spawn dispatch from object creation to `SetInitialState`. |
| `02_ACTOR_LIFECYCLE_DISPATCH_MATRIX.csv` | 13-row matrix covering spawn hooks, destruction events, `bDeleteMe` and conditional destroy. |
| `03_DESTROY_REQUEST_AND_NATIVE_DISPATCH.csv` | 12-stage destroy sequence from script `Destroy` to `AActor::Destroy`. |
| `04_DEFERRED_DESTRUCTION_AND_CALLBACKS.csv` | 12 callback rows (save/load hooks + lifecycle hooks) with native dispatch sites. |
| `05_PAWN_CONTROLLER_LIFETIME_MATRIX.csv` | 13 possession/destruction/creation transitions with script and native evidence. |
| `06_PRI_GRI_LIFECYCLE_RECONCILIATION.csv` | 10 reconciliation claims with source locators and evidence categories. |
| `07_P3_WP02_EVIDENCE_TRACEABILITY.csv` | 50 evidence rows with direct observation, implication, unknown, needed evidence and Phase 2 relationship. |
| `08_P3_WP02_UNRESOLVED_REGISTER.csv` | 10 unresolved lifecycle questions. |
| `09_P3_WP02_VALIDATION.csv` | 20 validation checks — all PASS. |
| `P3_WP02_SHA256_MANIFEST.sha256` | SHA-256 manifest of the 9 non-manifest deliverables. |
| `P3_WP02_NATIVE_ACTOR_LIFECYCLE_REPORT.md` | This report. |

---

## 11. Conclusion

WP02 confirms the **existence and structure** of the native actor lifecycle:

- `ULevel::SpawnActor` creates the object and dispatches `PreBeginPlay` → `BeginPlay` → `PostBeginPlay` → native `+0x110` → script `SetInitialState`, with `bDeleteMe` checks after the first three.
- The script `Destroy` request routes through `AActor::execDestroy` → `ULevel::DestroyActor` (correcting the prior `AActor::Destroy` target).
- `ULevel::DestroyActor` dispatches a pre-destruction event (FName `0x13d`, unresolved), `PostScriptDestroyed` (player controllers clean input/admin/cheat), `Destroyed` (FName `"Destroyed"`), and `LostChild` (FName `"LostChild"`), sets `bDeleteMe`, then calls `ConditionalDestroy` → `AActor::Destroy` → `UObject::Destroy`.
- `AActor::Destroy` does **not** dispatch the script `Destroyed` event; `ULevel::DestroyActor` is the dispatch point.
- PRI/GRI chain: GRI spawned by `GameInfo.PreBeginPlay`, PRI spawned by `Controller.PostBeginPlay` (authority players only), GRI assigned at `Login`, PRI registered by `GRI.PostNetBeginPlay`, PRI removal triggered by `PRI.Destroyed` line 16 → `GRI.RemovePRI(self)`, controller destruction destroys PRI.
- FName globals for destruction events are initialized from string literals in `UEngine::Init`.

WP02 does **not** confirm:

- The script `Spawn` intrinsic bridge to `ULevel::SpawnActor` (indirect call unresolved).
- The name of the pre-destruction event (FName `0x13d`).
- Whether the `Destroyed` dispatch runs on every destruction path (branch condition unresolved).
- The `Controller.Destroyed` helper at line 17.
- Other `RemovePRI` callers outside `PRI.Destroyed`.
- The `LostChild` script handler and out-param identity.

The work package is therefore `PARTIALLY_CONFIRMED` with six unresolved evidence gaps. Phase 3.3 must not start on the basis of this report.