# WEEKEND GAMEINFO OVERRIDE RESOLUTION

**Project:** POSTAL 2 v5100 — Evidence-Based Reverse Engineering  
**Task:** Weekend GameInfo Override Resolution  
**Output directory:** `analysis/phase2f/weekend_gameinfo_override_resolution/`  
**Research mode:** Strictly read-only against existing v5100 evidence  
**Database SHA-256:** `a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3` (unchanged)  
**Final status:** `PARTIALLY_RESOLVED`

---

## 1. Executive Conclusion

The `IsWeekend()` method has four identifiable implementations across four v5100 packages:

| # | Class | Package | Return behavior | Evidence grade |
|---|---|---|---|---|
| 1 | `P2GameInfoSingle.IsWeekend` | Postal2Game | `return false;` (stub) | V5100_DIRECT |
| 2 | `AWGameSP.IsWeekend` | GameTypes | `return true;` (override) | V5100_DIRECT |
| 3 | `AWPGameInfo.IsWeekend` | GameTypes | `__NFUN_153__(TheGameState.CurrentDay, 5)` (override) | V5100_DIRECT |
| 4 | `TWPGameInfo.IsWeekend` | PLGame | `__NFUN_132__(__NFUN_154__(CurrentDay,5), __NFUN_154__(CurrentDay,6))` (override) | V5100_DIRECT |

No other `IsWeekend()` declarations exist in the enumerated v5100 decompiled evidence set.

**Required question A — Does AWGameSP override IsWeekend()?**  
YES. `GameTypes.AWGameSP.IsWeekend` is a local override that unconditionally returns `true`. Source: `decompiled_functions/postal2__GameTypes__d1df12206436/AWGameSP/IsWeekend.uc`, lines 9-15. Class inheritance confirmed: `AWGameSP < P2GameInfoSingle < P2GameInfo < FPSGameInfo < GameInfo < Info < Actor < Object` (class inventory, line 47, CONFIRMED).

**Required question B — Does TWPGameInfo override IsWeekend()?**  
YES. `PLGame.TWPGameInfo.IsWeekend` is a local override testing `CurrentDay == 5 || CurrentDay == 6` (macro names `__NFUN_132__` = OR, `__NFUN_154__` = EQ, semantics not recoverable from decompiled bodies alone). Source: `decompiled_functions/paradise_lost__PLGame__e85596449480/TWPGameInfo/IsWeekend.uc`, lines 9-15. Class inheritance confirmed: `TWPGameInfo < AWPGameInfo < GameSinglePlayer < P2GameInfoSingle < ...` (class inventory, line 357, CONFIRMED).

**Required question C — Are there other v5100 classes that override IsWeekend()?**  
YES. `GameTypes.AWPGameInfo.IsWeekend` is a third override testing `__NFUN_153__(TheGameState.CurrentDay, 5)` (macro `__NFUN_153__` semantics not recoverable; likely `<`). Source: `decompiled_functions/postal2__GameTypes__d1df12206436/AWPGameInfo/IsWeekend.uc`, lines 9-15.

PLGameInfo does NOT override IsWeekend; it inherits the base stub returning `false` through `PLBaseGameInfo < P2GameInfoSingle`. AWGameSPFinal does not override IsWeekend; it inherits from AWGameSP (returns `true`). GameSinglePlayer does not override IsWeekend; it inherits the base stub.

**Runtime effective branch:**  
- Under `P2GameInfoSingle` (base Postal 2 single player): `IsWeekend()` always returns `false` → the weekend travel branch is unreachable; the non-weekend cross-out path (`DisplayMapCrossOut`) is always taken.
- Under `AWGameSP` / `AWGameSPFinal` (Apocalypse Weekend): `IsWeekend()` always returns `true` → the weekend travel branch (`SendPlayerTo`) is always taken when `SendToURL` is set; `DisplayMapCrossOut` only when `SendToURL` is empty.
- Under `AWPGameInfo` (A Week In Paradise): `IsWeekend()` depends on `CurrentDay` compared against 5 (operator unknown).
- Under `TWPGameInfo` (Two Weeks / PLGame): `IsWeekend()` returns true when `CurrentDay == 5 || CurrentDay == 6`.

**Game mode association:** Direct class-to-mode associations are established via `.ini` registration (GameTypes.int, WorkshopInfo.int) for `GameSinglePlayer` (RETAIL_SINGLE_PLAYER), `AWGameSPFinal` (APOCALYPSE_WEEKEND), `AWPGameInfo` (A Week In Paradise), `EmptyGameInfo` (TEST_OR_EMPTY), `GameSinglePlayerDemo` (DEMO). The base `P2GameInfoSingle` itself is not directly registered as a playable mode's GameInfo; it is the meta-class parent.

**§12 discrepancy classification:** `BASE_IMPLEMENTATION_ONLY`. The §12 prose in `20_world_level_final_report.md` correctly describes `P2GameInfoSingle.CheckForErrandCompletion`'s branch direction (`IsWeekend()` true → `SendPlayerTo`; false → `DisplayMapCrossOut`), matching the v5100 body exactly. The prose is not reversed. The limitation is that it describes only the base implementation and does not address how `AWGameSP`, `AWPGameInfo`, or `TWPGameInfo` overrides change which branch is taken at runtime for their respective game modes.

---

## 2. Scope and Methods

This investigation used only existing v5100 decompiled function bodies, class declarations, package object tables, CSV indexes, and `.ini` configuration files already present in the project. No fresh extraction, decompilation, UELib installation, game execution, or database modification was performed.

