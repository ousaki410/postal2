#!/usr/bin/env python3
"""
Batch 04 Source-Tree Resolution
Determine STP/Kizoky availability for each of the 50 classes in the worklist.
"""
import csv
from pathlib import Path

STAGE0D_DIR = Path("analysis/phase2d/property_recovery/stage0d")
WORKLIST_PATH = STAGE0D_DIR / "131_batch04_worklist.csv"
OUTPUT_PATH = STAGE0D_DIR / "133_batch04_reference_resolution.csv"

def check_source_exists(rel_path):
    """Check if a source file exists."""
    return Path(rel_path).exists()

def main():
    print("=== Batch 04 Source-Tree Resolution ===\n")
    
    results = []
    
    with open(WORKLIST_PATH, 'r', newline='', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            class_id = row['class_id']
            package_name = row['package_name']
            class_name = row['class_name']
            stp_path = row['available_stp_paths'].strip()
            kizoky_path = row['available_kizoky_paths'].strip()
            
            stp_exists = check_source_exists(stp_path) if stp_path else False
            kizoky_exists = check_source_exists(kizoky_path) if kizoky_path else False
            
            if stp_exists and kizoky_exists:
                resolution = "BOTH_TREES"
                primary_tree = "STP"  # Historical importer rule: STP first, Kizoky fallback
            elif stp_exists:
                resolution = "STP_ONLY"
                primary_tree = "STP"
            elif kizoky_exists:
                resolution = "KIZOKY_ONLY"
                primary_tree = "Kizoky"
            else:
                resolution = "NEITHER_TREE"
                primary_tree = "NONE"
            
            results.append({
                'class_id': class_id,
                'package_id': row['package_id'],
                'package_name': package_name,
                'class_name': class_name,
                'stp_path': stp_path,
                'stp_exists': stp_exists,
                'kizoky_path': kizoky_path,
                'kizoky_exists': kizoky_exists,
                'resolution': resolution,
                'primary_tree': primary_tree,
                'reference_candidate_status': row['reference_candidate_status'],
            })
            
            print(f"  {class_name} (class_id={class_id}): {resolution} -> primary={primary_tree}")
    
    # Write output
    fieldnames = ['class_id', 'package_id', 'package_name', 'class_name', 
                  'stp_path', 'stp_exists', 'kizoky_path', 'kizoky_exists',
                  'resolution', 'primary_tree', 'reference_candidate_status']
    
    with open(OUTPUT_PATH, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(results)
    
    # Summary
    counts = {}
    for r in results:
        counts[r['resolution']] = counts.get(r['resolution'], 0) + 1
    
    print(f"\n=== Summary ===")
    for k, v in sorted(counts.items()):
        print(f"  {k}: {v}")
    print(f"  Total: {len(results)}")
    print(f"\nOutput written to: {OUTPUT_PATH}")

if __name__ == "__main__":
    main()