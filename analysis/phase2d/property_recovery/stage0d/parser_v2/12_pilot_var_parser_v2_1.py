#!/usr/bin/env python3
"""
Parser V2.1: Independent UnrealScript `var` declaration parser with evidence integrity.

Staged architecture:
  Stage A — Correct source decoding (UTF-16LE/BE BOM, UTF-8 with/without BOM)
  Stage B — Comment and string masking (preserve offsets, newlines, and line mapping)
  Stage C — Class declaration and scope detection (brace-less & explicit braced check)
  Stage D — Top-level declaration scanner (outer nesting without angle-bracket trap)
  Stage E — Property declaration parsing (full UnrealScript var grammar with evidence preservation)
  Stage F — defaultproperties boundary (class-scope only)

V2.1 Improvements over V2:
  - Critical fix A: Robust project-root discovery via marker detection.
  - Critical fix B: Angle brackets `<`/`>` are NOT tracked in outer NestingTracker so relational
    operators in functions (`A < B`) cannot corrupt class-scope scanning. Generic type syntax
    is handled locally inside Stage E.
  - Critical fix C: Statement-level evidence preservation (`raw_statement`, `masked_statement`,
    `start_offset`, `end_offset`, `start_line`, `end_line`) attached to all records.
  - Explicit reporting of braced class declarations (`UNSUPPORTED_BRACED_CLASS`).
  - Handling of `class'...'` and `class<...>` type syntax.

Module location:
  analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py
"""

import os
import re
import sys
from dataclasses import dataclass
from enum import Enum
from typing import List, Optional, Tuple, Dict, Any

# --------------------------------------------------------------------------- #
# Project Root Discovery
# --------------------------------------------------------------------------- #


