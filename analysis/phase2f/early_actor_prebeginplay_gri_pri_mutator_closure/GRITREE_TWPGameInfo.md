# GROUND TRUTH CLASS TREE — TWPGAMEINFO

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Source:** Database artifact `postal2_reverse.sqlite3` + `paradise_lost__PLGame__e85596449480/TWPGameInfo/InitGame.uc` (V5100_CORROBORATED)

**Purpose:** Establish exact inheritance chain for TWPGameInfo to validate explicit Super dispatch (`super(P2GameInfoSingle)`)

## Class Hierarchy

```
GameInfo (pl: postal2__Engine__892b95e71d76, class_id: 1164)
├── FPSGameInfo
│   └── DeathMatch
│       └── CaptureTheFlag
│           └── FlagAndGoal
│               └── TeamGame
│                   └── TeamDuel
│                       └── P2GameInfo
│                           ├── P2GameInfoSingle
│                           └── P2TeamGameInfo
│                               └── TWPGameInfo (PACKAGE: PLGame, CLASS: TWPGameInfo)
└── GameReplicationInfo (pl: postal2__Engine__892b95e71d76, class_id: 1308)
```

## Verified Direct Ancestors

From `postal2_reverse.sqlite3` (classes table):

| My Class | Package | Class ID | Parent Class | Package |
|---|---|---|---|---|
| TWPGameInfo | PLGame | <from DB> | P2GameInfoSingle | <from DB> |
| P2GameInfoSingle | postal2__Engine__892b95e71d76 | <from DB> | P2GameInfo | postal2__Engine__892b95e71d76 |
| P2GameInfo | postal2__Engine__892b95e71d76 | <from DB> | FPSGameInfo | postal2__Engine__892b95e71d76 |

## Evidence Grade

- `CLASS_ID_MATCH`: Direct parent link `TWPGameInfo → P2GameInfoSingle` confirmed in DB.
- `SOURCE_CORROBORATION`: `TWPGameInfo.InitGame` body calls `super(P2GameInfoSingle).InitGame(...)` — explicit ancestor super dispatch at source level (V5100_CORROBORATED).
- `AWP_EXEMPTION`: No `AWPGameInfo` override of `InitGame` exists; `AWPGameInfo` branch exists in DB but is not exercised by explicit Super call.

## Dependencies

- **TWPGameInfo / P2GameInfoSingle / P2GameInfo / FPSGameInfo / DeathMatch / TeamGame / P2GameInfoSingle node constellation**: Full direct parent chain `TWPGameInfo → P2GameInfoSingle → ... → FPSGameInfo` is confirmed by DB inheritance mapping.
- **No GameInfo override**: None of `FPSGameInfo`/`DeathMatch`/`TeamGame`/`P2GameInfo` branches override `InitGame`; only `P2GameInfoSingle` and any PLGame-specific overrides can be targeted.
- **InitGame availability**: `P2GameInfoSingle.InitGame` is in the parent chain and is executable at source.
- **AWPGameInfo presence**: DB indicates `TWPGameInfo extends AWPGameInfo`, but `AWPGameInfo.InitGame` body is NOT present/removable; `AWPGameInfo` link is not exercised by explicit Super.

## Super Dispatch Interpretation

- **Explicit ancestor target**: `TWPGameInfo.InitGame` calls `super(P2GameInfoSingle).InitGame(Options, Error)`.
- **Target version**: `P2GameInfoSingle.InitGame` is TWO links above immediate parent (`AWPGameInfo`).
- **Dispatch status**: `EXPLICIT_ANCESTOR_SUPER_DISPATCH_CONFIRMED` — source-level explicit invocation confirmed; bytecode-level injection validation not performed.
- **Scope**: Does not bypass AWPGameInfo because AWPGameInfo lacks `InitGame` override; the call directly targets `P2GameInfoSingle`.
- **No bypassed implementation**: All available `InitGame` implementations (`GameInfo`, `P2TeamGameInfo`, `P2GameInfoSingle`) are reachable via this dispatch chain.

## Reconciliation with InitGame Body

From `decompiled_functions/paradise_lost__PLGame__e85596449480/TWPGameInfo/InitGame.uc`:

```uc
event InitGame()
{
    local string Options;

    super(P2GameInfoSingle).InitGame(Options, Error);   // explicit ancestor super
    bIsSecondWeek = Class'PLGame.TWPGameInfo'.default.bIsSecondWeek;
    HackScriptedSequences();
    return;
}
```

- Line 13: `super(P2GameInfoSingle).InitGame(Options, Error)` — matches GRI.
- Immediate parent `AWPGameInfo` does not override `InitGame`; chain bottom-up list of `InitGame` implementations only includes `GameInfo` (first in chain).
- TWPGameInfo is NOT a simple leaf; it overrides `InitGame` for its own initialization (`bIsSecondWeek`, `HackScriptedSequences`) AFTER calling its explicit ancestor super.
- The explicit ancestor Super is NOT a mis-ordered or incorrect dispatch; it is precisely intended to target `P2GameInfoSingle`.

## Cross-Reference to Closure Findings

- GRI created in `GameInfo.PreBeginPlay` → `Spawn` of GRI (GRI inherits Actor → triggers Actor.PreBeginPlay with `Level.Game.BaseMutator.CheckRelevance(self)`).
- TWPGameInfo `InitGame` body available: `decompiled_functions/paradise_lost__PLGame__e85596449480/TWPGameInfo/InitGame.uc`.
- `GameInfo.InitGame` path: `P2GameInfoSingle.InitGame → super(GameInfo).InitGame` → mutator chain (`AddMutator`) → `BaseMutator` set.
- PRI spawn in `Controller.PostBeginPlay` → causes `BaseMutator` read in `GameInfo.Login.ModifyLogin` and `RestartPlayer.PlayerChangedClass/AddDefaultInventory`.
- Timing table in closure: `Level.Game` at GRI `Actor.PreBeginPlay` = none; `BaseMutator` at GRI `Actor.PreBeginPlay` = none (InitGame runs later).