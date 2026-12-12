#!/usr/bin/env python3
"""Phase 2B-6: structural three-way comparison.
Extracts signature + locals + control-flow structure from v5100 decompiled output
and v1407 reference sources, then compares structurally (not by name alone)."""
import os, re, json, csv
from collections import defaultdict

EXTRACTED = "decompiled_functions/Postal2Game"
STP = "ref/v1407-stp/Postal2Game/Classes"
KIZ = "ref/v1407-kizoky/Postal2Game/Classes"

HDR = ("Package Version:", "Build:", "Branch:", "Package Flags:",
       "Names Count:", "GUID:", "Generations Count:", "Performing command:")
CMD_RE = re.compile(r"Performing command: 'obj decompile (.+?)'")

CTRL = [
    ("if", r"^if\s*\("), ("else", r"^else\b"), ("for", r"^for\s*\("),
    ("foreach", r"^foreach\b"), ("while", r"^while\s*\("), ("do", r"^do\b"),
    ("switch", r"^switch\s*\("), ("case", r"^case\b"), ("goto", r"^goto\b"),
    ("return", r"^return\b"), ("break", r"^break\b"), ("continue", r"^continue\b"),
]

def strip_comments(text):
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.DOTALL)
    text = re.sub(r"//[^\n]*", "", text)
    return text

def ctrl_counts(body):
    c = defaultdict(int)
    for line in body.splitlines():
        s = line.strip()
        if not s: continue
        for name, pat in CTRL:
            if re.match(pat, s):
                c[name] += 1
                break
    return c

DECL_RE = re.compile(
    r"(?P<mods>(?:(?:simulated|final|static|native|singular|exec|private|protected|latent|iterator|const)\s+)*)"
    r"(?P<kind>function|event|delegate|operator|preoperator|postoperator)\s+"
    r"(?:(?P<ret>[A-Za-z_][A-Za-z0-9_<>]*)\s+)?"
    r"(?P<name>[A-Za-z_][A-Za-z0-9_]*)\s*\(",
    re.I)

def parse_signature(text):
    """Return dict with name, ret, params, mods, body."""
    m = DECL_RE.search(text)
    if not m: return None
    # find param list closing paren
    start = m.end()
    depth = 1
    i = start
    while i < len(text) and depth > 0:
        if text[i] == "(": depth += 1
        elif text[i] == ")": depth -= 1
        i += 1
    params_raw = text[start:i-1].strip()
    # normalize params: split on commas at depth 0
    params = []
    depth = 0; cur = ""
    for ch in params_raw:
        if ch == "(": depth += 1
        elif ch == ")": depth -= 1
        if ch == "," and depth == 0:
            params.append(cur.strip()); cur = ""
        else:
            cur += ch
    if cur.strip(): params.append(cur.strip())
    norm_params = []
    for p in params:
        p = re.sub(r"\s+", " ", p).strip()
        norm_params.append(p)
    # body: from first { after decl to matching }
    j = text.find("{", i)
    body = ""
    if j != -1:
        d = 0; k = j
        while k < len(text):
            if text[k] == "{": d += 1
            elif text[k] == "}":
                d -= 1
                if d == 0:
                    body = text[j:k+1]; break
            k += 1
    mods = m.group("mods").strip()
    return {
        "name": m.group("name"),
        "kind": m.group("kind").lower(),
        "ret": (m.group("ret") or "").strip(),
        "params": norm_params,
        "mods": mods,
        "body": body,
    }

def extract_locals(body):
    """Extract local variable declarations."""
    locs = []
    for line in body.splitlines():
        s = line.strip()
        m = re.match(r"^local\s+(?:[A-Za-z_][A-Za-z0-9_<>]*)\s+(.+);", s)
        if m:
            for part in m.group(1).split(","):
                part = part.strip()
                if part:
                    locs.append(part.split("[")[0].strip())
    return sorted(set(locs))

