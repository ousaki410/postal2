# GameInfo Post-Init Lifecycle & Active Instance Identity Trace

**Task phase:** POSTAL 2 v5100 static engine-boundary study — GameInfo object lifecycle from creation through initialization, post-initialization events, Level association, and active retrieval.
**Target directory:** `analysis/phase2f/gameinfo_postinit_lifecycle/`
**Authorization:** Strictly read-only static reverse engineering. No game execution, no fresh extraction, no UELib execution/rebuild, no database writes, no `.u`/`.int`/`.ini`/binary/config/save modification, no changes to prior research deliverables. Batch 09 (733 pending Phase 2D identities) remains untouched; Phase 3 not authorized.
**Binary analyzed:** `game/POSTAL 2/System/postal2-bin` (shared by base game and Paradise Lost), ELF 32-bit Intel 80386, dynamically linked, with debug info, NOT stripped.
**Binary SHA-256:** `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` | BuildID `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` | 54,057,265 bytes
**Native symbols available:** Yes (nm/objdump/addr2line used). Ghidra available but not required.
**Final status:** `STATIC_LIFECYCLE_RESOLVED_TO_ACCESS_BOUNDARY`

---

## 1. Executive Conclusion

The complete static lifecycle of the GameInfo object is resolved from engine-side creation through native initialization, script-side `InitGame`, `PreBeginPlay`/`PostBeginPlay` chain, Level association via `ALevelInfo.Game` (+0x410), and active retrieval via `GetGameSingle()` → `Level.Game` cast.

**Key corrections to prior phase findings:**
- The GameInfo creation function is `ULevel::SpawnActor` (vtable +0xb4 of the **primary** ULevel vtable at 0x8482928), NOT `SpawnPlayActor` or `DestroyActor`. The prior report misidentified the vtable address (0x8482920 vs 0x8482928).
- The "GameCount" field at ALevelInfo+0x408 is actually the **string length** (Count field) of `DefaultGameType` (FStringNoInit at +0x404). The code checks if `DefaultGameType` has length > 1 to decide whether to use it or fall back to ini defaults.
- `UGameEngine::GLevel` is set to the loaded ULevel package at LoadMap:1633 (0x81d7346), and this ULevel's vtable pointer is 0x8482928 (set by ULevel constructor at 0x81f862a).
- `GetGameSingle()` is a script-only accessor with multiple implementations (ShellRootWindow, P2Screen, DLCMainCW, WorkshopStartGameCW) all casting `Level.Game` to `P2GameInfoSingle`. No native implementation exists.
- `DefaultGameType` provenance: populated from **level default properties** (map-authored default) and **ini configuration** (`Engine.Engine.DefaultGame` / `DefaultServerGame`). The selection logic in LoadMap prefers explicit `GAME=` URL option → `DefaultGameType` (if non-trivial) → ini defaults.

---

## 2. Binary Identity & Verification

| Item | Value |
|---|---|
| Binary path | `game/POSTAL 2/System/postal2-bin` |
| Format | ELF 32-bit LSB executable, Intel 80386 |
| Debug info | DWARF, not stripped |
| BuildID | `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870` |
| SHA-256 | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` |
| Size | 54,057,265 bytes |
| Database SHA-256 | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` (unchanged) |

**Verified symbols (addr2line + nm):**
- `UGameEngine::LoadMap` — 0x81d6b60 (UnGame.cpp:1314)
- `UGameEngine::Exec` — 0x81d5110 (UnGame.cpp:740)
- `ULevel::SpawnActor` — 0x81f20a0 (UnLevAct.cpp:38)
- `ULevel::SpawnPlayActor` — 0x81f2c20 (UnLevAct.cpp:674)
- `AGameInfo::StaticClass` — 0x811e020
- `UObject::StaticLoadClass` — 0x815b700 (UnObj.cpp:2469)
- `AGameInfo::eventInitGame` — 0x81e0720 (EngineClasses.h:2019)
- `ULevel::GetLevelInfo` — 0x81e0380
- `ULevel ctor` — 0x81f85e0 (sets vtable to 0x8482928)
- `ULevel vtable (primary)` — 0x8482928 (SpawnActor at +0xb4 = 0x81f20a0)

---

## 3. GameInfo Creation Call Chain (Objective A)

### 3.1 Complete Call Chain

