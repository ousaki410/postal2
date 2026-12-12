# Phase 2E-1: Evidence-Based Reverse Engineering of the POSTAL 2 NPC & AI System

Final report for Phase 2E-1. Research only: no game code was modified, and the Phase 2D database was read but never written.

## Executive Summary

The NPC/AI system consists of **374** classes (129 Controller descendants, 245 Pawn descendants), **8628** functions (of which 4364 are state-scoped) and **859** declared states.

Behavior is organised primarily through UnrealScript state machines: the seven core systems (lifecycle, state machine, perception, relationships, movement, combat, damage/death) are implemented as states plus state-scoped event handlers rather than as a single central decision function.

### Findings by confidence

- **CONFIRMED** (1004 evidence records): class inheritance, state declarations verified against reference source, and literal state-transition calls found in decompiled bodies.
- **CORROBORATED** (71 records): cross-version function-name agreement and states that exist in the v5100 binary but not in the v1407 reference source.
- **INFERRED / UNKNOWN**: see section 7. No behavior was promoted without a supporting evidence record.

## 1. Method

1. Read `classes`, `class_inheritance`, `functions`, `states` from `database/postal2_reverse.sqlite3` (Phase 2D, schema 2D-1.0).
2. Resolve every class ancestry chain from DB inheritance, falling back to the `class X extends Y` declaration in `ref/v1407-stp` / `ref/v1407-kizoky` when a DB parent is missing.
3. Select classes descending from `Controller` or `Pawn`, excluding non-gameplay infrastructure (ACTION_ scripts, mutators, shell/menu, FX, projectiles, pickups, weapon attachments).
4. Classify functions into seven domains with keyword matching (a function may hit several domains).
5. Parse decompiled `.uc` bodies for literal call tokens, discarding `__NFUN_*` obfuscated macros and UnrealScript keywords.
6. Compare against the v1407-stp and v1407-kizoky reference sources by declaration name and state name.

## 2. Class Inventory

**374** classes: 129 Controllers, 245 Pawns.

Inheritance depth and chains are recorded per class in `01_npc_ai_class_inventory.csv` (column `inheritance_chain`).

### Core chain (from DB `class_inheritance`)

```
Controller
  AIController
    ScriptedController
      FPSController
        LambController
          PersonController
            BystanderController
            PoliceController
  PlayerController
    FPSPlayer
Pawn
  FPSPawn
    P2Pawn
      P2MoCapPawn
    AnimalPawn
```

Classes per package: PLPawns (118), AWPawns (49), AIPack (39), BasePeople (35), People (31), MultiStuff (30), Postal2Holidays (21), Engine (10), Postal2Game (7), PLGame (7).

## 3. Function Inventory

- **8628** functions, 4364 state-scoped.
- Function types: {'function': 8204, 'event': 424}.
- Native status: {'script': 8586, 'native': 42}.
- Body status: has_body 8619, placeholder 9, unresolved 0.

Largest classes by function count:

| Class | Package | Functions |
|---|---|---:|
| PersonController | Postal2Game | 1622 |
| P2Player | Postal2Game | 626 |
| PoliceController | AIPack | 318 |
| PlayerController | Engine | 276 |
| BystanderController | AIPack | 262 |
| DogController | AIPack | 221 |
| Bot | MultiBase | 189 |
| AWZombieController | AWPawns | 171 |

## 4. AI State Machine

**859** states across NPC/AI classes: 630 confirmed against reference source, 49 present only in the v5100 binary, 180 with no reference class to compare.

### Literal state transitions

Edges below come from `GotoStateSave('StateName')` calls found in decompiled PersonController bodies. They are call sites, not proof that every call executes at runtime.

| Source function | Target state | Observed calls |
|---|---|---:|
| damageAttitudeTo | AttackedWhileAttacking | 4 |
| CheckInterest | AssessAttacker | 4 |
| PickNextDestination | WalkToTargetFindAttacker | 3 |
| BeginState | Thinking | 3 |
| damageAttitudeTo | FleeFromAttacker | 3 |
| DecideNextState | Thinking | 3 |
| DangerPawnBump | ConfusedByDanger | 2 |
| SetupBackStep | OnePassMove | 2 |
| InterimChecks | LookAroundForTrouble | 2 |
| CheckToMoveAround | RunToAttacker | 2 |
| CheckWeaponReady | KickAttacker | 2 |
| HeadToNextTarget | RunToTargetFromDanger | 2 |
| AnimEnd | WatchForViolence | 2 |
| TryToSendAway | HeadBack | 2 |
| CantFindPath | ShootAtAttackerDistance | 2 |

Full graph: `ai_state_transitions.mmd`.

## 5. Seven Core Systems

