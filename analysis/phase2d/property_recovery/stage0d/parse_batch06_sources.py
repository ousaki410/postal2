#!/usr/bin/env python3
"""
Batch 06 Source Parsing with Parser V2.1
Parse all reference source files for the 50 selected classes.
"""
import csv
import json
import sys
import os
import importlib.util
from pathlib import Path

# Add parser_v2 to path
PARSER_V2_DIR = Path("analysis/phase2d/property_recovery/stage0d/parser_v2")
sys.path.insert(0, str(PARSER_V2_DIR))

# Import the parser module directly
spec = importlib.util.spec_from_file_location("pilot_var_parser_v2_1", PARSER_V2_DIR / "12_pilot_var_parser_v2_1.py")
parser_module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(parser_module)
analyse_file = parser_module.analyse_file

STAGE0D_DIR = Path("analysis/phase2d/property_recovery/stage0d")
REF_RESOLUTION_PATH = STAGE0D_DIR / "164_batch06_source_resolution.csv"
WORKLIST_PATH = STAGE0D_DIR / "161_batch06_worklist.csv"

OUTPUT_JSON = STAGE0D_DIR / "165_batch06_parsed_properties.json"
OUTPUT_CSV = STAGE0D_DIR / "166_batch06_parsed_properties.csv"
OUTPUT_STATEMENTS = STAGE0D_DIR / "167_batch06_statement_evidence.csv"
OUTPUT_STRUCTS = STAGE0D_DIR / "168_batch06_struct_member_evidence.csv"


def detect_struct_members(src_text):
    """Extract struct member declarations from source text.
    Only detects actual 'struct' blocks, not class body variables."""
    import re
    struct_members = []
    lines = src_text.split('\n')
    in_struct = False
    struct_name = None
    for i, line in enumerate(lines):
        stripped = line.strip()
        if stripped.startswith('struct '):
            parts = stripped.split()
            if len(parts) >= 2:
                struct_name = parts[1].rstrip('{')
                in_struct = True
        elif stripped == '}' and in_struct:
            in_struct = False
            struct_name = None
        elif in_struct and struct_name and stripped and not stripped.startswith('//'):
            if 'var' in stripped or stripped[0].isupper():
                struct_members.append({
                    'struct_name': struct_name,
                    'line': i + 1,
                    'declaration': stripped
                })
    return struct_members


def extract_all_names_from_result(result):
    """Extract all property names from parser result including multi-name declarations."""
    names = []
    for stmt in result.get('statements', []):
        if stmt.get('status') == 'PARSED':
            for name in stmt.get('names', []):
                names.append(name)
    return names


