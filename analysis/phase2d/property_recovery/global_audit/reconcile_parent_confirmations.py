#!/usr/bin/env python3
"""
Reconcile historical parent confirmations from batch-specific reports
against the global audit master ledger.

Historical reports claim:
- Batch 02: 8 PARENT_DECLARED_CONFIRMED
- Batch 03: 10 PARENT_DECLARED_CONFIRMED
- Batch 04: 3 PARENT_DECLARED_CONFIRMED
- Batch 05: 7 PARENT_DECLARED_CONFIRMED
Total claimed: 28

Global audit reports: 14 PARENT_DECLARED_CONFIRMED

This script inspects the original evidence and determines the correct classification
for each of the 28 historical records.
"""

import csv
import sqlite3
from pathlib import Path
from collections import defaultdict

WORKSPACE = Path("/agent_data/Projects/postal_rebuilt")
DB_PATH = WORKSPACE / "database" / "postal2_reverse.sqlite3"
STP_DIR = WORKSPACE / "ref" / "v1407-stp"
KIZOKY_DIR = WORKSPACE / "ref" / "v1407-kizoky"

# Original batch evidence files
BATCH_FILES = {
    'Batch 02': WORKSPACE / "analysis" / "phase2d" / "property_recovery" / "stage0d" / "73_batch02_surplus_attribution.csv",
    'Batch 03': WORKSPACE / "analysis" / "phase2d" / "property_recovery" / "stage0d" / "113_batch03_surplus_attribution.csv",
    'Batch 04': WORKSPACE / "analysis" / "phase2d" / "property_recovery" / "stage0d" / "142_batch04_surplus_attribution.csv",
    'Batch 05': WORKSPACE / "analysis" / "phase2d" / "property_recovery" / "stage0d" / "160_batch05_surplus_attribution.csv",
}

# Known historical parent confirmation records (class_id, property_name) from batch reports
# These need to be matched against the global ledger
HISTORICAL_PARENT_RECORDS = [
    # Batch 02: 8 records (placeholder - will be extracted from actual files)
    # Batch 03: 10 records
    # Batch 04: 3 records
    # Batch 05: 7 records
]

