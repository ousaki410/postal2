#!/usr/bin/env python3
"""
Stage 0D-2A Batch 01 — Declaration Completeness Audit.

Independently verify that Parser V2.1 discovered every class-level `var`
declaration in the 74 Batch 01 source files. This script uses an INDEPENDENT
scanner (not the parser's own statement inventory) to find all class-scope
`var` declarations and compare them against the V2.1 statement evidence.

Manual inspection selection (at least 10 files):
  1. Actor.uc (STP) — previously affected by truncation
  2. CashierController.uc (STP) — previously unaffected
  3. Actor.uc (Kizoky) — previously affected by truncation
  4. EasterBunnyController.uc (Kizoky) — previously affected by truncation
  5. PersonPawn.uc (Kizoky) — multiple names in one declaration
  6. AWPerson.uc (Kizoky) — multiple names in one declaration
  7. P2EVendingMachineTrigger.uc (Kizoky) — previously affected by truncation
  8. ShellMenuCW.uc (STP) — previously affected by truncation
  9. P2HUD.uc (Kizoky) — UTF-16BE file (outside Batch 01, for encoding check)
  10. Bot.uc (STP) — additional deterministic package sample

The independent scanner:
  - Reads raw bytes, detects encoding (UTF-8/UTF-16LE/UTF-16BE with BOM)
  - Masks comments and strings
  - Finds class declaration
  - Finds defaultproperties boundary
  - Scans class-scope region for `var` statements at brace depth 0
  - Records line ranges and raw text
"""

import json
import csv
import os
import re
import hashlib
from collections import defaultdict

BASE = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.abspath(os.path.join(BASE, "..", "..", "..", "..", ".."))
STMT_EVIDENCE_CSV = os.path.join(BASE, "21_batch01_74_statement_evidence.csv")
WORKLIST_CSV = os.path.join(BASE, "18_batch01_74_revalidation_worklist.csv")
V21_JSON = os.path.join(BASE, "batch01_v21_full_results.json")


def decode_file(file_path):
    """Read raw bytes and decode with BOM detection."""
    with open(file_path, "rb") as f:
        raw = f.read()

    if len(raw) >= 3 and raw[:3] == b"\xef\xbb\xbf":
        return raw[3:].decode("utf-8"), "utf-8-bom"
    if len(raw) >= 2 and raw[:2] == b"\xff\xfe":
        return raw[2:].decode("utf-16-le"), "utf-16-le"
    if len(raw) >= 2 and raw[:2] == b"\xfe\xff":
        return raw[2:].decode("utf-16-be"), "utf-16-be"
    return raw.decode("utf-8", errors="replace"), "utf-8"


def mask_comments_and_strings(text):
    """Mask comments and string literals, preserving newlines and length."""
    result = list(text)
    i = 0
    n = len(result)

    while i < n:
        # Line comment //
        if i + 1 < n and result[i] == '/' and result[i+1] == '/':
            while i < n and result[i] != '\n':
                result[i] = ' '
                i += 1
            continue

        # Block comment /* */
        if i + 1 < n and result[i] == '/' and result[i+1] == '*':
            result[i] = ' '
            result[i+1] = ' '
            i += 2
            while i < n:
                if i + 1 < n and result[i] == '*' and result[i+1] == '/':
                    result[i] = ' '
                    result[i+1] = ' '
                    i += 2
                    break
                if result[i] != '\n':
                    result[i] = ' '
                i += 1
            continue

        # String literal "..."
        if result[i] == '"':
            result[i] = ' '
            i += 1
            while i < n:
                if result[i] == '\\' and i + 1 < n:
                    if result[i+1] != '\n':
                        result[i+1] = ' '
                    result[i] = ' '
                    i += 2
                    continue
                if result[i] == '"':
                    result[i] = ' '
                    i += 1
                    break
                if result[i] != '\n':
                    result[i] = ' '
                i += 1
            continue

        # Single-quote string '...'
        if result[i] == "'":
            result[i] = ' '
            i += 1
            while i < n:
                if result[i] == "'":
                    result[i] = ' '
                    i += 1
                    break
                if result[i] != '\n':
                    result[i] = ' '
                i += 1
            continue

        i += 1

    return ''.join(result)


def find_class_decl(masked):
    """Find class declaration and return (start_offset, end_offset)."""
    # Match: class Name extends ... ;
    m = re.search(r'\bclass\s+(\w+)\b', masked)
    if not m:
        return None, None, None
    class_start = m.start()
    # Find the terminating semicolon
    semi = masked.find(';', m.end())
    if semi < 0:
        return None, None, None
    class_name = m.group(1)
    return class_start, semi + 1, class_name


