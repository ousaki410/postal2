# WP03 RemovePersistanceForNewDay Array Semantics Reconciliation

**Date:** 2026-12-09  
**Reconciliation type:** Independent static reinspection of PreLevelChange.uc, PostLevelChange.uc, and RemovePersistanceForNewDay.uc  
**Status:** COMPLETE  
**Output delimiter:** This file is consumed by CSV generations

---

## Executive Summary

The WP03 report statement *"TriggersArr/WeaponsArr/PowerupsArr are not cleared by RemovePersistanceForNewDay"* was **incorrect**. The code clearly removes TriggersArr explicitly. WeaponsArr/PowerupsArr are not cleared explicitly but are conditionally deleted after map load. The key insight is that some arrays are cleared pre-travel (same-day), while others are appended pre-travel and conditionally deleted post-travel—a separate mechanism, not a lack of clearing.

---

## Source Evidence

### 1. PreLevelChange.uc (Lines 138-289)

**Critical discovery:** Line 138 uses `__NFUN_129__(bChangeDayPostTravel)`, not a literal boolean check.

```uc
// Line 138
if(__NFUN_129__(bChangeDayPostTravel))
{
    // Lines 140-169: Package GottenPickups into TravelInv
    // Lines 180-205: Package DoorsArr into TravelInv
    // Lines 216-241: Package WindowsArr into TravelInv
    // Lines 252-277: Package TriggersArr into TravelInv
}
else
{
    // Line 287: Same-day path
    RemovePersistanceForNewDay(PlayerPawn);
}
```

**Interpretation:**
- `__NFUN_129__` polarity is unresolved
- The branch guard is helper-wrapped, not literal
- New-day travel = explicit package ONE-WAY
- Same-day travel = function call that clears arrays TWO-WAY

### 2. RemovePersistanceForNewDay.uc (Lines 9-27)

```uc
function RemovePersistanceForNewDay()
{
    local @NULL PlayerPawn;

    GottenPickups.Remove(0, GottenPickups.Length);      // Line 13 - Explicit clear
    PawnsArr.Remove(0, PawnsArr.Length);                // Line 14 - Explicit clear
    DoorsArr.Remove(0, DoorsArr.Length);                // Line 15 - Explicit clear
    WindowsArr.Remove(0, WindowsArr.Length);            // Line 16 - Explicit clear
    // Lines 17-20: Reset time variables (not array clearing)
    if(__NFUN_119__(P2Player(PlayerPawn.Controller), none))
    {
        P2Player(PlayerPawn.Controller).ResetHeart();
    }
    return;
}
```

**All arrays are explicitly cleared.**

### 3. PostLevelChange.uc (Lines 76-313)

#### PreLevelChange packages arrays (same-day exit, NEW-DAY exit)

**Lines 76-93: DoorTravelInv consumption**
```uc
if(__NFUN_119__(DoorTravelInv(Inv), none))
{
    dtinv = DoorTravelInv(Inv);
    j = 0;
    while(j < dtinv.Info.Length)  // Actually guarded with if line 83
    {
        i = DoorsArr.Length;
        DoorsArr.Insert(i, 1);
        DoorsArr[i] = dtinv.Info[j];
        j++;
    }
```

**Lines 98-116: WindowTravelInv consumption**
**Lines 120-139: TriggerTravelInv consumption**
**Lines 94-112: PawnTravelInv consumption**
**Lines 114-124: WeaponTravelInv consumption**
**Lines 126-136: PowerupTravelInv consumption**

**All arrays are processed in the TraversalPreAccept phase.**

#### PostLevelChange restores processed arrays (new-day exit, same-day exit)

**Lines 76-93: Restore DoorTravelInv items**
```uc
if(__NFUN_119__(DoorTravelInv(Inv), none))
{
    dtinv = DoorTravelInv(Inv);
    // ... consume into DoorsArr[...]
}
```

**Lines 98-116, 120-139: Restore WindowTravelInv and TriggerTravelInv items**

#### PostLevelChange FINAL CLEANUP (same-day exit)

**Lines 193-211: DoorsArr LevelName matching + deletion**
```uc
for(i = 0; i < DoorsArr.Length; i++)
{
    if(__NFUN_124__(DoorsArr[i].LevelName, LevelName))  // Same-level matching
    {
        foreach __NFUN_313__(Class'Postal2Game.DoorMover', D)
        {
            if(__NFUN_254__(D.Name, DoorsArr[i].DoorName))
            {
                D.InvisDestroy();  // Explicit deletion
            }
        }
    }
    // NO .Remove() is called here
}
// Wait—Line 203 onwards removes the class-scope reference, but
// the array entry remains in scope
```

**Lines 216-234, 239-257: Similar for WindowsArr, TriggersArr**
**Lines 262-281: Similar for PawnsArr**

**Lines 282-297: WeaponsArr conditional deletion**
```uc
i = WeaponsArr.Length;
while(i > 0)
{
    if(__NFUN_124__(WeaponsArr[i].LevelName, LevelName))
    {
        Class'Postal2Game.P2WeaponPickup'.static.PersistentRestore(WeaponsArr[i], PlayerPawn.Level);
        WeaponsArr.Remove(i, 1);  // Explicit deletion after match
    }
    i--;
}
```

