#!/usr/bin/env python3
"""Phase 2C-2/2C-3: Extract UnrealScript functions from the 49 remaining .u packages.

Adapted from Phase 2B's extract_postal2game.py but iterates over all packages
listed in analysis/phase2c/function_manifest.json.

Usage: python3 tools/phase2c/extract_functions.py
"""
import json
import os
import re
import subprocess
import sys
import time
from collections import defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
CLI = "/home/wxm/uelib/CLI/bin/Release/net8.0/Eliot.UELib.CLI"
MANIFEST = os.path.join(ROOT, "analysis/phase2c/function_manifest.json")
PKG_ROOT = os.path.join(ROOT, "game/POSTAL 2")
LOG_FILE = os.path.join(ROOT, "analysis/phase2c/extraction_log.jsonl")
ERR_FILE = os.path.join(ROOT, "analysis/phase2c/extraction_errors.log")
TIMEOUT = 300

HDR = (
    "Package Version:", "Build:", "Branch:", "Package Flags:",
    "Names Count:", "GUID:", "Generations Count:", "Performing command:",
)

EXPORT_RE = re.compile(r"^([A-Za-z_][A-Za-z0-9_]*)'(.+)'$")


def classify_exit(rc):
    if rc == 0: return "OK"
    if rc in (134,): return "CRASH"
    if rc in (137,): return "SIGKILL"
    if rc in (139,): return "SIGSEGV"
    return f"EXIT{rc}"


def clean_fn(p):
    """Strip trailing apostrophe from Phase 2B manifest full_path values."""
    while p.endswith("'"): p = p[:-1]
    return p


def output_name(entry, class_func_count):
    """Return a stable unique filename preserving state scope from the full path."""
    parts = clean_fn(entry["full_path"]).split(".")
    # Package.Class.Function or Package.Class.State.Function
    scoped_parts = parts[2:]  # drop Package
    base = "__".join(scoped_parts)
    cnt = class_func_count[entry["class"]][entry["function"]]
    if cnt == 0:
        return base + ".uc"
    else:
        return base + f"_{cnt}.uc"


def analyze_output(stdout):
    lines = stdout.strip().splitlines()
    if not lines: return {"content_bytes": 0, "has_function_decl": False,
                           "has_function_body": False, "has_control_flow": False,
                           "has_bytecode_offsets": False, "only_placeholder": True}
    content = "\n".join(l for l in lines if not any(l.startswith(h) for h in HDR))
    r = {"content_bytes": len(content.encode("utf-8")) if content.strip() else 0,
         "has_function_decl": False, "has_function_body": False,
         "has_control_flow": False, "has_bytecode_offsets": False,
         "only_placeholder": True}
    if not content.strip(): return r
    # Detect function declaration: function, simulated function, exec function, event, native
    decl_kw = ("function ", "simulated function ", "exec function ", "event ", "native ")
    for l in content.splitlines():
        s = l.strip()
        if s.startswith(decl_kw):
            r["has_function_decl"] = True
            break
    # Detect function body: opening brace after declaration line
    r["has_function_body"] = r["has_function_decl"] and "{" in content
    # Detect control flow keywords
    cf_kw = ("if", "else", "for", "foreach", "switch", "goto", "return")
    r["has_control_flow"] = any(any(kw in l.lower() for kw in cf_kw) for l in content.splitlines())
    r["has_bytecode_offsets"] = any("// End:0x" in l for l in content.splitlines())
    has_ph = any(l.strip() == "function ();" for l in content.splitlines())
    r["only_placeholder"] = has_ph and not r["has_function_body"]
    return r


