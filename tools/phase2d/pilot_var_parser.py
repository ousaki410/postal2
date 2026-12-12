#!/usr/bin/env python3
"""Stage 0C-1 pilot: conservative UnrealScript `var` declaration parser.

Design goals, in priority order:
  1. Never invent a property name.
  2. Never let comment text reach the declarator splitter.
  3. Never treat a function local, parameter, struct member or
     defaultproperties assignment as a class-scope property.
  4. If a statement cannot be delimited or parsed confidently, emit it as
     UNPARSED with the raw text rather than guessing.

This module is deliberately line-oriented for *statement boundaries* and
character-oriented for *lexical masking*. It does not use one broad regex.

Scope: reads files listed in 21_stage0c_pilot_manifest.csv only.
"""
import csv
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
OUT = os.path.join(ROOT, "analysis/phase2d/property_recovery")

MODIFIERS = {
    "private", "protected", "public", "const", "config", "globalconfig",
    "localized", "transient", "native", "noexport", "editconst", "editinline",
    "edfindable", "deprecated", "input", "export", "init", "travel",
    "duplicatetransient", "editinlinenew", "notforconsole", "repnotify",
}


# ---------------------------------------------------------------- lexical ----
def mask_comments(src):
    """Return (masked_text, line_map).

    `//` and `/* */` regions are replaced by spaces of identical length so that
    offsets and line numbers stay valid. String literals are preserved but
    their contents are masked too, so a comma inside a string can never be
    mistaken for a declarator separator.
    """
    out = list(src)
    i, n = 0, len(src)
    in_line = False
    in_block = False
    in_str = False
    while i < n:
        ch = src[i]
        nxt = src[i + 1] if i + 1 < n else ""
        if in_line:
            if ch == "\n":
                in_line = False
            else:
                out[i] = " "
            i += 1
            continue
        if in_block:
            if ch == "*" and nxt == "/":
                out[i] = out[i + 1] = " "
                in_block = False
                i += 2
                continue
            if ch != "\n":
                out[i] = " "
            i += 1
            continue
        if in_str:
            if ch == "\\":
                out[i] = " "
                if i + 1 < n:
                    out[i + 1] = " "
                i += 2
                continue
            if ch == '"':
                in_str = False
            else:
                out[i] = " "
            i += 1
            continue
        if ch == "/" and nxt == "/":
            out[i] = out[i + 1] = " "
            in_line = True
            i += 2
            continue
        if ch == "/" and nxt == "*":
            out[i] = out[i + 1] = " "
            in_block = True
            i += 2
            continue
        if ch == '"':
            in_str = True
        i += 1
    return "".join(out)


def find_defaultproperties(masked):
    m = re.search(r"\bdefaultproperties\b", masked)
    return m.start() if m else len(masked)


def find_class_body_end(masked, start):
    """End offset of the class body = matching brace of the class block, if any."""
    i = masked.find("{", start)
    if i < 0:
        return len(masked)
    depth = 0
    while i < len(masked):
        if masked[i] == "{":
            depth += 1
        elif masked[i] == "}":
            depth -= 1
            if depth == 0:
                return i
        i += 1
    return len(masked)


# -------------------------------------------------------------- statements ----
def split_statements(masked, lo, hi):
    """Split [lo,hi) into `;`-terminated statements.

    Tracks (), <>, [], {} nesting and double quotes. A statement that reaches
    `hi` without a `;` is returned flagged as unterminated.
    """
    stmts = []
    start = lo
    par = ang = sq = br = 0
    i = lo
    while i < hi:
        ch = masked[i]
        if ch == "(":
            par += 1
        elif ch == ")":
            par = max(0, par - 1)
        elif ch == "<":
            ang += 1
        elif ch == ">":
            ang = max(0, ang - 1)
        elif ch == "[":
            sq += 1
        elif ch == "]":
            sq = max(0, sq - 1)
        elif ch == "{":
            br += 1
        elif ch == "}":
            br = max(0, br - 1)
        elif ch == ";" and par == 0 and ang == 0 and sq == 0 and br == 0:
            stmts.append((start, i + 1, True))
            start = i + 1
        i += 1
    if start < hi and masked[start:hi].strip():
        stmts.append((start, hi, False))
    return stmts


IDENT = r"[A-Za-z_][A-Za-z0-9_]*"


