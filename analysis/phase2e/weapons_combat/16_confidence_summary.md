# Confidence summary — weapons and combat (Phase 2E-2)

Every figure below is derived from the deliverable tables; no counts
were entered by hand.

## Function-level confidence

- functions catalogued: **2748**
- CONFIRMED (has at least one literal named call): **1185**
- CORROBORATED (only member/virtual calls): **383**
- INFERRED (no usable call token, body present): **1180**
- UNKNOWN (no decompiled body, or file not found): **0**

## Call-token form distribution

- literal named calls: **2122**
- member/virtual calls (target class not proven): **1509**
- class casts (not counted as calls): **1310**
- `__NFUN_*` tokens (UNKNOWN target, excluded everywhere): **8036**

## State-transition evidence

`__NFUN_113__('X')` is treated as `GotoState('X')` with status
**CORROBORATED**, based on three independent tests reported in
`00_nfun_goto_validation.md`. All other `__NFUN_*` tokens remain
**UNKNOWN** and are excluded from every count and every diagram edge.

| record type | rows |
| --- | --- |
| NEXT_STATE | 1 |
| STATE | 247 |
| TRANSITION | 310 |

| transition evidence form | rows |
| --- | --- |
| `LITERAL_GOTOSTATE` | 5 |
| `NFUN_113_CORROBORATED` | 305 |

Only `LITERAL_GOTOSTATE` transitions are CONFIRMED. Every
`NFUN_113_CORROBORATED` transition stays CORROBORATED even when the
target state name is present in the class or ancestor state namespace.

## Cross-version comparison confidence

| label | classes |
| --- | --- |
| AMBIGUOUS | 2 |
| KIZOKY_ONLY | 302 |
| UNCOMPARABLE | 152 |
| VERIFIED_CHANGED | 60 |
| VERIFIED_CONSERVED | 253 |

`VERIFIED_CONSERVED` and `VERIFIED_CHANGED` require a comparable
reference source in `ref/v1407-stp` or `ref/v1407-kizoky`. The
comparison is on function-name multisets and on the set of states that
own at least one function; it is not a byte-level source diff.
`KIZOKY_ONLY` marks classes whose only reference source is the kizoky
repository; those cannot corroborate conservation because no second
reference exists. `UNCOMPARABLE` marks classes absent from both
reference trees. Neither label implies a behaviour change.

## What these confidence levels do and do not mean

- A confidence level describes the strength of the call syntax present
  in a function body, not whether the callee resolved.
- `CONFIRMED` means a literal named call token exists in the body. It
  does not mean the target class was proven for member calls.
- No function behaviour is inferred from a function or class name.
- No numerical gameplay value is reported anywhere in this phase; the
  `property_defaults` table has zero rows, so default values are not
  available and are never guessed.

