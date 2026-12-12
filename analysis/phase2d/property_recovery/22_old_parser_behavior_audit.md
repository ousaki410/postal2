# Stage 0C-1 — Old Parser Behaviour Audit

Date: 2026-11-23
Subject: `tools/phase2d/import_properties.py` (read only, unmodified)
Importer sha256: `faa645620114d4ed5f52e6b5871f95990d48aa3a82d8cc1531bbfe094b1df6de`

---

## 1. Exact implementation

### `VAR_RE`

```python
VAR_RE = re.compile(
    r"^\s*var\b"
    r"(?:\s*\([^)]*\))?"
    r"((?:\s+(?:private|protected|public|const|config|globalconfig|localized|"
    r"transient|native|noexport|editconst|editinline|edfindable|deprecated|"
    r"input|export|init|travel|duplicatetransient))*)"   # flags
    r"\s+([A-Za-z_][A-Za-z0-9_]*)"    # type
    r"(?:\s*<[^>]*>)?"                # optional template args
    r"\s+([A-Za-z_][A-Za-z0-9_]*)"    # first variable name
    r"(?:\s*\[[^\]]*\])?"             # optional array suffix
    r"\s*;",
    re.IGNORECASE,
)
```

### `extract_props_from_uc()`

- Iterates **lines** (`for line in content.splitlines()`).
- Skips any line whose `.strip()` does not start with `var`.
- Applies `VAR_RE.match` to the stripped line.
- On match, takes `group(3)` as the first name, then splits the **remainder of the line** on `","` and accepts parts matching `[A-Za-z_][A-Za-z0-9_]*`.
- On no match, **`continue` — no diagnostic, no record**.

### Comment handling

**None.** `VAR_RE` is applied to the raw line. There is no comment stripping
and no masking.

### `defaultproperties` boundary

**None applied in `extract_props_from_uc`.** It scans every line of the file,
including the `defaultproperties { ... }` block. A `var`-prefixed line inside
that block would be treated as a declaration. (In the pilot sample no such
line occurs, so this did not produce an error here — but the guard is absent.)

### Comma splitting

Applied only to `stripped[m.end(3):]` — i.e. **only after `VAR_RE` has
already matched**. This is the key structural weakness: if the whole-statement
match fails, the comma-split logic never runs.

### Type parsing

`([A-Za-z_][A-Za-z0-9_]*)` — a single identifier, **no dots**. Generic
arguments are allowed only as `<[^>]*>` immediately after that identifier.

### Class lookup (`build_ref_index`)

```python
index.setdefault(cls, os.path.join(dirpath, fn))
```

- Keyed on **bare class name** (`fn[:-3]`).
- `setdefault` → **first tree wins**; STP precedes Kizoky in `REF_ROOT_DIRS`.
- **Case-sensitive**: a lowercase V5100 name never matches a CamelCase file.
- One path per name; duplicates silently discarded.

---

## 2. Demonstrated defects (evidence from pilot sample only)

Every item below is backed by an actual line from a pilot source file.
No defect is claimed without a reproducing example.

### D1 — Multiple names in one declaration: whole line dropped

`kizoky/EDStuff/Classes/AxeWeapon.uc:12`

```unrealscript
var float WeaponSpeedCharge, StartFrame;
```

`VAR_RE` requires `\s*;` immediately after the **first** variable name.
Here a `,` follows, so the match fails at the `;` anchor and the line is
skipped. The comma-splitting code — which *could* have recovered both —
is unreachable because it runs only after a successful match.

Isolated test: removing `, StartFrame` makes the same line match → the
comma is the sole cause.

**Lost: 2 names.**

Same defect reproduced at `stp/Inventory/Classes/CatnipPickup.uc:11` and
`kizoky/.../CatnipPickup.uc:11` (`var StaticMesh NipLidMesh, NipBottomMesh;`).

### D2 — Empty edit-group glued to the type: whole line dropped

`stp/Inventory/Classes/ClipboardPickup.uc:11`

```unrealscript
var ()bool bMoneyGoesToCharity;
```

`(?:\s*\([^)]*\))?` can consume `()`, but then the very next pattern element
is `((?:\s+(?:private|...))*)\s+([A-Za-z_]...)` — it requires **whitespace**
before the type. The source writes `()bool` with **no space**. The group
matches, then `\s+` cannot match `b`, and the line fails.

Isolated test: writing `var () bool ...` (space added) makes it match →
the missing space is the sole cause.

**Lost: 1 name.**

Same defect: `MoreGame/Classes/ErrandGoalDropOffPickup.uc:13`
(`var ()name DropIntoHereTriggerTag;`) and
`MoreGame/Classes/ErrandGoalGetInvClassFromPerson.uc:14`
(`var ()name TalkToMeTag;`) — in both trees.

### D3 — Dotted struct types

`([A-Za-z_][A-Za-z0-9_]*)` cannot span `P2MoCapPawn.SBoltOn`. Shown earlier on
`Inventory/Classes/ClothesInv.uc`:

```unrealscript
var P2MoCapPawn.SBoltOn	Bolton;
```

→ old parser recovers 14 of 15 names, silently dropping `Bolton`.

**Not reproduced inside the 183-target cohort** — a scan of all resolved
cohort files found **zero** dotted-struct `var` lines. The defect is real but
inactive for this target set.

### D4 — Case-sensitive class lookup

The four V5100 names `catinv`, `librarybookinv`, `medkitinv`, `paycheckinv`
are lowercase; the reference files are `CatInv.uc`, `LibraryBookInv.uc`,
`MedKitInv.uc`, `PaycheckInv.uc`. `ref_index.get(cname)` misses, so
`continue` skips the class **entirely**, even though the file exists.

### D5 — First-tree-wins source selection

`setdefault` means Kizoky is consulted **only** when STP lacks the name. The
trees are never merged and no row records which tree it came from. For
`catinv`, Kizoky declares `bWasCrazy` (`var travel array<int> bWasCrazy;`,
line 18) which STP does not; any import would silently lose it.

### D6 — No `defaultproperties` guard

Not exercised by this sample, but the function has no boundary check: it
scans to EOF. Recorded because it is a latent risk for Stage 0C-2.

### D7 — Multi-line declarations

Not present in the pilot sample (no unterminated-statement cases were found;
`no_semicolon_eol = 0` across all cohort files). Recorded as a latent risk
only.

---

## 3. Net effect in the pilot

| | Statements | Property names |
|---|---:|---:|
| Present in sample | 18 | 21 |
| Old parser recovered | 9 files' worth | **9** |
| New parser recovered | 18 | **21** |
| Silently lost by old parser | 0 | **12** |

The 12 losses decompose as: 6 from D1 (multi-name), 6 from D2 (glued empty
group) — all six occurrences appearing once per tree where the file exists
in both.

---

## 4. Why the failures are silent

`extract_props_from_uc` never records a failure. On no-match it executes
`continue`. There is no counter, no warning, and no `parse_warnings` row —
the `parse_warnings` table in the database is empty (0 rows). A dropped
declaration is therefore indistinguishable from a declaration that does not
exist, which is exactly the confusion the Phase 2G report ran into.
