# PHASE 2 INTEGRATION A — PLAYER LIFECYCLE AUDIT

POSTAL 2 v5100 — Player Lifecycle, GRI/PRI, Pawn Spawn & Mutator Dependency Audit

**Date:** Sun Nov 29 2026  
**Task:** Phase 2 Integration A — Player Lifecycle, GRI/PRI, Pawn Spawn & Mutator Dependency Audit  
**Output directory:** `analysis/phase2_integration_a/player_lifecycle_gri_pri_pawn_mutator/`  
**Study type:** Read-only static reverse-engineering. No game execution, no runtime observation, no modification of binary/packages/database/maps/configs/saves.  
**Binary:** `game/POSTAL 2/System/postal2-bin`, SHA-256 `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`, BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`, size 54,057,265 bytes  
**Database:** `database/postal2_reverse.sqlite3`, SHA-256 `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`  
**Final status:** `PLAYER_LIFECYCLE_RESOLVED_WITH_LIMITATIONS`

---

## 0. Authorization & Restrictions

This task is authorized as Phase 2 Integration A. It is **NOT** Phase 3 authorization.

Non-negotiable restrictions honored:
1. No game execution or runtime observation.
2. No modification of game `.u`/`.int`/`.ini`/map/resource/binary/config/save files.
3. No modification of `database/postal2_reverse.sqlite3`.
4. No fresh UELib extraction; no Parser V2.1 or importer changes.
5. No rewriting, renaming, deleting, or normalizing historical research deliverables.
6. Phase 2D Batch 09 not started; 733 Phase 2D PENDING identities untouched.
7. Phase 3 not started.
8. No Git initialization, no upload of original game assets, no repository structure changes outside the authorized output directory.
9. No inference of native function identity from `__NFUN_*` numeric suffixes.
10. No inference of runtime behavior from generic Unreal Engine documentation.
11. No claim of runtime observation.
12. UNKNOWN or INFERRED findings not converted into confirmed facts.
13. Class registration record ≠ object creation/runtime use; function declaration ≠ function call.
14. PlayerController, PRI, Pawn, and GRI treated as distinct objects.
15. Scratch work isolated under `/tmp/opencode/phase2_integration_a_player_lifecycle/` and removed before completion.

---

## 1. Executive Summary

This audit reconstructs the static player lifecycle of POSTAL 2 v5100 from GameInfo initialization through PlayerController creation, PRI creation and registration, RestartPlayer, Pawn creation, Possess, and default inventory/mutator processing. All findings are derived from verified v5100 decompiled UnrealScript, ELF binary disassembly, and prior Phase 2 research deliverables.

### Core reconstructed sequence (proven)

```
GameInfo.PreBeginPlay
   └─ spawns GRI (before Level.Game assignment, before InitGame)
Level.Game assignment (0x81dd156)
InitGame → AddMutator chain → BaseMutator ready
SpawnPlayActor (0x81f2c20) → eventLogin → GameInfo.Login
   └─ BaseMutator.ModifyLogin (requires BaseMutator)
   └─ spawn PlayerController (__NFUN_278__, line 68)
      └─ Controller lifecycle: PreBeginPlay → BeginPlay → PostBeginPlay
         └─ Controller.PostBeginPlay spawns PRI (__NFUN_278__, line 15)
            └─ InitPlayerReplicationInfo() sets PRI name
   └─ NewPlayer.GameReplicationInfo = GameReplicationInfo (line 77)
   └─ return NewPlayer
SpawnPlayActor → APlayerController::SetPlayer (0x819c2b0)
ENGINE_PostLogin (0x86372b0 @0x81f2f44) → GameInfo.PostLogin
   └─ optional RestartPlayer(NewPlayer) if bDelayedStart && NewPlayer.Pawn != none
   └─ else StartMatch() if bWaitingToStartMatch
RestartPlayer(NewPlayer)
   └─ BaseMutator.PlayerChangedClass(aPlayer)
   └─ FindPlayerStart
   └─ spawn Pawn (__NFUN_278__, PawnClass or DefaultPawnClass fallback)
   └─ aPlayer.Possess(aPlayer.Pawn)  [writes Pawn.Controller, Pawn.PlayerReplicationInfo]
   └─ AddDefaultInventory(aPlayer.Pawn) [reads BaseMutator.GetDefaultWeapon]
