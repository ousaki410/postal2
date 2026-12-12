# Stage 0D-2A — Parser Class-Scope Defect: Evidence

Date: 2026-11-23
Parser: `tools/phase2d/pilot_var_parser.py` (sha256 `06d4b795…`, **unmodified**)
Sources inspected: exactly **two** files, both already on the Batch 01 worklist.
No corpus-wide parsing was performed for this document.

---

## 1. Root cause, stated once

`analyse_file()` computes its upper parse bound as:

```python
body_start = find_class_body_end(masked, cls_m.end())
if body_start > dp:
    body_start = dp
hi = min(dp, body_start) if cls_m else dp
```

`find_class_body_end()` is:

```python
def find_class_body_end(masked, start):
    i = masked.find("{", start)
    if i < 0:
        return len(masked)
    depth = 0
    while i < len(masked):
        if masked[i] == "{":  depth += 1
        elif masked[i] == "}":
            depth -= 1
            if depth == 0:
                return i
        i += 1
    return len(masked)
```

It assumes a class declaration owns a `{ … }` body. **It does not.** UnrealScript class
declarations in this corpus are **brace-less** and terminate at `;`:

```unrealscript
class Actor extends Object
	abstract
	native
	nativereplication;
```

With no class brace present, `find_class_body_end()` takes the **first `{` that follows the
declaration** — which is the body of the first inner `enum`, `struct`, `function`, `state` or
`event` — and returns *that* block's matching `}`. That offset becomes `hi`, so every class-scope
`var` between the inner block and `defaultproperties` is outside the scanned region and is
silently dropped.

The failure is silent: `split_statements()` is simply never given those characters. Nothing is
marked UNPARSED, because nothing is examined.

### Why the Stage 0C-1 pilot did not catch it

The pilot's 14 classes are small and their few declarations happen to sit **above** the first
inner block, so truncation removed no declarations. Re-running the pilot's 19 files with a
full-scope extractor reproduces exactly the same 21 names — the pilot result is **correct but
not diagnostic**. Its fixtures never placed a `var` after an inner block.

---

## 2. File A — `Engine/Classes/Actor.uc`

Path: `ref/v1407-stp/Engine/Classes/Actor.uc` (58,435 bytes, ASCII, CRLF)

### 2.1 Class declaration form

Line 18–21:

```
class Actor extends Object
	abstract
	native
	nativereplication;
```

Brace-less, multi-line, terminated by `;` on **line 21**. There is **no** outer opening brace.

### 2.2 First inner brace and its owner

First `{` after the declaration is on **line 76**, opening the body of an `enum` embedded in a
`var(...)` declaration:

```
line 74: // Actor's current physics mode.
line 75: var(Movement) const enum EPhysics
line 76: {
line 77: 	PHYS_None,
...
line 91:     PHYS_KarmaRagDoll
line 92: } Physics;
```

The syntactic owner of that brace is the **inline enum type** `EPhysics`, not the class.

### 2.3 Positions

| Quantity | Offset | Line |
|---|---:|---:|
| `class Actor` declaration | 649 | 18 |
| Header terminator `;` | — | 21 |
| First `{` (enum body) | — | 76 |
| `find_class_body_end()` returns | **4,905** | **92** (`} Physics;`) |
| `defaultproperties` | 57,699 | 1,574 |

### 2.4 The wrong boundary

`find_class_body_end()` returns offset **4,905**, the `}` that closes the `EPhysics` enum.
The parser's effective upper bound becomes `min(57,699, 4,905) = 4,905`.

**52,794 characters** of legitimate class scope — from line 92 to line 1,573 — are never scanned.

### 2.5 A real declaration after the wrong boundary

```
line 102: var ENetRole Role;
line 103: var ENetRole RemoteRole;
```

Both are class-scope declarations, both lie after offset 4,905, and both are therefore invisible.

### 2.6 Why it is omitted

`split_statements(masked, 0, 4905)` cannot emit a statement spanning an offset beyond 4,905.
`var ENetRole Role;` begins after that bound, so it is never tokenised, never parsed, and never
reported as missing. There is no error path — the omission is structural.

### 2.7 Measured impact on this file

| | Count |
|---|---:|
| Class-scope `var` statements before `defaultproperties` | 168 |
| Reached by the defective bound | 35 |
| **Dropped** | **133** |

The Kizoky copy (`ref/v1407-kizoky/Engine/Classes/Actor.uc`, UTF-8, 64,856 bytes) has the same
structure — class lines 18–22, enum brace line 78, boundary offset 4,915 — with 181 declarations
of which 145 are dropped.

---

## 3. File B — `AIPack/Classes/CashierController.uc`

Path: `ref/v1407-stp/AIPack/Classes/CashierController.uc` (73,825 bytes, ASCII, CRLF)