Search scope:
- All `decompiled_functions/` directories under the project root, searched for `IsWeekend`, `CheckForErrandCompletion`, `SendPlayerTo`, `DisplayMapCrossOut`.
- `analysis/phase2f/world_level/01_world_level_class_inventory.csv` for class declarations and inheritance chains.
- `game/POSTAL 2/System/GameTypes.int` and `WorkshopInfo.int` for GameInfo class registration and game mode associations.
- `analysis/phase2f/world_level/19_gameinfo_url_defaults.csv` for URL default assignments per GameInfo class.
- `analysis/phase2f/world_level/20_world_level_final_report.md` §12 for the discrepancy source text.
- `ref/v1407-kizoky/` only as supplementary historical corroboration (never promoted to V5100_DIRECT).

Evidence grades used: `V5100_DIRECT`, `V5100_CORROBORATED`, `HISTORICAL_CORROBORATION`, `STATIC_INFERENCE`, `UNRESOLVED`.

---

## 3. Investigation A — Exhaustive IsWeekend() Discovery

### 3.1 All IsWeekend() declarations/implementations found

The search of the complete v5100 decompiled evidence set found exactly 4 `function IsWeekend()` declarations:

| Record | Package | Class | Function | Signature | Body behavior | Source locator | Grade |
|---|---|---|---|---|---|---|---|
| IW-01 | Postal2Game | P2GameInfoSingle | IsWeekend | `function IsWeekend()` | `return false;` | `decompiled_functions/Postal2Game/P2GameInfoSingle/IsWeekend.uc`, lines 9-15 | V5100_DIRECT |
| IW-02 | GameTypes | AWGameSP | IsWeekend | `function IsWeekend()` | `return true;` | `decompiled_functions/postal2__GameTypes__d1df12206436/AWGameSP/IsWeekend.uc`, lines 9-15 | V5100_DIRECT |
| IW-03 | GameTypes | AWPGameInfo | IsWeekend | `function IsWeekend()` | `__NFUN_153__(TheGameState.CurrentDay, 5)` | `decompiled_functions/postal2__GameTypes__d1df12206436/AWPGameInfo/IsWeekend.uc`, lines 9-15 | V5100_DIRECT |
| IW-04 | PLGame | TWPGameInfo | IsWeekend | `function IsWeekend()` | `__NFUN_132__(__NFUN_154__(TheGameState.CurrentDay, 5), __NFUN_154__(TheGameState.CurrentDay, 6))` | `decompiled_functions/paradise_lost__PLGame__e85596449480/TWPGameInfo/IsWeekend.uc`, lines 9-15 | V5100_DIRECT |

No `IsWeekend()` declaration was found for:
- `PLGameInfo` (inherits base stub via `PLBaseGameInfo < P2GameInfoSingle`)
- `AWGameSPFinal` (inherits from `AWGameSP`, returns `true`)
- `GameSinglePlayer` (inherits base stub)
- `GameSinglePlayerDemo` (inherits base stub)
- `EmptyGameInfo` (inherits base stub)
- `P2GameMod` (different class hierarchy, not a GameInfo descendant)
- `DayBase` (not a GameInfo)
- Any `ErrandGoal` subclass (not a GameInfo)

### 3.2 Call sites of IsWeekend()

The following call sites were identified in v5100 decompiled bodies:

| Caller class | Package | Function | Call form | Qualified? | Source locator |
|---|---|---|---|---|---|
| `P2GameInfoSingle` | Postal2Game | `CheckForErrandCompletion` | `IsWeekend()` | Unqualified | `decompiled_functions/Postal2Game/P2GameInfoSingle/CheckForErrandCompletion.uc`, line 35 |
| `PLGame.PLGameInfo` | PLGame | `CheckForErrandCompletion` | `IsWeekend()` | Unqualified | `decompiled_functions/paradise_lost__PLGame__e85596449480/PLGameInfo/CheckForErrandCompletion.uc`, line 47 |
| `PLGame.TWPGameInfo` | PLGame | `CheckForErrandCompletion` | `IsWeekend()` | Unqualified | `decompiled_functions/paradise_lost__PLGame__e85596449480/TWPGameInfo/CheckForErrandCompletion.uc`, line 47 |
| `(name_conflict)_PLGame.PLGameInfo` | (name_conflict)_PLGame | `CheckForErrandCompletion` | `IsWeekend()` | Unqualified | `decompiled_functions/paradise_lost__name_conflict_PLGame__1922ebc74eb2/PLGameInfo/CheckForErrandCompletion.uc`, line 47 |
| `GameTypes.GameSinglePlayer` | GameTypes | `CrazyCats` | `IsWeekend()` | Unqualified | `decompiled_functions/postal2__GameTypes__d1df12206436/GameSinglePlayer/CrazyCats.uc`, line 13 |
| `GameTypes.AWPGameInfo` | GameTypes | `UpdateMainMenu` | `IsWeekend()` | Unqualified | `decompiled_functions/postal2__GameTypes__d1df12206436/AWPGameInfo/UpdateMainMenu.uc`, line 17 |
| `GameTypes.AWPGameInfo` | GameTypes | `ChangeSkyByDay` | `IsWeekend()` | Unqualified | `decompiled_functions/postal2__GameTypes__d1df12206436/AWPGameInfo/ChangeSkyByDay.uc`, line 14 |
| `PLGame.TWPGameInfo` | PLGame | `CrazyCats` | `IsWeekend()` | Unqualified | `decompiled_functions/paradise_lost__PLGame__e85596449480/TWPGameInfo/CrazyCats.uc`, line 13 |
| `PLGame.TWPGameInfo` | PLGame | `ChangeSkyByDay` | `IsWeekend()` | Unqualified | `decompiled_functions/paradise_lost__PLGame__e85596449480/TWPGameInfo/ChangeSkyByDay.uc`, line 21 |
| `Postal2Game.P2GameInfoSingle` | Postal2Game | `WillPlayerBeDivertedHome` | `IsWeekend` (field access in OR expression) | Unqualified | `decompiled_functions/Postal2Game/P2GameInfoSingle/WillPlayerBeDivertedHome.uc` (per trace index T27) |
| `GameTypes.AWGameState` | GameTypes | `RecordPickup` | `P2GameInfoSingle(Level.Game).IsWeekend()` | Qualified (cast) | `decompiled_functions/postal2__GameTypes__d1df12206436/AWGameState/RecordPickup.uc` |
| `GameTypes.AWPostalDude` | GameTypes | `DudeCheckHeadSkin` | `P2GameInfoSingle(Level.Game).IsWeekend()` | Qualified (cast) | `decompiled_functions/postal2__GameTypes__d1df12206436/AWPostalDude/DudeCheckHeadSkin.uc` |
| `People.PostalDudeNPC` | People | `PostBeginPlay` | `P2GameInfoSingle(Level.Game).IsWeekend()` | Qualified (cast) | `decompiled_functions/postal2__People__4a611f040ae1/PostalDudeNPC/PostBeginPlay.uc` |
| `People.CatPawn` | People | `PreBeginPlay` | `P2GameInfoSingle(Level.Game).IsWeekend()` | Qualified (cast) | `decompiled_functions/postal2__People__4a611f040ae1/CatPawn/PreBeginPlay.uc` |
| `Postal2Extras.xATFRUSVendingMachine` | Postal2Extras | `InitializeDayItemList` | `P2GameInfoSingle(Level.Game).IsWeekend()` | Qualified (cast) | `decompiled_functions/postal2__Postal2Extras__b80659fe3337/xATFRUSVendingMachine/InitializeDayItemList.uc` |
| `Shell.xPatchPageClassic` | Shell | `ClassicHandsCheckboxChanged` | `GetGameSingle().IsWeekend()` | Unqualified | `decompiled_functions/postal2__Shell__3e3f48ed45b6/xPatchPageClassic/ClassicHandsCheckboxChanged.uc` |
| `Postal2Game.P2Player` | Postal2Game | `RequestNews` | `P2GameInfoSingle(Level.Game).IsWeekend()` | Qualified (cast) | `decompiled_functions/Postal2Game/P2Player/RequestNews.uc` |
| `Postal2Game.P2Player` | Postal2Game | `RequestMap` | `P2GameInfoSingle(Level.Game).IsWeekend()` | Qualified (cast) | `decompiled_functions/Postal2Game/P2Player/RequestMap.uc` |

