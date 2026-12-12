#!/usr/bin/env python3
"""
Parser V2: Independent UnrealScript `var` declaration parser.

Staged architecture:
  Stage A — Correct source decoding (UTF-16LE/BE BOM, UTF-8 with/without BOM)
  Stage B — Comment and string masking (preserve offsets/newlines)
  Stage C — Class declaration and scope detection (brace-less classes)
  Stage D — Top-level declaration scanner (nesting-aware lexical scan)
  Stage E — Property declaration parsing (full UnrealScript var grammar)
  Stage F — defaultproperties boundary (class-scope only)

Design goals (priority order):
  1. Never invent a property name.
  2. Never let comment text reach the declarator splitter.
  3. Never treat function local, parameter, struct member or
     defaultproperties assignment as a class-scope property.
  4. If a statement cannot be delimited or parsed confidently,
     emit it as UNPARSED with the raw text rather than guessing.
  5. Braces inside strings/comments must not change parser scope.
  6. UTF-16LE/BE BOM files must decode correctly.
  7. Invalid encodings fail explicitly (no silent substitution).

This module is deliberately modular: each stage is a separate
function/class so that behaviour can be inspected and tested in isolation.
It does NOT use one broad regex. It is line-oriented for statement
boundaries and character-oriented for lexical masking.

Module location:
  analysis/phase2d/property_recovery/stage0d/parser_v2/pilot_var_parser_v2.py

DO NOT edit the old parser (tools/phase2d/pilot_var_parser.py).
DO NOT modify original .uc files.
DO NOT modify the original database.
"""

import re
import sys
from dataclasses import dataclass, field
from enum import Enum
from typing import List, Optional, Tuple, Dict, Any

# --------------------------------------------------------------------------- #
# Stage A — Correct Source Decoding
# --------------------------------------------------------------------------- #


class DecodeStatus(Enum):
    OK = "OK"
    DECODE_FAILED = "DECODE_FAILED"


@dataclass
class DecodeResult:
    text: str
    encoding: str
    bom_present: bool
    byte_length: int
    text_length: int
    decode_status: DecodeStatus


def decode_source(file_path: str) -> DecodeResult:
    """Read raw bytes first, support all common UnrealScript source encodings.

    Returns a DecodeResult with metadata. If decoding fails, decode_status
    is DECODE_FAILED and text is empty string.
    """
    with open(file_path, "rb") as f:
        raw_bytes = f.read()

    byte_length = len(raw_bytes)

    # Inspect first 3 bytes for BOM signature
    if len(raw_bytes) >= 3:
        first3 = raw_bytes[:3]
        if first3 == b"\xef\xbb\xbf":
            # UTF-8 with BOM
            text_bytes = raw_bytes[3:]
            encoding = "utf-8"
            bom_present = True
            try:
                text = text_bytes.decode("utf-8")
                return DecodeResult(
                    text=text,
                    encoding=encoding,
                    bom_present=bom_present,
                    byte_length=byte_length,
                    text_length=len(text),
                    decode_status=DecodeStatus.OK,
                )
            except UnicodeDecodeError:
                pass  # fall through to DECODE_FAILED

    if len(raw_bytes) >= 2:
        first2 = raw_bytes[:2]
        if first2 == b"\xff\xfe":
            # UTF-16LE with BOM
            text_bytes = raw_bytes[2:]
            encoding = "utf-16-le"
            bom_present = True
            try:
                text = text_bytes.decode("utf-16-le")
                return DecodeResult(
                    text=text,
                    encoding=encoding,
                    bom_present=bom_present,
                    byte_length=byte_length,
                    text_length=len(text),
                    decode_status=DecodeStatus.OK,
                )
            except UnicodeDecodeError:
                pass  # fall through

        if first2 == b"\xfe\xff":
            # UTF-16BE with BOM
            text_bytes = raw_bytes[2:]
            encoding = "utf-16-be"
            bom_present = True
            try:
                text = text_bytes.decode("utf-16-be")
                return DecodeResult(
                    text=text,
                    encoding=encoding,
                    bom_present=bom_present,
                    byte_length=byte_length,
                    text_length=len(text),
                    decode_status=DecodeStatus.OK,
                )
            except UnicodeDecodeError:
                pass  # fall through

    # No BOM detected — try UTF-8 without BOM
    # Heuristic: if bytes are valid UTF-8 (no NUL at even offsets,
    # valid UTF-8 sequences), decode as UTF-8
    try:
        text = raw_bytes.decode("utf-8")
        # Additional heuristic: check that we don't have NUL-interleaved
        # data that looks like UTF-16 but wasn't caught by BOM check
        # If the text contains NUL bytes, it's likely UTF-16 that wasn't
        # decoded with the right encoding
        if "\x00" in text:
            # Likely UTF-16 decoded incorrectly; treat as failure
            return DecodeResult(
                text="",
                encoding="utf-8",
                bom_present=False,
                byte_length=byte_length,
                text_length=0,
                decode_status=DecodeStatus.DECODE_FAILED,
            )
        return DecodeResult(
            text=text,
            encoding="utf-8",
            bom_present=False,
            byte_length=byte_length,
            text_length=len(text),
            decode_status=DecodeStatus.OK,
        )
    except UnicodeDecodeError:
        pass

    # All decoding attempts failed
    return DecodeResult(
        text="",
        encoding="unknown",
        bom_present=False,
        byte_length=byte_length,
        text_length=0,
        decode_status=DecodeStatus.DECODE_FAILED,
    )


