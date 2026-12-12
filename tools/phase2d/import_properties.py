#!/usr/bin/env python3
"""Phase 2D: Import properties (var declarations) from reference .uc class files.

Extracts `var NameType VariableName;` declarations from reference class .uc files
and populates the properties table with provenance.

Run: python3 tools/phase2d/import_properties.py [--db path]
"""
import json
import argparse
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from db import Database

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
REF_ROOT_DIRS = [
    os.path.join(ROOT, "ref/v1407-stp"),
    os.path.join(ROOT, "ref/v1407-kizoky"),
]


def build_ref_index(ref_roots):
    """Build a mapping: class_name -> file path, scanning each reference tree once.

    Reference layout is <root>/<Package>/Classes/<Class>.uc.
    Earlier roots take precedence (v1407-stp before v1407-kizoky).
    """
    index = {}
    for ref_root in ref_roots:
        if not os.path.isdir(ref_root):
            continue
        for dirpath, _dirnames, filenames in os.walk(ref_root):
            if os.path.basename(dirpath) != "Classes":
                continue
            for fn in filenames:
                if fn.endswith(".uc"):
                    cls = fn[:-3]
                    index.setdefault(cls, os.path.join(dirpath, fn))
    return index


VAR_RE = re.compile(
    r"^\s*var\b"
    r"(?:\s*\([^)]*\))?"            # optional editor group: var(DisplayName)
    r"((?:\s+(?:private|protected|public|const|config|globalconfig|localized|"
    r"transient|native|noexport|editconst|editinline|edfindable|deprecated|"
    r"input|export|init|travel|duplicatetransient))*)"  # flags
    r"\s+([A-Za-z_][A-Za-z0-9_]*)"    # type
    r"(?:\s*<[^>]*>)?"                # optional template args
    r"\s+([A-Za-z_][A-Za-z0-9_]*)"    # first variable name
    r"(?:\s*\[[^\]]*\])?"            # optional array suffix
    r"\s*;",
    re.IGNORECASE,
)


def extract_props_from_uc(content):
    """Extract var declarations from UnrealScript class source.

    Handles `var`, `var(Group)`, modifier flags, arrays, and multiple names
    on one line (`var int A, B;`).
    """
    props = []
    for line in content.splitlines():
        stripped = line.strip()
        if not stripped.lower().startswith("var"):
            continue
        m = VAR_RE.match(stripped)
        if not m:
            continue
        flags = " ".join(m.group(1).split()).lower() or None
        var_type = m.group(2)
        first_name = m.group(3)
        # Split trailing names after the first one: "var int A, B, C;"
        rest = stripped[m.end(3):]
        names = [first_name]
        for part in rest.split(","):
            part = part.strip().rstrip(";").strip()
            part = re.sub(r"\[[^\]]*\]", "", part).strip()
            if re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", part):
                names.append(part)
        for name in names:
            props.append({"var_type": var_type, "var_name": name, "flags": flags})
    return props


def find_uc_for_class(cls_name, ref_dirs):
    """Search for a .uc file defining this class in the reference trees."""
    for ref_dir in ref_dirs:
        for dirpath, dirnames, filenames in os.walk(ref_dir):
            for fn in filenames:
                if fn == f"{cls_name}.uc":
                    return os.path.join(dirpath, fn)
    return None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--db", default=os.path.join(ROOT, "database/postal2_reverse.sqlite3"))
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    db = Database(args.db)
    print(f"DB: {args.db}")
    print(f"Migration: {db.verify_migration()} | Integrity: {db.integrity_check()}")

    # Get class index: (package_id, class_name) -> class_id
    class_index = {}
    for cid, cname, pkg in db.conn.execute(
        "SELECT class_id, class_name, package_id FROM classes"
    ).fetchall():
        class_index[(pkg, cname)] = cid

    print(f"Loaded {len(class_index)} classes from DB")

    ref_dirs = REF_ROOT_DIRS
    ref_index = build_ref_index(ref_dirs)
    print(f"Reference index: {len(ref_index)} class files across {len(ref_dirs)} trees")

    extracted = 0
    inserted = 0

    with db.transaction():
        for (pkg_id, cname), class_id in class_index.items():
            fp = ref_index.get(cname)
            if fp is None:
                continue

            try:
                with open(fp, errors="replace") as fh:
                    uc_content = fh.read()
            except Exception:
                continue

            props = extract_props_from_uc(uc_content)
            if not props:
                continue

            extracted += 1
            for prop in props:
                db.upsert(
                    "properties",
                    {
                        "class_id": class_id,
                        "property_name": prop["var_name"],
                        "property_type": prop["var_type"],
                        "property_flags": prop["flags"],
                        "raw_declaration": f"var {prop['var_type']} {prop['var_name']};",
                        "extraction_status": "ok",
                    },
                    unique_cols=["class_id", "property_name"],
                    update_cols=["property_type", "property_flags", "raw_declaration"],
                    commit=False,
                )
                inserted += 1

    db.conn.commit()

    # Verify
    n = db.conn.execute("SELECT COUNT(*) FROM properties").fetchone()[0]
    print(f"\nProperties: {n} records (from {extracted} classes with var declarations; {inserted} upserts)")

    # Sample
    print("\nSample properties:")
    for r in db.conn.execute(
        "SELECT property_name, property_type, class_id FROM properties LIMIT 10"
    ).fetchall():
        cname = db.conn.execute(
            "SELECT class_name FROM classes WHERE class_id=?", (r[2],)
        ).fetchone()
        cname = cname[0] if cname else "?"
        print(f"  {cname}.{r[0]}: {r[1]}")

    print(f"\nIntegrity: {db.integrity_check()}")
    db.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())