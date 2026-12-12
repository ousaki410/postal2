#!/usr/bin/env python3
import csv
from pathlib import Path

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')

def analyze():
    # 1. Read 47
    with open(STAGE0D_DIR / '47_batch01_classification_row_audit.csv', 'r', encoding='utf-8') as f:
        rows_47 = list(csv.DictReader(f))
    
    struct_47 = [r for r in rows_47 if r['sub_category'] == 'STRUCT_MEMBER']
    comment_47 = [r for r in rows_47 if r['sub_category'] == 'COMMENT_BASED']
    parent_47 = [r for r in rows_47 if r['classification'] == 'PARENT_DECLARED']
    alt_47 = [r for r in rows_47 if r['classification'] == 'SOURCE_TREE_ALTERNATIVE']
    
    print(f"47 Total: {len(rows_47)}")
    print(f"47 STRUCT_MEMBER: {len(struct_47)}")
    print(f"47 COMMENT_BASED: {len(comment_47)}")
    print(f"47 PARENT_DECLARED: {len(parent_47)}")
    print(f"47 SOURCE_TREE_ALTERNATIVE: {len(alt_47)}")

    # 2. Read 48
    with open(STAGE0D_DIR / '48_batch01_struct_member_inventory.csv', 'r', encoding='utf-8') as f:
        rows_48 = list(csv.DictReader(f))
    print(f"48 Total Data Rows: {len(rows_48)}")

    # Check unique keys in 47 struct
    unique_prop_47 = set(r['property_name'] for r in struct_47)
    unique_class_prop_47 = set((r['class_id'], r['property_name']) for r in struct_47)
    unique_db_id_47 = set(r['db_property_id'] for r in struct_47)

    print(f"47 Struct Unique Property Names: {len(unique_prop_47)}")
    print(f"47 Struct Unique (class_id, property_name): {len(unique_class_prop_47)}")
    print(f"47 Struct Unique db_property_id: {len(unique_db_id_47)}")

    # Check unique keys in 48
    unique_prop_48 = set(r['property_name'] for r in rows_48)
    unique_class_prop_48 = set((r['class_id'], r['property_name']) for r in rows_48)
    
    print(f"48 Unique Property Names: {len(unique_prop_48)}")
    print(f"48 Unique (class_id, property_name): {len(unique_class_prop_48)}")

    # Compare 39 (DB Surplus detail)
    with open(STAGE0D_DIR / '39_batch01_db_surplus_detail.csv', 'r', encoding='utf-8') as f:
        rows_39 = list(csv.DictReader(f))
    
    print(f"\n39 Total Rows: {len(rows_39)}")
    db_ids_39 = [r['db_property_id'] for r in rows_39]
    unique_db_ids_39 = set(db_ids_39)
    prop_names_39 = [r['property_name'] for r in rows_39]
    unique_prop_names_39 = set(prop_names_39)
    
    print(f"39 Unique db_property_id: {len(unique_db_ids_39)}")
    print(f"39 Unique property_name: {len(unique_prop_names_39)}")
    
    # Count frequency of property_names in 39
    from collections import Counter
    prop_counts = Counter(prop_names_39)
    multi_props = {k: v for k, v in prop_counts.items() if v > 1}
    print(f"39 Property names appearing >1 time: {len(multi_props)} names, total rows = {sum(multi_props.values())}")
    print(f"Unique names = {len(prop_counts)}, single occurrence = {len(prop_counts) - len(multi_props)}, multi occurrence total = {sum(multi_props.values())}")
    
    # Check db_property_id uniqueness across 39
    db_id_counts = Counter(db_ids_39)
    multi_db_ids = {k: v for k, v in db_id_counts.items() if v > 1}
    print(f"39 db_property_id appearing >1 time: {len(multi_db_ids)}")

    # Reconcile 161 + 54 = 215
    # Unique property names = 161?
    print(f"Is unique property_name count == 161? {len(unique_prop_names_39)}")
    # Multi occurrence rows = sum(multi_props.values()) = ?
    # Let's see: 161 unique property names + 54 extra occurrences = 215 total rows!
    print(f"161 unique property names + {len(rows_39) - len(unique_prop_names_39)} duplicate occurrences = {len(rows_39)}")

if __name__ == '__main__':
    analyze()