# --------------------------------------------------------------------------- #
# Stage B — Comment and String Masking
# --------------------------------------------------------------------------- #


def mask_comments_and_strings(src: str) -> Tuple[str, List[int]]:
    """Return (masked_text, line_map).

    // and /* */ regions are replaced by spaces of identical length so that
    offsets and line numbers stay valid.
    Quoted strings have their contents masked to spaces, but quotes themselves
    are preserved at their original positions.
    Escaped quote characters (\") inside strings are handled correctly.
    """
    out = list(src)
    n = len(src)
    i = 0

    in_line_comment = False
    in_block_comment = False
    in_string = False

    line_map = [0] * n  # line_map[offset] = line number (1-based) at that offset

    # Build line map based on original source
    # For each position, record which line it's on
    current_line = 1
    for idx, ch in enumerate(src):
        if ch == "\n":
            current_line += 1
        line_map[idx] = current_line

    # Re-scan to apply masking; we'll recompute line_map from masked text
    # actually we need to preserve line numbers, so let's track differently
    # We'll use a simpler approach: build masked text and a parallel line map

    # Reset state
    out = []
    in_line = False
    in_block = False
    in_str = False
    line_no = 1
    char_idx = 0

    while char_idx < n:
        ch = src[char_idx]
        nxt = src[char_idx + 1] if char_idx + 1 < n else ""

        if in_line:
            if ch == "\n":
                out.append(ch)
                in_line = False
                line_no += 1
            else:
                out.append(" ")
            char_idx += 1
            continue

        if in_block:
            if ch == "*" and nxt == "/":
                out.append(" ")
                out.append(" ")
                in_block = False
                char_idx += 2
                continue
            else:
                out.append(" " if ch != "\n" else "\n")
                char_idx += 1
                continue

        if in_str:
            if ch == "\\":
                out.append(ch)
                if char_idx + 1 < n:
                    out.append(src[char_idx + 1])
                    char_idx += 2
                continue
            if ch == '"':
                in_str = False
                out.append(ch)
                char_idx += 1
                continue
            # Mask content inside string
            out.append(" ")
            char_idx += 1
            continue

        # Not in any special state
        if ch == "/" and nxt == "/":
            out.append(" ")
            out.append(" ")
            in_line = True
            char_idx += 2
            continue

        if ch == "/" and nxt == "*":
            out.append(" ")
            out.append(" ")
            in_block = True
            char_idx += 2
            continue

        if ch == '"':
            in_str = True
            out.append(ch)
            char_idx += 1
            continue

        # Regular character — pass through
        out.append(ch)
        char_idx += 1

    masked = "".join(out)

    # Rebuild line map from masked text
    # Count newlines to establish line numbers
    masked_line_map = []
    ml = 0  # position in masked text
    ln = 1  # line number
    for i, ch in enumerate(masked):
        masked_line_map.append(ln)
        if ch == "\n":
            ln += 1

    return masked, masked_line_map


# --------------------------------------------------------------------------- #
# Stage C — Class Declaration and Scope Detection
# --------------------------------------------------------------------------- #


