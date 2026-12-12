#!/usr/bin/env python3
"""
Step 3: Select Batch 02 deterministically from remaining population.

Target:
- ~50 new V5100 class identities
- Max 100 unique source-file instances
- Multiple packages
- Both source trees (STP and Kizoky)
- Varying DB property counts
- Deterministic stratified selection
"""
import csv
from pathlib import Path
from collections import defaultdict, Counter

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')

def main():
    # Load remaining population manifest
    with open(STAGE0D_DIR / '65_remaining_property_class_manifest.csv', 'r', encoding='utf-8') as f:
        rows = list(csv.DictReader(f))
    
    print(f"Total remaining classes: {len(rows)}")
    
    # Group by package and reference status for stratification
    by_package = defaultdict(list)
    for r in rows:
        by_package[r['package_name']].append(r)
    
    print(f"Packages: {len(by_package)}")
    for pkg, cls_list in sorted(by_package.items()):
        ref_counts = Counter(r['reference_candidate_status'] for r in cls_list)
        print(f"  {pkg}: {len(cls_list)} classes, ref={dict(ref_counts)}")
    
    # Deterministic selection strategy:
    # 1. Sort packages by name
    # 2. Within each package, sort by reference_candidate_status priority (BOTH_TREES > STP_ONLY > KIZOKY_ONLY)
    # 3. Then by db_property_count descending (to get variety)
    # 4. Then by class_id ascending
    # 5. Select up to N classes per package, ensuring total ~50 and source files <= 100
    
    ref_priority = {'BOTH_TREES': 0, 'STP_ONLY': 1, 'KIZOKY_ONLY': 2, 'NO_SOURCE_FOUND': 3}
    
    # Sort all rows deterministically
    sorted_rows = sorted(rows, key=lambda r: (
        r['package_name'],
        ref_priority.get(r['reference_candidate_status'], 99),
        -int(r['db_property_count']),
        int(r['class_id'])
    ))
    
    # Select classes ensuring diversity across packages
    selected = []
    selected_packages = set()
    source_file_count = 0
    max_classes = 50
    max_source_files = 100
    max_classes_per_package = 3  # Limit per package for diversity
    
    # Group by package for round-robin selection
    by_package = defaultdict(list)
    for r in sorted_rows:
        by_package[r['package_name']].append(r)
    
    # Round-robin across packages
    package_names = sorted(by_package.keys())
    package_index = 0
    
    while len(selected) < max_classes and package_index < len(package_names):
        pkg_name = package_names[package_index]
        pkg_classes = by_package[pkg_name]
        
        # Try to select from this package
        for r in pkg_classes:
            if len(selected) >= max_classes:
                break
            
            # Count source files this class would add
            stp_paths = r['available_stp_paths'].split('|') if r['available_stp_paths'] else []
            kizoky_paths = r['available_kizoky_paths'].split('|') if r['available_kizoky_paths'] else []
            new_files = len(stp_paths) + len(kizoky_paths)
            
            if source_file_count + new_files > max_source_files:
                continue
            
            # Check if we've already selected max classes from this package
            pkg_selected = sum(1 for s in selected if s['package_name'] == pkg_name)
            if pkg_selected >= max_classes_per_package:
                continue
            
            selected.append(r)
            selected_packages.add(r['package_name'])
            source_file_count += new_files
        
        package_index += 1
    
    print(f"\nSelected {len(selected)} classes from {len(selected_packages)} packages")
    print(f"Total source files: {source_file_count}")
    
    # Package distribution
    pkg_counts = Counter(r['package_name'] for r in selected)
    print(f"Package distribution: {dict(pkg_counts)}")
    
    # Reference status distribution
    ref_counts = Counter(r['reference_candidate_status'] for r in selected)
    print(f"Reference status: {dict(ref_counts)}")
    
    # DB property count distribution
    prop_counts = Counter(int(r['db_property_count']) for r in selected)
    print(f"DB property counts: {dict(sorted(prop_counts.items()))}")
    
    # Write deliverable 64
    fieldnames = [
        'batch_id', 'class_id', 'package_id', 'package_name', 'class_name',
        'database_property_count', 'inferred_historical_tree',
        'stp_candidate_paths', 'kizoky_candidate_paths',
        'source_identity_status', 'sample_selection_reason'
    ]
    
    worklist_rows = []
    for r in selected:
        stp_paths = r['available_stp_paths'].split('|') if r['available_stp_paths'] else []
        kizoky_paths = r['available_kizoky_paths'].split('|') if r['available_kizoky_paths'] else []
        
        # Determine source identity status
        if r['reference_candidate_status'] == 'BOTH_TREES':
            src_status = 'UNIQUE_BOTH_TREES'
        elif r['reference_candidate_status'] == 'STP_ONLY':
            src_status = 'UNIQUE_STP_ONLY'
        elif r['reference_candidate_status'] == 'KIZOKY_ONLY':
            src_status = 'UNIQUE_KIZOKY_ONLY'
        else:
            src_status = 'NO_SOURCE'
        
        reason = 'stratified by package=' + r['package_name'] + ', ref=' + r['reference_candidate_status'] + ', prop_count=' + r['db_property_count'] + ', class_id=' + r['class_id']
        
        worklist_rows.append({
            'batch_id': 'B02',
            'class_id': r['class_id'],
            'package_id': r['package_id'],
            'package_name': r['package_name'],
            'class_name': r['class_name'],
            'database_property_count': r['db_property_count'],
            'inferred_historical_tree': r['inferred_historical_source_tree'],
            'stp_candidate_paths': '|'.join(stp_paths),
            'kizoky_candidate_paths': '|'.join(kizoky_paths),
            'source_identity_status': src_status,
            'sample_selection_reason': reason
        })
    
    out_file = STAGE0D_DIR / '64_batch02_worklist.csv'
    with open(out_file, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(worklist_rows)
    
    print(f"\nWrote deliverable 64: {out_file} ({len(worklist_rows)} rows)")
    
    # Also save the excluded classes for the remaining manifest
    selected_ids = set((r['class_id'], r['package_id']) for r in selected)
    
    # Update the remaining manifest to mark these as assigned to B02
    for r in rows:
        if (r['class_id'], r['package_id']) in selected_ids:
            r['assigned_batch'] = 'B02'
        else:
            r['assigned_batch'] = 'PENDING'
    
    # Rewrite 65 with assigned_batch column
    fieldnames_65 = [
        'class_id', 'package_id', 'package_name', 'class_name',
        'db_property_count', 'distinct_db_property_count',
        'reference_candidate_status', 'available_stp_paths', 'available_kizoky_paths',
        'inferred_historical_source_tree', 'source_provenance_status',
        'assigned_batch'
    ]
    
    with open(STAGE0D_DIR / '65_remaining_property_class_manifest.csv', 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_65)
        writer.writeheader()
        writer.writerows(rows)
    
    print(f"Updated deliverable 65 with assigned_batch column")
    
    # Print first 10 selected for verification
    print("\nFirst 10 selected:")
    for r in worklist_rows[:10]:
        print(f"  {r['class_id']} {r['package_name']}/{r['class_name']} props={r['database_property_count']} ref={r['source_identity_status']}")

if __name__ == '__main__':
    main()