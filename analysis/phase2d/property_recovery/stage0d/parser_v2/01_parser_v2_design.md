# Parser V2 Design Document

## Overview

This document describes the architecture and behavior of the new `pilot_var_parser_v2.py` module, an independent UnrealScript `var` declaration parser V2. It replaces the boundary-finding logic of the Stage 0C-1 pilot parser (`pilot_var_parser.py`) with a correct, staged architecture that handles brace-less class declarations, inline enums, UTF-16 decoding, and comment/string masking.

The module is created under:
`analysis/phase2d/property_recovery/stage0d/parser_v2/pilot_var_parser_v2.py`

All existing files (`pilot_var_parser.py`, `import_properties.py`, database, `.uc` sources) are **unchanged**.

---

## Stage A — Correct Source Decoding

**Goal:** Read raw bytes first, support all common UnrealScript source encodings, and return decode metadata.

### Supported Encodings
1. UTF-16LE with BOM (`FF FE`)
2. UTF-16BE with BOM (`FE FF`)
3. UTF-8 with BOM (`EF BB BF`)
4. UTF-8 without BOM

### Decoding Algorithm
1. Read entire file as bytes (`open(path, "rb").read()`)
2. Inspect first 2-3 bytes for BOM signature:
   - `FF FE` → UTF-16LE
   - `FE FF` → UTF-16BE
   - `EF BB BF` → UTF-8 with BOM
   - No BOM → attempt UTF-8 validation
3. If BOM present:
   - Strip the BOM bytes
   - Decode using the detected encoding (`utf-16-le`, `utf-16-be`, `utf-8`)
4. If no BOM:
   - Check if the bytes are valid UTF-8 (no NUL bytes at even offsets, valid UTF-8 sequences)
   - If valid, decode as UTF-8
   - If invalid, report `DECODE_FAILED`
5. **Never use `errors="replace"`** — if decoding fails, report failure explicitly

### Return Value (dict)
- `text`: decoded Unicode string
- `encoding`: detected encoding name (`utf-16-le`, `utf-16-be`, `utf-8`)
- `bom_present`: bool
- `byte_length`: int (original file size in bytes)
- `text_length`: int (length of decoded text)
- `decode_status`: one of `OK`, `DECODE_FAILED`

### 18 Known UTF-16 Files
For the 18 known UTF-16 Kizoky files, verify the correct decoder separately during the encoding audit (Test Group E). Do not assume decoding success implies property recovery.

---

## Stage B — Comment and String Masking

**Goal:** Build a lexical masking pass that preserves character offsets and line numbers, so that braces and the word `defaultproperties` inside comments or strings never affect scope detection.

### What Is Masked
- `//` line comments → replaced by spaces of identical length
- `/* ... */` block comments → replaced by spaces of identical length
- Quoted strings (`"..."`) → contents masked to spaces, but the quotes themselves preserved at their original positions
- Escaped quote characters (`\"` inside strings) → handled correctly

### What Is NOT Masked
- Braces (`{` `}`) outside comments/strings — these are tracked for nesting
- The word `defaultproperties` — it is only recognized at the correct class-level scope after masking

### Masking Algorithm (enhanced from Stage 0C-1)
1. Scan character by character
2. Track states: `in_line_comment`, `in_block_comment`, `in_string`
3. Within comments: replace all characters (including braces) with spaces
4. Within strings: replace all characters inside quotes with spaces; quotes themselves stay
5. Preserve newline positions exactly
6. Preserve original line numbers by tracking `\n` characters

### Output
- `masked_text`: the fully masked source
- `line_map`: mapping from masked text offset → original line number (1-based)
- Raw source is **kept available** for excerpts and evidence — never discarded

---

## Stage C — Class Declaration and Scope Detection

**Goal:** Detect the class declaration boundary correctly for brace-less UnrealScript classes. Do NOT find the class boundary by searching for the first `{`.

### Brace-Less Class Declarations (the norm)
UnrealScript class declarations in this corpus are brace-less and terminate at `;`:
```
class Actor extends Object
    abstract
    native
    nativereplication;
```
- Confirm the class header by finding `class` keyword followed by the class name and `extends`
- The header terminates at the first `;` encountered at brace depth 0
- After the header, scan class-scope declarations until `defaultproperties` or EOF

