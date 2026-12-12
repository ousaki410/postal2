# POSTAL 2 v5100 — World, Map, Level, Travel and Trigger Systems

**Phase 2F-2 final report**
Evidence-based reverse engineering. No implementation, no game modification, no database modification.

---

## 1. Executive Summary

This phase reconstructed how POSTAL 2 v5100 organises its world: which classes own level
identity, how the player moves between levels, how persistent state survives that movement,
and how the trigger, volume and navigation systems support it.

The central finding is that **level travel in v5100 is data-driven and almost entirely
declarative**. A level transition is not computed; it is a string. A Telepad actor stores a
URL of the form `MapName#ArrivalTag?peer` as a serialised property inside the shipped `.fuk`
map file. The GameInfo class stores the day-progression URLs as class defaults. The code
path exists to *carry* those strings, not to derive them.

Concretely:

- **222 Telepad actors across 72 of the 109 shipped maps** store a literal travel URL. All
  222 resolve to a map file that is present in the retail `Maps` directory. All 222 name a
  *different* map than the one they are stored in: 0 intra-level destinations were found.
- The retail single-player GameInfo (`GameSinglePlayer`) ships
  `StartFirstDayURL = "suburbs-3"` and `StartNextDayURL = "suburbs-3"` as build defaults.
- Cross-level persistence is carried by `TravelInv` inventory subclasses whose payload
  fields are declared `var travel`. The inventory item itself survives the level change, so
  its data survives with it.
- 6 `DayBase` properties, including all three day-URL fields, **exist in the shipped v5100
  class but are missing from the Phase 2D property extraction**. This is an extraction gap,
  not a version difference, and it is the single most important correction in this report.

Two claims are deliberately *not* made. First, a map name appearing in code is not evidence
that the map is reachable; only a stored travel URL or a GameInfo default is. Second, two
referenced map names (`custest.fuk`, `Suburbs-demo.fuk`) do not exist in the inspected
retail `Maps` directory. That is an observation about this installation, not a claim about
what any distribution ever shipped.

## 2. Scope and Source Packages

**Read-only inputs.**

| Source | Role |
|---|---|
| `database/postal2_reverse.sqlite3` | 50 packages, 2777 classes, 2623 inheritance rows, 1404 states, 18965 functions, 10354 properties |
| `decompiled_functions/<pkg>/<Class>/<Function>.uc` | function bodies with `// End:0x…` bytecode offsets |
| `decompiled/<pkg>/<Class>.uc` | class headers and `defaultproperties` |
| `game/POSTAL 2/Maps/*.fuk` | 109 shipped maps, read via UELib |
| `game/POSTAL 2/System/*.u` | shipped packages, read via UELib |
| `ref/v1407-stp/`, `ref/v1407-kizoky/` | reference source trees for cross-version comparison |

**Derived artifacts.** 22 numbered deliverables plus 8 Mermaid diagrams, all under
`analysis/phase2f/world_level/`. Every figure in this report is computed from those
artifacts at generation time.

**World class discovery.** 391 classes in 32 packages were classified. Two routes were kept
strictly separate, because they are not equally trustworthy:

| Route | Classes | Trust |
|---|---|---|
| `ROOT_DESCENDANT` — descends from a known world root | 228 | CONFIRMED |
| `NAME_PATTERN_CANDIDATE` — name matches a world token, no structural descent | 163 | INFERRED, lead list only |

The 163 name-pattern candidates are reported in full but never used to support a
conclusion. Their category in `01_world_level_class_inventory.csv` is `NAME_CANDIDATE`
precisely so they cannot be mistaken for classified world classes.

A structural note that shaped the whole phase: **the `Postal2Game` package has 136 classes
and zero `class_inheritance` rows**, and nearly every world/travel/trigger class lives
there. Parent links were therefore resolved from three sources in priority order — database,
then the v5100 class declaration header, then the reference trees — and every resolved edge
records which source produced it.

## 3. World and Level Architecture

The domain separates cleanly into five layers. Class identity throughout is `class_id`, not
class name, because names repeat across packages.

| Layer | Representative classes | Role |
|---|---|---|
| Game orchestration | `P2GameInfo`, `P2GameInfoSingle`, `GameSinglePlayer`, `AWGameSP` | owns day progression and issues travel |
| Level identity | `LevelInfo`, `RevLevelInfo`, `LevelSummary`, `GameEngine` | identifies the currently loaded map |
| Travel actors | `Telepad`, `Linkpad`, `Telemarketer`, `Teleporter` | perform and anchor the transition |
| Trigger / volume | `P2TriggerVolume`, `DayTrigger`, `TriggerSuper`, `TriggerVolume` | convert world events into gameplay events |
| Navigation / markers | `NavigationPoint`, `Keypoint`, `InterestPoint`, `MapPoint` | pathing, interaction anchors, map drawing |