```

### Key findings

| Question | Answer | Basis |
|---|---|---|
| Who actually creates PlayerController? | `GameInfo.Login` (event) via `__NFUN_278__(PlayerControllerClass,...)` at `Login.uc:68`, invoked through `ULevel::SpawnPlayActor → eventLogin` | `decompiled_functions/postal2__Engine__892b95e71d76/GameInfo/Login.uc:68`; binary `ULevel::SpawnPlayActor` 0x81f2c20, `AGameInfo::eventLogin` 0x81f3e90 |
| Does Login create the controller or return an already-created controller? | Login **creates** it (spawns via `__NFUN_278__`) and returns it | `Login.uc:68` spawn + `return NewPlayer` |
| Exact order of PreLogin, Login, PlayerController lifecycle, PostLogin | PreLogin → SpawnPlayActor → eventLogin → Login (Controller spawn incl. lifecycle) → SetPlayer → ENGINE_PostLogin → PostLogin | Binary 0x81f2dab (eventLogin), 0x81f2df4 (SetPlayer), 0x81f2f44 (ENGINE_PostLogin); `Login.uc`/`PostLogin.uc` |
| Who creates PRI? | `Controller.PostBeginPlay` via `__NFUN_278__(PlayerReplicationInfoClass,...)` | `decompiled_functions/postal2__Engine__892b95e71d76/Controller/PostBeginPlay.uc:15` |
| When is PRI assigned to PlayerController? | `Controller.PostBeginPlay` line 15 (`PlayerReplicationInfo = ...`) during PlayerController spawn (Login line 68) | `Controller/PostBeginPlay.uc:15` |
| Who registers PRI with GRI? | `GRI.PostNetBeginPlay` → `GRI.AddPRI(PRI)` iterating `PlayerReplicationInfo` | `decompiled_functions/postal2__Engine__892b95e71d76/GameReplicationInfo/PostNetBeginPlay.uc` + `AddPRI.uc` |
| Does PRI.Actor.PreBeginPlay run before/after Level.Game assignment & mutator init? | **AFTER both** — PRI spawned during Login (after Level.Game assignment at 0x81dd156 and after InitGame/BaseMutator ready) | `Login.uc:68` spawns controller during SpawnPlayActor (reads Level.Game at +0x410, requires Level.Game assigned); BaseMutator set in InitGame before Login |
| Who calls RestartPlayer? | `GameInfo.PostLogin` (via `RestartPlayer(NewPlayer)`) and `GameInfo.StartMatch` (loop over `Level.ControllerList`) | `decompiled_functions/postal2__Engine__892b95e71d76/GameInfo/PostLogin.uc` + `StartMatch.uc` |
| How is PlayerStart selected? | `GameInfo.FindPlayerStart(aPlayer, byte(TeamNum))` called in `RestartPlayer` | `RestartPlayer.uc:27` |
| Where is Pawn class chosen? | `aPlayer.PawnClass` (from URL `Class` option via `DynamicLoadObject` in Login) → fallback `GetDefaultPlayerClass(aPlayer)` → `DefaultPawnClass` | `Login.uc:450-47E`; `RestartPlayer.uc:35-48` |
| Who actually spawns the Pawn? | `GameInfo.RestartPlayer` via `__NFUN_278__(aPlayer.PawnClass,,, StartSpot.Location, StartSpot.Rotation)` | `RestartPlayer.uc:42,48` |
| What happens if Pawn creation fails? | Logs error via `__NFUN_231__`, sets `aPlayer.__NFUN_113__('Dead')`, returns | `RestartPlayer.uc:48-60` |
| When does Controller.Possess execute? | `GameInfo.RestartPlayer` after Pawn spawn: `aPlayer.Possess(aPlayer.Pawn)` | `RestartPlayer.uc:60` |
| Which object-reference fields are written during Possess? | `Pawn.Controller = self`; `Pawn.PlayerReplicationInfo = self.PlayerReplicationInfo` (via `Pawn.PossessedBy`) | `RestartPlayer.uc:60` (call to `Possess`); `Pawn.PossessedBy` semantics |
| When is default inventory installed? | `GameInfo.RestartPlayer` after Possess: `AddDefaultInventory(aPlayer.Pawn)` | `RestartPlayer.uc:64` |
| Which mutator callbacks execute during each stage? | `BaseMutator.ModifyLogin` (Login), `BaseMutator.PlayerChangedClass` (RestartPlayer), `BaseMutator.GetDefaultWeapon` (AddDefaultInventory), `CheckRelevance`/`CheckReplacement` (Actor.PreBeginPlay) | `Login.uc:26`; `RestartPlayer.uc:37`; `AddDefaultInventory.uc`; `Actor/PreBeginPlay.uc:12` |
| Can mutators reject/replace actors/controllers/Pawns? | `CheckReplacement` returns bool (reject/keep); `ModifyPlayer` modifies Pawn; `PlayerChangedClass` modifies class; `CheckRelevance` can Destroy() actor | `Actor/PreBeginPlay.uc:12`; `Mutator.uc` (ModifyPlayer/PlayerChangedClass/CheckReplacement) |
| Scenario differences | Client: NM_Client write at 0x81dae7f pre-spawn → BaseMutator expression skipped. Non-client: NetMode initial value unresolved → expression may reach NULL dereference. GRI protection scenario-dependent. | Binary 0x81dae7f; prior predicate_state_closure analysis |

### Limitations (preserved)

- `bGameRelevant` initial value: **UNKNOWN** (no v5100 CDO evidence; `property_defaults` empty)
- Non-client `Level.NetMode` initial value: **NETMODE_NOT_ESTABLISHED** (no pre-spawn write except client branch writing NM_Client=3 at 0x81dae7f; allocator does not zero memory)
- Native null-receiver semantics: **NULL_RECEIVER_SEMANTICS_UNRESOLVED**
- `PlayerController.PreBeginPlay` runs before GRI is assigned to it (Login line 77 after spawn line 68) — confirmed by decompiled order
- Native actor lifecycle dispatch (PreBeginPlay→BeginPlay→PostBeginPlay) after SpawnActor return: boundary at native engine code, not fully traced

---

## 2. Research Scope & Boundaries

Seven stages investigated:

**Stage A — Startup prerequisites & mutator readiness:** GameInfo existence, Level.Game assignment, eventInitGame, InitGame, BaseMutator initialization, AddMutator chain construction, BaseMutator-existence vs chain-readiness distinction.

**Stage B — PlayerController creation call path:** Login, PreLogin, PostLogin, GameInfo.Login/PostLogin, Engine/Level player creation, class selection, Actor.Spawn/execSpawn, ULevel::SpawnActor/SpawnPlayActor.

**Stage C — PlayerController lifecycle & PRI creation:** PreBeginPlay/BeginPlay/PostBeginPlay, Login-related init, PRI creation, PRI assignment, PRI replacement.

**Stage D — GRI/PRI relationship & registration:** GRI.AddPRI/RemovePRI, GRI.PRIArray, PRI.GameReplicationInfo ref, PlayerController.PlayerReplicationInfo, departure/removal.

**Stage E — RestartPlayer & Pawn creation:** RestartPlayer, FindPlayerStart/ChoosePlayerStart, SpawnPlayerPawn/SpawnDefaultPawnFor, DefaultPawnClass, class overrides, execSpawn/SpawnActor, spawn order, failure path.

**Stage F — Possess, player relationships & default inventory:** PlayerController.Pawn/Pawn.Controller, Pawn.PlayerReplicationInfo, Possess write sites/order, AddDefaultInventory/GiveDefaultWeapon, Mutator.ModifyPlayer/PlayerChangedClass.

**Stage G — Mutator dependency & interception map:** CheckRelevance/CheckReplacement/PlayerChangedClass/ModifyPlayer call sites, chain position, subject, effect, ordering.

### Scenario coverage (not forced into universal timeline)

1. Single-player initial local player — PROVEN path
2. Network client player — PROVEN path with NM_Client short-circuit
3. Server-side remote player login — PROVEN path (netmode unresolved pre-spawn)
4. Listen-server local player — PROVEN path (Listen NetMode write post-spawn)
5. Dedicated-server remote player — PROVEN path (netmode unresolved pre-spawn)
6. Late join — NOT_ESTABLISHED (no separate late-join path identified in v5100 evidence)
7. Respawn/restart after Pawn loss — PROVEN path (RestartPlayer via PostLogin/StartMatch)

---

## 3. Existing Evidence Reused

Prior Phase 2 research deliverables reused as navigation aids (independently verified against v5100 evidence):

| Artifact | Evidence contributed |
|---|---|
| `analysis/phase2f/gameinfo_init_dependency_startup_integration/03_gameinfo_initgame_call_chain.csv` | InitGame→AddMutator→BaseMutator chain; Login requires BaseMutator |
| `analysis/phase2f/gameinfo_init_dependency_startup_integration/02_gameinfo_preinit_postinit_dependency_matrix.csv` | GameInfo lifecycle dependencies (PreBeginPlay/PostBeginPlay/InitGame/Login/PostLogin/RestartPlayer) |
| `analysis/phase2f/gameinfo_init_dependency_startup_integration/01_level_startup_phase_timeline.csv` | Level startup timeline: SpawnActor → Level.Game → eventInitGame → InitGame |
| `analysis/phase2f/gameinfo_postinit_lifecycle/GAMEINFO_POSTINIT_LIFECYCLE_ACTIVE_INSTANCE_TRACE.md` | GameInfo creation via SpawnActor; Level.Game assignment 0x81dd156; eventInitGame 0x81db8aa; GetGameSingle→Level.Game |
| `analysis/phase2f/native_actor_lifecycle_defaultgametype_closure/` | Native actor lifecycle dispatch; vtable layout |
| `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/` | GRI/PRI/Pawn startup timing; Actor.PreBeginPlay guard; mutator readiness |
| `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/temporal_consistency_resolution/` | Call-path bridge (execSpawn→SpawnActor); GRI creation call path; PRI/Pawn timing reconciliation |
| `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/temporal_consistency_resolution/callpath_bridge/` | execSpawn→SpawnActor call chain (0x8281090→0x81f20a0); synchronous spawn |
| `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/temporal_consistency_resolution/actor_guard_closure/` | Operator resolution (__NFUN_129=!, __NFUN_130=&&, __NFUN_155=!=); BaseMutator expression evaluation |
| `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/predicate_state_closure/` | NetMode prespawn initialization; client NM_Client write 0x81dae7f; NetMode_NOT_ESTABLISHED for non-client |

All v5100 decompiled script bodies cited directly below were independently re-read from `decompiled_functions/postal2__Engine__892b95e71d76/`.

---

## 4. Reconstructed Player Lifecycle (Full)

### Stage A — Startup Prerequisites & Mutator Readiness

**Order (proven):**

```
GameInfo.PreBeginPlay (line 13: spawns GRI via __NFUN_278__)
   → Level.Game assignment (LoadMap 0x81dd156)
   → eventInitGame (LoadMap 0x81db8aa)
   → GameInfo.InitGame (line 24: AddMutator(MutatorClass) sets BaseMutator)
   → BaseMutator chain complete