def find_class_header(masked: str, class_name: str) -> Optional[Tuple[int, int]]:
    """Find the class declaration header and return (start, end) offsets.

    The header starts at 'class <Name>' and ends at the first ';' or '{'
    at nesting depth 0 after the class name.

    Returns (start_offset, end_offset) where end_offset is the position
    AFTER the terminating semicolon (or brace), or None if not found.
    """
    # Find the class keyword and name
    m = re.search(r"\bclass\s+" + re.escape(class_name) + r"\b", masked, re.I)
    if not m:
        return None

    start = m.start()
    # Scan forward from after the class name to find the terminating ; or {
    i = m.end()
    depth = 0
    in_string = False
    string_quote = None

    while i < len(masked):
        ch = masked[i]
        if in_string:
            if ch == string_quote:
                in_string = False
                string_quote = None
            i += 1
            continue

        if ch == '"' or ch == "'":
            in_string = True
            string_quote = ch
            i += 1
            continue

        if ch == "(":
            depth += 1
        elif ch == ")":
            depth = max(0, depth - 1)
        elif ch == "{":
            if depth == 0:
                # Found opening brace at class level
                return (start, i + 1)
            depth += 1
        elif ch == "}":
            depth = max(0, depth - 1)
        elif ch == "[":
            depth += 1
        elif ch == "]":
            depth = max(0, depth - 1)
        elif ch == "<":
            depth += 1
        elif ch == ">":
            depth = max(0, depth - 1)
        elif ch == ";" and depth == 0:
            # Found terminating semicolon at class level
            return (start, i + 1)

        i += 1

    # No terminator found
    return None


def find_defaultproperties_offset(masked: str) -> int:
    """Find the offset of 'defaultproperties' at class scope.

    Uses nesting tracking so that defaultproperties inside comments,
    strings, or nested blocks is not mistaken for the class-level boundary.
    """
    # Scan for \bdefaultproperties\b at depth 0
    i = 0
    depth = 0
    in_string = False
    string_quote = None

    while i < len(masked):
        ch = masked[i]
        if in_string:
            if ch == string_quote:
                in_string = False
                string_quote = None
            i += 1
            continue

        if ch == '"' or ch == "'":
            in_string = True
            string_quote = ch
            i += 1
            continue

        if ch == "(":
            depth += 1
        elif ch == ")":
            depth = max(0, depth - 1)
        elif ch == "{":
            depth += 1
        elif ch == "}":
            depth = max(0, depth - 1)
        elif ch == "[":
            depth += 1
        elif ch == "]":
            depth = max(0, depth - 1)
        elif ch == "<":
            depth += 1
        elif ch == ">":
            depth = max(0, depth - 1)

        # Check for defaultproperties keyword at depth 0
        if depth == 0 and masked[i:].startswith("defaultproperties"):
            # Verify it's a word boundary
            if i == 0 or not masked[i-1].isalnum() and masked[i-1] != "_":
                return i

        i += 1

    return len(masked)


def is_brace_less_class_header(masked: str, class_name: str) -> bool:
    """Check if the class declaration is brace-less (terminated by ;).

    UnrealScript class declarations in this corpus are predominantly
    brace-less:  class Foo extends Bar;
    If there's no opening brace after the header, it's brace-less.
    """
    header = find_class_header(masked, class_name)
    if not header:
        return False
    start, end = header
    # Check if the character before end is ';' (brace-less) or '{' (braced)
    if end > 0 and masked[end - 1] == ";":
        return True
    return False


# --------------------------------------------------------------------------- #
# Stage D — Top-Level Declaration Scanner
# --------------------------------------------------------------------------- #