def v5100_functions():
    """Yield per-function records from decompiled output."""
    out = []
    for root, dirs, files in os.walk(EXTRACTED):
        for f in sorted(files):
            if not f.endswith(".uc"): continue
            p = os.path.join(root, f)
            raw = open(p, errors="replace").read()
            m = CMD_RE.search(raw)
            fp = m.group(1) if m else ""
            parts = fp.split(".")
            cls = parts[1] if len(parts) > 1 else ""
            state = parts[2] if len(parts) > 3 else ""
            content = "\n".join(l for l in raw.splitlines() if not l.startswith(HDR))
            sig = parse_signature(content)
            if not sig:
                out.append({"file": os.path.relpath(p, EXTRACTED), "full_path": fp,
                            "class": cls, "state": state, "func": parts[-1] if parts else "",
                            "sig": None, "ctrl": dict(ctrl_counts(content)), "locals": []})
                continue
            out.append({
                "file": os.path.relpath(p, EXTRACTED),
                "full_path": fp, "class": cls, "state": state,
                "func": sig["name"],
                "kind": sig["kind"], "ret": sig["ret"],
                "params": sig["params"], "mods": sig["mods"],
                "ctrl": dict(ctrl_counts(sig["body"])),
                "locals": extract_locals(sig["body"]),
            })
    return out

def ref_functions(directory):
    """Yield per-function records from a v1407 source tree."""
    out = []
    if not os.path.isdir(directory): return out
    for f in sorted(os.listdir(directory)):
        if not f.endswith(".uc"): continue
        cls = os.path.splitext(f)[0]
        raw = open(os.path.join(directory, f), errors="replace").read()
        text = strip_comments(raw)
        # Find all function declarations by scanning
        for m in DECL_RE.finditer(text):
            # Determine the function's extent: from decl start to matching closing brace
            start = m.start()
            j = text.find("{", m.end())
            if j == -1:
                # declaration without body (native/abstract)
                body = ""
                end = m.end()
            else:
                d = 0; k = j; end = len(text)
                while k < len(text):
                    if text[k] == "{": d += 1
                    elif text[k] == "}":
                        d -= 1
                        if d == 0:
                            end = k + 1; break
                    k += 1
                body = text[j:end]
            # Parse params
            ps = m.end(); depth = 1; i = ps
            while i < len(text) and depth > 0:
                if text[i] == "(": depth += 1
                elif text[i] == ")": depth -= 1
                i += 1
            params_raw = text[ps:i-1].strip()
            params = []
            depth = 0; cur = ""
            for ch in params_raw:
                if ch == "(": depth += 1
                elif ch == ")": depth -= 1
                if ch == "," and depth == 0:
                    params.append(re.sub(r"\s+", " ", cur.strip())); cur = ""
                else:
                    cur += ch
            if cur.strip(): params.append(re.sub(r"\s+", " ", cur.strip()))
            out.append({
                "class": cls,
                "func": m.group("name"),
                "kind": m.group("kind").lower(),
                "ret": (m.group("ret") or "").strip(),
                "params": params,
                "mods": m.group("mods").strip(),
                "ctrl": dict(ctrl_counts(body)),
                "locals": extract_locals(body),
                "has_body": bool(body),
            })
    return out

