# Phase 3.1 — WP01 Player State Persistence Verification Report

**Project:** POSTAL 2 v5100 static reverse-engineering baseline
**Phase:** 3.1 (authorized work package)
**Work package:** P3-WP01 — Player State Persistence
**Status:** `PARTIALLY_CONFIRMED` / `CLOSED_WITH_UNRESOLVED_EVIDENCE`
**Evidence rows:** 47 (`08_P3_WP01_EVIDENCE_TRACEABILITY.csv`)
**Runtime/save-file access:** none
**Protected-source modifications:** none

---

## 1. Scope and Method

This work package verifies the save/load and player-state persistence mechanism using only:

- existing extracted UnrealScript bodies under `decompiled_functions/`;
- the existing SQLite declaration database `database/postal2_reverse.sqlite3` (read-only queries);
- static ELF inspection of `game/POSTAL 2/System/postal2-bin` at recorded virtual addresses;
- the existing full disassembly at `/tmp/opencode/postal2_disasm.txt` for cross-checking call sites.

No game process was started, no `.usa` save file was read or written, and no protected resource was modified. A static call site proves only that the code path exists; it does not prove that the path executed, succeeded, or persisted state across sessions.

The save path is deliberately split into six evidence stages, because they are not equivalent:

1. **Script save request** — `P2GameInfoSingle.SaveGame` issues `ConsoleCommand("SaveGame <slot>")`.
2. **Console dispatch** — `UGameEngine::Exec` recognizes `SAVEGAME` and calls `UGameEngine::SaveGame`.
3. **Pre-save dispatch** — `UGameEngine::SaveGame` dispatches `PreSaveGame` to an object array.
4. **Serializer invocation** — `UGameEngine::SaveGame` calls `UObject::SavePackage`.
5. **Linker/object serialization** — `UObject::SavePackage` constructs `ULinkerSave`; `ULinkerSave::Serialize` calls `UObject::Serialize`.
6. **Post-save dispatch** — `UGameEngine::SaveGame` flushes the memory cache and dispatches `PostSaveGame`.

A script request is not a serializer invocation. A serializer invocation is not proof of per-property content. A `PostLoadGame` hook is not proof of successful cross-session restoration.

## 2. Save Request and Slot Routing

### 2.1 Script request

`Postal2Game/P2GameInfoSingle/SaveGame.uc` line 66:

```text
SaveResult = bool(ConsoleCommand("SaveGame " $ string(Slot)));
```

The script stores the boolean return in `SaveResult` and, on success, logs `"Save Successful!"` and updates slot metadata (lines 68-95). The line is direct evidence of a request, not of file creation.

`GameTypes.ACTION_SaveGame.InitActionFor` (lines 15-28) maps action slots:

- `SaveSlot == 0` → `TryAutoSave(OurPlayer, true)`
- `SaveSlot == 1` → `TryQuickSave(OurPlayer, true)`
- otherwise → `TryCheckpointSave(OurPlayer, true)`

The three routines gate on `IsSaveAllowed`, a non-paused level, and (for auto-save) `bUseAutoSave`:

| Routine | Gate | Target |
|---|---|---|
| `TryAutoSave` | `IsSaveAllowed && Level.Pauser == none && bUseAutoSave` | `SaveGame(21, true)` |
| `TryQuickSave` | `IsSaveAllowed && Level.Pauser == none` | `SaveGame(20, true)` |
| `TryCheckpointSave` | `IsSaveAllowed && Level.Pauser == none` | `SaveGame(19, true)` |

`SaveGame` itself selects a slot-specific user message for 19/20/21 (lines 22-57), but the message is UI only and is not used as persistence evidence.

### 2.2 Engine console dispatch

`UGameEngine::Exec` at `0x81d5110` contains a `SAVEGAME` branch:

- wide string `0x847a6d4` = `"SAVEGAME"` passed to `ParseCommand` at `0x81d5b1f`;
- the following token is converted with `appAtoi` at `0x81d5b49`;
- the object vtable slot at `+0xe0` is loaded at `0x81d5b40` and called at `0x81d5b55`.

The `UGameEngine` vtable first-slot base is `0x847cca8` (the `_ZTV` symbol starts at `0x847cca0`); `+0xe0` resolves to `0x81d6420` (`UGameEngine::SaveGame`). This is a direct call-site chain from the console command to the save function.

### 2.3 Native save function

`UGameEngine::SaveGame` at `0x81d6420`:

| Stage | Address | Observation |
|---|---|---|
| Pre-save dispatch loop | `0x81d6460-0x81d64ad` | Iterates the object array at `[this+0x110]`, loads FName `0x86371b0`, calls `FindFunctionChecked` at `0x81d6483`, and calls `ProcessEvent` at `0x81d649f`. |
| Filename construction | `0x81d6504-0x81d6513` | `appSprintf` with wide format `0x847a6e6` = `"%s/Save%i.usa"`. |
| Slot-class byte | `0x81d6518-0x81d6844` | Slots `0x14`/`0x15`/`0x16` (20/21/22) write `0x5`/`0x6`/`0x7` to `LevelInfo+0x3d4`. |
| Serializer call | `0x81d65e5` | Calls `0x815c020` (`UObject::SavePackage`). |
| Cache flush | `0x81d677a` | Calls `0x844c6e0` (`FMemCache::Flush`). |
| Post-save dispatch | `0x81d679f-0x81d67cf` | Loads FName `0x86371a4`, calls `FindFunctionChecked` at `0x81d67b3`, calls `ProcessEvent` at `0x81d67cf`. |

The loop over `[this+0x110]` is direct evidence that `PreSaveGame`/`PostSaveGame` are dispatched to multiple objects, not only to the game info. The exact identity of the array field at `UGameEngine+0x110` was not resolved; the claim that it contains every actor in the level is therefore `PARTIALLY_CONFIRMED`, not `CONFIRMED`.

The FName globals `0x86371b0` and `0x86371a4` are treated as `PreSaveGame` and `PostSaveGame` on the basis of the Phase 2 baseline and the extracted script event names. Their names were not independently re-decoded from `GNames` in this phase.

### 2.4 Serializer layer

`UObject::SavePackage` at `0x815c020` calls the `ULinkerSave` constructor at `0x815c3f0` → `0x8177510`. `ULinkerSave::Serialize` at `0x8175100` calls `UObject::Serialize` at `0x8175355` → `0x8153250`. `UObject::Serialize` contains virtual calls at `0x81534af` (`+0x88`) and `0x8153531` (`+0x8c`); the slot identities were not resolved to `UStruct::SerializeTaggedProperties` or `UStruct::SerializeBin`.

`UStruct::SerializeTaggedProperties` (`0x812ad40`), `UProperty::Serialize` (`0x81651a0`) and `UStruct::SerializeBin` (`0x812aac0`) exist, but no concrete property was followed through them. The per-property serialization path is therefore `UNRESOLVED` (evidence `P3-WP01-E042`).

## 3. Property Serialization Evidence

### 3.1 Flag method

The SQLite `properties` table exposes `property_flags` strings. The `UProperty.PropertyFlags` field is at offset `0x3c` (read from the debug type layout in the prior inspection). Flags are normalized to names such as `travel`, `transient`, `localized`, `globalconfig`, `export editinline`, `private transient`, `const localized`. The flag strings are extraction metadata, not a serializer trace. The exact bit-to-name mapping was not independently re-derived; the method is `PARTIALLY_CONFIRMED` (`P3-WP01-E021`).

### 3.2 Class counts

| Class | Properties | Travel | Transient |
|---|---:|---:|---:|
| `P2Player` | 128 | 0 | 9 |
| `P2Pawn` | 103 | 2 | 1 |
| `GameState` | 96 | 58 | 0 |
| `Inventory` | 18 | 1 | 0 |
| `Weapon` | 61 | 1 | 0 |
| `P2Weapon` | 63 | 1 | 0 |
| `DudePlayer` | 2 | 0 | 0 |
| `P2GameInfoSingle` | 37 | 0 | 0 |
| `Pawn` | 153 | 3 | 0 |
| `PlayerController` | 92 | 0 | 4 |

`P2Player` has no travel-flagged properties. This challenges any assumption that player state persists through travel flags on `P2Player`; its persistence, if any, must use a different mechanism or be reconstructed by `PostLoadGame` (`P3-WP01-E022`).

### 3.3 Key declarations