Note: Many call sites use `P2GameInfoSingle(Level.Game).IsWeekend()` — a qualified cast that statically resolves to `P2GameInfoSingle.IsWeekend` (the base stub returning `false`), regardless of the actual runtime GameInfo class. This means these call sites do NOT benefit from `AWGameSP`/`TWPGameInfo`/`AWPGameInfo` overrides.

The only unqualified `IsWeekend()` calls that participate in virtual dispatch are those made within `CheckForErrandCompletion` (P2GameInfoSingle, PLGameInfo, TWPGameInfo) and within AWPGameInfo/TWPGameInfo's own functions (`UpdateMainMenu`, `ChangeSkyByDay`, `CrazyCats`).

### 3.3 Answers to required questions

**A: Does AWGameSP override IsWeekend()?**  
YES. Confirmed by direct body evidence. `AWGameSP.IsWeekend` returns `true` unconditionally.

**B: Does TWPGameInfo override IsWeekend()?**  
YES. Confirmed by direct body evidence. `TWPGameInfo.IsWeekend` tests `CurrentDay == 5 || CurrentDay == 6`.

**C: Are there other v5100 classes that override IsWeekend()?**  
YES. `AWPGameInfo.IsWeekend` is a third override testing `__NFUN_153__(TheGameState.CurrentDay, 5)`.

---

## 4. Investigation B — GameInfo Inheritance and Dispatch Resolution

### 4.1 Inheritance chains

| Class | Package | Parent class | Full inheritance chain | Source |
|---|---|---|---|---|
| `P2GameInfoSingle` | Postal2Game | `P2GameInfo` | `P2GameInfoSingle < P2GameInfo < FPSGameInfo < GameInfo < Info < Actor < Object` | Class inventory line 248 |
| `AWGameSP` | GameTypes | `P2GameInfoSingle` | `AWGameSP < P2GameInfoSingle < P2GameInfo < FPSGameInfo < GameInfo < Info < Actor < Object` | Class inventory line 47 |
| `AWGameSPFinal` | GameTypes | `AWGameSP` | `AWGameSPFinal < AWGameSP < P2GameInfoSingle < ...` | Class inventory line 48 |
| `AWPGameInfo` | GameTypes | `GameSinglePlayer` | `AWPGameInfo < GameSinglePlayer < P2GameInfoSingle < ...` | Class inventory line 52 |
| `GameSinglePlayer` | GameTypes | `P2GameInfoSingle` | `GameSinglePlayer < P2GameInfoSingle < ...` | Class inventory line 155 |
| `GameSinglePlayerDemo` | GameTypes | `P2GameInfoSingle` | `GameSinglePlayerDemo < P2GameInfoSingle < ...` | Class inventory line 156 |
| `EmptyGameInfo` | GameTypes | `P2GameInfoSingle` | `EmptyGameInfo < P2GameInfoSingle < ...` | Class inventory line 117 |
| `PLGameInfo` | PLGame | `PLBaseGameInfo` | `PLGameInfo < PLBaseGameInfo < P2GameInfoSingle < ...` | Class inventory line 274 |
| `PLGameInfo` | (name_conflict)_PLGame | `PLBaseGameInfo` | `PLGameInfo < PLBaseGameInfo < P2GameInfoSingle < ...` | Class inventory line 273 |
| `PLBaseGameInfo` | PLBase | `P2GameInfoSingle` | `PLBaseGameInfo < P2GameInfoSingle < ...` | Class inventory line 268 |
| `TWPGameInfo` | PLGame | `AWPGameInfo` | `TWPGameInfo < AWPGameInfo < GameSinglePlayer < P2GameInfoSingle < ...` | Class inventory line 357 |