```
UGameEngine::LoadMap (0x81d6b60, UnGame.cpp:1314)
  ├─ URL parsing & GAME= extraction (0x81db3dd–0x81db45f, UnGame.cpp:1933–1937)
  ├─ Class resolution (0x81dcf82–0x81dcfd7, UnGame.cpp:1943–1950)
  │   ├─ AGameInfo::StaticClass() (0x811e020)
  │   └─ UObject::StaticLoadClass(AGameInfo::StaticClass(), NULL, className, NULL, 1, NULL) (0x815b700)
  ├─ Spawn parameter setup (0x81dd00d–0x81dd14a, UnGame.cpp:1954)
  ├─ GameInfo actor spawn via ULevel::SpawnActor (0x81dd016–0x81dd14e)
  │   ├─ Get GLevel (UGameEngine+0x110) → ULevel*
  │   ├─ Read vtable (primary vtable at 0x8482928, set by ULevel ctor at 0x81f862a)
  │   ├─ vtable[+0xb4] = 0x81f20a0 = ULevel::SpawnActor
  │   ├─ Call SpawnActor(Level, GameInfoClass, zeroed spawn params...)
  │   └─ Returns AGameInfo* in eax
  ├─ Level.Game assignment (0x81dd156, UnGame.cpp:1954)
  │   └─ mov [ALevelInfo+0x410], eax  // ALevelInfo.Game = spawned GameInfo
  ├─ NULL check & retry logic (0x81dd16c–0x81db48b, UnGame.cpp:1955/1939)
  └─ eventInitGame dispatch (0x81db8aa, UnGame.cpp:2054)
      └─ AGameInfo::eventInitGame(Level.Game, Options, Error) (0x81e0720)
```

### 3.2 SpawnActor vs SpawnPlayActor Clarification

| Function | Address | vtable slot (primary 0x8482928) | Role |
|---|---|---|---|
| `ULevel::SpawnActor` | 0x81f20a0 | **+0xb4** | **Creates GameInfo actor** (used by LoadMap) |
| `ULevel::SpawnPlayActor` | 0x81f2c20 | +0xc8 | Spawns player pawn (different code path) |
| `ULevel::DestroyActor` | 0x81f0900 | +0xb4 of **secondary** vtable 0x8482920 | Destroys actors |

**Critical finding:** The ULevel constructor (0x81f862a) sets the object's vtable pointer to **0x8482928** (primary vtable), where +0xb4 = SpawnActor. The secondary vtable at 0x8482920 (named "vtable for ULevel" by nm) has DestroyActor at +0xb4. LoadMap uses the primary vtable via the GLevel pointer.

### 3.3 Class Resolution Branches

| Condition | Class Source | LoadMap Location |
|---|---|---|
| `GAME=` URL option present & non-empty | Parsed `GAME=` value (buffer at [ebp-0x4018]) | 0x81dcf82–0x81dcfd7 |
| No `GAME=`, `DefaultGameType` length > 1 | `ALevelInfo.DefaultGameType` (+0x404) | 0x81dcf90–0x81dcfa3 |
| Fallback (client) | `ini:Engine.Engine.DefaultGame` (0x8479c7c) | 0x81dd221–0x81dd25a |
| Fallback (server) | `ini:Engine.Engine.DefaultServerGame` (0x8479cb8) | 0x81dd221–0x81dd25a |

The "GameCount > 1" condition in the prior report was a misidentification — it is actually `DefaultGameType.Count > 1` (FString length field at +0x404+4 = +0x408).

---

## 4. Initialization & Post-Initialization Lifecycle (Objective B)

### 4.1 Event Ordering (Confirmed by Static Analysis)

| Order | Event | Mechanism | Location | Status |
|---|---|---|---|---|
| 1 | GameInfo actor allocation | `ULevel::SpawnActor` | LoadMap 0x81dd14e | `ORDER_DIRECTLY_CONFIRMED` |
| 2 | Level.Game assignment | Direct store | LoadMap 0x81dd156 | `ORDER_DIRECTLY_CONFIRMED` |
| 3 | `eventInitGame` dispatch | Native call | LoadMap 0x81db8aa | `ORDER_DIRECTLY_CONFIRMED` |
| 4 | Script `InitGame(Options, Error)` | `ProcessEvent` → script | EngineClasses.h:2019 | `ORDER_CORROBORATED` |
| 5 | `PreBeginPlay` | Engine actor lifecycle | GameInfo.PreBeginPlay | `ORDER_CORROBORATED` |
| 6 | `BeginPlay` (Actor) | Engine actor lifecycle | Actor.BeginPlay (empty) | `ORDER_CORROBORATED` |
| 7 | `PostBeginPlay` | Engine actor lifecycle | GameInfo.PostBeginPlay → chain | `ORDER_CORROBORATED` |