The orchestration chain resolves as:

```
GameSinglePlayer < P2GameInfoSingle < P2GameInfo < FPSGameInfo < GameInfo < Info < Actor < Object
```

`P2GameInfoSingle` is where the travel decisions are made. It is also where the decompiled
evidence is weakest, because its function bodies lost their parameter lists (see §18).

Diagram: `diagrams/01_world_level_hierarchy.mmd` (228 structural classes, one cluster per
world root).

---

## 4. Retail Map Inventory

`02_map_level_catalog.csv` enumerates **109 `.fuk` files** from the shipped `Maps`
directory: 79 day maps and 30 `ngt-` night variants. Each night variant is paired with its
day twin where one exists, which is a filename relationship only — it says nothing about
reachability.

The most important column in that artifact is not the map list; it is the reference
strength. A map name in code is a *mention*, not a destination. Two strengths are recorded
separately:

| Strength | Meaning | Maps |
|---|---|---|
| `STRONG` | the literal is travel-shaped: ends in `.fuk`, or carries `#Tag` / `?peer` | 1 |
| `WEAK` | the literal is a bare word equal to a map base name | 2 (one overlaps) |

Only `Startup.fuk` has a strong reference (from `P2GameInfoSingle`, the `MainMenuURL`
default). The remaining **107 maps have no code reference at all**, which is expected: their
destinations live in map data, not in code.

`Startup-Halloween.fuk` is mentioned only weakly and `Startup.fuk` has both a strong and a
weak mention. Neither is treated as evidence of reachability.

**Reachability is established elsewhere**, and only there:

- `04_destination_catalog.csv` — a Telepad stores a URL (222 rows, §8)
- `19_gameinfo_url_defaults.csv` — a GameInfo ships a URL default (§5)

## 5. GameInfo URL Defaults

`19_gameinfo_url_defaults.csv` reads URL properties straight out of the **shipped v5100
packages** via UELib. These are build values, not inferences from property names or from a
reference tree, so they are the strongest day-progression evidence in the phase.

20 rows across 5 GameInfo classes. Roles are assigned from the inheritance chain plus which
defaults each class actually ships:

| Class | Role | Defaults found |
|---|---|---|
| `GameSinglePlayer` | RETAIL_SINGLE_PLAYER | `StartFirstDayURL`, `StartNextDayURL`, `FinishedDayURL`, `JailURL`, `IntroURL` |
| `AWGameSP` | APOCALYPSE_WEEKEND | `StartFirstDayURL`, `StartNextDayURL`, `IntroURL`, `MainMenuURL` |
| `GameSinglePlayerDemo` | DEMO | `StartFirstDayURL`, `StartNextDayURL`, `FinishedDayURL`, `JailURL`, `IntroURL` |
| `EmptyGameInfo` | TEST_OR_EMPTY | `StartFirstDayURL`, `StartNextDayURL`, `FinishedDayURL`, `JailURL` |
| `P2GameInfo`, `P2GameInfoSingle` | BASE_CLASS | `MainMenuURL`, `MapScreenClassName` |

Confidence across the 20 rows is 16 `CONFIRMED`, 3 `UNKNOWN` and 1 `INFERRED`. The single
`INFERRED` row is `P2GameInfoSingle.MapScreenClassName = Postal2Game.MapScreen`: it is a
class reference, not a level URL, so it cannot resolve to a map file and is not counted as a
day-progression value.

**Retail single-player startup is `suburbs-3`.** `GameSinglePlayer` ships:

```
StartFirstDayURL = "suburbs-3"   -> suburbs-3.fuk   CONFIRMED
StartNextDayURL  = "suburbs-3"   -> suburbs-3.fuk   CONFIRMED
```

That the first and next day share a URL is a property of the shipped defaults, not a
deduction: day-by-day variation is expected to come from per-day `DayBase` records (§6),
not from these class-level fallbacks.

Values are resolved to actual map files where possible. Three do not resolve and are recorded
as `UNKNOWN` rather than silently mapped or defaulted:

| Class | Property | Value | Status |
|---|---|---|---|
| `AWGameSP` | `StartNextDayURL` | `custest.fuk` | target absent from inspected Maps dir |
| `GameSinglePlayerDemo` | `StartFirstDayURL` | `Suburbs-demo.fuk` | target absent from inspected Maps dir |
| `GameSinglePlayerDemo` | `StartNextDayURL` | `Suburbs-demo.fuk` | target absent from inspected Maps dir |

`JailURL` for both retail and demo is `police.fuk#cell` — a level name *with* an arrival tag,
so the jail transition reuses the same `Map#Tag` mechanism as Telepads (§7).