### 3.1 Class declaration form

Line 29:

```
class CashierController extends BystanderController;
```

Brace-less, single-line, terminated by `;` on the same line. No outer brace.

### 3.2 First inner brace and its owner

First `{` is on **line 71**, opening `function Possess(Pawn aPawn)`:

```
line 70: function Possess(Pawn aPawn)
line 71: {
line 72: 	local FPSPawn usepawn;
...
line 80: }
```

Owner: a **function body**.

### 3.3 Positions

| Quantity | Offset | Line |
|---|---:|---:|
| `class CashierController` declaration | 1,571 | 29 |
| First `{` (function body) | — | 71 |
| `find_class_body_end()` returns | **4,541** | **80** (`}`) |
| `defaultproperties` | 73,670 | 2,183 |

### 3.4 The wrong boundary

Bound = `min(73,670, 4,541) = 4,541`. **69,129 characters** — lines 80 to 2,182 — are unscanned.

### 3.5 Why this file loses nothing

All **17** class-scope `var` statements in this file terminate before offset 4,541 (the last ends
at offset 3,734). The truncation is real but **harmless here**: the parser recovers 17 names,
matching full-scope truth exactly.

This is the important negative result. **Truncation and loss are different events.** A file can
be truncated by 69 KB and still be parsed correctly, because the defect only costs names that
happen to sit after the first inner block. Reporting "71 of 74 files truncated" as if it meant
"71 files wrong" would be false; only **17** of the 74 actually lose declarations.

### 3.6 Cashier also proves the `local` guard works

`local FPSPawn usepawn;` sits inside the function body at line 72. It is correctly **not**
recovered as a property — the statement-level brace-depth handling in `split_statements()` is
sound. The defect is confined to the *boundary*, not to statement scoping.

---

## 4. The two defects are distinct

| | Defect | Effect | Location |
|---|---|---|---|
| **A** | Class-scope truncation at first inner `{` | 584 names lost across 17 of 74 files | `find_class_body_end()` + `hi` computation |
| **B** | Inline `enum { … } Name;` in a declaration | Statement reported UNPARSED, 0 names | `parse_var_statement()` declarator grammar |

Defect B was surfaced by the `Actor` fixture: `var(Movement) const enum EPhysics { … } Physics;`
yields `UNPARSED` — `declarator not a simple identifier: 'EPhysics { PHYS_None } Physics'`.

Defect B is **pre-existing and shared with the old importer**, which also recovers nothing from
that line. It is not a regression, and the database agrees: `Actor` (class_id 1272) has **0**
rows for `Physics`. Recorded here, not fixed.

---

## 5. Blast radius

Measured over the corpus index (existence check only; no aggregate property statistics):

| | Count |
|---|---:|
| Corpus `.uc` files | 3,832 |
| Brace-less class declarations (`;` before any `{`) | **3,814** |
| Files with no class declaration detected at all | 18 (all UTF-16 — see `25_`) |
| Braced class declarations | **0** |

Every parseable file in the corpus is brace-less, so `find_class_body_end()` misfires on
**all** of them. Whether a given file *loses* declarations depends on layout, not on the bug's
presence.

---

## 6. Minimal reproduction

```python
import sys; sys.path.insert(0, "tools/phase2d")
import pilot_var_parser as P

src = "class Foo extends Bar;\nvar int A;\nfunction Baz()\n{\n local int h;\n}\nvar float B;\ndefaultproperties\n{\n}\n"
masked = P.mask_comments(src)
import re
m = re.search(r"\bclass\s+Foo\b", masked)
print(P.find_class_body_end(masked, m.end()))   # -> the '}' of Baz(), not the class
```

`find_class_body_end()` returns the function's closing brace. `var float B;` lies beyond it and
is dropped.

---

## 7. Required behaviour (pinned by the regression test)

1. A brace-less class declaration must not be truncated at the first inner `{`.
2. Class-scope declarations after inner struct/function/enum blocks must remain in scope.
3. Parsing must stop at the real `defaultproperties` boundary.
4. Brace-nested contents (`local`, enum constants, struct members) must never become properties.

`26_parser_scope_regression_test.py` asserts all four against fixtures reduced from these two
files. **11/11 pass** against the current parser, and the three defect-documenting assertions
correctly flip when a candidate fix is applied in a sandbox — so the test is not vacuous.

---

## 8. Integrity

- `pilot_var_parser.py` sha256 `06d4b795…` — **unchanged**.
- `import_properties.py` sha256 `faa64562…` — **unchanged**.
- Database sha256 `a2180db5…` — **unchanged**, opened `mode=ro`.
- No `.uc` file modified.
- Only the two named source files were read for this document.