| Property | Flags | Evidence |
|---|---|---|
| `Pawn.Health` | `travel` | `P3-WP01-E023` |
| `Pawn.Weapon` | `travel` | `P3-WP01-E023` |
| `P2Pawn.Armor` | `travel` | `P3-WP01-E023` |
| `P2Pawn.CrackAddictionTime` | `travel` | `P3-WP01-E023` |
| `Inventory.Charge` | `travel` | `P3-WP01-E023` |
| `Weapon.AmmoType` | `travel` | `P3-WP01-E023` |
| `Ammunition.AmmoAmount` | `travel` | `P3-WP01-E023` |
| `Ammunition.MaxAmmo` | `travel` | `P3-WP01-E023` |
| `Ammunition.PickupAmmo` | `travel` | `P3-WP01-E023` |
| `GameState.CurrentDay` | `travel` | `P3-WP01-E024` |
| `GameState.ErrandsCompletedToday` | `travel` | `P3-WP01-E024` |
| `GameState.MoneySpent` | `travel` | `P3-WP01-E024` |
| `GameState.CompletedErrands` | `travel` | `P3-WP01-E024` |
| `GameState.CurrentClothes` | `travel` | `P3-WP01-E025` |
| `P2Player.CurrentClothes` | *(none)* | `P3-WP01-E025` |
| `P2Player.CurrentScreen` | `transient` | `P3-WP01-E026` |
| `P2Pawn.KParamsTrans` | `transient` | `P3-WP01-E026` |
| `PlayerController.PlayerInput` | `private transient` | `P3-WP01-E026` |
| `PlayerController.CheatManager` | `private transient` | `P3-WP01-E026` |
| `GameState.WeaponsArr` | *(none)* | `P3-WP01-E027` |
| `GameState.PowerupsArr` | *(none)* | `P3-WP01-E027` |
| `GameState.PawnsArr` | *(none)* | `P3-WP01-E027` |

`P2Player.CurrentClothes` and `GameState.CurrentClothes` differ: the `GameState` copy is travel-flagged, the `P2Player` copy is not. `DudePlayer.PostLoadGame` consumes `P2Player.CurrentClothes`. The likely carrier is `GameState.CurrentClothes`, but the assignment flow was not traced (`P3-WP01-E025`; unresolved `UR-06`).

`P2Player.Weapon` is an `int` with `globalconfig`, not the held `Pawn.Weapon` object reference. This distinction is recorded to prevent conflation (`PM-38`).

### 3.4 Declaration coverage gap

Several properties referenced by the post-load source are **absent** from the extracted property table:

- `GameState.TimeElapsed` (referenced at `P2GameInfoSingle/PostLoadGame.uc` lines 23-25);
- `GameState.TimeStart` (lines 28-30);
- `GameState.bNoEDWeapons` (line 15);
- `GameState.bNoHolidays` (line 32);
- `DudePlayer.ThirdPersonView` (`DudePlayer/PostLoadGame.uc` line 13).

They cannot be classified as travel/transient from the current declaration set. This is a Phase 2 declaration-coverage gap, recorded as `P3-WP01-E046` and `UR-05`. It does not prove the properties are non-persistent; it proves the current evidence set is incomplete.

## 4. Inventory and Weapon Serialization

`Actor.Inventory` is a single `Inventory` object reference, not an array (`P3-WP01-E045` / `IW-01`). The chain is formed by `Inventory.Inventory` (`IW-02`). The save path therefore has to serialize an object graph, not a flat array.

Observed inventory/weapon behaviors:

- `Inventory.Charge` is travel (`IW-03`).
- `Weapon.AmmoType` is travel (`IW-04`).
- `Ammunition.AmmoAmount`, `MaxAmmo` and `PickupAmmo` are travel (`IW-05` to `IW-07`).
- `Weapon.PickupAmmoCount` is **not** travel (`IW-08`), yet `Weapon.TravelPostAccept` sets `AmmoType.AmmoAmount = PickupAmmoCount` on travel (line 26). This creates a conflict: the saved `AmmoAmount` may be overwritten by a non-travel field. Which value wins depends on the load order, which was not established (`IW-13`, `PM-30`).
- `Pawn.Destroyed` walks the inventory chain and requests `Destroy` on each item, then nulls `Weapon` and `Inventory` (lines 29-51). The authority role early-returns at lines 25-28 before this cleanup, so this body is not a universal destruction path (`IW-09`).
- `P2Pawn.AddInventory` destroys an existing `Ammunition` of the same class and returns false (lines 36-41), so ammo pickups replace rather than stack (`IW-10`).
- `P2WeaponPickup.SpawnCopy` reuses an existing `Inventory` object or calls `GetCopy`, then gives it to the player and applies ammo (lines 13-29). Inventory may therefore be created at pickup time rather than restored from a save (`IW-11`).
- `Weapon.DropFrom` moves `AmmoAmount` into `PickupAmmoCount` and zeroes the ammo object (lines 18-19), showing ammo state can move between properties outside the save path (`IW-12`).
- `DudePlayer.PostLoadGame` re-adds and refreshes weapon/inventory selectors (lines 14-28), but the selector contents are not proven to match the restored inventory (`IW-14`).
- `GameState.WeaponsArr`, `PowerupsArr` and `PawnsArr` are not travel-flagged (`IW-15`). They may be rebuilt or may not persist; the mechanism is unresolved (`UR-08`).