## 6. DayBase Cross-Version Differences

This section corrects a defect carried forward from the earlier extraction.

**The claim being tested:** do `StartDayURL`, `FinishedDayURL` and `JailURL` exist on v5100
`DayBase`?

**Answer: yes. All three exist and are typed `Str`.** They were missing from the Phase 2D
property extraction, which is an extraction gap — not a version difference. The earlier
inference that these fields were "kizoky-only" was wrong, and the reason it went wrong is
instructive.

The decompiled class header is not a usable witness here. `decompiled/Postal2Game/DayBase.uc`
contains only a class line, an empty `function ();` stub and a two-entry `defaultproperties`
block — it carries no `var` declarations at all for this class. Querying `obj get DayBase
StartDayURL` against the shipped package also returns "no property of the name", because
UELib's `get` only exposes *explicitly serialised* defaults; a property that is declared but
not overridden is invisible to it. Neither negative is evidence of absence.

The reliable witness is the package's own object table, which lists every property object
the class declares. Filtering it to top-level `Postal2Game.DayBase.*` property objects yields
18 class properties, including:

```
StrProperty'Postal2Game.DayBase.StartDayURL'
StrProperty'Postal2Game.DayBase.FinishedDayURL'
StrProperty'Postal2Game.DayBase.JailURL'
```

`20_daybase_version_field_comparison.csv` records the result for all 18 properties, with a
`v5100_evidence_source` column naming the package object table as the witness for every row:

| Classification | Count | Meaning |
|---|---|---|
| `VERIFIED_CONSERVED` | 12 | present in v5100 class and in the kizoky reference declaration |
| `NOT_EXTRACTED` | 6 | **present in the v5100 class, absent from the Phase 2D DB** |
| `VERIFIED_REMOVED` | 0 | — |

The six `NOT_EXTRACTED` properties are `StartDayURL`, `FinishedDayURL`, `JailURL`,
`EndOfDayComment`, `ClassicLoadTex` and `SteamLoadTex`. All three day-URL fields are
classified `NOT_EXTRACTED`: present in the v5100 class object table as `Str` properties,
absent from the Phase 2D database.

Two consequences follow, and both matter beyond this class:

1. Any conclusion of the form "v5100 lacks field X because the DB does not list it" is
   unsafe. The DB's `properties` table under-reports for at least `DayBase`, and
   `property_defaults` is empty entirely.
2. The code-level story is unaffected and remains confirmed: `SendPlayerToNextDay` reads
   `Days[NextDay].StartDayURL`, `AtPlayerHouse` reads
   `Days[CurrentDay].FinishedDayURL`, and `SendPlayerToJail` reads
   `Days[CurrentDay].JailURL`. Those reads were always visible in the bodies; what was
   missing was the matching declaration.

Per-day URL fields therefore exist on both v5100 and v1407-kizoky, and the GameInfo
precedence rule — prefer the per-day value, fall back to the class default — holds on both.

## 7. Travel URL Construction

A travel URL in v5100 has the shape:

```
MapName#ArrivalTag?peer
```

- `MapName` — the destination level. May omit the `.fuk` extension.
- `#ArrivalTag` — the tag of the `Telemarketer` anchor to arrive at.
- `?peer` — travel option; present on every stored Telepad URL.

`ParseLevelName` is confirmed to cut the URL at the first `#` **or** `?`, whichever comes
first, yielding the bare level name. This is read from the decompiled body and matches the
reference implementation.

Arrival placement is resolved by the engine, not by the pad: `FindPlayerStart` iterates
`AllActors(class'Teleporter', Tel)` and returns the first whose `Tag` matches the
`incomingName` supplied by the URL. This is the mechanism that turns `#ArrivalTag` into a
spawn location, and it is why `Telemarketer` (a `Keypoint` subclass) is the anchor class
rather than anything travel-specific.

`10_url_construction_evidence.csv` records 42 URL-handling functions with the evidence
actually available for each: 22 `CONFIRMED` (body present and a reference-declared signature
found), 20 `CORROBORATED` (body present, signature lost). Those 42 are drawn from the 365
functions in the world set whose bodies actually contain a travel token
(`03_travel_function_inventory.csv`). The 20 lost signatures are the
phase's main API-level limitation and are listed in §17.

`13_travel_call_edges.csv` records 76 call edges out of those functions: 55 resolve to a
`SELF` receiver and 21 are `UNRESOLVED_RECEIVER` (the callee is a token with no binding local
declaration). Only the 55 self-resolved edges support a structural claim; the 21 unresolved
ones are carried into `17_unresolved_items.csv` rather than guessed at.

---

