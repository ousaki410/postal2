#!/usr/bin/env python3
"""Phase 2B-5: Accurate body classification by scanning actual extracted files."""
import os, re, json, csv
from collections import defaultdict

EXTRACTED = "decompiled_functions/Postal2Game"
CMD_RE = re.compile(r"Performing command: 'obj decompile (.+?)'")
HDR_PREFIXES = ("Package Version:", "Build:", "Branch:", "Package Flags:",
                "Names Count:", "GUID:", "Generations Count:", "Performing command:")

# Declaration keywords (UnrealScript function modifiers)
DECL_MODS = ("function", "event", "delegate", "operator", "preoperator", "postoperator")

def strip_header(text):
    lines = text.splitlines()
    return "\n".join(l for l in lines if not any(l.startswith(p) for p in HDR_PREFIXES))

def detect_decl(content):
    """Find the function/event declaration line and return (decl_line, modifiers)."""
    for line in content.splitlines():
        s = line.strip()
        if not s or s.startswith("//"):
            continue
        # Must contain '(' and end with ')' or ') ;'
        if "(" in s and ")" in s:
            toks = re.findall(r"[A-Za-z_][A-Za-z0-9_]*", s)
            for m in DECL_MODS:
                if m in toks:
                    return s, toks
    return None, []

def has_body(content):
    # A real body: declaration line followed by a '{' ... '}'
    return "{" in content and "}" in content

def count_control(content):
    """Count real control-flow constructs by statement lines."""
    c = defaultdict(int)
    for line in content.splitlines():
        s = line.strip()
        if s.startswith("//"): continue
        # Skip comment-only segments; look for leading keywords
        if re.match(r"^if\s*\(", s): c["if"] += 1
        elif re.match(r"^else\b", s): c["else"] += 1
        elif re.match(r"^for\s*\(", s): c["for"] += 1
        elif re.match(r"^foreach\b", s): c["foreach"] += 1
        elif re.match(r"^while\s*\(", s): c["while"] += 1
        elif re.match(r"^do\b", s): c["do"] += 1
        elif re.match(r"^switch\s*\(", s): c["switch"] += 1
        elif re.match(r"^case\b", s): c["case"] += 1
        elif re.match(r"^default\s*:", s): c["default"] += 1
        elif re.match(r"^goto\b", s): c["goto"] += 1
        elif re.match(r"^return\b", s): c["return"] += 1
        elif re.match(r"^break\b", s): c["break"] += 1
        elif re.match(r"^continue\b", s): c["continue"] += 1
        # function calls: identifier followed by '(' not a keyword
        elif re.match(r"^[A-Za-z_][A-Za-z0-9_\.]*\s*\(", s):
            if not re.match(r"^(if|for|while|switch|return|else)\b", s):
                c["calls"] += 1
    return c

def classify(decl_line, mods, body, content):
    if decl_line is None:
        return "parse_failure", "no function/event declaration line found"
    if "native" in mods:
        return "native", "declared native (engine-implemented)"
    if not body:
        return "declaration_only", "declaration without {} body"
    # body present
    if "event" in mods:
        return "event_body", "event with script body"
    if "delegate" in mods:
        return "delegate", "delegate signature"
    if "operator" in mods or "preoperator" in mods or "postoperator" in mods:
        return "operator", "operator function"
    return "script_function", "regular function with script body"

def main():
    rows = []
    ctrl_totals = defaultdict(int)
    class_stats = defaultdict(lambda: defaultdict(int))
    classifications = defaultdict(int)
    unresolved = []

    for root, dirs, files in os.walk(EXTRACTED):
        for f in sorted(files):
            if not f.endswith(".uc"): continue
            fpath = os.path.join(root, f)
            rel = os.path.relpath(fpath, EXTRACTED)
            cls_dir = rel.split("/")[0]
            with open(fpath, "r", errors="replace") as fh:
                raw = fh.read()
            m = CMD_RE.search(raw)
            full_path = m.group(1) if m else ""
            # parse class/state/function from full_path
            parts = full_path.split(".")
            cls = parts[1] if len(parts) > 1 else cls_dir
            state = parts[2] if len(parts) > 3 else ""
            func = parts[-1] if parts else ""
            content = strip_header(raw)
            decl_line, mods = detect_decl(content)
            body = has_body(content)
            cls_type, reason = classify(decl_line, mods, body, content)
            ctrl = count_control(content)
            for k, v in ctrl.items():
                ctrl_totals[k] += v
            classifications[cls_type] += 1
            class_stats[cls][cls_type] += 1
            rows.append({
                "file": rel, "full_path": full_path, "class": cls,
                "state": state, "function": func,
                "decl_line": decl_line or "",
                "modifiers": " ".join(m for m in ("native","event","delegate","operator","static","simulated","final","singular","exec","private","protected") if m in mods),
                "has_body": body,
                "classification": cls_type,
                "reason": reason,
                "content_bytes": len(content.encode("utf-8")),
                "if": ctrl["if"], "else": ctrl["else"], "for": ctrl["for"],
                "foreach": ctrl["foreach"], "while": ctrl["while"], "do": ctrl["do"],
                "switch": ctrl["switch"], "case": ctrl["case"], "default": ctrl["default"],
                "goto": ctrl["goto"], "return": ctrl["return"], "break": ctrl["break"],
                "continue": ctrl["continue"], "calls": ctrl["calls"],
            })
            if cls_type in ("parse_failure","declaration_only"):
                unresolved.append(rows[-1])

    # Write body_classification.csv
    cols = ["file","full_path","class","state","function","decl_line","modifiers",
            "has_body","classification","reason","content_bytes",
            "if","else","for","foreach","while","do","switch","case","default",
            "goto","return","break","continue","calls"]
    with open("analysis/phase2b/body_classification.csv","w",newline="",encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=cols)
        w.writeheader()
        for r in rows:
            w.writerow(r)

    # Write unresolved_functions.csv
    with open("analysis/phase2b/unresolved_functions.csv","w",newline="",encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["file","full_path","class","function","classification","reason"])
        for r in unresolved:
            w.writerow([r["file"], r["full_path"], r["class"], r["function"], r["classification"], r["reason"]])

    # Summary
    print("="*60)
    print("BODY CLASSIFICATION SUMMARY")
    print("="*60)
    print("Total files:", len(rows))
    print("\nClassifications:")
    for k, v in sorted(classifications.items(), key=lambda x: -x[1]):
        print("  %-20s %d" % (k, v))
    print("\nControl-flow totals (across all functions):")
    for k in ["if","else","for","foreach","while","do","switch","case","default","goto","return","break","continue","calls"]:
        print("  %-10s %d" % (k, ctrl_totals[k]))
    print("\nUnresolved (parse_failure/declaration_only):", len(unresolved))
    for r in unresolved[:30]:
        print("   %s | %s | %s" % (r["full_path"], r["classification"], r["reason"]))

    # Save summary json
    summary = {
        "total_files": len(rows),
        "classifications": dict(classifications),
        "control_flow_totals": dict(ctrl_totals),
        "unresolved_count": len(unresolved),
    }
    with open("/tmp/body_summary.json","w") as f:
        json.dump(summary, f, indent=1)
    print("\nWrote body_classification.csv, unresolved_functions.csv")

if __name__ == "__main__":
    main()
