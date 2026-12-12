# Integration B — Player State Persistence Research Report

**Phase:** Phase 2 Integration B — POSTAL 2 v5100 player state and persistence across death, respawn, save/load, and day transitions  
**Mode:** strictly static/read-only research; no game execution, no saves, no runtime observation, no game-resource modification, no UELib rebuild/extraction, no Parser V2.1 modification, no SQLite writes, no frozen Integration A modification, no Integration C, no Phase 3  
**Output directory:** `analysis/phase2_integration_b/player_state_persistence/`

## 1. Integration B status: WORKSTREAMS B1–B5 COMPLETE (static research)

All five Integration B workstreams were executed sequentially and their evidence recorded. B1 (death/destruction source discovery) through B5 (level travel) are complete. Integration C and Phase 3 were **not started**.

## 2. Deliverables (28 files)

| File | Purpose |
|---|---|
| `01_pawn_takeDamage_death_trigger.csv` through `24_unresolved_and_limitations.csv` | 24 numbered evidence CSVs (46 evidence records) |
| `REMEDIATION_EVIDENCE_TRACEABILITY.csv` | Traceability register, 1 record per evidence record (T001–T046) |
| `INTEGRATION_B_VALIDATION_CHECKS.csv` | Executed validation checks (11 checks) |
| `INTEGRATION_B_PLAYER_STATE_PERSISTENCE_REPORT.md` | This report |
| `INTEGRATION_B_SHA256_MANIFEST.sha256` | 27-entry manifest covering all other deliverables (self-excluding) |

## 3. Evidence summary (46 records)

### By workstream
- Death & Pawn Destruction: 10 records
- Respawn: 5 records
- Save / Load: 7 records
- Day Transition: 5 records
- Level Travel: 5 records
- Cross-Cutting Properties & Unresolved: 14 records

### By certainty
- CONFIRMED: 41
- PARTIALLY_CONFIRMED: 1
- INFERRED: 0
- UNRESOLVED: 4

### By topic
- cross_reference: 4
- day_transition: 5
- death: 6
- level_travel: 5
- load: 4
- pawn_destruction: 5
- player_state: 4
- respawn: 4
- save: 3
- state_transition: 2
- unresolved: 4

### By evidence class
- CALLSITE_DIRECT: 4
- INFERRED_DEPENDENCY: 1
- PROPERTY_DECLARATION: 5
- SCRIPT_DIRECT: 30
- STATE_TRANSITION_DIRECT: 2
- UNRESOLVED: 4

**Evidence-backed findings (CONFIRMED + PARTIALLY_CONFIRMED + INFERRED):** 42  
**UNRESOLVED records:** 4

## 4. Per-workstream findings

### B1 — Death & Pawn Destruction (CONFIRMED)
- `Pawn.TakeDamage`: Health<=0 (after `Level.Game.ReduceDamage`) is the direct trigger into `Pawn.Died`; already-dead pawns take a `ChunkUp` path instead.
- `Pawn.KilledBy`: zeroes Health, assigns `Killer = EventInstigator.Controller`, delegates to `Died(Killer, Suicided, Location)`.
- `Pawn.Died`: guards on `bDeleteMe`/`Level.bLevelChange` and `Level.Game.PreventDeath`; calls `Level.Game.Killed(Killer, Controller, self, DamageType)`; `TriggerEvent`; `ForceDeathUpdate` for human-controlled pawns; gib vs `PlayDying` by `GibModifier`.
- `Pawn.Destroyed`: notifies `Controller.PawnDied(self)`, walks and destroys `Inventory`, clears `Weapon`/`Inventory`, then `super.Destroyed()`; authority role takes an early return.
- `Pawn.PlayDying`: sets `bPlayedDeath=true`, torn-off physics; `Pawn.ClientDying` forwards to `Controller.ClientDying`; `Pawn.Reset` destroys player pawns lacking a Controller.
- `GameInfo.Killed`: increments `Killed.PlayerReplicationInfo.Deaths`, broadcasts death message, emits `KillEvent`, scores kill, discards inventory, notifies killed.
- `GameInfo.PreventDeath`: delegates to `GameRulesModifiers.PreventDeath` or returns false (death can be blocked).
- Native `Actor.Destroyed` dispatch timing is **not** re-traced (PARTIALLY_CONFIRMED inference).

### B2 — Respawn (CONFIRMED)
- `GameInfo.RestartPlayer`: `FindPlayerStart`, spawns Pawn (`PreviousPawnClass` / `PawnClass` / `DefaultPlayerClass` fallback), `Possess`, `AddDefaultInventory`, `PlayTeleportEffect`, `ClientSetRotation`.
- `Controller.Dead__ServerReStartPlayer`: `NM_Client` guard suppresses; otherwise calls `Level.Game.RestartPlayer(self)`.
- `GameInfo.StartMatch`: restarts every `CanRestartPlayer` controller (plus standalone non-player path), sets `bWaitingToStartMatch=false` and `bMatchHasBegun=true`; `bGameEnded` aborts.
- `GameInfo.ShouldRespawn`: returns false on `NM_Standalone`, otherwise consults `Other.RespawnTime`.
- `Controller.PawnDied`: clears `Pawn`, `UnPossessed`, player enters `Dead` state, non-players destroyed; `Dead__PawnDied` is log-only on `NM_Client`.

