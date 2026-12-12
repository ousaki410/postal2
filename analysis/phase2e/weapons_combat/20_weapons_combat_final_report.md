# Phase 2E-2 — Weapons and Combat System

POSTAL 2 v5100, reverse-engineered from decompiled UnrealScript and the
read-only package database built in Phase 2D. This phase is analysis only:
no gameplay behaviour was implemented, changed, or assumed.

## 1. Scope and evidence standard

- 769 classes and 2748 functions catalogued across 50 packages.
- Every claim is derived from a decompiled function body, a database row,
  or a reference source file. Nothing is inferred from a class or
  function name alone.
- Confidence labels used throughout: **CONFIRMED**, **CORROBORATED**,
  **INFERRED**, **UNKNOWN**. See `16_confidence_summary.md`.
- No numerical gameplay value is reported. `property_defaults` is empty,
  so default values are unavailable and are never guessed.

## 2. Evidence-quality preflight

Six checks were run before any combat analysis, because the Phase 2E-1
call-evidence pipeline had to be re-validated on a different class set.
Full machine-readable record: `00_preflight_evidence_quality.json`.

| # | check | result |
| --- | --- | --- |
| 1 | Evidence-count reconciliation | `has_body=18827`, `placeholder=33`, `unresolved=105` (total 18965) |
| 2 | Phase 2E-1 idempotency | five artifacts re-hashed; all match the recorded MD5 values |
| 3 | State-scoped resolver order | `<State>__<Function>.uc`, then `<Function>.uc`, then `_N` variants |
| 4 | Empty-body scan | 18965 files scanned; 0 truly empty; 232 without a declaration/brace match |
| 5 | Prior-phase no-body cases | nine NPC/AI records have no decompiled body and were confirmed as legitimate absences, not resolver failures |
| 6 | Declaration-header contamination | `LambController.PerformInterestAction` has 1 parenthesised token and no real call; a naive scanner would count the declaration header once. Two same-named records exist (plus `OnePassMove.`); the same-class-only restriction applies to diagram generation, not the full-body scanner |

All six checks pass. Body coverage is complete for every catalogued function, the prior phase is unmodified, and the only token-level contamination found is a declaration header that is excluded from call counts. No check required a change to Phase 2E-1 output.

## 3. Discovery method and its limits

Classes were discovered by two independent routes, and the route is
recorded per class in `discovery_basis`:

- **COMBAT_ROOT_DESCENDANT** (510 classes):
  structural descendants of `Weapon`, `Inventory`, `Ammunition`,
  `Projectile`, `Pickup`, `DamageType`, `P2Weapon`, `P2Projectile`,
  `P2AmmoInv`, `P2WeaponPickup`, `P2WeaponAttachment`,
  `P2DualWieldWeapon`, `P2Explosion`. This route is trustworthy because
  it follows resolved inheritance rows.
- **NAME_PATTERN_CANDIDATE** (259 classes):
  classes whose camel-case tokens start with a weapon/combat keyword but
  which are not structural descendants. This route is unreliable and is
  treated as a lead list, not as proof of combat role. UI framework
  roots (`UWindowBase`, `Interaction`, `Interactions`) are excluded.

Where a stage name would be ambiguous, the call-evidence and lifecycle
tables restrict to structural descendants only.

## 4. Class and function inventory

- classes: **769**; functions with a decompiled body:
  **2748**.
- classes with no functions of their own: **437** — these are
  data-only classes (damage types, pickup markers, configuration).

Classes by package:

| package | classes |
| --- | --- |
| `Inventory` | 202 |
| `PLInventory` | 79 |
| `FX` | 64 |
| `BaseFX` | 60 |
| `AWPStuff` | 53 |
| `EDStuff` | 47 |
| `PLFX` | 46 |
| `Postal2Game` | 41 |
| `AWInventory` | 29 |
| `FX2` | 23 |
| `AWEffects` | 21 |
| `Postal2Holidays` | 17 |
| `PLPawns` | 16 |
| `Engine` | 15 |
| `AWPStuffToo` | 11 |
| `BasePeople` | 8 |
| `P2R` | 7 |
| `AWPawns` | 6 |
| `(name_conflict)_PLGame` | 5 |
| `MoreGame` | 5 |
| `PLGame` | 5 |
| `People` | 2 |
| `PostalArcade` | 2 |
| `AIPack` | 1 |
| `FPSGame` | 1 |
| `MultiStuff` | 1 |
| `Postal2Extras` | 1 |
| `RevSkr01` | 1 |

Class domain tags (a class may carry several):

| domain | classes |
| --- | --- |
| `weapon` | 342 |
| `pickup` | 148 |
| `damage` | 138 |
| `projectile` | 132 |
| `attachment` | 108 |
| `ammo` | 103 |
| `explosion` | 61 |
| `reaction` | 19 |
| `other` | 15 |