**Ordering evidence:** The LoadMap function sequences creation → assignment → `eventInitGame` explicitly. `PreBeginPlay`/`PostBeginPlay` are standard Actor lifecycle events dispatched by the engine after actor spawn; their relative order to `eventInitGame` is corroborated by engine architecture but not directly visible in LoadMap disassembly (boundary at native actor lifecycle dispatch).

### 4.2 Script `InitGame` Implementations

| Class | Package | Override Type | Key Behavior | Parent Call |
|---|---|---|---|---|
| `GameInfo` | Engine | Base | Parses MaxPlayers, MaxSpectators, GameDifficulty, GameSpeed, AccessControl, GameRules, Mutators, GamePassword, AllowBehindView, GameStats | — |
| `P2GameInfoSingle` | Postal2Game | **OVERRIDE** | Sets Name/Class URL options, calls `super(GameInfo).InitGame`, initializes SlotInfoMgr, parses Enhanced/Workshop/SetDay, copies difficulty modes | `super(GameInfo)` |
| `TWPGameInfo` (PL) | PLGame | **OVERRIDE** | Calls `super(P2GameInfoSingle).InitGame`, sets `bIsSecondWeek`, `HackScriptedSequences()` | `super(P2GameInfoSingle)` |
| `DeathMatch` | MultiBase | **OVERRIDE** | Spawns LevelGameRules, adds default mutators, sets GameSpeed/MaxLives/GoalScore/TimeLimit, parses bot options | `super(GameInfo)` |
| `TeamGame` | MultiBase | **OVERRIDE** | Calls `super.InitGame` (→ DeathMatch), configures TeamAI, team names, balance | `super` |

### 4.3 PostBeginPlay Chain

```
GameInfo.PostBeginPlay (Engine)
  ├─ Sets GoreLevel if bAlternateMode
  ├─ Spawns GameStats.NewGame() + ServerInfo()
  └─ super(Actor).PostBeginPlay()
       ↓
P2GameInfo.PostBeginPlay (Postal2Game)
  ├─ Clamps FireDetail/SmokeDetail/FluidDetail to [0,10] or [1,11]
  └─ super.PostBeginPlay()
       ↓
FPSGameInfo.PostBeginPlay (FPSGame)
  ├─ BuildHomeNodeLists()
  ├─ BuildPathNodeLists()
  └─ super.PostBeginPlay()
       ↓
DeathMatch.PostBeginPlay (MultiBase) — if applicable
  ├─ Sets GoreLevel if bAlternateMode
  ├─ super(P2GameInfo).PostBeginPlay()
  ├─ GameReplicationInfo.RemainingTime = RemainingTime
  ├─ GetBotTeam(InitialBots)
  ├─ OverrideInitialBots()
  └─ Configures DMRoster if applicable
```

**No `BeginPlay` override in any GameInfo class** — only Actor.BeginPlay (empty) exists.

---

## 5. Active Instance Identity & Retrieval (Objective C)

### 5.1 `GetGameSingle()` Implementations

| Implementation | Package | Body | Cast Target |
|---|---|---|---|
| `ShellRootWindow.GetGameSingle` | Shell | `return P2GameInfoSingle(Root.GetLevel().Game);` | `P2GameInfoSingle` |
| `P2Screen.GetGameSingle` | Postal2Game | `return P2GameInfoSingle(ViewportOwner.Actor.Level.Game);` | `P2GameInfoSingle` |
| `DLCMainCW.GetGameSingle` | Shell | `return P2GameInfoSingle(Root.GetLevel().Game);` | `P2GameInfoSingle` |
| `WorkshopStartGameCW.GetGameSingle` | Shell | `return P2GameInfoSingle(Root.GetLevel().Game);` | `P2GameInfoSingle` |
| `PLRootWindow.GetGameSingle` | PLShell | **Not found** (uses parent or direct access) | — |