## 8. Telepad and Linkpad

`Telepad extends Teleporter`, and the shipped map data confirms what the code implies.

Across 109 maps there are **539 travel actors**: 302 `Telepad`, 233 `Telemarketer`, and 4
`Linkpad`. Exactly **222 actors store a URL, and all 222 are Telepads**. No `Telemarketer`
stores a URL (it is an arrival anchor, not a source) and no `Linkpad` stores one.

That distribution is the architecture, stated as data:

| Class | Actors | With URL | Role |
|---|---|---|---|
| `Telepad` | 302 | 222 | travel source |
| `Telemarketer` | 233 | 0 | arrival anchor |
| `Linkpad` | 4 | 0 | passive, driven by a linked pad |

**`Telepad.Touch`** gates the transition: it requires `bEnabled`, requires
`Other.bCanTeleport && !Other.PreTeleport(self)`, requires the URL to contain `/` or `#`,
requires `ROLE_Authority` and `IsHumanControlled()`, and requires a live
`P2GameInfoSingle(Level.Game).TheGameState`. If `WillPlayerBeDivertedHome` is false it saves
nearby pawns and animal friends, then delegates to
`SendPlayerLevelTransition(PlayerController(PlayerPawn.Controller), URL, bRealLevelExit)`.

**`Linkpad.Touch` is an intentional stub** whose body states it must not be filled in. A
Linkpad therefore cannot be entered directly; it is driven by its linked Telepad and exists
to carry `SaveNearbyPawns` through to `MyLinkpad` before deferring to `Super`. All four
shipped Linkpad actors confirm this — each has `LinkpadTag = "lib-out"` and
`bRealLevelExit = false`, and none has a URL.

**Travel is cross-level in every observed case.** `08_level_transition_matrix.csv` contains
183 edges from 72 source maps to 65 target maps, and **zero self-loops**. This is
`CORROBORATED`, not `CONFIRMED`, as a general rule: it matches the reference comment that
pads are level exits, but 222 observations of a cross-level URL cannot prove an intra-level
case is impossible. The distinction is kept because intra-level teleport and level
transition are different mechanisms and must not be conflated.

Diagram: `diagrams/04_telepad_linkpad_flow.mmd`, `diagrams/03_player_travel_lifecycle.mmd`.

## 9. Trigger and Volume Systems

52 classes: 31 `TRIGGER`, 21 `VOLUME`. The two families are genuinely different, and
`P2TriggerVolume` is the interesting case because it is a **volume that behaves like a
trigger** — it extends `PhysicsVolume`, not `Trigger`.

Its handler bodies are confirmed to implement:

| Handler | Behaviour |
|---|---|
| `PawnEnteredVolume` | `IsRelevant` gate → `ReTriggerDelay` gate → `TriggerEvent(Event, self, Other.Instigator)` |
| `PawnLeavingVolume` | `UntriggerEvent` |
| `IsRelevant` | switches on `TriggerType`; case 5 = human-controlled pawn, case 0 = player pawn |
| `TimerPop`, `CheckTouchList` | deferred re-evaluation of the touch list |

`06_trigger_event_matrix.csv` records 61 handler implementations and derives effects from
tokens actually present in each body, never from the handler's name. Effect counts:

| Effect | Handlers |
|---|---|
| `NONE_DETECTED` | 29 |
| `FIRE_EVENT` | 13 |
| `ONE_SHOT_HANDLING` | 12 |
| `TOGGLE_ENABLED` | 12 |
| `RETRIGGER_DELAY` | 10 |
| `DESTROY` | 6 |
| `SPAWN` | 6 |
| `UNTIGGER_EVENT` | 3 |
| `STATE_CHANGE` | 2 |

The 29 `NONE_DETECTED` rows are reported rather than omitted: most handlers in this family
delegate to `Super` or return early, and pretending otherwise would overstate the system.

`DayTrigger extends TriggerSuper` is the day-aware variant: it holds an array of
`DayEvent{DayName, Event}` and, in `GameInfoIsNowValid()`, rewrites its own `Event` to the
entry whose `DayName` satisfies `P2GameInfoSingle(Level.Game).IsDay(...)`. `IsDay` compares
`GetCurrentDayBase().UniqueName ~= UniqueName`. This is how one trigger can fire different
events on different in-game days without any map edit.

Diagram: `diagrams/05_trigger_activation.mmd`.

## 10. Navigation Architecture

105 classes: 68 `MARKER`, 33 `NAVIGATION`, 4 `INTEREST`.