def get_project_root() -> str:
    """Find the project root directory by searching upward for key markers."""
    curr = os.path.abspath(os.path.dirname(__file__))
    while True:
        markers = [
            os.path.join(curr, "database", "postal2_reverse.sqlite3"),
            os.path.join(curr, "ref", "v1407-stp"),
            os.path.join(curr, "ref", "v1407-kizoky"),
        ]
        if any(os.path.exists(m) for m in markers):
            return curr
        parent = os.path.dirname(curr)
        if parent == curr:
            raise RuntimeError("Project root could not be discovered using markers.")
        curr = parent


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
    """Read raw bytes first, support all common UnrealScript source encodings."""
    with open(file_path, "rb") as f:
        raw_bytes = f.read()

    byte_length = len(raw_bytes)

    if len(raw_bytes) >= 3:
        if raw_bytes[:3] == b"\xef\xbb\xbf":
            text_bytes = raw_bytes[3:]
            try:
                text = text_bytes.decode("utf-8")
                return DecodeResult(
                    text=text,
                    encoding="utf-8",
                    bom_present=True,
                    byte_length=byte_length,
                    text_length=len(text),
                    decode_status=DecodeStatus.OK,
                )
            except UnicodeDecodeError:
                pass

    if len(raw_bytes) >= 2:
        if raw_bytes[:2] == b"\xff\xfe":
            text_bytes = raw_bytes[2:]
            try:
                text = text_bytes.decode("utf-16-le")
                return DecodeResult(
                    text=text,
                    encoding="utf-16-le",
                    bom_present=True,
                    byte_length=byte_length,
                    text_length=len(text),
                    decode_status=DecodeStatus.OK,
                )
            except UnicodeDecodeError:
                pass

        if raw_bytes[:2] == b"\xfe\xff":
            text_bytes = raw_bytes[2:]
            try:
                text = text_bytes.decode("utf-16-be")
                return DecodeResult(
                    text=text,
                    encoding="utf-16-be",
                    bom_present=True,
                    byte_length=byte_length,
                    text_length=len(text),
                    decode_status=DecodeStatus.OK,
                )
            except UnicodeDecodeError:
                pass

    try:
        text = raw_bytes.decode("utf-8")
        if "\x00" in text:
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

    Masks // comments, /* */ comments, and string contents while preserving
    character positions, line breaks, and building line_map[offset] -> 1-based line number.
    """
    n = len(src)
    out = []
    in_line = False
    in_block = False
    in_str = False
    str_quote = None
    char_idx = 0

    while char_idx < n:
        ch = src[char_idx]
        nxt = src[char_idx + 1] if char_idx + 1 < n else ""

        if in_line:
            if ch == "\n":
                out.append(ch)
                in_line = False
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
                out.append(" ")
                if char_idx + 1 < n:
                    out.append(" " if src[char_idx + 1] != "\n" else "\n")
                    char_idx += 2
                else:
                    char_idx += 1
                continue
            if ch == str_quote:
                in_str = False
                str_quote = None
                out.append(ch)
                char_idx += 1
                continue
            out.append(" " if ch != "\n" else "\n")
            char_idx += 1
            continue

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
            str_quote = '"'
            out.append(ch)
            char_idx += 1
            continue

        out.append(ch)
        char_idx += 1

    masked = "".join(out)

    line_map = []
    ln = 1
    for ch in src:
        line_map.append(ln)
        if ch == "\n":
            ln += 1

    return masked, line_map


# --------------------------------------------------------------------------- #
# Stage C — Class Declaration and Scope Detection
# --------------------------------------------------------------------------- #


def find_class_header(masked: str, class_name: str) -> Optional[Tuple[int, int]]:
    """Find the class declaration header and return (start, end) offsets."""
    m = re.search(r"\bclass\s+" + re.escape(class_name) + r"\b", masked, re.I)
    if not m:
        return None

    start = m.start()
    i = m.end()
    depth = 0

    while i < len(masked):
        ch = masked[i]
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth = max(0, depth - 1)
        elif ch == "{":
            if depth == 0:
                return (start, i + 1)
            depth += 1
        elif ch == "}":
            depth = max(0, depth - 1)
        elif ch == "[":
            depth += 1
        elif ch == "]":
            depth = max(0, depth - 1)
        elif ch == ";" and depth == 0:
            return (start, i + 1)

        i += 1

    return None


def is_brace_less_class_header(masked: str, class_name: str) -> Optional[bool]:
    """Check if header exists and is brace-less (ends with ;) or braced (ends with {).

    Returns True for brace-less, False for braced, None if no class header found.
    """
    header = find_class_header(masked, class_name)
    if not header:
        return None
    _, end = header
    if end > 0 and masked[end - 1] == ";":
        return True
    return False


def find_defaultproperties_offset(masked: str) -> int:
    """Find the offset of 'defaultproperties' at depth 0."""
    i = 0
    depth = 0

    while i < len(masked):
        ch = masked[i]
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

        if depth == 0 and masked[i:].startswith("defaultproperties"):
            if i == 0 or (not masked[i - 1].isalnum() and masked[i - 1] != "_"):
                return i

        i += 1

    return len(masked)


# --------------------------------------------------------------------------- #
# Stage D — Top-Level Declaration Scanner
# --------------------------------------------------------------------------- #


class NestingTrackerV21:
    """Track block nesting for (), {}, [] only.

    CRITICAL FIX B: Does NOT track angle brackets < > so that relational
    operators (A < B, A > B) inside functions do not corrupt scope depth.
    """

    def __init__(self):
        self.par = 0
        self.br = 0
        self.sq = 0

    def depth0(self) -> bool:
        return self.par == 0 and self.br == 0 and self.sq == 0


def scan_class_scope_vars(
    src: str,
    masked: str,
    class_name: str,
    line_map: List[int],
) -> Tuple[List[Dict[str, Any]], int, int, bool]:
    """Scan for class-level var statements between class header and defaultproperties.

    Returns (statements, hi, dp, is_brace_less).
    """
    cls_header = find_class_header(masked, class_name)
    if not cls_header:
        dp = find_defaultproperties_offset(masked)
        return [], dp, dp, True

    start, lo = cls_header
    is_brace_less = masked[lo - 1] == ";"
    dp = find_defaultproperties_offset(masked)
    hi = dp if dp > lo else len(masked)

    if not is_brace_less:
        return [], hi, dp, False

    tracker = NestingTrackerV21()
    statements = []
    i = lo
    statement_start = lo

    while i < hi:
        ch = masked[i]

        if ch == ";" and tracker.depth0():
            raw_text = src[statement_start : i + 1]
            masked_text = masked[statement_start : i + 1]
            stripped = masked_text.lstrip()
            if re.match(r"^var\b", stripped, re.I):
                s_line = line_map[statement_start] if statement_start < len(line_map) else 1
                e_line = line_map[i] if i < len(line_map) else s_line
                statements.append({
                    "start_offset": statement_start,
                    "end_offset": i + 1,
                    "start_line": s_line,
                    "end_line": e_line,
                    "raw_text": raw_text,
                    "masked_text": masked_text,
                })
            statement_start = i + 1
            i += 1
            continue

        if ch == "(":
            tracker.par += 1
        elif ch == ")":
            tracker.par = max(0, tracker.par - 1)
        elif ch == "{":
            tracker.br += 1
        elif ch == "}":
            if tracker.br == 1:
                cur_stripped = masked[statement_start : i + 1].lstrip()
                if not re.match(r"^var\b", cur_stripped, re.I):
                    statement_start = i + 1
            tracker.br = max(0, tracker.br - 1)
        elif ch == "[":
            tracker.sq += 1
        elif ch == "]":
            tracker.sq = max(0, tracker.sq - 1)

        i += 1

    if statement_start < hi:
        remaining = src[statement_start:hi]
        masked_remaining = masked[statement_start:hi]
        stripped = masked_remaining.lstrip()
        if re.match(r"^var\b", stripped, re.I):
            s_line = line_map[statement_start] if statement_start < len(line_map) else 1
            e_line = line_map[hi - 1] if hi - 1 < len(line_map) else s_line
            statements.append({
                "start_offset": statement_start,
                "end_offset": hi,
                "start_line": s_line,
                "end_line": e_line,
                "raw_text": remaining,
                "masked_text": masked_remaining,
            })

    return statements, hi, dp, True


# --------------------------------------------------------------------------- #
# Stage E — Property Declaration Parsing
# --------------------------------------------------------------------------- #

IDENT = r"[A-Za-z_][A-Za-z0-9_]*"
MODIFIERS = {
    "private", "protected", "public", "const", "config", "globalconfig",
    "localized", "transient", "native", "noexport", "editconst", "editinline",
    "edfindable", "deprecated", "input", "export", "init", "travel",
    "duplicatetransient", "editinlinenew", "notforconsole", "repnotify",
}


def parse_var_statement(raw: str, masked_stmt: str) -> Dict[str, Any]:
    """Parse one `var` statement into a dict preserving all evidence fields."""
    s = masked_stmt.strip()
    if not re.match(r"^var\b", s, re.I):
        return None

    res = {
        "kind": "var",
        "edit_group": "",
        "modifiers": [],
        "raw_type": "",
        "normalized_type": "",
        "names": [],
        "array_dims": {},
        "status": "PARSED",
        "reason": "",
        "raw_statement": raw,
        "masked_statement": masked_stmt,
    }

    body = s
    if body.endswith(";"):
        body = body[:-1]
    body = body.strip()

    if body.lower().startswith("var"):
        body = body[3:].lstrip()

    if body.startswith("("):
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
        res["edit_group"] = body[1:j].strip()
        body = body[j + 1 :].strip()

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

    if body.lower().startswith("enum"):
        enum_start = body.find("{")
        if enum_start == -1:
            res.update(
                status="UNPARSED",
                reason="inline enum missing opening brace",
            )
            return res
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
        base_type = body[: j + 1].strip()
        rest = body[j + 1 :].strip()
        res["raw_type"] = base_type
        res["normalized_type"] = re.sub(r"\s+", "", base_type)
    else:
        # Match class'Name', class<Name>, or standard types ident[.ident][<...>]
        class_quote_m = re.match(r"^(class\s*'\s*" + IDENT + r"\s*')\s*(.*)$", body, re.I | re.S)
        if class_quote_m:
            base_type = class_quote_m.group(1)
            rest = class_quote_m.group(2)
            res["raw_type"] = base_type
            res["normalized_type"] = re.sub(r"\s+", "", base_type)
        else:
            type_pattern = r"^(" + IDENT + r"(?:\." + IDENT + r")*(?:\s*\<[^>]*\>)?)\s*(.*)$"
            m = re.match(type_pattern, body, re.S)
            if not m:
                res.update(
                    status="UNPARSED",
                    reason="cannot isolate type token: " + repr(body),
                )
                return res
            base_type = m.group(1)
            rest = m.group(2)
            res["raw_type"] = base_type
            res["normalized_type"] = re.sub(r"\s+", "", base_type)

    rest = rest.strip()
    if not rest:
        res.update(
            status="UNPARSED",
            reason="type with no declarator",
        )
        return res

    parts = [p.strip() for p in rest.split(",")]
    for p in parts:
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
            res["array_dims"][name] = dim.strip()

    if not res["names"]:
        res.update(
            status="UNPARSED",
            reason="no declarators recovered",
        )

    return res


def parse_statements_from_scanner(statements: List[Dict[str, Any]]) -> List[Dict[str, Any]]:
    """Parse each statement recovered by scanner, preserving all evidence fields."""
    results = []
    for stmt in statements:
        raw = stmt["raw_text"]
        masked_s = stmt.get("masked_text", raw)
        rec = parse_var_statement(raw, masked_s)
        if rec is None:
            rec = {
                "kind": "var",
                "edit_group": "",
                "modifiers": [],
                "raw_type": "",
                "normalized_type": "",
                "names": [],
                "array_dims": {},
                "status": "UNPARSED",
                "reason": "parse_var_statement returned None",
                "raw_statement": raw,
                "masked_statement": masked_s,
            }
        rec["start_offset"] = stmt["start_offset"]
        rec["end_offset"] = stmt["end_offset"]
        rec["start_line"] = stmt["start_line"]
        rec["end_line"] = stmt["end_line"]
        results.append(rec)
    return results


# --------------------------------------------------------------------------- #
# Main Analysis Pipeline V2.1
# --------------------------------------------------------------------------- #


def analyse_file(file_path: str, class_name: str) -> Dict[str, Any]:
    """Full V2.1 analysis pipeline for a single UnrealScript source file."""
    decode_res = decode_source(file_path)
    if decode_res.decode_status == DecodeStatus.DECODE_FAILED:
        return {
            "decode_result": decode_res,
            "masked": "",
            "class_found": False,
            "statements": [],
            "dp_offset": 0,
            "hi": 0,
            "status": "DECODE_FAILED",
            "error": "Source decoding failed",
        }

    src = decode_res.text
    encoding = decode_res.encoding
    masked, line_map = mask_comments_and_strings(src)

    cls_header = find_class_header(masked, class_name)
    class_found = cls_header is not None

    if not class_found:
        dp = find_defaultproperties_offset(masked)
        return {
            "decode_result": decode_res,
            "masked": masked,
            "class_found": False,
            "statements": [],
            "dp_offset": dp,
            "hi": dp,
            "status": "NO_CLASS_DECLARATION",
            "encoding": encoding,
        }

    statements_raw, hi, dp, is_brace_less = scan_class_scope_vars(
        src, masked, class_name, line_map
    )

    if not is_brace_less:
        return {
            "decode_result": decode_res,
            "masked": masked,
            "class_found": True,
            "statements": [],
            "dp_offset": dp,
            "hi": hi,
            "status": "UNSUPPORTED_BRACED_CLASS",
            "encoding": encoding,
        }

    statements = parse_statements_from_scanner(statements_raw)

    parsed_count = sum(1 for s in statements if s["status"] == "PARSED")
    unparsed_count = sum(1 for s in statements if s["status"] == "UNPARSED")
    names_recovered = set()
    for s in statements:
        if s["status"] == "PARSED":
            names_recovered.update(s.get("names", []))

    status_str = f"class={class_name}; parsed={parsed_count}; unparsed={unparsed_count}; names={len(names_recovered)}"

    return {
        "decode_result": decode_res,
        "masked": masked,
        "class_found": True,
        "statements": statements,
        "dp_offset": dp,
        "hi": hi,
        "status": status_str,
        "encoding": encoding,
    }


def main():
    """CLI entry point for V2.1 parser."""
    import json

    root = get_project_root()
    args = sys.argv[1:]
    if not args:
        print("Usage: python3 12_pilot_var_parser_v2_1.py <file1.uc> [file2.uc] ...")
        sys.exit(0)

    all_results = []
    for file_rel in args:
        file_path = file_rel if os.path.isabs(file_rel) else os.path.join(root, file_rel)
        if not os.path.exists(file_path):
            print(f"File not found: {file_path}")
            continue

        class_name = os.path.splitext(os.path.basename(file_path))[0]
        result = analyse_file(file_path, class_name)
        all_results.append(result)

        print(f"\n=== {file_rel} ===")
        print(f"Status: {result['status']}")
        print(f"Encoding: {result['encoding']}")
        if result["class_found"] and result["status"] != "UNSUPPORTED_BRACED_CLASS":
            for s in result["statements"]:
                names = ", ".join(s.get("names", []))
                raw_preview = s.get("raw_statement", "").replace("\n", " ")[:50]
                print(f"  L{s['start_line']}-L{s['end_line']} [{s['status']}]: {names} :: {raw_preview}")

    out_path = os.path.join(root, "analysis/phase2d/property_recovery/stage0d/parser_v2", "latest_results_v2_1.json")
    with open(out_path, "w") as f:
        # Custom serializer for DecodeResult/DecodeStatus
        json.dump(all_results, f, default=lambda o: o.value if isinstance(o, Enum) else o.__dict__, indent=2)
    print(f"\nResults written to {out_path}")


if __name__ == "__main__":
    main()
