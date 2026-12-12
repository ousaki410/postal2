# P3-WP04 — Native Travel Callback Ordering and Map-Load Boundary Verification

**Work package:** P3-WP04
**Status:** `CLOSED_WITH_UNRESOLVED_EVIDENCE`
**Baseline:** corrected WP03 (45 claim traces WP03-C001..C047 as consumed; independent recount below)
**Date:** 2026-12-09
**Methods:** static decompiled-UnrealScript inspection, read-only SQLite queries, existing-disassembly call-site inspection, DWARF symbol/layout queries (`nm`/`gdb ptype`/`addr2line`, read-only), SHA-256 rechecks. No game execution, no gameplay test, no `.usa`/save access, no ELF/resource/database modification, no broad CFG reconstruction, no `NEW_PHASE_512`, no WP05.

This report separates five different claims throughout: **symbol existence**, **call-site presence**, **dispatch mechanism**, **static/temporal order inside one body**, and **successful runtime map loading**. Only the first four are asserted, and only where cited. Runtime success is never asserted (UR-WP04-05).

---

## 1. Scope and workstreams

| Workstream | Question | Deliverable |
|---|---|---|
| A | Native travel entry and dispatch (`ClientTravel` → staging → `Tick` → `LoadMap`) | `01_NATIVE_ENTRY_DISPATCH_LEDGER.csv` (NE-01..NE-15) |
| B | Travel callback dispatch (`PreClientTravel`, `TravelPreAccept`, `TravelPostAccept`, `PostLoadGame`, `PostTravel`) | `02_CALLBACK_DISPATCH_MATRIX.csv` (CB-01..CB-12) |
| C | Old/new Level boundary | `03_LEVEL_BOUNDARY_LEDGER.csv` (LB-01..LB-10) |
| D | Day commit / travel ordering (`IncrementDay` vs `PostTravel`) | `04_DAY_ORDERING_LEDGER.csv` (DO-01..DO-10) |
| E | Client/server and travel-mode matrix | `05_CLIENT_SERVER_TRAVEL_MATRIX.csv` (CS-01..CS-10) |
| F | Unified mechanism graph | Four `P3_WP04_GRAPH_*.mmd` files; §9 below |

Supporting files: `00_P3_WP04_SOURCE_INVENTORY.csv`, `06_EVIDENCE_TRACEABILITY.csv` (TR-WP04-001..030), `07_LOCATOR_RESOLUTION_LEDGER.csv`, `08_PROTECTED_HASH_RECHECK.csv`, `09_VALIDATION.csv`, `10_REQUIREMENT_COVERAGE.csv`, `18_WP04_UNRESOLVED_REGISTER.csv`, and `P3_WP04_SHA256_MANIFEST.sha256`.

## 2. Preflight and baseline verification

All five protected preflight records were hash-checked before generation and again at manifest time; none was overwritten, renamed or deleted:

| Protected record | SHA-256 (observed = expected) |
|---|---|
| `WP03_REMOVE_PERSISTENCE_FOR_NEW_DAY_SEMANTICS.md` | `8d4463e2…77a5fe1` |
| `WP03_EVIDENCE_RECONCILIATION_ADDENDUM.md` | `71956a62…4bb85e3` |
| `WP03_BASELINE_RECONCILIATION.md` | `74da2689…defa77f0b5` |
| `RECONCILIATION_ADDENDUM.md` | `ba21cecf…d28a3` |
| `RECONCILIATION_COMPLETE.md` | `9835624b…52f0137` |

Baseline inputs also re-verified unchanged: binary `324c3916…94bb29`, database `a2180db5…a55bb3`, disassembly `97a3b48c…110151` (full values in `08_PROTECTED_HASH_RECHECK.csv`). The SQLite `-wal`/`-shm` sidecars currently exist (wal 0 bytes); WP04 used `-readonly` queries with no schema/data writes (main DB hash unchanged; wal remains 0 bytes) and recorded the sidecars as observed state only (`-shm` is volatile runtime metadata).

