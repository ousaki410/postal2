#!/usr/bin/env python3
"""Phase 2B: Full Postal2Game Package Function Extraction"""
import json, subprocess, sys, os, time
from collections import defaultdict

CLI = "/home/wxm/uelib/CLI/bin/Release/net8.0/Eliot.UELib.CLI"
PKG = "game/POSTAL 2/System/Postal2Game.u"
MANIFEST = "analysis/phase2b/function_manifest.json"
OUT_ROOT = "decompiled_functions/Postal2Game"
LOG_FILE = "analysis/phase2b/extraction_log.jsonl"
ERR_FILE = "analysis/phase2b/extraction_errors.log"
TIMEOUT = 120


def classify_exit(rc):
    if rc == 0: return "OK"
    if rc == 134: return "CRASH"
    if rc == 137: return "SIGKILL"
    if rc == 139: return "SIGSEGV"
    return f"EXIT{rc}"


def clean_fn(p):
    while p.endswith("'"): p = p[:-1]
    return p


def output_name(entry):
    """Return a stable unique filename preserving state scope from the full path."""
    parts = clean_fn(entry["full_path"]).split(".")
    # Package.Class.Function or Package.Class.State.Function
    scoped_parts = parts[2:]
    return "__".join(scoped_parts) + ".uc"


def analyze_output(stdout):
    lines = stdout.strip().splitlines()
    hdrs = ("Package Version:", "Build:", "Branch:", "Package Flags:",
            "Names Count:", "GUID:", "Generations Count:", "Performing command:")
    content = "\n".join(l for l in lines if not any(l.startswith(h) for h in hdrs))
    r = {"content_bytes": 0, "has_function_decl": False, "has_function_body": False,
         "has_control_flow": False, "has_bytecode_offsets": False, "only_placeholder": True}
    if not content.strip(): return r
    r["content_bytes"] = len(content.encode("utf-8"))
    # Detect function declaration: function, simulated function, exec function, event, native
    decl_kw = ("function ", "simulated function ", "exec function ", "event ", "native ")
    r["has_function_decl"] = any(l.strip().startswith(decl) for l in content.splitlines() for decl in decl_kw)
    # Detect function body: opening brace after declaration line
    r["has_function_body"] = r["has_function_decl"] and "{" in content
    cf_kw = ("if", "else", "for", "foreach", "switch", "goto", "return")
    r["has_control_flow"] = any(any(kw in l.lower() for kw in cf_kw) for l in content.splitlines())
    r["has_bytecode_offsets"] = any("// End:0x" in l for l in content.splitlines())
    has_ph = any(l.strip() == "function ();" for l in content.splitlines())
    r["only_placeholder"] = has_ph and not r["has_function_body"]
    return r


def cmd_str(full_path):
    return f"{CLI} {PKG} obj decompile {clean_fn(full_path)}"