### Braced Class Declarations (unexpected)
If a genuinely braced class form is encountered (`class ... { ... }`), handle it explicitly:
- Report as `UNSUPPORTED_BRACED_CLASS`
- Do not silently reinterpret as brace-less

### Class-Level Declaration Region
- **Start:** Immediately after the class header `;`
- **End:** The `defaultproperties` keyword at class scope, or EOF if no `defaultproperties`
- **Nested braces** belonging to structs, enums, functions, states, or events must **not** terminate the class declaration region
- The class declaration boundary and declaration-statement boundary are separate concepts

### Algorithm
1. Find `class` declaration regex: `\bclass\s+<Name>\s+extends\s+\w+;`
2. The header ends at the first `;` at depth 0 (after the class name and parent)
3. Set `lo = cls_m.end()` (position after the header `;`)
4. Set `hi` = offset of `defaultproperties` at class scope (see Stage E)
5. Scan `[lo, hi)` for class-scope `var` statements

---

## Stage D — Top-Level Declaration Scanner

**Goal:** Implement a lexical scanner that finds candidate class-level `var` statements at class scope, tracking nesting for parentheses, braces, square brackets, generic angle-brackets, and quoted strings.

### Scanner Requirements
- A candidate class-level `var` statement must begin at class scope (after the class header, before `defaultproperties`)
- Track nesting for:
  - Parentheses `()` 
  - Braces `{}`
  - Square brackets `[]`
  - Generic angle brackets `<...>`
  - Quoted strings (`"`)
- **Do NOT use a naive global search for `var`**
- **Do NOT split commas inside:**
  - Comments
  - Generic arguments (`<...>`)
  - Nested enum bodies
  - Arrays or nested constructs

### Property Statement Termination
- A property statement should not end until a semicolon outside all nested delimiters is reached
- The scanner must support a class-scope property declaration containing its own balanced enum body
- After inner function/struct/enum blocks, the scanner must continue discovering later class-scope declarations
- Function-local declarations and struct members must NOT be reported as direct class properties

### Algorithm Outline
1. Starting from `lo` (after class header), scan character by character
2. Maintain nesting counters: `par`, `br`, `ang`, `sq`, `in_string`
3. When `;` is encountered at all counters == 0: this is a statement boundary
4. Before processing the statement, check that we are at class scope (not inside a nested block)
5. If the statement starts with `var` at class scope, it is a candidate class property
6. After the statement, continue scanning from the next character

### Depth Tracking Rules
- Entering `(`: `par += 1`
- Exiting `)`: `par = max(0, par - 1)`
- Entering `[`: `sq += 1`
- Exiting `]`: `sq = max(0, sq - 1)`
- Entering `{`: `br += 1`
- Exiting `}`: `br = max(0, br - 1)`
- Entering `<`: `ang += 1`
- Exiting `>`: `ang = max(0, ang - 1)`
- String `"` toggles `in_string` state; inside strings, all other delimiters are ignored for nesting purposes (but the content is masked per Stage B)

---

## Stage E — Property Declaration Parsing

**Goal:** Parse `var` statements recovered by the scanner, supporting the full range of UnrealScript type declarations.

### Supported Syntax
- **Basic scalar types:** `var int x;`, `var bool b;`
- **Multiple names in one declaration:** `var float WeaponSpeedCharge, StartFrame;`
- **Empty edit-group syntax:** `var ()bool bMoneyGoesToCharity;` (the `()` is an empty edit group)
- **Non-empty edit-group syntax:** `var(...) enum EPhysics { ... } Physics;` 
- **Generic class references:** `class'DamageType'`, `class<DamageType>`
- **Dotted struct types:** `P2MoCapPawn.SBoltOn`
- **Arrays and dimensions:** `var int[32] ammo;`
- **Object references:** `var Pawn myPawn;`
- **Inline enum declarations:** `var(...) enum EPhysics { ... } Physics;` — the declared property name `Physics` must be extracted
- **Semicolons and comments:** handled by the scanner (Stage D)
- **Multiline declarations:** supported

### What NOT To Do
- Do NOT remove generic arguments — keep `raw_type` and `normalized_type` separate
- Do NOT normalize distinct struct types to one generic type — `P2MoCapPawn.SBoltOn` stays distinct from `SBoltOn`
- When parsing is uncertain: Preserve raw statement, mark it `UNPARSED` or `NEEDS_REVIEW`, do NOT guess a property name

