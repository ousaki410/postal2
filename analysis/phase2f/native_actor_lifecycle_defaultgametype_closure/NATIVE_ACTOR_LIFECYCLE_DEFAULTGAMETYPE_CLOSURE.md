# NATIVE ACTOR LIFECYCLE DISPATCH & DEFAULTGAMETYPE PROVENANCE CLOSURE

POSTAL 2 v5100 — Native Engine Lifecycle and Game Type Provenance Study

## Executive Conclusion

This read-only static reverse-engineering study revalidates the GameInfo creation chain and resolves the native Actor lifecycle dispatch for POSTAL 2 v5100, together with the provenance and selection precedence of `ALevelInfo.DefaultGameType`.

Final status: `STATIC_ACTOR_LIFECYCLE_AND_DEFAULTTYPE_RESOLVED_WITH_LIMITATIONS`.

Key findings:

1. **`ULevel::SpawnActor` (0x81f20a0) dispatches PreBeginPlay, BeginPlay, and PostBeginPlay synchronously**, inside the per-actor spawn path, BEFORE `Level.Game` is assigned and BEFORE `eventInitGame`. The GameInfo Actor follows the identical per-actor spawn path as ordinary actors — no special GameInfo-only lifecycle path exists.

2. **A separate Level-wide startup loop (0x81dc34f)** dispatches PreBeginPlay/BeginPlay/PostBeginPlay/BroadcastLocalized/SetInitialState across Level actors only when `Level.Game == NULL` (i.e., GameInfo creation failed or was skipped on a non-server path), gated by the per-actor `bScriptInitialized` flag (`[actor+0x242] & 1`).

3. **GameInfo ordering (directly confirmed):** `ULevel::SpawnActor` → per-actor PreBeginPlay/BeginPlay/PostBeginPlay/SetInitialState → `Level.Game = eax` (0x81dd156) → `eventInitGame` (0x81db8aa) → script `InitGame`. GameInfo lifecycle events therefore precede `Level.Game` assignment and `InitGame`.

4. **`DefaultGameType` is an FString (`FStringNoInit`) at `ALevelInfo +0x404`**, `Count` at `+0x408`, `ALevelInfo.Game` at `+0x410`. `+0x408` is the FString `Count` member, NOT a separate `GameCount` property. Engine.u declares `var() string DefaultGameType;` with NO `defaultproperties` block for `LevelInfo` — no CDO default value is specified in source.

5. **Map evidence:** 109 uncompressed `.fuk` packages (version 118/002); ZERO contain ASCII `DefaultGameType`; ZERO contain Unicode GameInfo-class strings. No map-authored `DefaultGameType` value can be established. `Entry.fuk` contains `LevelInfo` twice but no `GameInfo`/`DefaultGame`/`DefaultGameType`.

6. **No native write site to `DefaultGameType` (+0x404) was found** in `LoadMap`/`SpawnActor`/constructor code. The property is populated by package/level serialization (deserialization of map data) or remains at its default (empty). `property_defaults` table is empty (0 rows). CDO default value not directly observable from available evidence.

7. **GameInfo class selection precedence (actual branches, `UGameEngine::LoadMap`, ~0x81dcf82–0x81dd25a):**
   - `GAME=` URL option present → `StaticLoadClass(..., [ebp-0x48d0], ...)` (parsed GAME value).
   - `GAME=` absent, `DefaultGameType.Count > 1` → `StaticLoadClass(..., [LevelInfo+0x404], ...)`.
   - `DefaultGameType.Count <= 1`, map/URL name == `"Entry"` (tail-merged inside `"FailedEntry"` at 0x847a5f8) → base `AGameInfo::StaticClass()`.
   - Else client (`[UGameEngine+0x30] != 0`, i.e. `GEngine->Client`) → `"ini:Engine.Engine.DefaultGame"`.
   - Else server → `"ini:Engine.Engine.DefaultServerGame"`.
   - `ini:` prefix resolved via `UObject::ResolveName` (0x8159c00) reading `[Engine.Engine]` `DefaultGame`/`DefaultServerGame` from `Default.ini`/`DefUser.ini`.
   - `Default.ini`: `DefaultGame=GameTypes.AWPGameInfo`, `DefaultServerGame=MultiGame.xDeathMatch`. Paradise Lost `Default.ini`: `DefaultGame=PLGame.PLGameInfo`.