def main():
    with open(MANIFEST) as f:
        manifest = json.load(f)
    pg = [e for e in manifest if e.get("package") == "Postal2Game"]
    print(f"Loaded {len(pg)} Postal2Game function entries")

    # Already extracted from Phase 2A (P2GameInfoSingle)
    p2gis_dir = os.path.join(OUT_ROOT, "P2GameInfoSingle")
    already = set()
    if os.path.isdir(p2gis_dir):
        for fn in os.listdir(p2gis_dir):
            if fn.endswith(".uc"):
                already.add(fn[:-3])
    print(f"Phase 2A already: {len(already)} functions")

    skip = set(e["full_path"] for e in pg
               if e["class"] == "P2GameInfoSingle" and clean_fn(e["function"]) in already)
    to_process = [e for e in pg if e["full_path"] not in skip]
    print(f"To process: {len(to_process)} (skip {len(skip)} done)")

    os.makedirs(OUT_ROOT, exist_ok=True)
    os.makedirs(os.path.dirname(LOG_FILE), exist_ok=True)
    os.makedirs(os.path.dirname(ERR_FILE), exist_ok=True)

    log_f = open(LOG_FILE, "a", encoding="utf-8")
    err_f = open(ERR_FILE, "a", encoding="utf-8")

    # Track per-class function name usage to generate unique filenames
    class_func_count = defaultdict(lambda: defaultdict(int))

    stats = {"attempted": 0, "ok": 0, "crash": 0, "other_fail": 0, "timeout": 0,
             "success_nonempty": 0, "empty_output": 0, "full_body": 0, "control_flow": 0,
             "bytecode_offsets": 0, "placeholder": 0, "bytes_total": 0, "time_total": 0.0,
             "per_class": defaultdict(lambda: {"ok": 0, "crash": 0, "other_fail": 0})}

    for e in to_process:
        cls = e["class"]
        func_raw = e["function"]
        func_name = clean_fn(func_raw)
        full_parts = clean_fn(e["full_path"]).split(".")
        is_ss = len(full_parts) > 3

        out_dir = os.path.join(OUT_ROOT, cls)
        os.makedirs(out_dir, exist_ok=True)

        # Generate unique output name: first occurrence gets plain name, duplicates get _1, _2, etc.
        count = class_func_count[cls][func_name]
        if count == 0:
            out_name = f"{func_name}.uc"
        else:
            out_name = f"{func_name}_{count}.uc"
        out_path = os.path.join(out_dir, out_name)
        class_func_count[cls][func_name] += 1

        # Skip only the plain name file if it already exists and looks valid.
        # Suffixed names are always freshly extracted (no skip).
        file_ok = False
        if count == 0 and os.path.exists(out_path) and os.path.getsize(out_path) > 0:
            try:
                with open(out_path, "r", errors="replace") as fh:
                    first = fh.read(500)
                if "Performing command:" in first and ("function " in first or "event " in first):
                    file_ok = True
            except Exception:
                pass
        if file_ok:
            print(f"[SKIP EXIST] {cls}.{func_name}")
            stats["attempted"] += 1
            stats["ok"] += 1
            stats["per_class"][cls]["ok"] += 1
            entry = {"full_path": e["full_path"], "function_name": func_raw,
                     "state_scope": is_ss, "command": cmd_str(e["full_path"]),
                     "status": "SKIP_EXIST", "stdout_bytes": 0, "stderr_bytes": 0,
                     "elapsed_seconds": 0,
                     "analysis": {"content_bytes": 0, "has_function_decl": True, "has_function_body": True,
                                  "has_control_flow": False, "has_bytecode_offsets": False, "only_placeholder": False}}
            json.dump(entry, log_f, ensure_ascii=False); log_f.write("\n"); continue

        c = cmd_str(e["full_path"])
        print(f"[{stats['attempted']+1}/{len(to_process)}] {cls}.{func_name} ...", end=" ", flush=True)

        start = time.time()
        try:
            result = subprocess.run([CLI, PKG, f"obj decompile {clean_fn(e['full_path'])}"],  # noqa: E501
                                    capture_output=True, text=True, timeout=TIMEOUT, stdin=subprocess.DEVNULL)
            elapsed = time.time() - start; rc = result.returncode
            stdout = result.stdout; stderr = result.stderr
        except subprocess.TimeoutExpired:
            elapsed = TIMEOUT; rc = 124; stdout = ""; stderr = "TIMEOUT"

        status = classify_exit(rc)
        sbytes = len(stdout) if stdout else 0
        esbytes = len(stderr) if stderr else 0

        analysis = analyze_output(stdout)

        entry = {"full_path": e["full_path"], "function_name": func_raw,
                 "state_scope": is_ss, "command": c,
                 "exit_code": rc, "status": status,
                 "stdout_bytes": sbytes, "stderr_bytes": esbytes,
                 "elapsed_seconds": round(elapsed, 3), "analysis": analysis}
        json.dump(entry, log_f, ensure_ascii=False); log_f.write("\n")

        stats["attempted"] += 1
        stats["bytes_total"] += sbytes
        stats["time_total"] += elapsed

        if status == "OK":
            with open(out_path, "w", encoding="utf-8", errors="replace") as out_f:
                out_f.write(stdout)
            if analysis["content_bytes"] > 0: stats["success_nonempty"] += 1
            else: stats["empty_output"] += 1
            if analysis["has_function_body"]: stats["full_body"] += 1
            if analysis["has_control_flow"]: stats["control_flow"] += 1
            if analysis["has_bytecode_offsets"]: stats["bytecode_offsets"] += 1
            if analysis["only_placeholder"]: stats["placeholder"] += 1
            stats["ok"] += 1; stats["per_class"][cls]["ok"] += 1
            print(f"OK ({elapsed:.2f}s, {sbytes}B)")
        elif status == "CRASH":
            stats["crash"] += 1; err_f.write(f"CRASH|{e['full_path']}|{func_raw}|exit134\n"); print(f"CRASH ({elapsed:.2f}s)")
        elif status == "SIGKILL":
            stats["other_fail"] += 1; err_f.write(f"SIGKILL|{e['full_path']}|{func_raw}|exit137\n"); print(f"SIGKILL ({elapsed:.2f}s)")
        elif status == "SIGSEGV":
            stats["other_fail"] += 1; err_f.write(f"SIGSEGV|{e['full_path']}|{func_raw}|exit139\n"); print(f"SIGSEGV ({elapsed:.2f}s)")
        else:
            stats["other_fail"] += 1; err_f.write(f"EXIT{rc}|{e['full_path']}|{func_raw}|stderr={stderr[:80]}\n"); print(f"EXIT{rc} ({elapsed:.2f}s)")

    log_f.close(); err_f.close()

    avg = stats["time_total"] / stats["attempted"] if stats["attempted"] > 0 else 0
    print(f"\n=== Phase 2B Summary ===")
    print(f"  attempted: {stats['attempted']}")
    print(f"  ok: {stats['ok']}, crash: {stats['crash']}, other_fail: {stats['other_fail']}")
    print(f"  success_nonempty: {stats['success_nonempty']}, full_body: {stats['full_body']}")
    print(f"  control_flow: {stats['control_flow']}, bytecode_offsets: {stats['bytecode_offsets']}")
    print(f"  placeholder: {stats['placeholder']}")
    print(f"  per_class:")
    for c, cv in stats["per_class"].items():
        print(f"    {c}: ok={cv['ok']}, crash={cv['crash']}, other={cv['other_fail']}")
    print(f"  avg_time: {avg:.3f}s, total: {stats['time_total']:.1f}s")

if __name__ == "__main__":
    main()