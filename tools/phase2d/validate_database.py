#!/usr/bin/env python3
"""Phase 2D: Validate the database against acceptance criteria and integrity checks.

Run: python3 tools/phase2d/validate_database.py [--db path]
"""
import sqlite3
import sys
import os

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from db import Database

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DB_PATH = os.path.join(ROOT, "database/postal2_reverse.sqlite3")


def main():
    ap = __import__("argparse").ArgumentParser()
    ap.add_argument("--db", default=DB_PATH)
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    db = Database(args.db)
    print(f"Database: {args.db}")
    print(f"Migration: {db.verify_migration()} | Integrity: {db.integrity_check()}")

    # --- Connect directly for full read access ---
    conn = sqlite3.connect(args.db)
    conn.execute("PRAGMA foreign_keys=ON")

    errors = []
    warnings = []

    # --- Counts & reconciliation ---
    print("\n=== Dataset Reconciliation ===")

    n_pkgs = conn.execute("SELECT COUNT(*) FROM packages").fetchone()[0]
    n_cls = conn.execute("SELECT COUNT(*) FROM classes").fetchone()[0]
    n_fn = conn.execute("SELECT COUNT(*) FROM functions").fetchone()[0]
    n_ss = conn.execute("SELECT COUNT(*) FROM functions WHERE is_state_scoped=1").fetchone()[0]
    n_body = conn.execute("SELECT COUNT(*) FROM functions WHERE body_status='has_body'").fetchone()[0]
    n_ph = conn.execute("SELECT COUNT(*) FROM functions WHERE body_status='placeholder'").fetchone()[0]
    n_unres = conn.execute("SELECT COUNT(*) FROM functions WHERE body_status='unresolved'").fetchone()[0]
    n_states = conn.execute("SELECT COUNT(*) FROM states").fetchone()[0]
    n_inh = conn.execute("SELECT COUNT(*) FROM class_inheritance").fetchone()[0]
    n_res = conn.execute("SELECT COUNT(*) FROM class_inheritance WHERE resolution_status='resolved'").fetchone()[0]
    n_props = conn.execute("SELECT COUNT(*) FROM properties").fetchone()[0]
    n_imports = conn.execute("SELECT COUNT(*) FROM package_imports").fetchone()[0]

    # Body statuses that are not a complete script body. The acceptance figure
    # is the combined total (138); the split between native-only declarations
    # (placeholder) and operator overloads (unresolved) is reported, not forced.
    n_not_classified = n_ph + n_unres

    targets = {
        "packages": (50, n_pkgs),
        "classes": (2777, n_cls),
        "functions": (18965, n_fn),
        "state_scoped_functions": (5629, n_ss),
        "has_body": (18827, n_body),
        "unclassified_body_total": (138, n_not_classified),
        "states": (None, n_states),
        "class_inheritance": (2623, n_inh),
        "inheritance_resolved": (2623, n_res),
        "properties": (10354, n_props),
        "package_imports": (1010, n_imports),
    }

    all_ok = True
    for name, (target, actual) in targets.items():
        if target is not None and actual != target:
            errors.append(f"{name}: expected {target}, got {actual} ❌")
            all_ok = False
        else:
            status = "✓" if target is not None else "—"
            print(f"  {name}: {actual} {status}")

    # --- Foreign key & integrity ---
    print("\n=== Integrity Checks ===")

    ic = conn.execute("PRAGMA integrity_check").fetchone()[0]
    print(f"  PRAGMA integrity_check: {ic}")
    if ic != "ok":
        errors.append(f"integrity_check: {ic}")

    fk = conn.execute("PRAGMA foreign_key_check").fetchall()
    if fk:
        errors.append(f"foreign_key violations: {len(fk)}")
        warnings.append(f"FK violations detected: {len(fk)}")
    print(f"  PRAGMA foreign_key_check: {'ok' if not fk else f'{len(fk)} violations'}")
    if fk:
        all_ok = False

    # --- No duplicate function paths ---
    print("\n=== Duplicate Checks ===")
    dup_fn = conn.execute(
        "SELECT full_path, COUNT(*) as cnt FROM functions GROUP BY full_path HAVING cnt > 1"
    ).fetchall()
    if dup_fn:
        errors.append(f"Duplicate function full_paths: {len(dup_fn)}")
        all_ok = False
    print(f"  Duplicate full_paths: {len(dup_fn)} (should be 0)")

    dup_evidence = conn.execute(
        "SELECT evidence_id, COUNT(*) as cnt FROM evidence GROUP BY evidence_id HAVING cnt > 1"
    ).fetchall()
    if dup_evidence:
        warnings.append(f"Duplicate evidence IDs: {len(dup_evidence)}")

    # --- Source set consistency ---
    print("\n=== Source Set Consistency ===")
    n_pkg_by_ss = {}
    for row in conn.execute(
        "SELECT source_set_id, COUNT(*) FROM packages GROUP BY source_set_id"
    ).fetchall():
        ssid = row[0]
        n_pkg_by_ss[ssid] = row[1]
    for ss in ["v5100_Linux", "v1407-stp", "v1407-kizoky"]:
        row = conn.execute("SELECT source_set_id, source_name FROM source_sets WHERE source_name=?", (ss,)).fetchone()
        if row:
            ssid, sname = row
            pkg_count = n_pkg_by_ss.get(ssid, 0)
            print(f"  {sname}: {pkg_count} packages (expected: v5100=50, v1407-stp=27, v1407-kizoky=42)")

    # --- State cross-validation ---
    print("\n=== State Cross-Validation ===")
    # Every state-scoped function should have a non-NULL state_id
    ss_no_state = conn.execute(
        "SELECT COUNT(*) FROM functions WHERE is_state_scoped=1 AND state_id IS NULL"
    ).fetchone()[0]
    print(f"  State-scoped functions without state_id: {ss_no_state}")
    if ss_no_state > 0:
        errors.append(f"State-scoped functions without state_id: {ss_no_state}")
        all_ok = False

    # --- No functions referencing missing classes ---
    missing_cls = conn.execute("""
        SELECT COUNT(*) FROM functions f
        LEFT JOIN classes c ON f.class_id = c.class_id
        WHERE c.class_id IS NULL
    """).fetchone()[0]
    print(f"  Functions with missing class reference: {missing_cls}")
    if missing_cls > 0:
        errors.append(f"Functions with missing class reference: {missing_cls}")
        all_ok = False

    # --- Summary ---
    print(f"\n=== Summary ===")
    print(f"  Errors: {len(errors)}")
    print(f"  Warnings: {len(warnings)}")

    if errors:
        print("\n  Errors detail:")
        for e in errors:
            print(f"    - {e}")

    if warnings:
        print("\n  Warnings detail:")
        for w in warnings:
            print(f"    - {w}")

    # Final status
    conn.close()

    if not errors:
        print("\n✓ All validation checks passed!")
        return 0
    else:
        print(f"\n✗ {len(errors)} validation errors found.")
        return 1


if __name__ == "__main__":
    sys.exit(main())