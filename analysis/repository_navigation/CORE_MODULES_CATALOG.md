# Core Modules Catalog

**Project:** POSTAL 2 v5100 static reverse-engineering archive  
**Companion documents:** [`REPOSITORY_ARCHITECTURE.md`](./REPOSITORY_ARCHITECTURE.md), [`REPOSITORY_DIRECTORY_MAP.md`](./REPOSITORY_DIRECTORY_MAP.md), [`ENTRYPOINTS_AND_DEPENDENCIES.md`](./ENTRYPOINTS_AND_DEPENDENCIES.md), [`DATABASE_AND_EVIDENCE_MAP.md`](./DATABASE_AND_EVIDENCE_MAP.md), [`AGENT_ONBOARDING.md`](./AGENT_ONBOARDING.md)  
**Source of truth:** `decompiled_functions/`, `database/postal2_reverse.sqlite3`, `ref/v1407-stp/`  
**Document status:** Navigation aid; not a substitute for the underlying decompiled bodies  

-- -

## 1. Purpose

This catalog identifies the classes, modules, and call chains most frequently referenced across the repository's analysis work. It is organized around the **two evidence routes** described in [`REPOSITORY_ARCHITECTURE.md`](./REPOSITORY_ARCHITECTURE.md):

- **Route A — Metadata route (database):** establishes *what exists* (packages, classes, inheritance, functions, states, properties, package imports). The `function_calls` table is empty, so this route does **not** establish *what calls what*.
- **Route B — Body route (decompiled functions):** establishes *observed static call sites* by reading `decompiled_functions/<Package>/<Class>/<Function>.uc`.

Every call-chain claim below is labeled with its evidence route and any caveats.

-- -

## 2. Most-referenced classes by package

Package/function distribution (database, v5100_Linux source set only):

| Package | Functions | Classes | Role |
|---|---:|---:|---|
| `Postal2Game` | 4,087 | 136 | Primary game package — player, pawn, game info, inventory, travel |
| `Engine` | 1,649 | 208 | Core Unreal engine classes |
| `PLPawns` | 1,537 | 180 | Paradise Lost pawns |
| `AIPack` | 1,501 | — | NPC/AI controllers |
| `Inventory` | 983 | 257 | Inventory items (largest class count) |
| `Shell` | 930 | 158 | Shell/UI |
| `UWindow` | 805 | 81 | Windowing system |
| `FX` | — | 193 | Visual effects |
| `FPSGame` | — | 130 | First-person game framework |
| `PLInventory` | — | 99 | Paradise Lost inventory |
| `BasePeople` | — | 89 | Base people classes |
| `PLGame` | — | — | Paradise Lost game logic |

Class distribution (top 10):

| Rank | Package | Classes |
|---|---|---:|
| 1 | `Inventory` | 257 |
| 2 | `Engine` | 208 |
| 3 | `FX` | 193 |
| 4 | `PLPawns` | 180 |
| 5 | `Shell` | 158 |
| 6 | `Postal2Game` | 136 |
| 7 | `FPSGame` | 130 |
| 8 | `PLInventory` | 99 |
| 9 | `BasePeople` | 89 |
| 10 | `UWindow` | 81 |

Database-wide: 50 packages, 2,777 classes, 18,965 functions, 1,404 states, 10,354 properties, 2,623 inheritance rows. Source paths in the DB are stale (`/agent_data/...`); current-path equivalents all exist.

Note: `classes.source_file` is populated only for the 136 Postal2Game classes. `functions.function_name` is empty for all 18,965 rows; derive names from `full_path`.

-- -

## 3. Highest-value classes (Postal2Game)

These classes appear repeatedly in integration and closure evidence. Body files live under `decompiled_functions/Postal2Game/<Class>/<Function>.uc`.

| Class | File location | Significance |
|---|---|---|
| `P2GameInfoSingle` | `.../P2GameInfoSingle/` | Day transitions, level travel dispatch, post-travel restore, default inventory |
| `P2GameInfo` | `.../P2GameInfo/` | Base game info; `AddDefaultInventory` calls `SetPlayerDefaults` only |
| `P2Player` | `.../P2Player/` | `TravelPostAccept` post-travel restore entry |
| `P2Pawn` | `.../P2Pawn/` | `AddDefaultInventory` decompiled body is empty |
| `Telepad` | `.../Telepad/` | Level travel entry (`Touch` → save nearby pawns → send level transition) |
| `DayBase` | `.../DayBase/` | Day inventory take/add (`TakeInventoryFromPlayer`, `AddInStartingInventory`) |
| `MpPlayer` | `.../MpPlayer/` | Multiplayer player; child of `P2Player` |
| `DudePlayer` | `.../DudePlayer/` | Child of `MpPlayer` |
| `TravelInv` | `.../TravelInv/` | Travel inventory; child of `Inventory` |

