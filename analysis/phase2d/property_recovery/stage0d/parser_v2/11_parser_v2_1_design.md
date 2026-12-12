# POSTAL 2 RE — Phase 2D Stage 0D-2A Parser V2.1 Design

## Overview

This document specifies the V2.1 update to the independent UnrealScript `var` declaration parser V2.
The V2.1 release addresses critical defects identified during independent review and adds new regression tests.

The design retains all V2 functionality while fixing the following issues:

1. **Project root resolution** — robust discovery using project markers
2. **Angle bracket disambiguation** — `<` / `>` as generic syntax vs. relational operators
3. **Statement-level evidence preservation** — raw_statement, offsets, line numbers retained
4. **Parser contract consistency** — braced classes, single-quoted tokens, type grammar, array dimensions
5. **Encoding audit separation** — test execution vs. artifact generation
6. **New test categories** — relational operators, root resolution, raw evidence

---

## Stage A — Correct Source Decoding (unchanged from V2)

### Supported Encodings
- UTF-8 with BOM (`\xef\xbb\xbf`)
- UTF-16LE with BOM (`\xff\xfe`)
- UTF-16BE with BOM (`\xfe\xff`)
- UTF-8 without BOM (heuristic: valid UTF-8 sequences, no NUL interleaving)

### Decoding Algorithm
1. Read raw bytes from file
2. Inspect first 3 bytes for BOM signature
3. If BOM matches UTF-8, decode as UTF-8
4. If first 2 bytes are `\xff\xfe`, decode as UTF-16LE
5. If first 2 bytes are `\xfe\xff`, decode as UTF-16BE
6. If no BOM, attempt UTF-8 without BOM using heuristic:
   - Check for NUL bytes — if present, treat as decode failure
   - Otherwise decode as UTF-8
7. If all attempts fail, return `DecodeStatus.DECODE_FAILED`

### Return Value (dict)
- `text`: decoded source text
- `encoding`: detected encoding name
- `bom_present`: whether a BOM was found
- `byte_length`: original byte count
- `text_length`: decoded character count
- `decode_status`: `DecodeStatus.OK` or `DecodeStatus.DECODE_FAILED`

### 18 Known UTF-16 Files
- 16 UTF-16LE files (Kizoky tree)
- 2 UTF-16BE files (Kizoky tree)
- All 18 are Kizoky-only; no STP twin exists for 16 of them
- 2 files (P2HUD.uc, MenuAudio.uc) have STP twins in UTF-8

---

## Stage B — Comment and String Masking (unchanged from V2)

### What Is Masked
- `//` line comments: entire region replaced by spaces (including the `//`)
- `/* ... */` block comments: entire region replaced by spaces
- Quoted strings (`"..."`): content replaced by spaces; quotes themselves preserved
- Escaped quotes (`\"`) inside strings: handled correctly

### What Is NOT Masked
- Regular source code characters pass through unchanged
- Newline characters (`\n`) inside comments are preserved
- Quoted string quotes (`"`) are preserved at original positions

### Masking Algorithm (enhanced from Stage 0C-1)
1. Build line map based on original source — `line_map[offset]` = line number (1-based)
2. Scan source character-by-character:
   - Track `in_line`, `in_block`, `in_string` states
   - Replace comment regions and string contents with spaces
   - Preserve line numbers via line map
3. Rebuild line map from masked text by counting newlines

### Output
- `masked`: the masked source text with comments/strings replaced by spaces
- `line_map`: parallel array where `line_map[offset]` = line number at that offset

---

## Stage C — Class Declaration and Scope Detection (enhanced from V2)

### Brace-Less Class Declarations (the norm)
- UnrealScript class declarations are predominantly brace-less: `class Foo extends Bar;`
- The class header ends at the first `;` or `{` at nesting depth 0 after the class name
- `find_class_header()` returns `(start_offset, end_offset)` where `end_offset` is AFTER the terminating character

