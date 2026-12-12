#!/usr/bin/env python3
"""
Step 5+6: Parse selected sources using Parser V2.1 and separate Struct members.

For each class in the Batch 02 worklist:
- Parse both STP and Kizoky source files using Parser V2.1
- Extract all variable declarations (properties)
- Track struct members separately from class-level properties
- Write detailed statement-level evidence
"""
import csv
import json
import sys
import os
import re
from pathlib import Path

# Load parser V2.1
import importlib.util
spec = importlib.util.spec_from_file_location(
    "parser_v2_1",
    "/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py"
)
parser_mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(parser_mod)
analyse_file = parser_mod.analyse_file
decode_source = parser_mod.decode_source
mask_comments_and_strings = parser_mod.mask_comments_and_strings

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')
WORKLIST_PATH = STAGE0D_DIR / '64_batch02_worklist.csv'
REF_RESOLUTION_PATH = STAGE0D_DIR / '66_batch02_reference_resolution.csv'
DB_PATH = '/agent_data/Projects/postal_rebuilt/database/postal2_reverse.sqlite3'

VAR_RE = re.compile(r'^var\s*(?:\([^)]*\))?\s*(?:\w+\s+)*(\w+)', re.I)

def detect_struct_members(src_text):
    """Detect struct member variable names by scanning for struct blocks."""
    struct_members = set()
    in_struct = False
    brace_depth = 0
    
    for line in src_text.splitlines():
        stripped = line.strip()
        
        # Detect struct declaration
        if re.match(r'^struct\s+', stripped, re.I):
            in_struct = True
            brace_depth = 0
            # Check if struct opens on same line
            if '{' in stripped:
                brace_depth = stripped.count('{') - stripped.count('}')
                if brace_depth <= 0:
                    in_struct = False
            continue
        
        if in_struct:
            brace_depth += stripped.count('{') - stripped.count('}')
            if brace_depth <= 0 and '}' in stripped:
                in_struct = False
                continue
            
            # Check for var declarations inside struct
            if stripped.lower().startswith('var'):
                m = VAR_RE.match(stripped)
                if m:
                    name = m.group(1)
                    struct_members.add(name)
                    # Also check for multi-var declarations
                    rest = stripped[m.end(1):]
                    for part in rest.split(','):
                        part = part.strip().rstrip(';').strip()
                        part = re.sub(r'\[[^\]]*\]', '', part).strip()
                        if part and re.match(r'^\w+$', part):
                            struct_members.add(part)
    
    return struct_members

def extract_all_names_from_result(result):
    """Extract all property names from a parser result."""
    names = []
    if not result or result.get('status') in ('DECODE_FAILED', 'ERROR', 'UNSUPPORTED_BRACED_CLASS', 'NO_CLASS_DECLARATION'):
        return names, []
    
    statements = result.get('statements', [])
    stmt_details = []
    
    for s in statements:
        if s.get('status') == 'PARSED':
            s_names = s.get('names', [])
            names.extend(s_names)
            stmt_details.append({
                'start_line': s.get('start_line', 0),
                'end_line': s.get('end_line', 0),
                'raw_type': s.get('raw_type', ''),
                'names': '|'.join(s_names),
                'status': s.get('status', ''),
                'raw_statement': s.get('raw_statement', '')[:200],
            })
    
    return names, stmt_details

def query_db_properties(class_id):
    """Query database for properties of a class."""
    import sqlite3
    conn = sqlite3.connect(f"file:{DB_PATH}?mode=ro", uri=True)
    cursor = conn.execute(
        "SELECT property_name, property_type, property_flags, raw_declaration FROM properties WHERE class_id = ? ORDER BY property_name",
        (class_id,)
    )
    props = [{'property_name': r[0], 'property_type': r[1], 'property_flags': r[2], 'raw_declaration': r[3]} for r in cursor.fetchall()]
    conn.close()
    return props

