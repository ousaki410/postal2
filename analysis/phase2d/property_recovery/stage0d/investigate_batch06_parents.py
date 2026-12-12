#!/usr/bin/env python3
"""
Step 8: Investigate parent class declarations for Batch 06 DB surplus properties.

For each class with DB surplus properties, walks the parent chain looking for
var declarations and checks if properties are struct members or compiler metadata.

Writes deliverable 172 (parent declaration evidence) and 173 (surplus attribution summary).
"""
import csv
import json
import re
import sqlite3
from pathlib import Path
from collections import Counter

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')
DB_PATH = '/agent_data/Projects/postal_rebuilt/database/postal2_reverse.sqlite3'


def open_db():
    return sqlite3.connect(f"file:{DB_PATH}?mode=ro", uri=True)


def extract_member_name(declaration: str) -> str | None:
    """Extract member name from a UnrealScript var declaration.
    Strips C-style comments first, then extracts the identifier before ';' or '['.
    """
    core = re.split(r'//', declaration)[0]
    core = core.strip().rstrip(';')
    if not core:
        return None
    parts = core.split()
    if len(parts) < 2:
        return None
    return parts[-1].split('[')[0]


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


def check_property_in_source(source_path: str, property_name: str) -> tuple[bool, str]:
    """Check if a property is declared in a source file.
    Returns (found, location_type) where location_type is 'var', 'struct_member', or ''.
    """
    try:
        from_path = Path(source_path)
        if not from_path.is_file():
            return False, ''
        
        with open(from_path, 'r', encoding='utf-8', errors='replace') as f:
            src_text = f.read()
        
        # Check for var declaration (not inside a struct)
        var_pattern = rf'var\s+[\w<>\[\]\s]+\s+{re.escape(property_name)}\s*;'
        
        if re.search(var_pattern, src_text, re.IGNORECASE | re.DOTALL):
            # Verify it's not inside a struct by checking context
            lines = src_text.split('\n')
            for i, line in enumerate(lines):
                stripped = line.strip()
                if re.search(var_pattern, stripped, re.IGNORECASE):
                    # Check if this line or previous lines have struct
                    context = '\n'.join(lines[max(0, i-5):i+1])
                    if 'struct' in context.lower() or 'struct_member' in context.lower():
                        return False, 'struct_member'
                    return True, 'var'
        
        # Check for struct member
        struct_pattern = rf'struct_member\s+{re.escape(property_name)}'
        if re.search(struct_pattern, src_text, re.IGNORECASE | re.DOTALL):
            return True, 'struct_member'
        
        return False, ''
    except Exception:
        return False, ''