8. **Client/server differ:** client reads `DefaultGame`, server reads `DefaultServerGame`. Invalid/missing class → `StaticLoadClass` returns NULL → `appFailAssert` (0x81dd191) then retry at 0x81db491.

9. **GameInfo lifecycle overrides catalogued:** `GameInfo` (InitGame, PostBeginPlay), `P2GameInfo` (PostBeginPlay → FPSGameInfo), `FPSGameInfo` (PostBeginPlay), `DeathMatch` (InitGame, PostBeginPlay → P2GameInfo), `TeamGame` (InitGame, PostBeginPlay → DeathMatch), `P2GameInfoSingle` (InitGame → GameInfo), `TWPGameInfo` (InitGame → P2GameInfoSingle per decompiled body; parent AWPGameInfo per DB). No GameInfo class has a `BeginPlay` override (confirmed: `Actor.BeginPlay` is the empty inherited stub).

10. **`0x8637298` = FName "BroadcastLocalized"** (initialized in `UEngine::Init` from string at 0x8473a84), dispatched in the Level-wide loop between PostBeginPlay and SetInitialState.

## Scope and Methodology

Strictly read-only static reverse engineering. No game execution, no fresh extraction, no UELib, no database writes, no modification of `.u`/`.int`/`.ini`/binary files or prior research deliverables. Scratch confined to `/tmp/opencode/native_actor_defaultgametype/` (removed on completion). Binary inspection only on existing files after identity verification using installed tools (`file`, `readelf`, `nm`, `objdump`, `strings`, `gdb`).

Evidence grades used: `V5100_DIRECT`, `ENGINE_SOURCE_DIRECT`, `BINARY_STATIC_DIRECT`, `V5100_CORROBORATED`, `HISTORICAL_CORROBORATION`, `STATIC_INFERENCE`, `UNRESOLVED`.

Ordering statuses: `ORDER_DIRECTLY_CONFIRMED`, `ORDER_CORROBORATED`, `ORDER_INFERRED`, `ORDER_UNRESOLVED`.

Provenance statuses (§6.5): `MAP_AUTHORED_VALUE_CONFIRMED`, `LEVEL_OBJECT_VALUE_CONFIRMED`, `CDO_DEFAULT_VALUE_CONFIRMED`, `INI_DEFAULT_VALUE_CONFIRMED`, `ENGINE_INITIALIZATION_ASSIGNMENT_CONFIRMED`, `OTHER_ASSIGNMENT_SOURCE_CONFIRMED`, `PROVENANCE_CORROBORATED`, `PROVENANCE_UNRESOLVED`.

## Binary Identity

- Path: `game/POSTAL 2/System/postal2-bin`
- Format: ELF 32-bit i386, not stripped, with debug information
- SHA-256 (before): `324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`
- BuildID: `ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`
- File size: 54,057,265 bytes
- Verified unchanged after analysis.

## Revalidated Prior GameInfo Creation Evidence

| Address | Symbol | Containing Function | Source | Line | Role |
|---|---|---|---|---|---|
| 0x81d6b60 | UGameEngine::LoadMap | UGameEngine::LoadMap | UnGame.cpp | LoadMap entry | Level load / GameInfo creation entry |
| 0x81dcf82 | — | UGameEngine::LoadMap | UnGame.cpp | 1943 | GAME= presence test ([ebp-0x4018]) |
| 0x81dd14e | call eax | UGameEngine::LoadMap | UnGame.cpp | 1954 | StaticLoadClass call |
| 0x81dd156 | mov [ebx+0x410],eax | UGameEngine::LoadMap | UnGame.cpp | 1950 (discriminator 3) | Level.Game = spawned GameInfo |
| 0x81dd174 | — | UGameEngine::LoadMap | UnGame.cpp | 1955 | NULL-spawn retry / appFailAssert path |
| 0x81dd191 | call appFailAssert | UGameEngine::LoadMap | UnGame.cpp | — | NULL class assertion failure |
| 0x81db8aa | call eventInitGame | UGameEngine::LoadMap | UnGame.cpp | 2054 | AGameInfo::eventInitGame |
| 0x81db85a | — | UGameEngine::LoadMap | UnGame.cpp | 2083 | ecx=Level.Game; or [LevelInfo+0x36c],0x84 |
| 0x81f20a0 | ULevel::SpawnActor | ULevel::SpawnActor | UnLevAct.cpp | 166–181 | GameInfo spawn + lifecycle dispatch |
| 0x8482928 | ULevel vtable (primary) | — | — | — | +0xb4 = SpawnActor (0x81f20a0) |