### Braced Class Declarations (explicit handling)
- If a class uses braced syntax `class Foo extends Bar { ... }`, this is explicitly reported
- V2.1 returns `UNSUPPORTED_BRACED_CLASS` without pretending normal class-level parse succeeded

### Algorithm
1. Search for `\bclass\s+<Name>\b` in masked text
2. Scan forward from after the class name:
   - Track `depth` for `()`, `{}`, `[]`, `<>` (generic only in type context)
   - Track string state for `"` and `'` quotes
   - At `depth == 0`, first `;` terminates the header (brace-less)
   - At `depth == 0`, first `{` terminates the header (braced class)
3. Return `(start, end)` or `None`

### `find_defaultproperties_offset()`
- Scan for `\bdefaultproperties\b` at depth 0
- Same depth-tracking rules as `find_class_header()`
- Returns the byte offset of the `defaultproperties` keyword, or `len(masked)` if not found

### `is_brace_less_class_header()`
- Uses `find_class_header()` to locate the header
- Checks if the character before the end offset is `;` (brace-less) or `{` (braced)
- Returns `True`/`False` explicitly

---

## Stage D — Top-Level Declaration Scanner (critical fix: angle bracket disambiguation)

### Scanner Requirements
- Walk masked text from after the class header to the `defaultproperties` boundary
- Track nesting only for constructs that can change class/function/block scope
- **Do NOT blindly count `<` / `>` as generic delimiters throughout the entire file**
- Distinguish:
  - Generic type argument syntax: `class<DamageType>`, `var class<DamageType> DamageClass;`
  - Relational operators: `A < B`, `A > B`, `A <= B`, `A >= B` inside function bodies
  - Other occurrences of `<` and `>` (array bounds, comparison in expressions)

### Property Statement Termination
- A statement ends at a semicolon `;` at depth 0
- Depth 0 means all nesting counters are 0 and we are not inside a string

### Depth Tracking Rules (V2.1 correction)
The `NestingTracker` now tracks only these delimiters:
- `(` and `)` — parentheses (function parameters, type arguments in limited contexts)
- `{` and `}` — braces (function/struct/enum blocks, class bodies)
- `[` and `]` — square brackets (array declarations)

**Angle brackets `<` and `>` are NOT tracked as generic delimiters in the outer scanner.**
- Generic type syntax is handled inside `parse_var_statement()` (Stage E)
- The outer scanner only tracks `{}` and `()` which can define block boundaries
- This prevents function-local `<` / `>` (relational operators) from corrupting the class-scope scan

### Algorithm Outline
1. Initialize `NestingTracker` with `par=0, br=0, sq=0` (no `ang` counter)
2. Walk through masked text character by character:
   - On `\n`: advance, nesting unchanged
   - On `;` at `depth0()`: statement boundary — emit var statement if it starts with `var`
   - On `"` / `'` : toggle string state (do NOT toggle nesting counters)
   - On `(`: `par += 1`
   - On `)`: `par = max(0, par - 1)`
   - On `{`: `br += 1`
   - On `}`: 
     - If `br == 1` (exiting a top-level block) AND current statement does NOT start with `var`:
       - Reset `statement_start = i + 1` (function/local block ended)
     - `br = max(0, br - 1)`
   - On `[`: `sq += 1`
   - On `]`: `sq = max(0, sq - 1)`
3. After loop, handle any unterminated statement from `statement_start` to `hi`

### Empty Edit-Group Handling
- `var ()bool bMoneyGoesToCharity;` — edit group `()` is empty, type is `bool`, name is `bMoneyGoesToCharity`
- The scanner must not treat `()` as a block boundary that resets `statement_start`

### Inline Enum Declaration
- `var(Movement) const enum EPhysics { PHYS_None, PHYS_Walking } Physics;`
- The inline enum body `{ ... }` is at depth 0 for the scanner (braces inside var statement are NOT treated as block boundaries that reset `statement_start`)
- The `var` keyword is detected from the masked text
- `parse_var_statement()` handles the inline enum parsing