## 5. Call evidence

3631 call records were extracted from 2748 function bodies.

| call form | rows |
| --- | --- |
| `DIRECT` | 2122 |
| `VIRTUAL` | 1509 |

| target resolution | rows |
| --- | --- |
| `RECEIVER_UNRESOLVED` | 1509 |
| `SAME_CLASS_FUNCTION` | 1117 |
| `KNOWN_FUNCTION` | 919 |
| `UNRESOLVED` | 86 |

Reading these columns:

- `SAME_CLASS_FUNCTION`: the call token is a declared function of the
  calling class. The call site is certain; dispatch may still be virtual.
- `KNOWN_FUNCTION`: the token matches a function declared somewhere in the
  database. The call site is certain; the receiving class is not proven.
- `RECEIVER_UNRESOLVED`: a member call such as `Other.TakeDamage(...)`.
  The method name is recorded and the receiver is explicitly marked
  unresolved. These are never reported as resolved callees.
- `UNRESOLVED`: a token with no matching declaration. Almost all are
  UnrealScript value constructors (`vect`, `rot`) or engine types
  (`Viewport`, `Mesh`, `Font`), not gameplay calls.

`__NFUN_*` tokens are never treated as ordinary calls. 8036 such tokens were counted and excluded from
every call table and every diagram edge.

## 6. Firing lifecycle

The firing lifecycle is reconstructed from literal calls in `Fire`, the
state-scoped firing states, and the projectile spawn path.
`03_firing_lifecycle.csv` and `02_firing_lifecycle.mmd` carry the edges.

For `P2Weapon`, the state-scoped variants of `Fire` (
`NormalFire`, `ClientFiring`) each repeat the same core sequence:

`HasAmmo` → `LocalFire` / `ServerFire` → `RepeatFire` /
`ServerRapidFire` → `ClientForceFinish` / `ServerForceFinish`

This ordering is CONFIRMED: every step is a literal call token in the
decompiled body. What the sequence does at runtime is not asserted.

## 7. Ammo, projectile, damage, and reaction

| deliverable | rows | subject |
| --- | --- | --- |
| `04_ammo_lifecycle.csv` | 20 | ammo consumption and inventory |
| `05_projectile_lifecycle.csv` | 428 | projectile spawn and travel |
| `06_damage_application.csv` | 82 | damage delivery |
| `07_pawn_damage_reaction.csv` | 393 | pawn reaction to damage |
| `08_player_combat_sequence.csv` | 202 | player-side combat flow |
| `09_npc_combat_sequence.csv` | 1841 | NPC-side combat flow |

The damage-type inventory lists **102** `DamageType`
descendants with their inheritance chains, so the damage taxonomy is
complete without any value being claimed.

## 8. State machine

`12_weapon_state_machine.csv` holds 558 edge-oriented records.

| record type | rows |
| --- | --- |
| `TRANSITION` | 310 |
| `STATE` | 247 |
| `NEXT_STATE` | 1 |

| evidence form | rows |
| --- | --- |
| `NFUN_113_CORROBORATED` | 305 |
| `DECLARED_STATE` | 247 |
| `LITERAL_GOTOSTATE` | 5 |
| `GOTONEXTSTATE` | 1 |

Only `LITERAL_GOTOSTATE` is CONFIRMED. `NFUN_113_CORROBORATED` is
accepted only when the argument literal is a state name in the class or
ancestor namespace, and it stays CORROBORATED. `__NFUN_113__`
targets outside that namespace are dropped rather than guessed.

## 9. Cross-version comparison

769 classes were compared against the v1407 reference trees.

| label | classes |
| --- | --- |
| `KIZOKY_ONLY` | 302 |
| `VERIFIED_CONSERVED` | 253 |
| `UNCOMPARABLE` | 152 |
| `VERIFIED_CHANGED` | 60 |
| `AMBIGUOUS` | 2 |

Comparison is deliberately conservative:

- `VERIFIED_CONSERVED` requires an identical function-name multiset and an
  identical set of states owning at least one function, against a
  reference source.
- `VERIFIED_CHANGED` means at least one of those sets differs. It records a
  structural difference, not a behavioural one. The comparison is on
  declarations, not on source bytes.
- `KIZOKY_ONLY` means only one reference exists, so conservation cannot be
  corroborated. This dominates the AWP/ED/extension packages.
- `UNCOMPARABLE` means no reference source exists for the class.
- `V5100_ONLY` means the class exists in no reference tree at all. It is
  only assignable when the class name is unambiguous, so it can never
  mask a failed reference lookup.
- `AMBIGUOUS` means the class name maps to more than one class, so no
  absence or conservation claim is safe. It is checked before the
  `V5100_ONLY` branch for exactly that reason.