class NestingTracker:
    """Track nesting for (), {}, [], <>, and quoted strings.

    Provides methods to check if we are at depth 0 and to enter/exit
    delimiters.
    """

    def __init__(self):
        self.par = 0  # parentheses
        self.br = 0   # braces {}
        self.sq = 0   # square brackets []
        self.ang = 0  # angle brackets <>
        self.in_string = False
        self.string_quote = None  # which quote char opened the string

    def enter(self, ch: str):
        """Call when encountering an opening delimiter."""
        if ch == "(":
            self.par += 1
        elif ch == ")":
            self.par = max(0, self.par - 1)
        elif ch == "{":
            self.br += 1
        elif ch == "}":
            self.br = max(0, self.br - 1)
        elif ch == "[":
            self.sq += 1
        elif ch == "]":
            self.sq = max(0, self.sq - 1)
        elif ch == "<":
            self.ang += 1
        elif ch == ">":
            self.ang = max(0, self.ang - 1)
        elif ch == '"' or ch == "'":
            self.in_string = not self.in_string
            self.string_quote = ch if self.in_string else None

    def exit(self, ch: str):
        """Call when encountering a closing delimiter (symmetric to enter)."""
        self.enter(ch)  # enter handles both opening and closing

    def depth0(self) -> bool:
        """Return True if all nesting counters are 0 and we're not in a string."""
        return (self.par == 0 and self.br == 0 and self.sq == 0
                and self.ang == 0 and not self.in_string)

    def is_in_string(self) -> bool:
        return self.in_string


def scan_class_scope_vars(
    src: str,
    masked: str,
    class_name: str,
    start_after_header: int = 0,
) -> Tuple[List[Dict], int, int]:
    """Scan for class-level var statements between class header and defaultproperties.

    Returns:
        - List of raw statement dicts (start_offset, end_offset, raw_text)
        - hi: offset of the class-scope boundary (defaultproperties or EOF)
        - dp: offset of defaultproperties (or len(masked) if not found)

    The scanner walks the masked text from after the class header to the
    defaultproperties boundary. It tracks nesting and only emits 'var'
    statements that are at class scope (nesting depth 0).
    """
    # Find class header
    cls_header = find_class_header(masked, class_name)
    if not cls_header:
        # No class found; scan entire file up to defaultproperties
        dp = find_defaultproperties_offset(masked)
        lo = 0
    else:
        # Header ends at the semicolon or brace
        start, lo = cls_header
        dp = find_defaultproperties_offset(masked)
        if dp > lo:
            hi = dp
        else:
            hi = len(masked)
    # If cls_header found but header is brace-less, lo is after the ;
    # If braced class, we still scan but need different handling

    tracker = NestingTracker()
    statements = []
    i = lo
    statement_start = lo

    while i < hi:
        ch = masked[i]

        # Handle newline for line tracking (not strictly needed for offsets)
        if ch == "\n":
            # Just advance; nesting doesn't change
            i += 1
            continue

        # If we hit a semicolon at depth 0, we have a statement boundary
        if ch == ";" and tracker.depth0():
            # The statement spans from statement_start to i (inclusive)
            raw_text = src[statement_start:i + 1]
            masked_text = masked[statement_start:i + 1]
            # Check if this starts with 'var' at class scope
            # Use masked text for checking (comments are spaces)
            stripped = masked_text.lstrip()
            if re.match(r"^var\b", stripped, re.I):
                statements.append({
                    "start_offset": statement_start,
                    "end_offset": i + 1,
                    "raw_text": raw_text,
                    "masked_text": masked_text,
                })
            # Move past the semicolon
            statement_start = i + 1
            i += 1
            continue

        # Toggle string state if we see a quote outside comments
        # (comments are already handled by the masking stage, but
        # we still need to track strings in case masking was incomplete)
        if not tracker.in_string and ch == '"':
            tracker.in_string = True
            tracker.string_quote = '"'
        elif tracker.in_string and ch == '"':
            tracker.in_string = False
            tracker.string_quote = None

        # Enter/exit delimiters
        # We need to handle these even inside what might be strings,
        # but since we have the in_string flag, we only track delimiters
        # when not in a string
        if not tracker.in_string:
            if ch == "(":
                tracker.par += 1
            elif ch == ")":
                tracker.par = max(0, tracker.par - 1)
            elif ch == "{":
                tracker.br += 1
            elif ch == "}":
                # When exiting a top-level brace (function/struct/enum block),
                # reset statement_start to after the closing brace.
                # BUT: if the current statement is a var statement (which may
                # contain an inline enum body), do NOT reset statement_start.
                if tracker.br == 1:
                    # Check if the current statement starts with 'var'
                    cur_stripped = masked[statement_start:i + 1].lstrip()
                    if not re.match(r"^var\b", cur_stripped, re.I):
                        statement_start = i + 1
                tracker.br = max(0, tracker.br - 1)
            elif ch == "[":
                tracker.sq += 1
            elif ch == "]":
                tracker.sq = max(0, tracker.sq - 1)
            elif ch == "<":
                tracker.ang += 1
            elif ch == ">":
                tracker.ang = max(0, tracker.ang - 1)

        i += 1

    # Handle any unterminated statement at the end
    if statement_start < hi:
        remaining = src[statement_start:hi]
        masked_remaining = masked[statement_start:hi]
        stripped = masked_remaining.lstrip()
        if re.match(r"^var\b", stripped, re.I):
            statements.append({
                "start_offset": statement_start,
                "end_offset": hi,
                "raw_text": remaining,
                "masked_text": masked_remaining,
            })

    return statements, hi, dp


