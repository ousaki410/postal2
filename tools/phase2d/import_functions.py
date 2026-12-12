#!/usr/bin/env python3
"""Phase 2D: Import functions into the database.

Imports function records from:
- Phase 2B: 4087 Postal2Game functions
- Phase 2C: 14878 functions from 49 remaining packages

Body status is determined by reading the actual .uc output files
(the extraction logs miss `static function` declarations, so we do not
rely on them for body classification).

Run: python3 tools/phase2d/import_functions.py [--db path]
"""
import json
import argparse
import os
import re
import sys
import hashlib
from collections import defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from db import Database

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
P2B_FN = os.path.join(ROOT, "analysis/phase2b/function_manifest.json")
P2C_FN = os.path.join(ROOT, "analysis/phase2c/function_manifest.json")
P2B_LOG = os.path.join(ROOT, "analysis/phase2b/extraction_log.jsonl")
P2C_LOG = os.path.join(ROOT, "analysis/phase2c/extraction_log.jsonl")
OUT_ROOT = os.path.join(ROOT, "decompiled_functions")

P2B_PKG_ID = "postal2__Postal2Game__system"
P2B_PKG_DIR = "Postal2Game"  # directory name under decompiled_functions/

DECL_RE = re.compile(
    r"^\s*(?:(?:static|final|simulated|exec|private|protected|public|"
    r"latent|iterator|singular|reliable|unreliable)\s+)*"
    r"(?:native(?:\(\d+\))?\s+)*"
    r"(?:(?:static|final|simulated|exec|private|protected|public|"
    r"latent|iterator|singular|reliable|unreliable)\s+)*"
    r"(?:function|event)\b",
    re.IGNORECASE,
)


def strip_apostrophe(s: str) -> str:
    return s[:-1] if s.endswith("'") else s


