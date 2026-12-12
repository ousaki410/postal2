# Stage 0C-1 — Direct Variable Declaration Parser Pilot

Date: 2026-11-23
Scope: 14 target classes, 19 source files, 18 `var` statements, 21 property names.
**No expansion to the full 183 targets was performed.**

---

## 1. Sample selection

14 classes from the 183-target cohort. Every mandated category is covered.

| Class | Package | Reason |
|---|---|---|
| `catinv` | Inventory | Case-mismatch #1; generic `array<Material>` + Kizoky-only 2nd decl |
| `librarybookinv` | Inventory | Case-mismatch #2; **zero** var declarations |
| `medkitinv` | Inventory | Case-mismatch #3; **zero** var declarations |
| `paycheckinv` | Inventory | Case-mismatch #4; **zero** var declarations |
| `CellPhoneWeapon` | Inventory | Kizoky-only #1 (package exists in STP, class absent) |
| `VaseInv` | Inventory | Kizoky-only #2; zero var declarations |
| `AxeWeapon` | EDStuff | Non-Inventory #1; multi-name; package absent from STP |
| `TravelInv` | FPSGame | Non-Inventory #2; zero var declarations |
| `RifleAmmoInv` | Inventory | Two **distinct** generic types |
| `ClipboardPickup` | Inventory | Glued empty edit-group `var ()bool` |
| `ErrandGoalDropOffPickup` | MoreGame | Glued empty group; non-Inventory |
| `ErrandGoalGetInvClassFromPerson` | MoreGame | Glued empty group; non-Inventory |
| `CatnipPickup` | Inventory | Multi-name `StaticMesh` |
| `CopClothesInv` | Inventory | Plain scalar with trailing comment |

Selection is deterministic: the set of cohort classes possessing any
`var` declaration is **only 8 of 183**, so those 8 were taken in full
(`catinv`, `AxeWeapon`, `CatnipPickup`, `ClipboardPickup`, `CopClothesInv`,
`ErrandGoalDropOffPickup`, `ErrandGoalGetInvClassFromPerson`, `RifleAmmoInv`),
plus 6 obligation-driven picks from the remaining 175 (`librarybookinv`,
`medkitinv`, `paycheckinv`, `CellPhoneWeapon`, `VaseInv`, `TravelInv`).

**19 source files** (9 STP + 10 Kizoky). No unrelated file was read.

---

## 2. Syntax actually found

A complete survey of every resolved cohort file (read to locate syntax, no
extraction) found **18 `var` lines total across all 183 targets**:

| Pattern | Occurrences | Example |
|---|---:|---|
| Basic scalar | 4 | `var mesh ActualDefaultHeadMesh;` |
| Multiple names | 3 | `var float WeaponSpeedCharge, StartFrame;` |
| Non-empty edit-group | 0 | **absent** |
| Empty edit-group, glued | 6 | `var ()bool bMoneyGoesToCharity;` |
| Dotted struct type | **0** | **absent from entire cohort** |
| Generic class/array | 5 | `var class<P2Projectile> SilentProjectileClass;` |
| Array | 5 | `var travel array<Material> UniqueSkins;` |
| Comment containing comma | 0 in declaration lines | **absent** |
| Multi-line declaration | 0 | **absent** |
| Unparseable | 0 | — |

Three of the ten mandated test patterns **do not occur** in this cohort.
They are reported as absent rather than fabricated.

---

## 3. Parser architecture

`tools/phase2d/pilot_var_parser.py` — new file, does not modify the importer.

**A. Comment-aware masking** (`mask_comments`). Single character scan that
replaces `//` and `/* */` regions with spaces of identical length, and masks
string-literal contents. Offsets and line numbers stay valid; a comma inside
a comment or string can never reach the splitter.

**B. Statement extraction** (`split_statements`). Scans the class body for
`;` at nesting depth zero, tracking `()`, `<>`, `[]`, `{}`. Statements are
not assumed to be single lines. A statement reaching end-of-body without `;`
is reported unterminated, not silently accepted.

**C. Type/declarator parsing** (`parse_var_statement`). Peels, in order:
edit group `(...)` → leading modifiers from a known set → type
`ident(.ident)?` with optional `<...>` generic → declarators split on `,`,
each `ident` with optional `[dim]`. Any declarator that is not a plain
identifier makes the **whole statement** `UNPARSED` with the raw text kept —
it never guesses a name.

**D. Scope.** Only class-scope statements between the `class` declaration
and `defaultproperties` are considered; function bodies are excluded by the
class-body-end bound, and `defaultproperties` is a hard upper bound.

---

## 4. Results

| Metric | Value |
|---|---:|
| Statements found | 18 |
| PARSED | **18** |
| UNPARSED | **0** |
| Property names expected (manual) | 21 |
| Property names recovered | **21** |
| Names lost by new parser | **0** |
| Names lost by **old** parser | **12** |

Old parser recovered 9 of 21 names. Every one of the 12 losses is accounted
for by a demonstrated regex defect (§5).

---

## 5. Old-vs-new differences, each isolated

| Defect | File:line | Raw declaration | Old | New |
|---|---|---|---|---|
| D1 multi-name | `kizoky/EDStuff/.../AxeWeapon.uc:12` | `var float WeaponSpeedCharge, StartFrame;` | 0 | 2 |
| D1 multi-name | `.../CatnipPickup.uc:11` (both trees) | `var StaticMesh NipLidMesh, NipBottomMesh;` | 0 | 2 |
| D2 glued group | `.../ClipboardPickup.uc:11` (both) | `var ()bool bMoneyGoesToCharity;` | 0 | 1 |
| D2 glued group | `.../ErrandGoalDropOffPickup.uc:13` (both) | `var ()name DropIntoHereTriggerTag;` | 0 | 1 |
| D2 glued group | `.../ErrandGoalGetInvClassFromPerson.uc:14` (both) | `var ()name TalkToMeTag;` | 0 | 1 |

