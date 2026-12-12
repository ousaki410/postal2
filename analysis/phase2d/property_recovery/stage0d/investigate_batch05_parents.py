#!/usr/bin/env python3
"""
Step 8: Parent declaration investigation & surplus attribution for Batch 05.

For each DB surplus property (in DB but not in V2.1 class-level):
- Check if it's declared in the parent class source
- Check if it's a struct member
- Check if it's a compiler/native metadata property
- Classify the surplus

Writes deliverable 159 (parent declaration evidence) and 160 (surplus attribution).
"""
import csv
import json
import sqlite3
import re
import os
from pathlib import Path
from collections import Counter

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')
DB_PATH = '/agent_data/Projects/postal_rebuilt/database/postal2_reverse.sqlite3'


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


def extract_parent_class_name(class_name, flat_lookup):
    """Extract parent class name from source file."""
    if class_name not in flat_lookup:
        return None
    for tree_name in ['stp', 'kizoky']:
        for ppath in flat_lookup[class_name][tree_name]:
            if os.path.exists(ppath):
                try:
                    with open(ppath, 'r', encoding='utf-8', errors='ignore') as f:
                        content = f.read()
                    # Look for class declaration with extends
                    match = re.search(r'class\s+' + re.escape(class_name) + r'\s+extends\s+(\w+)', content, re.I)
                    if match:
                        return match.group(1)
                except:
                    pass
    return None


def get_source_paths(class_name, flat_lookup):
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
                if m and m.group(1).lower() == property_name.lower():
                    return True, 'struct_member'
    
    return False, None


def check_parent_chain_in_source(flat_lookup, start_parent_name, property_name):
    """Walk up parent chain looking for var declaration."""
    current_parent = start_parent_name
    visited = set()
    
    while current_parent and current_parent not in visited:
        visited.add(current_parent)
        paths = get_source_paths(current_parent, flat_lookup)
        
        for tree in ['kizoky', 'stp']:
            for ppath in paths[tree]:
                found, loc_type = check_property_in_source(ppath, property_name)
                if found:
                    return True, current_parent, ppath, loc_type
        
        # Get next parent from source
        next_parent = extract_parent_class_name(current_parent, flat_lookup)
        current_parent = next_parent
    
    return False, None, None, None


def is_compiler_metadata(property_name, property_type, property_flags):
    """Check if property is compiler/native metadata."""
    if property_flags:
        flags = property_flags.lower()
        if 'native' in flags or 'transient' in flags or 'config' in flags:
            return True
    
    compiler_patterns = [
        r'^__',
        r'Native',
        r'Transient',
        r'Config',
        r'Localized',
        r'EditConst',
        r'Const',
    ]
    
    for pat in compiler_patterns:
        if re.search(pat, property_name, re.I):
            return True
    
    return False