| Class | Base | Role |
|---|---|---|
| `NavigationPoint` | `Actor` | path network node |
| `PathNode` | `NavigationPoint` | raw path node |
| `InterestPoint` | `Keypoint` | pawn-interest anchor; `MaxAllowed = 1` |
| `QPoint` | `InterestPoint` | queueing: `UpdateTime = 2`, `DistToActive = 2048`, `MaxAllowed = 9` |
| `StandHerePoint` | `Keypoint` | plain walk-to marker |
| `DoorBufferPoint` | `Keypoint` | door clearance, `MaxAllowed = 2`, radius 256 |
| `MapPoint` | `Keypoint` | **map drawing only** |
| `QPathPoint` | `Keypoint` | queue path, no collision blocking |

The navigation and map systems are deliberately separate, and the separation is confirmed in
code: `MapScreen` uses `MapPoint` in exactly two places, `DrawTrailMarker` and
`FindMapPointPos`. `FindMapPointPos` matches a `MapPoint` tag against `MapPositions[]` and
logs "Can't find position for MapPoint with tag" on failure; `DrawTrailMarker` selects the
two nearest `MapPoint`s by squared XY distance.

**A map marker is not a destination.** Errand map markers are errand location textures
(`LocationTex`, `LocationX`, `locationY` on `ErrandBase`), not `MapPoint`s, and no
navigation class in the catalog reaches player-travel code. `07_navigation_class_catalog.csv`
records that per class in its `reaches_player_travel` column.

Diagram: `diagrams/07_navigation_relationships.mmd`.

## 11. Travel Inventory and State Transfer

Cross-level persistence is carried by inventory, and the mechanism is one line of
UnrealScript: `var travel`.

Four `TravelInv` subclasses exist. Each holds a payload declared `var travel`, so the
payload survives because the *object* survives — the item is in the player's inventory
across the transition.

| Class | Payload declaration | Declaration source |
|---|---|---|
| `PawnTravelInv` | `var travel FPSGameState.PersistentPawnInfo info;` | v1407-stp (CONFIRMED) |
| `DoorTravelInv` | `var travel array<GameState.PersistentDoorInfo> info;` | v1407-kizoky (CORROBORATED) |
| `TriggerTravelInv` | `var travel array<GameState.PersistentTriggerInfo> info;` | v1407-kizoky (CORROBORATED) |
| `WindowTravelInv` | `var travel array<GameState.PersistentWindowInfo> info;` | v1407-kizoky (CORROBORATED) |

Three of the four declarations come from kizoky only, because those classes are absent from
the stp tree. They are therefore `CORROBORATED` rather than `CONFIRMED`, and
`09_cross_level_state_transfer.csv` records the supplying repository per row so the weaker
provenance is visible.

The write/read cycle is confirmed in `P2GameInfoSingle`:

- `PreLevelChange` collects persistent doors (`Health > 0`, `bHidden`), "Broken" windows and
  triggered `ATMTrigger` actors, plus weapon group/offset and clothing state.
- `PostTravel` handles the day-change block, calls `GameInfoIsNowValid()`, then
  `TheGameState.PostLevelChange(...)`, restores day and errands, and calls
  `RestoreAllTeleportedPawns`.
- `GameState` itself travels as an inventory item, which is why game-wide state needs no
  separate serialisation path.

`09b_travel_state_writers.csv` lists the 12 functions that reference these classes.

Diagram: `diagrams/06_cross_level_state_transfer.mmd`, `diagrams/02_level_startup_lifecycle.mmd`.

---

## 12. Errand and Day Integration

Errands reach the travel system through a URL carried on the goal, not through a special
"errand travel" code path.

`ErrandBase.CheckForCompletion` iterates `Goals[]` and, on a completion, reads
`Goals[i].SendPlayerURL` (falling back to the errand-level `SendPlayerURL`), sets
`CompletionTrigger = Goals[i].TriggerOnCompletionTag`, and optionally records haters,
activates a follow-on errand and unlocks an achievement. `P2GameInfoSingle.CheckForErrandCompletion`
then adopts that URL into `SendToURL` and, when the day is a weekend, sets
`bCrossOutErrandDuringLoad` and calls `SendPlayerTo(ThisPlayer, SendToURL)`; otherwise it
calls `DisplayMapCrossOut` instead.

`11_day_errand_integration.csv` records 32 rows. Its `ERRAND_GOAL_FIELD` row confirms
`ErrandGoalTag.UniqueTag` as the goal field read by that loop; its `DAY_BASE_FIELD` row
records that `DayBase` had no URL property *in the extraction* — corrected in §6.

Day-level URL selection is confirmed at the call sites:

| Function | URL read |
|---|---|
| `SendPlayerToNextDay` | `Days[NextDay].StartDayURL`, else `StartNextDayURL` |
| `AtPlayerHouse` | `Days[CurrentDay].FinishedDayURL`, else `FinishedDayURL` |
| `SendPlayerToJail` | `Days[CurrentDay].JailURL` + cell number + `"?peer"` |
| `SendPlayerToFirstDay` | `StartFirstDayURL` |

