# GAMEINFO.RESTARTPLAYER DEPENDENCY BREAKDOWN

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Source:** `postal2__Engine__892b95e71d76/GameInfo/RestartPlayer.uc` (V5100_DIRECT)

**Purpose:** Identify Direct dependencies within RestartPlayer and their prerequisite ordering with PRI/GRI/BaseMutator.

## Full RestartPlayer Body

From `postal2__Engine__892b95e71d76/GameInfo/RestartPlayer.uc`:

```uc
function RestartPlayer()
{
    local @NULL aPlayer;

    // End:0x41
    if(__NFUN_130__(__NFUN_130__(bRestartLevel, __NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer))), __NFUN_155__(int(Level.NetMode), int(NM_ListenServer))))
    {
        return;
    }
    // End:0x7F
    if(__NFUN_132__(__NFUN_114__(aPlayer.PlayerReplicationInfo, none), __NFUN_114__(aPlayer.PlayerReplicationInfo.Team, none)))
    {
        TeamNum = 255;
    }
    else
    {
        TeamNum = aPlayer.PlayerReplicationInfo.Team.TeamIndex;
    }
    StartSpot = FindPlayerStart(aPlayer, byte(TeamNum));
    // End:0xE8
    if(__NFUN_114__(StartSpot, none))
    {
        __NFUN_231__(" Player start not found!!!");
        return;
    }
    // End:0x133
    if(__NFUN_130__(__NFUN_119__(aPlayer.PreviousPawnClass, none), __NFUN_119__(aPlayer.PawnClass, aPlayer.PreviousPawnClass)))
    {
        BaseMutator.PlayerChangedClass(aPlayer);
    }
    // End:0x185
    if(__NFUN_119__(aPlayer.PawnClass, none))
    {
        aPlayer.Pawn = __NFUN_278__(aPlayer.PawnClass,,, StartSpot.Location, StartSpot.Rotation);
    }
    // End:0x1DF
    if(__NFUN_114__(aPlayer.Pawn, none))
    {
        DefaultPawnClass = GetDefaultPlayerClass(aPlayer);
        aPlayer.Pawn = __NFUN_278__(DefaultPawnClass,,, StartSpot.Location, StartSpot.Rotation);
    }
    // End:0x24A
    if(__NFUN_114__(aPlayer.Pawn, none))
    {
        __NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Couldn't spawn player of type ", string(aPlayer.PawnClass)), " at "), string(StartSpot)));
        aPlayer.__NFUN_113__('Dead');
        return;
    }
    aPlayer.Pawn.LastStartSpot = PlayerStart(StartSpot);
    aPlayer.Pawn.LastStartTime = Level.TimeSeconds;
    aPlayer.PreviousPawnClass = aPlayer.Pawn.Class;
    aPlayer.Possess(aPlayer.Pawn);
    aPlayer.PawnClass = aPlayer.Pawn.Class;
    aPlayer.Pawn.PlayTeleportEffect(true, true);
    aPlayer.ClientSetRotation(aPlayer.Pawn.Rotation);
    AddDefaultInventory(aPlayer.Pawn);
    // End:0x3AB
    if(__NFUN_255__(StartSpot.Event, 'None'))
    {
        __NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("PlayerStart ", string(StartSpot)), " is triggering event "), string(StartSpot.Event)));
    }
    TriggerEvent(StartSpot.Event, StartSpot, aPlayer.Pawn);
    return;
}
```

## Direct Variables and Object References

| Variable Dependency | Source | Requirement |
|---|---|---|
| `aPlayer.PlayerReplicationInfo.Team.TeamIndex` | line 25 | PRI exists for auth; Team must not be none |
| `StartSpot` | line 27 | Start spot must exist; could request FindPlayerStart |
| `aPlayer.PreviousPawnClass` | line 35 | Previous class from controller to detect change |
| `aPlayer.PawnClass` | line 40, 42 | Weapon class from controller (URL "Class" option or default) |
| `aPlayer.Pawn` | line 42, 48, 60 | Spawned pawn via DefaultPawnClass fallback |
| `DefaultPawnClass` | line 47, 48 | class resolution via `GetDefaultPlayerClass(aPlayer)` |
| `BaseMutator.PlayerChangedClass(aPlayer)` | line 37 | BaseMutator (required: InitGame call) |
| `AddDefaultInventory(aPlayer.Pawn)` | line 64 | BaseMutator.GetDefaultWeapon must exist to provide weapon class |

## Type Dependencies

### Class Repos (Requirement Types)

