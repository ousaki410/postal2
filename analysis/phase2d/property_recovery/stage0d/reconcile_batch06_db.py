#!/usr/bin/env python3
"""
Step 7: Compare V2.1 parsed properties against original DB for Batch 06.

For each class:
- v21_names: class-level properties parsed from source (struct members excluded)
- db_names: properties in database
- Compute: exact matches, DB surplus (DB has more), V21 surplus (V21 has more)

Writes deliverable 170 (per-class reconciliation) and 171 (per-property detail).
"""
import csv
import re
import sqlite3
from pathlib import Path
from collections import Counter

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')
DB_PATH = '/agent_data/Projects/postal_rebuilt/database/postal2_reverse.sqlite3'


def open_db():
    return sqlite3.connect(f"file:{DB_PATH}?mode=ro", uri=True)


def extract_member_name(declaration: str) -> str | None:
    """Extract member name from a UnrealScript var declaration.
    Strips C-style comments first, then extracts the identifier before ';' or '['.
    """
    core = re.split(r'//', declaration)[0]
    core = core.strip().rstrip(';')
    if not core:
        return None
    parts = core.split()
    if len(parts) < 2:
        return None
    return parts[-1].split('[')[0]


def query_db_properties(conn, class_id):
    cursor = conn.execute(
        "SELECT property_id, property_name, property_type, property_flags, raw_declaration "
        "FROM properties WHERE class_id = ? ORDER BY property_name",
        (class_id,)
    )
    return [{
        'property_id': r[0],
        'property_name': r[1],
        'property_type': r[2],
        'property_flags': r[3],
        'raw_declaration': r[4],
    } for r in cursor.fetchall()]


def query_db_class(conn, class_id):
    cursor = conn.execute(
        "SELECT class_id, package_id, class_name, parent_class_name, full_path "
        "FROM classes WHERE class_id = ?",
        (class_id,)
    )
    r = cursor.fetchone()
    if not r:
        return None
    return {
        'class_id': r[0],
        'package_id': r[1],
        'class_name': r[2],
        'parent_class_name': r[3],
        'full_path': r[4],
    }