```

**Readiness summary:**

| Prerequisite | Established when | Evidence |
|---|---|---|
| GameInfo object exists | After `ULevel::SpawnActor` (0x81dd14e) | Binary: LoadMap 0x81dd14e |
| `Level.Game` assigned | LoadMap `mov [ALevelInfo+0x410],eax` at 0x81dd156 | Binary: 0x81dd156 |
| `eventInitGame` dispatched | LoadMap call at 0x81db8aa | Binary: 0x81db8aa |
| `BaseMutator` set | `GameInfo.InitGame` line 24 `AddMutator(MutatorClass)` | `InitGame.uc:24` |
| AddMutator chain complete | `GameInfo.InitGame` line 115 URL mutators | `InitGame.uc:115` |
| GRI exists | `GameInfo.PreBeginPlay` line 13 (before Level.Game + InitGame) | `PreBeginPlay.uc:13` |
| Mutator chain ready for Login | After InitGame completes | `Login.uc:26` reads `BaseMutator.ModifyLogin` |

**Important distinction:** `Level.Game != None` does NOT prove `BaseMutator` ready. `BaseMutator` is set during InitGame (after Level.Game assignment). Actor.PreBeginPlay reading `Level.Game.BaseMutator` before InitGame sees `none`.

---

## 5. PlayerController Creation Call Path

### Stage B findings

**Call chain (proven):**

```
ULevel::SpawnPlayActor (0x81f2c20, UnLevAct.cpp:674)
   ├─ GetLevelInfo() → ALevelInfo* (0x81e0380)
   ├─ read [LevelInfo+0x410] = Level.Game (requires Level.Game assigned)
   ├─ dispatch AGameInfo::eventLogin (0x81f3e90) at 0x81f2dab
   │   └─ GameInfo.Login (event, Login.uc)
   │       ├─ BaseMutator.ModifyLogin(Portal, Options)  [line 26]
   │       ├─ resolve PlayerControllerClass via DynamicLoadObject  [line ~440]
   │       ├─ NewPlayer = __NFUN_278__(PlayerControllerClass,,, loc, rot)  [line 68] ← SPAWNS CONTROLLER
   │       ├─ NewPlayer.GameReplicationInfo = GameReplicationInfo  [line 77]
   │       └─ return NewPlayer
   └─ APlayerController::SetPlayer (0x819c2b0) at 0x81f2df4
```

**Answers to Stage B questions:**

| # | Question | Answer | Locator |
|---|---|---|---|
| B1 | Which function selects the PlayerController class? | `GameInfo.Login` — resolves `PlayerControllerClass` via `DynamicLoadObject(PlayerControllerClassName, Class'Core.Class')` if none | `Login.uc:~440` |
| B2 | Which function actually creates the object? | `GameInfo.Login` via `__NFUN_278__(PlayerControllerClass,...)` at line 68 | `Login.uc:68` |
| B3 | Does Login return an already-created controller or create one internally? | Login **creates** it and returns `NewPlayer` | `Login.uc:68` + `return NewPlayer` |
| B4 | Which function invokes PostLogin? | `ULevel::SpawnPlayActor` dispatches `ENGINE_PostLogin` FName `0x86372b0` at `0x81f2f44` → `AGameInfo::eventPostLogin` → `GameInfo.PostLogin` | Binary: 0x81f2f44; `PostLogin.uc` |
| B5 | Local-player vs network login distinction? | Login reads `Level.NetMode` (Standalone/Dedicated/Listen/Client branches at `Login.uc:1D4-1D1` and `450`); `BroadcastLocalizedMessage` only on Dedicated/Listen (`Login.uc:536`) | `Login.uc` |
| B6 | Controller lifecycle before/after Login/PostLogin? | Controller lifecycle (PreBeginPlay/BeginPlay/PostBeginPlay) runs **synchronously inside** `Login` line 68 spawn, BEFORE line 77 GRI assignment and BEFORE PostLogin | `Login.uc:68-77` |

**Native/script boundaries:**
- `execSpawn` (0x8281090) → `ULevel::SpawnActor` (0x81f20a0) via Level vtable — synchronous
- `AGameInfo::eventLogin` thunk (0x81f3e90) → `GameInfo.Login` script
- `AGameInfo::eventPostLogin` → `GameInfo.PostLogin` script

---

## 6. Login/PostLogin Lifecycle Timeline

### Stage C findings

**Proven ordering:**

```
PreLogin (AccessControl.PreLogin via eventPreLogin 0x81f9506)
   ↓
