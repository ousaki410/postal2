#!/usr/bin/env python3
"""
Step 8: Parent declaration investigation.

For each DB surplus property (in DB but not in V2.1 class-level):
- Check if it's declared in the parent class source
- Check if it's a struct member
- Check if it's a compiler/native metadata property
- Classify the surplus

Writes deliverable 72 (parent declaration evidence) and 73 (surplus attribution).
"""
import csv
import json
import sqlite3
import re
import os
from pathlib import Path

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')
DB_PATH = '/agent_data/Projects/postal_rebuilt/database/postal2_reverse.sqlite3'
REF_INDEX_PATH = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/.work/ref_index.json')

# Load ref_index for parent class lookup
with open(REF_INDEX_PATH, 'r') as f:
    ref_index = json.load(f)

# Build flat lookup: class_name -> {stp: [paths], kizoky: [paths]}
flat_lookup = {}
for tree_name, tree_data in ref_index.items():
    for class_name, entries in tree_data.items():
        if class_name not in flat_lookup:
            flat_lookup[class_name] = {'stp': [], 'kizoky': []}
        for entry in entries:
            rel = entry.get('rel', '')
            full_path = f"ref/{tree_name}/{rel}"
            if tree_name == 'v1407-stp':
                flat_lookup[class_name]['stp'].append(full_path)
            elif tree_name == 'v1407-kizoky':
                flat_lookup[class_name]['kizoky'].append(full_path)

def open_db():
    return sqlite3.connect(f"file:{DB_PATH}?mode=ro", uri=True)

def query_db_properties(conn, class_id):
    cursor = conn.execute(
        "SELECT property_id, property_name, property_type, property_flags, raw_declaration "
        "FROM properties WHERE class_id = ? ORDER BY property_name",
        (class_id,)
    )
    return [{
        'property_id': r[0],
        'property_name': r[1],
        'property_type': r[2],
        'property_flags': r[3],
        'raw_declaration': r[4],
    } for r in cursor.fetchall()]

def query_db_class(conn, class_id):
    cursor = conn.execute(
        "SELECT class_id, package_id, class_name, parent_class_name, full_path "
        "FROM classes WHERE class_id = ?",
        (class_id,)
    )
    r = cursor.fetchone()
    if not r:
        return None
    return {
        'class_id': r[0],
        'package_id': r[1],
        'class_name': r[2],
        'parent_class_name': r[3],
        'full_path': r[4],
    }

def find_parent_class_id(conn, parent_name):
    """Find class_id for parent class by name."""
    cursor = conn.execute(
        "SELECT class_id FROM classes WHERE class_name = ? LIMIT 1",
        (parent_name,)
    )
    r = cursor.fetchone()
    return r[0] if r else None

def get_source_paths(class_name):
    """Get source file paths for a class from ref_index."""
    return flat_lookup.get(class_name, {'stp': [], 'kizoky': []})

