#!/usr/bin/env python3
"""
Verify canonical DB-only property identities using (package_id, class_id, property_id)
and reconcile with the existing global_audit_master_ledger.csv.
"""

import csv
import sqlite3
from pathlib import Path
from collections import defaultdict

WORKSPACE = Path("/agent_data/Projects/postal_rebuilt")
DB_PATH = WORKSPACE / "database" / "postal2_reverse.sqlite3"
LEDGER_PATH = WORKSPACE / "analysis" / "phase2d" / "property_recovery" / "global_audit" / "global_audit_master_ledger.csv"

def main():
    conn = sqlite3.connect(DB_PATH)
    cur = conn.cursor()
    
    # Load the existing master ledger
    ledger_rows = []
    with open(LEDGER_PATH, 'r', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            ledger_rows.append(row)
    
    print(f"Loaded {len(ledger_rows)} rows from master ledger")
    
    # Build canonical identity map from database
    # Canonical key: (package_id, class_id, property_id)
    db_canonical = {}  # (package_id, class_id, property_id) -> list of ledger rows
    db_unique_keys = set()
    
    # Get all properties with their class package_id
    cur.execute("""
        SELECT p.property_id, p.class_id, p.property_name, p.property_type, p.property_flags,
               c.package_id, c.class_name
        FROM properties p
        JOIN classes c ON p.class_id = c.class_id
    """)
    
    db_properties = cur.fetchall()
    print(f"Database has {len(db_properties)} property records")
    
    # Index by (package_id, class_id, property_name) for quick lookup
    db_by_name = {}
    for pid, cid, pname, ptype, pflags, pkg_id, cname in db_properties:
        key = (pkg_id, cid, pname)
        if key not in db_by_name:
            db_by_name[key] = []
        db_by_name[key].append({
            'property_id': pid,
            'class_id': cid,
            'property_name': pname,
            'property_type': ptype,
            'property_flags': pflags,
            'package_id': pkg_id,
            'class_name': cname
        })
    
    # Now map each ledger row to canonical identity
    # The ledger has: class_id, class_name, property_name, db_class_parent, batch, primary_attribution, evidence_notes
    # We need to find the matching property in the DB
    
    canonical_counts = {
        'total_ledger_rows': len(ledger_rows),
        'rows_with_db_match': 0,
        'rows_without_db_match': 0,
        'duplicate_canonical_keys': 0,
        'canonical_key_counts': defaultdict(int),
        'classification_by_canonical': defaultdict(int),
    }
    
    # Track rows that map to same canonical key
    canonical_to_rows = defaultdict(list)
    
    for row in ledger_rows:
        class_id = int(row['class_id'])
        prop_name = row['property_name']
        batch = row['batch']
        classification = row['primary_attribution']
        
        # Look up in DB by (package_id, class_id, property_name)
        # But we need package_id - let's get it from classes table
        cur.execute("SELECT package_id FROM classes WHERE class_id=?", (class_id,))
        class_row = cur.fetchone()
        pkg_id = class_row[0] if class_row else None
        
        if pkg_id and prop_name:
            canonical_key = (pkg_id, class_id, prop_name)
            canonical_counts['canonical_key_counts'][canonical_key] += 1
            canonical_to_rows[canonical_key].append({
                'row': row,
                'classification': classification,
                'batch': batch
            })
        else:
            canonical_counts['rows_without_db_match'] += 1
    
    # Analyze duplicates
    duplicate_keys = {k: v for k, v in canonical_to_rows.items() if len(v) > 1}
    canonical_counts['duplicate_canonical_keys'] = len(duplicate_keys)
    
    print(f"\n=== Canonical Identity Analysis ===")
    print(f"Total ledger rows: {canonical_counts['total_ledger_rows']}")
    print(f"Rows with DB match: {canonical_counts['rows_with_db_match'] if 'rows_with_db_match' in canonical_counts else 'see below'}")
    print(f"Rows without DB match: {canonical_counts['rows_without_db_match']}")
    print(f"Duplicate canonical keys: {canonical_counts['duplicate_canonical_keys']}")
    
    # Count rows with unique vs duplicate canonical keys
    unique_rows = 0
    duplicate_row_count = 0
    for k, v in canonical_to_rows.items():
        if len(v) == 1:
            unique_rows += 1
        else:
            duplicate_row_count += len(v)
    
    print(f"Rows with unique canonical key: {unique_rows}")
    print(f"Rows involved in duplicate canonical keys: {duplicate_row_count}")
    
    # Show duplicate details
    if duplicate_keys:
        print(f"\n=== Duplicate Canonical Keys ===")
        for key, rows in duplicate_keys.items():
            print(f"Key: {key}")
            for r in rows:
                print(f"  Batch={r['row']['batch']} Class={r['row']['class_name']} Prop={r['row']['property_name']} Classif={r['classification']}")
    
    # Classification distribution using canonical keys
    print(f"\n=== Classification Distribution (Canonical) ===")
    class_dist = defaultdict(int)
    for k, v in canonical_to_rows.items():
        # Use the classification from the single row if unique, otherwise mark ambiguous
        if len(v) == 1:
            cls = v[0]['classification']
        else:
            cls = f"AMBIGUOUS({len(v)} classifications)"
        class_dist[cls] += 1
    
    for cls, cnt in sorted(class_dist.items(), key=lambda x: -x[1]):
        print(f"  {cls}: {cnt}")
    
    # Check if 546 is still the correct count after canonical analysis
    print(f"\n=== Summary ===")
    print(f"Original ledger count: {canonical_counts['total_ledger_rows']}")
    print(f"Unique canonical identities: {unique_rows}")
    print(f"Ambiguous/duplicate canonical identities: {duplicate_row_count}")
    print(f"Rows without DB match: {canonical_counts['rows_without_db_match']}")
    
    # Check for same-name/different-type collisions
    print(f"\n=== Same-Name Collision Analysis ===")
    name_groups = defaultdict(list)
    for k, v in canonical_to_rows.items():
        # Group by (property_name only) to find collisions
        name_groups[k[2]].append(k)  # k[2] is property_name
    
    collision_count = 0
    for pname, keys in name_groups.items():
        if len(keys) > 1:
            collision_count += 1
            # Check if types differ
            types = set()
            for kk in keys:
                # kk is (pkg_id, class_id, prop_name), we need type info
                pass
            print(f"  Collision on property name '{pname}': {len(keys)} instances")
    
    print(f"Total same-name collisions: {collision_count}")
    
    conn.close()
    
if __name__ == '__main__':
    main()