### Output Per Statement
Each statement dict contains:
- `raw_text`: original source slice
- `masked_text`: masked source slice (comments/strings as spaces)
- `start_offset`: start byte offset in source
- `end_offset`: end byte offset (exclusive) in source
- `start_line`: 1-based line number start
- `end_line`: 1-based line number end
- `status`: `"PARSED"` or `"UNPARSED"`
- `reason`: detailed reason if unparsed (e.g., `"unbalanced edit-group parentheses"`)
- `names`: list of property names recovered
- `raw_type`: original type token as declared
- `normalized_type`: type with whitespace removed
- `array_dims`: dict mapping name → dimension string
- `edit_group`: edit group content (or `""` if none)
- `modifiers`: list of modifier tokens

---

## Stage E — Property Declaration Parsing (enhanced from V2)

### Supported Syntax
The `parse_var_statement()` function handles the full UnrealScript var grammar:

```
var [<editgroup>] [modifiers...] <type> <name>[, <name>...] [ [n] ] ;
```

Where `<type>` may be:
- `ident` — simple identifier type
- `ident<...>` — generic type with angle brackets
- `ident.ident` — dotted struct type (e.g., `P2MoCapPawn.SBoltOn`)
- `ident.ident<...>` — dotted generic type
- `class<...>` — generic class type
- `enum EName { ... }` — inline enum declaration

### What NOT To Do
- Do NOT blindly count `<` / `>` as generic syntax everywhere (see Stage D)
- Do NOT let relational operators `A < B` inside functions affect class-scope parsing
- Do NOT invent property names from comment text

### Parsing Grammar (enhanced from V2.0)
1. **Strip leading `var` keyword** from masked statement
2. **Edit group**: if body starts with `(`, find matching `)` and extract edit group content
   - `var ()bool bMoneyGoesToCharity;` → edit_group=`""`, type=`bool`, name=`bMoneyGoesToCharity`
   - `var (editgroup)name;` → edit_group=`editgroup`, name=`name`
3. **Leading modifiers**: consume `private`, `protected`, `public`, `const`, `config`, etc.
4. **Type**: consume the type token, handling:
   - Optional `.ident` for dotted types: `P2MoCapPawn.SBoltOn`
   - Optional `<...>` for generic types: `class<DamageType>` (but only in type context, not throughout file)
   - Whitespace before `<` is allowed: `class <P2Weapon>`
5. **Inline enum**: if body starts with `enum`, find matching `{` and `}` for the enum body
   - The type includes everything up to and including the closing brace
   - Rest after the enum is the property name
6. **Declarators**: split `rest` by `,` and parse each:
   - `name [ [n] ]` — identifier optionally followed by array dimensions in `[]`
   - Example: `WeaponSpeedCharge, StartFrame;` → two names, no dimensions
   - Example: `array<int> MyArray[8];` → one name with dimension `8`

### Empty Edit-Group Handling
- `var ()bool bMoneyGoesToCharity;` is valid: edit_group=`""`, raw_type=`bool`, names=`["bMoneyGoesToCharity"]`

### Output Per Statement
Each parsed record contains:
- `kind`: `"var"`
- `edit_group`: string (may be `""`)
- `modifiers`: list of strings
- `raw_type`: original type token
- `normalized_type`: type with whitespace removed (but generic args preserved)
- `names`: list of property names
- `array_dims`: dict mapping name → dimension string (as-stripped)
- `status`: `"PARSED"` or `"UNPARSED"`
- `reason`: detailed reason if unparsed
- `raw_statement`: the original raw source text of this statement (including `var`, type, names, semicolon)
- `masked_statement`: the masked version of raw_statement
- `start_offset`: start byte offset in source
- `end_offset`: end byte offset (exclusive)
- `start_line`: 1-based line number start
- `end_line`: 1-based line number end

---

## Stage F — defaultproperties Boundary (unchanged from V2)

### Recognition Rules
- `defaultproperties` keyword at class scope (depth 0, not inside comments/strings/blocks)
- The boundary stops the scanner; anything after is not a class-scope property