### B3 — Save / Load (CONFIRMED)
- `Actor.PreSaveGame`: captures `SaveAnim`/`SaveFrame`/`SaveRate` (clamped to [0,1]); `Actor.PostSaveGame`/`PreLoadGame` are no-op hooks; `Actor.PostLoadGame` restores animation when `SaveAnim` set.
- `GameTypes.ACTION_SaveGame`: `SaveSlot` 0 → `TryAutoSave`, 1 → `TryQuickSave`, else `TryCheckpointSave`, all on `P2GameInfoSingle(Level.Game)`.
- `DudePlayer.PostLoadGame`: restores clothes, view mode, refreshes weapon/inventory selectors.
- `DudePlayer.TravelPostAccept`: on `bFirstLevelOfDay && bLoadedSavedGame` restores weapon + `Health=HealthMax`; otherwise restores `LastSelectedInventoryGroup/Offset`; restores cheats; `bPlayerStarting=false`.
- Save routine bodies (`TryAutoSave`/`TryQuickSave`/`TryCheckpointSave`/`IncrementDay`) and the on-disk save format are **not** in the inspected script subset (UNRESOLVED).

### B4 — Day Transition (CONFIRMED)
- `GameTypes.ACTION_NextDayNoSend`: calls `P2GameInfoSingle.IncrementDay()`.
- `GameState` properties (DB): `CurrentDay`, `ErrandsCompletedToday`, `Day`, `NextDay` declared.
- `AWPGameInfo.IsWeekend`: `CurrentDay >= 5`.
- `AWPGameInfo.ChangeSkyByDay`: `Day = 1` on weekend else `CurrentDay`; skybox material switch (apocalypse-aware).
- `AWPGameInfo.AfterFinalErrand`: true on day 4 when `ErrandsCompletedToday >= Days[CurrentDay].NumActiveErrands()`.
- Day-transition write sites beyond `IsWeekend`/`ChangeSkyByDay` not fully enumerated (UNRESOLVED).

### B5 — Level Travel (CONFIRMED)
- `GameInfo.ProcessServerTravel`: `EndLogging(mapchange)`, `ClientTravel(URL)` to every `PlayerController`, sets `Level.NextURL`, resets `NextSwitchCountdown` on dedicated/listen servers.
- `Actor.TravelPreAccept`/`TravelPostAccept`: no-op hooks at base; overridden by `DudePlayer`.
- `AWGameSPFinal.PostTravel`: grants/activates `RadarInv` on first level of day (nightmare/veteran).
- `GameSinglePlayer.PostTravel`: remaps day-1 base (`DayBase37` in `TheyHateMeMode`), grants `RadarInv`, veteran `Chompy` cleanup.

### B6 — Cross-cutting declarations & unresolved
- DB property declarations: `Pawn.Health`/`bPlayedDeath`/`Controller`/`PlayerReplicationInfo`; `PlayerReplicationInfo.Deaths`/`Kills`/`NumLives`/`bOutOfLives`; `GameInfo.bGameEnded`/`bWaitingToStartMatch`/`bRestartLevel`/`GameReplicationInfo`; `GameReplicationInfo.bMatchHasBegun`/`PRIArray`; `PlayerController.GameReplicationInfo`; `Actor.SaveAnim`/`SaveFrame`/`SaveRate`.
- Direct call sites: `Pawn.Died -> GameInfo.Killed`; `Pawn.Destroyed -> Controller.PawnDied`; `Controller.Dead.ServerReStartPlayer -> GameInfo.RestartPlayer`; `ACTION_SaveGame -> P2GameInfoSingle` save routines.
- State transitions: `StartMatch` sets `bWaitingToStartMatch=false`/`bMatchHasBegun=true`; `PlayDying` sets `bPlayedDeath=true`.
- UNRESOLVED: native destruction dispatch timing; save routine bodies & save format; cross-session persistence ordering (death→respawn→save→day transition); day-transition write coverage; these are intentionally not promoted to facts.

## 5. Validation results

Total checks: 11. Status counts: {'PASS': 11}.

All checks PASS. No FAIL. Every check is recorded with its check_id, expected vs actual result, status, evidence command, and notes in `INTEGRATION_B_VALIDATION_CHECKS.csv`.

## 6. Manifest verification

- Manifest: `INTEGRATION_B_SHA256_MANIFEST.sha256` (27 entries)
- Coverage: all 24 numbered CSVs + `REMEDIATION_EVIDENCE_TRACEABILITY.csv` + `INTEGRATION_B_VALIDATION_CHECKS.csv` + this report
- Verification: `sha256sum -c INTEGRATION_B_SHA256_MANIFEST.sha256` (run from `analysis/phase2_integration_b/player_state_persistence/`) → ALL OK

## 7. Unresolved Integration B register

The following are deliberately UNRESOLVED (static evidence insufficient; runtime observation prohibited by scope):

| ID | Topic | Why unresolved |
|---|---|---|
| B-E041 | Native destruction dispatch | `Actor.Destroyed` native call/dispatch timing not re-traced. |
| B-E042 | Save serialization | `P2GameInfoSingle.TryAutoSave/QuickSave/CheckpointSave/IncrementDay` bodies and save file format not in inspected subset. |
| B-E043 | Cross-session ordering | Runtime ordering death→respawn→save→day transition cannot be established statically. |
| B-E044 | Day-write coverage | Day-transition write sites beyond `IsWeekend`/`ChangeSkyByDay` not fully enumerated. |

These remain visible as UNRESOLVED and are not promoted to CONFIRMED.

## 8. Scope confirmation

- Integration A freeze: not modified; its freeze manifest still verifies.
- Integration C: **not started**.
- Phase 3: **not started**.
- No game process launched; no save file read or written; no game resource modified; no UELib rebuild/extraction; no Parser V2.1 modification; no SQLite writes.

---

*End of Integration B Player State Persistence Research Report.*