`0x81dd156`, `0x81db8aa`, `0x81dcf82`, `0x81f20a0` all lie on the SAME execution path: LoadMap → class selection → SpawnActor → Level.Game assignment → eventInitGame. They are not separate paths.

Actual `SpawnActor` vtable slot: primary vtable `0x8482928`, slot `+0xb4` (function pointer `0x81f20a0`). Object vptr = `vtable_symbol + 8`. This corrects the prior study's `+0xb8`/`+0xc8` slot guesses.

## Actual ULevel::SpawnActor Lifecycle Role

`ULevel::SpawnActor` (0x81f20a0, UnLevAct.cpp:166–181) performs, synchronously, for the spawned actor:

1. `call [vptr+0x48]` = `AActor::InitExecution` (0x8272730) at 0x81f261f
2. `call [vptr+0x8c]` = `AActor::Spawned` (0x817b9f0) at 0x81f2627
3. `ProcessEvent(PreBeginPlay)` — FName global 0x86372fc → "PreBeginPlay" at 0x81f2632
4. `ProcessEvent(BeginPlay)` — FName global 0x8637300 → "BeginPlay" at 0x81f2673
5. `call [vptr+0x108]` = `AActor::SetZone` (0x81f1490) at 0x81f26cb
6. `AActor::UpdateRenderData` (0x81a1db0) at 0x81f26d4
7. `ProcessEvent(PostBeginPlay)` — FName global 0x86372f8 → "PostBeginPlay" at 0x81f27ad
8. `call [vptr+0x110]` = native `AActor::PostBeginPlay` (0x81eb140) at 0x81f27ee
9. `ProcessEvent(SetInitialState)` — FName global 0x86372d8 → "SetInitialState" at 0x81f27f9

Guards: `bDeleteMe` = `test BYTE PTR [esi+0x28],0x10`; `bScriptInitialized` = `test BYTE PTR [esi+0x242],0x1`.

FName globals initialized in `UEngine::Init` (0x81c4c60 region): 0x8473204="PreBeginPlay", 0x847320a="BeginPlay", 0x847321e="PostBeginPlay", 0x84739bc="SetInitialState".

`Actor.SetInitialState` sets `bScriptInitialized = true`, so GameInfo is script-initialized before later Level-wide loops (which skip actors with `[+0x242] & 1`).

**SpawnActor dispatches PreBeginPlay, BeginPlay, and PostBeginPlay.** GameInfo follows the same path as ordinary actors. No GameInfo-specific deviation.

## Native Actor Lifecycle Dispatch Paths

| Event | Native dispatcher | Address | Path type |
|---|---|---|---|
| PreBeginPlay | ULevel::SpawnActor (ProcessEvent) | 0x81f2632 | Per-actor spawn |
| BeginPlay | ULevel::SpawnActor (ProcessEvent) | 0x81f2673 | Per-actor spawn |
| PostBeginPlay | ULevel::SpawnActor (ProcessEvent) + native AActor::PostBeginPlay stub | 0x81f27ad / 0x81eb140 | Per-actor spawn |
| SetInitialState | ULevel::SpawnActor (ProcessEvent) | 0x81f27f9 | Per-actor spawn |
| BroadcastLocalized | Level-wide startup loop | 0x81dc5d5 | Level-wide (Game==NULL path) |
| PreBeginPlay/BeginPlay/PostBeginPlay/SetInitialState | Level-wide startup loop | 0x81dc37d/0x81dc3e4/0x81dc530/0x81dc63c | Level-wide (Game==NULL path) |

