#!/usr/bin/env python3
"""Phase 2C-1: Complete package indexing for the 49 remaining .u packages.

Read-only. Uses the validated UELib CLI v1.12.0.

Key discovery: obj list prints IMPORTS first (Imports Count lines),
then EXPORTS (Exports Count lines). The header line contains both counts.

The internal package name is the most common first segment among ALL export
(Class and Function) entries.

Produces:
  analysis/phase2c/package_manifest.json / .csv
  analysis/phase2c/class_manifest.json / .csv
  analysis/phase2c/function_manifest.json / .csv
  analysis/phase2c/package_dependencies.json
  analysis/phase2c/index_log.jsonl
  analysis/phase2c/index_errors.log
"""
import csv
import json
import os
import re
import subprocess
import sys
import time
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
CLI = "/home/wxm/uelib/CLI/bin/Release/net8.0/Eliot.UELib.CLI"
MANIFEST = os.path.join(ROOT, "analysis/phase2c/package_manifest.json")
OUT_DIR = os.path.join(ROOT, "analysis/phase2c")
LOG_FILE = os.path.join(OUT_DIR, "index_log.jsonl")
ERR_FILE = os.path.join(OUT_DIR, "index_errors.log")
TIMEOUT = 300

HDR = (
    "Package Version:", "Build:", "Branch:", "Package Flags:",
    "Names Count:", "GUID:", "Generations Count:", "Performing command:",
)