# --------------------------------------------------------------------------- #
# Stage E — Property Declaration Parsing
# --------------------------------------------------------------------------- #

IDENT = r"[A-Za-z_][A-Za-z0-9_]*"


def parse_var_statement(raw: str, masked_stmt: str) -> Dict[str, Any]:
    """Parse one `var` statement into a dict.

    Grammar handled:
        var [<editgroup>] [modifiers...] <type> <name>[, <name>...] [ [n] ] ;

    Where <type> may be:
        ident | ident<...> | ident.ident | class<...> | array<...>
        enum EName { ... }  (inline enum)

    Returns a dict with kind, edit_group, modifiers, raw_type, names,
    array_dims, status, reason, and raw_statement.
    """
    # Use masked_stmt for parsing (comments/strings are spaces)
    s = masked_stmt.strip()
    if not re.match(r"^var\b", s, re.I):
        return None

    res = {
        "kind": "var",
        "edit_group": "",
        "modifiers": [],
        "raw_type": "",
        "names": [],
        "array_dims": {},
        "status": "PARSED",
        "reason": "",
    }

    # Remove trailing semicolon if present
    body = s
    if body.endswith(";"):
        body = body[:-1]
    body = body.strip()

    # --- Strip leading 'var' keyword
    if body.lower().startswith("var"):
        body = body[3:].lstrip()

    # --- edit group: var(...) or var ()x
    # Check if body starts with '(' — this is the edit group syntax
    if body.startswith("("):
        # Find matching closing parenthesis
        depth = 0
        j = 0
        while j < len(body):
            if body[j] == "(":
                depth += 1
            elif body[j] == ")":
                depth -= 1
                if depth == 0:
                    break
            j += 1
        if depth != 0:
            res.update(
                status="UNPARSED",
                reason="unbalanced edit-group parentheses",
            )
            return res
        # Edit group content between the parentheses
        res["edit_group"] = body[1:j].strip()
        body = body[j + 1:].strip()

    # --- leading modifiers
    toks = body.split()
    while toks and toks[0].lower() in MODIFIERS:
        res["modifiers"].append(toks.pop(0).lower())
    body = " ".join(toks)
    if not body:
        res.update(
            status="UNPARSED",
            reason="no type/name after modifiers",
        )
        return res

    # --- type: consume ident[.<ident>] with optional <...> generic
    # Pattern: type may be ident, ident<generic>, ident.ident, ident.ident<generic>
    # Also handle inline enum: enum EName { ... }
    # We need to match the type token, keeping generic arguments distinct
    # Pattern matches: base type, optional generic <...>, then the rest
    # First check for inline enum
    if body.lower().startswith("enum"):
        # Inline enum: enum EName { ... } Name
        # Find the closing brace of the enum body
        enum_start = body.find("{")
        if enum_start == -1:
            res.update(
                status="UNPARSED",
                reason="inline enum missing opening brace",
            )
            return res
        # Find matching closing brace
        depth = 0
        j = enum_start
        while j < len(body):
            if body[j] == "{":
                depth += 1
            elif body[j] == "}":
                depth -= 1
                if depth == 0:
                    break
            j += 1
        if depth != 0:
            res.update(
                status="UNPARSED",
                reason="unbalanced inline enum braces",
            )
            return res
        # The type is everything up to and including the closing brace
        base_type = body[:j+1].strip()
        rest = body[j+1:].strip()
        res["raw_type"] = base_type
        res["normalized_type"] = re.sub(r"\s+", "", base_type)
    else:
        # Regular type: ident[.<ident>][<...>]
        # Handle optional whitespace before generic brackets: class <P2Weapon>
        type_pattern = r"^(" + IDENT + r"(?:\." + IDENT + r")*(?:\s*\<[^>]*\>)?)\s*(.*)$"
        m = re.match(type_pattern, body, re.S)
        if not m:
            res.update(
                status="UNPARSED",
                reason="cannot isolate type token: " + repr(body),
            )
            return res
        base_type = m.group(1)  # includes optional .ident and optional <...>
        rest = m.group(2)  # everything after the type
        res["raw_type"] = base_type
        # normalized_type removes whitespace but keeps generic args distinct
        res["normalized_type"] = re.sub(r"\s+", "", base_type)

    # --- declarators: name [ [n] ] (, name [ [n] ])*
    rest = rest.strip()
    if not rest:
        res.update(
            status="UNPARSED",
            reason="type with no declarator",
        )
        return res
    parts = [p.strip() for p in rest.split(",")]
    for p in parts:
        # Parse each declarator: identifier optionally followed by [dimensions]
        pm = re.match(r"^(" + IDENT + r")\s*(?:\[\s*([^\]]*?)\s*\])?$", p)
        if not pm:
            res.update(
                status="UNPARSED",
                reason=f"declarator not a simple identifier: {p!r}",
            )
            return res
        name = pm.group(1)
        dim = pm.group(2)
        res["names"].append(name)
        if dim is not None:
            # Store dimension as-stripped; keep it distinct
            res["array_dims"][name] = dim.strip()
    if not res["names"]:
        res.update(
            status="UNPARSED",
            reason="no declarators recovered",
        )
    return res