def find_defaultproperties(masked, start):
    """Find the defaultproperties keyword."""
    m = re.search(r'\bdefaultproperties\b', masked[start:])
    if m:
        return start + m.start()
    return len(masked)


def independent_scan_var_declarations(file_path):
    """
    Independently scan a .uc file for class-scope var declarations.
    Returns list of dicts with: start_line, end_line, raw_statement, names, status
    """
    text, encoding = decode_file(file_path)
    masked = mask_comments_and_strings(text)

    class_start, class_end, class_name = find_class_decl(masked)
    if class_start is None:
        return [], encoding, None

    dp = find_defaultproperties(masked, class_end)

    # Scan from class_end to dp for var statements at brace depth 0
    region = masked[class_end:dp]

    # Track brace depth
    declarations = []
    i = 0
    n = len(region)
    depth = 0

    while i < n:
        c = region[i]
        if c == '{':
            depth += 1
            i += 1
            continue
        elif c == '}':
            depth -= 1
            i += 1
            continue

        if depth == 0:
            # Check for the three-character `var` keyword at this position.
            # It must be preceded by whitespace (or be at the region start),
            # and followed by whitespace or an edit-group opening parenthesis.
            if i + 3 <= n and region[i:i+3] == 'var' and (i == 0 or region[i-1] in ' \t\n\r'):
                if i + 3 < n and region[i+3] not in ' \t\n\r(':
                    i += 1
                    continue

                # Find the end of this statement (semicolon at depth 0)
                stmt_start = i
                j = i
                stmt_depth = 0
                found_semi = False
                while j < n:
                    cj = region[j]
                    if cj == '{':
                        stmt_depth += 1
                    elif cj == '}':
                        stmt_depth -= 1
                    elif cj == ';' and stmt_depth == 0:
                        found_semi = True
                        break
                    elif cj == '(' :
                        stmt_depth += 1
                    elif cj == ')':
                        stmt_depth -= 1
                    j += 1

                if found_semi:
                    stmt_end = j + 1
                    raw_stmt = text[class_end + stmt_start : class_end + stmt_end]

                    # Compute line numbers
                    prefix = text[:class_end + stmt_start]
                    start_line = prefix.count('\n') + 1
                    end_prefix = text[:class_end + stmt_end]
                    end_line = end_prefix.count('\n') + 1

                    # Extract names from the masked statement
                    masked_stmt = masked[class_end + stmt_start : class_end + stmt_end]
                    names = extract_names_from_stmt(masked_stmt)

                    declarations.append({
                        "start_line": start_line,
                        "end_line": end_line,
                        "raw_statement": raw_stmt.strip(),
                        "names": names,
                        "status": "FOUND"
                    })
                    i = stmt_end
                    continue

        i += 1

    return declarations, encoding, class_name


def extract_names_from_stmt(masked_stmt):
    """
    Extract property names from a masked var statement.
    The name(s) appear after the type, before the semicolon.
    Format: var [modifiers] [editgroup] Type Name1, Name2, ...;
    or: var [modifiers] [editgroup] Type Name[array_dim], ...;
    """
    # Remove leading 'var'
    stmt = masked_stmt.strip()
    if stmt.startswith('var'):
        stmt = stmt[3:].strip()

    # Remove modifiers
    modifiers = ['const', 'native', 'export', 'private', 'protected', 'public',
                 'config', 'globalconfig', 'localized', 'transient', 'nativereplication',
                 'replication', 'editoronly', 'notplaceable', 'noexport', 'parseconfig',
                 'edfindable', 'instance', 'iterator', 'jumif', 'latent', 'safereplace',
                 'travel', 'on behalf', 'deprecated', 'cache', 'dllimport', 'struct']
    # Also handle var() and var(name) edit groups
    stmt = re.sub(r'^\([^)]*\)', '', stmt).strip()

    for mod in modifiers:
        stmt = re.sub(r'^' + mod + r'\s+', '', stmt, flags=re.IGNORECASE).strip()

    # Now we have: Type Name1, Name2, ...;
    # Remove the type (everything up to the first identifier that's a name)
    # The type can be: class<X>, class'X', Name, Name.SubName, etc.
    # Strategy: find the last type token, then everything after is names

    # Remove trailing semicolon
    stmt = stmt.rstrip(';').strip()

    # Split by comma to get declarators
    # But we need to handle array syntax: Name[expr]
    # and inline enum: enum { ... } Name

    # Simple approach: the type is the first token(s), names follow
    # Type can contain < > ' . ( ) { }
    # Find where the type ends and names begin

    # Match type pattern: word, optionally followed by <...> or '...' or .word
    type_match = re.match(r'(\w+(?:\.\w+)*(?:\s*<[^>]*>)?(?:\s*\'[^\']*\')?)\s+', stmt)
    if not type_match:
        # Maybe it's an inline enum or struct
        # Try to skip past { } blocks
        brace_idx = stmt.find('{')
        if brace_idx >= 0:
            # Find matching }
            depth = 0
            for k in range(brace_idx, len(stmt)):
                if stmt[k] == '{':
                    depth += 1
                elif stmt[k] == '}':
                    depth -= 1
                    if depth == 0:
                        rest = stmt[k+1:].strip()
                        # rest should be Name; or Name, Name;
                        names = []
                        for part in rest.split(','):
                            part = part.strip().rstrip(';').strip()
                            name_match = re.match(r'(\w+)', part)
                            if name_match:
                                names.append(name_match.group(1))
                        return names
        return []

    rest = stmt[type_match.end():]

    names = []
    for part in rest.split(','):
        part = part.strip().rstrip(';').strip()
        # Remove array dimension: Name[expr] -> Name
        name_match = re.match(r'(\w+)', part)
        if name_match:
            names.append(name_match.group(1))

    return names