**WP03 baseline consumed, not re-reconciled.** Independent recount of `20_EVIDENCE_TRACEABILITY.csv` (TR-WP04-030): 47 raw rows, 44 unique trace-ID strings, duplicate IDs `TR-WP03-042/043/044` (×2 each), 34 distinct non-empty evidence groups, 28 source artifacts, 30 unique source hashes, 41 unique locators, `TR-WP03-040` absent. The duplicate trace IDs collide with protected claims `WP03-C040`–`C042`, while the appended reconciliation rows are identified by claim IDs `WP03-C044`–`C047`. This is consumed metadata; the WP03 reconciliation was **not** repeated.

**One preflight/source discrepancy (recorded, not edited).** The protected preflight asserts `TriggersArr` is cleared by `RemovePersistanceForNewDay`. Direct WP04 inspection of the current body shows lines 13–16 clear only `GottenPickups`/`PawnsArr`/`DoorsArr`/`WindowsArr`; there is no `TriggersArr.Remove` in that body. WP04 therefore uses the verified body contents wherever array semantics matter (§5) and records the discrepancy as UR-WP04-09. Protected files were left byte-identical.

## 3. Workstream A — Native travel entry and dispatch

### 3.1 `execClientTravel` (client entry)

`APlayerController::execClientTravel` at `0x827e5c0` is the native handler for the script event `ClientTravel(URL, TravelType, bItems)` (`ClientTravel.uc` lines 9–15; empty native declaration). For a non-null `Player` (`[esi+0x3ac]`):

1. `FindFunctionChecked(ENGINE_PreClientTravel)` at `0x827e6d7`, then `ProcessEvent` through UObject vtable `+0x14` at `0x827e6f3` — receiver is the `PlayerController` itself, null params (NE-01/CB-01).
2. Engine is reached through `[esi+0x84]` (Level) `+0x40`, and `SetClientTravel` is dispatched through the engine vtable `+0xb0` at `0x827e737` with stack args `[esp]=Engine`, `[esp+4]=Player`, `[esp+8]=URL wchar*`, `[esp+0xc]=int arg`, `[esp+0x10]=TravelType byte` (NE-02).

So the **local** `ClientTravel` execution path is two-phase: script `PreClientTravel` event first, then staging. This confirms local dispatch only; server→client RPC delivery was not located (UR-WP04-04, §7).

### 3.2 `SetClientTravel` (staging only)

`UGameEngine::SetClientTravel` at `0x81d6320` (`UnGame.cpp:2554–2559`) casts the player to `UViewport` (`CastChecked`, `0x81d6357`) and **stages** the request; the inspected body contains **no `LoadMap` call**:

| Staged field | UViewport offset | Store |
|---|---|---|
| `TravelType` | `+0x118` | arg4 → `[Viewport+0x118]` at `0x81d63bd` |
| `TravelURL` (`FStringNoInit`, 12 bytes) | `+0x11c` (Data `+0x11c`, Num `+0x120`, Max `+0x124`) | wchar copy when URL pointer differs (`0x81d635c` compare; `Realloc`/`memcpy` `0x81d638b`/`0x81d63ad`; `UnTemplate.h:1427–1430`) |
| int travel arg (offset-verified field) | `+0x128` | arg3 → `[Viewport+0x128]` at `0x81d63c3` |

A null player takes the `appFailAssert` path at `0x81d63e8` (`UnGame.cpp:2556`). Offsets are DWARF `ptype` values; the `+0x128` field is cited by offset, not by assumed name beyond the layout record.

### 3.3 `Tick` pending gate → `LoadMap` call

`UGameEngine::Tick` (`0x81dd270`) consumes the staged viewport travel (travel block from ~`0x81dd503`; `TravelURL` length read at `0x81dd559`). Before loading, the pending-level gate at `0x81ddbb8` requires on `GPendingLevel = [Engine+0x118]`:

- `Success` (`+0x8c`) non-zero,
- `FilesNeeded` (`+0x98`) zero,
- `SentJoin` (`+0x90`) zero