# Module-level modifier set (same as original pilot_var_parser)
MODIFIERS = {
    "private", "protected", "public", "const", "config", "globalconfig",
    "localized", "transient", "native", "noexport", "editconst", "editinline",
    "edfindable", "deprecated", "input", "export", "init", "travel",
    "duplicatetransient", "editinlinenew", "notforconsole", "repnotify",
}


def parse_statements_from_scanner(
    statements: List[Dict],
    src: str,
    masked: str,
) -> List[Dict]:
    """Parse each statement recovered by the scanner using Stage E grammar.

    For each statement dict from the scanner (which has raw_text, etc.),
    parse it with parse_var_statement and enrich the result.
    """
    results = []
    for stmt in statements:
        raw = stmt["raw_text"]
        masked_s = stmt.get("masked_text", raw)
        rec = parse_var_statement(raw, masked_s)
        if rec is None:
            # Should not happen if scanner correctly filtered for var statements
            rec = {
                "kind": "var",
                "edit_group": "",
                "modifiers": [],
                "raw_type": "",
                "names": [],
                "array_dims": {},
                "status": "UNPARSED",
                "reason": "parse_var_statement returned None",
                "raw_statement": raw,
            }
        results.append(rec)
    return results


# --------------------------------------------------------------------------- #
# Main Analysis Function
# --------------------------------------------------------------------------- #