| Target Class | Conditional Routing | Required Precondition (InitGame) |
|---|---|---|
| `PlayerController` | aPlayer parameter | Already exists (must have PlayerReplicationInfo) |
| `PlayerReplicationInfo` | aPlayer.PlayerReplicationInfo | Exists by restart (from controller) |
| `Team` | PlayerReplicationInfo.Team | Does not requires InitGame directly; internal |
| `NavigationPoint` | StartSpot type (FindPlayerStart) | Those navigations exist (must exist) |
| `BlockedMay | GetDefaultPlayerClass` | GameInfo may exist (GameInfo mounts) |
| `GetDefaultPlayerClass` (local) | aPlayer.PawnClass fallback | GetDefaultPlayerClass can be final in GameInfo or P2GameInfoSingle |
| `Pawn` | Spawn calls | Field PawnClass set from Controller.DefaultPawnClass or URL Class option |

## Timing Dependencies

From situation journey:

| Step | Order | Explanation |
|---|---|---|
| Login completes | BEFORE RestartPlayer | Login calls only at `StartMatch`; controller creation complete |
| PRI exists | BEFORE RestartPlayer | PRI created in Controller.PostBeginPlay during Login |
| BaseMutator set | BEFORE RestartPlayer | Set in InitGame (AddMutator) before Login |
| GRI assigned | BEFORE RestartPlayer | Assigned to controller (Login line 77) |

Thus:

| Dependency | Satisfied at RestartPlayer? | Timing Reason |
|---|---|---|
| PRI exists (for TeamIndex) | YES | Created in PostBeginPlay before Login ends |
| BaseMutator reachable (for PlayerChangedClass) | YES | Set in InitGame |
| GRI reachable (for PlayTeleportEffect) | YES | Assigned to controller |
| StartSpot reachable | YES | Try to find within navigation points |
| WeaponClass reachable | YES | URL "Class" option or default; GetDefaultPlayerClass called |

## Resolve dependency for GRI/PRI

From RestartPlayer flows:

- **GRI from PlayerController:** referenced in `aPlayer.ClientSetRotation`, `PlayTeleportEffect`. GRI already assigned to controller at Login.
- **PRI at Trust:** used for aPlayer.PlayerReplicationInfo; PRI exists by Login end; passed to controller; used for TeamIndex.

So RPB (RestartPlayer) does NOT spawn or assign GRI; references already assigned.

## Global Dependency Edge: InitGame → AddDefaultInventory

- InitGame completes SetupGameBuild chain.
- AddDefaultInventory uses `BaseMutator.GetDefaultWeapon` as fallback.
- BaseMutator must NOT be `none`; InitGame does this by setting `BaseMutator` (after `AddMutator` calls).
- PRI must exist for `Level.Game.GameReplicationInfo` bridging; but PRI spawned after RestartPlayer contract.

## Dependencies matrix from RestartPlayer

| Dependency | Is it resolved by an earlier stage? | Path in code |
|---|---|---|
| **TeamIndex** (PRI exists) | YES, from LOGIN → PostBeginPlay → SpawnPRI | line 35 (Needs PRI from controller) |
| **StartSpot** (FindPlayerStart) | YES, from map start location checks | line 27 |
| **BaseMutator** (PlayerChangedClass) | YES, from INITGAME → AddMutator → mutator set | line 37 (No None guard visible) |
| **Weapon class** (Pawn spawn/GridingAddDefaultInventory) | YES, from LOGIN or from RestartPlayer resolver | line 48 (GetDefaultPlayerClass) |
| **GRI for ClientSetRotation** | YES, already assigned at LOGIN | line 62 (ClientSetRotation) |
| **PRI** | YES, already created at LOGIN | used in line 35 for TeamIndex |

## No pre-existing spawn dependency

- No PRI creation in RestartPlayer (PRI created in Login path).
- No GRI creation in RestartPlayer (GRI created in GameInfo.PreBeginPlay, assigned to controller at Login).
- Only Pawn creation in RestartPlayer (spawned here).

## Conclusion

- **Direct dependencies**: `aPlayer.PlayerReplicationInfo`, `Team`, `StartSpot`, `aPlayer.PawnClass`, `DefaultPawnClass`, `BaseMutator`, `aPlayer.Pawn`, `GRI` (for events), `PRI` (for Team).
- **Prerequisite ordering**: PRI exists BEFORE RestartPlayer (Login → PostBeginPlay). BaseMutator assured before RestartPlayer (InitGame → AddMutator). GRI assigned before RestartPlayer (Login line 77). Thus all dependencies satisfied.
- **No Create**: No new objects created in this function; only two Spawns (lines 42 and 48) used for default inventory fallback; no PRI or GRI creation.

## Evidence Grade

- `DEPENDENCY_CONFIRMED` — Direct source flow shows specific dependencies plus explicit call site to BaseMutator.
- `TIMING_ORDER_CONFIRMED` — Dependency satisfied by prior phase events (Login, InitGame).
- `ASSET_SCOPE_CAN_VETO_RELEVANCE` — Only Pawn here; no GRI/PRI creation.

## References

- `postal2__Engine__892b95e71d76/GameInfo/RestartPlayer.uc` — Full function body.
- Closure summary timing matrix (prior phase).
- Validation CSV (prior phase).
</content>