def main():
    conn = sqlite3.connect(DB_PATH)
    cur = conn.cursor()
    
    # Load the global master ledger
    ledger = {}
    ledger_path = WORKSPACE / "analysis" / "phase2d" / "property_recovery" / "global_audit" / "global_audit_master_ledger.csv"
    with open(ledger_path, 'r', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            key = (int(row['class_id']), row['property_name'])
            ledger[key] = {
                'class_id': int(row['class_id']),
                'class_name': row['class_name'],
                'property_name': row['property_name'],
                'batch': row['batch'],
                'primary_attribution': row['primary_attribution'],
                'evidence_notes': row['evidence_notes'],
                'db_class_parent': row['db_class_parent']
            }
    
    print(f"Loaded {len(ledger)} rows from global master ledger")
    
    # For each historical batch file, find records classified as PARENT_DECLARED_CONFIRMED
    historical_findings = []
    
    for batch_name, filepath in BATCH_FILES.items():
        if not filepath.exists():
            print(f"  {batch_name} file not found: {filepath}")
            continue
            
        print(f"\n=== Processing {batch_name} ===")
        with open(filepath, 'r', encoding='utf-8') as f:
            reader = csv.DictReader(f)
            batch_parent_records = []
            for row in reader:
                prop_name = row['property_name']
                class_id = int(row['class_id'])
                class_name = row['class_name']
                hist_label = row.get('primary_attribution', row.get('attribution_category', ''))
                
                # Check if this record was historically classified as PARENT_DECLARED_CONFIRMED
                if hist_label == 'PARENT_DECLARED_CONFIRMED' or 'parent' in str(row.get('attribution', '')).lower():
                    # Look up in global ledger
                    ledger_key = (class_id, prop_name)
                    if ledger_key in ledger:
                        gl = ledger[ledger_key]
                        # Check global classification
                        global_class = gl['primary_attribution']
                        
                        # Check DB for parent class
                        cur.execute("SELECT package_id, class_name FROM classes WHERE class_id=?", (class_id,))
                        class_row = cur.fetchone()
                        pkg_id = class_row[0] if class_row else None
                        
                        cur.execute("SELECT property_name, property_type, property_flags FROM properties WHERE class_id=? AND property_name=?", (class_id, prop_name))
                        prop_row = cur.fetchone()
                        
                        # Check if property has a parent class association in DB
                        cur.execute("SELECT parent_class_name FROM classes WHERE class_id=?", (class_id,))
                        parent_row = cur.fetchone()
                        
                        batch_parent_records.append({
                            'batch': batch_name,
                            'class_id': class_id,
                            'class_name': class_name,
                            'property_name': prop_name,
                            'historical_classification': hist_label,
                            'global_classification': global_class,
                            'db_package_id': pkg_id,
                            'db_parent_class': parent_row[0] if parent_row else None,
                            'db_property_type': prop_row[1] if prop_row else None,
                            'evidence_notes': gl['evidence_notes']
                        })
                        
                        historical_findings.append({
                            'batch': batch_name,
                            'class_id': class_id,
                            'property_name': prop_name,
                            'historical': hist_label,
                            'global': global_class,
                            'match_same': hist_label == global_class,
                        })
                    else:
                        print(f"  WARNING: {class_id}/{prop_name} not in global ledger")
            
            print(f"  Found {len(batch_parent_records)} historically PARENT_DECLARED_CONFIRMED records")
    
    # Analyze results
    print(f"\n=== Reconciliation Summary ===")
    total_historical = len(historical_findings)
    same_classification = sum(1 for f in historical_findings if f['match_same'])
    downgraded = sum(1 for f in historical_findings if f['historical'] != f['global'] and f['global'] != 'UNEXPLAINED')
    upgraded = sum(1 for f in historical_findings if f['global'] == 'PARENT_DECLARED_CONFIRMED' and f['historical'] != 'PARENT_DECLARED_CONFIRMED')
    unchanged_not_parent = sum(1 for f in historical_findings if f['match_same'] and f['historical'] != 'PARENT_DECLARED_CONFIRMED')
    
    print(f"Total historical PARENT_DECLARED_CONFIRMED records examined: {total_historical}")
    print(f"  Same classification (retained): {same_classification}")
    print(f"  Downgraded (global not parent): {downgraded}")
    print(f"  Upgraded to parent: {upgraded}")
    print(f"  Unchanged but not parent: {unchanged_not_parent}")
    print(f"  Global PARENT_DECLARED_CONFIRMED total: {sum(1 for f in historical_findings if f['global'] == 'PARENT_DECLARED_CONFIRMED')}")
    
    # Show details of changes
    print(f"\n=== Classification Change Details ===")
    for f in historical_findings:
        if f['match_same']:
            print(f"  {f['batch']:8s} {f['class_id']:4d}/{f['property_name']:20s}: {f['historical']:30s} -> {f['global']:30s} (RETAINED)")
        elif f['global'] == 'PARENT_DECLARED_CONFIRMED' and f['historical'] != 'PARENT_DECLARED_CONFIRMED':
            print(f"  {f['batch']:8s} {f['class_id']:4d}/{f['property_name']:20s}: {f['historical']:30s} -> {f['global']:30s} (UPGRADED)")
        elif f['historical'] == 'PARENT_DECLARED_CONFIRMED' and f['global'] != 'PARENT_DECLARED_CONFIRMED':
            print(f"  {f['batch']:8s} {f['class_id']:4d}/{f['property_name']:20s}: {f['historical']:30s} -> {f['global']:30s} (DOWNGRADED)")
        else:
            print(f"  {f['batch']:8s} {f['class_id']:4d}/{f['property_name']:20s}: {f['historical']:30s} -> {f['global']:30s} (CHANGED)")
    
    conn.close()

if __name__ == '__main__':
    main()