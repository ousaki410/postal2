# ACTOR.PREBEGINPLAY LEVEL.GAME NULL GUARD CLOSURE

POSTAL 2 v5100 — Early Actor PreBeginPlay GRI/PRI/Mutator Closure Study

**Date:** Sat Nov 28 2026
**Target directory:** `analysis/phase2f/early_actor_prebeginplay_gri_pri_mutator_closure/temporal_consistency_resolution/actor_guard_closure/`

## Executive Conclusion

**Final Classification:** `LEVEL_GAME_NULL_GUARD_ABSENT`

The POSTAL 2 v5100 `Actor.PreBeginPlay` implementation **does not contain an explicit `Level.Game != None` guard** before accessing `Level.Game.BaseMutator.CheckRelevance(self)`. The guard expression directly dereferences `Level.Game.BaseMutator` without a prior independent null check on `Level.Game`.

When `Level.Game == NULL` (the proven state during GRI's `Actor.PreBeginPlay` execution), the expression `Level.Game.BaseMutator.CheckRelevance(self)` involves a null-receiver access at the script level. The decompiled source provides no evidence of a protective branch, short-circuit prevention, or alternative path that avoids this dereference.

The short-circuit evaluation order **cannot be proven** from the available decompiled evidence because the `__NFUN_*` operator identities (logical NOT, AND, OR, comparison) are not independently resolved.

**Null receiver semantics** at the native VM level remain `NULL_RECEIVER_SEMANTICS_UNRESOLVED` — this analysis covers only the script-level guard structure.

---

## 1. Exact Guard Structure

### Source Locator
- **File:** `decompiled_functions/postal2__Engine__892b95e71d76/Actor/PreBeginPlay.uc`
- **Line:** 12
- **Bytecode annotation:** `// End:0x52`

### Complete Implementation
```uc
event PreBeginPlay()
{
    // End:0x52
    if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bGameRelevant), __NFUN_155__(int(Level.NetMode), int(NM_Client))), __NFUN_129__(Level.Game.BaseMutator.CheckRelevance(self))))
    {
        __NFUN_279__();   // Destroy()
    }
    return;
}
```

### Guard Expression (Decompiled)
```
__NFUN_130__(
    __NFUN_130__(
        __NFUN_129__(bGameRelevant),
        __NFUN_155__(int(Level.NetMode), int(NM_Client))
    ),
    __NFUN_129__(Level.Game.BaseMutator.CheckRelevance(self))
)
```

### Expression Tree (Inferred Structure)
```
                          ┌── __NFUN_129__(bGameRelevant)
                      ┌───┤
                      │   └── __NFUN_155__(int(Level.NetMode), int(NM_Client))
                  ┌───┤
                  │   └── __NFUN_130__( ... , ... )  ← outer combine 1
Root ─────────────┤
                  │   ┌── Level.Game.BaseMutator.CheckRelevance(self)
                  └───┤
                      └── __NFUN_129__( ... )        ← NOT of CheckRelevance?
                          └── __NFUN_130__( ... , ... )  ← outer combine 2
```

---

## 2. Level.Game Null Guard Analysis

### Explicit Level.Game != None Check
**ABSENT.** No independent condition testing `Level.Game != None` or `Level.Game != null` appears in the visible expression.

### BaseMutator != None Check
**ABSENT.** No independent condition testing `BaseMutator != None` appears before the `CheckRelevance` call.

### Direct Dereference Path
The expression `__NFUN_129__(Level.Game.BaseMutator.CheckRelevance(self))` requires:
1. `Level.Game` to be a valid object reference (not `None`)
2. `Level.Game.BaseMutator` to be a valid object reference (not `None`)
3. `CheckRelevance` to be callable on that BaseMutator instance

When `Level.Game == NULL` (proven for GRI.PreBeginPlay), step 1 fails at the script level — the dereference `Level.Game.BaseMutator` is a null-receiver field access.

---

## 3. Short-Circuit Evaluation Order

### Operator Identity Status
| Token | Hypothesized Meaning | Evidence Status |
|---|---|---|
| `__NFUN_129__(x)` | Logical NOT (`!x`) or unary negation | **UNRESOLVED** — single-arg, but polarity unknown |
| `__NFUN_130__(a,b)` | Binary combinator: AND / OR / EQ / NE / etc. | **UNRESOLVED** — two-arg, operator unknown |
| `__NFUN_155__(a,b)` | Comparison: `==` / `!=` / `<` / `>` / etc. | **UNRESOLVED** — two-arg, operator unknown |
| `__NFUN_279__()` | `Destroy()` (confirmed by context) | **RESOLVED** by contextual usage |

### Evaluation Order Proof
**UNRESOLVED.**

Without knowing whether `__NFUN_130__` implements short-circuiting AND (`&&`) or OR (`||`), or whether it is a non-short-circuiting bitwise/boolean operator, the evaluation order of the right operand (`__NFUN_129__(Level.Game.BaseMutator.CheckRelevance(self))`) cannot be determined from the decompiled source alone.

**No bytecode, VM dispatch trace, or compiler metadata** is available to prove short-circuit behavior.

---

## 4. GRI Inheritance Verification

### Class Hierarchy
```
GameReplicationInfo (class_id 1308)
    → ReplicationInfo (no functions)
        → Info
            → Actor (defines PreBeginPlay)
```

### Override Status
| Class | PreBeginPlay Override? | Source |
|---|---|---|
| Actor | **YES** (original definition) | `decompiled_functions/.../Actor/PreBeginPlay.uc` |
| Info | NO | DB: no PreBeginPlay function |
| ReplicationInfo | NO | DB: no functions at all |
| GameReplicationInfo | NO | DB: functions = Timer, RemovePRI, PostNetBeginPlay, AddPRI, PostBeginPlay, Reset |

### Conclusion
GRI **inherits `Actor.PreBeginPlay` unchanged**. No override, no `Super` call, no modification. GRI's `Actor.PreBeginPlay` executes the exact guard expression shown above.

---

## 5. State Separation During GRI.PreBeginPlay

| State Variable | Value at GRI.PreBeginPlay | Classification |
|---|---|---|
| `Level.Game` | `NULL` | **PROVEN** (call-path bridge + temporal order) |
| `Level.Game.BaseMutator` | `NOT_APPLICABLE` | **DERIVED** (field access on NULL receiver) |
| `BaseMutator` (GameInfo field) | `NULL` | **PROVEN** (InitGame not yet run) |

**Critical distinction:** When `Level.Game == NULL`, `BaseMutator` is **not** an independently observed NULL field — it is inaccessible because its container (`Level.Game`) is NULL. The two states are not equivalent.

---

## 6. Null Receiver Boundary

### Script-Level Protection
**NONE PROVEN.** The decompiled guard expression provides no evidence of a branch that avoids `Level.Game.BaseMutator` when `Level.Game == NULL`.

### Native VM Semantics
**`NULL_RECEIVER_SEMANTICS_UNRESOLVED`.** This analysis covers only the script-level guard structure. Whether the UnrealScript VM:
- crashes with "Accessed None"
- returns a default value (false/0/None)
- invokes a null-receiver handler
- exhibits undefined behavior

...cannot be determined from static decompiled source or available binary evidence. No bytecode trace, VM native implementation, or "Accessed None" handler for `CheckRelevance` is available.

---

## 7. Final Classification

| Question | Answer |
|---|---|
| Is there an explicit `Level.Game != None` guard? | **NO** — `LEVEL_GAME_NULL_GUARD_ABSENT` |
| Is short-circuit evaluation order proven? | **NO** — `SHORT_CIRCUIT_UNRESOLVED` |
| Does GRI inherit the unguarded implementation? | **YES** — `INHERITANCE_CONFIRMED` |
| What is the script-level state at GRI.PreBeginPlay? | `Level.Game == NULL` → dereference unavoidable in visible code |
| Native null-receiver behavior? | `NULL_RECEIVER_SEMANTICS_UNRESOLVED` (separate classification) |

---

## Evidence Locators Summary

| Evidence | Locator |
|---|---|
| Actor.PreBeginPlay source | `decompiled_functions/postal2__Engine__892b95e71d76/Actor/PreBeginPlay.uc:12` |
| GRI function list (no PreBeginPlay) | `database/postal2_reverse.sqlite3` query: class_name='GameReplicationInfo' |
| ReplicationInfo function list (empty) | `database/postal2_reverse.sqlite3` query: class_name='ReplicationInfo' |
| Call-path bridge (Level.Game NULL at GRI.PreBeginPlay) | `temporal_consistency_resolution/callpath_bridge/03_temporal_bridge_validation.csv` TC009 |
| Temporal order proof | `temporal_consistency_resolution/02_level_game_write_order.csv` W001 |

---

## Integrity Verification

| Artifact | Status |
|---|---|
| Database SHA-256 | PASS (`a2180db58a2725acff3f73e60c90df1f9506fd822764adc5be579985bda55bb3`) |
| Binary SHA-256 | PASS (`324c3916be1a7f315b830b9c88cac65ef7a326de7012d4b8586f58f17294bb29`) |
| Binary BuildID | PASS (`ec7371ec7e7f2612669d1d1df3afcf4c3e9fa870`) |
| Binary Size | PASS (54,057,265 bytes) |
| All prior deliverables | PASS (byte-identical) |
| Scratch artifacts | PASS (removed) |