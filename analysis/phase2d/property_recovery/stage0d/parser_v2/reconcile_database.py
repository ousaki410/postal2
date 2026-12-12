#!/usr/bin/env python3
"""
Stage 0D-2A Batch 01 — Read-only Database Reconciliation (artifacts 34 + 35).

For each of the 74 Batch 01 files, reconcile:
  - worklist class_id  →  database classes.class_id
  - worklist package_id  →  database classes.package_id
  - database property count  vs  V2.1 parsed count
  - database property names  vs  V2.1 parsed names

All database access is read-only (mode=ro).  Joins use class_id and package_id,
never class_name alone.

Produces:
  34_batch01_database_property_reconciliation.csv  — per-file reconciliation
  35_batch01_database_reconciliation_report.md     — summary report
"""

import csv
import json
import os
import sqlite3
from collections import defaultdict

BASE = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.abspath(os.path.join(BASE, "..", "..", "..", "..", ".."))
WORKLIST_CSV = os.path.join(BASE, "18_batch01_74_revalidation_worklist.csv")
STMT_EVIDENCE_CSV = os.path.join(BASE, "21_batch01_74_statement_evidence.csv")
V21_JSON = os.path.join(BASE, "batch01_v21_full_results.json")
DB_PATH = os.path.join(PROJECT_ROOT, "database", "postal2_reverse.sqlite3")


def open_db():
    """Open database in read-only mode."""
    uri = f"file:{DB_PATH}?mode=ro"
    conn = sqlite3.connect(uri, uri=True)
    conn.row_factory = sqlite3.Row
    return conn


def load_worklist():
    rows = []
    with open(WORKLIST_CSV, "r") as f:
        reader = csv.DictReader(f)
        for row in reader:
            rows.append(row)
    return rows


def load_v21_results():
    with open(V21_JSON, "r") as f:
        data = json.load(f)
    results = {}
    for item in data:
        sp = item.get("source_path", "")
        results[sp] = item
    return results


def load_stmt_evidence():
    """Load V2.1 statement evidence grouped by source_path."""
    evidence = defaultdict(list)
    with open(STMT_EVIDENCE_CSV, "r") as f:
        reader = csv.DictReader(f)
        for row in reader:
            evidence[row["source_path"]].append(row)
    return evidence


def query_db_properties(conn, class_id):
    """Query database for property names by class_id (read-only)."""
    rows = conn.execute(
        "SELECT property_name FROM properties WHERE class_id = ? ORDER BY property_name",
        (class_id,)
    ).fetchall()
    return [r["property_name"] for r in rows]


def query_db_class(conn, class_id):
    """Query database for class info by class_id (read-only)."""
    row = conn.execute(
        "SELECT class_id, package_id, class_name, source_file FROM classes WHERE class_id = ?",
        (class_id,)
    ).fetchone()
    if row:
        return dict(row)
    return None