(DWARF `UPendingLevel`: `Success +140`, `SentJoin +144`, `LonePlayer +148`, `FilesNeeded +152`.) When the gate passes, `Tick` calls `LoadMap` through vtable `+0xdc` at `0x81ddc52` (`UnGame.cpp:2748`) with:

| `LoadMap` parameter | Setup |
|---|---|
| `this` | Engine (`ebx`) → `[esp]` |
| `const FURL& URL` | `Pending+0x44` → `[esp+4]` (`0x81ddc2e`/`0x81ddc4b`) |
| `FURL* OutURL` | `0` → `[esp+8]` |
| `UPendingLevel* Pending` | `GPendingLevel` → `[esp+0xc]` |
| `const TMap* TravelInfo` | `0` → `[esp+0x10]` |
| `FString& Error` | `&local` (`[ebp-0x5c]`) → `[esp+0x14]` |

Where `GPendingLevel` is constructed/populated was not reconstructed (UR-WP04-06). A `?RESTART` staged-URL compare exists in the Tick travel block (prior WP04 inspection; wide string `0x847ac58`); its full branch consequences were not reconstructed and no broad CFG was attempted (UR-WP04-11).

## 4. Workstream B — Travel callback dispatch

`LoadMap` first selects the level for actor matching, then (after matching) runs a guarded all-actor `PostLoadGame` sweep. Inside matching, `SpawnPlayActor` contains the travel-accept sequence. Static order **inside these bodies** is confirmed; runtime order for a specific session is not asserted.

### 4.1 `LoadMap` level selection (old/new boundary at spawn matching)

At `0x81dc9ec–0x81dca15` (`UnGame.cpp:2321`): if `Client` (`[Engine+0x30]`) is non-null, `LoadMap` calls `[GLevel vtable+0xa0]` = `ULevel::IsServer()` (`0x81f4580`, NE-15). The destination defaults to `GEntry` (`+0x114`); `cmovne` at `0x81dca0e` replaces it with `GLevel` (`+0x110`) when `IsServer()` returns non-zero. It then calls `MatchViewportsToActors(Client, selectedLevel, URL)` at `0x81dca15`.

`ULevel::IsServer` (`UnLevel.cpp:688–690`) returns 0 only when `NetDriver` (`+0x3c`) exists and `NetDriver->ServerConnection` (`+0x38`) is non-zero (network-client-connection case); otherwise it falls through to the `DemoRecDriver` (`+0x88`) check (`sete` at `0x81f45a7`, `mov eax,1` at `0x81f45b0`). **The selection condition is therefore resolved, not unresolved:** non-zero `IsServer` → `GLevel`, zero → `GEntry`.

`MatchViewportsToActors` (`0x81d24f0`, `UnGame.cpp:1069`) iterates Client viewports and calls `[Level vtable+0xc0]` = `SpawnPlayActor` at `0x81d25b7` with `Player=Viewport`, `Role=2` (argument value recorded literally; UR-WP04-10), `URL`, `&Error`.

### 4.2 `SpawnPlayActor` accept sequence (static body order)

| Order | Dispatch | Receiver | Callsite | Source |
|---|---|---|---|---|
| 1 | `AGameInfo::eventLogin` (direct call); return stored as `Actor` `[esp+0x58]` | GameInfo (`[LevelInfo+0x410]`) | `0x81f2dab` | `UnLevAct.cpp:694` |
| 2 | `ENGINE_PostLogin` via `ProcessEvent` (+0x14) | GameInfo | `0x81f2f70` | `UnLevAct.cpp:714` |
| 3a | `eventTravelPreAccept` (direct) | `Actor` | `0x81f2fd7` | `UnLevAct.cpp:719` |
| 3b | `eventTravelPreAccept` (direct) | `Actor->Pawn` (`[Actor+0x268]`) | `0x81f2fe5` | `UnLevAct.cpp:720` |
| 4 | `eventTravelPreAccept` loop over accepted list, **reverse** order | accepted actors | `0x81f3302` | `UnLevAct.cpp:835` |
| 5 | `ENGINE_AcceptInventory` via `ProcessEvent`, Pawn param | GameInfo | `0x81f336a` | `UnLevAct.cpp:836` |
| 6 | `eventTravelPostAccept` loop over accepted list (reverse), then `Actor` | accepted actors, then Actor | `0x81f3385`; `0x81f339c` | `UnLevAct.cpp:838–839` |

