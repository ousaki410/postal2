# Validation: `__NFUN_113__` is the decompiler rendering of `GotoState`

This table records the evidence used to treat `__NFUN_113__('X')` as a
state transition. The claim is **CORROBORATED**, not CONFIRMED, because it
rests on consistent statistical evidence rather than on a decompiler
symbol table (the v5100 packages contain no such table).

## Test A — semantic domain of the string argument

If `__NFUN_113__` were an ordinary function, its string arguments would be
arbitrary. They are instead confined to the class state namespace.


- `__NFUN_113__` call sites scanned: **336**
- single string-literal argument: **321**
- argument names a declared state of the class or an ancestor, or is `None`:
  **300 / 336** (89.29%)
- argument outside the state namespace: **21**
- wrong arity: **5**; non-literal argument: **10**

Arguments outside the state namespace (these are the exceptions that
make the rule useful — they mark where the mapping is unsafe):


| class | function | argument |
| --- | --- | --- |
| LavaSpewProjectile | Destroyed | `Fading` |
| EnsmallenWeapon | AnimEnd | `ShrinkingTarget` |
| SledgeProjectile | StartFalling | `FallingDown` |
| ScytheProjectile | StartFalling | `FallingDown` |
| MacheteProjectile | TouchThrower | `Pickup` |
| BaseballBatAmmoInv | PopTheirHeadOff | `Dead` |
| MightyFootAmmoInv | PopTheirHeadOff | `Dead` |
| CatLauncherWeapon | AddController | `FallingStartDervishRocket` |
| CatLauncherWeapon | AddController | `FallingFar` |
| GrenadeLauncherWeapon | SpawnCatRocket | `FallingGrenade` |
| DynamiteProjectile | MakePickup | `Pickup` |
| GrenadeWeapon | DropCat | `FallingGrenade` |
| GrenadeProjectile | MakePickup | `Pickup` |
| NapalmProjectile | GenExplosion | `PouringAndDying` |
| NapalmProjectile | Destroyed | `PouringAndDying` |
| CatRocket | SpawnCrazyCat | `FallingStartDervishRocket` |
| CowHeadProjectile | TakeDamage | `WaitAndFade` |
| CowHeadProjectile | MakeAnthBall | `WaitAndFade` |
| CowHeadProjectile | Destroyed | `WaitAndFade` |
| MrDKNadeProjectile | MakePickup | `Pickup` |
| ScissorsProjectile | HitWall | `Pickup` |

## Test B — arity and argument position

Every one of the 336 scanned call sites takes exactly one argument
(5 exceptions), matching the single `name` parameter of
`GotoState`. A function with an unrelated purpose would not exhibit this
uniformity across hundreds of independent call sites.

## Test C — cross-check against v1407 reference sources

For functions where a matching reference body could be located, the
multiset of decompiled `__NFUN_113__` targets is compared with the
`GotoState` targets written in the reference source.


- compared functions: **1910**
- identical transition multiset: **1814** (95.0%)
- different: **96**
- no comparable reference body: **361**

Disagreements are retained in `00_nfun_goto_differences.csv` rather than
discarded. Two causes were identified by inspection:


1. **Version difference.** v5100 contains transitions that do not exist in
   the v1407 sources, and vice versa. This is direct evidence of change
   between builds and is carried into the cross-version comparison.
2. **State-scoped overload selection.** When a class declares the same
   function name in several states, the reference-side selector can pick a
   different overload than the decompiled file. The decompiled side is
   authoritative for v5100; the reference side is only a cross-check.

## Conclusion

`__NFUN_113__('X')` is treated as **`GotoState('X')`** with status
**CORROBORATED**. It is *not* promoted to CONFIRMED, and it is never
silently substituted for a genuine named call. All other `__NFUN_*`
macros remain **UNKNOWN** and are excluded from every call count and
every diagram edge in this phase.