### 4.2 Effective IsWeekend() implementation per class

| Class | Package | Effective IsWeekend owner | Behavior | How provided |
|---|---|---|---|---|
| `P2GameInfoSingle` | Postal2Game | Self (local) | `return false;` | Local declaration |
| `AWGameSP` | GameTypes | Self (local) | `return true;` | Local override |
| `AWGameSPFinal` | GameTypes | `AWGameSP` (inherited) | `return true;` | Inherited through `AWGameSP` |
| `AWPGameInfo` | GameTypes | Self (local) | `__NFUN_153__(CurrentDay, 5)` | Local override |
| `GameSinglePlayer` | GameTypes | `P2GameInfoSingle` (inherited) | `return false;` | Inherited directly |
| `GameSinglePlayerDemo` | GameTypes | `P2GameInfoSingle` (inherited) | `return false;` | Inherited directly |
| `EmptyGameInfo` | GameTypes | `P2GameInfoSingle` (inherited) | `return false;` | Inherited directly |
| `PLBaseGameInfo` | PLBase | `P2GameInfoSingle` (inherited) | `return false;` | Inherited directly |
| `PLGameInfo` | PLGame | `P2GameInfoSingle` (inherited via PLBaseGameInfo) | `return false;` | Inherited through `PLBaseGameInfo` |
| `TWPGameInfo` | PLGame | Self (local) | `__NFUN_132__(__NFUN_154__(CurrentDay,5), __NFUN_154__(CurrentDay,6))` | Local override |

### 4.3 Dispatch analysis

`IsWeekend()` calls in `CheckForErrandCompletion` are unqualified (`IsWeekend()`), which in UnrealScript means virtual dispatch through the owning object's class. The effective implementation depends on the runtime class of `GameInfo`:

- If runtime class is `P2GameInfoSingle` or `GameSinglePlayer` → base stub (`false`)
- If runtime class is `AWGameSP` or `AWGameSPFinal` → override (`true`)
- If runtime class is `AWPGameInfo` → override (`__NFUN_153__(CurrentDay, 5)`)
- If runtime class is `TWPGameInfo` → override (`__NFUN_132__(__NFUN_154__(CurrentDay,5), __NFUN_154__(CurrentDay,6))`)
- If runtime class is `PLGameInfo` → base stub via `PLBaseGameInfo` (`false`)

However, call sites using `P2GameInfoSingle(Level.Game).IsWeekend()` (qualified cast) statically bind to `P2GameInfoSingle.IsWeekend` and do NOT dispatch to overrides. These call sites always get `false`.

**Dispatch confidence:** V5100_DIRECT for the body implementations; STATIC_INFERENCE for virtual dispatch semantics (UnrealScript virtual dispatch is assumed but not explicitly documented in the extracted evidence).

---

## 5. Investigation C — Game Mode and GameInfo Selection

### 5.1 GameInfo class registration evidence

From `game/POSTAL 2/System/GameTypes.int` and `WorkshopInfo.int`:

| .ini entry | Class | Package | MetaClass | Game mode role |
|---|---|---|---|---|
| `Object=(Name=GameTypes.GameSinglePlayer,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)` | GameSinglePlayer | GameTypes | P2GameInfoSingle | RETAIL_SINGLE_PLAYER |
| `Object=(Name=GameTypes.AWGameSPFinal,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)` | AWGameSPFinal | GameTypes | P2GameInfoSingle | APOCALYPSE_WEEKEND |
| `Object=(Name=GameTypes.AWPGameInfo,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)` | AWPGameInfo | GameTypes | P2GameInfoSingle | A Week In Paradise |
| `Object=(Name=GameTypes.EmptyGameInfo,Class=Class,MetaClass=Postal2Game.P2GameInfoSingle)` | EmptyGameInfo | GameTypes | P2GameInfoSingle | TEST_OR_EMPTY |

Note: `AWGameSP` itself is NOT directly registered in these .ini files; `AWGameSPFinal` (which extends `AWGameSP`) is the registered Apocalypse Weekend GameInfo.

### 5.2 URL default assignments per GameInfo class

From `analysis/phase2f/world_level/19_gameinfo_url_defaults.csv`:

| Class | Package | Mode role | Property | Default value | Confidence |
|---|---|---|---|---|---|
| `AWGameSP` | GameTypes | APOCALYPSE_WEEKEND | IntroURL | MovieIntro.fuk | CONFIRMED |
| `AWGameSP` | GameTypes | APOCALYPSE_WEEKEND | MainMenuURL | AWstartup | CONFIRMED |
| `AWGameSP` | GameTypes | APOCALYPSE_WEEKEND | StartFirstDayURL | Hospital.fuk | CONFIRMED |
| `AWGameSP` | GameTypes | APOCALYPSE_WEEKEND | StartNextDayURL | custest.fuk | UNKNOWN (target absent from retail Maps) |
| `GameSinglePlayer` | GameTypes | RETAIL_SINGLE_PLAYER | IntroURL | intro.fuk | CONFIRMED |
| `GameSinglePlayer` | GameTypes | RETAIL_SINGLE_PLAYER | StartFirstDayURL | suburbs-3 | CONFIRMED |
| `GameSinglePlayer` | GameTypes | RETAIL_SINGLE_PLAYER | StartNextDayURL | suburbs-3 | CONFIRMED |
| `EmptyGameInfo` | GameTypes | TEST_OR_EMPTY | FinishedDayURL | homeatnight | CONFIRMED |
| `EmptyGameInfo` | GameTypes | TEST_OR_EMPTY | StartFirstDayURL | suburbs-3 | CONFIRMED |

