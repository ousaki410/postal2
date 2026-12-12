#!/usr/bin/env python3
"""Phase 2B-5 independent quality audit: scan actual files, verify collisions & state."""
import os, re, json, csv, hashlib
from collections import defaultdict

EXTRACTED = "decompiled_functions/Postal2Game"
CMD_RE = re.compile(r"Performing command: 'obj decompile (.+?)'")
HDR = ("Package Version:", "Build:", "Branch:", "Package Flags:",
       "Names Count:", "GUID:", "Generations Count:", "Performing command:")

def strip_header(text):
    return "\n".join(l for l in text.splitlines() if not l.startswith(HDR))

DECL_RE = re.compile(
    r"^\s*(?:(?:simulated|final|static|native|singular|exec|private|protected|latent|iterator|const)\s+)*"
    r"(function|event|delegate|operator|preoperator|postoperator)\s+"
    r"(?:[A-Za-z_][A-Za-z0-9_<>]*\s+)*"   # optional return type
    r"([A-Za-z_][A-Za-z0-9_]*)\s*\(", re.M)

def find_decl(content):
    for m in DECL_RE.finditer(content):
        line_start = content.rfind("\n", 0, m.start()) + 1
        line_end = content.find("\n", m.end())
        line = content[line_start:line_end if line_end != -1 else len(content)].strip()
        mods = re.findall(r"[A-Za-z_]+", line)
        return line, mods
    return None, []

def classify(mods, has_body):
    if not has_body:
        return "declaration_only"
    if "native" in mods:
        return "native"
    if "event" in mods:
        return "event_body"
    if "delegate" in mods:
        return "delegate"
    if "operator" in mods or "preoperator" in mods or "postoperator" in mods:
        return "operator"
    return "script_function"

CTRL_PATTERNS = [
    ("if", re.compile(r"^if\s*\(")),
    ("else", re.compile(r"^else\b")),
    ("for", re.compile(r"^for\s*\(")),
    ("foreach", re.compile(r"^foreach\b")),
    ("while", re.compile(r"^while\s*\(")),
    ("do", re.compile(r"^do\b")),
    ("switch", re.compile(r"^switch\s*\(")),
    ("case", re.compile(r"^case\b")),
    ("default", re.compile(r"^default\s*:")),
    ("goto", re.compile(r"^goto\b")),
    ("return", re.compile(r"^return\b")),
    ("break", re.compile(r"^break\b")),
    ("continue", re.compile(r"^continue\b")),
    ("calls", re.compile(r"^[A-Za-z_][A-Za-z0-9_\.]*\s*\(")),
]

def count_ctrl(content):
    c = defaultdict(int)
    for line in content.splitlines():
        s = line.strip()
        if not s or s.startswith("//"): continue
        for name, pat in CTRL_PATTERNS:
            if pat.match(s):
                if name == "calls" and re.match(r"^(if|for|while|switch|return|else)\b", s):
                    continue
                c[name] += 1
                break
    return c

