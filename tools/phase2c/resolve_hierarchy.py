#!/usr/bin/env python3
"""Phase 2C-1b: Resolve parent class for every indexed class.

For each class in analysis/phase2c/class_manifest.json, run
`obj decompile <Package.Class>` and parse the first declaration line:

    class Subsystem extends Object
    class Object
    class Class expands Object   (UT99 style, not expected here)

Writes back parent_class / parent_class_status / class_decl_line into the
class manifest and produces class_hierarchy.json + class_hierarchy.csv.

Read-only with respect to game files.
"""
import csv
import json
import os
import re
import subprocess
import sys
import time
from collections import defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
CLI = "/home/wxm/uelib/CLI/bin/Release/net8.0/Eliot.UELib.CLI"
OUT_DIR = os.path.join(ROOT, "analysis/phase2c")
CLASS_MANIFEST = os.path.join(OUT_DIR, "class_manifest.json")
PKG_MANIFEST = os.path.join(OUT_DIR, "package_manifest.json")
LOG_FILE = os.path.join(OUT_DIR, "hierarchy_log.jsonl")
ERR_FILE = os.path.join(OUT_DIR, "hierarchy_errors.log")
TIMEOUT = 120

HDR = (
    "Package Version:", "Build:", "Branch:", "Package Flags:",
    "Names Count:", "GUID:", "Generations Count:", "Performing command:",
)

DECL_RE = re.compile(r"^\s*class\s+([A-Za-z_][A-Za-z0-9_]*)\s*(?:extends|expands)\s+([A-Za-z_][A-Za-z0-9_]*)")


def run_cli(pkg_path, command, timeout=TIMEOUT):
    start = time.time()
    try:
        res = subprocess.run(
            [CLI, pkg_path, command],
            capture_output=True, text=True, timeout=timeout,
            stdin=subprocess.DEVNULL,
        )
        return res.returncode, res.stdout, res.stderr, time.time() - start
    except subprocess.TimeoutExpired:
        return 124, "", "TIMEOUT", time.time() - start


def main():
    with open(CLASS_MANIFEST, encoding="utf-8") as f:
        classes = json.load(f)
    with open(PKG_MANIFEST, encoding="utf-8") as f:
        pkgs = {p["package_id"]: p for p in json.load(f)}

    # group by package to avoid re-opening package repeatedly? CLI re-opens anyway.
    print(f"Resolving parent for {len(classes)} classes across "
          f"{len({c['package_id'] for c in classes})} packages")

    log_f = open(LOG_FILE, "w", encoding="utf-8")
    err_f = open(ERR_FILE, "w", encoding="utf-8")

    stats = defaultdict(int)
    stats["total"] = len(classes)

    for i, c in enumerate(classes, 1):
        pid = c["package_id"]
        pkg = pkgs.get(pid)
        if not pkg:
            stats["no_package"] += 1
            c["parent_class_status"] = "NO_PACKAGE_ENTRY"
            err_f.write(f"NO_PACKAGE|{pid}|{c['class']}\n")
            continue
        pkg_path = os.path.join(ROOT, pkg["source_file"])
        obj_path = c["class_full_path"].rstrip("'")

        if i % 100 == 0 or i == 1:
            print(f"  [{i}/{len(classes)}] {obj_path} ...", end=" ", flush=True)

        rc, stdout, stderr, elapsed = run_cli(pkg_path, f"obj decompile {obj_path}")
        stats["time_total"] += elapsed

        decl_line = None
        parent = None
        if rc == 0:
            for line in stdout.splitlines():
                s = line.strip()
                if not s or any(s.startswith(h) for h in HDR):
                    continue
                if s.startswith("class ") or s.startswith("class\t"):
                    decl_line = s
                    break

        if decl_line:
            m = DECL_RE.match(decl_line)
            if m:
                parent = m.group(2)
                c["parent_class"] = parent
                c["parent_class_status"] = "RESOLVED"
                stats["resolved"] += 1
            else:
                # "class Foo" with no extends -> root class
                c["parent_class"] = None
                c["parent_class_status"] = "ROOT_CLASS"
                stats["root"] += 1
            c["class_decl_line"] = decl_line
        else:
            c["parent_class_status"] = "DECOMPILE_NO_DECL"
            stats["no_decl"] += 1
            err_f.write(f"NO_DECL|{pid}|{obj_path}|rc={rc}|{stderr[:100]}\n")

        log_f.write(json.dumps({
            "package_id": pid, "object_path": obj_path,
            "exit_code": rc, "status": c["parent_class_status"],
            "parent_class": c.get("parent_class"),
            "elapsed_seconds": round(elapsed, 3),
        }) + "\n")

        if i % 100 == 0 or i == 1:
            print(f"{c['parent_class_status']} parent={c.get('parent_class')}")

    log_f.close()
    err_f.close()

    # ---- write updated class manifest -----------------------------------
    with open(CLASS_MANIFEST, "w", encoding="utf-8") as f:
        json.dump(classes, f, indent=2)
    with open(os.path.join(OUT_DIR, "class_manifest.csv"), "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(classes[0].keys()))
        w.writeheader()
        w.writerows(classes)

    # ---- hierarchy view -------------------------------------------------
    hierarchy = []
    for c in classes:
        hierarchy.append({
            "package_id": c["package_id"],
            "package_internal_name": c["package_internal_name"],
            "class": c["class"],
            "parent_class": c.get("parent_class"),
            "parent_class_status": c.get("parent_class_status"),
            "class_decl_line": c.get("class_decl_line"),
        })
    with open(os.path.join(OUT_DIR, "class_hierarchy.json"), "w", encoding="utf-8") as f:
        json.dump(hierarchy, f, indent=2)
    with open(os.path.join(OUT_DIR, "class_hierarchy.csv"), "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(hierarchy[0].keys()))
        w.writeheader()
        w.writerows(hierarchy)

    print(f"\n=== Phase 2C-1b Hierarchy Summary ===")
    print(f"  total classes     : {stats['total']}")
    print(f"  parent resolved   : {stats['resolved']}")
    print(f"  root classes      : {stats['root']}")
    print(f"  no declaration    : {stats['no_decl']}")
    print(f"  no package entry  : {stats['no_package']}")
    print(f"  time              : {stats['time_total']:.1f}s")

    # parent distribution
    pd = defaultdict(int)
    for c in classes:
        pd[c.get("parent_class") or "(root)"] += 1
    print(f"\n  Top parent classes:")
    for p, n in sorted(pd.items(), key=lambda kv: -kv[1])[:15]:
        print(f"    {p}: {n}")

    return 0


if __name__ == "__main__":
    sys.exit(main())