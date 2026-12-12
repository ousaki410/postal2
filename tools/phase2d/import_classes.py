#!/usr/bin/env python3
"""Phase 2D: Import classes into the database.

Imports class records from:
- Phase 2B: 136 Postal2Game classes (from class_manifest.json)
- Phase 2C: 2641 classes from 49 remaining packages (from class_manifest.json)

Two-pass design:
  Pass 1: insert every class.
  Pass 2: resolve inheritance using a GLOBAL class-name lookup (parents often
          live in other packages and may appear later in the manifest).

Run: python3 tools/phase2d/import_classes.py [--db path]
"""
import json
import argparse
import os
import sys
from collections import defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from db import Database

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
P2B_CLS = os.path.join(ROOT, "analysis/phase2b/class_manifest.json")
P2C_CLS = os.path.join(ROOT, "analysis/phase2c/class_manifest.json")

P2B_PKG_ID = "postal2__Postal2Game__system"


def strip_apostrophe(s: str) -> str:
    """Remove trailing apostrophe if present (UnrealScript convention)."""
    return s[:-1] if s.endswith("'") else s


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--db", default=os.path.join(ROOT, "database/postal2_reverse.sqlite3"))
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    db = Database(args.db)
    print(f"DB: {args.db}")
    print(f"Migration: {db.verify_migration()} | Integrity: {db.integrity_check()}")

    p2b = json.load(open(P2B_CLS))
    p2c = json.load(open(P2C_CLS))

    # ------------------------------------------------------------------
    # PASS 1: import all class records
    # ------------------------------------------------------------------
    print("\n=== Pass 1: insert classes ===")
    inserted = 0

    # Phase 2B (Postal2Game) — manifest has no parent info
    for c in p2b:
        cls_name = c["class"]
        db.upsert_class({
            "class": cls_name,
            "full_path": f"Postal2Game.{cls_name}",
            "object_index": None,
            "parent_class_name": None,
            "class_flags": None,
            "source_file": "Postal2Game.u",
            "extraction_status": "ok",
        }, package_id=P2B_PKG_ID, commit=False)
        inserted += 1

    # Phase 2C
    for c in p2c:
        db.upsert_class({
            "class": c["class"],
            "full_path": strip_apostrophe(c["class_full_path"]),
            "object_index": c.get("object_index"),
            "parent_class_name": c.get("parent_class"),
            "class_flags": c.get("class_flags"),
            "source_file": None,
            "extraction_status": "ok",
        }, package_id=c["package_id"], commit=False)
        inserted += 1

    db.conn.commit()
    n_cls = db.conn.execute("SELECT COUNT(*) FROM classes").fetchone()[0]
    print(f"Inserted/updated {inserted} class records; classes in DB: {n_cls}")

    # ------------------------------------------------------------------
    # PASS 2: resolve inheritance globally
    # ------------------------------------------------------------------
    print("\n=== Pass 2: resolve inheritance ===")

    # Build a global index: class_name -> [(class_id, package_id)]
    name_index = defaultdict(list)
    for cid, cname, pkg in db.conn.execute(
        "SELECT class_id, class_name, package_id FROM classes"
    ):
        name_index[cname].append((cid, pkg))

    resolved = 0
    unresolved = 0
    ambiguous = 0
    missing = []

    def resolve_parent(child_name, child_pkg, parent_name):
        """Return (parent_class_id, status) or (None, status)."""
        candidates = name_index.get(parent_name, [])
        if not candidates:
            return None, "unresolved_external"
        if len(candidates) == 1:
            return candidates[0][0], "resolved"
        # multiple classes with same name: prefer same package
        same_pkg = [c for c in candidates if c[1] == child_pkg]
        if len(same_pkg) == 1:
            return same_pkg[0][0], "resolved"
        return None, "ambiguous_multiple_candidates"

    for c in p2c:
        child_pkg = c["package_id"]
        parent_name = c.get("parent_class")
        parent_status = c.get("parent_class_status", "UNRESOLVED")
        if not parent_name:
            continue  # root class / no parent — nothing to record

        child_row = db.conn.execute(
            "SELECT class_id FROM classes WHERE package_id=? AND full_path=?",
            (child_pkg, strip_apostrophe(c["class_full_path"]))
        ).fetchone()
        if not child_row:
            continue
        child_cid = child_row[0]

        parent_cid, status = resolve_parent(c["class"], child_pkg, parent_name)
        if parent_cid is not None:
            resolved += 1
        elif status == "ambiguous_multiple_candidates":
            ambiguous += 1
        else:
            unresolved += 1
            missing.append((c["class"], child_pkg, parent_name))

        db.upsert(
            "class_inheritance",
            {
                "child_class_id": child_cid,
                "parent_class_id": parent_cid,
                "parent_name": parent_name,
                "resolution_status": status,
                "evidence_id": None,
            },
            unique_cols=["child_class_id", "parent_name"],
            update_cols=["parent_class_id", "resolution_status"],
            commit=False,
        )
    db.conn.commit()

    # ------------------------------------------------------------------
    # Verify
    # ------------------------------------------------------------------
    n_inh = db.conn.execute("SELECT COUNT(*) FROM class_inheritance").fetchone()[0]
    print(f"Class inheritance records: {n_inh}")
    print(f"  resolved:   {resolved}")
    print(f"  unresolved: {unresolved}")
    print(f"  ambiguous:  {ambiguous}")

    print("\nTop unresolved parent names (count):")
    from collections import Counter
    cnt = Counter(m[2] for m in missing)
    for name, n in cnt.most_common(15):
        print(f"  {n:4d}  {name}")

    print(f"\nIdempotency: classes={db.conn.execute('SELECT COUNT(*) FROM classes').fetchone()[0]}, "
          f"inheritance={db.conn.execute('SELECT COUNT(*) FROM class_inheritance').fetchone()[0]}")
    print(f"Integrity: {db.integrity_check()}")
    db.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())