`SetDay` is a debug cheat only: it requires `GetPlayer().DebugEnabled()`. Moving backwards
wipes inventory and calls `SetAllErrandsUnComplete`; moving forwards calls
`SetTodaysErrandsComplete`.

Diagram: `diagrams/08_errand_day_integration.mmd`.

## 13. SendPlayerTo Caller Analysis

This section corrects a labelling defect in `11_day_errand_integration.csv`.

That artifact's `ERRAND_TO_TRAVEL_CALL` category was produced by searching bodies for the
token `SendPlayerTo(`. That finds **all** `SendPlayerTo` callers, not errand-related ones. The
category name asserted a relationship the detection rule never tested. Left uncorrected it
would have implied that `ArcadePointPlus`, `AWPGameInfo` and the load/save/quit paths are
errand-driven, which is false.

Two corrected artifacts replace it. Nothing was discarded:

- `21_sendplayer_to_callers.csv` — **all 30 callers**, categorised `SEND_PLAYER_TO_CALLER`.
  Each row carries the errand-evidence and day-evidence tokens actually found in its body.
- `22_errand_confirmed_travel.csv` — **8 callers** with direct errand evidence, categorised
  `ERRAND_CONFIRMED_TRAVEL`.

The 8 errand-confirmed callers:

| Class | Function |
|---|---|
| `P2GameInfoSingle` | `AtPlayerHouse` |
| `P2GameInfoSingle` | `CheckForErrandCompletion` |
| `P2GameInfoSingle` | `SendPlayerTo` |
| `P2GameInfoSingle` | `SendPlayerToFirstDay` |
| `P2GameInfoSingle` | `SetDay` |
| `PLGameInfo` | `CheckForErrandCompletion` (×2, two packages) |
| `TWPGameInfo` | `CheckForErrandCompletion` |

The 22 excluded callers are excluded on evidence, and their day-evidence tokens are recorded
so the reasoning is auditable. Several are day-driven rather than errand-driven and carry
day tokens but no errand tokens:

| Caller | Day evidence | Why not errand |
|---|---|---|
| `SendPlayerToNextDay` | `StartDayURL`, `StartNextDayURL`, `NextDay` | day progression |
| `SendPlayerToJail` | `JailURL`, `JailCellNumber` | jail, not errand completion |
| `StartGame` | `StartFirstDayURL` | campaign start |
| `WarpToDay` | `NextDay`, `bChangeDayPostTravel` | debug warp |
| `SendPlayerLevelTransition` | `FinishedDayURL` | generic transition |
| `ArcadePointPlus`, `AWPGameInfo`, `Goto`, `LoadGame`, `LoadCustomMap`, `QuitGame`, `ChangeDude`, `EndOfGame` (×5) | none | unrelated systems |

`P2GameInfoSingle.SendPlayerTo` appears in the errand-confirmed set because its body really
does branch on errand state (`DisplayMapCrossOut`, `ErrandCompleted`, `bCrossOutErrandDuringLoad`).
That is a genuine coupling, not a name match.

## 14. Missing Retail Map Targets

Three GameInfo defaults name maps that are **not present in the inspected retail `Maps`
directory**:

| Class | Property | Value |
|---|---|---|
| `AWGameSP` | `StartNextDayURL` | `custest.fuk` |
| `GameSinglePlayerDemo` | `StartFirstDayURL` | `Suburbs-demo.fuk` |
| `GameSinglePlayerDemo` | `StartNextDayURL` | `Suburbs-demo.fuk` |

These are recorded as `UNKNOWN` confidence in `19_gameinfo_url_defaults.csv`. They were not
mapped to a near-miss filename, not dropped, and not silently repaired.

**What this does and does not mean.** It means that on this installation, `AWGameSP`'s
second-day default and the demo's start/next-day defaults point at files the retail `Maps`
directory does not contain. It does **not** mean those files never existed in any
distribution. `AWGameSP` is the Apocalypse Weekend GameInfo and `GameSinglePlayerDemo` is the
demo GameInfo; both may legitimately expect content not installed here, and a demo build's
maps would not be expected in a retail install.

To keep the distinction sharp, five different questions are answered separately throughout
the artifacts, and they are not interchangeable:

| Question | Artifact | Answer for `custest.fuk` |
|---|---|---|
| Is it referenced in code? | `02_map_level_catalog.csv` | no (not in inventory at all) |
| Is it stored as a travel URL? | `04_destination_catalog.csv` | no |
| Does the file exist in retail `Maps`? | `02_map_level_catalog.csv` | no |
| Is it a strong code reference? | `02_map_level_catalog.csv` | no |
| Is it a confirmed reachable destination? | `19_gameinfo_url_defaults.csv` | no — `UNKNOWN` |