No class is `V5100_ONLY`: every discovered class resolves to at least
one reference source.

2 class(es) are `AMBIGUOUS` because the name maps to more
than one class, so reference absence and conservation cannot be
asserted: `MachineGunMuzzleFlash` (Inventory), `ShotgunMuzzleFlash` (Inventory).

Reference sources are located case-insensitively. UnrealScript
identifiers are case-insensitive, and the reference trees disagree with
v5100 on capitalisation in places (v5100 declares
`MachineGunMuzzleFlash`; the reference file is
`MachinegunMuzzleFlash.uc`). An exact-case lookup would report such a
class as absent from the reference, which would be a false
`V5100_ONLY`.

## 10. Properties

**1122** property declarations are catalogued for
**178** classes. The
`property_defaults` table has zero rows in the Phase 2D database, so every
row is marked `declaration_only` and no default value is reported.

## 11. Diagrams

All nine diagrams are generated from the CSVs above, not drawn by hand.

| diagram | edges | subject |
| --- | --- | --- |
| `01_weapon_inheritance.mmd` | 769 | Weapon/combat class inheritance |
| `02_firing_lifecycle.mmd` | 481 | Firing lifecycle call graph |
| `03_ammo_lifecycle.mmd` | 10 | Ammo lifecycle call graph |
| `04_projectile_lifecycle.mmd` | 386 | Projectile lifecycle call graph |
| `05_damage_application.mmd` | 79 | Damage application call graph |
| `06_pawn_damage_reaction.mmd` | 325 | Pawn damage reaction call graph |
| `07_player_combat_sequence.mmd` | 56 | Player combat sequence |
| `08_npc_combat_sequence.mmd` | 972 | NPC combat sequence |
| `09_weapon_state_transitions.mmd` | 204 | Weapon state transitions |

Node identity is class-qualified (`caller::Function`) or keyed by
`class_id` (`class::<id>`) so that identical function names in different
classes never merge into one node. Inheritance edges are solid when the
database resolved them and dashed when they come from a reference source
declaration.

## 12. Unresolved items

`14_unresolved_items.csv` has 9631 rows.

This table is token-level, not body-level: every catalogued function has a
decompiled body, so a body-level list would be empty and would hide the
real residual uncertainty.

| item kind | rows |
| --- | --- |
| `nfun_macro` | 8036 |
| `receiver` | 1509 |
| `call_token` | 86 |

| status | rows |
| --- | --- |
| `UNKNOWN` | 8036 |
| `RECEIVER_UNRESOLVED` | 1509 |
| `UNRESOLVED` | 86 |

Residual uncertainty is therefore recorded per token, not per class:

- 1509 member calls carry
  `RECEIVER_UNRESOLVED`: the method name is known, the receiver class is
  not proven.
- 305 state transitions carry `NFUN_113_CORROBORATED`.
- 152 classes are
  `UNCOMPARABLE` because no reference source exists.
- 2 classes are
  `AMBIGUOUS` because their name maps to more than one class.

## 13. Validation

`19_validation.json` records the measurable run conditions. The database
was opened with a read-only URI (`mode=ro`); `function_calls` remains empty
because Phase 2D never populated it and this phase does not write to the
database. All Phase 2E-1 artifacts are byte-identical to their recorded
hashes.

Re-running the analysis and the diagram generator reproduces every
deliverable byte-for-byte.

## 14. Conclusions

- **CONFIRMED.** The v5100 weapon hierarchy is rooted in the Engine
  `Weapon`/`Inventory`/`Projectile`/`Ammunition`/`Pickup`/`DamageType`
  classes and extended by the `P2*` Postal2Game classes. Inheritance is
  database-resolved for 725 edges and reference-declared for
  44 more.
- **CONFIRMED.** Firing in `P2Weapon` routes through literal calls to
  `HasAmmo`, `LocalFire`/`ServerFire`, `RepeatFire`/`ServerRapidFire`,
  and the `*ForceFinish` pair, in every firing state.
- **CORROBORATED.** `__NFUN_113__('X')` is `GotoState('X')`, based on
  1814 agreeing and 96 disagreeing
  reference bodies (95.0% agreement), and on
  300 of 336 arguments naming a state in the class or
  ancestor namespace.
- **CORROBORATED.** 305 state transitions are reconstructed from that
  mapping; 5 more are literal and CONFIRMED.
- **INFERRED.** 1509 member calls have a known method name but an
  unresolved receiver. Their targets are not claimed.
- **UNKNOWN.** 8036 `__NFUN_*` tokens other than `__NFUN_113__` have no
  resolved meaning and are excluded everywhere.
- **UNKNOWN.** All property default values, because no defaults were
  extracted.

No gameplay behaviour, balance value, or timing constant is asserted
anywhere in this phase. That boundary is the point of the phase.

