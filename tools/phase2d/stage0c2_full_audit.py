#!/usr/bin/env python3
"""Stage 0C-2: full 183-target direct `var` declaration audit.

Reuses the Stage 0C-1 validated parser (pilot_var_parser) unchanged; only the
drive loop differs. Each source file is read exactly once per tree, driven by
a pre-built deterministic worklist -- no os.walk, no per-class file scans.
"""
import csv
import json
import os
import sys
from collections import Counter, defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pilot_var_parser as P

ROOT = P.ROOT
OUT = P.OUT
RES = os.path.join(OUT, "17_uncomparable_reference_resolution.csv")


def build_worklist():
    """Return (targets, per-tree sorted unique path -> [class_names])."""
    rows = list(csv.DictReader(open(RES)))
    stp = defaultdict(list)
    kiz = defaultdict(list)
    for r in rows:
        for p in json.loads(r["stp_candidate_paths"]):
            stp[p].append(r["class_name"])
        for p in json.loads(r["kizoky_candidate_paths"]):
            kiz[p].append(r["class_name"])
    return rows, dict(sorted(stp.items())), dict(sorted(kiz.items()))


def main():
    rows, stp_wl, kiz_wl = build_worklist()

    # --- read + parse every file exactly once per tree -------------------
    stmts = []          # statement records
    file_status = {}    # (tree, path) -> dict
    for tree, wl in (("stp", stp_wl), ("kizoky", kiz_wl)):
        for path in wl:                       # already sorted -> deterministic
            names = wl[path]
            assert len(names) == 1, f"{path} claimed by {names}"
            cname = names[0]
            try:
                recs = P.analyse_file(tree, path, cname)
                file_status[(tree, path)] = {
                    "read_ok": True, "error": "",
                    "statements": len(recs),
                    "names": sum(len(s["names"]) for s in recs),
                    "unparsed": sum(1 for s in recs if s["status"] != "PARSED"),
                }
                stmts.extend(recs)
            except Exception as e:                                  # noqa: BLE001
                file_status[(tree, path)] = {
                    "read_ok": False, "error": f"{type(e).__name__}: {e}",
                    "statements": 0, "names": 0, "unparsed": 0,
                }
                stmts.append({
                    "source_tree": tree, "relative_source_path": path,
                    "class_name": cname, "status": "UNPARSED",
                    "reason": f"SOURCE_READ_FAILED: {e}", "names": [],
                    "raw_statement": "", "start_line": 0, "end_line": 0,
                    "edit_group": "", "raw_type": "", "array_dims": {},
                    "modifiers": [], "terminated": False,
                })

    print(f"files read: {len(file_status)}  (stp {len(stp_wl)} / kiz {len(kiz_wl)})")
    print(f"statements: {len(stmts)}")
    print("status:", dict(Counter(s["status"] for s in stmts)))

    json.dump({"stmts": stmts,
               "file_status": {f"{t}|{p}": v for (t, p), v in file_status.items()}},
              open("/tmp/stage0c2_run.json", "w"), indent=1)

    by = defaultdict(lambda: {"statements": 0, "names": 0, "unparsed": 0})
    for (t, p), v in file_status.items():
        by[(t, v["statements"] and "" or "")] = v
    nfiles_with = sum(1 for s in stmts)
    classes_with = {s["class_name"] for s in stmts}
    print(f"classes with >=1 declaration: {len(classes_with)} -> {sorted(classes_with)}")
    print(f"total property names: {sum(len(s['names']) for s in stmts)}")


if __name__ == "__main__":
    main()