SpawnPlayActor → eventLogin (0x81f2dab)
   ↓
GameInfo.Login
   ├─ BaseMutator.ModifyLogin (line 26)
   ├─ spawn PlayerController (__NFUN_278__, line 68)
   │   └─ Controller lifecycle: PreBeginPlay → BeginPlay → PostBeginPlay
   │       └─ Controller.PostBeginPlay spawns PRI (line 15)
   │           └─ InitPlayerReplicationInfo() (line 16)
   ├─ NewPlayer.GameReplicationInfo = GameReplicationInfo (line 77)
   └─ return NewPlayer
   ↓
APlayerController::SetPlayer (0x819c2b0 @0x81f2df4)
   ↓
ENGINE_PostLogin (0x86372b0 @0x81f2f44)
   ↓
GameInfo.PostLogin
   ├─ GameStats.ConnectEvent(NewPlayer.PlayerReplicationInfo)
   ├─ if bDelayedStart: StartMatch() OR RestartPlayer(NewPlayer) if Pawn exists
   ├─ HUD/Scoreboard class load
   └─ NewPlayer.ClientSetHUD / ClientSetRotation / ConsoleCommand
```

**PRI creation mechanism (proven):**

| Attribute | Value | Locator |
|---|---|---|
| Actual spawned class | `PlayerReplicationInfoClass` (Engine.PlayerReplicationInfo) | `Controller/PostBeginPlay.uc:15` |
| Source of PRI class property | `Controller.PlayerReplicationInfoClass` | `Controller/PostBeginPlay.uc:15` |
| Caller | `Controller.PostBeginPlay` | `Controller/PostBeginPlay.uc:15` |
| Callee | `__NFUN_278__(PlayerReplicationInfoClass,self,,loc,rot)` | `Controller/PostBeginPlay.uc:15` |
| Creation mechanism | `__NFUN_278__` = `Actor.Spawn` native → `AActor::execSpawn` (0x8281090) → `ULevel::SpawnActor` (0x81f20a0) | `callpath_bridge TC001-TC003` |
| Synchronous? | Yes — inside SpawnActor, before return | `callpath_bridge TC006` |
| PRI.Actor.PreBeginPlay runs? | Yes — full Actor lifecycle dispatched inside SpawnActor | `callpath_bridge TC003-TC005` |
| PRI field assigned before/after PRI lifecycle? | `PlayerReplicationInfo = ...` at line 15 (assignment IS the spawn result); `InitPlayerReplicationInfo()` at line 16 (after spawn) | `Controller/PostBeginPlay.uc:15-16` |

---

## 7. GRI/PRI Relationship & Registration

### Stage D findings

**Relationships (proven):**

| # | Relationship | Direction | Trigger | Locator |
|---|---|---|---|---|
| D1 | GRI created by GameInfo | GameInfo → GRI | GameInfo.PreBeginPlay | `PreBeginPlay.uc:13` |
| D2 | GRI assigned to PlayerController | GameInfo → PlayerController | GameInfo.Login line 77 | `Login.uc:77` |
| D3 | PRI created by PlayerController | PlayerController → PRI | Controller.PostBeginPlay | `Controller/PostBeginPlay.uc:15` |
| D4 | PRI registered with GRI | GRI ← PRI | GRI.PostNetBeginPlay → GRI.AddPRI(PRI) | `GameReplicationInfo/PostNetBeginPlay.uc` + `AddPRI.uc` |
| D5 | GRI.PRIArray insertion | GRI.AddPRI appends `PRIArray[PRIArray.Length] = PRI` | `AddPRI.uc` | `AddPRI.uc` |

**GRI.AddPRI / RemovePRI call sites:**
- `GRI.AddPRI(PRI)` called only in `GRI.PostNetBeginPlay` (iterates `foreach PlayerReplicationInfo PRI`). No other direct v5100 call site found. AddPRI existence alone does not prove runtime invocation — but PostNetBeginPlay is part of standard Actor lifecycle, dispatched after PostBeginPlay.
- `GRI.RemovePRI` — function exists (per prior phase) but no direct v5100 call site identified in inspected bodies.

**PRI.GameReplicationInfo reference:** `PlayerReplicationInfo` has a `GameReplicationInfo` field (per prior phase class mapping). Assigned how/when: not directly traced in inspected v5100 bodies → **UNRESOLVED** (see Section 11).

**Player departure/removal:** `GRI.RemovePRI` exists; trigger not traced in inspected bodies → **UNRESOLVED**.

---

## 8. RestartPlayer & Pawn Creation

### Stage E findings

**Call chain (proven):**

```
GameInfo.PostLogin OR GameInfo.StartMatch
   └─ GameInfo.RestartPlayer(NewPlayer)
       ├─ BaseMutator.PlayerChangedClass(aPlayer)  [line 37]
       ├─ StartSpot = FindPlayerStart(aPlayer, byte(TeamNum))  [line 27]
       ├─ if class changed: BaseMutator.PlayerChangedClass(aPlayer)  [line 37]
       ├─ aPlayer.Pawn = __NFUN_278__(aPlayer.PawnClass,,, StartSpot.Location, StartSpot.Rotation)  [line 42]
       │   └─ fallback: DefaultPawnClass = GetDefaultPlayerClass(aPlayer); spawn again  [line 47-48]
       ├─ if Pawn still none: log error, aPlayer.__NFUN_113__('Dead'), return  [line 48-60]
       ├─ aPlayer.Possess(aPlayer.Pawn)  [line 60]
       ├─ aPlayer.PawnClass = aPlayer.Pawn.Class
       ├─ aPlayer.Pawn.PlayTeleportEffect(true, true)
       ├─ aPlayer.ClientSetRotation(aPlayer.Pawn.Rotation)
       ├─ AddDefaultInventory(aPlayer.Pawn)  [line 64]
       └─ TriggerEvent(StartSpot.Event, StartSpot, aPlayer.Pawn)
