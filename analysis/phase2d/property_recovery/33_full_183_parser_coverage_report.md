# Stage 0C-2 — Full 183-Target Direct Property Declaration Audit

Date: 2026-11-23
Scope: the 183 Phase 2G `UNCOMPARABLE` comparison identities only.
**No expansion beyond the cohort. No importer change. No DB write.**

---

## 1. Worklist construction

Inputs read (schemas inspected first, not assumed):

- `16_uncomparable_target_identity.csv` — `comparison_id, package_id, class_id, package_name, class_name, original_status, original_reason, is_inventory_package, identity_resolution_status, notes`
- `17_uncomparable_reference_resolution.csv` — adds `stp_resolution_status, stp_candidate_count, stp_candidate_paths, kizoky_*` (path fields are JSON arrays)
- `21_stage0c_pilot_manifest.csv`, `24_pilot_property_inventory.csv`, `26_pilot_parser_validation.md`

| Property | Value |
|---|---:|
| Targets | **183** |
| Unique `class_id` | 183 |
| Unique `class_name` | 183 |
| Unique `(package_name, class_name)` | 183 |
| Duplicate identities | **0** |

The three uniqueness counts agreeing means no target is double-counted by name
or by id within this cohort.

### Source worklist

| | Count |
|---|---:|
| Targets with an STP candidate path | **120** (matches Stage 0B) |
| Targets with a Kizoky candidate path | **183** (matches Stage 0B) |
| Unique STP files | **120** |
| Unique Kizoky files | **183** |
| Total source-file instances | **303** |
| Multi-candidate targets (either tree) | **0** |
| `candidate_count` vs actual path-list length mismatches | **0** |
| Files missing on disk | **0** |
| Files unreadable | **0** |

Every target maps to **exactly one** file per tree, so classes and unique
source files coincide here — 120 and 183. This is a property of the cohort,
not an assumption: the `assert len(names) == 1` in the runner enforces it.

120 relative paths appear identically in both trees (same string, different
roots). That is path-string overlap, not file-sharing: the STP and Kizoky
copies are distinct files and were each read once.

---

## 2. Parser used

`tools/phase2d/pilot_var_parser.py` — the Stage 0C-1 module, **reused
unmodified**. The old `VAR_RE` was not substituted at any point.

Retained Stage 0C-1 behaviour: comment/string masking before any delimiter
split, `;`-anchored statement extraction with `() < > [ ] { }` nesting
tracking, edit-group peeling (including glued `()`), modifier peeling,
`ident(.ident)?` + optional `<...>` type parsing, comma-split declarators,
class-body scoping, and a hard `defaultproperties` upper bound.

New driver: `tools/phase2d/stage0c2_full_audit.py`. It builds both tree
worklists first, then traverses each **once** in sorted order. There is no
`os.walk` inside a class loop and no index rebuild.

---

## 3. Parsing totals

| Metric | Value |
|---|---:|
| Files read | **303** |
| Statements found | **18** |
| PARSED | **18** |
| UNPARSED | **0** |
| Property names | **21** |
| Classes with ≥1 declaration | **8** |
| Files containing ≥1 statement | **13** |

Per tree:

| Tree | Statements | Names | Declaring classes |
|---|---:|---:|---:|
| STP | 6 | 7 | 5 |
| Kizoky | 12 | 14 | 8 |
| **Total (not deduplicated)** | **18** | **21** | — |

STP and Kizoky records are kept independent throughout. `catinv` declares
`UniqueSkins` and `RemoveGoreHint` in both trees and those appear as two
separate records — evidence is not deduplicated away.

---

## 4. Syntax coverage actually encountered

| Pattern | Count in the 18 statements |
|---|---:|
| Empty edit group, glued (`var ()bool`) | **6** |
| Multiple names (`var float A, B;`) | **3** |
| Generic type (`class<...>`, `array<...>`) | **5** |
| Non-empty edit group | **0** |
| Dotted struct type | **0** |
| Block comment inside a statement | **0** |
| Multi-line declaration | **0** |
| Bracket array suffix (`[n]`) | **0** |

