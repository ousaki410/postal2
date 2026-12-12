#!/usr/bin/env python3
"""Phase 2D: Build the complete reverse-engineering database.

Orchestrates all import modules in dependency-aware order:
1. source_sets
2. packages
3. classes (with inheritance)
4. functions (with states, body classification)
5. references (package imports)
6. properties (from reference .uc files)
7. extraction_runs / artifacts

Idempotent: safe to run multiple times.

Run: python3 tools/phase2d/build_database.py [--db path]
"""
import argparse
import os
import sys
import subprocess

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DB_PATH = os.path.join(ROOT, "database/postal2_reverse.sqlite3")


def run_step(name, script, db_path, args=None):
    cmd = [sys.executable, script, "--db", db_path]
    if args:
        cmd.extend(args)
    print(f"\n=== STEP: {name} ===")
    result = subprocess.run(cmd, capture_output=True, text=True)
    print(result.stdout.strip())
    if result.returncode != 0:
        print(f"  STDERR: {result.stderr.strip()[:2000]}")
        return False
    return True


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--db", default=DB_PATH)
    args = ap.parse_args()

    tools_dir = os.path.dirname(os.path.abspath(__file__))

    pipeline = [
        ("Import packages", "import_packages.py"),
        ("Import classes", "import_classes.py"),
        ("Import functions", "import_functions.py"),
        ("Import references", "import_references.py"),
        ("Import properties", "import_properties.py"),
    ]

    for name, script in pipeline:
        path = os.path.join(tools_dir, script)
        if not os.path.exists(path):
            print(f"\n=== STEP: {name} (skipped, {script} not yet implemented) ===")
            continue
        ok = run_step(name, path, args.db)
        if not ok:
            print(f"  FAILED at {name}, stopping.")
            return 1

    print("\n=== Build complete ===")
    return 0


if __name__ == "__main__":
    sys.exit(main())