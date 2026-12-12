#!/usr/bin/env python3
"""
Create consolidated per-class CSV for Batch 07 (like 179_batch07_parsed_properties.csv)
from the JSON output (178_batch07_parsed_properties.json) and struct member evidence (181).
"""
import csv
import json
import re
from pathlib import Path
from collections import defaultdict

STAGE0D_DIR = Path("analysis/phase2d/property_recovery/stage0d")

JSON_PATH = STAGE0D_DIR / "178_batch07_parsed_properties.json"
STRUCT_PATH = STAGE0D_DIR / "181_batch07_struct_member_evidence.csv"
WORKLIST_PATH = STAGE0D_DIR / "174_batch07_worklist.csv"
CSV_SUMMARY_PATH = STAGE0D_DIR / "179_batch07_parsed_properties.csv"
OUTPUT_CSV = STAGE0D_DIR / "182_batch07_consolidated_properties.csv"


def extract_member_name(declaration: str) -> str | None:
    """Extract member name from a UnrealScript var declaration.
    Strips C-style comments first, then extracts the identifier before ';' or '['.
    """
    # Strip // comments
    core = re.split(r'//', declaration)[0]
    # Remove trailing semicolon and whitespace
    core = core.strip().rstrip(';')
    if not core:
        return None
    parts = core.split()
    if len(parts) < 2:
        return None
    # Last token is the name (possibly with array brackets)
    member_name = parts[-1].split('[')[0]
    return member_name


def main():
    print("=== Creating Batch 07 Consolidated Properties CSV ===\n")

    # Load JSON results
    with open(JSON_PATH, 'r', encoding='utf-8') as f:
        json_results = json.load(f)

    # Load struct member evidence
    struct_members_by_class = defaultdict(lambda: defaultdict(set))
    with open(STRUCT_PATH, 'r', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            class_id = row['class_id']
            source_tree = row['source_tree']
            declaration = row['declaration']
            member_name = extract_member_name(declaration)
            if member_name:
                struct_members_by_class[class_id][source_tree].add(member_name)

    # Load worklist for batch_id
    worklist = {}
    with open(WORKLIST_PATH, 'r', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            worklist[row['class_id']] = row

    # Group JSON results by class_id
    by_class = defaultdict(list)
    for result in json_results:
        class_id = result['class_id']
        by_class[class_id].append(result)

    # Build consolidated rows
    consolidated_rows = []

    for class_id, results in by_class.items():
        class_name = results[0]['class_name']
        package_name = results[0]['package_name']
        worklist_row = worklist.get(class_id, {})

        # Separate by source tree
        stp_result = None
        kizoky_result = None
        for r in results:
            if r['source_tree'] == 'STP':
                stp_result = r
            elif r['source_tree'] == 'Kizoky':
                kizoky_result = r

        # Determine primary tree
        primary_tree_name = 'STP'
        for r in results:
            if r.get('is_primary'):
                primary_tree_name = r['source_tree']
                break

        # Get source paths from worklist row
        stp_source_path = worklist_row.get('available_stp_paths', '').strip()
        kizoky_source_path = worklist_row.get('available_kizoky_paths', '').strip()

        # Extract class-level property names (excluding struct members)
        def extract_class_level_names(result):
            if not result:
                return []
            names = []
            for stmt in result.get('statements', []):
                if stmt.get('status') == 'PARSED':
                    for name in stmt.get('names', []):
                        names.append(name)
            return names

        stp_names = extract_class_level_names(stp_result)
        kizoky_names = extract_class_level_names(kizoky_result)

        # Get struct members for this class
        stp_struct_members = struct_members_by_class.get(class_id, {}).get('STP', set())
        kizoky_struct_members = struct_members_by_class.get(class_id, {}).get('Kizoky', set())

        # Filter out struct members from class-level names
        stp_class_only = [n for n in stp_names if n not in stp_struct_members]
        kizoky_class_only = [n for n in kizoky_names if n not in kizoky_struct_members]

        # Total parsed
        stp_parsed_total = len(stp_names)
        kizoky_parsed_total = len(kizoky_names)

        # Class-level counts
        stp_class_count = len(stp_class_only)
        kizoky_class_count = len(kizoky_class_only)

        # Struct member counts
        stp_struct_count = len(stp_struct_members)
        kizoky_struct_count = len(kizoky_struct_members)

        # V2.1 totals (using primary tree)
        if primary_tree_name == 'STP':
            v21_parsed_total = stp_parsed_total
            v21_class_level_count = stp_class_count
            v21_struct_member_count = stp_struct_count
            v21_class_level_names = '|'.join(sorted(stp_class_only))
            v21_struct_member_names = '|'.join(sorted(stp_struct_members))
        else:
            v21_parsed_total = kizoky_parsed_total
            v21_class_level_count = kizoky_class_count
            v21_struct_member_count = kizoky_struct_count
            v21_class_level_names = '|'.join(sorted(kizoky_class_only))
            v21_struct_member_names = '|'.join(sorted(kizoky_struct_members))

        # Status strings
        stp_status = f"class={class_name}; parsed={stp_parsed_total}; unparsed=0; names={len(stp_names)}" if stp_result else "NOT_PARSED"
        kizoky_status = f"class={class_name}; parsed={kizoky_parsed_total}; unparsed=0; names={len(kizoky_names)}" if kizoky_result else "NOT_PARSED"

        consolidated_rows.append({
            'batch_id': 'B07',
            'class_id': class_id,
            'package_name': package_name,
            'class_name': class_name,
            'stp_source': stp_source_path if stp_result else '',
            'kizoky_source': kizoky_source_path if kizoky_result else '',
            'stp_parsed_count': stp_parsed_total,
            'kizoky_parsed_count': kizoky_parsed_total,
            'stp_status': stp_status,
            'kizoky_status': kizoky_status,
            'primary_tree': primary_tree_name,
            'v21_parsed_total': v21_parsed_total,
            'v21_class_level_count': v21_class_level_count,
            'v21_struct_member_count': v21_struct_member_count,
            'v21_class_level_names': v21_class_level_names,
            'v21_struct_member_names': v21_struct_member_names,
        })

    # Sort by class_id
    consolidated_rows.sort(key=lambda x: int(x['class_id']))

    # Write output
    fieldnames = [
        'batch_id', 'class_id', 'package_name', 'class_name',
        'stp_source', 'kizoky_source', 'stp_parsed_count', 'kizoky_parsed_count',
        'stp_status', 'kizoky_status', 'primary_tree',
        'v21_parsed_total', 'v21_class_level_count', 'v21_struct_member_count',
        'v21_class_level_names', 'v21_struct_member_names'
    ]

    with open(OUTPUT_CSV, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(consolidated_rows)

    print(f"Wrote {len(consolidated_rows)} rows to {OUTPUT_CSV}")

    # Print summary
    total_stp = sum(r['stp_parsed_count'] for r in consolidated_rows)
    total_kizoky = sum(r['kizoky_parsed_count'] for r in consolidated_rows)
    total_v21 = sum(r['v21_parsed_total'] for r in consolidated_rows)
    total_class = sum(r['v21_class_level_count'] for r in consolidated_rows)
    total_struct = sum(r['v21_struct_member_count'] for r in consolidated_rows)

    print(f"\nSummary:")
    print(f"  Total STP parsed: {total_stp}")
    print(f"  Total Kizoky parsed: {total_kizoky}")
    print(f"  Total V2.1 parsed (primary): {total_v21}")
    print(f"  Total V2.1 class-level: {total_class}")
    print(f"  Total V2.1 struct members: {total_struct}")


if __name__ == '__main__':
    main()