def main():
    rows = []
    # Track full_path -> list of files (should be 1:1)
    path_to_files = defaultdict(list)
    # Track collision: (class, funcname) -> list of (file, full_path)
    collision_map = defaultdict(list)
    class_stats = defaultdict(lambda: defaultdict(int))
    classifications = defaultdict(int)
    ctrl_totals = defaultdict(int)
    state_counts = defaultdict(int)
    total_bytes = 0
    header_paths = []

    for root, dirs, files in os.walk(EXTRACTED):
        for f in sorted(files):
            if not f.endswith(".uc"): continue
            fpath = os.path.join(root, f)
            rel = os.path.relpath(fpath, EXTRACTED)
            with open(fpath, "r", errors="replace") as fh:
                raw = fh.read()
            size = os.path.getsize(fpath)
            total_bytes += size
            m = CMD_RE.search(raw)
            full_path = m.group(1) if m else ""
            header_paths.append(full_path)
            path_to_files[full_path].append(rel)

            parts = full_path.split(".")
            # full_path like Postal2Game.Class[.State].Func
            cls = parts[1] if len(parts) > 1 else rel.split("/")[0]
            state = parts[2] if len(parts) > 3 else ""
            func = parts[-1] if parts else ""
            if state:
                state_counts[state] += 1

            collision_map[(cls, func)].append((rel, full_path))

            content = strip_header(raw)
            decl_line, mods = find_decl(content)
            has_body = "{" in content and "}" in content
            cls_type = classify(mods, has_body)
            ctrl = count_ctrl(content)
            for k, v in ctrl.items():
                ctrl_totals[k] += v
            classifications[cls_type] += 1
            class_stats[cls][cls_type] += 1

            rows.append({
                "file": rel,
                "full_path": full_path,
                "class": cls,
                "state": state,
                "function": func,
                "decl_line": decl_line or "",
                "modifiers": " ".join(x for x in ("native","event","delegate","operator","static","simulated","final","singular","exec","private","protected","latent","iterator","const") if x in mods),
                "has_body": has_body,
                "classification": cls_type,
                "content_bytes": len(content.encode("utf-8")),
                "if": ctrl["if"], "else": ctrl["else"], "for": ctrl["for"],
                "foreach": ctrl["foreach"], "while": ctrl["while"], "do": ctrl["do"],
                "switch": ctrl["switch"], "case": ctrl["case"], "default": ctrl["default"],
                "goto": ctrl["goto"], "return": ctrl["return"], "break": ctrl["break"],
                "continue": ctrl["continue"], "calls": ctrl["calls"],
            })

    # Write body_classification.csv
    cols = ["file","full_path","class","state","function","decl_line","modifiers",
            "has_body","classification","content_bytes",
            "if","else","for","foreach","while","do","switch","case","default",
            "goto","return","break","continue","calls"]
    with open("analysis/phase2b/body_classification.csv","w",newline="",encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=cols)
        w.writeheader()
        for r in rows:
            w.writerow(r)

    # unresolved_functions.csv
    unresolved = [r for r in rows if r["classification"] in ("parse_failure","declaration_only","native")]
    with open("analysis/phase2b/unresolved_functions.csv","w",newline="",encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["file","full_path","class","state","function","classification","decl_line"])
        for r in unresolved:
            w.writerow([r["file"], r["full_path"], r["class"], r["state"], r["function"], r["classification"], r["decl_line"]])

    # Integrity analysis
    dup_paths = {k: v for k, v in path_to_files.items() if len(v) > 1}
    collision_groups = {k: v for k, v in collision_map.items() if len(v) > 1}
    total_collision_entries = sum(len(v) for v in collision_groups.values())

    result = {
        "total_files": len(rows),
        "total_bytes": total_bytes,
        "unique_header_paths": len(path_to_files),
        "duplicate_header_paths": len(dup_paths),
        "duplicate_examples": list(dup_paths.items())[:5],
        "classifications": dict(classifications),
        "control_flow_totals": dict(ctrl_totals),
        "collision_groups": len(collision_groups),
        "collision_entries": total_collision_entries,
        "collision_examples": [(k[0], k[1], len(v)) for k, v in list(collision_groups.items())[:10]],
        "state_counts": dict(sorted(state_counts.items(), key=lambda x:-x[1])),
        "state_scoped_total": sum(state_counts.values()),
        "unresolved_count": len(unresolved),
        "classes_with_files": len(class_stats),
        "class_stats": {k: dict(v) for k, v in class_stats.items()},
    }
    with open("/tmp/audit_result.json","w") as f:
        json.dump(result, f, indent=1)

    print("="*64)
    print("INDEPENDENT QUALITY AUDIT")
    print("="*64)
    print("Total .uc files: %d" % len(rows))
    print("Total output bytes: %d (%.2f MB)" % (total_bytes, total_bytes/1024/1024))
    print("Unique header full_paths: %d" % len(path_to_files))
    print("Duplicate header paths: %d" % len(dup_paths))
    print("Classes with files: %d" % len(class_stats))
    print("\nClassifications:")
    for k,v in sorted(classifications.items(), key=lambda x:-x[1]):
        print("  %-18s %d" % (k, v))
    print("\nControl flow totals:")
    for k in ["if","else","for","foreach","while","do","switch","case","default","goto","return","break","continue","calls"]:
        print("  %-10s %d" % (k, ctrl_totals.get(k,0)))
    print("\nCollision groups (same class+func, multiple files): %d" % len(collision_groups))
    print("Collision entries involved: %d" % total_collision_entries)
    for ex in result["collision_examples"]:
        print("   %s.%s -> %d entries" % ex)
    print("\nState-scoped functions: %d" % sum(state_counts.values()))
    print("Distinct states: %d" % len(state_counts))
    print("Top states:")
    for s,c in list(result["state_counts"].items())[:15]:
        print("   %-32s %d" % (s, c))
    print("\nUnresolved (native/declaration_only/parse_failure): %d" % len(unresolved))

if __name__ == "__main__":
    main()