The full v5100 inventory class set (the Phase 2G 183-class question) was not traced per class. The 183-class figure was not re-derived in Phase 3. `P3-WP01-E045` and `UR-07` record this as unresolved.

## 5. Object Reference and Identity

The save/load linker provides index-based object reference mapping:

- `ULinkerSave` constructor `0x8177510`;
- `ULinkerSave::Serialize` `0x8175100` → `UObject::Serialize` `0x8153250`;
- `ULinkerLoad::LoadAllObjects` `0x8178f20` → `CreateExport` `0x8178a60`;
- `CreateExport` calls `StaticConstructObject` `0x815a6c0` at `0x8178cea`, `SetLinker` `0x8150740` at `0x8178d01`, and `IndexToObject` `0x81786f0` at `0x8178c0f`.

This is direct evidence of the **mechanism** (index-based export/import resolution and object construction). It is not evidence that any specific player-state reference resolves to the same identity after load. No concrete mapping (for example, the held `Pawn.Weapon` or a specific `Inventory` item) was followed end to end (`P3-WP01-E044`, `ID-13`).

`Actor.KParams` is `export editinline`, not transient. `P2Pawn.PreSaveGame` nulls `KParams` and moves the object to `KParamsTrans` (transient); `P2Pawn.PostSaveGame` restores it. This is a deliberate pre-save removal from the serialized graph, but the serializer effect is inferred (`P3-WP01-E019`/`E020`, `PM-09`, `ID-10`, `UR-09`).

## 6. Load Request and Reconstruction Path

### 6.1 Script request and travel

`P2GameInfoSingle.LoadGame` line 65:

```text
SendPlayerTo(GetPlayer(), "?load=" $ string(Slot), true);
```

`SendPlayerTo` selects a loading-screen path and calls `SendPlayerEx` or a `P2Player.DisplayLoad*` method (lines 124-167). `SendPlayerEx` detects the `?load=` prefix, sets `TravelType=0` and `TravelItems=1`, records `PreTravelGameState`/`PreTravelTime`, and calls `super.SendPlayerEx(Player,URL,TravelType,TravelItems)` (lines 14-41). The native `super.SendPlayerEx`/`ClientTravel` body was not located, so the exact script-to-engine travel call site is `UNRESOLVED` (`LC-04`).

### 6.2 Engine load

`UGameEngine::LoadMap` at `0x81d6b60`:

| Stage | Address | Observation |
|---|---|---|
| URL option check | `0x81d6bab` | Calls `FURL::HasOption`. |
| `PreLoadGame` dispatch | `0x81d6bd9-0x81d6c09` | FName `0x86371a8`, `FindFunctionChecked` at `0x81d6bed`, `ProcessEvent` at `0x81d6c09`. |
| Linker acquisition | `0x81d6e75` | Calls `UObject::GetPackageLinker` `0x815a8a0`. |
| `PostLoadGame` dispatch | `0x81dcac6-0x81dcaf6` | FName `0x86371b4`, `FindFunctionChecked` at `0x81dcada`, `ProcessEvent` at `0x81dcaf6`. |

`UObject::LoadPackage` at `0x815b130` calls `GetPackageLinker` at `0x815b19e` and `ULinkerLoad::LoadAllObjects` at `0x815b1d3` → `0x8178f20`. `LoadAllObjects` calls `CreateExport` at `0x8178f5f` → `0x8178a60`. `CreateExport` constructs and links each object as described in §5.

This establishes the structural load path from a `?load=` URL to object construction and post-load hooks. It does **not** establish that a specific save file was found, that deserialization succeeded, or that the reconstructed state matches the saved state.

## 7. Post-Load State Restoration

The following `PostLoadGame` bodies were read directly:

| Class | Locator | Operations |
|---|---|---|
| `P2GameInfoSingle` | lines 11-38 | `RestoreDayAndErrands`, `PrepIniStartVals`, `SetPause(false)`, difficulty patch, `TimeElapsed`/`TimeStart` defaults, `bNoHolidays`, `PrepDifficulty`, `UpdateMainMenu`, clear auto-save flags. |
| `GameState` | line 12 | `bMultiSegment = true`. |
| `P2Player` | lines 12-17 | `InitRagdollSkels`, `SetupScreens`, catnip effects if `CatnipUseTime > 0`. |
| `DudePlayer` | lines 12-27 | `SetClothes(CurrentClothes)`, `bBehindView = ThirdPersonView`, add/refresh weapon and inventory selectors. |
| `P2Weapon` | lines 12-13 | `xSetupSettings`, `GetReticleSettings`. |
| `Actor` | lines 12-14 | `PlayAnimAt(SaveAnim, SaveRate,,, SaveFrame)` if `SaveAnim != None`. |
| `PlayerController` (PostSaveGame) | lines 13-20 | `InitInputSystem` if `PlayerInput == none`; `AddCheats` on standalone. |
| `P2GameInfoSingle` (PostTravel) | lines 13-17 | `bLoadedSavedGame = true` when `TheGameState != none`. |

These are direct observations of the hook bodies. They do not prove that the hooks executed after a real load, that the values they read were serialized, or that the resulting state is correct. `PostLoadGame` is therefore recorded as a **consumer/rebuilder**, not as proof of persistence (`P3-WP01-E036` to `E041`, `PL-01` to `PL-21`).

## 8. Certainty Summary

| Certainty | Count | Meaning in this work package |
|---|---:|---|
| `CONFIRMED` | 41 | The cited source line or ELF instruction was read and directly supports the stated mechanism. |
| `PARTIALLY_CONFIRMED` | 1 | The direct observation supports part of the claim; another part is inferred or unresolved. |
| `INFERRED` | 0 | No finding is labelled `INFERRED` at the top level; inferred steps are recorded inside `PARTIALLY_CONFIRMED` or `UNRESOLVED` rows. |
| `UNRESOLVED` | 5 | The required evidence is absent or the next step is prohibited. |

The five unresolved findings are:

1. `P3-WP01-E042` — per-property serializer path;
2. `P3-WP01-E043` — save-file existence/content;
3. `P3-WP01-E044` — cross-session object identity;
4. `P3-WP01-E045` — full inventory class coverage;
5. `P3-WP01-E046` — declaration coverage gap for referenced GameState/DudePlayer properties.

## 9. Phase 2 Reconciliation

| Phase 2 claim | Phase 2 treatment | Phase 3 result | Change |
|---|---|---|---|
| `CLM-0047` DudePlayer.PostLoadGame restores clothes/view/selectors | `UNRESOLVED` / excluded | Body read; calls confirmed; value source unresolved | Refined, not upgraded. |
| `CLM-0048` TravelPostAccept distinguishes loaded-save full restore | `UNRESOLVED` / excluded | `PostTravel` sets `bLoadedSavedGame`; `SendPlayerEx` sets `?load=` travel type | Partially confirmed; distinction exists, restoration not proven. |
| `CLM-0054` Pawn.Destroyed calls Controller.PawnDied | `UNRESOLVED` / excluded | `Pawn.Destroyed` line 22 calls `Controller.PawnDied(self)` | Confirmed at script level. |
| `CLM-0056` slot 0 → TryAutoSave | `UNRESOLVED` / excluded | `InitActionFor` line 17; `TryAutoSave` line 17 → slot 21 | Confirmed. |
| `CLM-0057` slot 1 → QuickSave | `UNRESOLVED` / excluded | `InitActionFor` line 24; `TryQuickSave` line 17 → slot 20 | Confirmed. |
| `CLM-0058` other slots → CheckpointSave | `UNRESOLVED` / excluded | `InitActionFor` line 28; `TryCheckpointSave` line 17 → slot 19 | Confirmed. |
| `CLM-0064` Actor.Destroyed native dispatch timing | `UNRESOLVED` / excluded | `ULevel::DestroyActor` dispatches `ENGINE_Destroyed`; `AActor::Destroy` does not | Refined; WP02 owns the full lifecycle. |
| `CLM-0066` save request reaches serialization only as unresolved boundary | `UNRESOLVED` / excluded | Script request → Exec → SaveGame → SavePackage chain located | Refined; per-property/file success still unresolved. |
| `CLM-0067` save-file format/deserialization/restoration unresolved | `UNRESOLVED` / excluded | `%s/Save%i.usa`, SavePackage, LoadPackage, LoadAllObjects, CreateExport, PostLoadGame located | Refined; content/identity/restoration still unresolved. |
| `CLM-0068` cross-session death/respawn/save/day ordering | `UNRESOLVED` / excluded | No new temporal evidence | Unchanged. |