Step 5's identity matters: address `0x81f3302` is the step-4 `eventTravelPreAccept` loop call, not `AcceptInventory`. `ENGINE_AcceptInventory` (`0x8637320`) is dispatched separately at step 5 between the two travel loops. Within the inspected end segment **no separate `Actor->Pawn` `TravelPostAccept` call was observed** (contrast steps 3a/3b); whether the Pawn is in the accepted list is session data (UR-WP04-13). FName globals (DWARF `.bss`, file bytes zero): `PreClientTravel 0x86372a8`, `PostLogin 0x86372b0`, `ClientTravel 0x86372cc`, `TravelPostAccept 0x86372f0`, `TravelPreAccept 0x86372f4`, `AcceptInventory 0x8637320`, `PostLoadGame 0x86371b4`, `ServerTravel 0x86372b4`.

### 4.3 `PostTravel` / `PostLevelChange` (script-mediated)

There is **no native `PostTravel` dispatch symbol** in WP04 evidence. `PostTravel` is reached by script call: `P2Player.TravelPostAccept` windows `P2GameInfoSingle(Level.Game).PostTravel(MyPawn)` at `TravelPostAccept.uc:33` when the cast check (lines 31–34) succeeds. `DudePlayer.TravelPostAccept` first calls `super(P2Player)` (line 13), so the same edge applies before its own branch. Inside `P2GameInfoSingle.PostTravel`, the arriving order is: day commit block (lines 109–218; §6) → `PostLevelChange(PlayerPawn, ParseLevelName(...))` (line 231) → `RestoreDayAndErrands()` (line 233) → `RestoreAllTeleportedPawns` (line 234) → first-level inventory add (lines 236–240).

### 4.4 `PostLoadGame` sweep

After `MatchViewportsToActors`, `LoadMap` tests a guard local (`[ebp-0x48bc]` at `0x81dca9e`; zero skips the sweep). When non-zero, it loops every non-null actor in `GLevel` (`Actors +0x2c`, count `+0x30`) and dispatches `ENGINE_PostLoadGame` via `FindFunctionChecked` (`0x81dcada`) + `ProcessEvent` (`0x81dcaf6`, `UnGame.cpp:2343`) — i.e. **all-actor** dispatch on the new level, not GameInfo-only. `P2GameInfoSingle.PostLoadGame` (`PostLoadGame.uc` lines 9–39) calls `RestoreDayAndErrands`, `PrepIniStartVals`, `SetPause(false)`, flag/time fixups, `PrepDifficulty`, `UpdateMainMenu`; it does **not** call `PostTravel` and writes no day counter (DO-09). The guard local's DWARF naming is ambiguous (`bLoadedSavedGame`/`MapParent` alias the same slot in overlapping ranges; UR-WP04-07), so WP04 cites it by stack slot only.

**Relative `PostLoadGame` vs `PostTravel` runtime order remains UNRESOLVED (UR-WP04-03).** The static position of the sweep after `MatchViewportsToActors` inside `LoadMap` is recorded, but `PostTravel` execution depends on the conditional, script-mediated `TravelPostAccept` edge, and the sweep is guard-conditional; no fixed global runtime order is asserted.

## 5. Workstream C — Old/new Level boundary

The boundary is a chain of distinct mechanisms (LB-01..LB-10), not a single handoff:

1. **Departing packaging (old level).** `SendPlayerTo` runs `PreTravel` then `PreLevelChange` then `Pawn.AddInventory(TheGameState)` (`SendPlayerTo.uc` lines 106–120). `PreLevelChange` appends persistent door/window/trigger/pawn/weapon/powerup records (lines 67–136).
2. **Branch bodies (reachability unresolved).** The line-138 gate `__NFUN_129__(bChangeDayPostTravel)` heads a packaging branch (batches of 25 into `*TravelInv` carriers on the pawn inventory, lines 144–284) with an else branch calling `RemovePersistanceForNewDay` (line 287); pawn/weapon/powerup packaging then follows regardless (lines 289–330). Because `__NFUN_129__` polarity is unmapped (UR-WP04-01), WP04 records both bodies verbatim and asserts **no** flag→branch mapping.
3. **Carrier crossing.** `PostTravel` recovers the `GameState` from pawn inventory (`FindInventoryType`, `PostTravel.uc:21`), deletes the carrier (line 25) and adopts/creates state (lines 27–45).
4. **Pending/LoadMap gate.** Tick readiness (`Success`/`SentJoin`/`FilesNeeded`) → `LoadMap` → `IsServer` selection → `MatchViewportsToActors` → `SpawnPlayActor` (§3.3, §4.1).
5. **Arriving consumption, wipe, restore (new level).** `PostLevelChange` first consumes every `*TravelInv` carrier into the arriving GameState arrays and deletes the carriers (lines 13–152). **Then**, if `bFirstLevelOfDay`, it calls `RemovePersistanceForNewDay` (lines 184–188) — i.e. the wipe sits *between* consumption and restoration in the same body. Verified wipe contents: `GottenPickups`/`PawnsArr`/`DoorsArr`/`WindowsArr` immediate clears (lines 13–16) plus radio/catnip/dual-wield/crack/heart resets (lines 17–25). Restoration then matches by stored `LevelName` + name/tag: doors `InvisDestroy` (lines 193–211), windows `Trigger` (216–234), triggers `Disabled` (239–257), pawns destroy helpers (262–281). Weapons/powerups use the distinct **conditional-delete** pattern: reverse loop, on `LevelName` match `PersistentRestore` then `Remove(i,1)` (weapons lines 282–297; powerups 298–313).

Array retention, conditional record deletion, actor destruction and object identity are kept separate throughout: **no pointer identity crosses the boundary**; arriving objects are key-selected reconstructions (LB-10/UR-WP04-12).

## 6. Workstream D — Day commit / travel ordering

There are **two distinct `CurrentDay` writers**, recorded separately and never merged:

| Path | Pre-travel writes | Commit point | Travel? |
|---|---|---|---|
| Deferred (travel) paths: `SendPlayerToNextDay` (lines 16–21), `SendPlayerToFirstDay` (lines 27–29), `StartGame` non-demo (lines 30–32), `SetDay` cheat (lines 20–24), `WarpToDay` cheat (lines 19–24) | `bChangeDayPostTravel=true`; `NextDay` set/clamped; `CurrentDay` **not** written | `PostTravel` gate (line 109) → `CurrentDay=NextDay()` (line 214), `bFirstLevelOfDay=true` (215), `ErrandsCompletedToday=0` (216), flag cleared (217) | Yes — via `SendPlayerTo` |
| Immediate (no travel): `IncrementDay` | `bChangeDayPostTravel=false` (line 14); `NextDay=CurrentDay+1` (15); `CurrentDay=NextDay` (16) in place | `IncrementDay` itself (line 16) | **No** — only located caller `ACTION_NextDayNoSend` (`InitActionFor.uc:13`) |

Interactions, stated precisely:

- `NextDay()` (`NextDay.uc` lines 14–18) is read-only: returns `NextDay` field iff `bChangeDayPostTravel`, else `CurrentDay`.
- Because `IncrementDay` clears `bChangeDayPostTravel`, a *later* `PostTravel` takes the else branch (`bFirstLevelOfDay=false`, `PostTravel.uc:222`) and does not recommit. That is a static consequence of the flag, not a claim that both fire for one request: **mutual exclusivity for one logical request remains unresolved** (UR-WP04-08).
- `PostTravel` can also *arm* the deferred flag arriving-side during new-game bootstrap (`bChangeDayPostTravel=true` line 55; `NextDay` from `ForceDayOnStartup` lines 57–60 else 0, line 64) before consuming it at the line-109 gate (DO-07).
- `LoadGame` (`?load=<slot>`, line 65) writes no day field; `P2GameInfoSingle.SendPlayerEx` forces `TravelType=0`/`TravelItems=1` for `?load=` URLs (lines 14–18). A loaded GameState carrying the flag as data would commit on arrival — data-dependent, never asserted for any save (DO-10). No save file was accessed.

