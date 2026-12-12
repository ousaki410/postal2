#!/usr/bin/env python3
"""
Step 2: Establish the remaining population of V5100 classes with property rows.

Query database/postal2_reverse.sqlite3 in read-only mode:
- All classes having at least one property row in properties table
- Exclude the exact Batch 01 class identities (50 unique class_ids)
- Build the remaining population manifest (expected ~1,059 classes)
"""
import sqlite3
import csv
import json
from pathlib import Path
from collections import defaultdict, Counter

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')
PARSER_V2_DIR = STAGE0D_DIR / 'parser_v2'
DB_PATH = Path('/agent_data/Projects/postal_rebuilt/database/postal2_reverse.sqlite3')
REF_INDEX_PATH = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/.work/ref_index.json')

def get_b01_class_ids():
    """Get exact Batch 01 class identities."""
    with open(PARSER_V2_DIR / '18_batch01_74_revalidation_worklist.csv', 'r', encoding='utf-8') as f:
        rows = list(csv.DictReader(f))
    return set(r['class_id'] for r in rows)

def main():
    b01_ids = get_b01_class_ids()
    print(f"Batch 01 excluded class_ids: {len(b01_ids)}")

    # Load reference index
    with open(REF_INDEX_PATH, 'r', encoding='utf-8') as f:
        ref_index = json.load(f)
    # ref_index structure: {"v1407-stp": {class_name: [{"pkg": "...", "rel": "..."}]}, "v1407-kizoky": {...}}
    
    # Build flat lookup: class_name -> list of (tree, path)
    flat_ref_index = defaultdict(list)
    for tree_name, classes in ref_index.items():
        for class_name, entries in classes.items():
            for entry in entries:
                path = f"ref/{tree_name}/{entry['rel']}"
                flat_ref_index[class_name].append((tree_name, path))
    
    ref_index = flat_ref_index

    # Connect to database in read-only mode
    conn = sqlite3.connect(f"file:{DB_PATH}?mode=ro", uri=True)
    cursor = conn.cursor()

    # Query all classes with at least one property
    query = """
    SELECT
        c.class_id,
        c.package_id,
        pkg.internal_package_name as package_name,
        c.class_name,
        COUNT(p.property_id) as db_property_count,
        COUNT(DISTINCT p.property_name) as distinct_db_property_count
    FROM classes c
    JOIN packages pkg ON c.package_id = pkg.package_id
    JOIN properties p ON p.class_id = c.class_id
    GROUP BY c.class_id, c.package_id, pkg.internal_package_name, c.class_name
    ORDER BY pkg.internal_package_name, c.class_id
    """
    
    cursor.execute(query)
    all_classes_with_props = cursor.fetchall()
    print(f"Total V5100 classes with at least one property row: {len(all_classes_with_props)}")

    # Separate into Batch 01 and Remaining
    b01_classes = []
    remaining_classes = []
    
    for row in all_classes_with_props:
        cid, pkg_id, pkg_name, cname, prop_cnt, dist_prop_cnt = row
        cid_str = str(cid)
        if cid_str in b01_ids:
            b01_classes.append(row)
        else:
            remaining_classes.append(row)

    print(f"Batch 01 matched in DB: {len(b01_classes)}")
    print(f"Remaining population count: {len(remaining_classes)}")

    # Check total classes in database overall (with or without properties)
    cursor.execute("SELECT COUNT(*) FROM classes")
    total_db_classes = cursor.fetchone()[0]
    print(f"Total classes in database: {total_db_classes}")

    # Build manifest rows for remaining population
    manifest_rows = []
    
    for row in remaining_classes:
        cid, pkg_id, pkg_name, cname, prop_cnt, dist_prop_cnt = row
        
        # Check available source paths from ref_index
        # ref_index now maps class_name -> list of (tree, path)
        paths = ref_index.get(cname, [])
        stp_paths = [p for t, p in paths if 'v1407-stp' in p]
        kizoky_paths = [p for t, p in paths if 'v1407-kizoky' in p]
        
        has_stp = len(stp_paths) > 0
        has_kizoky = len(kizoky_paths) > 0
        
        if has_stp and has_kizoky:
            ref_status = 'BOTH_TREES'
        elif has_stp:
            ref_status = 'STP_ONLY'
        elif has_kizoky:
            ref_status = 'KIZOKY_ONLY'
        else:
            ref_status = 'NO_SOURCE_FOUND'

        # Infer historical source tree
        # STP candidate preferred if present, otherwise Kizoky
        if has_stp:
            inferred_tree = 'STP'
        elif has_kizoky:
            inferred_tree = 'Kizoky'
        else:
            inferred_tree = 'UNKNOWN'
            
        manifest_rows.append({
            'class_id': cid,
            'package_id': pkg_id,
            'package_name': pkg_name,
            'class_name': cname,
            'db_property_count': prop_cnt,
            'distinct_db_property_count': dist_prop_cnt,
            'reference_candidate_status': ref_status,
            'available_stp_paths': '|'.join(stp_paths),
            'available_kizoky_paths': '|'.join(kizoky_paths),
            'inferred_historical_source_tree': inferred_tree,
            'source_provenance_status': 'INFERRED' if inferred_tree != 'UNKNOWN' else 'UNKNOWN',
        })

    # Save deliverable 65
    fieldnames = [
        'class_id', 'package_id', 'package_name', 'class_name',
        'db_property_count', 'distinct_db_property_count',
        'reference_candidate_status', 'available_stp_paths', 'available_kizoky_paths',
        'inferred_historical_source_tree', 'source_provenance_status'
    ]
    
    out_file = STAGE0D_DIR / '65_remaining_property_class_manifest.csv'
    with open(out_file, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(manifest_rows)
        
    print(f"Wrote deliverable 65: {out_file} ({len(manifest_rows)} rows)")
    
    # Print summary statistics
    pkg_counts = Counter(r['package_name'] for r in manifest_rows)
    ref_counts = Counter(r['reference_candidate_status'] for r in manifest_rows)
    print(f"\nRemaining packages: {len(pkg_counts)}")
    print(f"Reference candidate status distribution: {dict(ref_counts)}")

if __name__ == '__main__':
    main()
