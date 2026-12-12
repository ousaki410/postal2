# PRIOR_GAMEINFO_ACTIVATION_EVIDENCE_CORRECTION.md

**Correction memo for:** `GAMEINFO REGISTRY ENUMERATION & DLC SELECTION RECONCILIATION`  
**Prior report corrected:** `GAMETYPE INT REGISTRY → MENU SELECTION → STARTUP URL → GAMEINFO ACTIVATION TRACE` (deliverables in `analysis/phase2f/gametype_int_menu_startup_activation/`).  
**Method:** Strict read-only static reassessment of prior `.int`-based claims against actual v5100 function bodies and registry records. The prior report's artifacts are **not modified**.

---

## 1. Purpose

The prior final report concluded that `PLGameInfo`/`TWPGameInfo` had "no static startup path" and relied on `.int`-based `MODE_SELECTION_CONFIRMED` classifications for several GameInfo classes. This memo reassesses those conclusions using the actual decompiled function bodies and `.int` registration records. It documents what is corrected, what is superseded, and what remains unresolved.

---

## 2. Corrected conclusion: PLGameInfo / TWPGameInfo DO have static startup paths

**Prior report claim (superseded):** `PLGameInfo`/`TWPGameInfo` have no static startup path; `TWPGameInfo` "no `.int` registration or static selection path found."

**Revalidated evidence (V5100_DIRECT):**

- `PLMenuStart.Notify` (`decompiled_functions/paradise_lost__PLShell__382a460aeb74/PLMenuStart/Notify.uc`, lines 22-23):
  - Hardcodes `Class'PLGame.PLGameInfo'` and calls `GetStartURL()`.
- `PLMenuStart_TwoWeeks.Notify` (`.../PLMenuStart_TwoWeeks/Notify.uc`, lines 22-23):
  - Hardcodes `Class'PLGame.TWPGameInfo'` and calls `GetStartURL()`.
- `P2GameInfoSingle.GetStartURL` (`decompiled_functions/Postal2Game/P2GameInfoSingle/GetStartURL.uc`, line 26):
  - `StartURL = ... ?Game=string(default.Class)` — appends the class name to the URL.

**Correction:** Both `PLGame.PLGameInfo` and `PLGame.TWPGameInfo` have **confirmed static startup paths** via hardcoded main-menu button handlers (`PLMenuStart` / `PLMenuStart_TwoWeeks`) → `GetStartURL()` → `?Game=<Class>`. The prior report's "no static startup path" conclusion for these classes is **incorrect** and is superseded.

---

## 3. Corrected conclusion: empty section headers are NOT registered GameInfo classes

**Prior report context:** `.int`-based `MODE_SELECTION_CONFIRMED` labels were applied to `EmptyGameInfo` and `GameSinglePlayerDemo` based on section headers `[EmptyGameInfo]` / `[GameSinglePlayerDemo]`.

**Revalidated evidence (V5100_DIRECT):**
- `game/POSTAL 2/System/GameTypes.int` line 242: `[EmptyGameInfo]` section header only — NO `Object=(Name=...,Class=Class,MetaClass=...)` entry.
- `game/POSTAL 2/System/GameTypes.int` line 251: `[GameSinglePlayerDemo]` section header only — NO `Object=` entry.
- `game/POSTAL 2/Paradise Lost/System/GameTypes.int` line 55 / 152: same section headers only — NO `Object=` entries.
- Grep for `Object=.*EmptyGameInfo` and `Object=.*GameSinglePlayerDemo` across all `.int` files returns zero matches.

**Correction:** `EmptyGameInfo` and `GameSinglePlayerDemo` are **not registered GameInfo classes**; they would **not** be enumerated by `GetNextIntDesc("P2GameInfoSingle")` and would **not** appear in the workshop game combo menu. Any prior `MODE_SELECTION_CONFIRMED` classification for them based solely on section headers is **overstated**; correct classification is `CLASS_EXISTENCE_CONFIRMED` / `INT_REGISTRATION_NOT_CONFIRMED` / `ENUMERATION_UNCONFIRMED`.

---

## 4. Reassessed `.int`-based MODE_SELECTION_CONFIRMED labels