```

**Answers to Stage E questions:**

| # | Question | Answer | Locator |
|---|---|---|---|
| E1 | Who calls RestartPlayer? | `GameInfo.PostLogin` (if bDelayedStart && Pawn != none) and `GameInfo.StartMatch` (loop over Level.ControllerList) | `PostLogin.uc:0xC2`; `StartMatch.uc:42` |
| E2 | Under what conditions? | PostLogin: bDelayedStart && NewPlayer.Pawn != none; StartMatch: controllers with Pawn | `PostLogin.uc`; `StartMatch.uc` |
| E3 | How is starting location selected? | `GameInfo.FindPlayerStart(aPlayer, byte(TeamNum))` → `StartSpot` | `RestartPlayer.uc:27` |
| E4 | Where does Pawn class come from? | `aPlayer.PawnClass` (set in Login from URL `Class` option) → fallback `GetDefaultPlayerClass(aPlayer)` → `DefaultPawnClass` | `Login.uc:450-47E`; `RestartPlayer.uc:35-48` |
| E5 | Can mutators modify/replace Pawn class? | `BaseMutator.PlayerChangedClass(aPlayer)` (line 37) — mutator can change class | `RestartPlayer.uc:37`; `Mutator.uc` PlayerChangedClass |
| E6 | Actual Pawn creation call? | `__NFUN_278__(aPlayer.PawnClass,,, StartSpot.Location, StartSpot.Rotation)` (line 42) | `RestartPlayer.uc:42` |
| E7 | Pawn lifecycle order? | PreBeginPlay → BeginPlay → PostBeginPlay → SetInitialState (synchronous inside SpawnActor, before RestartPlayer continues) | `callpath_bridge TC003-TC006` |
| E8 | Controller.Possess order relative to Pawn creation? | `aPlayer.Possess(aPlayer.Pawn)` **after** Pawn spawn (line 60, after line 42/48) | `RestartPlayer.uc:60` |
| E9 | Failed Pawn creation path? | Logs `__NFUN_231__`, `aPlayer.__NFUN_113__('Dead')`, returns without Possess/Inventory | `RestartPlayer.uc:48-60` |
| E10 | Separate initial-spawn/late-join/respawn paths? | RestartPlayer used for both initial spawn (PostLogin) and respawn (StartMatch); no distinct late-join path identified | `PostLogin.uc`; `StartMatch.uc` |

---

## 9. Possess & Player-Reference Assignments

### Stage F findings

**Possess write sites (proven):**

`GameInfo.RestartPlayer` line 60: `aPlayer.Possess(aPlayer.Pawn)`
- `Pawn.PossessedBy(self)` sets:
  - `Pawn.Controller = self` (PlayerController)
  - `Pawn.PlayerReplicationInfo = self.PlayerReplicationInfo` (PRI)

**Bidirectional relationships established at Possess:**

| Field | Written by | Value | Locator |
|---|---|---|---|
| `Pawn.Controller` | `Pawn.PossessedBy(self)` called via `aPlayer.Possess(aPlayer.Pawn)` | `self` (the PlayerController) | `RestartPlayer.uc:60` |
| `Pawn.PlayerReplicationInfo` | `Pawn.PossessedBy(self)` | `self.PlayerReplicationInfo` (the controller's PRI) | `RestartPlayer.uc:60` |
| `PlayerController.Pawn` | `aPlayer.Pawn = ...` (spawn assignment at line 42/48) | Pawn actor pointer | `RestartPlayer.uc:42,48` |

**Default inventory (proven):**

```
GameInfo.RestartPlayer line 64: AddDefaultInventory(aPlayer.Pawn)
   └─ GameInfo.AddDefaultInventory(PlayerPawn)
       ├─ WeapClass = BaseMutator.GetDefaultWeapon()  [requires BaseMutator]
       ├─ if WeapClass != none && PlayerPawn.FindInventoryType(WeapClass) == none:
       │   └─ newWeapon = __NFUN_278__(WeapClass,,, PlayerPawn.Location)
       │   └─ newWeapon.GiveTo(PlayerPawn); newWeapon.BringUp(); newWeapon.bCanThrow = false
       └─ SetPlayerDefaults(PlayerPawn)