Per-actor sequence (SpawnActor): `InitExecution → Spawned → PreBeginPlay → BeginPlay → SetZone → UpdateRenderData → PostBeginPlay → SetInitialState`.

Level-wide loop (0x81dc34f): `PreBeginPlay → BeginPlay → PostBeginPlay → BroadcastLocalized → SetInitialState` for actors with `bScriptInitialized == false`, then clears `[LevelInfo+0x36c] & 0x7f`. Runs only when `Level.Game == NULL`.

Server path (0x81dcd25): checks `[LevelInfo+0x3dc]`, `[GameInfo+0x34c]` bit 0, actor `[+0x29]` bit 0x10; no lifecycle ProcessEvent calls; jumps to 0x81dc34f or 0x81dc35b.

Pre-GameInfo loop (0x81db79e/0x81db7a2): iterates actors calling `[vptr+0x48]` (InitExecution, 0x81db846); no lifecycle event names.

## Individual Actor versus Level-wide Initialization

- **Per-actor spawn lifecycle** (SpawnActor): every actor spawned via SpawnActor, including GameInfo, receives PreBeginPlay/BeginPlay/PostBeginPlay/SetInitialState synchronously at spawn time.
- **Level-wide startup** (0x81dc34f): a separate pass over all Level actors, reached only when `Level.Game == NULL` (non-server with no GameInfo, or server fallback). Dispatches lifecycle events to actors not yet script-initialized.
- The GameInfo object follows the per-actor spawn path; its lifecycle events occur at spawn (inside SpawnActor), before `Level.Game` assignment and before `eventInitGame`/`InitGame`.

## GameInfo-Specific InitGame and Post-init Lifecycle

Ordering (directly confirmed via control flow):

1. `ULevel::SpawnActor` spawns GameInfo Actor; dispatches PreBeginPlay/BeginPlay/PostBeginPlay/SetInitialState.
2. `Level.Game = eax` assigned (0x81dd156).
3. `eventInitGame` called (0x81db8aa), which invokes script `InitGame`.
4. Script `InitGame` runs (mode-specific setup).

GameInfo-specific override inventory (v5100 decompiled bodies):

| Class | Package | InitGame | PreBeginPlay | BeginPlay | PostBeginPlay |
|---|---|---|---|---|---|
| GameInfo | Engine | override | override | none (Actor stub) | override |
| FPSGameInfo | FPSGame | inherited | inherited | none | override |
| P2GameInfo | Postal2Game | inherited | inherited | none | override (→ FPSGameInfo) |
| P2GameInfoSingle | Postal2Game | override (→ GameInfo) | inherited | none | inherited |
| GameSinglePlayer | Postal2Game | inherited | inherited | none | inherited |
| AWGameSP | Postal2Game | inherited | inherited | none | inherited |
| AWGameSPFinal | Postal2Game | inherited | inherited | none | inherited |
| AWPGameInfo | Postal2Game | inherited | inherited | none | inherited |
| TWPGameInfo | PLGame | override (→ P2GameInfoSingle per body) | inherited | none | inherited |
| PLBaseGameInfo | PLGame | none | inherited | none | inherited |
| PLGameInfo | PLGame | none | inherited | none | inherited |
| CreditsGameInfo | PLGame | none | inherited | none | inherited |
| MPGameInfo | MultiBase | none | inherited | none | inherited |
| DeathMatch | MultiBase | override (→ GameInfo) | inherited | none | override (→ P2GameInfo) |
| TeamGame | MultiBase | override (→ DeathMatch) | inherited | none | override (→ DeathMatch) |
| xDeathMatch | MultiGame | none (ref src) | inherited | none | inherited |
| xTeamGame | MultiGame | none (ref src) | inherited | none | inherited |
| EmptyGameInfo | Postal2Game | none | inherited | none | inherited |
| CreditsGameInfoP2 | Postal2Game | none | inherited | none | inherited |

