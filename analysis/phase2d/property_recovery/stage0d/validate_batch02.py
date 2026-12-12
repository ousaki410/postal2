#!/usr/bin/env python3
"""
Validation checks for Batch 02 deliverables (64-74).
Writes deliverable 75: validation CSV with PASS/FAIL for each check.
"""
import csv
import hashlib
from pathlib import Path
from collections import Counter

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')

def sha256_file(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(8192), b''):
            h.update(chunk)
    return h.hexdigest()

def main():
    checks = []
    
    # V75-001: Worklist has 50 rows
    with open(STAGE0D_DIR / '64_batch02_worklist.csv', 'r') as f:
        rows = list(csv.DictReader(f))
    checks.append(('V75-001', 'Worklist row count == 50', len(rows) == 50, f'got {len(rows)}'))
    
    # V75-002: Worklist has 17 unique packages
    pkg_count = len(set(r['package_name'] for r in rows))
    checks.append(('V75-002', 'Worklist has 17 unique packages', pkg_count == 17, f'got {pkg_count}'))
    
    # V75-003: Worklist source files <= 100
    total_files = 0
    for r in rows:
        stp = r['stp_candidate_paths'].split('|') if r['stp_candidate_paths'] else []
        kiz = r['kizoky_candidate_paths'].split('|') if r['kizoky_candidate_paths'] else []
        total_files += len(stp) + len(kiz)
    checks.append(('V75-003', 'Worklist total source files <= 100', total_files <= 100, f'got {total_files}'))
    
    # V75-004: Reference resolution has 50 rows
    with open(STAGE0D_DIR / '66_batch02_reference_resolution.csv', 'r') as f:
        ref_rows = list(csv.DictReader(f))
    checks.append(('V75-004', 'Reference resolution row count == 50', len(ref_rows) == 50, f'got {len(ref_rows)}'))
    
    # V75-005: All 50 classes have verified source
    verified = sum(1 for r in ref_rows if r['resolution_status'] != 'NO_SOURCE_VERIFIED')
    checks.append(('V75-005', 'All 50 classes have verified source', verified == 50, f'got {verified}'))
    
    # V75-006: Parsed properties has 50 rows
    with open(STAGE0D_DIR / '67_batch02_parsed_properties.csv', 'r') as f:
        parse_rows = list(csv.DictReader(f))
    checks.append(('V75-006', 'Parsed properties row count == 50', len(parse_rows) == 50, f'got {len(parse_rows)}'))
    
    # V75-007: Total V2.1 class-level properties == 1125
    total_v21 = sum(int(r['v21_class_level_count']) for r in parse_rows)
    checks.append(('V75-007', 'Total V2.1 class-level properties == 1125', total_v21 == 1125, f'got {total_v21}'))
    
    # V75-008: Struct member evidence has 136 rows
    with open(STAGE0D_DIR / '69_batch02_struct_member_evidence.csv', 'r') as f:
        struct_rows = list(csv.DictReader(f))
    checks.append(('V75-008', 'Struct member evidence row count == 136', len(struct_rows) == 136, f'got {len(struct_rows)}'))
    
    # V75-009: DB reconciliation has 50 rows
    with open(STAGE0D_DIR / '70_batch02_db_reconciliation.csv', 'r') as f:
        recon_rows = list(csv.DictReader(f))
    checks.append(('V75-009', 'DB reconciliation row count == 50', len(recon_rows) == 50, f'got {len(recon_rows)}'))
    
    # V75-010: Total DB properties == 1088
    total_db = sum(int(r['db_property_count']) for r in recon_rows)
    checks.append(('V75-010', 'Total DB properties == 1088', total_db == 1088, f'got {total_db}'))
    
    # V75-011: Total exact matches == 994
    total_match = sum(int(r['exact_match_count']) for r in recon_rows)
    checks.append(('V75-011', 'Total exact matches == 994', total_match == 994, f'got {total_match}'))
    
    # V75-012: Total DB surplus == 94
    total_db_surplus = sum(int(r['db_surplus_count']) for r in recon_rows)
    checks.append(('V75-012', 'Total DB surplus == 94', total_db_surplus == 94, f'got {total_db_surplus}'))
    
    # V75-013: Total V2.1 surplus == 131
    total_v21_surplus = sum(int(r['v21_surplus_count']) for r in recon_rows)
    checks.append(('V75-013', 'Total V2.1 surplus == 131', total_v21_surplus == 131, f'got {total_v21_surplus}'))
    
    # V75-014: Property detail has 1219 rows
    with open(STAGE0D_DIR / '71_batch02_property_detail.csv', 'r') as f:
        prop_rows = list(csv.DictReader(f))
    checks.append(('V75-014', 'Property detail row count == 1219', len(prop_rows) == 1219, f'got {len(prop_rows)}'))
    
    # V75-015: MATCH count == 994
    match_count = sum(1 for r in prop_rows if r['classification'] == 'MATCH')
    checks.append(('V75-015', 'MATCH classification count == 994', match_count == 994, f'got {match_count}'))
    
    # V75-016: DB_ONLY_UNEXPLAINED count == 94
    db_only = sum(1 for r in prop_rows if r['classification'] == 'DB_ONLY_UNEXPLAINED')
    checks.append(('V75-016', 'DB_ONLY_UNEXPLAINED count == 94', db_only == 94, f'got {db_only}'))
    
    # V75-017: V21_ONLY_UNEXPLAINED count == 131
    v21_only = sum(1 for r in prop_rows if r['classification'] == 'V21_ONLY_UNEXPLAINED')
    checks.append(('V75-017', 'V21_ONLY_UNEXPLAINED count == 131', v21_only == 131, f'got {v21_only}'))
    
    # V75-018: Parent declaration evidence has 94 rows
    with open(STAGE0D_DIR / '72_batch02_parent_declaration_evidence.csv', 'r') as f:
        parent_rows = list(csv.DictReader(f))
    checks.append(('V75-018', 'Parent declaration evidence row count == 94', len(parent_rows) == 94, f'got {len(parent_rows)}'))
    
    # V75-019: PARENT_DECLARED count == 8
    parent_declared = sum(1 for r in parent_rows if r['attribution'] == 'PARENT_DECLARED')
    checks.append(('V75-019', 'PARENT_DECLARED count == 8', parent_declared == 8, f'got {parent_declared}'))
    
    # V75-020: UNEXPLAINED count == 86
    unexplained = sum(1 for r in parent_rows if r['attribution'] == 'UNEXPLAINED')
    checks.append(('V75-020', 'UNEXPLAINED count == 86', unexplained == 86, f'got {unexplained}'))
    
    # V75-021: Surplus attribution has 94 rows
    with open(STAGE0D_DIR / '73_batch02_surplus_attribution.csv', 'r') as f:
        attr_rows = list(csv.DictReader(f))
    checks.append(('V75-021', 'Surplus attribution row count == 94', len(attr_rows) == 94, f'got {len(attr_rows)}'))
    
    # V75-022: Classification report exists
    report_exists = (STAGE0D_DIR / '74_batch02_classification_closure_report.md').exists()
    checks.append(('V75-022', 'Classification report exists', report_exists, ''))
    
    # V75-023: Remaining manifest updated with assigned_batch
    with open(STAGE0D_DIR / '65_remaining_property_class_manifest.csv', 'r') as f:
        rem_rows = list(csv.DictReader(f))
    b02_count = sum(1 for r in rem_rows if r.get('assigned_batch') == 'B02')
    pending_count = sum(1 for r in rem_rows if r.get('assigned_batch') == 'PENDING')
    checks.append(('V75-023', 'Remaining manifest: 50 B02, 1033 PENDING', b02_count == 50 and pending_count == 1033, f'B02={b02_count}, PENDING={pending_count}'))
    
    # V75-024: Statement evidence has 1824 rows
    with open(STAGE0D_DIR / '68_batch02_statement_evidence.csv', 'r') as f:
        stmt_rows = list(csv.DictReader(f))
    checks.append(('V75-024', 'Statement evidence row count == 1824', len(stmt_rows) == 1824, f'got {len(stmt_rows)}'))
    
    # V75-025: No struct member overlap with class-level properties
    struct_names = set((r['class_id'], r['struct_member_name']) for r in struct_rows)
    class_names = set()
    for r in parse_rows:
        for n in r['v21_class_level_names'].split('|'):
            if n:
                class_names.add((r['class_id'], n))
    overlap = struct_names & class_names
    checks.append(('V75-025', 'Zero struct/class overlap', len(overlap) == 0, f'got {len(overlap)} overlaps'))
    
    # V75-026: 46 classes have primary_tree assigned (4 have 0 properties in both trees)
    primary_assigned = sum(1 for r in parse_rows if r['primary_tree'] != 'none')
    checks.append(('V75-026', '46 classes have primary_tree assigned (4 have 0 props)', primary_assigned == 46, f'got {primary_assigned}'))
    
    # V75-027: Reference status distribution matches (27 BOTH, 23 KIZOKY)
    both = sum(1 for r in ref_rows if r['resolution_status'] == 'BOTH_TREES_VERIFIED')
    kiz = sum(1 for r in ref_rows if r['resolution_status'] == 'KIZOKY_ONLY_VERIFIED')
    checks.append(('V75-027', 'Ref status: 27 BOTH, 23 KIZOKY', both == 27 and kiz == 23, f'BOTH={both}, KIZOKY={kiz}'))
    
    # V75-028: Reconciliation status distribution
    status_counts = Counter(r['reconciliation_status'] for r in recon_rows)
    expected = {'EXACT_MATCH': 18, 'DB_HAS_SURPLUS': 9, 'V21_HAS_SURPLUS': 15, 'BOTH_DIFFER': 8}
    status_ok = all(status_counts.get(k, 0) == v for k, v in expected.items())
    checks.append(('V75-028', 'Reconciliation status distribution matches', status_ok, f'got {dict(status_counts)}'))
    
    # V75-029: All 50 class_ids in worklist match reconciliation
    worklist_ids = set(r['class_id'] for r in rows)
    recon_ids = set(r['class_id'] for r in recon_rows)
    checks.append(('V75-029', 'Worklist class_ids == Reconciliation class_ids', worklist_ids == recon_ids, f'diff={worklist_ids ^ recon_ids}'))
    
    # V75-030: All 50 class_ids in worklist match parsed properties
    parse_ids = set(r['class_id'] for r in parse_rows)
    checks.append(('V75-030', 'Worklist class_ids == Parsed class_ids', worklist_ids == parse_ids, f'diff={worklist_ids ^ parse_ids}'))
    
    # Write validation CSV
    out_file = STAGE0D_DIR / '75_batch02_validation.csv'
    with open(out_file, 'w', newline='', encoding='utf-8') as f:
        writer = csv.writer(f)
        writer.writerow(['check_id', 'description', 'pass', 'details'])
        for check_id, desc, passed, details in checks:
            writer.writerow([check_id, desc, 'PASS' if passed else 'FAIL', details])
    
    print(f"Wrote validation: {out_file} ({len(checks)} checks)")
    
    # Summary
    passed = sum(1 for _, _, p, _ in checks if p)
    failed = len(checks) - passed
    print(f"Results: {passed} PASS, {failed} FAIL")
    
    for check_id, desc, passed, details in checks:
        if not passed:
            print(f"  FAIL: {check_id} - {desc} ({details})")
    
    return failed == 0

if __name__ == '__main__':
    success = main()
    exit(0 if success else 1)