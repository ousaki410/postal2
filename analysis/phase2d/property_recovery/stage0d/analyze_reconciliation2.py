#!/usr/bin/env python3
import csv
from pathlib import Path
from collections import Counter, defaultdict

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')
PARSER_V2_DIR = STAGE0D_DIR / 'parser_v2'

def analyze():
    # Read 39
    with open(STAGE0D_DIR / '39_batch01_db_surplus_detail.csv', 'r', encoding='utf-8') as f:
        rows_39 = list(csv.DictReader(f))
    
    print("=== 39 columns ===")
    print(list(rows_39[0].keys()))
    
    # Group by db_property_id
    by_db_id = defaultdict(list)
    for r in rows_39:
        by_db_id[r['db_property_id']].append(r)
    
    dup_ids = {k: v for k, v in by_db_id.items() if len(v) > 1}
    print(f"\nDuplicate db_property_ids: {len(dup_ids)}")
    
    # Show first 5 duplicate groups
    for i, (dbid, rows) in enumerate(sorted(dup_ids.items(), key=lambda x: -len(x[1]))[:8]):
        print(f"\n--- db_property_id {dbid} ({len(rows)} rows) ---")
        for r in rows:
            print(f"  class={r['class_name']}({r['class_id']}) prop={r['property_name']} tree={r.get('source_tree','?')} path={r.get('source_path','?')[:60]} classif={r.get('classification','?')}")
    
    # Check source_tree distribution
    tree_counts = Counter(r.get('source_tree', '?') for r in rows_39)
    print(f"\n39 source_tree distribution: {dict(tree_counts)}")
    
    # Check: are duplicates due to STP vs kizoky?
    dup_trees = Counter()
    for dbid, rows in dup_ids.items():
        trees = tuple(sorted(set(r.get('source_tree', '?') for r in rows)))
        dup_trees[trees] += 1
    print(f"Dup groups by tree combo: {dict(dup_trees)}")
    
    # Check classification of dup rows
    dup_classif = Counter()
    for dbid, rows in dup_ids.items():
        for r in rows:
            dup_classif[r.get('classification', '?')] += 1
    print(f"Dup rows classification: {dict(dup_classif)}")
    
    # 43/74 metric: read 54
    with open(STAGE0D_DIR / '54_batch01_worklist_identity_summary.csv', 'r', encoding='utf-8') as f:
        rows_54 = list(csv.DictReader(f))
    print(f"\n=== 54: {len(rows_54)} rows ===")
    match_counts = Counter(r['match'] for r in rows_54)
    print(f"54 match distribution: {dict(match_counts)}")
    
    # Read 34 database reconciliation
    with open(PARSER_V2_DIR / '34_batch01_database_reconciliation.csv', 'r', encoding='utf-8') as f:
        rows_34 = list(csv.DictReader(f))
    print(f"\n=== 34: {len(rows_34)} rows ===")
    print("34 columns:", list(rows_34[0].keys()))
    match_counts_34 = Counter(r.get('match_status', r.get('match', '?')) for r in rows_34)
    print(f"34 match distribution: {dict(match_counts_34)}")
    
    # Read 40 class summary
    with open(STAGE0D_DIR / '40_batch01_db_surplus_class_summary.csv', 'r', encoding='utf-8') as f:
        rows_40 = list(csv.DictReader(f))
    print(f"\n=== 40: {len(rows_40)} rows ===")
    print("40 columns:", list(rows_40[0].keys()))
    classes_with_surplus = set(r['class_name'] for r in rows_40 if r.get('db_only_count', '0') not in ('0', ''))
    print(f"40 classes with db_only > 0: {len(classes_with_surplus)}")

if __name__ == '__main__':
    analyze()