No GameInfo class provides its own `BeginPlay` override. `AActor::eventBeginPlay` / native `AActor::BeginPlay` is the empty inherited stub.

`eventInitGame` requires `Level.Game` to already be assigned (it is called on `Level.Game`). GameInfo PreBeginPlay/BeginPlay/PostBeginPlay occur before `Level.Game` assignment.

## Event Ordering and Confidence

| Relationship | Ordering Status | Evidence |
|---|---|---|
| SpawnActor → PreBeginPlay | ORDER_DIRECTLY_CONFIRMED | 0x81f2632 ProcessEvent(PreBeginPlay) |
| SpawnActor → BeginPlay | ORDER_DIRECTLY_CONFIRMED | 0x81f2673 ProcessEvent(BeginPlay) |
| SpawnActor → PostBeginPlay | ORDER_DIRECTLY_CONFIRMED | 0x81f27ad ProcessEvent(PostBeginPlay) |
| SpawnActor → Level.Game assignment | ORDER_DIRECTLY_CONFIRMED | 0x81dd156 after call eax (SpawnActor returns) |
| Level.Game assignment → eventInitGame | ORDER_DIRECTLY_CONFIRMED | 0x81db8aa after 0x81dd156 |
| eventInitGame → script InitGame | ORDER_DIRECTLY_CONFIRMED | eventInitGame dispatches InitGame |
| GameInfo lifecycle → InitGame | ORDER_DIRECTLY_CONFIRMED | lifecycle in SpawnActor (0x81f2xxx) before 0x81dd156/0x81db8aa |
| GameInfo lifecycle → Level.Game assignment | ORDER_DIRECTLY_CONFIRMED | 0x81f2xxx < 0x81dd156 in same path |

Partial order preserved; no claim of a complete total order beyond demonstrated control flow.

## DefaultGameType Property Layout

| Field | Offset | Size | Meaning |
|---|---|---|---|
| `ALevelInfo.DefaultGameType` (FStringNoInit) | +0x404 | 12 bytes | FString (data pointer + count + max, or equivalent UE2 FString layout) |
| `FString.Count` | +0x408 | 4 bytes | String length (number of characters) |
| `ALevelInfo.Game` | +0x410 | 4 bytes | `AGameInfo *Game` pointer |

`+0x408` is the `Count` member of `DefaultGameType`, NOT a separate `GameCount` property. `ALevelInfo.Game` at +0x410 confirmed via `mov [ebx+0x410],eax` at 0x81dd156.

`sizeof(ALevelInfo) = 0x440`; `sizeof(AGameInfo) = 0x3c4`; `ALevelInfo` bBegunPlay/bStartup/bLevelChange bitfield at +0x36c (bits 0x04/0x80).

`UObject+0x18` = Outer, `+0x20` = FName Name; `UGameEngine+0x110` = `ULevel *GLevel`. The `"Entry"` comparison at 0x81dd1d4 is `GLevel->Outer->Name` (map package name) against tail-merged `"Entry"` inside `"FailedEntry"` (0x847a5f8).

## Property Value Provenance

| Source | Status | Evidence |
|---|---|---|
| Map-authored `DefaultGameType` | PROVENANCE_UNRESOLVED (absence evidence only) | 109 `.fuk` maps: zero ASCII `DefaultGameType`; zero Unicode GameInfo-class strings. `Entry.fuk`: `LevelInfo` x2, no `DefaultGameType`. |
| CDO default value | PROVENANCE_UNRESOLVED | Engine.u `LevelInfo` has NO `defaultproperties` block; `var() string DefaultGameType;` empty default; `property_defaults` DB table = 0 rows. CDO binary not directly parsed. |
| `Default.ini` `Engine.Engine.DefaultGame` | INI_DEFAULT_VALUE_CONFIRMED | `game/POSTAL 2/System/Default.ini` lines 34–35: `DefaultGame=GameTypes.AWPGameInfo`; `DefaultServerGame=MultiGame.xDeathMatch`. PL: `DefaultGame=PLGame.PLGameInfo`. |
| `DefUser.ini` `Engine.Engine.DefaultGame` | PROVENANCE_CORROBORATED | Config cache initialized; filenames `Default.ini`/`DefUser.ini` at 0x40c3d0/0x40c3fc. No `System.ini` exists. |
| Native write to +0x404 | Not found | No native write to DefaultGameType offset in LoadMap/SpawnActor/constructor. |
| Script assignment | Not found | Zero `.uc` assignments to `DefaultGameType` in available evidence. |

