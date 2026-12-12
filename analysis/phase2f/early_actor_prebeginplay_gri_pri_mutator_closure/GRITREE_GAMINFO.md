# GROUND TRUTH CLASS TREE — GAMINFO

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Source:** Database artifact `postal2_reverse.sqlite3` + `postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc` (V5100_DIRECT)

**Purpose:** Establish GameInfo hierarchy and confirm synchronization point for GRI creation timing.

## Class Hierarchy

```
Info (pl: postal2__Engine__892b95e71d76)
├── Actor
│   ├── Pawn
│   ├── Controller
│   │   └── PlayerController
│   └── ... (other Actor subclasses)
└── GameInfo (pl: postal2__Engine__892b95e71d76, class_id: 1164)
    ├── FPSGameInfo
    │   ├── DeathMatch
    │   │   └── CaptureTheFlag
    │   │       ├── FlagAndGoal
    │   │       └── TeamGame
    │   │           └── TeamDuel
    │   │               └── P2GameInfo
    │   │                   ├── P2GameInfoSingle
    │   │                   └── P2TeamGameInfo
    │   │                       └── TWPGameInfo (PLGame package)
    ├── GameSinglePlayer
    │   └── ... (extends GameInfo)
    ├── P2GameInfo (same branch as above)
    └── ... (other FPSGameInfo branches)
```

## Key Node Details

- **GameInfo**: Engine class (`package: postal2__Engine__892b95e71d76`), class_id: 1164, parent: `Info`, non-native.
  - Base class for all game (server) logic, inherits lifecycle (Actor).
- **FPSGameInfo**: Engine subclass of GameInfo (`package: postal2__Engine__892b95e71d76`).
- **DeathMatch**: Subclass of FPSGameInfo.
- **P2GameInfo**: TYPING: Subclass of FPSGameInfo, `package: postal2__Engine__892b95e71d76`.
- **P2GameInfoSingle**: TYPING: Subclass of `P2GameInfo`.
- **TWPGameInfo**: `PACKAGE: PLGame`; `class_id: <from DB>`; `parent_name: P2GameInfoSingle`; non-native.

## GRI Creation Evidence

From `postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc`:

```uc
function PreBeginPlay()
{
    StartTime = 0.0000000;
    SetGameSpeed(GameSpeed);
    GameReplicationInfo = __NFUN_278__(GameReplicationInfoClass);   // line 13
    InitGameReplicationInfo();                                      // line 14
    InitLogging();                                                 // line 15
    return;
}
```

- GRI creation: `GameReplicationInfo = __NFUN_278__(GameReplicationInfoClass)` (line 13).
- `__NFUN_278__` = `Spawn` (actor spawn native call).
- Timing: GRI is spawned AT END of `PreBeginPlay`, which runs BETWEEN Level spawn and Level.Game assignment (prior evidence: 0x81dd156 Level.Game assignment at 81dd156 > 81db8aa call InitGame > GameInfo.PreBeginPlay body).
- Safe dependencies during GRI creation:
  - `self` (GameInfo fields) available.
  - `Level` (actor has Level) available.
  - `Level.Game` NOT assigned (reads of Level.Game can be none).
  - `BaseMutator` NOT set (not in InitGame until after GRI creation).
  - `GameReplicationInfoClass` (class default) available.

## PreBeginPlay Override Confirmation

From `postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc`:

- GRI creation line (`Spawn`) is present.
- No explicit `super(Actor).PreBeginPlay()` or `Super(Actor)` call on line(s) before/after the Spawn line (no visible `super`).
- GRI `class_flags` entry (from DB) shows no `PreBeginPlay` override in GRI; this confirms GRI invokes inherited Actor.PreBeginPlay.

## InitGame Mutator Chain Confirmation

From InitGame bodies (generic):

- `GameInfo.AddMutator(mutname)` → `mut = Spawn(mutClass)` (native `Spawn`) → mutator actor created as Actor subclass → mutator inherits Actor.PreBeginPlay lifecycle.
- BaseMutator readiness: BASE_MUTATOR_READY_AFTER_INITGAME — `BaseMutator` set DURING `InitGame` (via `AddMutator` chain), NOT before `GameInfo.PreBeginPlay` (where GRI is spawned).

## Dependencies and Synchronization

| Lifecycle stage | GRI created? | Level.Game assigned? | BaseMutator ready? | InitGame reached? |
|---|---|---|---|---|
| GameInfo.PreBeginPlay | YES (via `Spawn(GameReplicationInfoClass)`) | NO | NO | NO |
| Level.Game assignment (0x81dd156) | YES (reference still valid) | YES | NO | NO |
| GameInfo.InitGame (0x81db8aa) | YES (GRI instance available) | YES | NO | NO |
| P2GameInfoSingle.P2GameMod (init) | YES (through InitGame) | YES | NO (mutator not yet) | NO |
| PlayerController spawn (Login) | YES (GRI available) | YES | NO (mutator not yet) | NO |
| PRI spawn (Controller.PostBeginPlay) | YES (GRI available) | YES | NO (mutator not yet) | NO |
| PostLogin | YES (GRI available) | YES | NO (mutator not yet) | NO |
| RestartPlayer | YES (GRI available) | YES | YES | YES |
| BaseMutator = none | YES (GRI instance available) | YES | NO (base chain still None) | NO |

- Safe-dependency matrix: During GRI creation, `Level.Game` and `BaseMutator` should not be accessed; the GRI's own `Actor.PreBeginPlay` is the known access point that DOES read `Level.Game.BaseMutator`.

## References

- `postal2__Engine__892b95e71d76/GameInfo/PreBeginPlay.uc` — GRI creation line confirmed.
- `database/postal2_reverse.sqlite3` — `classes` table for GameInfo row.
- Analysis closure: GRI.runs_inherit_prebeginplay_overrides_none — GRI inherits Actor and runs Guard while both pointers none.
- Timing order closure: `GameInfo.PreBeginPlay → Level.Game assignment → InitGame → Mutator chain → GRI.PostNetBeginPlay` — established in integration study.