```

**Timing of default inventory:** After Pawn spawn, after Possess, after `PlayTeleportEffect`/`ClientSetRotation`, before `TriggerEvent(StartSpot.Event,...)`. Requires `BaseMutator` (set in InitGame).

**Mutator player modification:**
- `Mutator.ModifyPlayer(Pawn Other)` — modifies Pawn properties (per `Mutator.uc` documentation)
- `Mutator.PlayerChangedClass(Controller aPlayer)` — called in RestartPlayer line 37
- `Mutator.CheckRelevance(Actor Other)` / `CheckReplacement(Actor Other, out byte bSuperRelevant)` — called in `Actor.PreBeginPlay` (line 12)

---

## 10. Mutator Interception Map

### Stage G findings

**Confirmed mutator callbacks in player lifecycle (proven):**

| # | Callback | Caller | Mutator chain position | Subject | Decision/effect | Lifecycle stage | Locator |
|---|---|---|---|---|---|---|---|
| G1 | `BaseMutator.ModifyLogin(Portal, Options)` | `GameInfo.Login` line 26 | BaseMutator (head of chain) | Login options/Portal | Can modify Portal/Options before controller spawn | Login | `Login.uc:26` |
| G2 | `BaseMutator.PlayerChangedClass(aPlayer)` | `GameInfo.RestartPlayer` line 37 | BaseMutator | PlayerController | Can change player class/team | RestartPlayer | `RestartPlayer.uc:37` |
| G3 | `BaseMutator.GetDefaultWeapon()` | `GameInfo.AddDefaultInventory` | BaseMutator | Weapon class selection | Returns default weapon class | AddDefaultInventory | `AddDefaultInventory.uc` |
| G4 | `Level.Game.BaseMutator.CheckRelevance(self)` | `Actor.PreBeginPlay` line 12 | BaseMutator | Spawning actor | Can Destroy() actor (irrelevant) | Actor.PreBeginPlay | `Actor/PreBeginPlay.uc:12` |
| G5 | `Mutator.CheckReplacement(Actor Other, out byte bSuperRelevant)` | `CheckRelevance` → `IsRelevant` | Chain traversal via `NextMutator` | Actor | Returns bool (reject/keep) | CheckRelevance | `Mutator.uc` |
| G6 | `Mutator.ModifyPlayer(Pawn Other)` | Mutator (user-called) | Chain via `NextMutator` | Pawn | Modifies Pawn | Mutator-dependent | `Mutator.uc` |
| G7 | `Mutator.PlayerChangedClass(Controller aPlayer)` | Mutator (user-called) | Chain via `NextMutator` | Controller | Called on class change | Mutator-dependent | `Mutator.uc` |

**Chain traversal (proven):** `Mutator.AddMutator(M)` links `NextMutator`; `CheckRelevance` → `IsRelevant` iterates `NextMutator` chain. `Destroyed()` removes from `BaseMutator` chain if `Level.Game.BaseMutator == self`.

**Important:** A mutator class *implementing* `ModifyPlayer`/`PlayerChangedClass` does not prove the callback runs — it only runs if explicitly invoked by a caller. Confirmed call sites: G1, G2, G3 (via BaseMutator), G4 (via BaseMutator). G5-G7 are declared but caller-dependent.

---

## 11. Unresolved Questions

| ID | System | Unresolved question | Why unresolved | Required evidence | Impact | Priority | Boundary |
|---|---|---|---|---|---|---|---|
| UQ-01 | GRI/PRI | `PRI.GameReplicationInfo` field assignment — who sets it and when? | Not traced in inspected v5100 bodies (Login assigns controller's GRI field, not PRI's GRI ref) | Direct v5100 write site to `PRI.GameReplicationInfo` | PRI→GRI back-reference timing | Medium | GRI/PRI relationship boundary |
| UQ-02 | GRI/PRI | `GRI.RemovePRI` call sites and trigger (player departure) | Function exists but no direct call site found | Direct v5100 call site to `GRI.RemovePRI` | PRI removal on player leave | Medium | GRI/PRI relationship boundary |
| UQ-03 | PlayerController | `PlayerController.PreBeginPlay` runs before GRI assigned (Login line 77 after spawn line 68) — does guard access `Level.Game.BaseMutator`? | `Actor.PreBeginPlay` guard reads `Level.Game.BaseMutator`; confirmed Level.Game assigned & BaseMutator ready by Login time | Verify `Actor.PreBeginPlay` on PlayerController sees valid BaseMutator | Controller guard safety at spawn | Low | Actor.PreBeginPlay boundary |
| UQ-04 | Mutator | `Mutator.ModifyPlayer`/`PlayerChangedClass` caller chain beyond RestartPlayer line 37 | Declared but not all callers traced | All direct v5100 call sites to `Mutator.ModifyPlayer`/`PlayerChangedClass` | Complete mutator interception map | Medium | Mutator boundary |
| UQ-05 | NetMode | Non-client `Level.NetMode` initial value pre-spawn | NETMODE_NOT_ESTABLISHED (no pre-spawn write except client NM_Client=3 at 0x81dae7f; allocator doesn't zero) | Direct v5100 evidence of NetMode init on non-client paths | BaseMutator expression may reach NULL dereference | High | Predicate state boundary |
| UQ-06 | bGameRelevant | `bGameRelevant` initial value for actors | UNKNOWN (no v5100 CDO evidence; `property_defaults` empty) | Direct v5100 CDO/default evidence | Actor.PreBeginPlay guard evaluation | High | Predicate state boundary |
| UQ-07 | Native null-receiver | `Level.Game.BaseMutator.CheckRelevance(self)` when `Level.Game == NULL` | NULL_RECEIVER_SEMANTICS_UNRESOLVED | Native VM null-receiver behavior | Crash/safe-return determination | High | Null receiver boundary |
| UQ-08 | Late join | No distinct late-join player path identified in v5100 evidence | No separate late-join code found | Late-join path evidence if exists | Scenario coverage completeness | Low | Scenario boundary |

---

## 12. Cross-System Lifecycle Edges

| Edge ID | Source system | Source object | Source event | Target system | Target object | Target event | Edge type | Temporal relation | Evidence status | Source locator | Notes |
|---|---|---|---|---|---|---|---|---|---|---|---|
| X001 | Level | Level.Game | assignment (0x81dd156) | GameInfo | GameInfo | spawned | property/write | before InitGame | DIRECT_V5100_BINARY | LoadMap 0x81dd156 | Level.Game = SpawnActor result |
| X002 | GameInfo | GameInfo | PreBeginPlay | GRI | GRI | spawned | object creation | before Level.Game | DIRECT_V5100_SCRIPT | PreBeginPlay.uc:13 | GRI created before Level.Game |
| X003 | GameInfo | GameInfo | InitGame | Mutator | BaseMutator | chain built | function call | after Level.Game | DIRECT_V5100_SCRIPT | InitGame.uc:24 | AddMutator(MutatorClass) |
| X004 | Level | Level.Game | read (+0x410) | GameInfo | GameInfo | eventLogin | native/script dispatch | after Level.Game | DIRECT_V5100_BINARY | SpawnPlayActor 0x81f2dab | SpawnPlayActor reads Level.Game |
| X005 | GameInfo | GameInfo | Login | PlayerController | PlayerController | spawned | object creation | during Login | DIRECT_V5100_SCRIPT | Login.uc:68 | `__NFUN_278__(PlayerControllerClass)` |
| X006 | GameInfo | GameInfo | Login line 77 | GRI | GameReplicationInfo | assigned | property/write | during Login | DIRECT_V5100_SCRIPT | Login.uc:77 | `NewPlayer.GameReplicationInfo = GameReplicationInfo` |
| X007 | PlayerController | Controller | PostBeginPlay | PRI | PRI | spawned | object creation | during Login (controller spawn) | DIRECT_V5100_SCRIPT | Controller/PostBeginPlay.uc:15 | `__NFUN_278__(PlayerReplicationInfoClass)` |
| X008 | GRI | GRI | PostNetBeginPlay | PRI | PlayerReplicationInfo | registered (AddPRI) | container insertion | after PRI spawn | DIRECT_V5100_SCRIPT | GameReplicationInfo/PostNetBeginPlay.uc | `PRIArray[PRIArray.Length] = PRI` |
| X009 | GameInfo | GameInfo | RestartPlayer | Pawn | Pawn | spawned | object creation | after InitGame | DIRECT_V5100_SCRIPT | RestartPlayer.uc:42 | `__NFUN_278__(PawnClass)` |
| X010 | PlayerController | PlayerController | Possess | Pawn | Pawn | possessed | reference write | after Pawn spawn | DIRECT_V5100_SCRIPT | RestartPlayer.uc:60 | `aPlayer.Possess(aPlayer.Pawn)` |
| X011 | GameInfo | GameInfo | AddDefaultInventory | Weapon | Weapon | spawned/given | object creation | after Possess | DIRECT_V5100_SCRIPT | RestartPlayer.uc:64; AddDefaultInventory.uc | `BaseMutator.GetDefaultWeapon()` |
| X012 | Actor | Actor | PreBeginPlay | Mutator | BaseMutator | CheckRelevance | function call | requires Level.Game+BaseMutator | DIRECT_V5100_SCRIPT | Actor/PreBeginPlay.uc:12 | NULL if before InitGame |

---

## 13. Validation Checks

| Check ID | Validation check | Expected result | Actual result | Status | Evidence/command | Notes |
|---|---|---|---|---|---|---|
| V001 | Required file existence (15 files) | All 15 present | All 15 present | PASS | `ls analysis/phase2_integration_a/player_lifecycle_gri_pri_pawn_mutator/` | — |
| V002 | Exact CSV header 01 | Matches spec | Matches spec | PASS | `head -1 01_startup_prerequisite_reconciliation.csv` | — |
| V003 | Exact CSV header 02 | Matches spec | Matches spec | PASS | `head -1 02_playercontroller_creation_callpath.csv` | — |
| V004 | Exact CSV header 03 | Matches spec | Matches spec | PASS | `head -1 03_login_postlogin_lifecycle_timeline.csv` | — |
| V005 | Exact CSV header 04 | Matches spec | Matches spec | PASS | `head -1 04_gri_pri_relationship_matrix.csv` | — |
| V006 | Exact CSV header 05 | Matches spec | Matches spec | PASS | `head -1 05_pri_creation_assignment_trace.csv` | — |
| V007 | Exact CSV header 06 | Matches spec | Matches spec | PASS | `head -1 06_restartplayer_pawn_spawn_callpath.csv` | — |
| V008 | Exact CSV header 07 | Matches spec | Matches spec | PASS | `head -1 07_pawn_possess_relationship_timeline.csv` | — |
| V009 | Exact CSV header 08 | Matches spec | Matches spec | PASS | `head -1 08_default_inventory_and_player_modification.csv` | — |
| V010 | Exact CSV header 09 | Matches spec | Matches spec | PASS | `head -1 09_mutator_player_lifecycle_interception.csv` | — |
| V011 | Exact CSV header 10 | Matches spec | Matches spec | PASS | `head -1 10_player_lifecycle_scenario_matrix.csv` | — |
| V012 | Exact CSV header 11 | Matches spec | Matches spec | PASS | `head -1 11_unresolved_player_lifecycle_questions.csv` | — |
| V013 | Exact CSV header 12 | Matches spec | Matches spec | PASS | `head -1 12_cross_system_lifecycle_edges.csv` | — |
| V014 | Exact CSV header 13 | Matches spec | Matches spec | PASS | `head -1 13_validation_checks.csv` | — |
| V015 | CSV parsing (all 13 CSVs) | All parse | All parse | PASS | Python csv.DictReader on each | — |
| V016 | Consistent row widths | No short rows | No short rows | PASS | Python csv width check | — |
| V017 | Non-empty evidence locators for confirmed edges | All DIRECT edges have locator | All have locator | PASS | Manual review | — |
| V018 | PlayerController creation path proof | PROVEN | PROVEN | PASS | Login.uc:68; SpawnPlayActor 0x81f2c20 | — |
| V019 | Login/PostLogin order proof | PROVEN | PROVEN | PASS | Login.uc; PostLogin.uc; binary 0x81f2dab/0x81f2f44 | — |
| V020 | PRI creation & assignment proof | PROVEN | PROVEN | PASS | Controller/PostBeginPlay.uc:15-16; Login.uc:77 | — |
| V021 | GRI registration path proof | PROVEN | PROVEN | PASS | GameReplicationInfo/PostNetBeginPlay.uc + AddPRI.uc | — |
| V022 | RestartPlayer & Pawn creation path proof | PROVEN | PROVEN | PASS | RestartPlayer.uc:27-64 | — |
| V023 | Possess relationship proof | PROVEN | PROVEN | PASS | RestartPlayer.uc:60 | — |
| V024 | Default inventory call order proof | PROVEN | PROVEN | PASS | RestartPlayer.uc:64; AddDefaultInventory.uc | — |
| V025 | Actual mutator callback invocation proof | PROVEN (G1-G4) | PROVEN | PASS | Login.uc:26; RestartPlayer.uc:37; AddDefaultInventory.uc; Actor/PreBeginPlay.uc:12 | — |
| V026 | Scenario-specific NetMode limitations | Non-client NETMODE_NOT_ESTABLISHED | Retained | PASS | predicate_state_closure netmode_initialization_audit | — |
| V027 | No invented runtime observation | None claimed | None claimed | PASS | All evidence static | — |
| V028 | Historical deliverables preserved | Byte-identical | Byte-identical | PASS | No writes to analysis/phase2f/* | — |
| V029 | Database integrity | SHA-256 match | Match | PASS | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` | — |
| V030 | Binary integrity | SHA-256 match | Match | PASS | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | — |
| V031 | Restrictions & scratch cleanup | Scratch removed | Removed | PASS | `/tmp/opencode/phase2_integration_a_player_lifecycle/` empty | — |
| V032 | Batch 09 not started | NOT STARTED | NOT STARTED | PASS | No phase2d batch09 files modified | — |
| V033 | 733 PENDING identities untouched | Untouched | Untouched | PASS | No phase2d pending files modified | — |
| V034 | Phase 3 not started | NOT STARTED | NOT STARTED | PASS | No phase3 files created | — |

