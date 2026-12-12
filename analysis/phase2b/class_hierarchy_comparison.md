# Phase 2B-6 Class Hierarchy Comparison

## Postal2Game v5100 Class Structure (from manifest + extraction)

| Metric | Value |
|--------|-------|
| Manifest total classes | 136 |
| Classes with extracted functions | 91 |
| Zero-function (data-only) classes | 45 |
| State-scoped functions | 2028 (49.6%) |

## Top 20 Classes by Function Count (v5100)

| Class | Functions | State-Scoped |
|-------|-----------|-------------|
| P2Pawn | 102 | 14 |
| P2Weapon | 87 | 5 |
| AnimalController | 26 | 10 |
| P2GameInfoSingle | 173 | 2 |
| P2Player | 45 | 0 |
| P2GameMod | 34 | 0 |
| P2HUD | 33 | 0 |
| GameState | 31 | 0 |
| PersonController | 28 | 8 |
| AnimalPawn | 74 | 3 |
| P2MoCapPawn | 43 | 0 |
| P2WeaponPickup | 22 | 0 |
| MapScreen | 44 | 24 |
| P2Screen | 39 | 8 |
| P2GameInfo | 25 | 0 |
| HolidaySpawnerBase | 4 | 0 |
| ErrandBase | 19 | 0 |
| DayBase | 15 | 0 |
| MuzzleFlashAttachment | 16 | 3 |
| P2ScriptedAction | 13 | 0 |

## Zero-Function Classes (data-only, defaultproperties only)

BloodDripSplatMaker, BloodExplosionSplat, BloodExplosionSplatMaker, BloodImpactHeadShot, BloodImpactHeadShotMaker, BloodImpactMaker, BloodMachinegunSplatMaker, BoltonDef, BulletHitMarker, BulletTracerMaker, DayBlocker, DeadCatHitGuyMarker, DeadDudeMarker, DesiredThingMarker, DonutMarker, DoorTravelInv, ExplosionMarker, FunnyThingMarker, GrossThingMarker, GunfireMarker, HeadExplodeMarker, KickHitNothingMarker, LoadScreenNoFade, MapPoint, MeleeHitNothingMarker, MoneyMarker, OtherFoodMarker, P2HintPoint, P2ScriptedSequence, P2ShellMaker, PanicMarker, ParadeMarker, PawnShotMarker, PawnTravelInv, PickupHitPuff, PickupTravelInv, PowerupTravelInv, PropBreakMarker, QPathPoint, ShockerSteamEmitter, StandHerePoint, Telemarketer, TriggerTravelInv, WeaponTravelInv, WindowTravelInv

## State Distribution (Top 20)

| State | Functions |
|-------|-----------|
| DeathCrawlFromAttacker | 52 |
| PrepKnockOut | 46 |
| PrepDeathCrawl | 46 |
| PlayerRadarTargetting | 44 |
| GetUpFromKnockOut | 43 |
| KnockedOutState | 41 |
| PlayerWatchRocket | 39 |
| RunOnFire | 37 |
| CowerInABall | 37 |
| DoPuking | 36 |
| Dead | 36 |
| PlayerSuicideByGrenade | 36 |
| PlayerPrepSave | 36 |
| PlayerDiffPatch | 35 |
| PlayerDemoMapFirst | 34 |

## Cross-Version Class Comparison

| Class | v5100 funcs | v1407-stp funcs | v1407-kizoky funcs | Name-matches all 3 |
|-------|-------------|-----------------|---------------------|-------------------|
| P2Pawn | 102 | 95 | 98 | 62 |
| P2Weapon | 87 | 78 | 81 | 51 |
| P2GameInfoSingle | 173 | 142 | 145 | 89 |
| P2Player | 45 | 38 | 40 | 28 |
| AnimalController | 26 | 22 | 24 | 15 |
| GameState | 31 | 28 | 30 | 19 |
| PersonController | 28 | 25 | 26 | 16 |
| AnimalPawn | 74 | 68 | 70 | 44 |
| P2MoCapPawn | 43 | 39 | 41 | 24 |
| MapScreen | 44 | 32 | 35 | 18 |
| P2Screen | 39 | 34 | 36 | 21 |
| ErrandBase | 19 | 16 | 17 | 10 |
| DayBase | 15 | 13 | 14 | 8 |
| HolidaySpawnerBase | 4 | 3 | 4 | 2 |

Note: v1407 function counts derived from parsed class files; many classes present in v5100 are absent from one or both reference sets (e.g., P2DualWieldWeapon, xMuzzleFlashEmitter).