def main():
    # Load reconciliation results (deliverable 157)
    with open(STAGE0D_DIR / '157_batch05_db_reconciliation.csv', 'r', encoding='utf-8') as f:
        recon = {r['class_id']: r for r in csv.DictReader(f)}
    
    # Load flat lookup for parent class lookup
    ref_index_path = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/.work/ref_index.json')
    if ref_index_path.is_file():
        with open(ref_index_path, 'r') as f:
            ref_index = json.load(f)
    else:
        # Fallback: build from source paths in reconciliation
        ref_index = {'v1407-stp': {}, 'v1407-kizoky': {}}
    
    # Build flat lookup: class_name -> {stp: [paths], kizoky: [paths]}
    flat_lookup = {}
    for tree_name, tree_data in ref_index.items():
        target_tree = 'stp' if 'stp' in tree_name.lower() else 'kizoky'
        for class_name, entries in tree_data.items():
            if class_name not in flat_lookup:
                flat_lookup[class_name] = {'stp': [], 'kizoky': []}
            for entry in entries:
                rel = entry.get('rel', '')
                full_path = f"ref/{tree_name}/{rel}"
                flat_lookup[class_name][target_tree].append(full_path)
    
    conn = open_db()
    
    parent_evidence = []
    surplus_attribution = []
    
    for class_id, r in recon.items():
        db_surplus_names = r.get('db_surplus_names', '').split('|') if r.get('db_surplus_names') else []
        db_surplus_names = [n for n in db_surplus_names if n]
        
        if not db_surplus_names:
            continue
        
        db_class = query_db_class(conn, class_id)
        # Extract parent class name from source since DB doesn't have it
        parent_name = extract_parent_class_name(db_class['class_name'], flat_lookup) if db_class else ''
        
        # Get this class's source paths
        class_paths = get_source_paths(db_class['class_name'], flat_lookup) if db_class else {'stp': [], 'kizoky': []}
        
        for pname in db_surplus_names:
            # Get property details from DB
            db_props = query_db_properties(conn, class_id)
            prop_detail = next((p for p in db_props if p['property_name'] == pname), None)
            
            if not prop_detail:
                continue
            
            # Walk parent chain looking for declaration
            found_in_parent, declaring_parent, parent_source, parent_location = check_parent_chain_in_source(
                flat_lookup, parent_name, pname
            )
            
            # Check if in this class's struct members
            found_in_struct = False
            struct_source = ''
            for tree in ['kizoky', 'stp']:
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
            
            # Determine attribution vocabulary strictly matching standard:
            # OLD_IMPORTER_FALSE_POSITIVE
            # PARENT_DECLARED_CONFIRMED
            # SOURCE_TREE_ALTERNATIVE_CONFIRMED
            # COMPILER_OR_NATIVE_METADATA_CONFIRMED
            # TYPE_OR_NAME_NORMALIZATION_CONFIRMED
            # UNRESOLVED_INHERITANCE_HYPOTHESIS
            # UNEXPLAINED
            if found_in_parent:
                attribution = 'PARENT_DECLARED_CONFIRMED'
            elif found_in_struct:
                attribution = 'OLD_IMPORTER_FALSE_POSITIVE'
            elif is_compiler:
                attribution = 'COMPILER_OR_NATIVE_METADATA_CONFIRMED'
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
                'declaring_parent_class': declaring_parent if declaring_parent else '',
                'parent_source_path': parent_source if parent_source else '',
                'parent_location_type': parent_location if parent_location else '',
                'found_in_struct': 'Y' if found_in_struct else 'N',
                'struct_source_path': struct_source if struct_source else '',
                'is_compiler_metadata': 'Y' if is_compiler else 'N',
                'attribution': attribution,
            })
            
            surplus_attribution.append({
                'class_id': class_id,
                'class_name': db_class['class_name'],
                'property_name': pname,
                'attribution': attribution,
                'evidence': f"parent={found_in_parent} ({declaring_parent}), struct={found_in_struct}, compiler={is_compiler}",
            })
    
    conn.close()
    
    # Write deliverable 159: parent declaration evidence
    fieldnames_159 = [
        'class_id', 'class_name', 'parent_class_name', 'property_name',
        'property_type', 'property_flags', 'raw_declaration',
        'found_in_parent_source', 'declaring_parent_class', 'parent_source_path', 'parent_location_type',
        'found_in_struct', 'struct_source_path', 'is_compiler_metadata', 'attribution'
    ]
    
    out_159 = STAGE0D_DIR / '159_batch05_parent_declaration_evidence.csv'
    with open(out_159, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_159)
        writer.writeheader()
        writer.writerows(parent_evidence)
    
    print(f"Wrote deliverable 159: {out_159} ({len(parent_evidence)} rows)")
    
    # Write deliverable 160: surplus attribution summary
    fieldnames_160 = [
        'class_id', 'class_name', 'property_name', 'attribution', 'evidence'
    ]
    
    out_160 = STAGE0D_DIR / '160_batch05_surplus_attribution.csv'
    with open(out_160, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_160)
        writer.writeheader()
        writer.writerows(surplus_attribution)
    
    print(f"Wrote deliverable 160: {out_160} ({len(surplus_attribution)} rows)")
    
    # Summary
    from collections import Counter
    attr_counts = Counter(e['attribution'] for e in parent_evidence)
    print(f"\nDB Surplus Attribution distribution: {dict(attr_counts)}")


if __name__ == '__main__':
    main()