def main():
    print("=== Batch 06 Source Parsing with Parser V2.1 ===\n")
    
    # Load reference resolution
    resolutions = {}
    with open(REF_RESOLUTION_PATH, 'r', newline='', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            resolutions[row['class_id']] = row
    
    # Load worklist for db_property_count
    worklist = {}
    with open(WORKLIST_PATH, 'r', newline='', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            worklist[row['class_id']] = row
    
    all_results = []
    csv_rows = []
    statement_rows = []
    struct_rows = []
    
    total_files = 0
    parsed_files = 0
    
    for class_id, res in resolutions.items():
        class_name = res['class_name']
        package_name = res['package_name']
        primary_tree = res['primary_tree']
        resolution = res['resolution']
        
        # Determine which files to parse
        files_to_parse = []
        if res['stp_exists'].strip().lower() == 'true':
            files_to_parse.append(('STP', res['stp_path']))
        if res['kizoky_exists'].strip().lower() == 'true':
            files_to_parse.append(('Kizoky', res['kizoky_path']))
        
        for tree_name, source_path in files_to_parse:
            total_files += 1
            print(f"  Parsing {class_name} from {tree_name} ({source_path})...")
            
            try:
                result = analyse_file(source_path, class_name)
                parsed_files += 1
                
                # Add metadata
                result['class_id'] = class_id
                result['class_name'] = class_name
                result['package_name'] = package_name
                result['source_tree'] = tree_name
                result['source_path'] = source_path
                result['is_primary'] = (tree_name == primary_tree)
                
                all_results.append(result)
                
                # CSV summary row
                prop_count = len([s for s in result.get('statements', []) if s.get('status') == 'PARSED'])
                all_names = extract_all_names_from_result(result)
                source_text = result.get('decode_result', {}).text if hasattr(result.get('decode_result', {}), 'text') else ''
                struct_member_count = len(detect_struct_members(source_text))
                
                csv_rows.append({
                    'class_id': class_id,
                    'class_name': class_name,
                    'package_name': package_name,
                    'source_tree': tree_name,
                    'source_path': source_path,
                    'is_primary': tree_name == primary_tree,
                    'declaration_count': prop_count,
                    'unique_property_names': len(set(all_names)),
                    'struct_member_count': struct_member_count,
                    'db_property_count': worklist.get(class_id, {}).get('db_property_count', ''),
                })
                
                # Statement-level evidence
                for stmt in result.get('statements', []):
                    if stmt.get('status') == 'PARSED':
                        for name in stmt.get('names', []):
                            statement_rows.append({
                                'class_id': class_id,
                                'class_name': class_name,
                                'source_tree': tree_name,
                                'source_path': source_path,
                                'property_name': name,
                                'property_type': stmt.get('normalized_type', ''),
                                'modifiers': ' '.join(stmt.get('modifiers', [])),
                                'array_dim': json.dumps(stmt.get('array_dims', {})),
                                'line_start': stmt.get('start_line', ''),
                                'line_end': stmt.get('end_line', ''),
                                'is_struct_member': False,
                                'struct_name': '',
                                'declaration_text': stmt.get('raw_statement', ''),
                            })
                
                # Struct member evidence
                struct_members = detect_struct_members(source_text)
                for sm in struct_members:
                    struct_rows.append({
                        'class_id': class_id,
                        'class_name': class_name,
                        'source_tree': tree_name,
                        'source_path': source_path,
                        'struct_name': sm['struct_name'],
                        'line': sm['line'],
                        'declaration': sm['declaration'],
                    })
                
                print(f"    -> {prop_count} declarations, {len(set(all_names))} unique names, {struct_member_count} struct members")
                
            except Exception as e:
                import traceback
                print(f"    ERROR: {e}")
                traceback.print_exc()
                csv_rows.append({
                    'class_id': class_id,
                    'class_name': class_name,
                    'package_name': package_name,
                    'source_tree': tree_name,
                    'source_path': source_path,
                    'is_primary': tree_name == primary_tree,
                    'declaration_count': 0,
                    'unique_property_names': 0,
                    'struct_member_count': 0,
                    'db_property_count': worklist.get(class_id, {}).get('db_property_count', ''),
                    'error': str(e),
                })
    
    # Write JSON output
    with open(OUTPUT_JSON, 'w', encoding='utf-8') as f:
        json.dump(all_results, f, indent=2, ensure_ascii=False, default=lambda o: o.value if hasattr(o, 'value') else str(o))
    print(f"\nJSON written to: {OUTPUT_JSON}")
    
    # Write CSV summary
    fieldnames = ['class_id', 'class_name', 'package_name', 'source_tree', 'source_path', 
                  'is_primary', 'declaration_count', 'unique_property_names', 
                  'struct_member_count', 'db_property_count', 'error']
    with open(OUTPUT_CSV, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        for row in csv_rows:
            writer.writerow(row)
    print(f"CSV summary written to: {OUTPUT_CSV} ({len(csv_rows)} rows)")
    
    # Write statement evidence
    stmt_fields = ['class_id', 'class_name', 'source_tree', 'source_path', 'property_name',
                   'property_type', 'modifiers', 'array_dim', 'line_start', 'line_end',
                   'is_struct_member', 'struct_name', 'declaration_text']
    with open(OUTPUT_STATEMENTS, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=stmt_fields)
        writer.writeheader()
        writer.writerows(statement_rows)
    print(f"Statement evidence written to: {OUTPUT_STATEMENTS} ({len(statement_rows)} rows)")
    
    # Write struct member evidence
    struct_fields = ['class_id', 'class_name', 'source_tree', 'source_path', 
                     'struct_name', 'line', 'declaration']
    with open(OUTPUT_STRUCTS, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=struct_fields)
        writer.writeheader()
        writer.writerows(struct_rows)
    print(f"Struct member evidence written to: {OUTPUT_STRUCTS} ({len(struct_rows)} rows)")
    
    print(f"\n=== Summary ===")
    print(f"  Classes processed: {len(resolutions)}")
    print(f"  Files parsed: {parsed_files}/{total_files}")
    print(f"  Total declarations: {sum(r['declaration_count'] for r in csv_rows if 'declaration_count' in r)}")
    print(f"  Total statement evidence rows: {len(statement_rows)}")
    print(f"  Total struct member rows: {len(struct_rows)}")


if __name__ == "__main__":
    main()