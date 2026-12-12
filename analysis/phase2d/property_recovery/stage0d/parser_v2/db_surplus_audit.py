#!/usr/bin/env python3
"""
Stage 0D-2A — Batch 01 DB Surplus Attribution Audit

Investigates why the original Phase 2D database contains more property rows
than the Parser V2.1 direct-declaration inventory for all 74 Batch 01 classes.

Read-only: no database writes, no source modifications, no artifact overwrites.
"""

import csv
import json
import re
import sqlite3
from pathlib import Path
from collections import defaultdict

# ─── Paths ───────────────────────────────────────────────────────────────────
PROJECT_ROOT = Path(__file__).resolve().parents[5]
DB_PATH = PROJECT_ROOT / "database" / "postal2_reverse.sqlite3"
WORKLIST_CSV = PROJECT_ROOT / "analysis/phase2d/property_recovery/stage0d/parser_v2/18_batch01_74_revalidation_worklist.csv"
INVENTORY_CSV = PROJECT_ROOT / "analysis/phase2d/property_recovery/stage0d/parser_v2/20_batch01_74_property_inventory.csv"
REF_INDEX = PROJECT_ROOT / "analysis/phase2d/property_recovery/.work/ref_index.json"
OUTPUT_DIR = PROJECT_ROOT / "analysis/phase2d/property_recovery/stage0d"


def decode_source(file_path):
    """Read a .uc file with correct encoding detection."""
    raw = Path(file_path).read_bytes()
    if raw[:3] == b'\xef\xbb\xbf':
        return raw[3:].decode('utf-8', errors='replace')
    elif raw[:2] == b'\xff\xfe':
        return raw[2:].decode('utf-16-le', errors='replace')
    elif raw[:2] == b'\xfe\xff':
        return raw[2:].decode('utf-16-be', errors='replace')
    else:
        return raw.decode('utf-8', errors='replace')


def mask_comments(text):
    """Replace comment content with spaces, preserving line structure."""
    result = []
    in_block = False
    for line in text.split('\n'):
        if in_block:
            if '*/' in line:
                idx = line.index('*/')
                masked = ' ' * (idx + 2) + line[idx + 2:]
                in_block = False
            else:
                masked = ' ' * len(line)
            result.append(masked)
        else:
            out = []
            j = 0
            while j < len(line):
                if line[j:j + 2] == '//':
                    out.append(' ' * (len(line) - j))
                    break
                elif line[j:j + 2] == '/*':
                    rest = line[j:]
                    if '*/' in rest:
                        idx = rest.index('*/')
                        out.append(' ' * (idx + 2))
                        j += idx + 2
                    else:
                        out.append(' ' * len(rest))
                        in_block = True
                        j = len(line)
                else:
                    out.append(line[j])
                    j += 1
            result.append(''.join(out))
    return '\n'.join(result)


def extract_var_names_from_source(file_path):
    """Extract all var-declared property names from a source file."""
    text = decode_source(file_path)
    masked = mask_comments(text)
    names = set()
    for line in masked.split('\n'):
        stripped = line.strip()
        if not stripped.lower().startswith('var'):
            continue
        m = re.match(
            r'var\s*(?:\([^)]*\))?\s*'
            r'(?:(?:const|native|private|public|protected|static|export|travel|config|globalconfig|localized|transient|editoronly|noexport|notplaceable|nousercreate|abstract|deprecated|replication|invariant|out)\s+)*'
            r'(\w+)\s+(\w+)',
            stripped, re.IGNORECASE
        )
        if m:
            first_name = m.group(2)
            if re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', first_name):
                names.add(first_name)
            rest = stripped[m.end(2):]
            for part in rest.split(','):
                part = part.strip().rstrip(';').strip()
                part = re.sub(r'\[[^\]]*\]', '', part).strip()
                if re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', part):
                    names.add(part)
    return names


VAR_RE = re.compile(
    r'^var\s*(?:\([^)]*\))?\s*'
    r'(?:(?:const|native|private|public|protected|static|export|travel|config|globalconfig|localized|transient|editoronly|noexport|notplaceable|nousercreate|abstract|deprecated|replication|invariant|out|editconst|editinline|edfindable|input|init|duplicatetransient)\s+)*'
    r'(\w+)'
    r'(?:\s*<[^>]*>)?'  # optional template args: array<...>, class<...>
    r'\s+(\w+)'
    r'(?:\s*\[[^\]]*\])?'  # optional array suffix
    r'\s*;',
    re.IGNORECASE
)