### Parsing Grammar (enhanced from Stage 0C-1)
```
var [<editgroup>] [modifiers...] <type> <name>[, <name>...] [ [n] ] ;
```

Where `<type>` may be:
- `ident` — simple type name
- `ident<...>` — generic with arguments (keep arguments distinct)
- `ident.ident` — dotted struct type (keep as-is)
- `class<...>` — class reference with generics
- `array<n>` — array with dimensions

The declarator list `[name] [ [n] ] (, name [ [n] ])*` supports multiple comma-separated names, each optionally with array dimensions.

### Empty Edit-Group Handling
- `var () bool b;` → edit_group = `""` (empty), the `()` is consumed but yields no edit-group name
- `var ()bool bMoneyGoesToCharity;` → same: edit_group empty, `bMoneyGoesToCharity` is the name

### Inline Enum Declaration
Actual pattern in `Actor.uc`:
```
var(Movement) const enum EPhysics { ... } Physics;
```
- This must be parsed: the edit group is `(Movement) const`, the type includes the inline enum, and the declarator name is `Physics`
- The parser must NOT silently parse the enum members as property names
- Status should be `PARSED` with `names = ["Physics"]`, or `UNPARSED` if the grammar cannot be confidently applied — but the raw text must be preserved

### Output Per Statement
- `kind`: `"var"`
- `edit_group`: string (may be empty)
- `modifiers`: list of modifier tokens
- `raw_type`: the type as written in the source (with generic args preserved)
- `normalized_type`: type with whitespace collapsed (for comparison)
- `names`: list of declared property names
- `array_dims`: dict mapping name → dimension string
- `status`: one of `PARSED`, `UNPARSED`, `NEEDS_REVIEW`
- `reason`: if `UNPARSED` or `NEEDS_REVIEW`, the reason string
- `raw_statement`: the original raw text of the declaration

---

## Stage F — defaultproperties Boundary

**Goal:** Recognize the `defaultproperties` keyword only at the correct class-level scope. Do not let comments, strings, or nested function text affect the boundary.

### Recognition Rules
- `defaultproperties` is only significant when it appears at class scope (after the class header, before any nested block that is not a class body)
- Inside `//` comments: ignored
- Inside `/* */` comments: ignored
- Inside quoted strings: ignored
- Inside nested function/struct/enum bodies: the `defaultproperties` keyword must not be mistaken for the class-level boundary

### Boundary Detection Algorithm
1. Starting after the class header, scan forward character by character
2. Track nesting for `()`, `{}`, `[]`, `<>` and strings (same as Stage D)
3. When `defaultproperties` is encountered at nesting depth 0 (all delimiters closed) at class scope: the class-level declaration scan stops **before** this position
4. If `defaultproperties` appears inside a nested block (depth > 0), continue scanning
5. If `defaultproperties` appears inside a comment or string, it is ignored (because masking has already been applied, or we track nesting through comments/strings)

### Stopping the Scan
- The class-level declaration scan operates on the masked text (from Stage B)
- When the scanner encounters `defaultproperties` at depth 0 in the masked text, set `hi = current_offset` and stop
- All class-scope `var` statements before `hi` are candidates for parsing
- No default property assignments may become declarations

---

## Test Groups

### Test Group A — Actor.uc
Prove:
1. The first inner enum brace is not considered the class-body end.
2. The enum declaration and its property name can be parsed correctly, or explicitly marked unsupported.
3. `Role` is recovered as a direct class property.
4. Later class-scope declarations are retained.
5. No enum member leaks into the class-level property inventory.
6. `defaultproperties` assignments are excluded.
7. The specific declaration `Physics` from `var(Movement) const enum EPhysics { ... } Physics;` is tested against the actual source statement.

### Test Group B — CashierController.uc
Prove:
1. Function braces do not define the class declaration boundary.
2. Class-level properties before and after the function region are handled consistently.
3. Function-local content does not leak into the property inventory.
4. The actual `defaultproperties` boundary is respected.

### Test Group C — Old Parser Comment Defect
Prove the new parser extracts only the declared property from:
```
var P2MocapPawn CustomerPawn; // Interest pawn ... interestpawn
```
It must not treat a token in trailing comment text as a second variable.