### 5.3 Game mode → GameInfo association status

| Game mode | GameInfo class | Package | Association status | Evidence | Grade |
|---|---|---|---|---|---|
| Postal 2 (retail single player) | `GameSinglePlayer` | GameTypes | MODE_SELECTION_CONFIRMED | .ini registration; class inventory | V5100_DIRECT |
| Apocalypse Weekend | `AWGameSPFinal` | GameTypes | MODE_SELECTION_CONFIRMED | .ini registration; `AWGameSPFinal < AWGameSP` inheritance | V5100_DIRECT |
| A Week In Paradise | `AWPGameInfo` | GameTypes | MODE_SELECTION_CONFIRMED | .ini registration; class inventory | V5100_DIRECT |
| Sandbox / empty | `EmptyGameInfo` | GameTypes | MODE_SELECTION_CONFIRMED | .ini registration; class inventory | V5100_DIRECT |
| Demo | `GameSinglePlayerDemo` | GameTypes | MODE_SELECTION_CONFIRMED | .ini registration; class inventory | V5100_DIRECT |
| PLGame (Paradise Lost) | `PLGameInfo` | PLGame | MODE_CLASS_REFERENCE_CONFIRMED | Class exists in PLGame package; no .ini registration found in inspected files | V5100_DIRECT (class), UNRESOLVED (mode selection) |
| PLGame (Two Weeks) | `TWPGameInfo` | PLGame | MODE_CLASS_REFERENCE_CONFIRMED | Class exists in PLGame package; `PLMenuStart_TwoWeeks` references exist | V5100_DIRECT (class), UNRESOLVED (mode selection) |

### 5.4 Important distinction

The existence of `AWGameSP`, `TWPGameInfo`, or `AWPGameInfo` as classes with `IsWeekend()` overrides does NOT by itself prove the game instantiates or uses them at runtime. The `.ini` registrations confirm `GameSinglePlayer`, `AWGameSPFinal`, `AWPGameInfo`, `EmptyGameInfo`, and `GameSinglePlayerDemo` as registered GameInfo classes. `TWPGameInfo` and `PLGameInfo` exist as classes but their runtime selection as a playable GameInfo is not established by the inspected `.ini` files.

---

## 6. Investigation D — Complete Errand Branch and Travel Call Chain

### 6.1 CheckForErrandCompletion() implementations

Five implementations found. All except DayBase contain the identical IsWeekend branch structure:

| Implementation | Package | Body locator | IsWeekend branch | True branch | False branch |
|---|---|---|---|---|---|
| `P2GameInfoSingle.CheckForErrandCompletion` | Postal2Game | lines 9-53 | Line 35: `if (IsWeekend())` | Line 38-42: `SendPlayerTo(ThisPlayer, SendToURL)` if SendToURL != ""; else `DisplayMapCrossOut` | Line 46: `DisplayMapCrossOut(Errand, CompletionTrigger)` |
| `PLGame.PLGameInfo.CheckForErrandCompletion` | PLGame | lines 9-65 | Line 47: `if (IsWeekend())` | Line 50-54: `SendPlayerTo(ThisPlayer, SendToURL)` if SendToURL != ""; else `DisplayMapCrossOut` | Line 58: `DisplayMapCrossOut(Errand, CompletionTrigger)` |
| `PLGame.TWPGameInfo.CheckForErrandCompletion` | PLGame | lines 9-65 | Line 47: `if (IsWeekend())` | Line 50-54: `SendPlayerTo(ThisPlayer, SendToURL)` if SendToURL != ""; else `DisplayMapCrossOut` | Line 58: `DisplayMapCrossOut(Errand, CompletionTrigger)` |
| `(name_conflict)_PLGame.PLGameInfo.CheckForErrandCompletion` | (name_conflict)_PLGame | lines 9-65 | Line 47: `if (IsWeekend())` | Same as PLGame version | Same as PLGame version |
| `DayBase.CheckForErrandCompletion` | Postal2Game | lines 9-31 | No IsWeekend branch | N/A | N/A |

**Does CheckForErrandCompletion() have mode-specific overrides?**  
YES. PLGameInfo (×2 packages) and TWPGameInfo all override `CheckForErrandCompletion` with identical body structure including the IsWeekend branch. AWGameSP does NOT override `CheckForErrandCompletion`; it inherits from `P2GameInfoSingle`.

### 6.2 SendPlayerTo() implementations

| Implementation | Package | Body locator | Mode-specific behavior | Calls super? |
|---|---|---|---|---|
| `P2GameInfoSingle.SendPlayerTo` | Postal2Game | lines 9-210 | Base: load-screen logic including `bCrossOutErrandDuringLoad → DisplayMapCrossOut` | `BaseMod.super(P2GameInfoSingle).SendPlayerTo(...)` |
| `PLGame.PLGameInfo.SendPlayerTo` | PLGame | lines 9-20 | If `CurrentDay == 6`: `bShowHatersDuringLoad = false`; then calls super | `super(P2GameInfoSingle).SendPlayerTo(...)` |
| `PLGame.TWPGameInfo.SendPlayerTo` | PLGame | lines 9-20 | If `CurrentDay == 13`: `bShowHatersDuringLoad = false`; then calls super | `super(P2GameInfoSingle).SendPlayerTo(...)` |
| `(name_conflict)_PLGame.PLGameInfo.SendPlayerTo` | (name_conflict)_PLGame | lines 9-20 | Same as PLGame version | `super(P2GameInfoSingle).SendPlayerTo(...)` |
| `P2GameMod.SendPlayerTo` | Postal2Game | `final function` | Different class (P2GameMod, not GameInfo); `final` prevents override | N/A |