| Class | Prior label | Reassessed label | Basis |
|-------|-------------|------------------|-------|
| `GameTypes.GameSinglePlayer` | MODE_SELECTION_CONFIRMED | STATIC_SELECTION_PATH_CONFIRMED | `.int` registration (GameTypes.int line 2 / WorkshopInfo.int line 2) → `GetNextIntDesc("P2GameInfoSingle")` → `GameCombo` → `BotmatchParent.GameType` → `GetStartURL()` → `?Game=class`. Full chain statically established; runtime instantiation UNRESOLVED. |
| `GameTypes.AWGameSPFinal` | MODE_SELECTION_CONFIRMED | STATIC_SELECTION_PATH_CONFIRMED | Same chain; also hardcoded in `MenuStart.Notify` StartWeekend button. |
| `GameTypes.AWPGameInfo` | MODE_SELECTION_CONFIRMED | STATIC_SELECTION_PATH_CONFIRMED | Same chain; also hardcoded in `MenuStart.Notify` StartAW7 button and `ExpansionMenuStart/QuitGameNow`. |
| `PLGame.PLGameInfo` | (prior: no static path) | STATIC_SELECTION_PATH_CONFIRMED | Registered (PLGame.int line 2 / WorkshopInfoDLC.int line 2); hardcoded `PLMenuStart.Notify` → `GetStartURL()`. Enumerator-based path UNRESOLVED. |
| `PLGame.TWPGameInfo` | (prior: no static path) | STATIC_SELECTION_PATH_CONFIRMED | Registered (WorkshopInfoDLC.int line 3); hardcoded `PLMenuStart_TwoWeeks.Notify` → `GetStartURL()`. Enumerator-based path UNRESOLVED. |
| `EmptyGameInfo` | MODE_SELECTION_CONFIRMED | CLASS_EXISTENCE_CONFIRMED / NOT REGISTERED | Section header only; NO `Object=` entry; not enumerable. |
| `GameSinglePlayerDemo` | MODE_SELECTION_CONFIRMED | CLASS_EXISTENCE_CONFIRMED / NOT REGISTERED | Section header only; NO `Object=` entry; not enumerable. |

**Milestone vocabulary used** (not a single generic `MODE_SELECTION_CONFIRMED`): `INT_REGISTRATION_CONFIRMED`, `CANDIDATE_ENUMERATION_CONFIRMED`, `MENU_ITEM_CONSTRUCTION_CONFIRMED`, `MENU_PRESENTATION_CONFIRMED`, `USER_SELECTION_CAPTURE_CONFIRMED`, `STARTUP_URL_CLASS_REQUEST_CONFIRMED`, `STATIC_SELECTION_PATH_CONFIRMED`, `ENGINE_CLASS_RESOLUTION_UNCONFIRMED`, `RUNTIME_INSTANTIATION_UNCONFIRMED`, `ENUMERATION_UNCONFIRMED`, `SELECTION_PATH_UNRESOLVED`.

---

## 5. What remains unchanged / unresolved

- `Engine.Actor.GetNextIntDesc` / `GetNextInt` are `native final` with no decompiled body; runtime enumeration cannot be confirmed. Whether `PLGame.PLGameInfo`/`PLGame.TWPGameInfo` are actually returned by the enumerator in `WorkshopStartMatchCW.FillInGameCombo()` is **UNRESOLVED**.
- Short-name `"P2GameInfoSingle"` (caller) vs package-qualified `Postal2Game.P2GameInfoSingle` (registry) matching semantics: **UNRESOLVED**.
- `PLRootWindow.QuitCurrentGame()` hardcodes `open startup?Game=PLGame.PLGameInfo` but only when `CreditsGameInfo(GetGameSingle()) != none`; this is a credits return/restart path, not general mode selection. This does **not** contradict the corrected hardcoded PL startup paths above; they are separate entry-point families.

---

## 6. What was NOT modified

- `analysis/phase2f/gametype_int_menu_startup_activation/` — all 11 prior deliverables remain untouched (manifest verified).
- No `.int`, `.ini`, `.u`, database, schema, Parser V2.1, or importer file was modified.
- No game execution, configuration, or save changes occurred.