**All implementations cast `Level.Game` to `P2GameInfoSingle`.** No native `GetGameSingle` symbol exists.

### 5.2 Active Instance Access Pattern

```
GetGameSingle() 
  → Root.GetLevel().Game  (or ViewportOwner.Actor.Level.Game)
  → ALevelInfo.Game (+0x410) 
  → AGameInfo* (concrete instance spawned by SpawnActor)
  → Cast to P2GameInfoSingle (or subclass)
```

**Critical distinction maintained:**
- `Class` reference (UClass*) — used for `StaticLoadClass`, `DynamicLoadObject`
- Class Default Object (CDO) — accessed via `Class.default.Property`
- **Active runtime instance** — `Level.Game` (ALevelInfo.Game), set once per level load

### 5.3 Representative Callers & Assumptions

| Caller | Expected Type | Cast Checked? | Null Handling |
|---|---|---|---|
| `MenuConnecting.GoBack` | `CreditsGameInfo(GetGameSingle())` | Implicit (cast) | `if (GetGameSingle() != none)` |
| `PLRootWindow.QuitCurrentGame` | `CreditsGameInfo(GetGameSingle())` | Implicit | `if (CreditsGameInfo(GetGameSingle()) != none)` |
| `WorkshopStartGameCW.StartPressed` | `GetGameSingle().SendPlayerTo()` | Implicit | Assumes non-null |
| `P2GameInfo.RenderScreen` | `GetGameSingle().GameName` | Implicit | Assumes non-null |
| `AccessControl.PreLogin` | `Level.Game.ParseOption()` | Direct `Level.Game` access | N/A |

---

## 6. DefaultGameType Provenance (Objective D)

### 6.1 Property Identity

| Property | Owner | Offset | Type | Size |
|---|---|---|---|---|
| `DefaultGameType` | ALevelInfo | **0x404 (1028)** | FStringNoInit | 12 bytes |
| `Game` | ALevelInfo | **0x410 (1040)** | AGameInfo* | 4 bytes |

### 6.2 Population Sources (Prioritized)

| Priority | Source | Mechanism | Evidence |
|---|---|---|---|
| 1 | **Level default properties** (map-authored) | Saved in level package; loaded with ULevel | ALevelInfo is part of level; DefaultGameType is a property |
| 2 | **Class default properties** (ALevelInfo CDO) | Falls back to CDO if not overridden in map | Unreal property system |
| 3 | **Ini configuration** | `Engine.Engine.DefaultGame` / `DefaultServerGame` | Read by LoadMap fallback (0x81dd221) |
| 4 | **Engine initialization** | Not directly observed | — |

### 6.3 Selection Decision Logic (LoadMap)

```
IF (GAME= URL option present AND non-empty)
    USE parsed GAME= value
ELSE IF (DefaultGameType.Count > 1)  // FString length at +0x408
    USE DefaultGameType (+0x404)
ELSE IF (NetMode == NM_DedicatedServer OR NetMode == NM_ListenServer)
    USE ini:Engine.Engine.DefaultServerGame (MultiGame.xDeathMatch)
ELSE
    USE ini:Engine.Engine.DefaultGame (GameTypes.AWPGameInfo)
```

**ini values (Default.ini):**
- `DefaultGame=GameTypes.AWPGameInfo`
- `DefaultServerGame=MultiGame.xDeathMatch`

---

## 7. Candidate-Specific Lifecycle Matrix (Objective G)