No native write site to `DefaultGameType` (+0x404) was discovered. The value is populated by package deserialization (map/level object loading) or remains empty/default. Since no map serializes it, the effective runtime value is empty (Count <= 1), triggering the `GAME=`/ini fallback path — consistent with the engine comment: "either the DefaultGameType if specified in the LevelInfo, or the DefaultGame entry ... unless network game ... DefaultServerGame".

## Map/Default-Property Evidence

Searched all 109 `.fuk` maps (uncompressed UE2 packages, version 118/002):
- ASCII `DefaultGameType`: 0 files, 0 occurrences
- Unicode `GameTypes.`/`P2GameInfo`/`P2GameInfoSingle`/`GameSinglePlayer`/`AWPGameInfo`/`TWPGameInfo`/`PLGameInfo`/`FPSGameInfo`/`GameInfo`/`DefaultGame`/`game=`: 0 files, 0 occurrences
- `Entry.fuk` (192,727 bytes): `LevelInfo` x2 (ASCII), no `GameInfo`, no `DefaultGame`, no `DefaultGameType`, no `P2GameInfoSingle`

Conclusion: no map-authored `DefaultGameType` values are present in existing map metadata. The DB contains only 50 `.u` packages, no maps; `property_defaults` is empty (0 rows). This supports CDO/ini fallback but does not prove per-map property absence at serialization level.

## CDO Evidence

- `LevelInfo` class (Engine, class_id 1277): `var() string DefaultGameType;` at Engine.u line 43460; property_id 15366, type `string`, declaration `var string DefaultGameType;`.
- NO `defaultproperties` block for `LevelInfo` in Engine.u (lines 43354–43553 contain no `defaultproperties`).
- No CDO default value specified in source. CDO serialized default not directly observed (binary CDO parsing not performed / limited).
- `GameInfo` class (Engine): `var() string DefaultGameType;` comment at lines 46123–46127 documents selection semantics (DefaultGameType → DefaultGame → DefaultServerGame for network).

## INI Configuration Evidence

- `game/POSTAL 2/System/Default.ini`, `[Engine.Engine]` at line 21:
  - Line 34: `DefaultGame=GameTypes.AWPGameInfo`
  - Line 35: `DefaultServerGame=MultiGame.xDeathMatch`
- Paradise Lost `game/POSTAL 2/System/Default.ini`: `DefaultGame=PLGame.PLGameInfo`.
- `UObject::ResolveName` (0x8159c00) handles `ini:`/`usr:` prefixes (strings at 0x41ae6e/`0x41ae78`), calls `appStrnicmp`, `appStrstr`, `CreatePackage`, config-cache `GetString` with section `Engine.Engine`, key `DefaultGame`.
- `FConfigCacheIni::GetString` at 0x8125a30, vtable `0x84569a0`.
- Config filenames `Default.ini` (0x40c3d0) / `DefUser.ini` (0x40c3fc).
- `UGameEngine::Init` reads `Default.ini`/`DefUser.ini` and initializes config cache; no `System.ini`.

Exact `ini:` section/key split and config-file precedence within `ResolveName` (0x8159da0–0x8159ec5) partially annotated: branch checks `appStrstr(name, L".")` at 0x8462cda; precise section/key split not fully annotated. Marked as limitation.

## Client/Server Selection Behavior

- Client (`[UGameEngine+0x30] != 0`, i.e. `GEngine->Client` non-NULL): `"ini:Engine.Engine.DefaultGame"`.
- Server (`[UGameEngine+0x30] == 0`): `"ini:Engine.Engine.DefaultServerGame"`.
- `GAME=` URL option takes precedence over both.
- `DefaultGameType.Count > 1` takes precedence over ini (but is empty in practice since no map sets it).
- `"Entry"` map-name special case → base `AGameInfo::StaticClass()`.