def load_stmt_evidence():
    """Load V2.1 statement evidence grouped by source_path."""
    evidence = defaultdict(list)
    with open(STMT_EVIDENCE_CSV, "r") as f:
        reader = csv.DictReader(f)
        for row in reader:
            evidence[row["source_path"]].append(row)
    return evidence


def load_worklist():
    rows = []
    with open(WORKLIST_CSV, "r") as f:
        reader = csv.DictReader(f)
        for row in reader:
            rows.append(row)
    return rows


def main():
    worklist = load_worklist()
    stmt_ev = load_stmt_evidence()

    # Selected files for manual inspection (at least 10)
    manual_selection = [
        # (source_tree, relative_path, reason)
        ("stp", "Engine/Classes/Actor.uc", "Previously affected by truncation"),
        ("stp", "AIPack/Classes/CashierController.uc", "Previously unaffected"),
        ("kizoky", "Engine/Classes/Actor.uc", "Previously affected by truncation"),
        ("kizoky", "Postal2Holidays/Classes/EasterBunnyController.uc", "Previously affected by truncation"),
        ("kizoky", "BasePeople/Classes/PersonPawn.uc", "Multiple names in one declaration"),
        ("kizoky", "BasePeople/Classes/AWPerson.uc", "Multiple names in one declaration"),
        ("kizoky", "Postal2Extras/Classes/P2EVendingMachineTrigger.uc", "Previously affected by truncation"),
        ("stp", "Shell/Classes/ShellMenuCW.uc", "Previously affected by truncation"),
        ("kizoky", "Postal2Game/Classes/P2HUD.uc", "UTF-16BE file (outside Batch 01)"),
        ("stp", "MultiBase/Classes/Bot.uc", "Additional deterministic package sample"),
        ("stp", "IpDrv/Classes/InternetLink.uc", "Previously affected by truncation"),
        ("kizoky", "Shell/Classes/ShellMenuCW.uc", "Previously affected by truncation (Kizoky copy)"),
    ]

    # Build source_path -> worklist mapping
    wl_map = {}
    for row in worklist:
        wl_map[row["source_path"]] = row

    results = []

    # First: scan ALL 74 files for completeness
    all_pass = True
    for row in worklist:
        source_path = row["source_path"]
        source_tree = row["source_tree"]
        class_name = row["class_name"]
        class_id = row["class_id"]

        full_path = os.path.join(PROJECT_ROOT, source_path)

        if not os.path.exists(full_path):
            results.append({
                "class_id": class_id,
                "class_name": class_name,
                "source_tree": source_tree,
                "source_path": source_path,
                "manual_inspection": "NO",
                "independent_var_count": -1,
                "v21_statement_count": int(row.get("checkpoint_statement_count", 0)),
                "match": "FILE_NOT_FOUND",
                "encoding": "",
                "notes": "Source file not found"
            })
            all_pass = False
            continue

        # Independent scan
        indep_decls, encoding, indep_class_name = independent_scan_var_declarations(full_path)

        # V2.1 statement count from evidence
        v21_stmts = stmt_ev.get(source_path, [])
        v21_count = len(v21_stmts)

        indep_count = len(indep_decls)

        # Compare counts
        if indep_count == v21_count:
            match = "MATCH"
        elif indep_count < v21_count:
            match = "V21_HAS_MORE"
        else:
            match = "INDEP_HAS_MORE"
            all_pass = False

        # Check if this is a manually inspected file
        is_manual = "NO"
        reason = ""
        for st, rp, rsn in manual_selection:
            if st == source_tree and rp in source_path:
                is_manual = "YES"
                reason = rsn
                break

        results.append({
            "class_id": class_id,
            "class_name": class_name,
            "source_tree": source_tree,
            "source_path": source_path,
            "manual_inspection": is_manual,
            "manual_reason": reason,
            "encoding": encoding,
            "independent_var_count": indep_count,
            "v21_statement_count": v21_count,
            "match": match,
            "notes": f"Class found: {indep_class_name}" if indep_class_name else "No class found"
        })

    # Write the audit CSV
    out_csv = os.path.join(BASE, "32_batch01_declaration_completeness_audit.csv")
    with open(out_csv, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow([
            "class_id", "class_name", "source_tree", "source_path",
            "manual_inspection", "manual_reason", "encoding",
            "independent_var_count", "v21_statement_count", "match", "notes"
        ])
        for r in results:
            writer.writerow([
                r["class_id"], r["class_name"], r["source_tree"], r["source_path"],
                r["manual_inspection"], r.get("manual_reason", ""), r["encoding"],
                r["independent_var_count"], r["v21_statement_count"], r["match"], r["notes"]
            ])
    print(f"Wrote: {out_csv}")

    # Summary
    total = len(results)
    matches = sum(1 for r in results if r["match"] == "MATCH")
    v21_more = sum(1 for r in results if r["match"] == "V21_HAS_MORE")
    indep_more = sum(1 for r in results if r["match"] == "INDEP_HAS_MORE")
    not_found = sum(1 for r in results if r["match"] == "FILE_NOT_FOUND")
    manual_count = sum(1 for r in results if r["manual_inspection"] == "YES")

    print(f"\nTotal files: {total}")
    print(f"Matches: {matches}")
    print(f"V21 has more: {v21_more}")
    print(f"Independent has more: {indep_more}")
    print(f"File not found: {not_found}")
    print(f"Manually inspected: {manual_count}")

    if indep_more > 0:
        print("\n=== MISMATCHES (independent found more) ===")
        for r in results:
            if r["match"] == "INDEP_HAS_MORE":
                print(f"  {r['source_tree']} {r['class_name']}: indep={r['independent_var_count']} v21={r['v21_statement_count']}")

    if v21_more > 0:
        print("\n=== V21 HAS MORE (informational) ===")
        for r in results:
            if r["match"] == "V21_HAS_MORE":
                print(f"  {r['source_tree']} {r['class_name']}: indep={r['independent_var_count']} v21={r['v21_statement_count']}")

    # Write detailed manual inspection results
    manual_csv = os.path.join(BASE, "32b_batch01_manual_inspection_details.csv")
    with open(manual_csv, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow([
            "class_id", "class_name", "source_tree", "source_path",
            "manual_reason", "encoding", "class_found",
            "independent_var_count", "v21_statement_count", "match",
            "independent_declarations"
        ])

        for row in worklist:
            source_path = row["source_path"]
            source_tree = row["source_tree"]
            class_name = row["class_name"]
            class_id = row["class_id"]

            is_manual = False
            reason = ""
            for st, rp, rsn in manual_selection:
                if st == source_tree and rp in source_path:
                    is_manual = True
                    reason = rsn
                    break

            if not is_manual:
                continue

            full_path = os.path.join(PROJECT_ROOT, source_path)
            if not os.path.exists(full_path):
                writer.writerow([class_id, class_name, source_tree, source_path, reason, "", "NO", -1, -1, "FILE_NOT_FOUND", ""])
                continue

            indep_decls, encoding, indep_class_name = independent_scan_var_declarations(full_path)
            v21_stmts = stmt_ev.get(source_path, [])
            v21_count = len(v21_stmts)
            indep_count = len(indep_decls)
            match = "MATCH" if indep_count == v21_count else ("V21_HAS_MORE" if indep_count < v21_count else "INDEP_HAS_MORE")

            # Format declarations
            decl_strs = []
            for d in indep_decls:
                names_str = ",".join(d["names"])
                decl_strs.append(f"L{d['start_line']}-{d['end_line']}:[{names_str}]")

            writer.writerow([
                class_id, class_name, source_tree, source_path,
                reason, encoding, "YES" if indep_class_name else "NO",
                indep_count, v21_count, match,
                " | ".join(decl_strs)
            ])
    print(f"Wrote: {manual_csv}")

    # Also check P2HUD.uc (UTF-16BE, outside Batch 01)
    p2hud_path = os.path.join(PROJECT_ROOT, "ref/v1407-kizoky/Postal2Game/Classes/P2HUD.uc")
    if os.path.exists(p2hud_path):
        indep_decls, encoding, indep_class_name = independent_scan_var_declarations(p2hud_path)
        print(f"\nP2HUD.uc (UTF-16BE, outside Batch 01): encoding={encoding} class={indep_class_name} vars={len(indep_decls)}")


if __name__ == "__main__":
    main()