def parse_var_statement(raw, masked_stmt):
    """Parse one `var` statement into a dict, or return an UNPARSED record.

    Grammar handled:
        var [<editgroup>] [modifiers...] <type> <name>[, <name>...] [ [n] ] ;
    where <type> may be:
        ident | ident<...> | ident.ident | class<...> | array<...>
    """
    s = masked_stmt.strip()
    if not re.match(r"^var\b", s, re.I):
        return None

    res = {"kind": "var", "edit_group": "", "modifiers": [], "raw_type": "",
           "names": [], "array_dims": {}, "status": "PARSED", "reason": ""}

    body = s[3:]                      # drop 'var'
    body = body.rstrip()
    if body.endswith(";"):
        body = body[:-1]
    body = body.strip()

    # --- edit group: var(...)  |  var ()x  |  var(Name)
    if body.startswith("("):
        depth, j = 0, 0
        while j < len(body):
            if body[j] == "(":
                depth += 1
            elif body[j] == ")":
                depth -= 1
                if depth == 0:
                    break
            j += 1
        if depth != 0:
            res.update(status="UNPARSED", reason="unbalanced edit-group parentheses")
            return res
        res["edit_group"] = body[1:j].strip()
        body = body[j + 1:].strip()

    # --- leading modifiers
    toks = body.split()
    while toks and toks[0].lower() in MODIFIERS:
        res["modifiers"].append(toks.pop(0).lower())
    body = " ".join(toks)
    if not body:
        res.update(status="UNPARSED", reason="no type/name after modifiers")
        return res

    # --- type: consume ident[.<ident>] with optional <...> generic
    m = re.match(r"^(" + IDENT + r"(?:\." + IDENT + r")?)\s*(<[^;]*?>)?\s*(.*)$", body, re.S)
    if not m:
        res.update(status="UNPARSED", reason="cannot isolate type token")
        return res
    base, generic, rest = m.group(1), m.group(2) or "", m.group(3)
    res["raw_type"] = base + generic
    res["array_dims"] = {}

    # --- declarators: name [ [n] ] (, name [ [n] ])*
    rest = rest.strip()
    if not rest:
        res.update(status="UNPARSED", reason="type with no declarator")
        return res
    parts = [p.strip() for p in rest.split(",")]
    for p in parts:
        pm = re.match(r"^(" + IDENT + r")\s*(?:\[\s*([^\]]*?)\s*\])?$", p)
        if not pm:
            res.update(status="UNPARSED",
                       reason=f"declarator not a simple identifier: {p!r}")
            return res
        name, dim = pm.group(1), pm.group(2)
        res["names"].append(name)
        if dim is not None:
            res["array_dims"][name] = dim
    if not res["names"]:
        res.update(status="UNPARSED", reason="no declarators recovered")
    return res


def normalize_type(raw_type):
    """Keep generic arguments distinct; collapse whitespace only."""
    return re.sub(r"\s+", "", raw_type)


# ------------------------------------------------------------------- main ----
def line_of(text, offset):
    return text.count("\n", 0, offset) + 1


def analyse_file(tree, rel_path, class_name):
    path = os.path.join(ROOT, "ref", "v1407-" + tree, rel_path)
    src = open(path, encoding="utf-8", errors="replace").read()
    masked = mask_comments(src)
    dp = find_defaultproperties(masked)

    cls_m = re.search(r"\bclass\s+" + re.escape(class_name) + r"\b", masked, re.I)
    body_start = dp
    if cls_m:
        body_start = find_class_body_end(masked, cls_m.end())
        if body_start > dp:
            body_start = dp
    hi = min(dp, body_start) if cls_m else dp

    stmts = []
    for lo, hh, terminated in split_statements(masked, 0, hi):
        # The span starts at the previous ';', so it may include leading
        # comment/blank text. Trim to the first real token for reporting.
        lead = lo
        while lead < hh and masked[lead].isspace():
            lead += 1
        raw = src[lead:hh]
        masked_s = masked[lead:hh]
        head = masked_s.strip()
        if not re.match(r"^var\b", head, re.I):
            continue
        rec = parse_var_statement(raw, masked_s)
        rec.update(source_tree=tree, relative_source_path=rel_path,
                   class_name=class_name,
                   start_line=line_of(src, lead),
                   end_line=line_of(src, hh - 1 if hh > lead else lead),
                   raw_statement=re.sub(r"\s+", " ", raw.strip()),
                   terminated=terminated)
        if not terminated:
            rec["status"] = "UNPARSED"
            rec["reason"] = (rec.get("reason") or "") + " [statement not ;-terminated]"
        stmts.append(rec)
    return stmts


def main():
    man = list(csv.DictReader(open(os.path.join(OUT, "21_stage0c_pilot_manifest.csv"))))
    all_stmts = []
    for r in man:
        for tree, key in (("stp", "stp_path"), ("kizoky", "kizoky_path")):
            rel = r[key].strip()
            if not rel:
                continue
            try:
                all_stmts.extend(analyse_file(tree, rel, r["class_name"]))
            except Exception as e:
                all_stmts.append({"source_tree": tree, "relative_source_path": rel,
                                  "class_name": r["class_name"], "status": "UNPARSED",
                                  "reason": f"file error: {e}", "names": [],
                                  "raw_statement": "", "start_line": 0, "end_line": 0})
    json.dump(all_stmts, open("/tmp/pilot_stmts.json", "w"), indent=1)
    print(f"statements: {len(all_stmts)}")
    from collections import Counter
    print("status:", dict(Counter(s["status"] for s in all_stmts)))
    for s in all_stmts:
        print(f"  {s['source_tree']:7} {s['class_name']:32} L{s['start_line']:<4} "
              f"{s['status']:9} {s.get('names')} :: {s['raw_statement'][:70]}")


if __name__ == "__main__":
    main()