def sha256_file(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def load_extraction_log(path: str) -> dict[str, dict]:
    out = {}
    for line in open(path):
        e = json.loads(line)
        out[e["full_path"]] = e
    return out


def find_uc_file(pkg_dir: str, cls: str, func_name: str, state_name: str,
                 counts: dict) -> str | None:
    """Locate the .uc file for a function.

    Output naming (from the extraction scripts) joins all scoped path segments
    after Package with '__':
        Postal2Game.P2Screen.RenderScreen            -> RenderScreen.uc
        Postal2Game.P2Player.State.HurtTargetPawn    -> State__HurtTargetPawn.uc
    Duplicate names within a class get a _N suffix.
    """
    base = os.path.join(OUT_ROOT, pkg_dir, cls)
    if not os.path.isdir(base):
        return None

    stem = f"{state_name}__{func_name}" if state_name else func_name
    key = stem
    idx = counts.get(key, 0)
    counts[key] = idx + 1
    name = stem + (".uc" if idx == 0 else f"_{idx}.uc")
    p = os.path.join(base, name)
    if os.path.exists(p):
        return p

    # Fallback: exact stem, or stem_N
    for f in sorted(os.listdir(base)):
        if f == stem + ".uc" or f.startswith(stem + "_"):
            return os.path.join(base, f)
    # Last resort: bare function name (some state-scoped outputs may omit state)
    if state_name:
        for f in sorted(os.listdir(base)):
            if f == func_name + ".uc" or f.startswith(func_name + "_"):
                return os.path.join(base, f)
    return None


def classify_body(path: str | None) -> tuple[str, str | None, str, str]:
    """Classify a .uc file.

    Returns (body_status, sha256, function_type, native_status).
    body_status: has_body / placeholder / unresolved
    function_type: 'function' / 'event' / 'operator' / 'unknown'
    native_status: 'native' / 'script' / 'unknown'
    """
    if path is None or not os.path.exists(path):
        return "unresolved", None, "unknown", "unknown"
    if os.path.getsize(path) == 0:
        return "unresolved", None, "unknown", "unknown"
    try:
        with open(path, "r", errors="replace") as fh:
            content = fh.read()
    except Exception:
        return "unresolved", None, "unknown", "unknown"
    if not content.strip():
        return "unresolved", None, "unknown", "unknown"

    digest = sha256_file(path)

    # Determine function type and native status from the declaration.
    # The decompiler emits a '// Export UClass::execFunc' comment line first.
    func_type = "unknown"
    native_status = "script"
    if re.search(r"\boperator\s*\(", content):
        func_type = "operator"
    if re.search(r"\bnative(?:\(\d+\))?\b", content, re.IGNORECASE):
        native_status = "native"

    lines = content.splitlines()
    decl_idx = None
    for i, line in enumerate(lines):
        if DECL_RE.match(line):
            decl_idx = i
            break
        if re.match(r"^\s*\w[\w\s]*\b(?:preoperator|postoperator)\b", line):
            decl_idx = i
            func_type = "operator"
            break

    if decl_idx is not None:
        decl_line = lines[decl_idx]
        if func_type == "unknown":
            if re.search(r"\bevent\b", decl_line, re.IGNORECASE):
                func_type = "event"
            elif re.search(r"\bfunction\b", decl_line, re.IGNORECASE):
                func_type = "function"
            elif re.search(r"\b(?:pre)?(?:post)?operator\b", decl_line, re.IGNORECASE):
                func_type = "operator"

        has_body = False
        scan_limit = min(decl_idx + 20, len(lines))
        for i in range(decl_idx, scan_limit):
            s = lines[i].strip()
            if s.startswith("{"):
                has_body = True
                break
            if s.endswith(";") and "{" not in s:
                break
        if has_body:
            return "has_body", digest, func_type, native_status
        if "{" in decl_line:
            return "has_body", digest, func_type, native_status
        return "placeholder", digest, func_type, native_status

    # No declaration line found
    if func_type == "operator":
        return "unresolved", digest, func_type, native_status
    return "unresolved", digest, func_type, native_status


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--db", default=os.path.join(ROOT, "database/postal2_reverse.sqlite3"))
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    db = Database(args.db)
    print(f"DB: {args.db}")
    print(f"Migration: {db.verify_migration()} | Integrity: {db.integrity_check()}")

    p2b_log = load_extraction_log(P2B_LOG)
    p2c_log = load_extraction_log(P2C_LOG)
    p2b = json.load(open(P2B_FN))
    p2c = json.load(open(P2C_FN))
    print(f"Loaded: {len(p2b)} P2B funcs, {len(p2c)} P2C funcs, logs {len(p2b_log)}/{len(p2c_log)}")

    # class lookup: (package_id, class_name) -> class_id
    class_index = {}
    for cid, cname, pkg in db.conn.execute(
        "SELECT class_id, class_name, package_id FROM classes"
    ):
        class_index[(pkg, cname)] = cid

    state_cache = {}  # (class_id, state_name) -> state_id
    counts_by_class = defaultdict(dict)  # (pkg_dir, cls) -> {func_name: next_idx}
    stats = defaultdict(int)
    inserted = 0

    def get_state_id(class_id, state_name):
        key = (class_id, state_name)
        if key in state_cache:
            return state_cache[key]
        db.upsert_state({"state_name": state_name, "state_flags": None,
                         "parent_state": None}, class_id=class_id, commit=False)
        sid = db.conn.execute(
            "SELECT state_id FROM states WHERE class_id=? AND state_name=?",
            (class_id, state_name)).fetchone()[0]
        state_cache[key] = sid
        return sid

    def process(entries, pkg_id, pkg_dir, log):
        nonlocal inserted
        for e in entries:
            cls_name = e["class"]
            class_id = class_index.get((pkg_id, cls_name))
            if class_id is None:
                print(f"[WARN] class not found: {pkg_id} / {cls_name}")
                stats["class_missing"] += 1
                continue

            full_path = strip_apostrophe(e["full_path"])
            func_raw = e["function"]
            func_name = func_raw.rstrip("'")

            # --- state resolution ---
            state_name = e.get("state_name") or ""
            if not state_name:
                # P2B: derive from path segments Package.Class.State.Function
                parts = full_path.split(".")
                if len(parts) >= 4:
                    state_name = parts[2]
            is_ss = bool(state_name)
            state_id = get_state_id(class_id, state_name) if is_ss else None

            # --- file location + body classification ---
            ckey = (pkg_dir, cls_name)
            if ckey not in counts_by_class:
                counts_by_class[ckey] = {}
            path = find_uc_file(pkg_dir, cls_name, func_name, state_name if is_ss else "",
                                counts_by_class[ckey])
            body_status, out_sha, func_type, native_status = classify_body(path)
            stats[body_status] += 1

            log_status = log.get(e["full_path"], {}).get("status", "ok")

            db.upsert_function({
                "function_name": func_raw,
                "full_path": full_path,
                "state_id": state_id,
                "is_state_scoped": 1 if is_ss else 0,
                "function_type": func_type,
                "native_status": native_status,
                "body_status": body_status,
                "source_output_path": path,
                "source_output_sha256": out_sha,
                "extraction_status": log_status,
                "extraction_run_id": 1,
            }, class_id=class_id, commit=False)
            inserted += 1

    print("\n=== Importing Phase 2B ===")
    process(p2b, P2B_PKG_ID, P2B_PKG_DIR, p2b_log)
    print(f"  cumulative inserted: {inserted}")

    print("\n=== Importing Phase 2C ===")
    for pkg_id in sorted({e["package_id"] for e in p2c}):
        entries = [e for e in p2c if e["package_id"] == pkg_id]
        process(entries, pkg_id, pkg_id, p2c_log)
        db.conn.commit()
    print(f"  cumulative inserted: {inserted}")

    db.conn.commit()

    # ------------------------------------------------------------------
    # Verify
    # ------------------------------------------------------------------
    n_fn = db.conn.execute("SELECT COUNT(*) FROM functions").fetchone()[0]
    n_ss = db.conn.execute("SELECT COUNT(*) FROM functions WHERE is_state_scoped=1").fetchone()[0]
    n_body = db.conn.execute("SELECT COUNT(*) FROM functions WHERE body_status='has_body'").fetchone()[0]
    n_ph = db.conn.execute("SELECT COUNT(*) FROM functions WHERE body_status='placeholder'").fetchone()[0]
    n_unres = db.conn.execute("SELECT COUNT(*) FROM functions WHERE body_status='unresolved'").fetchone()[0]
    n_states = db.conn.execute("SELECT COUNT(*) FROM states").fetchone()[0]

    print(f"\n=== Summary ===")
    print(f"Functions: {n_fn} (target 18965)")
    print(f"State-scoped functions: {n_ss} (target 5629)")
    print(f"States rows: {n_states}")
    print(f"Body: has_body={n_body} (target 18827), placeholder={n_ph}, unresolved={n_unres} (target 138)")

    print(f"\nIdempotency: functions={db.conn.execute('SELECT COUNT(*) FROM functions').fetchone()[0]}, "
          f"states={db.conn.execute('SELECT COUNT(*) FROM states').fetchone()[0]}")
    print(f"Integrity: {db.integrity_check()}")
    db.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())