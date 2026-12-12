#!/usr/bin/env python3
"""Phase 2D: Import packages into the database.

Imports the 50 original .u packages (v5100 Linux) from:
- analysis/phase2c/package_manifest.json  (authoritative for the 49 remaining)
- analysis/phase2b/function_manifest.json (Postal2Game, 4087 functions)
- analysis/phase2a/function_manifest.json (SHA-256 baseline)

Handles:
- PLGame name conflicts (using internal package identity + source hash)
- Deterministic package_id generation
- Idempotent imports (UPSERT)
- Source set registration (v5100_Linux, v1407-stp, v1407-kizoky)

Run: python3 tools/phase2d/import_packages.py [--db path]
"""
import argparse
import hashlib
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from db import Database

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
PKG_MANIFEST = os.path.join(ROOT, "analysis/phase2c/package_manifest.json")
P2B_FN = os.path.join(ROOT, "analysis/phase2b/function_manifest.json")

# Postal2Game's package identity (it's not in the Phase 2C package manifest)
POSTAL2GAME_PKG_ID = "postal2__Postal2Game__system"


def sha256_file(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def make_package_id(region: str, internal_name: str, sha256: str) -> str:
    """Deterministic package_id: <region>__<internal>__<sha_prefix>."""
    region_slug = region.lower().replace(" ", "_").replace("/", "_")
    name_slug = internal_name.replace(" ", "_").replace("(", "").replace(")", "")
    return f"{region_slug}__{name_slug}__{sha256[:12]}"


def load_phase2c_packages() -> list[dict]:
    """Load and normalize the 49 Phase 2C packages."""
    with open(PKG_MANIFEST, encoding="utf-8") as f:
        raw = json.load(f)
    out = []
    for p in raw:
        if p.get("is_postal2game"):
            continue  # Postal2Game handled separately
        out.append({
            "package_id": p["package_id"],
            "internal_package_name": p["internal_package_name"],
            "source_filename": p["source_file"],
            "source_path": os.path.join(ROOT, p["source_file"]),
            "game_region": p.get("game_region", "POSTAL 2"),
            "file_size": p.get("file_size"),
            "sha256": p.get("sha256"),
            "package_status": "recovered",
        })
    return out


def build_postal2game_package() -> dict:
    """Build the Postal2Game package record from Phase 2B manifest + actual file."""
    rel = "game/POSTAL 2/System/Postal2Game.u"
    path = os.path.join(ROOT, rel)
    if not os.path.exists(path):
        raise FileNotFoundError(path)
    size = os.path.getsize(path)
    sha = sha256_file(path)
    # Confirm against Phase 2B manifest package name
    with open(P2B_FN, encoding="utf-8") as f:
        p2b = json.load(f)
    pkg_names = {e.get("package") for e in p2b if e.get("package")}
    if pkg_names != {"Postal2Game"}:
        print(f"[WARN] Phase 2B manifest package names: {pkg_names}")
    return {
        "package_id": POSTAL2GAME_PKG_ID,
        "internal_package_name": "Postal2Game",
        "source_filename": rel,
        "source_path": path,
        "game_region": "POSTAL 2",
        "file_size": size,
        "sha256": sha,
        "package_status": "recovered",
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--db", default=os.path.join(ROOT, "database/postal2_reverse.sqlite3"))
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    db = Database(args.db)
    print(f"DB: {args.db}")
    print(f"Migration: {db.verify_migration()} | Integrity: {db.integrity_check()}")

    # 1. Register source sets (idempotent)
    db.set_source_sets([
        {"source_name": "v5100_Linux", "version": "v5100",
         "source_type": "linux_rar",
         "source_root": os.path.join(ROOT, "game/POSTAL 2"),
         "description": "POSTAL 2 v5100 Linux build (50 .u packages)"},
        {"source_name": "v1407-stp", "version": "1407",
         "source_type": "unreal_tournament",
         "source_root": os.path.join(ROOT, "ref/v1407-stp"),
         "description": "Postal 2 Share the Pain 1407 UnrealScript reference (27 packages)"},
        {"source_name": "v1407-kizoky", "version": "1407",
         "source_type": "unreal_tournament",
         "source_root": os.path.join(ROOT, "ref/v1407-kizoky"),
         "description": "Postal 2 1407 UnrealScript reference (42 packages)"},
    ])
    print("Source sets registered.")

    # 2. Build package list
    packages = load_phase2c_packages()
    packages.append(build_postal2game_package())
    print(f"Packages to import: {len(packages)}")

    # Validate distinct identities
    ids = [p["package_id"] for p in packages]
    if len(set(ids)) != len(ids):
        dupes = {i for i in ids if ids.count(i) > 1}
        raise RuntimeError(f"Duplicate package_ids: {dupes}")
    names = [(p["game_region"], p["internal_package_name"]) for p in packages]
    if len(set(names)) != len(names):
        dupes = {n for n in names if names.count(n) > 1}
        raise RuntimeError(f"Duplicate (region, internal_name): {dupes}")

    # 3. Import
    if args.dry_run:
        for p in packages[:5]:
            print(f"  would import: {p['package_id']}  ({p['internal_package_name']}, "
                  f"{p['file_size']} bytes)")
        print(f"  ... and {len(packages)-5} more")
        db.close()
        return 0

    with db.transaction():
        for p in packages:
            db.upsert_package(p, source_set_name="v5100_Linux", commit=False)
    print(f"Imported {len(packages)} packages.")

    # 4. Verify
    n = db.conn.execute("SELECT COUNT(*) FROM packages").fetchone()[0]
    n_p2c = db.conn.execute(
        "SELECT COUNT(*) FROM packages WHERE internal_package_name != 'Postal2Game'"
    ).fetchone()[0]
    print(f"  packages in DB: {n}  (Postal2Game: {n - n_p2c}, remaining: {n_p2c})")

    # Verify the name-conflict package
    row = db.conn.execute(
        "SELECT package_id, internal_package_name, sha256 FROM packages "
        "WHERE internal_package_name LIKE '%name_conflict%'"
    ).fetchall()
    print(f"  name-conflict package(s): {row}")

    print(f"Integrity: {db.integrity_check()}")
    db.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())