**Four parser paths remain unexercised on real cohort data**: non-empty edit
groups, dotted struct types, block comments within a statement, and
multi-line declarations. They are unit-tested or reasoned about, **not**
production-validated. They do not occur in this cohort, so their absence
causes no loss here — but this audit does not validate them.

---

## 5. The 8 / 175 reconciliation

The Stage 0C-1 provisional figures were **8 classes, 18 statements, 21 names,
175 without declarations**. Recomputing from all 183 targets independently
gives **exactly the same numbers**. The provisional count is **CONFIRMED**.

But the earlier framing "175 have no declarations in either tree" was
imprecise, and is corrected here. The 175 split into two materially different
cases:

- **113** have a genuine STP file that parses cleanly and declares nothing →
  `BOTH_SOURCES_NO_DIRECT_VAR`.
- **62** have **no STP file at all** → `KIZOKY_ONLY_NO_DIRECT_VAR_STP_UNAVAILABLE`.

The second group supports **no statement whatsoever about STP**, because
nothing STP-side exists to inspect. The 63 Stage 0B STP-unavailable targets
minus `AxeWeapon` (which does declare, in Kizoky) gives exactly 62.

---

## 6. Target status distribution

| Status | Targets |
|---|---:|
| `BOTH_SOURCES_NO_DIRECT_VAR` | **113** |
| `KIZOKY_ONLY_NO_DIRECT_VAR_STP_UNAVAILABLE` | **62** |
| `HAS_DIRECT_VAR_IN_BOTH` | **5** |
| `HAS_DIRECT_VAR_IN_KIZOKY_ONLY` | **3** |
| `HAS_DIRECT_VAR_IN_STP_ONLY` | **0** |
| `SOURCE_PARSE_INCOMPLETE` | **0** |
| `SOURCE_READ_FAILED` | **0** |
| **Total** | **183** |

113 + 62 + 5 + 3 = 183. Every target is accounted for; none was omitted.

The 8 declaring classes: 5 declare in both trees, 3 only in Kizoky, **none
only in STP**. There is no case where STP declares and Kizoky does not.

### The eight declaring classes

| Class | Status | STP names | Kizoky names |
|---|---|---:|---:|
| `catinv` | BOTH | 2 | 3 |
| `CatnipPickup` | BOTH | 2 | 3 |
| `ClipboardPickup` | BOTH | 1 | 1 |
| `ErrandGoalDropOffPickup` | BOTH | 1 | 1 |
| `ErrandGoalGetInvClassFromPerson` | BOTH | 1 | 1 |
| `AxeWeapon` | KIZOKY_ONLY | 0 | 2 |
| `CopClothesInv` | KIZOKY_ONLY | 0 | 1 |
| `RifleAmmoInv` | KIZOKY_ONLY | 0 | 2 |

`catinv` gains `bWasCrazy` and `CatnipPickup` gains `CatnipPuff` in Kizoky
only. Both are real tree differences, not parser artefacts.

---

## 7. Old parser omissions

Across the 18 real statements the old regex fully recovered **9** and fully
omitted **9**. At name level it recovered **9 of 21**, losing **12**:

| Cause | Names lost |
|---|---:|
| D1 multi-name declaration | 6 |
| D2 glued empty edit-group | 6 |
| **Total** | **12** |

Both causes are demonstrated in `22_old_parser_behavior_audit.md` with
controlled mutations. D3 (dotted struct) and D7 (multi-line) do not occur in
this cohort and caused **no** loss here.

---

## 8. Why the database has no rows for these classes

**All 183 targets have exactly 0 `properties` rows** — verified
independently, not assumed. Provenance conclusion is
`NO_DB_PROPERTY_ROWS` for all 183.

This is **not** automatically an extraction bug. For each of the 8 declaring
classes there is a specific, evidenced chain:

| Class | STP reachable by old importer | Kizoky reachable | Old regex lost names | Verdict |
|---|---|---|---|---|
| `catinv` | NO (case mismatch) | NO (case mismatch) | 0 | Never looked up — filename is `CatInv.uc`, class name `catinv` |
| `CatnipPickup` | YES | NO (STP shadowed) | 4 | Regex dropped both names in the STP line |
| `ClipboardPickup` | YES | NO (STP shadowed) | 1 | Glued `()bool` unmatched |
| `ErrandGoalDropOffPickup` | YES | NO (STP shadowed) | 1 | Glued `()name` unmatched |
| `ErrandGoalGetInvClassFromPerson` | YES | NO (STP shadowed) | 1 | Glued `()name` unmatched |
| `AxeWeapon` | NO (no STP file) | YES | 2 | Multi-name line dropped |
| `CopClothesInv` | YES but declares nothing | NO (STP shadowed) | 0 | STP file exists and is empty of `var`; Kizoky's line never consulted |
| `RifleAmmoInv` | YES but declares nothing | NO (STP shadowed) | 0 | As above |

Two distinct mechanisms, both worth stating plainly:

1. **Regex failure** (5 classes) — the declaration was reachable but the
   pattern could not match it.
2. **Source-tree shadowing** (`CopClothesInv`, `RifleAmmoInv`) — the STP file
   *exists* but declares nothing, and `setdefault` meant Kizoky was never
   consulted. The old regex would have parsed those lines perfectly. This is
   a selection bug, not a parsing bug, and it is the subtler of the two.

Case-mismatch (`catinv`) is a third, independent mechanism: the class was
skipped before any parsing happened.

Because `properties` carries no source column, none of this is recoverable
from the database alone — it required the reference files.

---

## 9. Six-vs-eight reconciliation

The preliminary "six" was an **ad hoc flagged subset**, not a census. The
full-cohort scan shows **8** declaring classes. The two added:

- `CopClothesInv` (Kizoky, 1 name) — not in the six.
- `RifleAmmoInv` (Kizoky, 2 names) — not in the six.

Both were missed by the preliminary scan because their **STP** files declare
nothing, so a scan that trusted STP-first selection saw no declarations. See
`35_six_vs_eight_reconciliation.csv` for the per-class breakdown.

**Corrected result: eight, not six.** All six of the preliminary set are
genuine members; the set was incomplete, not wrong.

---

## 10. Manual validation strategy

Every one of the 18 statements and 21 names was read against its source file
by hand. Automated cross-checks:

| Check | Result |
|---|---|
| Recovered name absent from its raw statement | 0 |
| Name sourced from inside `{}` (function/state body) | 0 |
| Declaration at or after `defaultproperties` | 0 |
| `var` line present in an inspected file but not captured | 0 |
| Comment text reaching the declarator splitter | 0 |
| `class_id` → DB name/package identity mismatch (183 checked) | 0 |

The identity check re-queried the database for all 183 `class_id` values and
confirmed each maps to the expected `class_name` and `internal_package_name`.

---

## 11. Unparsed cases

**Zero.** `32_full_183_unparsed_statements.csv` is a valid header-only CSV.

No statement in the cohort reached the parser and failed. The parser never
had to fall back, so no raw statement was left unclassified.

---

## 12. Limitations

1. **The cohort is nearly declaration-free.** 175 of 183 targets declare
   nothing; the entire audit rests on 18 statements in 13 files. Statistical
   confidence about the parser's general behaviour cannot come from this.
2. **Four syntax paths unexercised** (§4). Passing this audit does not
   certify the parser on non-empty edit groups, dotted struct types, block
   comments, or multi-line declarations.
3. **This measures the 183 only.** The 12-name old-parser loss applies to
   these 18 statements. It does **not** extrapolate to the rest of the
   reference corpus, where the earlier line-level scan suggested ~1,056
   failing lines — a different, unmeasured scope.
4. **No provenance is recoverable from the DB.** Every conclusion here comes
   from reference files; the database can neither confirm nor contradict
   which source it was built from.
5. **`NO_DB_PROPERTY_ROWS` is uninformative alone.** It is consistent with
   correct extraction of an empty declaration set (175 targets) and with
   three distinct failure mechanisms (8 targets). The distinction required
   file-level evidence.

---

## 13. Integrity

Read-only throughout: database opened via `file:...?mode=ro`. No
`INSERT/UPDATE/DELETE/ALTER/DROP/CREATE`, no `journal_mode` change, no
checkpoint, no WAL/SHM removal. No `.uc` file modified. No UELib invocation.
`import_properties.py` untouched. All Stage 0A/0B/0C-1 artifacts unchanged.