No Phase 2 claim was upgraded merely because a later report repeated it. The only certainty changes are backed by new direct source or ELF evidence.

## 10. Limitations and Stop Conditions

1. **No per-property trace.** The serializer-layer calls are located, but no concrete property was followed through `UStruct::SerializeTaggedProperties`/`UProperty::Serialize`. Do not claim "property X is serialized" beyond the declaration-level travel flag.
2. **No save-file access.** File existence, header, object table and content are unverified. `P3-WP01-E043` remains `UNRESOLVED`.
3. **No runtime execution.** Static dispatch sites do not prove execution, ordering or success. `UR-04` and `UR-12` are `NOT_VERIFIABLE_STATIC`.
4. **Object identity gap.** The linker mechanism is confirmed, but no specific object's identity across save/load was traced. `P3-WP01-E044` remains `UNRESOLVED`.
5. **Declaration gap.** `GameState.TimeElapsed`, `TimeStart`, `bNoEDWeapons`, `bNoHolidays` and `DudePlayer.ThirdPersonView` are absent from the extracted property table. Claims about their persistence are blocked.
6. **Inventory coverage.** The full 183-class inventory set was not traced. Generalizing from `Inventory`/`Weapon`/`Ammunition` to all subclasses would be overclaiming.
7. **FName name mapping.** `PreSaveGame`/`PostSaveGame`/`PreLoadGame`/`PostLoadGame` FName globals are identified from the Phase 2 baseline, not re-decoded from `GNames`. The call sites are direct; the name labels are inherited.

Stop conditions applied: no serializer body could be resolved to a concrete property; save-file access is prohibited; runtime ordering cannot be established statically; the declaration set is incomplete. Each stop is recorded rather than filled with a fabricated result.

## 11. Deliverables

| File | Content |
|---|---|
| `01_SAVE_REQUEST_AND_SERIALIZER_CALLGRAPH.csv` | 20-stage save callgraph from script request to post-save dispatch. |
| `02_PLAYER_PROPERTY_SERIALIZATION_MATRIX.csv` | 38 property rows with declaration, flags, observation and certainty. |
| `03_INVENTORY_AND_WEAPON_SERIALIZATION.csv` | 16 inventory/weapon rows. |
| `04_OBJECT_REFERENCE_AND_IDENTITY_MATRIX.csv` | 13 identity rows. |
| `05_LOAD_RECONSTRUCTION_CALLGRAPH.csv` | 16-stage load callgraph from `?load=` to `PostLoadGame`. |
| `06_POST_LOAD_STATE_RESTORATION.csv` | 21 post-load operations. |
| `07_SAVE_LOAD_UNRESOLVED_REGISTER.csv` | 12 unresolved save/load questions. |
| `08_P3_WP01_EVIDENCE_TRACEABILITY.csv` | 47 evidence rows with direct observation, implication, unknown, needed evidence and Phase 2 relationship. |
| `09_P3_WP01_VALIDATION.csv` | Validation checks with PASS/FAIL/NOT_VERIFIABLE. |
| `P3_WP01_SHA256_MANIFEST.sha256` | SHA-256 manifest of the 10 non-manifest deliverables. |
| `P3_WP01_PLAYER_STATE_PERSISTENCE_REPORT.md` | This report. |

## 12. Conclusion

WP01 confirms the **existence and structure** of the save/load pipeline:

- script save request and slot routing;
- console `SAVEGAME` dispatch to `UGameEngine::SaveGame`;
- native `PreSaveGame`/`PostSaveGame` dispatch;
- `SavePackage` → `ULinkerSave` → `UObject::Serialize`;
- `?load=` travel request → `LoadMap` → `PreLoadGame` → `GetPackageLinker` → `LoadPackage` → `LoadAllObjects` → `CreateExport` → `PostLoadGame`;
- post-load reconstruction bodies in `P2GameInfoSingle`, `GameState`, `P2Player`, `DudePlayer`, `P2Weapon` and `Actor`.

WP01 does **not** confirm:

- per-property serialization of any specific field;
- the content or even existence of a `.usa` file;
- cross-session object identity;
- successful execution/ordering of the post-load hooks;
- persistence of the full inventory class set.

The work package is therefore `PARTIALLY_CONFIRMED` with five unresolved evidence gaps. Phase 3.3 must not start on the basis of this report.