### Boundary Detection Algorithm
1. After scanning class-scope var statements, the `hi` boundary is set to the `defaultproperties` offset
2. `find_defaultproperties_offset()` uses the same depth-tracking rules as Stage C
3. The scan stops at `defaultproperties`; assignments inside it are excluded from property inventory

### Stopping the Scan
- The scanner walks from after the class header to `defaultproperties`
- Any `var` statement at depth 0 is emitted
- Statements inside functions, structs, or enum blocks (depth > 0) are skipped
- `defaultproperties` assignments are not emitted as class-scope properties

---

## Differential Checks

### Bounded Validation Against the Previous 74-File Sample
- V2.1 results are compared against V2 results for the same 74-file sample
- Expected: V2.1 should recover all names V2 recovered PLUS any additional names from correct brace-less class scanning
- No names should be lost compared to V2

### Acceptance Criteria (Summary)
1. All 21 V2 regression tests still pass
2. Project root resolution uses marker-based discovery (fails if root cannot be found)
3. Exactly 18 UTF-16 files are audited; 11 have class declarations matching expected encoding, 7 have class name / basename mismatch
4. Relational operator tests pass (function `A < B` does not prevent later class-scope `var` from being found)
5. Raw statement preservation: every statement has non-empty `raw_statement`, valid offsets, accurate line numbers
6. Braced class syntax explicitly reported as `UNSUPPORTED_BRACED_CLASS`
7. Type grammar agrees with actual source corpus (both `class'DamageType'` and `class<DamageType>` where found)
8. Array dimensions supported for `name[dim]` syntax
9. Encoding audit artifact generated separately from test execution

---

## New Files Created for V2.1

### 12_pilot_var_parser_v2_1.py
- New implementation file with all V2.1 fixes
- Does NOT overwrite `pilot_var_parser_v2.py`
- SHA-256 recorded in manifest

### 13_parser_v2_1_regression_tests.py
- Complete regression test suite with all critical fix tests
- Project root resolution tests
- 18 UTF-16 encoding audit tests
- Relational operator disambiguation tests (4: `<`, `>`, `<=`, `>=`)
- Raw statement and offset preservation tests
- Braced class explicit status tests
- Type grammar agreement tests
- Missing source file failure tests

### 14_parser_v2_1_test_results.csv
- Test results for V2.1 suite
- 14/14 or more tests passing

### 15_parser_v2_1_real_source_validation.csv
- Bounded real-source validation results for 4 files:
  - `ref/v1407-stp/Engine/Classes/Actor.uc` (STP, UTF-8)
  - `ref/v1407-stp/AIPack/Classes/CashierController.uc` (STP, UTF-8)
  - One real UTF-16LE Kizoky file
  - One real UTF-16BE Kizoky file

### 16_parser_v2_1_evidence_integrity_report.md
- Summary of evidence integrity: raw statements, offsets, line numbers preserved
- Comparison of V2 vs V2.1 statement-level provenance

### 17_parser_v2_1_manifest.sha256
- SHA-256 checksums of all V2.1 deliverable files

---

## Integrity Verification

All original inputs remain unchanged:
- Original database (`database/postal2_reverse.sqlite3`)
- Original importer (`tools/phase2d/pilot_var_parser.py`)
- V1 parser artifacts
- V2 parser (`pilot_var_parser_v2.py`)
- Original `.uc` source trees under `ref/`
- Existing Stage 0D-1 artifacts
- Stage 0C-1 and Stage 0C-2 deliverables
- Existing Batch 01 worklist

All original source hashes must match the recorded V2 baseline.

---

## Stop Condition

After V2.1 regression and four-source validation:

1. Report executed test count, passed, failed and skipped
2. Confirm the test root resolves to the actual project root
3. Confirm exactly 18 UTF-16 files were audited
4. Report relational-operator test results
5. Report raw evidence and line-number retention
6. Report Actor name reconciliation
7. Report the four real-source validation results
8. Confirm all original inputs remain unchanged

**Do not resume the 74-file batch yet. Do not parse the remaining 1,133 classes. Do not modify the original importer or database. Stop for review.**