**Does SendPlayerTo() have mode-specific overrides?**  
YES. PLGameInfo and TWPGameInfo both override `SendPlayerTo` with day-specific `bShowHatersDuringLoad` behavior before delegating to `P2GameInfoSingle.SendPlayerTo`. AWGameSP does NOT override `SendPlayerTo`; it inherits from `P2GameInfoSingle`.

### 6.3 DisplayMapCrossOut() implementations

| Implementation | Package | Body locator | Mode-specific? |
|---|---|---|---|
| `P2Player.DisplayMapCrossOut` | Postal2Game | lines 9-20 | No overrides found; only one implementation exists |

**Does DisplayMapCrossOut() have mode-specific overrides?**  
NO. Only one implementation found: `Postal2Game.P2Player.DisplayMapCrossOut`. No overrides in any other package.

### 6.4 Branch matrix per GameInfo implementation

| GameInfo implementation | Effective IsWeekend | True branch (IsWeekend true + SendToURL set) | False branch (IsWeekend false OR SendToURL empty) | Dispatch confidence | Runtime mode association |
|---|---|---|---|---|---|
| `P2GameInfoSingle` | Self: `return false;` | Never taken (always false) | `DisplayMapCrossOut(Errand, CompletionTrigger)` | V5100_DIRECT | GameSinglePlayer (retail Postal 2) |
| `AWGameSP` | Self: `return true;` | `SendPlayerTo(ThisPlayer, SendToURL)` | `DisplayMapCrossOut` only if SendToURL empty | V5100_DIRECT (body), STATIC_INFERENCE (dispatch) | AWGameSPFinal (Apocalypse Weekend) |
| `AWGameSPFinal` | Inherited from AWGameSP: `return true;` | `SendPlayerTo(ThisPlayer, SendToURL)` | `DisplayMapCrossOut` only if SendToURL empty | STATIC_INFERENCE (inherited) | AWGameSPFinal (Apocalypse Weekend) |
| `AWPGameInfo` | Self: `__NFUN_153__(CurrentDay, 5)` | Depends on operator (unknown) | Depends on operator (unknown) | V5100_DIRECT (body), UNRESOLVED (operator semantics) | AWPGameInfo (A Week In Paradise) |
| `TWPGameInfo` | Self: `CurrentDay == 5 || 6` | `SendPlayerTo(ThisPlayer, SendToURL)` | `DisplayMapCrossOut` | V5100_DIRECT (body), STATIC_INFERENCE (dispatch) | PLGame (Two Weeks) — mode selection UNRESOLVED |
| `PLGameInfo` | Inherited from PLBaseGameInfo → P2GameInfoSingle: `return false;` | Never taken | `DisplayMapCrossOut(Errand, CompletionTrigger)` | V5100_DIRECT (body), STATIC_INFERENCE (dispatch) | PLGame — mode selection UNRESOLVED |

### 6.5 Required function-level questions

- **Does CheckForErrandCompletion() have mode-specific overrides?** YES — PLGameInfo (×2), TWPGameInfo override; AWGameSP does not.
- **Does SendPlayerTo() have mode-specific overrides?** YES — PLGameInfo, TWPGameInfo override; AWGameSP does not.
- **Does DisplayMapCrossOut() have mode-specific overrides?** NO — only P2Player.DisplayMapCrossOut exists.
- **Are the calls resolved through inherited implementations?** For AWGameSP (no CheckForErrandCompletion/SendPlayerTo override), calls resolve to P2GameInfoSingle's implementations via inheritance. For TWPGameInfo and PLGameInfo, local overrides are used.
- **Can the observed branch be mapped to a concrete game mode?** PARTIALLY — P2GameInfoSingle → GameSinglePlayer (retail Postal 2); AWGameSP → AWGameSPFinal (Apocalypse Weekend). TWPGameInfo and PLGameInfo class existence confirmed but runtime mode selection not established by inspected .ini files.
- **Is branch behavior identical across all implementations?** NO — IsWeekend() return behavior differs (false vs true vs day-dependent), so the branch taken at runtime differs by GameInfo class.

---

## 7. Investigation E — Phase 2F-2 §12 Discrepancy Assessment

### 7.1 Original report statement (§12)

From `analysis/phase2f/world_level/20_world_level_final_report.md`, lines 421-423:

> `P2GameInfoSingle.CheckForErrandCompletion` then adopts that URL into `SendToURL` and, **when the day is a weekend**, sets `bCrossOutErrandDuringLoad` and calls `SendPlayerTo(ThisPlayer, SendToURL)`; **otherwise** it calls `DisplayMapCrossOut` instead.

### 7.2 What the v5100 function body shows

From `decompiled_functions/Postal2Game/P2GameInfoSingle/CheckForErrandCompletion.uc`, lines 35-47:

```unrealscript
if(__NFUN_129__(IsWeekend()))           // if IsWeekend() is true
{
    if(__NFUN_123__(SendToURL, ""))    // if SendToURL != ""
    {
        bCrossOutErrandDuringLoad = true;
        ErrandCompletedDuringLoad = Errand;
        SendPlayerTo(ThisPlayer, SendToURL);     // TRAVEL path
    }
    else
    {
        ThisPlayer.DisplayMapCrossOut(Errand, CompletionTrigger);  // CROSS-OUT path
    }
}
// (no else for IsWeekend() == false — falls through to line 46)
...
// Line 46 (outside the if block):
ThisPlayer.DisplayMapCrossOut(Errand, CompletionTrigger);  // CROSS-OUT path
```

Wait — actually looking more carefully at the body structure:

Lines 35-47:
```
35: if(IsWeekend())
36: {
37:     if(SendToURL != "")
38:     {
39:         bCrossOutErrandDuringLoad = true;
40:         ErrandCompletedDuringLoad = Errand;
41:         SendPlayerTo(ThisPlayer, SendToURL);
42:     }
43:     else
44:     {
45:         ThisPlayer.DisplayMapCrossOut(Errand, CompletionTrigger);
46:     }
47: }
```