By contrast, all 222 stored Telepad URLs *do* resolve to present map files, so the missing
targets are confined to GameInfo defaults and do not affect the map-data travel network.

## 15. Cross-Version Differences

`14_cross_version_class_comparison.csv` compares all 391 world classes against both reference
trees, by `(package, class-name)` pair, case-insensitively.

| Label | Classes |
|---|---|
| `VERIFIED_CONSERVED` | 239 |
| `KIZOKY_ONLY` | 115 |
| `V5100_ONLY` | 37 |
| `VERIFIED_CHANGED` | 0 |
| `STP_ONLY` | 0 |

`KIZOKY_ONLY` is expected: kizoky is a superset tree carrying the Apocalypse Weekend and
ED/AW classes, and `PLInventory`, `PLFX`, `PLPawns`, `PLGame` are absent from both repos
entirely (recorded as `UNCOMPARABLE` where applicable).

The 37 `V5100_ONLY` classes appear in neither reference tree. This is reported as
`INFERRED`: absence in a reference tree means the reference build lacks that source, not that
v5100 gameplay lacks the behaviour.

`VERIFIED_CHANGED` is 0 because this comparison is a presence/signature comparison over
function-name sets, **not** a byte-level source diff. No claim of "unchanged behaviour" is
made or implied anywhere in this phase.

The one substantive cross-version finding is §6, and it inverted the expected direction: the
`DayBase` URL fields are present in v5100 and in kizoky, and the apparent v5100 absence was
an extraction gap. That is why `VERIFIED_REMOVED` is 0 in
`20_daybase_version_field_comparison.csv`.

---

## 16. Evidence and Confidence

`16_confidence_ledger.csv` holds 15 load-bearing claims. Confidence describes the strength of
the evidence, and each row names the reason the claim is no stronger.

| Claim | Confidence |
|---|---|
| World class set is complete for structural roots | CONFIRMED |
| Shipped map inventory is complete | CONFIRMED |
| Telepad destinations | CONFIRMED |
| Cross-level state survives via travel inventory | CONFIRMED |
| Errand completion can trigger travel | CONFIRMED |
| Trigger → travel coupling | CONFIRMED |
| Day progression destinations | CONFIRMED |
| v5100 `DayBase` declares the three day-URL fields as `Str` | CONFIRMED |
| 6 `DayBase` properties missing from the Phase 2D extraction | CONFIRMED |
| Travel is always cross-level | CORROBORATED |
| Travel API signatures | INFERRED |
| v5100 classes absent from both reference trees | INFERRED |
| Name-pattern classes are real world classes | INFERRED |
| A level is reachable | UNKNOWN |
| Function-call graph completeness | UNKNOWN |

Three ledger entries deserve emphasis because they are the ones most likely to be
overstated:

- **"A level is reachable" is UNKNOWN.** Only 1 of 109 maps has a strong code reference and
  2 have weak mentions. Reachability is asserted only from stored URLs (§8) and GameInfo
  defaults (§5), never from a name appearing in code.
- **"Travel is always cross-level" is CORROBORATED, not CONFIRMED.** 222 cross-level URLs and
  0 same-level URLs is consistent with the reference note that pads are level exits, but it
  cannot prove an intra-level case is impossible.
- **"Cross-level state survives via travel inventory" is CONFIRMED** at the mechanism level
  (`var travel` declarations plus the write/read cycle), but only 1 of the 4 declarations is
  confirmed against stp; the other 3 are kizoky-corroborated (§11).
- **The two `DayBase` claims are CONFIRMED from the shipped package object table**, and they
  cut in opposite directions: the fields exist (§6), *and* the database is missing them. The
  second claim is the one that constrains future work — it means the DB's `properties` table
  cannot be used to argue absence for this class.

**Classification rules used throughout.** CONFIRMED requires a body or shipped-data value we
read directly. CORROBORATED requires a body plus a consistent but non-identical second
source. INFERRED covers structural inference without a direct body read. UNKNOWN covers
anything the evidence does not settle. `__NFUN_*` macros were never treated as confirmed
ordinary calls, and virtual/dynamic dispatch is reported as unresolved rather than resolved.

## 17. Unresolved Questions

`17_unresolved_items.csv` — 5479 rows, all `UNKNOWN`:

| Item kind | Rows | What is unresolved |
|---|---|---|
| `nfun_macro` | 5438 | `__NFUN_nnn__` macro names carry no recoverable semantics |
| `unresolved_receiver` | 21 | call token present, no local declaration binds it |
| `lost_signature` | 20 | parameter list absent from the decompiled body and from any reference source |