def main():
    print("Extracting v5100 decompiled functions...")
    v5 = v5100_functions()
    print("  %d records" % len(v5))
    print("Extracting v1407-stp functions...")
    stp = ref_functions(STP)
    print("  %d records" % len(stp))
    print("Extracting v1407-kizoky functions...")
    kiz = ref_functions(KIZ)
    print("  %d records" % len(kiz))

    # Index references by (class, func)
    stp_idx = defaultdict(list)
    for r in stp: stp_idx[(r["class"], r["func"])].append(r)
    kiz_idx = defaultdict(list)
    for r in kiz: kiz_idx[(r["class"], r["func"])].append(r)

    rows = []
    for rec in v5:
        cls = rec["class"]; fn = rec["func"]
        s_list = stp_idx.get((cls, fn), [])
        k_list = kiz_idx.get((cls, fn), [])

        # Signature comparison helpers
        def sig_tuple(r):
            return (r["kind"], r["ret"], tuple(r["params"]))

        v5sig = sig_tuple(rec) if "kind" in rec else None
        s_sig = sig_tuple(s_list[0]) if s_list else None
        k_sig = sig_tuple(k_list[0]) if k_list else None

        s_ctrl = s_list[0]["ctrl"] if s_list else None
        k_ctrl = k_list[0]["ctrl"] if k_list else None

        in_stp = bool(s_list)
        in_kiz = bool(k_list)

        # Classification logic
        if not in_stp and not in_kiz:
            classification = "V5100_ONLY"
            method = "no_name_match"
            evidence = ""
        elif in_stp and in_kiz:
            # name in all three; check signature
            sig_match = (v5sig == s_sig == k_sig) if v5sig else False
            # control-flow similarity: compare counts
            c5 = rec["ctrl"]
            def ctrl_equal(a, b):
                if a is None or b is None: return False
                keys = ["if","else","for","foreach","while","do","switch","case","goto"]
                return all(a.get(k,0) == b.get(k,0) for k in keys)
            cf_stp = ctrl_equal(c5, s_ctrl)
            cf_kiz = ctrl_equal(c5, k_ctrl)
            if sig_match and cf_stp and cf_kiz:
                classification = "VERIFIED_CONSERVED"
                method = "state_name + signature + control_flow"
                evidence = "sig=identical;cf=identical"
            elif sig_match:
                classification = "VERIFIED_CHANGED"
                method = "state_name + signature"
                evidence = "sig=identical;cf=differs"
            else:
                classification = "AMBIGUOUS"
                method = "state_name_only"
                evidence = "sig differs or unparsed"
        else:
            classification = "AMBIGUOUS"
            method = "state_name_in_one_ref"
            evidence = "in stp only" if in_stp else "in kiz only"

        rows.append({
            "class": cls,
            "state": rec.get("state",""),
            "function": fn,
            "file": rec["file"],
            "in_stp": in_stp,
            "in_kiz": in_kiz,
            "classification": classification,
            "match_method": method,
            "evidence": evidence,
        })

    # Also record STP_ONLY / KIZ_ONLY functions (in ref but not v5100)
    v5_keys = set((r["class"], r["func"]) for r in v5)
    for r in stp:
        if (r["class"], r["func"]) not in v5_keys and (r["class"], r["func"]) not in kiz_idx:
            rows.append({"class": r["class"], "state": "", "function": r["func"],
                         "file": "", "in_stp": True, "in_kiz": False,
                         "classification": "STP_ONLY", "match_method": "no_v5100_match",
                         "evidence": ""})
    for r in kiz:
        if (r["class"], r["func"]) not in v5_keys and (r["class"], r["func"]) not in stp_idx:
            rows.append({"class": r["class"], "state": "", "function": r["func"],
                         "file": "", "in_stp": False, "in_kiz": True,
                         "classification": "KIZOKY_ONLY", "match_method": "no_v5100_match",
                         "evidence": ""})

    cols = ["class","state","function","file","in_stp","in_kiz","classification","match_method","evidence"]
    with open("analysis/phase2b/function_comparison.csv","w",newline="",encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=cols)
        w.writeheader()
        for r in rows: w.writerow(r)

    counts = defaultdict(int)
    for r in rows: counts[r["classification"]] += 1

    print("\n=== STRUCTURAL COMPARISON RESULTS ===")
    for k in ["VERIFIED_CONSERVED","VERIFIED_CHANGED","V5100_ONLY","STP_ONLY","KIZOKY_ONLY","AMBIGUOUS","UNCOMPARABLE"]:
        print("  %-20s %d" % (k, counts.get(k,0)))
    print("  TOTAL rows: %d" % len(rows))

    # Save JSON summary + per-function
    meta = {
        "v5100_function_records": len(v5),
        "stp_function_records": len(stp),
        "kizoky_function_records": len(kiz),
        "classes_in_v5100": len(set(r["class"] for r in v5)),
        "classifications": {k: counts.get(k,0) for k in
            ["VERIFIED_CONSERVED","VERIFIED_CHANGED","V5100_ONLY","STP_ONLY","KIZOKY_ONLY","AMBIGUOUS","UNCOMPARABLE"]},
        "methodology": "state+name within class (priority 2), then signature compare, then control-flow compare",
    }
    with open("analysis/phase2b/function_comparison.json","w",encoding="utf-8") as f:
        json.dump({"metadata": meta, "per_function": rows}, f, indent=1)
    print("\nWrote function_comparison.csv / .json")

if __name__ == "__main__":
    main()