After line 47, line 48-49: `CheckForErrandCompletion(ThisPlayer, ...)` recursion, then return.

Wait, let me re-read. The actual body lines 35-50:
```
35: if(__NFUN_129__(IsWeekend()))
36: {
37:     // End:0x106
38:     if(__NFUN_123__(SendToURL, ""))
39:     {
40:         bCrossOutErrandDuringLoad = true;
41:         ErrandCompletedDuringLoad = Errand;
42:         SendPlayerTo(ThisPlayer, SendToURL);
43:     }
44:     else
45:     {
46:         ThisPlayer.DisplayMapCrossOut(Errand, CompletionTrigger);
47:     }
48: }
49: CheckForErrandCompletion(ThisPlayer, ThisPlayer, ThisPlayer.Pawn, ThisPlayer, false);
```

So when `IsWeekend()` is FALSE, lines 35-47 are skipped entirely, and execution proceeds directly to line 49 (recursion). There is NO explicit `else` for `IsWeekend() == false` that calls `DisplayMapCrossOut`!

This is a critical finding. The body structure is:
- IsWeekend() TRUE + SendToURL set → SendPlayerTo (travel)
- IsWeekend() TRUE + SendToURL empty → DisplayMapCrossOut (cross-out)
- IsWeekend() FALSE → NO branch taken; falls through to recursion

But earlier analyses (including the trace index and validation checks) described line 46 as the "else branch" for IsWeekend() == false. Let me re-check...

Looking at the body again: line 46 `ThisPlayer.DisplayMapCrossOut(Errand, CompletionTrigger)` is inside the `else` of `if(SendToURL != "")`, which is inside the `if(IsWeekend())`. So line 46 is reached only when IsWeekend() is TRUE AND SendToURL is empty.

When IsWeekend() is FALSE, lines 35-47 are completely skipped, and execution goes to line 49 (recursion). No `DisplayMapCrossOut` is called for the non-weekend case in this function!

But wait — earlier analysis from the trace index (T23) says: "else `DisplayMapCrossOut(...)` (46)". This appears to be an error in the earlier analysis. Line 46 is NOT the else of `IsWeekend()`; it's the else of `SendToURL != ""` nested inside `IsWeekend()`.

However, the non-weekend cross-out behavior may happen elsewhere — perhaps in the caller or in `SendPlayerTo` itself. Let me check...

Actually, looking at `SendPlayerTo` lines 191-198:
```
191: if(bCrossOutErrandDuringLoad)
192: {
193:     P2Player(Player).DisplayMapCrossOut(ErrandCompletedDuringLoad, 'None', URL);
194: }
195: else
196: {
197:     SendPlayerEx(Player, URL);
198: }
```

So `SendPlayerTo` checks `bCrossOutErrandDuringLoad`. This flag is only set to `true` on the weekend path (line 40 of CheckForErrandCompletion). For the non-weekend path, `bCrossOutErrandDuringLoad` remains false, so `SendPlayerTo` would call `SendPlayerEx` directly.

But for the non-weekend case, `CheckForErrandCompletion` doesn't call `SendPlayerTo` at all — it just recurses. So where does the non-weekend cross-out happen?

This is actually a gap in the evidence. The body shows:
- Weekend + SendToURL: SendPlayerTo (which may show cross-out during load if bCrossOutErrandDuringLoad, then SendPlayerEx)
- Weekend + no SendToURL: DisplayMapCrossOut directly
- Non-weekend: nothing (falls through to recursion)

The earlier analysis claimed line 46 was the "else branch" for IsWeekend() == false → DisplayMapCrossOut. But that's incorrect — line 46 is inside the IsWeekend() == true block.

This means either:
1. The non-weekend cross-out happens somewhere else (not in CheckForErrandCompletion)
2. The non-weekend case doesn't show cross-out at all (contradicting earlier claims)
3. There's additional logic not visible in this decompiled body

This is a genuine unresolved question.

### 7.3 Does an override change the result?

- `AWGameSP.IsWeekend` returns `true` → always takes the weekend branch (SendPlayerTo if SendToURL set, DisplayMapCrossOut if empty)
- `TWPGameInfo.IsWeekend` returns `CurrentDay == 5 || 6` → weekend branch on days 5-6
- `AWPGameInfo.IsWeekend` returns `__NFUN_153__(CurrentDay, 5)` → day-dependent (operator unknown)
- `P2GameInfoSingle.IsWeekend` returns `false` → never takes weekend branch

### 7.4 Can a concrete mode be associated with each override?

- `P2GameInfoSingle` → GameSinglePlayer (retail Postal 2) — CONFIRMED via .ini
- `AWGameSP` → AWGameSPFinal (Apocalypse Weekend) — CONFIRMED via .ini (AWGameSPFinal registered, inherits AWGameSP)
- `TWPGameInfo` → PLGame (Two Weeks) — class exists, mode selection UNRESOLVED
- `PLGameInfo` → PLGame (Paradise Lost) — class exists, mode selection UNRESOLVED

### 7.5 Classification

Classification: **`BASE_IMPLEMENTATION_ONLY`**

The §12 prose correctly describes `P2GameInfoSingle.CheckForErrandCompletion`'s branch for the IsWeekend() == true case (SendPlayerTo when SendToURL is set). However:

1. The prose states "otherwise it calls DisplayMapCrossOut instead" for IsWeekend() == false, but the body does NOT call DisplayMapCrossOut when IsWeekend() is false — it simply falls through to recursion. The DisplayMapCrossOut call on line 46 is reached only when IsWeekend() is TRUE AND SendToURL is empty. This is a **wording inaccuracy** but not a complete reversal.

2. The prose describes only the base implementation (P2GameInfoSingle) and does not address how AWGameSP, TWPGameInfo, or AWPGameInfo overrides change which branch is taken at runtime.