Open questions, stated as questions rather than answered by guesswork:

1. **Do any two shipped maps form a round-trip pair?** The transition matrix has 183 edges;
   reverse-edge analysis was not attempted, so "the player can always return" is unproven.
2. **Which `DayBase` record is active on which day?** The per-day URL fields exist (§6), but
   the shipped per-day *values* live in GameInfo inline defaults that were not extracted.
3. **Is any intra-level teleport reachable in practice?** No stored URL is same-level, but
   the negative is not a proof (§8).
4. **What does `?peer` change?** It appears on all 222 URLs; its consumer was not traced.
5. **`Linkpad` intent.** The class is a documented stub, so its purpose is inferred from the
   four shipped instances and its `SaveNearbyPawns` chain, not from a working code path.

## 18. Technical Limitations

These bound what the phase can claim.

1. **Parameter lists are lost in decompiled bodies.** `function SendPlayerTo()` decompiles
   with an empty parameter list while callers pass three arguments. Every call signature in
   this phase therefore comes from a reference source, and 20 of 42 URL functions have no
   recoverable signature at all (`10_url_construction_evidence.csv`).
2. **`Postal2Game` has no DB inheritance rows.** All 136 classes needed parents recovered from
   declaration headers or reference trees; the supplying source is recorded per edge.
3. **The `properties` table under-reports.** `DayBase` is missing 6 real properties (§6), and
   `property_defaults` is empty, so no default value in this report was read from the DB.
4. **`function_calls` is empty.** Every call edge comes from parsing source, and `__NFUN_*`
   remains unresolved, so the call graph is incomplete by construction.
5. **The decompiled class headers are often stubs.** 109 of 135 files carry a
   `defaultproperties` block, but only 11 carry `var` declarations, and 59 contain an empty
   `function ();` stub. `DayBase.uc` is one of the stubs.
6. **`obj get` cannot prove absence.** UELib exposes only explicitly-serialised properties, so
   a "no property of the name" reply means "not overridden", not "not declared". This is the
   exact trap that produced the original DayBase error.
7. **Cross-version comparison is not a source diff.** It compares presence and function-name
   sets. `VERIFIED_CHANGED = 0` means no changed signatures were detected, not that no
   behaviour changed.
8. **Map inspection covers only Telepad/Linkpad/Telemarketer and URL properties.** Other
   travel-adjacent actor types in map data were not enumerated.

## 19. Final Conclusions

1. **Level travel in v5100 is declarative.** Destinations are stored strings — in Telepad
   actors inside `.fuk` files and in GameInfo class defaults — and the code exists to carry
   them, not to compute them. 222 stored URLs across 72 maps, all resolving to present files.
2. **Retail single-player starts at `suburbs-3`**, read from the shipped `GameSinglePlayer`
   defaults. This is a build value, not an inference.
3. **Travel is cross-level in every observed case** (183 edges, 0 self-loops), classified
   `CORROBORATED` because the negative cannot be proven from observation alone.
4. **Arrival placement is engine-resolved.** `#Tag` in the URL is matched against Teleporter
   tags by `FindPlayerStart`; `Telemarketer` is the anchor class, and it never stores a URL.
5. **`Linkpad` is passive by design.** Its `Touch` is an explicit stub, and all four shipped
   instances carry no URL.
6. **Cross-level state survives through inventory.** `TravelInv` subclasses hold `var travel`
   payloads, so persistence is a consequence of object lifetime rather than a separate save
   path. `GameState` itself travels as an inventory item.
7. **Triggers and navigation are separate from travel.** No navigation class reaches player
   travel code; `MapPoint` is used only for map drawing, so a map marker is not a destination.
8. **The DayBase cross-version conclusion was wrong and is now corrected.** All three day-URL
   fields exist on v5100 `DayBase` as `Str` properties; 6 properties were missing from the
   Phase 2D extraction. This is an extraction gap, and it invalidates any "field absent
   because the DB lacks it" reasoning for this class.
9. **Three GameInfo defaults point at maps absent from this retail install**
   (`custest.fuk`, `Suburbs-demo.fuk`). This is scoped to the inspected installation and is
   not a claim about any distribution's contents.
10. **Two claims remain UNKNOWN and should stay that way**: general level reachability, and
    call-graph completeness. Both are limited by missing DB tables and unresolved `__NFUN_*`
    macros rather than by lack of effort.

**Deliverables:** 22 numbered artifacts and 8 Mermaid diagrams in
`analysis/phase2f/world_level/`. Validation: `18_validation_checks.csv` (11/11 PASS) and
`final_validation.md`.
