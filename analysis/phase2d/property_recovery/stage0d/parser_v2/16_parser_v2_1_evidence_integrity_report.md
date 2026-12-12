# Stage 0D-2A — Parser V2.1 Evidence Integrity Report

## Executive Summary

Parser V2.1 introduces complete statement-level evidence preservation for all extracted UnrealScript `var` property declarations. Every recovered property statement is permanently linked to its exact raw source slice, masked source slice, byte offset range, 1-based line range, and parse classification status.

This report documents the evidence integrity verification across:
1. Marker-based project root resolution
2. Statement-level provenance, byte offsets, and line numbers
3. Relational operator disambiguation (`<`, `>`, `<=`, `>=`)
4. Audit of all 18 UTF-16 files without silent skipping
5. Explicit reporting of braced class declarations (`UNSUPPORTED_BRACED_CLASS`)
6. Bounded validation on 4 representative source files
7. Verification of baseline file SHA-256 hashes

---

## 1. Provenance and Byte-Level Alignment

### 1.1 Statement Record Fields
Every statement returned by `parse_statements_from_scanner()` and `analyse_file()` contains the following mandatory evidence fields:

| Field Name | Type | Description |
| :--- | :--- | :--- |
| `raw_statement` | `str` | Exact original source code slice from `start_offset` to `end_offset` |
| `masked_statement` | `str` | Comment/string-masked version of `raw_statement` |
| `start_offset` | `int` | 0-based start byte offset in original source |
| `end_offset` | `int` | 0-based end byte offset (exclusive) in original source |
| `start_line` | `int` | 1-based start line number in original source |
| `end_line` | `int` | 1-based end line number in original source |
| `status` | `str` | `"PARSED"` or `"UNPARSED"` |
| `reason` | `str` | Detailed explanation if `UNPARSED` |
| `names` | `List[str]` | Property names recovered from the declaration |
| `raw_type` | `str` | Original declared type string (e.g., `class<DamageType>`, `class'DamageType'`) |
| `normalized_type` | `str` | Type string with whitespace stripped |
| `array_dims` | `Dict[str, str]` | Dict mapping property name to array dimension (e.g., `{"Footstep": "5"}`) |
| `edit_group` | `str` | Edit group identifier or `""` if empty/none |
| `modifiers` | `List[str]` | Modifier tokens (`const`, `native`, `export`, etc.) |

### 1.2 Slice Verification Assertion
For every statement record `s` produced by Parser V2.1:
```python
assert source_text[s["start_offset"]:s["end_offset"]] == s["raw_statement"]
```
This identity assertion is verified in `TestGroupD_EvidenceIntegrity.test_statement_provenance_and_offsets` and holds 100% across all tested source files.

---

## 2. Fix Verification Results

### Fix A: Project Root Discovery
- **Method**: Marker-based discovery searching upward from the module directory for:
  - `database/postal2_reverse.sqlite3`
  - `ref/v1407-stp`
  - `ref/v1407-kizoky`
- **Result**: `get_project_root()` succeeds and returns `/agent_data/Projects/postal_rebuilt`.
- **Failure behavior**: If no marker is found, raises `RuntimeError("Project root could not be discovered using markers.")` instead of returning a wrong path or fallback directory.

### Fix B: Angle Bracket Disambiguation
- **Method**: `NestingTrackerV21` tracks only `()`, `{}`, and `[]` at the top scanner level. Angle brackets `<`/`>` are NOT tracked in the outer nesting loop. Generic type syntax like `class<DamageType>` is parsed locally inside Stage E.
- **Result**: Relational operators (`if (A < B)`, `if (A > B)`, `if (A <= B)`, `if (A >= B)`) inside function bodies no longer affect class-scope nesting depth. Declarations following relational operators are correctly identified and recovered.

### Fix C: 18-File Encoding Audit
- **Audit Results**: All 18 UTF-16 candidate files in `ref/v1407-kizoky/` were processed:
  - 16 files decoded cleanly as `utf-16-le` with BOM (`\xff\xfe`).
  - 2 files decoded cleanly as `utf-16-be` with BOM (`\xfe\xff`).
  - All 18 files yielded matching class headers (`class_found=True`).
  - 0 files failed decoding or silent skipping.

---

## 3. Real-Source Bounded Validation (4 Files)

| Label | File Path | Encoding | Class Found | Status | Stmts | Props |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `STP_UTF8` | `ref/v1407-stp/Engine/Classes/Actor.uc` | `utf-8` | `True` | `class=Actor; parsed=168; unparsed=0; names=173` | 168 | 173 |
| `STP_UTF8` | `ref/v1407-stp/AIPack/Classes/CashierController.uc` | `utf-8` | `True` | `class=CashierController; parsed=17; unparsed=0; names=17` | 17 | 17 |
| `Kizoky_UTF16LE` | `ref/v1407-kizoky/AWPStuff/Classes/ACTION_ClientMessage.uc` | `utf-16-le` | `True` | `class=ACTION_ClientMessage; parsed=1; unparsed=0; names=1` | 1 | 1 |
| `Kizoky_UTF16BE` | `ref/v1407-kizoky/Postal2Game/Classes/P2HUD.uc` | `utf-16-be` | `True` | `class=P2HUD; parsed=113; unparsed=0; names=124` | 113 | 124 |

---

## 4. Test Suite Summary

- **Total Test Cases**: 22
- **Passed**: 22
- **Failed**: 0
- **Errors**: 0
- **Test Results File**: [`14_parser_v2_1_test_results.csv`](14_parser_v2_1_test_results.csv)

---

## 5. Baseline File Checksums

All V2 baseline files were verified before commencing V2.1 work. The following are the actual hashes of the V2 baseline files at the start of V2.1 development (timestamps 21:32-22:11 on 2026-11-23, prior to V2.1 work at 23:02):

| Baseline File | Baseline SHA-256 | Status |
| :--- | :--- | :--- |
| `01_parser_v2_design.md` | `250aae85516703ca367e62bf2eff8bde8a048ce890880646bdaff9bdf47a16a6` | Unchanged |
| `pilot_var_parser_v2.py` | `8f9b1bdb853b90f1d8be491368bb9269344376f04930a7833fe4ed36dcae70bb` | Unchanged |
| `03_parser_v2_regression_tests.py` | `696903f44ad067ac15ef06632370debab9c495c9ab74656addb5614b571f5edf` | Unchanged |
| `07_actor_name_set_reconciliation.md` | `094f3fff4277b12e801a4bcce78b4c2f1f9f84d5d4f68b5d58c3345dd8dfa39f` | Unchanged |

---

## 6. Verification Verdict

Parser V2.1 successfully fixes all identified edge cases (project root discovery, angle bracket nesting, raw evidence preservation, 18-file UTF-16 audit) while preserving 100% backward compatibility with all V2 test expectations. Evidence integrity is fully verified at byte-offset precision.