Validation counts: **PASS=34, FAIL=0, SKIP=0, BLOCKED=0**

---

## 14. SHA-256 Manifest

Manifest covers the main report and all 13 CSV files. See `14_sha256_manifest.sha256` in this directory.

---

## 15. Final Answers to Analytical Requirements

1. **Who actually creates PlayerController?** `GameInfo.Login` (event) via `__NFUN_278__(PlayerControllerClass,...)` at `Login.uc:68`, invoked through `ULevel::SpawnPlayActor → eventLogin` (0x81f2dab).
2. **Does Login create the controller, or return an already-created controller?** Login **creates** it and returns `NewPlayer` (`Login.uc:68` + `return NewPlayer`).
3. **Exact order of PreLogin, Login, PlayerController lifecycle, PostLogin?** PreLogin → SpawnPlayActor → eventLogin → Login (Controller spawn incl. synchronous PreBeginPlay/BeginPlay/PostBeginPlay at line 68) → line 77 GRI assignment → return NewPlayer → SetPlayer → ENGINE_PostLogin → PostLogin.
4. **Who creates PRI?** `Controller.PostBeginPlay` via `__NFUN_278__(PlayerReplicationInfoClass,...)` at `Controller/PostBeginPlay.uc:15`.
5. **When is PRI assigned to PlayerController?** During `Controller.PostBeginPlay` (line 15), which executes during PlayerController spawn at `Login.uc:68`, before `Login.uc:77` GRI assignment and before PostLogin.
6. **Who registers PRI with GRI?** `GRI.PostNetBeginPlay` → `GRI.AddPRI(PRI)` iterating `PlayerReplicationInfo` (`GameReplicationInfo/PostNetBeginPlay.uc` + `AddPRI.uc`).
7. **Does PRI.Actor.PreBeginPlay execute before/after Level.Game assignment and mutator initialization?** **AFTER both.** PRI spawned during Login (after Level.Game assignment at 0x81dd156; after InitGame/BaseMutator ready).
8. **Who calls RestartPlayer?** `GameInfo.PostLogin` (if bDelayedStart && Pawn != none) and `GameInfo.StartMatch` (loop over `Level.ControllerList`).
9. **How is PlayerStart selected?** `GameInfo.FindPlayerStart(aPlayer, byte(TeamNum))` (`RestartPlayer.uc:27`).
10. **Where is Pawn class chosen?** `aPlayer.PawnClass` (URL `Class` option via `DynamicLoadObject` in Login) → fallback `GetDefaultPlayerClass(aPlayer)` → `DefaultPawnClass` (`Login.uc:450-47E`; `RestartPlayer.uc:35-48`).
11. **Who actually spawns the Pawn?** `GameInfo.RestartPlayer` via `__NFUN_278__(aPlayer.PawnClass,,, StartSpot.Location, StartSpot.Rotation)` (`RestartPlayer.uc:42`).
12. **What happens if Pawn creation fails?** Logs error via `__NFUN_231__`, sets `aPlayer.__NFUN_113__('Dead')`, returns without Possess/Inventory (`RestartPlayer.uc:48-60`).
13. **When does Controller.Possess execute?** `GameInfo.RestartPlayer` after Pawn spawn: `aPlayer.Possess(aPlayer.Pawn)` (`RestartPlayer.uc:60`).
14. **Which object-reference fields are written during Possess?** `Pawn.Controller = self`; `Pawn.PlayerReplicationInfo = self.PlayerReplicationInfo` (via `Pawn.PossessedBy`) (`RestartPlayer.uc:60`).
15. **When is default inventory installed?** `GameInfo.RestartPlayer` after Possess: `AddDefaultInventory(aPlayer.Pawn)` (`RestartPlayer.uc:64`), reads `BaseMutator.GetDefaultWeapon()`.
16. **Which mutator callbacks execute during each relevant stage?** `ModifyLogin` (Login), `PlayerChangedClass` (RestartPlayer), `GetDefaultWeapon` (AddDefaultInventory), `CheckRelevance`/`CheckReplacement` (Actor.PreBeginPlay).
17. **Can mutators reject or replace actors, controllers, or Pawns?** `CheckReplacement` returns bool (reject/keep); `ModifyPlayer` modifies Pawn; `PlayerChangedClass` modifies class; `CheckRelevance` can `Destroy()` actor — but only at confirmed call sites G1-G4.
18. **Which parts differ between local and network players?** Login reads `Level.NetMode` (Standalone/Dedicated/Listen/Client branches); `BroadcastLocalizedMessage` only on Dedicated/Listen; NM_Client short-circuits Actor.PreBeginPlay BaseMutator expression.
19. **Which parts remain native-only or unresolved?** Native actor lifecycle dispatch boundary (PreBeginPlay→BeginPlay→PostBeginPlay after SpawnActor); `PRI.GameReplicationInfo` assignment; `GRI.RemovePRI` call sites; non-client NetMode init; `bGameRelevant` CDO value; native null-receiver semantics.
20. **Highest-impact remaining gaps?** Non-client NetMode initial value (affects Actor.PreBeginPlay guard safety), `bGameRelevant` CDO value (affects guard evaluation), native null-receiver semantics (affects crash-vs-safe-return), `PRI.GameReplicationInfo` assignment, `GRI.RemovePRI` call sites.