EXPORT_RE = re.compile(r"^([A-Za-z_][A-Za-z0-9_]*)'(.+)'$")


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
    with open(MANIFEST, encoding="utf-8") as f:
        packages = json.load(f)

    todo = [p for p in packages if p["phase2c_scope"] == "REMAINING_PHASE2C"]
    done_pkg = [p for p in packages if p["phase2c_scope"] == "ALREADY_RECOVERED_PHASE2B"]
    print(f"Packages: {len(packages)} total | {len(todo)} to index | "
          f"{len(done_pkg)} excluded (Phase 2B)")

    os.makedirs(OUT_DIR, exist_ok=True)
    log_f = open(LOG_FILE, "w", encoding="utf-8")
    err_f = open(ERR_FILE, "w", encoding="utf-8")

    all_classes = []
    all_functions = []
    dependencies = {}
    stats = {
        "packages_ok": 0, "packages_failed": 0,
        "total_exports": 0, "local_exports": 0,
        "total_classes": 0, "local_classes": 0,
        "total_funcs": 0, "local_funcs": 0,
        "state_scoped": 0, "unresolved_owner": 0,
        "unrecognized": 0, "time_total": 0.0,
    }

    for pi, pkg in enumerate(todo, 1):
        pid = pkg["package_id"]
        path = os.path.join(ROOT, pkg["source_file"])
        print(f"[{pi}/{len(todo)}] {pkg['game_region']}/{pkg['filename']} ...", end=" ", flush=True)

        rc, stdout, stderr, elapsed = run_cli(path, "obj list")
        stats["time_total"] += elapsed

        if rc != 0:
            stats["packages_failed"] += 1
            err_f.write(f"LIST_FAIL|{pid}|rc={rc}|stderr={stderr[:200]}\n")
            print(f"FAIL rc={rc}")
            log_f.write(json.dumps({"package_id": pid, "command": "obj list",
                                    "exit_code": rc, "status": "FAIL",
                                    "elapsed_seconds": round(elapsed, 3)}) + "\n")
            continue

        # ---- parse header: Exports Count and Imports Count ----------------
        exp_count = imp_count = None
        for line in stdout.splitlines():
            m = re.search(r"Exports Count:(\d+)[^G]*Imports Count:(\d+)", line)
            if m:
                exp_count = int(m.group(1))
                imp_count = int(m.group(2))
                break
        if exp_count is None or imp_count is None:
            stats["packages_failed"] += 1
            err_f.write(f"NO_HEADER|{pid}|could not parse header\n")
            print("NO_HEADER")
            log_f.write(json.dumps({"package_id": pid, "command": "obj list",
                                    "exit_code": rc, "status": "FAIL",
                                    "elapsed_seconds": round(elapsed, 3)}) + "\n")
            continue

        # All output lines (strip headers)
        raw_lines = []
        for line in stdout.splitlines():
            s = line.strip()
            if not s:
                continue
            if any(s.startswith(h) for h in HDR):
                continue
            raw_lines.append(s)

        # First imp_count lines are imports, rest are exports
        import_lines = raw_lines[:imp_count]
        export_lines = raw_lines[imp_count:]

        # Parse export entries into (type, ref) using EXPORT_RE
        export_items = []
        for line in export_lines:
            m = EXPORT_RE.match(line)
            if m:
                export_items.append((m.group(1), m.group(2)))
            else:
                export_items.append(("UNRECOGNIZED", line))

        # ---- determine internal package name from export prefixes ----------
        pkg_names = Counter()
        for typ, ref in export_items:
            if typ in ("Class", "Function"):
                prefix = ref.split(".", 1)[0]
                pkg_names[prefix] += 1
        internal = pkg_names.most_common(1)[0][0] if pkg_names else None
        pkg["internal_package_name"] = internal
        pkg["internal_package_name_status"] = "RESOLVED_FROM_EXPORT_PREFIXES"

        # ---- LOCAL classes: rooted in internal package --------------------
        local_class_entries = []
        for typ, ref in export_items:
            if typ != "Class":
                continue
            prefix = ref.split(".", 1)[0]
            if prefix != internal:
                continue  # import from another package
            cls_name = ref.split(".")[-1]
            local_class_entries.append({
                "package_id": pid,
                "package_internal_name": internal,
                "class": cls_name,
                "class_full_path": ref + "'",        # trailing ' for Phase 2B consistency
                "class_package": prefix,
                "parent_class": None,
                "parent_class_status": "NOT_DECOMPILED",
                "object_type": "Class",
            })

        # ---- LOCAL functions: rooted in internal package ------------------
        local_func_entries = []
        for typ, ref in export_items:
            if typ != "Function":
                continue
            # Only keep if rooted in this package's internal name
            prefix = ref.split(".", 1)[0]
            if prefix != internal:
                continue  # import function, skip
            parts = ref.split(".")
            if len(parts) < 3:
                stats["unrecognized"] += 1
                err_f.write(f"SHORT_FUNCTION_PATH|{pid}|{ref}\n")
                continue
            fn = parts[-1]
            # Longest matching exported-class prefix as owner
            owner = None
            best = ""
            for cls_entry in local_class_entries:
                cp = cls_entry["class_full_path"].rstrip("'")
                if ref.startswith(cp + ".") and len(cp) > len(best):
                    best = cp
                    owner = cp
            if owner:
                is_state = len(parts) > 3  # Class.Function.State.Function
                state = ".".join(parts[2:-1]) if is_state else ""
                full_path = ref + "'"
                func_name = fn + "'"
                is_state_scoped = bool(state) if is_state else False
                if is_state_scoped:
                    stats["state_scoped"] += 1
                local_func_entries.append({
                    "package_id": pid,
                    "package_internal_name": internal,
                    "class": best.split(".")[-1],
                    "class_full_path": best + "'",
                    "function": func_name,
                    "full_path": full_path,
                    "state_name": state,
                    "is_state_scoped": is_state_scoped,
                    "owner_status": "RESOLVED",
                    "object_index": None,
                    "function_raw": fn,
                })
                stats["total_funcs"] += 1
                stats["local_funcs"] += 1
            else:
                stats["unresolved_owner"] += 1
                err_f.write(f"UNRESOLVED_OWNER|{pid}|{ref}\n")

        # ---- dependencies: imported packages from import lines ----------
        # All import lines' prefixes are external packages this package depends on
        imported_pkgs = set()
        for line in import_lines:
            m = EXPORT_RE.match(line)
            if m:
                imported_pkgs.add(m.group(2).split(".", 1)[0])
        imported_pkgs.discard(internal)

        dependencies[pid] = {
            "package_id": pid,
            "package_internal_name": internal,
            "export_count": exp_count,
            "local_export_count": len(export_lines),
            "class_count": len(local_class_entries),
            "function_count": len(local_func_entries),
            "state_scoped_function_count": sum(1 for f in local_func_entries if f["is_state_scoped"]),
            "imported_packages": sorted(imported_pkgs),
            "self_name": internal,
            "depends_on": [n for n in sorted(imported_pkgs) if n != internal],
        }

        # ---- accumulate ----------------------------------------------------
        stats["packages_ok"] += 1
        stats["total_exports"] += exp_count
        stats["local_exports"] += len(export_lines)
        stats["total_classes"] += len(local_class_entries)
        stats["local_classes"] += len(local_class_entries)
        all_classes.extend(local_class_entries)
        all_functions.extend(local_func_entries)

        print(f"OK {exp_count} exports ({len(export_lines)} local), "
              f"{len(local_class_entries)} classes, {len(local_func_entries)} funcs")

    log_f.close()
    err_f.close()

    # ---- de-duplicate classes & functions by full_path (with trailing ')') --
    seen_c = {}
    uniq_classes = []
    for c in all_classes:
        key = c["class_full_path"]
        if key not in seen_c:
            seen_c[key] = c
            uniq_classes.append(c)

    seen_f = {}
    uniq_funcs = []
    for f in all_functions:
        key = f["full_path"]
        if key not in seen_f:
            seen_f[key] = f
            uniq_funcs.append(f)

    # ---- write manifests --------------------------------------------------
    with open(os.path.join(OUT_DIR, "class_manifest.json"), "w", encoding="utf-8") as f:
        json.dump(uniq_classes, f, indent=2)
    with open(os.path.join(OUT_DIR, "class_manifest.csv"), "w", newline="", encoding="utf-8") as f:
        if uniq_classes:
            w = csv.DictWriter(f, fieldnames=list(uniq_classes[0].keys()))
            w.writeheader()
            w.writerows(uniq_classes)

    with open(os.path.join(OUT_DIR, "function_manifest.json"), "w", encoding="utf-8") as f:
        json.dump(uniq_funcs, f, indent=2)
    with open(os.path.join(OUT_DIR, "function_manifest.csv"), "w", newline="", encoding="utf-8") as f:
        if uniq_funcs:
            w = csv.DictWriter(f, fieldnames=list(uniq_funcs[0].keys()))
            w.writeheader()
            w.writerows(uniq_funcs)

    with open(os.path.join(OUT_DIR, "package_dependencies.json"), "w", encoding="utf-8") as f:
        json.dump(dependencies, f, indent=2)

    # persist updated package manifest with resolved internal names
    with open(MANIFEST, "w", encoding="utf-8") as f:
        json.dump(packages, f, indent=2)

    # ---- package manifest CSV -------------------------------------------
    with open(os.path.join(OUT_DIR, "package_manifest.csv"), "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=packages[0].keys())
        w.writeheader()
        w.writerows(packages)

    # ---- summary ---------------------------------------------------------
    print(f"\n=== Phase 2C-1 Index Summary ===")
    print(f"  packages indexed        : {stats['packages_ok']} (failed {stats['packages_failed']})")
    print(f"  class rows              : {len(uniq_classes)} (raw rows {len(all_classes)})")
    print(f"  function rows           : {len(uniq_funcs)} (raw rows {len(all_functions)})")
    print(f"  unique full paths       : {len({f['full_path'] for f in uniq_funcs})}")
    print(f"  duplicate full paths    : {len(all_functions) - len(uniq_funcs)}")
    print(f"  state-scoped functions  : {sum(1 for f in uniq_funcs if f['is_state_scoped'])}")
    print(f"  unresolved owners       : {stats['unresolved_owner']}")
    print(f"  unrecognized            : {stats['unrecognized']}")
    print(f"  total time              : {stats['time_total']:.1f}s")
    # per-package quick stats
    print(f"\n  Sample per-package stats:")
    for p in todo[:5]:
        fs = [f for f in uniq_funcs if f['package_id'] == p['package_id']]
        cs = [c for c in uniq_classes if c['package_id'] == p['package_id']]
        print(f"    {p['filename']}: {len(fs)} funcs, {len(cs)} classes, "
              f"{sum(1 for f in fs if f['is_state_scoped'])} state-scoped")

    return 0 if stats["packages_failed"] == 0 else 1


if __name__ == "__main__":
    sys.exit(main())