def main():
    worklist = load_worklist()
    v21_results = load_v21_results()
    stmt_ev = load_stmt_evidence()

    conn = open_db()

    results = []

    for row in worklist:
        class_id = int(row["class_id"])
        package_id = row["package_id"]
        class_name = row["class_name"]
        source_tree = row["source_tree"]
        source_path = row["source_path"]
        wl_db_count = int(row["database_property_count"])

        # Query DB by class_id
        db_class = query_db_class(conn, class_id)
        if db_class:
            db_class_name = db_class["class_name"]
            db_package_id = db_class["package_id"]
            db_source_file = db_class["source_file"]
            db_props = query_db_properties(conn, class_id)
            db_count = len(db_props)
            db_names = set(db_props)
        else:
            db_class_name = ""
            db_package_id = ""
            db_source_file = ""
            db_count = 0
            db_names = set()

        # V2.1 results
        v21_entry = v21_results.get(source_path, {})
        v21_parsed = v21_entry.get("v21_parsed_count", 0)
        v21_names_str = v21_entry.get("v21_names", "")
        v21_names = set(n.strip() for n in v21_names_str.split(",") if n.strip()) if v21_names_str else set()

        # Statement evidence names
        stmts = stmt_ev.get(source_path, [])
        stmt_names = set()
        for s in stmts:
            names_str = s.get("names", "")
            for n in names_str.split(","):
                n = n.strip()
                if n:
                    stmt_names.add(n)

        # Reconciliation
        class_id_match = "YES" if db_class else "NO"
        package_id_match = "YES" if db_package_id == package_id else "NO"
        db_count_match_wl = "YES" if db_count == wl_db_count else "NO"
        db_count_match_v21 = "YES" if db_count == v21_parsed else "NO"

        # Name comparison (DB vs V2.1 statement evidence)
        names_in_db_not_v21 = db_names - stmt_names
        names_in_v21_not_db = stmt_names - db_names

        if db_count == v21_parsed and not names_in_db_not_v21 and not names_in_v21_not_db:
            name_match = "EXACT"
        elif db_count == v21_parsed:
            name_match = "COUNT_MATCH_NAMES_DIFFER"
        elif db_count < v21_parsed:
            name_match = "DB_HAS_FEWER"
        else:
            name_match = "DB_HAS_MORE"

        results.append({
            "class_id": class_id,
            "class_name": class_name,
            "source_tree": source_tree,
            "source_path": source_path,
            "package_id": package_id,
            "db_class_found": class_id_match,
            "db_class_name": db_class_name,
            "db_package_id": db_package_id,
            "package_id_match": package_id_match,
            "db_source_file": db_source_file,
            "wl_db_property_count": wl_db_count,
            "db_property_count": db_count,
            "db_count_match_worklist": db_count_match_wl,
            "v21_parsed_count": v21_parsed,
            "db_count_match_v21": db_count_match_v21,
            "v21_stmt_names_count": len(stmt_names),
            "name_match": name_match,
            "names_in_db_not_v21": ";".join(sorted(names_in_db_not_v21)[:20]),
            "names_in_v21_not_db": ";".join(sorted(names_in_v21_not_db)[:20]),
            "names_in_db_not_v21_count": len(names_in_db_not_v21),
            "names_in_v21_not_db_count": len(names_in_v21_not_db),
        })

    conn.close()

    # Write CSV
    out_csv = os.path.join(BASE, "34_batch01_database_property_reconciliation.csv")
    fieldnames = [
        "class_id", "class_name", "source_tree", "source_path", "package_id",
        "db_class_found", "db_class_name", "db_package_id", "package_id_match",
        "db_source_file",
        "wl_db_property_count", "db_property_count", "db_count_match_worklist",
        "v21_parsed_count", "db_count_match_v21",
        "v21_stmt_names_count", "name_match",
        "names_in_db_not_v21_count", "names_in_v21_not_db_count",
        "names_in_db_not_v21", "names_in_v21_not_db",
    ]
    with open(out_csv, "w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        for r in results:
            writer.writerow(r)
    print(f"Wrote: {out_csv}")

    # Summary
    total = len(results)
    class_found = sum(1 for r in results if r["db_class_found"] == "YES")
    pkg_match = sum(1 for r in results if r["package_id_match"] == "YES")
    count_match_wl = sum(1 for r in results if r["db_count_match_worklist"] == "YES")
    count_match_v21 = sum(1 for r in results if r["db_count_match_v21"] == "YES")
    exact_name = sum(1 for r in results if r["name_match"] == "EXACT")
    count_match_names_differ = sum(1 for r in results if r["name_match"] == "COUNT_MATCH_NAMES_DIFFER")
    db_fewer = sum(1 for r in results if r["name_match"] == "DB_HAS_FEWER")
    db_more = sum(1 for r in results if r["name_match"] == "DB_HAS_MORE")

    print(f"\nTotal files: {total}")
    print(f"Class found in DB: {class_found}")
    print(f"Package ID match: {pkg_match}")
    print(f"DB count matches worklist: {count_match_wl}")
    print(f"DB count matches V2.1: {count_match_v21}")
    print(f"Name match EXACT: {exact_name}")
    print(f"Count match, names differ: {count_match_names_differ}")
    print(f"DB has fewer: {db_fewer}")
    print(f"DB has more: {db_more}")

    # Write report
    report_path = os.path.join(BASE, "35_batch01_database_reconciliation_report.md")
    with open(report_path, "w") as f:
        f.write("# Stage 0D-2A — Batch 01 Database Reconciliation Report\n\n")
        f.write("Date: 2026-11-23\n")
        f.write("Database: `database/postal2_reverse.sqlite3` (read-only, `mode=ro`)\n\n")
        f.write("## 1. Method\n\n")
        f.write("Each of the 74 Batch 01 worklist entries was reconciled against the live database.\n")
        f.write("All joins use `class_id` and `package_id` — never `class_name` alone — to avoid\n")
        f.write("false matches from duplicate class names across packages.\n\n")
        f.write("## 2. Summary\n\n")
        f.write("| Metric | Count |\n")
        f.write("|---|---:|\n")
        f.write(f"| Total files in Batch 01 | {total} |\n")
        f.write(f"| Class found in DB (by class_id) | {class_found} |\n")
        f.write(f"| Package ID matches worklist | {pkg_match} |\n")
        f.write(f"| DB property count matches worklist | {count_match_wl} |\n")
        f.write(f"| DB property count matches V2.1 parsed count | {count_match_v21} |\n")
        f.write(f"| Name match EXACT (count + names) | {exact_name} |\n")
        f.write(f"| Count match, names differ | {count_match_names_differ} |\n")
        f.write(f"| DB has fewer properties than V2.1 | {db_fewer} |\n")
        f.write(f"| DB has more properties than V2.1 | {db_more} |\n\n")

        f.write("## 3. Reconciliation classes\n\n")
        f.write("### 3.1 EXACT match\n\n")
        f.write(f"{exact_name} of {total} files have an exact match: the database property count\n")
        f.write("equals the V2.1 parsed count, and every property name in the database also appears\n")
        f.write("in the V2.1 statement evidence (and vice versa).\n\n")

        if count_match_names_differ > 0:
            f.write("### 3.2 Count match, names differ\n\n")
            f.write(f"{count_match_names_differ} files have matching counts but different name sets.\n")
            f.write("This is expected when the database stores properties from the compiled package\n")
            f.write("(which may use different naming or ordering) while V2.1 parses source declarations.\n\n")
            for r in results:
                if r["name_match"] == "COUNT_MATCH_NAMES_DIFFER":
                    f.write(f"- `{r['class_name']}` ({r['source_tree']}): "
                            f"db={r['db_property_count']} v21={r['v21_parsed_count']} "
                            f"db_only={r['names_in_db_not_v21_count']} v21_only={r['names_in_v21_not_db_count']}\n")

        if db_fewer > 0:
            f.write("\n### 3.3 DB has fewer properties\n\n")
            f.write(f"{db_fewer} files where the database has fewer properties than V2.1 parsed.\n")
            f.write("This is the expected signature of the class-scope truncation defect: the old\n")
            f.write("importer's `find_class_body_end()` misfires, causing it to miss declarations\n")
            f.write("that V2.1 correctly recovers.\n\n")
            for r in results:
                if r["name_match"] == "DB_HAS_FEWER":
                    f.write(f"- `{r['class_name']}` ({r['source_tree']}): "
                            f"db={r['db_property_count']} v21={r['v21_parsed_count']} "
                            f"delta={r['v21_parsed_count'] - r['db_property_count']}\n")

        if db_more > 0:
            f.write("\n### 3.4 DB has more properties\n\n")
            f.write(f"{db_more} files where the database has more properties than V2.1 parsed.\n")
            f.write("This can occur when the compiled package includes inherited or compiler-generated\n")
            f.write("properties not present as explicit `var` declarations in the source.\n\n")
            for r in results:
                if r["name_match"] == "DB_HAS_MORE":
                    f.write(f"- `{r['class_name']}` ({r['source_tree']}): "
                            f"db={r['db_property_count']} v21={r['v21_parsed_count']} "
                            f"delta={r['db_property_count'] - r['v21_parsed_count']}\n")

        f.write("\n## 4. Integrity\n\n")
        f.write("- Database opened in read-only mode (`file:...?mode=ro`).\n")
        f.write("- No INSERT, UPDATE, or DELETE statements executed.\n")
        f.write("- All joins use `class_id` (integer primary key) and `package_id` (text).\n")
        f.write("- No join by `class_name` alone was performed.\n")
        f.write("- Source files were not modified.\n")

    print(f"Wrote: {report_path}")


if __name__ == "__main__":
    main()