def main():
    # Load parsed properties (deliverable 169)
    with open(STAGE0D_DIR / '169_batch06_consolidated_properties.csv', 'r', encoding='utf-8') as f:
        parsed = {r['class_id']: r for r in csv.DictReader(f)}

    # Load struct member evidence (deliverable 168)
    struct_member_set = set()
    with open(STAGE0D_DIR / '168_batch06_struct_member_evidence.csv', 'r', encoding='utf-8') as f:
        for r in csv.DictReader(f):
            declaration = r['declaration']
            member_name = extract_member_name(declaration)
            if member_name:
                struct_member_set.add((r['class_id'], r['source_tree'], member_name))

    conn = open_db()

    class_summary = []
    property_detail = []

    for class_id, p in parsed.items():
        db_class = query_db_class(conn, class_id)
        db_props = query_db_properties(conn, class_id)

        db_names = [dp['property_name'] for dp in db_props]
        db_name_set = set(db_names)

        # V2.1 class-level names
        v21_names_str = p.get('v21_class_level_names', '')
        v21_names = [n for n in v21_names_str.split('|') if n] if v21_names_str else []
        v21_name_set = set(v21_names)

        # Struct members (excluded from class-level comparison)
        struct_members = [sm for sm in v21_names if sm in set(
            s[2] for s in struct_member_set if s[0] == class_id
        )]

        # Class-level V2.1 names (excluding struct members)
        v21_class_only = [n for n in v21_names if n not in set(struct_members)]
        v21_class_set = set(v21_class_only)

        # Comparison
        exact_match = v21_class_set & db_name_set
        db_surplus = db_name_set - v21_class_set  # In DB but not in V2.1 class-level
        v21_surplus = v21_class_set - db_name_set  # In V2.1 but not in DB

        # Determine reconciliation status
        if len(exact_match) == len(db_name_set) and len(exact_match) == len(v21_class_set):
            status = 'EXACT_MATCH'
        elif len(db_surplus) > 0 and len(v21_surplus) == 0:
            status = 'DB_HAS_SURPLUS'
        elif len(v21_surplus) > 0 and len(db_surplus) == 0:
            status = 'V21_HAS_SURPLUS'
        elif len(db_surplus) > 0 and len(v21_surplus) > 0:
            status = 'BOTH_DIFFER'
        else:
            status = 'BOTH_EMPTY'

        class_summary.append({
            'class_id': class_id,
            'package_name': p['package_name'],
            'class_name': p['class_name'],
            'parent_class_name': db_class['parent_class_name'] if db_class else '',
            'primary_tree': p['primary_tree'],
            'db_property_count': len(db_names),
            'v21_class_level_count': len(v21_class_only),
            'v21_struct_member_count': len(struct_members),
            'exact_match_count': len(exact_match),
            'db_surplus_count': len(db_surplus),
            'v21_surplus_count': len(v21_surplus),
            'reconciliation_status': status,
            'db_surplus_names': '|'.join(sorted(db_surplus)),
            'v21_surplus_names': '|'.join(sorted(v21_surplus)),
            'struct_member_names': '|'.join(sorted(struct_members)),
        })

        # Property-level detail
        all_names = db_name_set | v21_class_set | set(struct_members)
        for pname in sorted(all_names):
            in_db = pname in db_name_set
            in_v21_class = pname in v21_class_set
            in_struct = pname in set(struct_members)

            # Determine per-property classification
            if in_db and in_v21_class:
                cls = 'MATCH'
            elif in_db and in_struct:
                cls = 'DB_MATCHES_STRUCT_MEMBER'
            elif in_db and not in_v21_class and not in_struct:
                cls = 'DB_ONLY_UNEXPLAINED'
            elif in_v21_class and not in_db:
                cls = 'V21_ONLY_UNEXPLAINED'
            elif in_struct and not in_db:
                cls = 'STRUCT_MEMBER_ONLY'
            else:
                cls = 'OTHER'

            property_detail.append({
                'class_id': class_id,
                'class_name': p['class_name'],
                'property_name': pname,
                'in_database': 'Y' if in_db else 'N',
                'in_v21_class_level': 'Y' if in_v21_class else 'N',
                'in_struct_member': 'Y' if in_struct else 'N',
                'classification': cls,
            })

    conn.close()

    # Write deliverable 170: per-class reconciliation
    fieldnames_170 = [
        'class_id', 'package_name', 'class_name', 'parent_class_name',
        'primary_tree', 'db_property_count', 'v21_class_level_count',
        'v21_struct_member_count', 'exact_match_count', 'db_surplus_count',
        'v21_surplus_count', 'reconciliation_status',
        'db_surplus_names', 'v21_surplus_names', 'struct_member_names'
    ]

    out_170 = STAGE0D_DIR / '170_batch06_db_reconciliation.csv'
    with open(out_170, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_170)
        writer.writeheader()
        writer.writerows(class_summary)

    print(f"Wrote deliverable 170: {out_170} ({len(class_summary)} rows)")

    # Write deliverable 171: per-property detail
    fieldnames_171 = [
        'class_id', 'class_name', 'property_name',
        'in_database', 'in_v21_class_level', 'in_struct_member', 'classification'
    ]

    out_171 = STAGE0D_DIR / '171_batch06_property_detail.csv'
    with open(out_171, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_171)
        writer.writeheader()
        writer.writerows(property_detail)

    print(f"Wrote deliverable 171: {out_171} ({len(property_detail)} rows)")

    # Summary statistics
    status_counts = Counter(c['reconciliation_status'] for c in class_summary)
    print(f"\nReconciliation status distribution: {dict(status_counts)}")

    total_db = sum(c['db_property_count'] for c in class_summary)
    total_v21 = sum(c['v21_class_level_count'] for c in class_summary)
    total_match = sum(c['exact_match_count'] for c in class_summary)
    total_db_surplus = sum(c['db_surplus_count'] for c in class_summary)
    total_v21_surplus = sum(c['v21_surplus_count'] for c in class_summary)

    print(f"\nTotal DB properties: {total_db}")
    print(f"Total V2.1 class-level properties: {total_v21}")
    print(f"Total exact matches: {total_match}")
    print(f"Total DB surplus: {total_db_surplus}")
    print(f"Total V2.1 surplus: {total_v21_surplus}")

    # Property-level classification counts
    cls_counts = Counter(p['classification'] for p in property_detail)
    print(f"\nProperty-level classification: {dict(cls_counts)}")

    # Print per-class details
    print("\nPer-class reconciliation:")
    for c in class_summary:
        print(f"  {c['class_id']} {c['class_name']}: DB={c['db_property_count']} V21={c['v21_class_level_count']} "
              f"exact={c['exact_match_count']} db_surplus={c['db_surplus_count']} v21_surplus={c['v21_surplus_count']} "
              f"status={c['reconciliation_status']}")


if __name__ == '__main__':
    main()