## 7. Workstream E — Client/server and travel-mode matrix

| Scenario | Branch (script) | Native evidence | Status |
|---|---|---|---|
| Postal single-player (`SendPlayerTo` → `SendPlayerEx` → `FPSGameInfo.SendPlayerEx`) | `Player.ClientTravel(URL, 2, bTravelItems)` when Pawn exists; else `ConsoleCommand OPEN` (`SendPlayerEx.uc` lines 20–32) | `execClientTravel` → `PreClientTravel` → `SetClientTravel` → Tick/`LoadMap` | Confirmed (CS-01..CS-03) |
| `?load=` / quit / game-over (`P2GameInfoSingle.SendPlayerEx`) | Forces `TravelType=0`, `TravelItems=1` (lines 16–17, 38–39), stamps `PreTravelTime`, calls `super.SendPlayerEx` (line 41) | Same local native chain | Confirmed (CS-02) |
| Generic `Engine.GameInfo.SendPlayer` | `aPlayer.ClientTravel(URL, 2, true)` (line 13) | Same `execClientTravel` entry when executed | Body confirmed; Postal reachability not asserted (CS-04) |
| `ProcessServerTravel` (server travel) | Per-controller: networked → `P.ClientTravel(URL, 2, bItems)` (line 21); local → `P.PreClientTravel()` (line 26) + loading texture; listen-server `NextURL` append (lines 34–37); dedicated/listen `NextSwitchCountdown=0` (lines 39–42) | Local `PreClientTravel` matches NE-01; **remote delivery not located** | Partial (CS-05, UR-WP04-04/11) |
| `LevelInfo.ServerTravel` | Stages `bLevelChange`/`bNextItems`/`NextURL` (lines 16–18); `Game.ProcessServerTravel` (line 22) or clears countdown (line 26) | `ENGINE_ServerTravel` FName exists; countdown consumption not reconstructed | Script-confirmed (CS-06/CB-11) |
| Remote-client `ClientTravel` delivery | Script call sites confirmed in both sending bodies above | **No** `APlayerController::ClientTravel` C++ symbol (nm); `ENGINE_ClientTravel` (`0x86372cc`) only FName-init reference (`0x81c4ee6`) in inspected set; no dispatch site found | **UNRESOLVED** (CS-10/UR-WP04-04) |

Numeric mode literals (`TravelType 0/2`, `Role 2`) are recorded literally; cross-layer enum equivalence is not asserted (UR-WP04-10).

## 8. Required-findings checklist (actual findings)

- **`SetClientTravel`** — staging-only into `UViewport` (`TravelType +0x118`, `TravelURL +0x11c`, int arg `+0x128`); no `LoadMap` call in body (§3.2, NE-03).
- **`LoadMap`** — Tick-gated entry with exact argument setup (§3.3); `IsServer` GLevel/GEntry selection then `MatchViewportsToActors` (§4.1); guarded all-actor `PostLoadGame` sweep after matching (§4.4).
- **`PreClientTravel`** — natively dispatched by `execClientTravel` via `FindFunctionChecked`+`ProcessEvent` before staging (§3.1, CB-01); script-local edge in `ProcessServerTravel` recorded separately (CS-05).
- **`TravelPreAccept`** — direct Actor/Pawn calls then reverse accepted-list loop inside `SpawnPlayActor` (§4.2 steps 3–4, CB-02/CB-03).
- **`TravelPostAccept`** — reverse accepted-list loop then Actor call (§4.2 step 6, CB-05); Postal script override calls `PostTravel` (§4.3).
- **Old/new Level boundary** — departing packaging → inventory carriers → pending gate → `IsServer` selection → arriving consume/wipe/restore (§5, LB-01..LB-10).
- **`PostTravel`/`PostLevelChange`** — script-mediated edge (§4.3); commit → `PostLevelChange` (line 231) → `RestoreDayAndErrands` (line 233); consume/wipe/restore inside `PostLevelChange` (§5).
- **`IncrementDay`/`PostTravel` `CurrentDay` interaction** — two writers; deferred vs immediate; flag-clear prevents later recommit; joint firing unresolved (§6, UR-WP04-08).
- **Client/server travel branches** — §7 matrix; local native path confirmed, remote RPC delivery unresolved.