| Domain | Function hits | Representative keywords |
|---|---:|---|
| combat | 2679 | Attack, Shoot, Fire, Aim, Weapon, Target, Reload, Melee |
| state_machine | 1479 | BeginState, EndState, GotoState, Tick, Timer |
| movement | 1335 | MoveTo, Walk, Run, Flee, Patrol, Destination, Rotate |
| perception | 952 | CanSee, Hear, LineOfSight, Detect, Recognize, Find |
| damage_death | 943 | TakeDamage, NotifyTakeHit, Died, Health, Gib, Corpse |
| relationships | 876 | SameGang, Friend, Enemy, Gang, Greet, Say, Report |
| lifecycle | 802 | Possess, UnPossess, Spawn, BeginPlay, Destroyed, Restart |

Domain membership is keyword-based and overlapping; a function can be counted in several domains. Per-domain function lists are in `04`–`09`.

### A. NPC lifecycle

802 functions match lifecycle keywords (spawn, possess, begin play, destroy, respawn). See `04_npc_lifecycle.csv`.

### B. AI state machine

1479 functions match state-machine keywords. The state machine is the primary control structure of the AI: `GotoStateSave` / `GotoNextState` calls inside state handlers drive transitions. See `03_ai_state_machine.csv`.

### C. Perception / decision making

952 functions match perception keywords. Confirmed named calls include `CanSeePawn` from `PersonController.CheckObservePawnLooks`, and `DetectAttacker` called by `DetectAttackerSomehow` and `DetectAttackerOrQuit`. See `05_perception_decision.csv`.

### D. Relationships / social behavior

876 functions match relationship keywords. Dialogue/attitude functions (`Say`, `PrintDialogue`, `FriendWithMe`, `damageAttitudeTo`) recur across Bystander/Police controllers. See `06_relationships_social.csv`.

### E. Movement / navigation

1335 functions match movement keywords. Named calls such as `TargetClosestPathnode`, `CheckForObstacles` and `CantFindPath` appear in `LambController.SetActorTarget`. See `07_movement_navigation.csv`.

### F. Combat AI

2679 functions match combat keywords, the largest domain. Confirmed call chains include `DetectAttackerSomehow -> DetectAttacker -> SaveAttackerData`, `EvaluateAttacker -> SwitchToBestWeapon`, and `PoliceController.TellHimToDropWeapon -> GetAggressiveState`. See `08_combat_ai.csv` and `combat_decision_flow.mmd`.

### G. Damage / death reactions

943 functions match damage/death keywords. `PersonController.damageAttitudeTo` is the highest-fan-out handler, calling `MakeMoreAlert`, `Say`, `SetAttacker`, `GetAngryFromDamage` and `PerformStrategicMoves`; `NotifyTakeHit` calls `DoGetKnockedOut`, `DervishAttack` and `LimbChoppedOff`. See `09_damage_death.csv` and `damage_death_flow.mmd`.

## 6. Cross-Version Comparison

Comparison priority: exact identity → class+state+function name → signature → control-flow counts → call relationships → property/reference relationships. Nothing is promoted to VERIFIED without an evidence-table entry.

| Class | Package | v5100 funcs | v5100 states | stp funcs | stp overlap | kizoky funcs | kizoky overlap |
|---|---|---:|---:|---:|---:|---:|---:|
| Controller | Engine | 99 | 2 | 78 | 77 | 79 | 78 |
| AIController | Engine | 20 | 0 | 19 | 19 | 19 | 19 |
| Pawn | Engine | 122 | 1 | 121 | 121 | 122 | 122 |
| PlayerController | Engine | 187 | 15 | 171 | 167 | 183 | 179 |
| ScriptedController | FPSGame | 33 | 2 | 30 | 30 | 33 | 33 |
| FPSController | FPSGame | 31 | 0 | 27 | 26 | 30 | 29 |
| FPSPawn | FPSGame | 66 | 0 | 63 | 62 | 67 | 66 |
| FPSPlayer | FPSGame | 16 | 0 | 3 | 3 | 16 | 16 |
| LambController | Postal2Game | 137 | 8 | 127 | 126 | 138 | 137 |
| PersonController | Postal2Game | 271 | 142 | 243 | 238 | 265 | 260 |
| AnimalController | Postal2Game | 22 | 5 | 21 | 21 | 21 | 21 |
| P2Pawn | Postal2Game | 123 | 2 | 119 | 118 | 123 | 122 |
| P2MoCapPawn | Postal2Game | 244 | 2 | 186 | 185 | 245 | 244 |
| AnimalPawn | Postal2Game | 73 | 1 | 73 | 72 | 74 | 73 |
| P2Player | Postal2Game | 311 | 18 | 243 | 238 | 308 | 303 |
| BystanderController | AIPack | 115 | 39 | 52 | 52 | 74 | 73 |
| PoliceController | AIPack | 133 | 63 | 102 | 102 | 115 | 115 |
| RedneckController | AIPack | 1 | 0 | 1 | 1 | 1 | 1 |
| ProtestorController | AIPack | 0 | 0 | 0 | 0 | 0 | 0 |
| RobberController | AIPack | 11 | 4 | 7 | 7 | 7 | 7 |
| VinceController | AIPack | 6 | 5 | 5 | 5 | 5 | 5 |
| PriestController | AIPack | 3 | 1 | 2 | 2 | 3 | 3 |
| SeekerController | AIPack | 0 | 0 | 0 | 0 | 0 | 0 |
| RWSController | AIPack | 7 | 5 | 6 | 6 | 6 | 6 |
| AWBystanderController | AWPawns | 32 | 5 | 0 | 0 | 23 | 17 |
| AWZombieController | AWPawns | 83 | 25 | 0 | 0 | 83 | 83 |
| AWCowController | AWPawns | 26 | 11 | 0 | 0 | 22 | 22 |
| AWElephantController | AWPawns | 8 | 2 | 0 | 0 | 8 | 8 |
| AWMilitaryController | AWPawns | 51 | 13 | 0 | 0 | 35 | 35 |
| AWScaredGaryController | AWPawns | 2 | 0 | 0 | 0 | 2 | 2 |
| AWHeadDogController | AWPawns | 11 | 3 | 0 | 0 | 11 | 11 |
| AWCowBossController | AWPawns | 34 | 9 | 0 | 0 | 34 | 34 |