def old_importer_extract(content):
    """Simulate the old importer's extract_props_from_uc function (no comment masking, no struct scope tracking)."""
    props = []
    for line in content.splitlines():
        stripped = line.strip()
        if not stripped.lower().startswith("var"):
            continue
        m = VAR_RE.match(stripped)
        if not m:
            continue
        var_type = m.group(1)
        first_name = m.group(2)
        rest = stripped[m.end(2):]
        names = [first_name]
        for part in rest.split(","):
            part = part.strip().rstrip(";").strip()
            part = re.sub(r"\[[^\]]*\]", "", part).strip()
            if re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", part):
                names.append(part)
        for name in names:
            props.append({"var_type": var_type, "var_name": name})
    return props


def find_old_importer_line(content, pname):
    """Find the source line where the old importer would extract pname."""
    for i, line in enumerate(content.splitlines(), 1):
        stripped = line.strip()
        if not stripped.lower().startswith("var"):
            continue
        m = VAR_RE.match(stripped)
        if not m:
            continue
        if m.group(2) == pname:
            return i, stripped[:200]
        rest = stripped[m.end(2):]
        for part in rest.split(","):
            part = part.strip().rstrip(";").strip()
            part = re.sub(r"\[[^\]]*\]", "", part).strip()
            if part == pname:
                return i, stripped[:200]
    return None, None


def is_struct_member(content, pname):
    """Check if pname appears as a struct member (inside struct ... { ... }) in the source."""
    in_struct = False
    for line in content.splitlines():
        stripped = line.strip()
        if stripped.startswith('struct '):
            in_struct = True
        elif stripped == '};':
            in_struct = False
        elif in_struct and stripped.lower().startswith('var'):
            m = VAR_RE.match(stripped)
            if m:
                if m.group(2) == pname:
                    return True
                rest = stripped[m.end(2):]
                for part in rest.split(","):
                    part = part.strip().rstrip(";").strip()
                    part = re.sub(r"\[[^\]]*\]", "", part).strip()
                    if part == pname:
                        return True
    return False