## 9. Workstream F — Unified mechanism (graphs)

Four Mermaid graphs encode confirmed edges only; unresolved edges are dashed and labelled:

- `P3_WP04_GRAPH_01_NATIVE_TRAVEL_ENTRY.mmd` — script request → `execClientTravel` → staging → Tick gate → `LoadMap` (Workstreams A/E).
- `P3_WP04_GRAPH_02_CALLBACK_DISPATCH.mmd` — `SpawnPlayActor` accept sequence + `LoadMap` `PostLoadGame` sweep (Workstream B).
- `P3_WP04_GRAPH_03_LEVEL_BOUNDARY.mmd` — departing package → carriers → pending/LoadMap → arriving consume/wipe/restore (Workstream C).
- `P3_WP04_GRAPH_04_DAY_COMMIT_UNIFIED.mmd` — deferred vs immediate day writers joined to the unified travel chain (Workstreams D/F).

Unified reading: a Postal travel request arms deferred day state in script, stages natively in the viewport, passes the Tick pending gate into `LoadMap`, spawns/accepts the player through `SpawnPlayActor`'s callback sequence (which script-invokes `PostTravel`), and rehydrates world state in `PostLevelChange`; `PostLoadGame`'s all-actor sweep and any remote-client delivery remain the two open seams.

## 10. Unresolved register (summary)

`18_WP04_UNRESOLVED_REGISTER.csv` carries 13 entries. The three predicates WP04 was required to preserve remain explicitly unresolved: **UR-WP04-01** (`__NFUN_129__` polarity — Errand predicate and `PreLevelChange` gate), **UR-WP04-02** (exact `bFirstLevelOfDay`/`bLoadedSavedGame` compound in `DudePlayer.TravelPostAccept`), **UR-WP04-03** (relative runtime order of `PostLoadGame` and `PostTravel`). New WP04-specific entries: **UR-WP04-04** remote `ClientTravel` RPC delivery; **UR-WP04-06** `UPendingLevel` construction / native inventory transfer; **UR-WP04-07** LoadMap guard-local naming; **UR-WP04-09** TriggersArr preflight discrepancy; **UR-WP04-10** enum-literal equivalence; **UR-WP04-13** accepted-list membership. Carried WP03 items: UR-WP04-05 (runtime success, ex UR-20), UR-WP04-08 (increment+commit exclusivity, ex UR-14), UR-WP04-11 (helper mapping, ex UR-08), UR-WP04-12 (object identity, ex UR-18). Where a native/script body or dispatch target was unavailable, that branch was stopped with an explicit `UNRESOLVED`/`PARTIAL` finding rather than inferred from names or textual order.

## 11. Validation and final inventory

Validation (`09_VALIDATION.csv`, V-001..V-012) passes by construction and recheck: protected/baseline hashes unchanged; restrictions honoured; required findings present; unresolved predicates preserved; 30 unique WP04 traces; 12 locators (partial/unresolved marked); manifest self-excluded.

**Final WP04 inventory (recalculated from the filesystem at generation): 23 files total** = 5 protected preflight documents + 18 new WP04 files (12 CSVs `00`–`10` & `18`, this report, 4 Mermaid graphs, and the manifest itself). `P3_WP04_SHA256_MANIFEST.sha256` contains **22 entries** — every final content deliverable including the five preflight documents — and excludes itself.

**Acceptance:** `CLOSED_WITH_UNRESOLVED_EVIDENCE`. Native entry/dispatch, callback receivers/mechanisms, the LoadMap level-selection condition, the Level boundary chain, both day writers, and the local client travel path are confirmed at call-site/body level. Runtime callback order, remote client delivery, helper-token semantics and runtime load success remain open under the WP04 authorization limits.