Observations:

- The v5100 binary consistently declares more functions than either v1407 source tree for the gameplay controllers, e.g. PersonController 271 (v5100) vs 243 (stp) vs 265 (kizoky).
- `AWPawns` classes exist only in v1407-kizoky, not in v1407-stp, which is recorded as a source-set difference, not a mapping failure.
- Function-name overlap for the engine base classes is high (Controller 77/99, Pawn 121/122), supporting shared lineage.

## 7. Gaps and Unresolved Items

| Status | Count | Interpretation |
|---|---:|---|
| no_ref_source | 133 | no matching .uc in v1407-stp or v1407-kizoky |
| ref_mismatch | 49 | state exists in v5100 binary but not declared in the v1407 reference source |
| placeholder | 9 | native-only declaration, no decompilable body |
| TOTAL | 191 | |

### Explicit unknowns

- **`__NFUN_*` targets.** Obfuscated call macros dominate decompiled bodies (e.g. `__NFUN_119__`, `__NFUN_130__`). Their real targets are UNKNOWN and are excluded from all call counts. Any behavioral claim that depends on them remains UNKNOWN.
- **Combat/damage flow ordering.** The Mermaid combat and damage diagrams show observed named-call edges only. They do not establish runtime ordering or branch conditions; the true flow is UNKNOWN where it depends on `__NFUN_*` or on state code not present in a body.
- **Native functions.** 42 NPC/AI functions are declared native; their behavior lives in C++ and is not recoverable from UnrealScript.
- **Missing decompiled bodies.** The resolver reports 647 missing bodies; these are catalogued, not guessed.

## 8. Reproducibility

- `tools/phase2e/analyze_npc_ai.py` regenerates deliverables 01–15 deterministically; re-running produces identical row counts.
- `tools/phase2e/generate_npc_ai_diagrams.py` regenerates the five Mermaid diagrams from the DB and decompiled bodies.
- `tools/phase2e/make_report.py` regenerates deliverables 16 and this report from the artifact files.
- The database is opened read-only by these tools; Phase 2D data is never modified.

## 9. Deliverables

| # | Artifact | Format | Contents |
|---|---|---|---|
| 01 | `01_npc_ai_class_inventory.csv` | CSV | All discovered NPC/AI classes |
| 02 | `02_npc_ai_function_inventory.csv` | CSV | All NPC/AI functions |
| 03 | `03_ai_state_machine.csv` | CSV | AI states with ref-source cross-check |
| 04 | `04_npc_lifecycle.csv` | CSV | Lifecycle-domain functions |
| 05 | `05_perception_decision.csv` | CSV | Perception/decision-domain functions |
| 06 | `06_relationships_social.csv` | CSV | Relationship/social-domain functions |
| 07 | `07_movement_navigation.csv` | CSV | Movement/navigation-domain functions |
| 08 | `08_combat_ai.csv` | CSV | Combat-domain functions |
| 09 | `09_damage_death.csv` | CSV | Damage/death-domain functions |
| 10 | `10_function_evidence.csv` | CSV | Per-function call evidence (core classes) |
| 11 | `11_cross_version_comparison.csv` | CSV | v5100 vs v1407-stp vs v1407-kizoky |
| 12 | `12_class_hierarchy.json` | JSON | NPC/AI class hierarchy |
| 13 | `13_npc_ai_statistics.json` | JSON | Aggregate statistics |
| 14 | `14_unresolved_items.csv` | CSV | Unresolved items / gaps |
| 15 | `15_evidence_index.csv` | CSV | Traceable evidence records |
| 16 | `16_confidence_summary.md` | MD | Confidence summary |
| — | `lifecycle_state_transitions.mmd` | Mermaid | Lifecycle evidence overview |
| — | `controller_pawn_hierarchy.mmd` | Mermaid | Controller/Pawn inheritance |
| — | `ai_state_transitions.mmd` | Mermaid | PersonController state transitions |
| — | `combat_decision_flow.mmd` | Mermaid | Combat named-call evidence |
| — | `damage_death_flow.mmd` | Mermaid | Damage/death named-call evidence |
| — | `npc_ai_final_report.md` | Markdown | This report |