def main():
    # Load worklist
    worklist = []
    with open(WORKLIST_CSV, 'r', encoding='utf-8') as f:
        for row in csv.DictReader(f):
            worklist.append(row)
    print(f"Loaded {len(worklist)} worklist entries")

    # Load V2.1 inventory
    v21_inventory = []
    with open(INVENTORY_CSV, 'r', encoding='utf-8') as f:
        for row in csv.DictReader(f):
            v21_inventory.append(row)
    print(f"Loaded {len(v21_inventory)} V2.1 inventory rows")

    # Group V2.1 by (class_id, source_tree)
    v21_by_ct = defaultdict(list)
    for r in v21_inventory:
        v21_by_ct[(int(r['class_id']), r['source_tree'])].append(r)

    # Load ref index
    ref_data = json.load(open(REF_INDEX))
    class_to_sources = {}
    for tree, classes in ref_data.items():
        for cname, entries in classes.items():
            for e in entries:
                class_to_sources.setdefault(cname, []).append((tree, e['rel']))

    # Connect to DB (read-only)
    db = sqlite3.connect(f'file:{DB_PATH}?mode=ro', uri=True)
    cur = db.cursor()

    # Load DB properties by class_id
    db_props_by_class = defaultdict(list)
    cur.execute("SELECT property_id, class_id, property_name, property_type, property_flags, raw_declaration FROM properties")
    for pid, cid, pname, ptype, pflags, pdecl in cur.fetchall():
        db_props_by_class[cid].append({
            'property_id': pid, 'class_id': cid,
            'property_name': pname, 'property_type': ptype,
            'property_flags': pflags, 'raw_declaration': pdecl
        })

    # Load class info
    class_info = {}
    cur.execute("SELECT class_id, class_name, parent_class_name, package_id, source_file FROM classes")
    for cid, cname, parent, pkg, src in cur.fetchall():
        class_info[cid] = {
            'class_id': cid, 'class_name': cname,
            'parent_class_name': parent, 'package_id': pkg,
            'source_file': src
        }

    # Load inheritance
    inheritance = defaultdict(list)
    cur.execute("SELECT child_class_id, parent_class_id, parent_name, resolution_status FROM class_inheritance")
    for child, parent_id, parent_name, status in cur.fetchall():
        inheritance[child].append({
            'parent_class_id': parent_id,
            'parent_name': parent_name,
            'resolution_status': status
        })

    db.close()

    # Cache parent source var names
    parent_var_cache = {}

    detail_rows = []
    class_summary_rows = []
    parent_evidence_rows = []
    old_importer_fp_rows = []
    v21_miss_rows = []
    type_diff_rows = []

    seen_pairs = set()

    for wl in worklist:
        cid = int(wl['class_id'])
        st = wl['source_tree']
        cname = wl['class_name']
        pkg = wl['package_id']
        src_path = wl['source_path']

        pair_key = (cid, st)
        if pair_key in seen_pairs:
            continue
        seen_pairs.add(pair_key)

        db_props = db_props_by_class.get(cid, [])
        db_names = {p['property_name']: p for p in db_props}

        v21_props_this = v21_by_ct.get((cid, st), [])
        v21_names_this = {p['property_name']: p for p in v21_props_this}

        other_tree = 'stp' if st == 'kizoky' else 'kizoky'
        v21_props_other = v21_by_ct.get((cid, other_tree), [])
        v21_names_other = {p['property_name']: p for p in v21_props_other}

        db_only_vs_this = set(db_names.keys()) - set(v21_names_this.keys())

        # Parent class info
        parent_name = class_info.get(cid, {}).get('parent_class_name')
        parent_source_path = None
        parent_var_names = set()
        parent_class_id = None

        if parent_name:
            inh = inheritance.get(cid, [])
            for entry in inh:
                if entry['parent_name'] == parent_name and entry['parent_class_id']:
                    parent_class_id = entry['parent_class_id']
                    break

            if parent_name in class_to_sources:
                sources = class_to_sources[parent_name]
                for tree, rel in sources:
                    if tree == 'v1407-stp':
                        parent_source_path = f"ref/v1407-stp/{rel}"
                        break
                if not parent_source_path and sources:
                    parent_source_path = f"ref/{sources[0][0]}/{sources[0][1]}"

                if parent_source_path and parent_source_path not in parent_var_cache:
                    full_path = PROJECT_ROOT / parent_source_path
                    if full_path.exists():
                        parent_var_cache[parent_source_path] = extract_var_names_from_source(str(full_path))
                    else:
                        parent_var_cache[parent_source_path] = set()
                parent_var_names = parent_var_cache.get(parent_source_path, set())

        # Old importer simulation
        full_src = PROJECT_ROOT / src_path
        old_importer_names = set()
        old_content = None
        if full_src.exists():
            old_content = decode_source(str(full_src))
            old_importer_names = {p['var_name'] for p in old_importer_extract(old_content)}

        # Classify each DB-only property
        for pname in sorted(db_only_vs_this):
            db_prop = db_names[pname]
            classification = 'UNEXPLAINED'
            evidence = ''
            evidence_detail = ''

            # A. SOURCE_TREE_ALTERNATIVE
            if pname in v21_names_other:
                other_prop = v21_names_other[pname]
                classification = 'SOURCE_TREE_ALTERNATIVE'
                evidence = f"Found in {other_tree} tree V2.1 inventory"
                evidence_detail = f"other_tree={other_tree};other_source={other_prop['source_path']}"

            # B. PARENT_DECLARED
            if classification == 'UNEXPLAINED' and pname in parent_var_names:
                classification = 'PARENT_DECLARED'
                evidence = f"Declared in parent class '{parent_name}'"
                evidence_detail = f"parent_class={parent_name};parent_source={parent_source_path};parent_class_id={parent_class_id}"
                parent_evidence_rows.append({
                    'class_id': cid, 'class_name': cname, 'source_tree': st,
                    'property_name': pname, 'db_property_id': db_prop['property_id'],
                    'db_property_type': db_prop['property_type'] or '',
                    'parent_class_name': parent_name,
                    'parent_class_id': parent_class_id or '',
                    'parent_source_path': parent_source_path or '',
                    'parent_source_tree': 'stp' if parent_source_path and 'v1407-stp' in parent_source_path else 'kizoky',
                    'evidence': 'Property name found in parent class var declarations'
                })

            # C. OLD_IMPORTER_FALSE_POSITIVE
            if classification == 'UNEXPLAINED' and pname in old_importer_names:
                # Check if it is a struct member (old importer does not track struct scope)
                is_struct = is_struct_member(old_content, pname) if old_content else False
                if is_struct:
                    classification = 'OLD_IMPORTER_FALSE_POSITIVE'
                    evidence = f"Old importer extracted '{pname}' from struct scope but V2.1 did not"
                    struct_evidence = 'property_is_struct_member'
                else:
                    classification = 'OLD_IMPORTER_FALSE_POSITIVE'
                    evidence = f"Old importer extracted '{pname}' but V2.1 did not"
                    struct_evidence = ''
                line_no, line_text = None, None
                if old_content:
                    line_no, line_text = find_old_importer_line(old_content, pname)
                evidence_detail = f"source_line={line_no or 'N/A'};source_text={line_text or 'N/A'};struct_member={struct_evidence}"
                old_importer_fp_rows.append({
                    'class_id': cid, 'class_name': cname, 'source_tree': st,
                    'property_name': pname, 'db_property_id': db_prop['property_id'],
                    'db_property_type': db_prop['property_type'] or '',
                    'db_raw_declaration': db_prop['raw_declaration'] or '',
                    'evidence': evidence, 'evidence_detail': evidence_detail,
                    'source_line': line_no or '',
                    'source_text': line_text or ''
                })

            # D. V21_PARSE_MISS
            if classification == 'UNEXPLAINED' and full_src.exists():
                text = decode_source(str(full_src))
                masked = mask_comments(text)
                for i, line in enumerate(masked.split('\n'), 1):
                    stripped = line.strip()
                    if not stripped.lower().startswith('var'):
                        continue
                    m = re.match(
                        r'var\s*(?:\([^)]*\))?\s*'
                        r'(?:(?:const|native|private|public|protected|static|export|travel|config|globalconfig|localized|transient|editoronly|noexport|notplaceable|nousercreate|abstract|deprecated|replication|invariant|out)\s+)*'
                        r'(\w+)\s+(\w+)',
                        stripped, re.IGNORECASE
                    )
                    if m:
                        names_on_line = [m.group(2)]
                        rest = stripped[m.end(2):]
                        for part in rest.split(','):
                            part = part.strip().rstrip(';').strip()
                            part = re.sub(r'\[[^\]]*\]', '', part).strip()
                            if re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', part):
                                names_on_line.append(part)
                        if pname in names_on_line:
                            classification = 'V21_PARSE_MISS'
                            evidence = f"Direct var declaration at line {i} but V2.1 did not record it"
                            evidence_detail = f"source_line={i};source_text={stripped[:200]}"
                            v21_miss_rows.append({
                                'class_id': cid, 'class_name': cname, 'source_tree': st,
                                'property_name': pname, 'db_property_id': db_prop['property_id'],
                                'db_property_type': db_prop['property_type'] or '',
                                'source_line': i, 'source_text': stripped[:200],
                                'evidence': evidence
                            })
                            break

            detail_rows.append({
                'class_id': cid, 'class_name': cname, 'source_tree': st,
                'source_path': src_path, 'package_id': pkg,
                'property_name': pname, 'db_property_id': db_prop['property_id'],
                'db_property_type': db_prop['property_type'] or '',
                'db_property_flags': db_prop['property_flags'] or '',
                'db_raw_declaration': db_prop['raw_declaration'] or '',
                'v21_type_this': v21_names_this.get(pname, {}).get('raw_type', '') if pname in v21_names_this else '',
                'v21_type_other': v21_names_other.get(pname, {}).get('raw_type', '') if pname in v21_names_other else '',
                'set_membership': 'DB_ONLY_VS_' + st.upper(),
                'classification': classification,
                'evidence': evidence, 'evidence_detail': evidence_detail,
                'parent_class_name': parent_name or '',
                'parent_source_path': parent_source_path or ''
            })

        # Type differences for common properties
        common_this = set(db_names.keys()) & set(v21_names_this.keys())
        for pname in sorted(common_this):
            db_prop = db_names[pname]
            v21_prop = v21_names_this[pname]
            db_type = (db_prop['property_type'] or '').strip()
            v21_type = (v21_prop.get('raw_type') or '').strip()
            if db_type and v21_type and db_type.lower() != v21_type.lower():
                type_diff_rows.append({
                    'class_id': cid, 'class_name': cname, 'source_tree': st,
                    'property_name': pname, 'db_property_id': db_prop['property_id'],
                    'db_raw_type': db_type, 'v21_raw_type': v21_type,
                    'type_match': 'NO',
                    'db_raw_declaration': db_prop['raw_declaration'] or '',
                    'v21_normalized_type': v21_prop.get('normalized_type', ''),
                    'v21_array_dim': v21_prop.get('array_dim', ''),
                    'v21_modifiers': v21_prop.get('modifiers', ''),
                    'v21_edit_group': v21_prop.get('edit_group', '')
                })

        # Class summary
        class_detail = [r for r in detail_rows if r['class_id'] == cid and r['source_tree'] == st]
        cause_counts = defaultdict(int)
        for r in class_detail:
            cause_counts[r['classification']] += 1

        v21_stp = v21_by_ct.get((cid, 'stp'), [])
        v21_kiz = v21_by_ct.get((cid, 'kizoky'), [])
        v21_stp_names = {p['property_name'] for p in v21_stp}
        v21_kiz_names = {p['property_name'] for p in v21_kiz}

        class_summary_rows.append({
            'class_id': cid, 'class_name': cname, 'source_tree': st,
            'source_path': src_path, 'package_id': pkg,
            'db_property_count': len(db_names),
            'v21_stp_count': len(v21_stp),
            'v21_kizoky_count': len(v21_kiz),
            'db_only_vs_stp': len(set(db_names.keys()) - v21_stp_names),
            'db_only_vs_kizoky': len(set(db_names.keys()) - v21_kiz_names),
            'stp_only_vs_db': len(v21_stp_names - set(db_names.keys())),
            'kizoky_only_vs_db': len(v21_kiz_names - set(db_names.keys())),
            'db_intersection_stp': len(set(db_names.keys()) & v21_stp_names),
            'db_intersection_kizoky': len(set(db_names.keys()) & v21_kiz_names),
            'source_tree_alternative': cause_counts.get('SOURCE_TREE_ALTERNATIVE', 0),
            'parent_declared': cause_counts.get('PARENT_DECLARED', 0),
            'old_importer_false_positive': cause_counts.get('OLD_IMPORTER_FALSE_POSITIVE', 0),
            'v21_parse_miss': cause_counts.get('V21_PARSE_MISS', 0),
            'class_mapping_error': cause_counts.get('CLASS_MAPPING_ERROR', 0),
            'compiler_or_native_metadata': cause_counts.get('COMPILER_OR_NATIVE_METADATA', 0),
            'unexplained': cause_counts.get('UNEXPLAINED', 0),
            'parent_class_name': parent_name or '',
            'parent_source_path': parent_source_path or ''
        })

    # ─── Write output files ────────────────────────────────────────────────
    # 39: DB surplus detail
    detail_fields = ['class_id', 'class_name', 'source_tree', 'source_path', 'package_id',
                     'property_name', 'db_property_id', 'db_property_type', 'db_property_flags',
                     'db_raw_declaration', 'v21_type_this', 'v21_type_other', 'set_membership',
                     'classification', 'evidence', 'evidence_detail',
                     'parent_class_name', 'parent_source_path']
    with open(OUTPUT_DIR / '39_batch01_db_surplus_detail.csv', 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=detail_fields)
        w.writeheader()
        for r in detail_rows:
            w.writerow({k: r.get(k, '') for k in detail_fields})
    print(f"Wrote 39_batch01_db_surplus_detail.csv: {len(detail_rows)} rows")

    # 40: Class summary
    summary_fields = ['class_id', 'class_name', 'source_tree', 'source_path', 'package_id',
                      'db_property_count', 'v21_stp_count', 'v21_kizoky_count',
                      'db_only_vs_stp', 'db_only_vs_kizoky', 'stp_only_vs_db', 'kizoky_only_vs_db',
                      'db_intersection_stp', 'db_intersection_kizoky',
                      'source_tree_alternative', 'parent_declared', 'old_importer_false_positive',
                      'v21_parse_miss', 'class_mapping_error', 'compiler_or_native_metadata',
                      'unexplained', 'parent_class_name', 'parent_source_path']
    with open(OUTPUT_DIR / '40_batch01_db_surplus_class_summary.csv', 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=summary_fields)
        w.writeheader()
        for r in class_summary_rows:
            w.writerow({k: r.get(k, '') for k in summary_fields})
    print(f"Wrote 40_batch01_db_surplus_class_summary.csv: {len(class_summary_rows)} rows")

    # 41: Parent declaration evidence
    parent_fields = ['class_id', 'class_name', 'source_tree', 'property_name',
                     'db_property_id', 'db_property_type', 'parent_class_name',
                     'parent_class_id', 'parent_source_path', 'parent_source_tree', 'evidence']
    with open(OUTPUT_DIR / '41_batch01_parent_declaration_evidence.csv', 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=parent_fields)
        w.writeheader()
        for r in parent_evidence_rows:
            w.writerow({k: r.get(k, '') for k in parent_fields})
    print(f"Wrote 41_batch01_parent_declaration_evidence.csv: {len(parent_evidence_rows)} rows")

    # 42: Old importer false positive evidence
    fp_fields = ['class_id', 'class_name', 'source_tree', 'property_name',
                 'db_property_id', 'db_property_type', 'db_raw_declaration',
                 'evidence', 'evidence_detail', 'source_line', 'source_text']
    with open(OUTPUT_DIR / '42_batch01_old_importer_false_positive_evidence.csv', 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=fp_fields)
        w.writeheader()
        for r in old_importer_fp_rows:
            w.writerow({k: r.get(k, '') for k in fp_fields})
    print(f"Wrote 42_batch01_old_importer_false_positive_evidence.csv: {len(old_importer_fp_rows)} rows")

    # 43: V2.1 parse miss evidence
    miss_fields = ['class_id', 'class_name', 'source_tree', 'property_name',
                   'db_property_id', 'db_property_type', 'source_line', 'source_text', 'evidence']
    with open(OUTPUT_DIR / '43_batch01_v21_parse_miss_evidence.csv', 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=miss_fields)
        w.writeheader()
        for r in v21_miss_rows:
            w.writerow({k: r.get(k, '') for k in miss_fields})
    print(f"Wrote 43_batch01_v21_parse_miss_evidence.csv: {len(v21_miss_rows)} rows")

    # 45: Type differences
    type_fields = ['class_id', 'class_name', 'source_tree', 'property_name',
                   'db_property_id', 'db_raw_type', 'v21_raw_type', 'type_match',
                   'db_raw_declaration', 'v21_normalized_type', 'v21_array_dim',
                   'v21_modifiers', 'v21_edit_group']
    with open(OUTPUT_DIR / '45_batch01_db_surplus_validation.csv', 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=type_fields)
        w.writeheader()
        for r in type_diff_rows:
            w.writerow({k: r.get(k, '') for k in type_fields})
    print(f"Wrote 45_batch01_db_surplus_validation.csv: {len(type_diff_rows)} rows")

    # Print summary statistics
    print("\n=== SUMMARY ===")
    total_db_only = len(detail_rows)
    cause_counts = defaultdict(int)
    for r in detail_rows:
        cause_counts[r['classification']] += 1
    print(f"Total DB-only property records: {total_db_only}")
    for cause in ['SOURCE_TREE_ALTERNATIVE', 'PARENT_DECLARED', 'OLD_IMPORTER_FALSE_POSITIVE',
                   'V21_PARSE_MISS', 'CLASS_MAPPING_ERROR', 'COMPILER_OR_NATIVE_METADATA', 'UNEXPLAINED']:
        print(f"  {cause}: {cause_counts.get(cause, 0)}")
    classes_with_attribution = len(set(
        (r['class_id'], r['source_tree']) for r in detail_rows
        if r['classification'] != 'UNEXPLAINED'
    ))
    print(f"Classes with at least one confirmed attribution: {classes_with_attribution}")
    print(f"Classes with unexplained items: {len(set((r['class_id'], r['source_tree']) for r in detail_rows if r['classification'] == 'UNEXPLAINED'))}")


if __name__ == '__main__':
    main()