## Exact GAME / DefaultGameType / INI Decision Tree

```
UGameEngine::LoadMap class selection (~0x81dcf82–0x81dd25a):
│
├─ GAME= URL option present? (jne 0x81dd221)
│  └─ YES → StaticLoadClass(..., parsed GAME string [ebp-0x48d0], ...)
│
├─ GAME= absent:
│  ├─ DefaultGameType.Count > 1? ([LevelInfo+0x408])
│  │  └─ YES → StaticLoadClass(..., [LevelInfo+0x404], ...)  [DefaultGameType FString]
│  │
│  ├─ DefaultGameType.Count <= 1:
│  │  ├─ GLevel->Outer->Name == "Entry"? (tail-merged "FailedEntry" @0x847a5f8)
│  │  │  └─ YES → AGameInfo::StaticClass()   [base GameInfo]
│  │  │
│  │  └─ NO → client/server ini fallback:
│  │     ├─ [UGameEngine+0x30] != 0 (client)?
│  │     │  └─ YES → "ini:Engine.Engine.DefaultGame"   (0x8479c7c)
│  │     │  └─ NO  (server) → "ini:Engine.Engine.DefaultServerGame" (0x8479cb8)
│  │     └─ ResolveName → config [Engine.Engine] DefaultGame / DefaultServerGame
│  │        from Default.ini / DefUser.ini
│  │
│  └─ StaticLoadClass returns NULL → appFailAssert (0x81dd191) → retry at 0x81db491
```

`ini:`/`usr:` prefix strings at 0x41ae6e/0x41ae78; full-text grep confirms the two `ini:` strings referenced only at 0x81dd205/0x81dd20f; `"Entry"` referenced at 0x81d434c, 0x81d4932, 0x81dafe3, 0x81dd1d7.

## GameInfo Active-Object Access

- `Level.Game` (`ALevelInfo +0x410`) holds the active GameInfo Actor after assignment at 0x81dd156.
- `GetGameSingle()` accessor (prior study) returns `Level.Game`; distinct from Class reference / CDO / `X.default`.
- Code distinguishes `Level.Game` from `Class'X'` / `X.default`.
- GameInfo methods access state initialized by `InitGame`/`PostBeginPlay` after `Level.Game` assignment.
- Lifecycle events lead to a usable active `Level.Game` object: spawn → lifecycle → `Level.Game` assignment → `eventInitGame`/`InitGame` → active GameInfo.

## Candidate-Specific Lifecycle Matrix

See `09_candidate_gameinfo_lifecycle_matrix.csv`. All 20 candidate classes catalogued with package, parent chain, override statuses, and assignment-path relevance. `xDeathMatch`/`xTeamGame` v5100 bodies unavailable (reference source only); `TWPGameInfo` parent confirmed as AWPGameInfo (PLGame).

## Remaining Native Engine Boundaries

1. Exact `ini:` section/key split and config-file precedence within `UObject::ResolveName` (0x8159da0–0x8159ec5) — partially annotated, precise branch not fully resolved.
2. `DefaultGameType` CDO serialized default value — not directly observed; no `defaultproperties` block in Engine.u; `property_defaults` empty.
3. Map-authored `DefaultGameType` values — absent from all 109 maps but cannot be proven absent at serialization level without package/property parsing tooling (not authorized).
4. `xDeathMatch`/`xTeamGame` v5100 decompiled bodies unavailable — reference source only.
5. Exact `DefaultGameType` population mechanism (package deserialization vs. remains empty) — no native write site found; not directly observable statically.

## Final Research Status

`STATIC_ACTOR_LIFECYCLE_AND_DEFAULTTYPE_RESOLVED_WITH_LIMITATIONS` — remaining provenance gaps (CDO default, map-authored values, exact ResolveName section/key split, DefaultGameType population mechanism) documented as limitations. No runtime observation claimed.

Batch 09: NOT STARTED. Phase 3: NOT AUTHORIZED. 733 pending Phase 2D identities: untouched.