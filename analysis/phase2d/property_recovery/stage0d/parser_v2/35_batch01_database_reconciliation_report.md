# Stage 0D-2A — Batch 01 Database Reconciliation Report

Date: 2026-11-23
Database: `database/postal2_reverse.sqlite3` (read-only, `mode=ro`)

## 1. Method

Each of the 74 Batch 01 worklist entries was reconciled against the live database.
All joins use `class_id` and `package_id` — never `class_name` alone — to avoid
false matches from duplicate class names across packages.

## 2. Summary

| Metric | Count |
|---|---:|
| Total files in Batch 01 | 74 |
| Class found in DB (by class_id) | 74 |
| Package ID matches worklist | 74 |
| DB property count matches worklist | 74 |
| DB property count matches V2.1 parsed count | 0 |
| Name match EXACT (count + names) | 0 |
| Count match, names differ | 0 |
| DB has fewer properties than V2.1 | 0 |
| DB has more properties than V2.1 | 74 |

## 3. Reconciliation classes

### 3.1 EXACT match

0 of 74 files have an exact match: the database property count
equals the V2.1 parsed count, and every property name in the database also appears
in the V2.1 statement evidence (and vice versa).


### 3.4 DB has more properties

74 files where the database has more properties than V2.1 parsed.
This can occur when the compiled package includes inherited or compiler-generated
properties not present as explicit `var` declarations in the source.

- `CashierController` (kizoky): db=20 v21=0 delta=20
- `FollowPlayerController` (kizoky): db=2 v21=0 delta=2
- `ZDissolvePuddle` (kizoky): db=2 v21=0 delta=2
- `SledgeProjectile` (kizoky): db=26 v21=0 delta=26
- `BaseballBatAmmoInv` (kizoky): db=4 v21=0 delta=4
- `AW7PropExplosionBase` (kizoky): db=5 v21=0 delta=5
- `AWZombieController` (kizoky): db=11 v21=0 delta=11
- `AWMenuCheats` (kizoky): db=13 v21=0 delta=13
- `CigaretteSmoke` (kizoky): db=1 v21=0 delta=1
- `P2Damage` (kizoky): db=5 v21=0 delta=5
- `AWPerson` (kizoky): db=47 v21=0 delta=47
- `PersonPawn` (kizoky): db=5 v21=0 delta=5
- `Object` (kizoky): db=22 v21=0 delta=22
- `GrenadeLauncherWeapon` (kizoky): db=5 v21=0 delta=5
- `BrushBuilder` (kizoky): db=10 v21=0 delta=10
- `AchievementManager` (kizoky): db=34 v21=0 delta=34
- `Actor` (kizoky): db=168 v21=0 delta=168
- `CustomAnimAction` (kizoky): db=20 v21=0 delta=20
- `ScriptedController` (kizoky): db=20 v21=0 delta=20
- `FluidPuddle` (kizoky): db=11 v21=0 delta=11
- `StumpBlood` (kizoky): db=1 v21=0 delta=1
- `EmitterToggleVolume` (kizoky): db=1 v21=0 delta=1
- `FractalTexture` (kizoky): db=7 v21=0 delta=7
- `ChameleonPlus` (kizoky): db=9 v21=0 delta=9
- `DudePlayer` (kizoky): db=2 v21=0 delta=2
- `CatableWeapon` (kizoky): db=16 v21=0 delta=16
- `FistsAmmoInv` (kizoky): db=8 v21=0 delta=8
- `ACTION_IfGameState` (kizoky): db=4 v21=0 delta=4
- `ResizeHelper` (kizoky): db=4 v21=0 delta=4
- `Bot` (kizoky): db=39 v21=0 delta=39
- `PartyHardMusic` (kizoky): db=13 v21=0 delta=13
- `TeamIntro` (kizoky): db=36 v21=0 delta=36
- `xMpPawn` (kizoky): db=2 v21=0 delta=2
- `ProtestSignWeapon` (kizoky): db=2 v21=0 delta=2
- `AWCatController` (kizoky): db=18 v21=0 delta=18
- `CatPawn` (kizoky): db=8 v21=0 delta=8
- `P2EVendingMachineTrigger` (kizoky): db=33 v21=0 delta=33
- `ACTION_ShortCircuitScanner` (kizoky): db=1 v21=0 delta=1
- `AnimalController` (kizoky): db=1 v21=0 delta=1
- `EasterBunnyController` (kizoky): db=224 v21=0 delta=224
- `EnemyHealthBarInteraction` (kizoky): db=24 v21=0 delta=24
- `ACTION_AttachActorToBone` (kizoky): db=3 v21=0 delta=3
- `ShellMenuCW` (kizoky): db=94 v21=0 delta=94
- `UBrowserServerList` (kizoky): db=33 v21=0 delta=33
- `UDebugBlueLookAndFeel` (kizoky): db=20 v21=0 delta=20
- `UMenuBotmatchClientWindow` (kizoky): db=13 v21=0 delta=13
- `ListItem` (kizoky): db=5 v21=0 delta=5
- `WebResponse` (kizoky): db=6 v21=0 delta=6
- `UWindowBase` (kizoky): db=16 v21=0 delta=16
- `CashierController` (stp): db=20 v21=0 delta=20
- `P2Damage` (stp): db=5 v21=0 delta=5
- `PersonPawn` (stp): db=5 v21=0 delta=5
- `Object` (stp): db=22 v21=0 delta=22
- `BrushBuilder` (stp): db=10 v21=0 delta=10
- `Actor` (stp): db=168 v21=0 delta=168
- `ScriptedController` (stp): db=20 v21=0 delta=20
- `FluidPuddle` (stp): db=11 v21=0 delta=11
- `FractalTexture` (stp): db=7 v21=0 delta=7
- `DudePlayer` (stp): db=2 v21=0 delta=2
- `CatableWeapon` (stp): db=16 v21=0 delta=16
- `InternetLink` (stp): db=6 v21=0 delta=6
- `ACTION_IfGameState` (stp): db=4 v21=0 delta=4
- `Bot` (stp): db=39 v21=0 delta=39
- `TeamIntro` (stp): db=36 v21=0 delta=36
- `xMpPawn` (stp): db=2 v21=0 delta=2
- `CatPawn` (stp): db=8 v21=0 delta=8
- `AnimalController` (stp): db=1 v21=0 delta=1
- `ShellMenuCW` (stp): db=94 v21=0 delta=94
- `UBrowserServerList` (stp): db=33 v21=0 delta=33
- `UDebugBlueLookAndFeel` (stp): db=20 v21=0 delta=20
- `UMenuBotmatchClientWindow` (stp): db=13 v21=0 delta=13
- `ListItem` (stp): db=5 v21=0 delta=5
- `WebResponse` (stp): db=6 v21=0 delta=6
- `UWindowBase` (stp): db=16 v21=0 delta=16

## 4. Integrity

- Database opened in read-only mode (`file:...?mode=ro`).
- No INSERT, UPDATE, or DELETE statements executed.
- All joins use `class_id` (integer primary key) and `package_id` (text).
- No join by `class_name` alone was performed.
- Source files were not modified.