def is_compiler_metadata(property_name: str, property_type: str, property_flags: str) -> bool:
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
    # Load reconciliation results (deliverable 170)
    with open(STAGE0D_DIR / '170_batch06_db_reconciliation.csv', 'r', encoding='utf-8') as f:
        recon = {r['class_id']: r for r in csv.DictReader(f)}
    
    # Build flat lookup from source resolution (deliverable 164)
    # class_name -> {stp: [paths], kizoky: [paths]}
    flat_lookup = {}
    with open(STAGE0D_DIR / '164_batch06_source_resolution.csv', 'r', encoding='utf-8') as f:
        for row in csv.DictReader(f):
            class_name = row['class_name']
            if class_name not in flat_lookup:
                flat_lookup[class_name] = {'stp': [], 'kizoky': []}
            
            stp_path = row.get('stp_path', '')
            kizoky_path = row.get('kizoky_path', '')
            
            if stp_path:
                flat_lookup[class_name]['stp'].append(stp_path)
            if kizoky_path:
                flat_lookup[class_name]['kizoky'].append(kizoky_path)
    
    # Also add parent classes that might not be in batch 06
    # We need to find source paths for parent classes from the full reference trees
    # Let's scan the ref directories for all .uc files
    for ref_tree in ['v1407-stp', 'v1407-kizoky']:
        target_tree = 'stp' if 'stp' in ref_tree else 'kizoky'
        ref_dir = Path(f'/agent_data/Projects/postal_rebuilt/ref/{ref_tree}')
        if ref_dir.exists():
            for uc_file in ref_dir.rglob('*.uc'):
                class_name = uc_file.stem
                if class_name not in flat_lookup:
                    flat_lookup[class_name] = {'stp': [], 'kizoky': []}
                rel_path = str(uc_file.relative_to(ref_dir.parent))
                flat_lookup[class_name][target_tree].append(f"ref/{rel_path}")
    
    conn = open_db()
    
    parent_evidence = []
    surplus_attribution = []
    
    for class_id, r in recon.items():
        db_surplus_names = r.get('db_surplus_names', '').split('|') if r.get('db_surplus_names') else []
        db_surplus_names = [n for n in db_surplus_names if n]
        
        if not db_surplus_names:
            continue
        
        db_class = query_db_class(conn, class_id)
        if not db_class:
            continue
        
        parent_name = db_class['parent_class_name']
        
        # Get this class's source paths
        class_paths = flat_lookup.get(db_class['class_name'], {'stp': [], 'kizoky': []})
        
        for pname in db_surplus_names:
            # Get property details from DB
            db_props = query_db_properties(conn, class_id)
            prop_detail = next((p for p in db_props if p['property_name'] == pname), None)
            
            if not prop_detail:
                continue
            
            # Walk parent chain looking for declaration
            found_in_parent = False
            declaring_parent = ''
            parent_source = ''
            parent_location = ''
            
            current_parent = parent_name
            visited = set()
            
            while current_parent and current_parent not in visited:
                visited.add(current_parent)
                
                # Get source paths for this parent class name
                paths = flat_lookup.get(current_parent, {'stp': [], 'kizoky': []})
                
                # Check both STP and Kizoky trees
                for tree_name, ppaths in paths.items():
                    for ppath in ppaths:
                        found, loc_type = check_property_in_source(ppath, pname)
                        if found:
                            found_in_parent = True
                            declaring_parent = current_parent
                            parent_source = ppath
                            parent_location = loc_type
                            break
                    if found_in_parent:
                        break
                
                if found_in_parent:
                    break
                
                # Get next parent from DB
                cursor = conn.execute(
                    "SELECT parent_class_name FROM classes WHERE class_name = ?",
                    (current_parent,)
                )
                r_parent = cursor.fetchone()
                if r_parent and r_parent[0]:
                    current_parent = r_parent[0]
                else:
                    break
            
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
    
    # Write deliverable 172: parent declaration evidence
    fieldnames_172 = [
        'class_id', 'class_name', 'parent_class_name', 'property_name',
        'property_type', 'property_flags', 'raw_declaration',
        'found_in_parent_source', 'declaring_parent_class', 'parent_source_path', 'parent_location_type',
        'found_in_struct', 'struct_source_path', 'is_compiler_metadata', 'attribution'
    ]
    
    out_172 = STAGE0D_DIR / '172_batch06_parent_declaration_evidence.csv'
    with open(out_172, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_172)
        writer.writeheader()
        writer.writerows(parent_evidence)
    
    print(f"Wrote deliverable 172: {out_172} ({len(parent_evidence)} rows)")
    
    # Write deliverable 173: surplus attribution summary
    fieldnames_173 = [
        'class_id', 'class_name', 'property_name', 'attribution', 'evidence'
    ]
    
    out_173 = STAGE0D_DIR / '173_batch06_surplus_attribution.csv'
    with open(out_173, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames_173)
        writer.writeheader()
        writer.writerows(surplus_attribution)
    
    print(f"Wrote deliverable 173: {out_173} ({len(surplus_attribution)} rows)")
    
    # Summary
    from collections import Counter
    attr_counts = Counter(e['attribution'] for e in parent_evidence)
    print(f"\nDB Surplus Attribution distribution: {dict(attr_counts)}")


if __name__ == '__main__':
    main()