def main():
    with open(MANIFEST, encoding="utf-8") as f:
        manifest = json.load(f)

    # Optional pilot: restrict to given package ids and/or cap functions per package
    only_pkgs = None
    limit_per_pkg = None
    if len(sys.argv) > 1:
        only_pkgs = set(sys.argv[1].split(","))
    if len(sys.argv) > 2:
        limit_per_pkg = int(sys.argv[2])

    if only_pkgs:
        manifest = [e for e in manifest if e["package_id"] in only_pkgs]

    # Group entries by package_id
    by_pkg = defaultdict(list)
    for e in manifest:
        by_pkg[e["package_id"]].append(e)

    if limit_per_pkg:
        by_pkg = {k: v[:limit_per_pkg] for k, v in by_pkg.items()}

    total = sum(len(v) for v in by_pkg.values())
    print(f"Total functions to extract: {total} across {len(by_pkg)} packages")

    os.makedirs(ROOT, exist_ok=True)
    os.makedirs(os.path.dirname(LOG_FILE), exist_ok=True)
    os.makedirs(os.path.dirname(ERR_FILE), exist_ok=True)

    log_f = open(LOG_FILE, "w", encoding="utf-8")
    err_f = open(ERR_FILE, "w", encoding="utf-8")

    # cache package manifest lookups
    with open(os.path.join(ROOT, "analysis/phase2c/package_manifest.json"), encoding="utf-8") as f2:
        pmanifest = {p["package_id"]: p for p in json.load(f2)}

    stats = {"attempted": 0, "ok": 0, "crash": 0, "other_fail": 0, "timeout": 0,
             "success_nonempty": 0, "empty_output": 0, "full_body": 0, "control_flow": 0,
             "bytecode_offsets": 0, "placeholder": 0, "bytes_total": 0, "time_total": 0.0,
             "per_package": defaultdict(lambda: {"ok": 0, "crash": 0, "other_fail": 0}),
             "per_class": defaultdict(lambda: {"ok": 0, "crash": 0, "other_fail": 0})}

    for pkg_id in sorted(by_pkg.keys()):
        entries = by_pkg[pkg_id]
        # Find the source .u file for this package
        pkg_meta = pmanifest.get(pkg_id)
        if pkg_meta is None:
            print(f"WARNING: no manifest entry for package {pkg_id}")
            continue
        source_file = os.path.join(ROOT, pkg_meta["source_file"])
        if not os.path.exists(source_file):
            print(f"WARNING: source file not found: {source_file}")
            continue

        out_dir = os.path.join(ROOT, "decompiled_functions", pkg_id)
        os.makedirs(out_dir, exist_ok=True)

        print(f"\n=== Package {pkg_id} ({os.path.basename(source_file)}) "
              f"({len(entries)} functions) ===")

        class_func_count = defaultdict(lambda: defaultdict(int))

        for i, e in enumerate(entries):
            cls = e["class"]
            func_raw = e["function"]
            func_name = clean_fn(func_raw)
            full_clean = clean_fn(e["full_path"])

            # Generate unique output name preserving state scope
            oname = output_name(e, class_func_count)
            out_path = os.path.join(out_dir, cls, oname)
            class_func_count[cls][func_name] += 1

            # Ensure output directory exists
            os.makedirs(os.path.join(out_dir, cls), exist_ok=True)

            # Skip only the plain name file if it already exists and looks valid.
            # Suffixed names are always freshly extracted (no skip).
            file_ok = False
            if class_func_count[cls][func_name] == 1 and os.path.exists(out_path):
                try:
                    with open(out_path, "r", errors="replace") as fh:
                        first = fh.read(500)
                    if "Performing command:" in first and ("function " in first or "event " in first):
                        file_ok = True
                except Exception:
                    pass
            if file_ok:
                print(f"[SKIP EXIST] {cls}.{func_name}")
                stats["attempted"] += 1; stats["ok"] += 1
                stats["per_package"][pkg_id]["ok"] += 1
                stats["per_class"][cls]["ok"] += 1
                entry_rec = {"full_path": e["full_path"], "function_name": func_raw,
                             "state_scope": len(full_clean.split(".")) > 3,
                             "command": f"{CLI} {source_file} obj decompile {clean_fn(e['full_path'])}",
                             "status": "SKIP_EXIST", "stdout_bytes": 0, "stderr_bytes": 0,
                             "elapsed_seconds": 0,
                             "analysis": {"content_bytes": 0, "has_function_decl": True,
                                          "has_function_body": True, "has_control_flow": False,
                                          "has_bytecode_offsets": False, "only_placeholder": False}}
                json.dump(entry_rec, log_f, ensure_ascii=False); log_f.write("\n"); continue

            c = f"{CLI} {source_file} obj decompile {clean_fn(e['full_path'])}"
            print(f"[{stats['attempted']+1}/{total}] {cls}.{func_name} ...", end=" ", flush=True)

            start = time.time()
            try:
                result = subprocess.run([CLI, source_file,
                                         f"obj decompile {clean_fn(e['full_path'])}"],
                                        capture_output=True, text=True, timeout=TIMEOUT,
                                        stdin=subprocess.DEVNULL)
                elapsed = time.time() - start; rc = result.returncode
                stdout = result.stdout; stderr = result.stderr
            except subprocess.TimeoutExpired:
                elapsed = TIMEOUT; rc = 124; stdout = ""; stderr = "TIMEOUT"

            status = classify_exit(rc)
            sbytes = len(stdout) if stdout else 0
            esbytes = len(stderr) if stderr else 0

            analysis = analyze_output(stdout)

            entry_rec = {"full_path": e["full_path"], "function_name": func_raw,
                         "state_scope": len(full_clean.split(".")) > 3,
                         "command": c,
                         "exit_code": rc, "status": status,
                         "stdout_bytes": sbytes, "stderr_bytes": esbytes,
                         "elapsed_seconds": round(elapsed, 3), "analysis": analysis}
            json.dump(entry_rec, log_f, ensure_ascii=False); log_f.write("\n")

            stats["attempted"] += 1
            stats["bytes_total"] += sbytes
            stats["time_total"] += elapsed
            stats["per_package"][pkg_id]["ok" if status == "OK" else "crash" if status in ("CRASH","SIGKILL","SIGSEGV") else "other_fail"] += 1
            stats["per_class"][cls]["ok" if status == "OK" else "crash" if status in ("CRASH","SIGKILL","SIGSEGV") else "other_fail"] += 1

            if status == "OK":
                with open(out_path, "w", encoding="utf-8", errors="replace") as out_f:
                    out_f.write(stdout)
                if analysis["content_bytes"] > 0: stats["success_nonempty"] += 1
                else: stats["empty_output"] += 1
                if analysis["has_function_body"]: stats["full_body"] += 1
                if analysis["has_control_flow"]: stats["control_flow"] += 1
                if analysis["has_bytecode_offsets"]: stats["bytecode_offsets"] += 1
                if analysis["only_placeholder"]: stats["placeholder"] += 1
                stats["ok"] += 1
                print(f"OK ({elapsed:.2f}s, {sbytes}B)")
            elif status == "CRASH":
                stats["crash"] += 1
                err_f.write(f"CRASH|{e['full_path']}|{func_raw}|exit134\n")
                print(f"CRASH ({elapsed:.2f}s)")
            elif status == "SIGKILL":
                stats["other_fail"] += 1; err_f.write(f"SIGKILL|{e['full_path']}|{func_raw}|exit137\n"); print(f"SIGKILL ({elapsed:.2f}s)")
            elif status == "SIGSEGV":
                stats["other_fail"] += 1; err_f.write(f"SIGSEGV|{e['full_path']}|{func_raw}|exit139\n"); print(f"SIGSEGV ({elapsed:.2f}s)")
            else:
                stats["other_fail"] += 1
                err_f.write(f"EXIT{rc}|{e['full_path']}|{func_raw}|stderr={stderr[:80]}\n")
                print(f"EXIT{rc} ({elapsed:.2f}s)")

        # End of package
        pk = stats["per_package"][pkg_id]
        print(f"  -> {pkg_id}: ok={pk['ok']}, crash={pk['crash']}, other={pk['other_fail']}")

    log_f.close(); err_f.close()

    # Final summary
    print(f"\n=== Phase 2C Extraction Summary ===")
    print(f"  attempted: {stats['attempted']}")
    print(f"  ok: {stats['ok']}, crash: {stats['crash']}, other_fail: {stats['other_fail']}")
    print(f"  success_nonempty: {stats['success_nonempty']}, full_body: {stats['full_body']}")
    print(f"  control_flow: {stats['control_flow']}, bytecode_offsets: {stats['bytecode_offsets']}")
    print(f"  placeholder: {stats['placeholder']}")
    print(f"  total bytes: {stats['bytes_total']}")
    print(f"  total time: {stats['time_total']:.1f}s")
    # per-package breakdown
    print(f"\n  Per-package breakdown:")
    for pid in sorted(stats["per_package"].keys()):
        cv = stats["per_package"][pid]
        print(f"    {pid}: ok={cv['ok']}, crash={cv['crash']}, other={cv['other_fail']}")

    return 0 if stats["other_fail"] == 0 else 1


if __name__ == "__main__":
    sys.exit(main())