def analyse_file(
    file_path: str,
    class_name: str,
) -> Dict[str, Any]:
    """Full analysis pipeline for a single UnrealScript file.

    Returns a dict with:
        - decode_result: DecodeResult from Stage A
        - masked: masked source text (Stage B)
        - class_found: bool
        - statements: list of parsed property dicts
        - dp_offset: offset of defaultproperties
        - hi: upper parse bound
        - status: summary status string
    """
    # Stage A — Decode source
    decode_result = decode_source(file_path)
    if decode_result.decode_status == DecodeStatus.DECODE_FAILED:
        return {
            "decode_result": decode_result,
            "masked": "",
            "class_found": False,
            "statements": [],
            "dp_offset": 0,
            "hi": 0,
            "status": "DECODE_FAILED",
            "error": "Source decoding failed",
        }

    src = decode_result.text
    encoding = decode_result.encoding

    # Stage B — Mask comments and strings
    masked, line_map = mask_comments_and_strings(src)

    # Stage C — Find class declaration and scope
    cls_header = find_class_header(masked, class_name)
    class_found = cls_header is not None

    if not class_found:
        # No class declaration found at all
        dp = find_defaultproperties_offset(masked)
        return {
            "decode_result": decode_result,
            "masked": masked,
            "class_found": False,
            "statements": [],
            "dp_offset": dp,
            "hi": dp,
            "status": "NO_CLASS_DECLARATION",
        }

    # Determine the upper parse boundary
    # For brace-less classes: scan from after the header ; to defaultproperties
    # For braced classes: handle explicitly

    if is_brace_less_class_header(masked, class_name):
        # Brace-less class: scan from after the header semicolon to defaultproperties
        # The header ends at cls_header[1] which is after the trailing ;
        lo = cls_header[1]
        dp = find_defaultproperties_offset(masked)
        hi = dp if dp > lo else len(masked)

        # Stage D — Scan for class-scope var statements
        statements_raw, scan_hi, scan_dp = scan_class_scope_vars(
            src, masked, class_name, start_after_header=lo
        )
        # Use the minimum of scan boundaries
        hi = min(scan_hi, dp) if dp > lo else scan_hi

        # Stage E — Parse each statement
        statements = parse_statements_from_scanner(statements_raw, src, masked)
    else:
        # Braced class or unexpected form
        # For now, scan up to defaultproperties but mark as needing special handling
        dp = find_defaultproperties_offset(masked)
        lo = cls_header[1]
        hi = dp if dp > lo else len(masked)

        # Stage D — Try scanning anyway
        statements_raw, scan_hi, scan_dp = scan_class_scope_vars(
            src, masked, class_name, start_after_header=lo
        )
        hi = min(scan_hi, dp) if dp > lo else scan_hi
        statements = parse_statements_from_scanner(statements_raw, src, masked)

    # Summary status
    parsed_count = sum(1 for s in statements if s["status"] == "PARSED")
    unparsed_count = sum(1 for s in statements if s["status"] == "UNPARSED")
    names_recovered = set()
    for s in statements:
        if s["status"] == "PARSED":
            names_recovered.update(s.get("names", []))

    status_parts = []
    if class_found:
        status_parts.append(f"class={class_name}")
    status_parts.append(f"parsed={parsed_count}")
    status_parts.append(f"unparsed={unparsed_count}")
    status_parts.append(f"names={len(names_recovered)}")

    return {
        "decode_result": decode_result,
        "masked": masked,
        "class_found": class_found,
        "statements": statements,
        "dp_offset": dp if "dp" in locals() else 0,
        "hi": hi if "hi" in locals() else 0,
        "status": "; ".join(status_parts),
        "encoding": encoding,
    }


# --------------------------------------------------------------------------- #
# Main CLI Entry Point
# --------------------------------------------------------------------------- #

def main():
    """CLI entry point: analyse one or more .uc files and output JSON results."""
    import json
    import os

    root = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

    # If args provided, analyse those files
    args = sys.argv[1:]
    if not args:
        print("Usage: python3 pilot_var_parser_v2.py <file1.uc> [file2.uc] ...")
        print("  or:  python3 pilot_var_parser_v2.py --manifest <manifest.csv>")
        sys.exit(0)

    all_results = []
    for file_rel in args:
        # Resolve relative to root if not absolute
        if not os.path.isabs(file_rel):
            file_path = os.path.join(root, file_rel)
        else:
            file_path = file_rel

        if not os.path.exists(file_path):
            print(f"File not found: {file_path}")
            continue

        # Get class name from filename (stem without .uc extension)
        class_name = os.path.splitext(os.path.basename(file_path))[0]

        result = analyse_file(file_path, class_name)
        all_results.append(result)

        # Print summary
        status = result["status"]
        print(f"\n=== {file_rel} ===")
        print(f"Status: {status}")
        print(f"Encoding: {result['encoding']}")
        if result["class_found"]:
            print(f"Class: {class_name}")
            for s in result["statements"]:
                if s["status"] == "PARSED":
                    names = ", ".join(s.get("names", []))
                    print(f"  PARSED: {names} :: {s['raw_statement'][:60]}")
                else:
                    reason = s.get("reason", "UNPARSED")
                    print(f"  {reason} :: {s['raw_statement'][:60]}")
        else:
            print("  No class declaration found")

    # Write aggregated results
    output_path = os.path.join(root, "analysis/phase2d/property_recovery/stage0d/parser_v2", "latest_results.json")
    with open(output_path, "w") as f:
        json.dump(all_results, f, indent=2)
    print(f"\nResults written to {output_path}")


if __name__ == "__main__":
    main()