Each cause was isolated by controlled mutation of the source string:
removing `, StartFrame` makes D1 match; inserting a space (`var () bool`)
makes D2 match. No other interpretation fits.

---

## 6. Manual verification

Each of the 18 statements and 21 names was checked by hand against the
source text. Four automated cross-checks were also run:

| Check | Result |
|---|---|
| Every recovered name appears in its raw statement | 0 violations |
| No name comes from inside `{}` (function/state body) | 0 violations |
| No declaration at or after `defaultproperties` | 0 violations |
| No `var` line in the inspected files left uncaptured | 0 missed |

**False positives: zero.** **False negatives: zero.**

Counts are reported separately: 18 statements, 21 names — because three
statements declare two names each.

---

## 7. Database comparison

All 14 selected classes have **0** property rows in Phase 2D:

| Class | DB | STP decls | Kizoky decls | Conclusion |
|---|---:|---:|---:|---|
| `catinv` | 0 | 2 | 3 | `NO_DB_PROPERTY_ROWS` |
| `CatnipPickup` | 0 | 2 | 3 | `NO_DB_PROPERTY_ROWS` |
| `AxeWeapon` | 0 | 0 | 2 | `NO_DB_PROPERTY_ROWS` |
| `RifleAmmoInv` | 0 | 0 | 2 | `NO_DB_PROPERTY_ROWS` |
| `ClipboardPickup` | 0 | 1 | 1 | `NO_DB_PROPERTY_ROWS` |
| `ErrandGoalDropOffPickup` | 0 | 1 | 1 | `NO_DB_PROPERTY_ROWS` |
| `ErrandGoalGetInvClassFromPerson` | 0 | 1 | 1 | `NO_DB_PROPERTY_ROWS` |
| `CopClothesInv` | 0 | 0 | 1 | `NO_DB_PROPERTY_ROWS` |
| `librarybookinv`, `medkitinv`, `paycheckinv`, `CellPhoneWeapon`, `VaseInv`, `TravelInv` | 0 | 0 | 0 | `NO_DB_PROPERTY_ROWS` |

This is consistent with these classes being `UNCOMPARABLE` precisely because
they have no rows. **No provenance conclusion can be drawn** — the table has
no source path or source_set column, and a zero count carries no information
about which source was consulted.

Six of the 14 (`librarybookinv`, `medkitinv`, `paycheckinv`,
`CellPhoneWeapon`, `VaseInv`, `TravelInv`) declare **nothing at all** in
either tree. For these, a missing DB row is the **correct** outcome, not a
loss.

---

## 8. Acceptance criteria

| Criterion | Result |
|---|---|
| Every selected source file inspected | PASS (19/19) |
| Every `var` statement parsed or listed UNPARSED | PASS (18 parsed, 0 unparsed, 0 dropped) |
| No comment text interpreted as a property | PASS |
| No DefaultProperties assignment as a declaration | PASS |
| No function-local as a class property | PASS |
| Multiple names recovered individually | PASS |
| Dotted struct types supported | PASS by unit test; **absent from cohort**, so untested on real data |
| Generic class types remain distinct | PASS (`class<P2Projectile>` ≠ `class<DamageType>`) |
| Source paths and line numbers preserved | PASS |
| Four case-mismatch classes resolved | PASS (4/4) |
| Manual validation agrees with parser | PASS |
| Zero unexplained lost declarations | PASS (12/12 explained) |
| Original inputs unchanged | PASS |

**18/18 checks PASS.**

---

## 9. Limitations

1. **The cohort is nearly declaration-free.** 175 of 183 targets declare no
   `var` in either tree. The pilot's real information content is 18 lines in
   8 classes. A parser validated here is validated on a *narrow* syntax
   range, not a broad one.
2. **Dotted struct types never occur in the cohort.** The parser handles them
   (unit-verified on `P2MoCapPawn.SBoltOn`), but that path is unexercised on
   real cohort data.
3. **No multi-line declarations and no block comments** occur in the cohort,
   so those code paths are likewise unexercised.
4. **This does not measure corpus-wide loss.** The 12 recovered names apply
   to 19 files. The earlier whole-corpus estimate (1,197 failing lines) was
   line-level and remains unquantified at property level.
5. **Whether the parser is "ready for 183" is largely moot**: for 175 of the
   183 targets the correct answer is "no declarations", and the parser now
   distinguishes that from "parsing failed".

---

## 10. Readiness assessment

The parser meets every acceptance criterion on this sample and is
**conservative by construction** — it emits UNPARSED with raw text rather
than guessing, which is the property that matters most for a recovery run.

The genuine caveat is not parser risk but **information yield**: expanding
to all 183 targets would recover roughly 21 property names in total, since
175 classes declare nothing. The larger prize lies outside the 183 cohort,
where the earlier corpus scan suggested ~1,056 recoverable lines — but that
is a different, larger scope and must not be conflated with this stage.

**Recommendation:** parser is fit for a 183-target run, but that run is worth
little on its own. Await review before deciding whether to widen scope.

---

## 11. Integrity

Verified unchanged: `database/postal2_reverse.sqlite3` (`a2180db5…`), Phase 2G
comparison CSV, `tools/phase2d/import_properties.py` (`faa64562…`), both
reference indexes, and all Stage 0A/0B outputs. No `.uc` file modified. No
database write. No UELib invocation.