def check_property_in_source(source_path, property_name):
    """Check if a property is declared in a source file."""
    if not source_path or not os.path.exists(source_path):
        return False, None
    
    try:
        with open(source_path, 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()
    except:
        return False, None
    
    # Check for var declaration
    pattern = rf'var\s*(?:\([^)]*\))?\s*(?:\w+\s+)*{re.escape(property_name)}\b'
    if re.search(pattern, content, re.I):
        return True, 'var_declaration'
    
    # Check for struct member
    in_struct = False
    brace_depth = 0
    for line in content.splitlines():
        stripped = line.strip()
        if re.match(r'^struct\s+', stripped, re.I):
            in_struct = True
            brace_depth = 0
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
            
            if stripped.lower().startswith('var'):
                m = re.match(r'^var\s*(?:\([^)]*\))?\s*(?:\w+\s+)*(\w+)', stripped, re.I)
                if m and m.group(1) == property_name:
                    return True, 'struct_member'
    
    return False, None

def is_compiler_metadata(property_name, property_type, property_flags):
    """Check if property is compiler/native metadata."""
    # Common compiler/native patterns
    compiler_patterns = [
        r'^__',  # Double underscore
        r'^_',   # Single underscore (sometimes)
        r'Native',
        r'Transient',
        r'Config',
        r'Localized',
        r'EditConst',
        r'Const',
    ]
    
    # Check flags
    if property_flags:
        flags = property_flags.lower()
        if 'native' in flags or 'transient' in flags or 'config' in flags:
            return True
    
    # Check name patterns
    for pat in compiler_patterns:
        if re.search(pat, property_name, re.I):
            return True
    
    return False

def main():
    # Load reconciliation results
    with open(STAGE0D_DIR / '70_batch02_db_reconciliation.csv', 'r', encoding='utf-8') as f:
        recon = {r['class_id']: r for r in csv.DictReader(f)}
    
    conn = open_db()
    
    parent_evidence = []
    surplus_attribution = []
    
    for class_id, r in recon.items():
        db_surplus_names = r.get('db_surplus_names', '').split('|') if r.get('db_surplus_names') else []
        db_surplus_names = [n for n in db_surplus_names if n]
        
        if not db_surplus_names:
            continue
        
        db_class = query_db_class(conn, class_id)
        parent_name = db_class['parent_class_name'] if db_class else ''
        
        # Get parent class source paths
        parent_paths = get_source_paths(parent_name) if parent_name else {'stp': [], 'kizoky': []}
        
        # Get this class's source paths
        class_paths = get_source_paths(db_class['class_name']) if db_class else {'stp': [], 'kizoky': []}
        
        for pname in db_surplus_names:
            # Get property details from DB
            db_props = query_db_properties(conn, class_id)
            prop_detail = next((p for p in db_props if p['property_name'] == pname), None)
            
            if not prop_detail:
                continue
            
            # Check if in parent class source
            found_in_parent = False
            parent_source = ''
            parent_location = ''
            
            for tree in ['stp', 'kizoky']:
                for ppath in parent_paths[tree]:
                    found, loc_type = check_property_in_source(ppath, pname)
                    if found:
                        found_in_parent = True
                        parent_source = ppath
                        parent_location = loc_type
                        break
                if found_in_parent:
                    break
            
            # Check if in this class's struct members
            found_in_struct = False
            struct_source = ''
            for tree in ['stp', 'kizoky']:
                for ppath in class_paths[tree]:
                    found, loc_type = check_property_in_source(ppath, pname)
                    if found and loc_type == 'struct_member':
                        found_in_struct = True
                        struct_source = ppath
                        break
                if found_in_struct:
                    break
            
            # Check if compiler/native metadata
            is_compiler = is_compiler_metadata(
                prop_detail['property_name'],
                prop_detail['property_type'],
                prop_detail['property_flags']
            )
            
            # Determine attribution
            if found_in_parent:
                attribution = 'PARENT_DECLARED'
            elif found_in_struct:
                attribution = 'STRUCT_MEMBER'
            elif is_compiler:
                attribution = 'COMPILER_OR_NATIVE_METADATA'
            else:
                attribution = 'UNEXPLAINED'
            
            parent_evidence.append({
                'class_id': class_id,
                'class_name': db_class['class_name'],
                'parent_class_name': parent_name,
                'property_name': pname,
                'property_type': prop_detail['property_type'],
                'property_flags': prop_detail['property_flags'],
                'raw_declaration': prop_detail['raw_declaration'],
                'found_in_parent_source': 'Y' if found_in_parent else 'N',
                'parent_source_path': parent_source,
                'parent_location_type': parent_location,
                'found_in_struct': 'Y' if found_in_struct else 'N',
                'struct_source_path': struct_source,
                'is_compiler_metadata': 'Y' if is_compiler else 'N',
                'attribution': attribution,
            })
            
            surplus_attribution.append({
                'class_id': class_id,
                'class_name': db_class['class_name'],
                'property_name': pname,
                'attribution': attribution,
                'evidence': f"parent={found_in_parent}, struct={found_in_struct}, compiler={is_compiler}",
            })
    
    conn.close()
    
    # Write deliverable 72: parent declaration evidence
    fieldnames_72 = [
        'class_id', 'class_name', 'parent_class_name', 'property_name',
        'property_type', 'property_flags', 'raw_declaration',
        'found_in_parent_source', 'parent_source_path', 'parent_location_type',
        'found_in_struct', 'struct_source_path', 'is_compiler_metadata', 'attribution'
    ]
    
    out_72 = STAGE0D_DIR / '72_batch02_parent_declaration_evidence.csv'
    with open(out_72, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_72)
        writer.writeheader()
        writer.writerows(parent_evidence)
    
    print(f"Wrote deliverable 72: {out_72} ({len(parent_evidence)} rows)")
    
    # Write deliverable 73: surplus attribution summary
    fieldnames_73 = [
        'class_id', 'class_name', 'property_name', 'attribution', 'evidence'
    ]
    
    out_73 = STAGE0D_DIR / '73_batch02_surplus_attribution.csv'
    with open(out_73, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_73)
        writer.writeheader()
        writer.writerows(surplus_attribution)
    
    print(f"Wrote deliverable 73: {out_73} ({len(surplus_attribution)} rows)")
    
    # Summary
    from collections import Counter
    attr_counts = Counter(e['attribution'] for e in parent_evidence)
    print(f"\nAttribution distribution: {dict(attr_counts)}")

if __name__ == '__main__':
    import json
    main()