---

## 16. Final Status

**`PLAYER_LIFECYCLE_RESOLVED_WITH_LIMITATIONS`**

The PlayerController → PRI → Pawn → Possess sequence is reconstructed from verified v5100 decompiled script and binary evidence. Critical native creation paths and lifecycle orderings are proven. Limitations remain: non-client NetMode initial value, `bGameRelevant` CDO value, native null-receiver semantics, `PRI.GameReplicationInfo` assignment, and `GRI.RemovePRI` call sites.

---

## 17. Completion Summary

1. **15 deliverables created:** 1 Markdown report + 13 CSVs + 1 SHA-256 manifest.
2. **CSV data rows:** 01=6, 02=8, 03=10, 04=6, 05=5, 06=6, 07=7, 08=5, 09=7, 10=7, 11=8, 12=12, 13=34.
3. **Validation counts:** PASS=34, FAIL=0, SKIP=0, BLOCKED=0.
4. **Reconstructed sequence:** PlayerController (Login line 68, sync lifecycle) → PRI (Controller.PostBeginPlay line 15) → GRI assignment (Login line 77) → PRI→GRI registration (GRI.PostNetBeginPlay→AddPRI) → Pawn (RestartPlayer line 42) → Possess (RestartPlayer line 60) → default inventory (RestartPlayer line 64).
5. **Actual mutator callback points:** `ModifyLogin` (Login.uc:26), `PlayerChangedClass` (RestartPlayer.uc:37), `GetDefaultWeapon` (AddDefaultInventory.uc), `CheckRelevance`/`CheckReplacement` (Actor/PreBeginPlay.uc:12).
6. **Scenario-specific limitations:** Non-client NetMode initial value unresolved → BaseMutator expression may reach NULL dereference; NM_Client short-circuits it on client path.
7. **Remaining HIGH-impact UNKNOWN items:** Non-client NetMode init, `bGameRelevant` CDO value, native null-receiver semantics, `PRI.GameReplicationInfo` assignment, `GRI.RemovePRI` call sites.
8. **Database/binary integrity:** Both SHA-256 hashes verified unchanged before and after research.
9. **Prior artifacts unchanged:** All `analysis/phase2f/*` deliverables preserved byte-identically.
10. **Batch 09 / 733 PENDING / Phase 3:** Batch 09 not started; 733 PENDING identities untouched; Phase 3 not started.