### Test Group D — Multi-name and Empty Edit-Group
Verify:
- `var float WeaponSpeedCharge, StartFrame;`
- `var ()bool bMoneyGoesToCharity;`
Both must be parsed correctly.

### Test Group E — Encoding
Select:
- One real UTF-16LE Kizoky file.
- One real UTF-16BE Kizoky file.
- One UTF-8 STP file.
Verify byte signature, decoding, class declaration recognition and source identity.

Then audit all 18 known UTF-16 files using the decoder only. No full property parsing is required for all 18 at this stage.

### Test Group F — General Structural Tests
Test:
- Braces inside comments.
- Braces inside strings.
- Block comments.
- Multiline declarations.
- Nested enum body.
- Nested struct body.
- Function body before a later class-level property.
- `defaultproperties` inside comments.
- Unterminated declaration.
- Decode failure.

A failed parse must be explicit, not an empty successful result.

---

## Differential Checks

For each regression source, produce a comparison table:

| Source | Expected Direct Declarations | V1 Results | V2 Results | Old Parser Results | False Positives | False Negatives | Unparsed Statements | Exact Line Ranges |

Explain the Actor discrepancy:
- Earlier V2 output reportedly contained 34 names.
- Earlier audit reported 133/168 names dropped (implying 35 retained).
- Determine whether the difference is due to duplicate names, statement/property record counts, or another issue.
- Show the exact set difference.

Do not merely repeat counts. Use manual expected property names and independent source inspection for the small regression corpus.

---

## Bounded Validation Against the Previous 74-File Sample

After isolated regression tests pass:
1. Inspect the existing Batch 01 worklist (already done — see `14_stage0d2a_batch01_worklist.csv`).
2. Identify the exact 74 source-file instances used in the previous parser trial.
3. Do not scan or read unrelated source files.
4. Verify the SHA-256 of each cached source result before reuse.
5. Reparse the 74 files with V2.
6. Write per-file output incrementally.
7. Compare V2 and the independently obtained full-scope declarations where available.
8. Separate:
   - Boundary truncation corrected
   - Actual property names recovered
   - Files where truncation previously had no impact
   - UTF-16 decoding fixes
   - Unresolved declarations

The previous checkpoint:
- 57 files conditionally reusable (cached names equal full-scope truth).
- 17 files with incorrect results to discard (584 names missing).

Treat all checkpoint data as cache, not authority. Do not reuse cached parser results unless source hashes match. Do not claim that all 74 have verified Ground Truth unless independently checked.

If this 74-file validation requires new parser grammar work, stop and report rather than extending the parser without tests.

---

## Deliverables

1. `01_parser_v2_design.md` — This document
2. `02_pilot_var_parser_v2.py` — The new parser V2 module
3. `03_parser_v2_regression_tests.py` — Regression test suite
4. `04_parser_v2_test_results.csv` — Test results CSV
5. `05_real_source_evidence.csv` — Real source evidence CSV
6. `06_encoding_audit_18_files.csv` — Encoding audit for 18 UTF-16 files
7. `07_actor_name_set_reconciliation.md` — Actor name set reconciliation
8. `08_batch01_74_file_validation.csv` — 74-file validation results
9. `09_parser_v2_validation_report.md` — Final validation report
10. `10_parser_v2_manifest.sha256` — SHA-256 manifest of all new files

---

## Acceptance Criteria (Summary)

Parser V2 is eligible for a future batch only if:

- [ ] Brace-less classes are handled without first-inner-brace truncation.
- [ ] Later class-scope declarations remain discoverable.
- [ ] Inline enum property syntax is parsed correctly or explicitly rejected with no silent loss.
- [ ] Nested struct/function content is not misclassified.
- [ ] Comment commas never create properties.
- [ ] Braces inside strings/comments do not change parser scope.
- [ ] UTF-16LE/BE BOM files decode correctly.
- [ ] Invalid encodings fail explicitly.
- [ ] Multi-name declarations work.
- [ ] Empty edit-group syntax works.
- [ ] Generic and dotted types remain distinguishable.
- [ ] `defaultproperties` assignments are excluded.
- [ ] All parser omissions are explicit.
- [ ] Actor's 34 versus 35 retained-name discrepancy is resolved.
- [ ] No unexplained false positives or false negatives remain in mandatory regression fixtures.
- [ ] Original source and DB hashes remain unchanged.

If any acceptance criterion fails, V2 is NOT READY.