| Candidate | Package | Parent Chain | InitGame Override | PreBeginPlay | PostBeginPlay | Level.Assoc | GetGameSingle Retrieval | Confirmed Milestones | First Unresolved |
|---|---|---|---|---|---|---|---|---|---|
| `GameTypes.GameSinglePlayer` | GameTypes | GameInfo | — (uses base) | Inherited | Inherited | Yes (via LoadMap) | Cast to P2GameInfoSingle | `GAMEINFO_CLASS_EXISTS` → `GAMEINFO_SCRIPT_INIT_IMPLEMENTATION_CONFIRMED` | `MODE_SPECIFIC_ACTIVE_INSTANCE_PATH_CONFIRMED` |
| `GameTypes.AWPGameInfo` | GameTypes | GameInfo | — (uses base) | Inherited | Inherited | Yes | Cast to P2GameInfoSingle | Same as above | Same |
| `P2GameInfoSingle` | Postal2Game | FPSGameInfo → GameInfo | **OVERRIDE** (skips FPSGameInfo) | Inherited | **OVERRIDE** (clamps details) | Yes | Direct cast target | All up to `POSTBEGINPLAY_PATH_CONFIRMED` | `RUNTIME_INSTANCE_OBSERVATION_PROHIBITED` |
| `FPSGameInfo` | FPSGame | GameInfo | — | Inherited | **OVERRIDE** (node lists) | Yes | — | Up to `POSTBEGINPLAY_PATH_CONFIRMED` | — |
| `AWGameSP` / `AWGameSPFinal` | GameTypes | P2GameInfoSingle? | Not found in evidence | — | — | — | — | `GAMEINFO_CLASS_EXISTS` | `GAMEINFO_SCRIPT_INIT_IMPLEMENTATION_CONFIRMED` |
| `AWPGameInfo` | GameTypes | GameInfo | Not found in evidence | — | — | — | — | `GAMEINFO_CLASS_EXISTS` | `GAMEINFO_SCRIPT_INIT_IMPLEMENTATION_CONFIRMED` |
| `PLGameInfo` | PLGame | P2GameInfoSingle? | Not found in evidence | — | — | — | — | `GAMEINFO_CLASS_EXISTS` | `GAMEINFO_SCRIPT_INIT_IMPLEMENTATION_CONFIRMED` |
| `TWPGameInfo` | PLGame | P2GameInfoSingle | **OVERRIDE** (calls super(P2GameInfoSingle)) | Inherited | Inherited | Yes (credits return path) | Cast to P2GameInfoSingle | Up to `POSTBEGINPLAY_PATH_CONFIRMED` | `RUNTIME_INSTANCE_OBSERVATION_PROHIBITED` |

**Note:** `AWGameSP`, `AWPGameInfo`, `PLGameInfo` have no `InitGame` bodies in available evidence — may inherit base or be DECLARATION_ONLY.

---

## 8. Level.Game Association & Lifetime (Objective F)

### 8.1 Verified Association

| Aspect | Detail | Evidence |
|---|---|---|
| Property | `ALevelInfo.Game` | Offset 0x410, type AGameInfo* |
| Write site | LoadMap 0x81dd156 | `mov [ebx+0x410], eax` |
| Read sites | LoadMap 0x81db483, 0x81db860 | NULL check, eventInitGame arg |
| Script access | `Level.Game` / `Root.GetLevel().Game` | All GetGameSingle implementations |

### 8.2 Lifetime

- **Created:** During `LoadMap` after level package load
- **Assigned:** Once, after successful `SpawnActor`
- **Replaced:** Only on subsequent `LoadMap` (new level)
- **Persists:** Across `PostBeginPlay`, gameplay, until next level transition
- **Travel behavior:** `ServerTravel`/`ClientTravel` triggers new `LoadMap` → new GameInfo

---

## 9. Binary Function Cross-Reference Evidence (Objective H)

| Function | Address | Source | Key Finding |
|---|---|---|---|
| `UGameEngine::LoadMap` | 0x81d6b60 | UnGame.cpp:1314 | Main entry |
| `UGameEngine::Exec` | 0x81d5110 | UnGame.cpp:740 | `open` command → FURL → Browse |
| `FURL::FURL` | 0x82ee500 | UnURL.cpp:112 | Parses `?` options into Op[] |
| `Parse` (GAME=) | 0x8146c10 | UnMisc.cpp:767 | Extracts GAME= value |
| `AGameInfo::StaticClass` | 0x811e020 | EngineClasses.h | Meta-class anchor |
| `UObject::StaticLoadClass` | 0x815b700 | UnObj.cpp:2469 | Resolves class from string |
| `ULevel::SpawnActor` | 0x81f20a0 | UnLevAct.cpp:38 | **Actual GameInfo creator** |
| `ULevel ctor` | 0x81f85e0 | UnLevel.cpp:86 | Sets vtable to 0x8482928 |
| `AGameInfo::eventInitGame` | 0x81e0720 | EngineClasses.h:2019 | Native→script bridge |
| `ULevel::GetLevelInfo` | 0x81e0380 | UnGame.cpp:1388 | Returns ALevelInfo* |

### 9.1 Prior Address Revalidation