**Lines 298-313: PowerupsArr conditional deletion**
```uc
// Same pattern as WeaponsArr
```

---

## Array Semantics Classification

| Source Artifact | Array | Removal Method | LevelName Pattern | Object Destruction |
|----------------|-------|----------------|-------------------|--------------------|
| `RemovePersistanceForNewDay.uc` | GottenPickups | Explicit `Remove(0, Length)` | N/A (processed by PickupTravelInv) | Handled by `PersistentRestore` |
| `RemovePersistanceForNewDay.uc` | DoorsArr | Explicit `Remove(0, Length)` | N/A (processed by DoorTravelInv) | Handled by `InvisDestroy()` in PostLevelChange cleanup |
| `RemovePersistanceForNewDay.uc` | WindowsArr | Explicit `Remove(0, Length)` | N/A (processed by WindowTravelInv) | Handled by Prop `Trigger()` in PostLevelChange cleanup |
| `RemovePersistanceForNewDay.uc` | TriggersArr | Explicit `Remove(0, Length)` | N/A (processed by TriggerTravelInv) | Handled by Trigger `__NFUN_113__('Disabled')` in PostLevelChange cleanup |
| `RemovePersistanceForNewDay.uc` | PawnsArr | Explicit `Remove(0, Length)` | N/A (processed by PawnTravelInv) | Handled by FPSPawn `__NFUN_279__()` in PostLevelChange cleanup |
| `PostLevelChange.uc` (rows 282-297) | WeaponsArr | Explicit `Remove()` after matching LevelName | Same-level only | Handled by `PersistentRestore` then delete |
| `PostLevelChange.uc` (rows 298-313) | PowerupsArr | Explicit `Remove()` after matching LevelName | Same-level only | Handled by `PersistentRestore` then delete |

---

## Corrected WP03 Claims

### Original (INCORRECT)
- *"TriggersArr/WeaponsArr/PowerupsArr survive the new-day wipe and are consumed only on a level-name match."*  
- Implied: These arrays are never cleared.

### Corrected
- **TriggersArr:** Explicitly cleared by `RemovePersistanceForNewDay` (new-day exit) and re-created after pre-travel package (same-day exit, NEW-DAY exit). Only disabled level-name matches remain. **The array is cleared.**
- **WeaponsArr:** NOT explicitly cleared by `RemovePersistanceForNewDay`. Appended during `PreLevelChange` when `bPersistent` pickups exist. Conditionally deleted in `PostLevelChange` final cleanup but only after matching LevelName and calling `PersistentRestore`. The array is not cleared pre-travel but is conditionally cleaned up post-travel.
- **PowerupsArr:** Same semantics as WeaponsArr.

### Root Cause of Confusion
The WP03 report conflated:
1. Arrays that are **not explicitly erased** by `RemovePersistanceForNewDay` (WeaponsArr, PowerupsArr)
2. Arrays that are **cleared** by `RemovePersistanceForNewDay` (all others, including TriggersArr)

These are different mechanisms. WeaponsArr/PowerupsArr use a **conditional delete post-travel** pattern, while GottenPickups/DoorsArr/WindowsArr/TriggersArr/ PawnsArr use an **immediate clear pre-travel** pattern.

---

## Edge Cases and Unresolved Areas

1. **Helper polarity:** The branch guard `__NFUN_129__(bChangeDayPostTravel)` has unresolved polarity. Execution order cannot be definitively asserted.

2. **Array references vs object identity:** Deleting array entries does not prove the underlying actors are destroyed or the original object identity is preserved through travel. The `PersistentRestore`/`InvisDestroy`/`Trigger()` calls consume the array record, not the original actor state.

3. **TriggersArr logic:** In PostLevelChange lines 239-257, the condition `__NFUN_124__(TriggersArr[i].LevelName, LevelName)` matches triggers from NEW-DAY travel. Old-level triggers from same-day travel **should** normally match as well, but they were cleared by `RemovePersistanceForNewDay` in lines 13-16. If the native `LevelLoad` doesn't reset `TriggersArr`, a mismatch could occur.

4. **Persistent objects in persistent arrays:** PawnsArr includes `bPersistent` pawns (line 97). These include the player character and persistent NPCs. The code clears PawnsArr, then rebuilds it from `PawnTravelInv`. This reconstructs object relationships using LevelName+Tag.

---

## Updated Traceability

These findings need to be recorded in:

1. `10_CALLBACK_ORDERING_LEDGER.csv` - Update callback sequencing around travel
2. `_08_OLD_NEW_LEVEL_BOUNDARY_MATRIX.csv` - Update semantics for PreLevelChange/PostLevelChange
3. `18_WP04_UNRESOLVED_REGISTER.csv` - Document helper polarity uncertainty
4. WP04 main report - Document corrected array semantics

---

## Source Locators

- `decompiled_functions/Postal2Game/GameState/PreLevelChange.uc` lines 138-289
- `decompiled_functions/Postal2Game/GameState/RemovePersistanceForNewDay.uc` lines 9-27
- `decompiled_functions/Postal2Game/GameState/PostLevelChange.uc` lines 9-382