def main():
    # Load worklist
    with open(WORKLIST_PATH, 'r', encoding='utf-8') as f:
        worklist = list(csv.DictReader(f))
    
    # Load reference resolution for verified paths
    with open(REF_RESOLUTION_PATH, 'r', encoding='utf-8') as f:
        ref_resolution = {r['class_id']: r for r in csv.DictReader(f)}
    
    # Track parsed results
    parsed_results = []
    statement_evidence = []
    struct_member_evidence = []
    
    for w in worklist:
        class_id = w['class_id']
        package_name = w['package_name']
        class_name = w['class_name']
        
        # Get verified paths from reference resolution
        ref = ref_resolution.get(class_id, {})
        stp_path = ref.get('stp_verified_paths', '')
        kizoky_path = ref.get('kizoky_verified_paths', '')
        
        # Parse STP file if exists
        stp_result = None
        stp_props = []
        stp_stmts = []
        stp_struct_members = set()
        
        if stp_path and os.path.exists(stp_path):
            try:
                stp_result = analyse_file(stp_path, class_name)
                stp_props, stp_stmts = extract_all_names_from_result(stp_result)
                
                # Detect struct members
                decode_res = decode_source(stp_path)
                if decode_res.decode_status != parser_mod.DecodeStatus.DECODE_FAILED:
                    stp_struct_members = detect_struct_members(decode_res.text)
            except Exception as e:
                stp_result = {'status': f'ERROR: {e}'}
        
        # Parse Kizoky file if exists
        kizoky_result = None
        kizoky_props = []
        kizoky_stmts = []
        kizoky_struct_members = set()
        
        if kizoky_path and os.path.exists(kizoky_path):
            try:
                kizoky_result = analyse_file(kizoky_path, class_name)
                kizoky_props, kizoky_stmts = extract_all_names_from_result(kizoky_result)
                
                # Detect struct members
                decode_res = decode_source(kizoky_path)
                if decode_res.decode_status != parser_mod.DecodeStatus.DECODE_FAILED:
                    kizoky_struct_members = detect_struct_members(decode_res.text)
            except Exception as e:
                kizoky_result = {'status': f'ERROR: {e}'}
        
        # Determine which tree to use as primary (prefer the one with more properties)
        if kizoky_props and stp_props:
            if len(kizoky_props) >= len(stp_props):
                primary_tree = 'kizoky'
                primary_props = kizoky_props
                primary_struct_members = kizoky_struct_members
            else:
                primary_tree = 'stp'
                primary_props = stp_props
                primary_struct_members = stp_struct_members
        elif kizoky_props:
            primary_tree = 'kizoky'
            primary_props = kizoky_props
            primary_struct_members = kizoky_struct_members
        elif stp_props:
            primary_tree = 'stp'
            primary_props = stp_props
            primary_struct_members = stp_struct_members
        else:
            primary_tree = 'none'
            primary_props = []
            primary_struct_members = set()
        
        # Separate class-level properties from struct members
        class_level_props = [p for p in primary_props if p not in primary_struct_members]
        struct_member_props = [p for p in primary_props if p in primary_struct_members]
        
        parsed_results.append({
            'batch_id': w['batch_id'],
            'class_id': class_id,
            'package_name': package_name,
            'class_name': class_name,
            'stp_source': stp_path if stp_path else '',
            'kizoky_source': kizoky_path if kizoky_path else '',
            'stp_parsed_count': len(stp_props),
            'kizoky_parsed_count': len(kizoky_props),
            'stp_status': stp_result['status'] if stp_result else 'NOT_PARSED',
            'kizoky_status': kizoky_result['status'] if kizoky_result else 'NOT_PARSED',
            'primary_tree': primary_tree,
            'v21_parsed_total': len(primary_props),
            'v21_class_level_count': len(class_level_props),
            'v21_struct_member_count': len(struct_member_props),
            'v21_class_level_names': '|'.join(class_level_props),
            'v21_struct_member_names': '|'.join(struct_member_props),
        })
        
        # Add statement evidence
        for tree, stmts in [('stp', stp_stmts), ('kizoky', kizoky_stmts)]:
            for s in stmts:
                statement_evidence.append({
                    'class_id': class_id,
                    'class_name': class_name,
                    'source_tree': tree,
                    'start_line': s['start_line'],
                    'end_line': s['end_line'],
                    'raw_type': s['raw_type'],
                    'names': s['names'],
                    'status': s['status'],
                    'raw_statement': s['raw_statement'],
                })
        
        # Add struct member evidence
        for tree, sm_set in [('stp', stp_struct_members), ('kizoky', kizoky_struct_members)]:
            for sm_name in sorted(sm_set):
                struct_member_evidence.append({
                    'class_id': class_id,
                    'class_name': class_name,
                    'source_tree': tree,
                    'struct_member_name': sm_name,
                })
    
    # Write deliverable 67: parsed properties summary
    fieldnames_67 = [
        'batch_id', 'class_id', 'package_name', 'class_name',
        'stp_source', 'kizoky_source',
        'stp_parsed_count', 'kizoky_parsed_count',
        'stp_status', 'kizoky_status',
        'primary_tree', 'v21_parsed_total',
        'v21_class_level_count', 'v21_struct_member_count',
        'v21_class_level_names', 'v21_struct_member_names'
    ]
    
    out_67 = STAGE0D_DIR / '67_batch02_parsed_properties.csv'
    with open(out_67, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_67)
        writer.writeheader()
        writer.writerows(parsed_results)
    
    print(f"Wrote deliverable 67: {out_67} ({len(parsed_results)} rows)")
    
    # Write deliverable 68: statement-level evidence
    fieldnames_68 = [
        'class_id', 'class_name', 'source_tree',
        'start_line', 'end_line', 'raw_type',
        'names', 'status', 'raw_statement'
    ]
    
    out_68 = STAGE0D_DIR / '68_batch02_statement_evidence.csv'
    with open(out_68, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_68)
        writer.writeheader()
        writer.writerows(statement_evidence)
    
    print(f"Wrote deliverable 68: {out_68} ({len(statement_evidence)} rows)")
    
    # Write deliverable 69: struct member evidence
    fieldnames_69 = [
        'class_id', 'class_name', 'source_tree', 'struct_member_name'
    ]
    
    out_69 = STAGE0D_DIR / '69_batch02_struct_member_evidence.csv'
    with open(out_69, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_69)
        writer.writeheader()
        writer.writerows(struct_member_evidence)
    
    print(f"Wrote deliverable 69: {out_69} ({len(struct_member_evidence)} rows)")
    
    # Summary
    from collections import Counter
    primary_trees = Counter(r['primary_tree'] for r in parsed_results)
    print(f"\nPrimary tree distribution: {dict(primary_trees)}")
    
    total_class_level = sum(r['v21_class_level_count'] for r in parsed_results)
    total_struct_members = sum(r['v21_struct_member_count'] for r in parsed_results)
    print(f"Total class-level properties: {total_class_level}")
    print(f"Total struct members: {total_struct_members}")
    
    # Print first 10
    print("\nFirst 10 parsed:")
    for r in parsed_results[:10]:
        print(f"  {r['class_id']} {r['package_name']}/{r['class_name']} primary={r['primary_tree']} class_props={r['v21_class_level_count']} struct_members={r['v21_struct_member_count']}")

if __name__ == '__main__':
    main()