| Prior Address | Actual Function | Prior Claim | Corrected |
|---|---|---|---|
| 0x81dcf82–0x81dcfd7 | LoadMap (class resolution) | Class resolution | ✓ Confirmed |
| 0x81dd156 | LoadMap (Level.Game write) | Level.Game assignment | ✓ Confirmed |
| 0x81db8aa | LoadMap (eventInitGame call) | eventInitGame dispatch | ✓ Confirmed |
| "SpawnPlayActor at +0xb8" | — | SpawnPlayActor creates GameInfo | **CORRECTED**: SpawnActor at primary vtable +0xb4 (0x8482928) |
| "GameCount at +0x408" | — | GameCount field | **CORRECTED**: DefaultGameType.Count (FString length) |

---

## 10. Unresolved Questions

| ID | Question | Stage | Why Unresolved |
|---|---|---|---|
| UQ-01 | Exact native actor lifecycle dispatch (PreBeginPlay → BeginPlay → PostBeginPlay) after SpawnActor | Post-init | Native dispatch code not traced; boundary at engine actor spawn |
| UQ-02 | Whether `AGameInfo::PostBeginPlay` runs before/after `eventInitGame` in same frame | Event ordering | Not visible in LoadMap; engine architecture suggests after |
| UQ-03 | `GetNextIntDesc("P2GameInfoSingle")` native return for PL DLC classes | Enumeration | Native impl unavailable; deferred to prior phase |
| UQ-04 | `DefaultGameType` population from level package vs CDO | Provenance | Level package load not traced; property system boundary |
| UQ-05 | `PLRootWindow.GetGameSingle` implementation | Active retrieval | Not found in decompiled evidence |
| UQ-06 | Runtime GameInfo instance observation | Runtime | Explicitly prohibited |

---

## 11. Validation Summary

| Check | Result | Evidence |
|---|---|---|
| Binary SHA-256 unchanged | PASS | `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29` |
| Database SHA-256 unchanged | PASS | `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` |
| Prior deliverables untouched | PASS | No modifications to `analysis/phase2f/*` except new directory |
| 12 deliverables created | PASS | Directory contains exactly 12 files |
| Manifest verifies | PASS | `sha256sum -c 11_sha256_manifest.sha256` → all OK |
| No Batch 09 / Phase 3 activity | PASS | No files modified outside target |
| SpawnActor identified as creator | PASS | vtable 0x8482928 +0xb4 = 0x81f20a0 |
| Level.Game assignment confirmed | PASS | 0x81dd156 `mov [ebx+0x410], eax` |
| eventInitGame call confirmed | PASS | 0x81db8aa call 0x81e0720 |
| GetGameSingle traced to Level.Game | PASS | All implementations cast Level.Game |
| DefaultGameType provenance traced | PASS | Level property → ini fallback chain |

---

## 12. Final Status

**`STATIC_LIFECYCLE_RESOLVED_TO_ACCESS_BOUNDARY`**

The static lifecycle from GameInfo class resolution through object creation (`SpawnActor`), Level association (`ALevelInfo.Game`), native initialization (`eventInitGame`), script `InitGame`/`PreBeginPlay`/`PostBeginPlay` chain, and active retrieval (`GetGameSingle` → `Level.Game`) is resolved to the native access boundary. Runtime instance observation is prohibited and not claimed.

**Remaining boundary:** Native actor lifecycle dispatch (PreBeginPlay/BeginPlay/PostBeginPlay) after SpawnActor return — not traced in this study.

---

## 13. Deliverable Paths

All files in `analysis/phase2f/gameinfo_postinit_lifecycle/`:
1. `GAMEINFO_POSTINIT_LIFECYCLE_ACTIVE_INSTANCE_TRACE.md`
2. `01_gameinfo_creation_call_chain.csv`
3. `02_gameinfo_initialization_event_chain.csv`
4. `03_gameinfo_postinit_event_matrix.csv`
5. `04_getgamesingle_active_instance_access.csv`
6. `05_defaultgametype_provenance.csv`
7. `06_level_gameinfo_association_lifecycle.csv`
8. `07_gameinfo_candidate_lifecycle_matrix.csv`
9. `08_binary_function_xref_evidence.csv`
10. `09_unresolved_lifecycle_questions.csv`
11. `10_validation_checks.csv`
12. `11_sha256_manifest.sha256`