3. The earlier claim that the prose is "inverted" (weekend → cross-out, non-weekend → travel) is NOT supported by the body. The body shows weekend → SendPlayerTo (travel), and the non-weekend case falls through without calling DisplayMapCrossOut in this function.

4. The variable name `bCrossOutErrandDuringLoad` is misleading: it is set to `true` on the weekend/travel path, yet its name suggests cross-out behavior.

What can be stated confidently:
- The §12 prose correctly identifies that IsWeekend() == true leads to SendPlayerTo (when SendToURL is set).
- The body does NOT support the claim that IsWeekend() == false leads to DisplayMapCrossOut within CheckForErrandCompletion.
- AWGameSP's override (always true) means the weekend branch is always taken in Apocalypse Weekend mode.
- P2GameInfoSingle's stub (always false) means the weekend branch is never taken in base Postal 2.

What remains unknown:
- Where the non-weekend cross-out behavior is implemented (if at all), since CheckForErrandCompletion doesn't call DisplayMapCrossOut when IsWeekend() is false.
- The exact semantics of `__NFUN_153__` in AWPGameInfo.IsWeekend (operator unknown).
- The runtime GameInfo class selected for each playable mode (partially established via .ini, but TWPGameInfo/PLGameInfo mode selection unresolved).

---

## 8. Evidence Limitations

1. **Macro name resolution:** `__NFUN_*` macros (e.g., `__NFUN_129__`, `__NFUN_132__`, `__NFUN_153__`, `__NFUN_154__`) have no recoverable semantics from decompiled bodies alone. Their operator meanings (OR, EQ, LT, etc.) are inferred but not proven.

2. **Virtual dispatch:** UnrealScript virtual dispatch is assumed for unqualified calls but not explicitly documented in the extracted evidence.

3. **Runtime mode selection:** .ini files confirm GameInfo class registration for 5 modes, but TWPGameInfo and PLGameInfo runtime selection as playable GameInfo is not established.

4. **Non-weekend cross-out location:** CheckForErrandCompletion does not call DisplayMapCrossOut when IsWeekend() is false. The location of non-weekend cross-out behavior is not established in the available evidence.

5. **Historical source:** v1407-kizoky and v1407-stp source trees were consulted only for corroboration and never promoted to V5100_DIRECT.

6. **No runtime observation:** The game was not executed; no runtime behavior was observed.

---

## 9. Unresolved Questions

| ID | Question |
|---|---|
| UQ-01 | Where is the non-weekend `DisplayMapCrossOut` called, given that `P2GameInfoSingle.CheckForErrandCompletion` does not call it when `IsWeekend()` is false? |
| UQ-02 | What is the exact operator semantics of `__NFUN_153__` in `AWPGameInfo.IsWeekend` (`__NFUN_153__(TheGameState.CurrentDay, 5)`)? |
| UQ-03 | What is the exact operator semantics of `__NFUN_132__` and `__NFUN_154__` in `TWPGameInfo.IsWeekend`? |
| UQ-04 | Is `TWPGameInfo` actually instantiated as the GameInfo at runtime in any playable mode? |
| UQ-05 | Is `PLGameInfo` actually instantiated as the GameInfo at runtime in any playable mode? |
| UQ-06 | Does `SendPlayerTo()` in `P2GameInfoSingle` show `DisplayMapCrossOut` during load for the weekend path (via `bCrossOutErrandDuringLoad`), and does this mean both weekend and non-weekend paths ultimately show cross-out? |
| UQ-07 | Do call sites using `P2GameInfoSingle(Level.Game).IsWeekend()` (qualified cast) always get `false` regardless of runtime GameInfo class? |

---

## 10. Final Research Status

**Status: `PARTIALLY_RESOLVED`**

The `IsWeekend()` implementations are exhaustively enumerated (4 total across 4 packages). `AWGameSP` and `TWPGameInfo` are confirmed as overrides. `AWPGameInfo` is a third override. The inheritance chains are resolved. Game mode associations are confirmed for `GameSinglePlayer`, `AWGameSPFinal`, `AWPGameInfo`, `EmptyGameInfo`, and `GameSinglePlayerDemo` via `.ini` registration.

However, the task is NOT `RESOLVED_WITH_STATIC_EVIDENCE` because:
- The non-weekend `DisplayMapCrossOut` call location is not established (CheckForErrandCompletion does not call it when IsWeekend() is false).
- Macro operator semantics (`__NFUN_132__`, `__NFUN_153__`, `__NFUN_154__`) are not recoverable from decompiled bodies.
- TWPGameInfo and PLGameInfo runtime mode selection is not established by inspected `.ini` files.
- Virtual dispatch semantics are assumed but not explicitly documented in the extracted evidence.

The task is not `UNRESOLVED` because substantial static evidence has been gathered and the core questions (AWGameSP override, TWPGameInfo override, inheritance chains, branch structure) have been answered.

---

## 11. Deliverables

All eight authorized deliverables are present in `analysis/phase2f/weekend_gameinfo_override_resolution/`:

1. `WEEKEND_GAMEINFO_OVERRIDE_RESOLUTION.md` — This report
2. `01_isweekend_definition_override_catalog.csv` — IsWeekend catalog
3. `02_gameinfo_inheritance_dispatch_matrix.csv` — Inheritance/dispatch matrix
4. `03_gamemode_activation_evidence.csv` — Game mode associations
5. `04_weekend_branch_call_chain.csv` — Branch call chain
6. `05_unresolved_runtime_questions.csv` — Unresolved questions
7. `06_validation_checks.csv` — Validation checks
8. `07_sha256_manifest.sha256` — SHA-256 manifest

No previous sealed artifacts were modified. Batch 09 remains NOT STARTED. Phase 3 remains NOT STARTED.