#!/usr/bin/env python3
"""Phase 2D: Import package imports (dependencies) into the database.

Reads analysis/phase2c/package_dependencies.json and populates package_imports table.

Run: python3 tools/phase2d/import_references.py [--db path]
"""
import json
import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from db import Database

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
PKG_DEPS = os.path.join(ROOT, "analysis/phase2c/package_dependencies.json")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--db", default=os.path.join(ROOT, "database/postal2_reverse.sqlite3"))
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    db = Database(args.db)
    print(f"DB: {args.db}")
    print(f"Migration: {db.verify_migration()} | Integrity: {db.integrity_check()}")

    deps = json.load(open(PKG_DEPS))
    print(f"Loaded {len(deps)} package dependency records")

    # Build package_id -> package_id map (self)
    # The dependencies reference packages by internal name; we need to resolve to our package_id
    name_to_id = {}
    for pid, pname in db.conn.execute(
        "SELECT package_id, internal_package_name FROM packages WHERE source_set_id=1"
    ).fetchall():
        name_to_id[pname] = pid

    imported = 0
    resolved = 0
    unresolved = 0

    with db.transaction():
        for pkg_id, dep in deps.items():
            # dep has: depends_on (list of imported package names)
            for imported_name in dep.get("depends_on", []):
                imported_pkg_id = name_to_id.get(imported_name)
                if imported_pkg_id:
                    status = "resolved"
                    resolved += 1
                else:
                    status = "unresolved"
                    unresolved += 1

                db.upsert(
                    "package_imports",
                    {
                        "importing_package_id": pkg_id,
                        "imported_package_name": imported_name,
                        "resolved_package_id": imported_pkg_id,
                        "resolution_status": status,
                        "evidence_id": None,
                    },
                    unique_cols=["importing_package_id", "imported_package_name"],
                    update_cols=["resolved_package_id", "resolution_status"],
                    commit=False,
                )
                imported += 1

    db.conn.commit()

    # Verify
    n = db.conn.execute("SELECT COUNT(*) FROM package_imports").fetchone()[0]
    n_res = db.conn.execute("SELECT COUNT(*) FROM package_imports WHERE resolution_status='resolved'").fetchone()[0]
    n_unres = db.conn.execute("SELECT COUNT(*) FROM package_imports WHERE resolution_status!='resolved'").fetchone()[0]

    print(f"\nPackage imports: {n} (resolved: {n_res}, unresolved: {n_unres})")
    print(f"Integrity: {db.integrity_check()}")
    db.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())