#!/usr/bin/env python3
"""
Step 4: Resolve reference sources independently for Batch 02.

For each class in the worklist, verify the actual source file paths
from both STP and Kizoky reference trees.
"""
import csv
import json
from pathlib import Path

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')
REF_INDEX_PATH = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/.work/ref_index.json')

def main():
    # Load ref_index
    with open(REF_INDEX_PATH, 'r') as f:
        ref_index = json.load(f)
    
    # Build flat lookup: class_name -> {stp: [paths], kizoky: [paths]}
    flat_lookup = {}
    for tree_name, tree_data in ref_index.items():
        for class_name, entries in tree_data.items():
            if class_name not in flat_lookup:
                flat_lookup[class_name] = {'stp': [], 'kizoky': []}
            for entry in entries:
                # The 'rel' field already contains the full relative path from the tree root
                rel = entry.get('rel', '')
                full_path = f"ref/{tree_name}/{rel}"
                if tree_name == 'v1407-stp':
                    flat_lookup[class_name]['stp'].append(full_path)
                elif tree_name == 'v1407-kizoky':
                    flat_lookup[class_name]['kizoky'].append(full_path)
    
    # Load worklist
    with open(STAGE0D_DIR / '64_batch02_worklist.csv', 'r', encoding='utf-8') as f:
        worklist = list(csv.DictReader(f))
    
    # Resolve each class
    resolved_rows = []
    for w in worklist:
        class_name = w['class_name']
        lookup = flat_lookup.get(class_name, {'stp': [], 'kizoky': []})
        
        stp_paths = lookup['stp']
        kizoky_paths = lookup['kizoky']
        
        # Verify files exist
        stp_exist = [p for p in stp_paths if Path(p).exists()]
        kizoky_exist = [p for p in kizoky_paths if Path(p).exists()]
        
        # Determine resolution status
        if stp_exist and kizoky_exist:
            resolution_status = 'BOTH_TREES_VERIFIED'
        elif stp_exist:
            resolution_status = 'STP_ONLY_VERIFIED'
        elif kizoky_exist:
            resolution_status = 'KIZOKY_ONLY_VERIFIED'
        else:
            resolution_status = 'NO_SOURCE_VERIFIED'
        
        resolved_rows.append({
            'batch_id': w['batch_id'],
            'class_id': w['class_id'],
            'package_name': w['package_name'],
            'class_name': class_name,
            'stp_candidate_paths': '|'.join(stp_paths),
            'kizoky_candidate_paths': '|'.join(kizoky_paths),
            'stp_verified_paths': '|'.join(stp_exist),
            'kizoky_verified_paths': '|'.join(kizoky_exist),
            'resolution_status': resolution_status,
            'stp_file_count': len(stp_exist),
            'kizoky_file_count': len(kizoky_exist),
        })
    
    # Write deliverable 66
    fieldnames = [
        'batch_id', 'class_id', 'package_name', 'class_name',
        'stp_candidate_paths', 'kizoky_candidate_paths',
        'stp_verified_paths', 'kizoky_verified_paths',
        'resolution_status', 'stp_file_count', 'kizoky_file_count'
    ]
    
    out_file = STAGE0D_DIR / '66_batch02_reference_resolution.csv'
    with open(out_file, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(resolved_rows)
    
    print(f"Wrote deliverable 66: {out_file} ({len(resolved_rows)} rows)")
    
    # Summary
    from collections import Counter
    status_counts = Counter(r['resolution_status'] for r in resolved_rows)
    print(f"Resolution status: {dict(status_counts)}")
    
    # Print first 10
    print("\nFirst 10 resolved:")
    for r in resolved_rows[:10]:
        print(f"  {r['class_id']} {r['package_name']}/{r['class_name']} -> {r['resolution_status']} (stp={r['stp_file_count']}, kizoky={r['kizoky_file_count']})")

if __name__ == '__main__':
    main()