Inheritance highlights (from `class_inheritance`, 2,623 resolved rows):

- `DudePlayer → MpPlayer → P2Player` (P2Player's own parent row is NULL in DB)
- `TravelInv → Inventory`
- `Teleporter → SmallNavigationPoint → NavigationPoint → Actor`
- `Weapon → Inventory → Actor`
- `FPSGameInfo → GameInfo → Info → Actor` (reference chain)

Classes with no parent row (roots): `Core.Object`, `Engine.Actor`, `Engine.Info`, `Engine.Player`, `Engine.Controller`, `Engine.Pawn`, `GameInfo`, `Inventory`, `DayBase`, `P2GameInfo`, `P2Pawn`, `P2PowerupInv`, `LambController`, plus several PLGame/AWInventory/BasePeople roots.

-- -

## 4. Core call chains (Route B — decompiled bodies)

Each chain lists the observed static call sites and the evidence file. Where a function is native (490 native functions have no script body) or only present in the v1407 reference tree, that is noted.

### 4.1 Level travel — `Telepad.Touch`

```
Telepad.Touch
  → P2GameInfoSingle.WillPlayerBeDivertedHome
  → Telepad.SaveNearbyPawns
  → Telepad.SaveAnimalFriends
  → P2GameInfoSingle.SendPlayerLevelTransition
    → WillPlayerBeDivertedHome (again)
    → SendPlayerTo
```

Evidence files:
- `decompiled_functions/Postal2Game/Telepad/Touch.uc` (SHA-256 `a2af7bd8...`, matches DB `source_output_sha256`)
- `decompiled_functions/Postal2Game/Telepad/SaveNearbyPawns.uc`
- `decompiled_functions/Postal2Game/Telepad/SaveAnimalFriends.uc`
- `decompiled_functions/Postal2Game/P2GameInfoSingle/SendPlayerLevelTransition.uc`
- `decompiled_functions/Postal2Game/P2GameInfoSingle/SendPlayerTo.uc`

`SendPlayerTo` also calls `P2Player.PreTravel()`, updates `TheGameState.MostRecentGameSlot` / `PreLevelChange`, and handles night-mode URL rewriting (`ngt-` map prefix, `#` telepad anchor, `?peer` query).

Caveat: many operators in these bodies are rendered `__NFUN_*` by UELib, so named-call extraction is incomplete.

### 4.2 Post-travel restore — `P2Player.TravelPostAccept`

```
P2Player.TravelPostAccept
  → P2GameInfoSingle.PostTravel
    → BaseMod.ModifyPlayer
      → MyPawn.AddDefaultInventory   (unless loading a saved game)
    → BaseMod.ModifyPlayerInventory
  → screen PostTravel callbacks
```

Evidence file:
- `decompiled_functions/Postal2Game/P2Player/TravelPostAccept.uc`

Caveat: `P2Pawn.AddDefaultInventory` decompiled body is empty; `P2GameInfo.AddDefaultInventory` only calls `SetPlayerDefaults`. The full restore behavior is partially inferred.

### 4.3 Day transition — `P2GameInfoSingle.SetDay` / `IncrementDay`

```
P2GameInfoSingle.SetDay
  → TheGameState.NextDay
    → Days[current].TakeInventoryFromPlayer
  → Days[i].AddInStartingInventory   (intermediate)
  → Days[i].TakeInventoryFromPlayer
  → SetThisDaysErrandsComplete
  → SendPlayerTo

P2GameInfoSingle.IncrementDay
  → advances CurrentDay / NextDay without the inventory handoff
```

Evidence files:
- `decompiled_functions/Postal2Game/P2GameInfoSingle/SetDay.uc`
- `decompiled_functions/Postal2Game/P2GameInfoSingle/IncrementDay.uc`
- `decompiled_functions/Postal2Game/P2GameInfoSingle/SetDayAtLaunch.uc`
- `decompiled_functions/Postal2Game/DayBase/TakeInventoryFromPlayer.uc`
- `decompiled_functions/Postal2Game/DayBase/AddInStartingInventory.uc`

`TakeInventoryFromPlayer` iterates `TakeFromPlayerList`, matches `GuyType` against `checkg.TheGameState.bNiceDude`, detaches and deletes matching inventory from the player pawn.

### 4.4 Player restart and default inventory — reference-source only

```
GameInfo.RestartPlayer
  → Spawn
  → Controller.Possess
  → Pawn.PossessedBy
  → GameInfo.AddDefaultInventory
    → BaseMutator.GetDefaultWeapon
    → SetPlayerDefaults
```

Evidence: `ref/v1407-stp/Engine/Classes/GameInfo.uc`, `Controller.uc`, `Pawn.uc`.

This chain is **reference-source evidence, not v5100 decompiled-body evidence**: `RestartPlayer` is not present as a decompiled function in `decompiled_functions/`. Do not cite it as v5100 observed behavior without the reference-source qualifier.

-- -

## 5. Native vs script functions

| Category | Count |
|---|---:|
| Script (non-native) | 18,475 |
| Native | 490 |
| Unknown | part of 13 `unknown` type |

Native functions have no script body in `decompiled_functions/`. 977 functions are typed `event`, 92 `operator`, 17,883 `function`, 13 `unknown`. 5,629 functions are state-scoped.

-- -

## 6. Empty / placeholder tables affecting call-chain work

| Table | Rows | Impact |
|---|---:|---|
| `function_calls` | 0 (empty) | No machine-readable whole-program call graph; chains above come from bodies / reference sources |
| `evidence` | 0 (empty) | No row-level evidence linkage in the DB |
| `symbol_mappings` | 0 (empty) | No cross-version (v5100↔v1407) symbol mappings stored |
| `artifacts` | 0 (empty) | No artifact provenance rows |
| `extraction_runs` | 0 (empty) | No extraction-run metadata |
| `property_defaults` | 0 (empty) | No property default values |
| `parse_warnings` | 0 (empty) | No parser warning records |

Other empty tables: none beyond these seven. `package_imports`: 384 resolved, 626 unresolved. DB integrity: `integrity_check=ok`, `PRAGMA foreign_key_check` empty, WAL journal mode.

-- -

## 7. Where each core class lives

| Need | Location |
|---|---|
| `Telepad.Touch` body | `decompiled_functions/Postal2Game/Telepad/Touch.uc` |
| `P2Player.TravelPostAccept` body | `decompiled_functions/Postal2Game/P2Player/TravelPostAccept.uc` |
| `P2GameInfoSingle.SendPlayerLevelTransition` body | `decompiled_functions/Postal2Game/P2GameInfoSingle/SendPlayerLevelTransition.uc` |
| `P2GameInfoSingle.SendPlayerTo` body | `decompiled_functions/Postal2Game/P2GameInfoSingle/SendPlayerTo.uc` |
| `P2GameInfoSingle.SetDay` body | `decompiled_functions/Postal2Game/P2GameInfoSingle/SetDay.uc` |
| `DayBase.TakeInventoryFromPlayer` body | `decompiled_functions/Postal2Game/DayBase/TakeInventoryFromPlayer.uc` |
| `P2GameInfo.AddDefaultInventory` body | `decompiled_functions/Postal2Game/P2GameInfo/AddDefaultInventory.uc` |
| `P2Pawn.AddDefaultInventory` body (empty) | `decompiled_functions/Postal2Game/P2Pawn/AddDefaultInventory.uc` |
| Reference `GameInfo.RestartPlayer` chain | `ref/v1407-stp/Engine/Classes/GameInfo.uc`, `Controller.uc`, `Pawn.uc` |
| Class declarations / defaults | `decompiled/<Class>.uc` (135 files) or `ref/.../<Class>.uc` |

-- -

## 8. Caveats for call-chain work

1. **No `function_calls` table.** Every chain above is reconstructed from decompiled bodies or reference sources. Treat as static observation, not proven runtime behavior.
2. **`__NFUN_*` operators.** UELib renders many operators/native calls as `__NFUN_*`, losing names. Call-site counts are undercounts.
3. **State-scoped name collisions.** 5,629 state-scoped functions can share names with class-level functions; resolve by `full_path` + state, not filename alone.
4. **Reference tree mismatch.** `ref/v1407-stp` and `ref/v1407-kizoky` are v1407, not v5100. Cross-version use is inference; neither is populated into the DB.
5. **Stale DB paths.** All 18,965 `functions.source_output_path` values use `/agent_data/...`; the files exist under the current root after prefix replacement.
6. **No runtime validation.** Zero verified runtime outcomes exist in this repository. Game execution and `.usa` access are not authorized.

-- -

## 9. Related documents

- [`ENTRYPOINTS_AND_DEPENDENCIES.md`](./ENTRYPOINTS_AND_DEPENDENCIES.md) — how to run the Python tools that query these modules.
- [`DATABASE_AND_EVIDENCE_MAP.md`](./DATABASE_AND_EVIDENCE_MAP.md) — how DB rows connect to evidence files and manifests.
- [`REPOSITORY_ARCHITECTURE.md`](./REPOSITORY_ARCHITECTURE.md) — layer model and governance status.
