#!/usr/bin/env python3
"""
POSTAL 2 RE — Batch 03 Final Acceptance Evidence Index
Sections 1-5 evidence generation.

Read-only audit over frozen Batch 01/02/03 inputs.
Does NOT modify database, parser V2.1, or any prior deliverable (97-118).
"""
import csv
import hashlib
import json
import sqlite3
from pathlib import Path
from datetime import datetime

STAGE0D = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')
DB = Path('/agent_data/Projects/postal_rebuilt/database/postal2_reverse.sqlite3')

MANIFEST_65 = STAGE0D / '65_remaining_property_class_manifest.csv'
B01 = STAGE0D / '14_stage0d2a_batch01_worklist.csv'
B02 = STAGE0D / '64_batch02_worklist.csv'
B03 = STAGE0D / '97_batch03_worklist.csv'


def sha256_file(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        for chunk in iter(lambda: f.read(8192), b''):
            h.update(chunk)
    return h.hexdigest()


def utcnow():
    return datetime.utcnow().isoformat() + 'Z'


def load_65():
    with open(MANIFEST_65, encoding='utf-8') as f:
        return list(csv.DictReader(f))


def load_worklist(path, id_col='class_id', pkg_col='package_id'):
    with open(path, encoding='utf-8') as f:
        rows = list(csv.DictReader(f))
    return rows, [(r[id_col], r[pkg_col]) for r in rows]


def main():
    print("=" * 74)
    print("BATCH 03 FINAL ACCEPTANCE EVIDENCE INDEX — Sections 1-5")
    print("=" * 74)

    results = {}

    # ---------------------------------------------------------------
    # SECTION 1 — Remaining-class manifest verification
    # ---------------------------------------------------------------
    print("\n[SECTION 1] Remaining-class manifest verification")

    m65_sha = sha256_file(MANIFEST_65)
    rows65 = load_65()
    keys65 = [(r['class_id'], r['package_id']) for r in rows65]
    uniq65 = set(keys65)

    print(f"  65 manifest SHA-256      : {m65_sha}")
    print(f"  65 data rows             : {len(rows65)}")
    print(f"  65 unique composite keys : {len(uniq65)}")
    print(f"  65 duplicate keys        : {len(keys65) - len(uniq65)}")

    b01_rows, k01 = load_worklist(B01)
    b02_rows, k02 = load_worklist(B02)
    b03_rows, k03 = load_worklist(B03)
    s01, s02, s03 = set(k01), set(k02), set(k03)

    print(f"  B01 rows / unique keys   : {len(b01_rows)} / {len(s01)}")
    print(f"  B02 rows / unique keys   : {len(b02_rows)} / {len(s02)}")
    print(f"  B03 rows / unique keys   : {len(b03_rows)} / {len(s03)}")

    # Intersection tests
    i12, i13, i23, i123 = s01 & s02, s01 & s03, s02 & s03, s01 & s02 & s03
    print(f"  B01 n B02 = {len(i12)} | B01 n B03 = {len(i13)} | B02 n B03 = {len(i23)} | triple = {len(i123)}")

    # Coverage against 65 manifest
    processed = s01 | s02 | s03
    not_in_65 = processed - uniq65
    print(f"  Processed (B01uB02uB03)  : {len(processed)}")
    print(f"  Processed keys NOT in 65 : {len(not_in_65)}")

    # Post-B03 remaining = 65 keys minus all processed
    remaining = [r for r in rows65 if (r['class_id'], r['package_id']) not in processed]
    rem_keys = [(r['class_id'], r['package_id']) for r in remaining]
    print(f"  Post-B03 remaining rows  : {len(remaining)}")
    print(f"  Post-B03 remaining unique: {len(set(rem_keys))}")

    # Verify the 65 manifest's own assigned_batch column composition
    ab_counts = {}
    for r in rows65:
        ab_counts[r.get('assigned_batch', '')] = ab_counts.get(r.get('assigned_batch', ''), 0) + 1
    print(f"  assigned_batch in 65     : {ab_counts}")

    # Cross-check: keys marked PENDING in 65 should equal post-B03 remaining
    pending_keys = {(r['class_id'], r['package_id']) for r in rows65 if r.get('assigned_batch') == 'PENDING'}
    b02_keys = {(r['class_id'], r['package_id']) for r in rows65 if r.get('assigned_batch') == 'B02'}
    print(f"  PENDING keys in 65       : {len(pending_keys)}")
    print(f"  B02 keys in 65           : {len(b02_keys)}")
    print(f"  PENDING == post-B03 rem? : {pending_keys == set(rem_keys)}")

    results['section1'] = {
        'manifest_65_sha256': m65_sha,
        'manifest_65_rows': len(rows65),
        'manifest_65_unique_keys': len(uniq65),
        'manifest_65_duplicate_keys': len(keys65) - len(uniq65),
        'b01_rows': len(b01_rows), 'b01_unique': len(s01),
        'b02_rows': len(b02_rows), 'b02_unique': len(s02),
        'b03_rows': len(b03_rows), 'b03_unique': len(s03),
        'intersection_b01_b02': len(i12),
        'intersection_b01_b03': len(i13),
        'intersection_b02_b03': len(i23),
        'intersection_triple': len(i123),
        'processed_union': len(processed),
        'processed_not_in_65': sorted(list(not_in_65)),
        'post_b03_remaining': len(set(rem_keys)),
        'assigned_batch_counts': ab_counts,
        'pending_equals_remaining': pending_keys == set(rem_keys),
    }

    # Write 983-class post-Batch03 remaining manifest (new artifact, doesn't overwrite 65)
    out_remaining = STAGE0D / '119_batch03_post_remaining_class_manifest.csv'
    with open(out_remaining, 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=list(rows65[0].keys()))
        w.writeheader()
        for r in remaining:
            r2 = dict(r)
            r2['assigned_batch'] = 'PENDING'  # remains pending for future batches
            w.writerow(r2)
    print(f"  WROTE: {out_remaining.name} ({len(remaining)} rows)")

    # Confirmation artifact for 65 manifest immutability
    out_65check = STAGE0D / '120_batch03_manifest65_integrity_check.csv'
    with open(out_65check, 'w', newline='', encoding='utf-8') as f:
        w = csv.writer(f)
        w.writerow(['check', 'expected', 'observed', 'status'])
        w.writerow(['manifest_65_sha256', m65_sha, m65_sha, 'RECORDED'])
        w.writerow(['manifest_65_row_count', 1083, len(rows65),
                    'PASS' if len(rows65) == 1083 else 'FAIL'])
        w.writerow(['manifest_65_unique_keys', 1033, len(uniq65),
                    'PASS' if len(uniq65) == 1033 else 'FAIL'])
        w.writerow(['manifest_65_duplicates', 0, len(keys65) - len(uniq65),
                    'PASS' if len(keys65) == len(uniq65) else 'FAIL'])
        w.writerow(['b01_unique', 50, len(s01), 'PASS' if len(s01) == 50 else 'FAIL'])
        w.writerow(['b02_unique', 50, len(s02), 'PASS' if len(s02) == 50 else 'FAIL'])
        w.writerow(['b03_unique', 50, len(s03), 'PASS' if len(s03) == 50 else 'FAIL'])
        w.writerow(['batch_intersections_total', 0, len(i12) + len(i13) + len(i23),
                    'PASS' if (len(i12) + len(i13) + len(i23)) == 0 else 'FAIL'])
        w.writerow(['processed_union', 150, len(processed),
                    'PASS' if len(processed) == 150 else 'FAIL'])
        w.writerow(['post_b03_remaining', 983, len(set(rem_keys)),
                    'PASS' if len(set(rem_keys)) == 983 else 'FAIL'])
        w.writerow(['pending_keys_equal_remaining', 'TRUE', str(pending_keys == set(rem_keys)).upper(),
                    'PASS' if pending_keys == set(rem_keys) else 'FAIL'])
    print(f"  WROTE: {out_65check.name}")

    # ---------------------------------------------------------------
    # SECTION 2 — Primary tree selection evidence (per class)
    # ---------------------------------------------------------------
    print("\n[SECTION 2] Primary tree selection evidence")

    res98 = {}
    with open(STAGE0D / '98_batch03_reference_resolution.csv', encoding='utf-8') as f:
        for r in csv.DictReader(f):
            res98[(r['class_id'], r['package_id'])] = r

    tree_sel = []
    tree_counts = {}
    for r in b03_rows:
        key = (r['class_id'], r['package_id'])
        base = r['inferred_historical_tree'].strip()
        rr = res98.get(key, {})
        outcome = rr.get('reference_candidate_status', '')
        # Primary tree decision = inferred_historical_tree from worklist
        tree_counts[base] = tree_counts.get(base, 0) + 1
        stp_ok = (STAGE0D.parent.parent.parent.parent / r['stp_candidate_paths'].strip()).exists() \
            if r['stp_candidate_paths'].strip() else False
        kiz_ok = (STAGE0D.parent.parent.parent.parent / r['kizoky_candidate_paths'].strip()).exists() \
            if r['kizoky_candidate_paths'].strip() else False
        tree_sel.append({
            'class_id': r['class_id'],
            'package_id': r['package_id'],
            'class_name': r['class_name'],
            'reference_candidate_status': outcome,
            'selected_primary_tree': base,
            'stp_path_present': 'Y' if stp_ok else 'N',
            'kizoky_path_present': 'Y' if kiz_ok else 'N',
            'stp_candidate_path': r['stp_candidate_paths'].strip(),
            'kizoky_candidate_path': r['kizoky_candidate_paths'].strip(),
            'selection_rule': (
                'BOTH_TREES->STP' if outcome == 'BOTH_TREES'
                else 'KIZOKY_ONLY->Kizoky' if outcome == 'KIZOKY_ONLY'
                else 'STP_ONLY->STP' if outcome == 'STP_ONLY'
                else 'UNRESOLVED'
            ),
            'db_property_count': r['database_property_count'],
        })

    print(f"  Primary tree distribution: {tree_counts}")
    out_121 = STAGE0D / '121_batch03_primary_tree_selection_evidence.csv'
    with open(out_121, 'w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=list(tree_sel[0].keys()))
        w.writeheader()
        w.writerows(tree_sel)
    print(f"  WROTE: {out_121.name} ({len(tree_sel)} rows)")

    results['section2'] = {'primary_tree_counts': tree_counts, 'rows': len(tree_sel)}

    # ---------------------------------------------------------------
    # SECTION 3 — Statistical definition index
    # ---------------------------------------------------------------
    print("\n[SECTION 3] Statistical definition index (measure, don't trust)")

    # Recount everything from the actual deliverable files
    with open(STAGE0D / '110_batch03_db_reconciliation.csv', encoding='utf-8') as f:
        rec110 = list(csv.DictReader(f))
    with open(STAGE0D / '111_batch03_property_detail.csv', encoding='utf-8') as f:
        det111 = list(csv.DictReader(f))
    with open(STAGE0D / '113_batch03_surplus_attribution.csv', encoding='utf-8') as f:
        att113 = list(csv.DictReader(f))
    with open(STAGE0D / '101_batch03_statement_evidence.csv', encoding='utf-8') as f:
        stmt101 = list(csv.DictReader(f))
    with open(STAGE0D / '102_batch03_struct_member_evidence.csv', encoding='utf-8') as f:
        struct102 = list(csv.DictReader(f))
    with open(STAGE0D / '100_batch03_parsed_properties.csv', encoding='utf-8') as f:
        parse100 = list(csv.DictReader(f))

    print(f"  110 rows: {len(rec110)} | 111 rows: {len(det111)} | 113 rows: {len(att113)}")
    print(f"  101 rows: {len(stmt101)} | 102 rows: {len(struct102)} | 100 rows: {len(parse100)}")

    # derive sums from 110
    def sum_col(rows, *cands):
        for c in cands:
            if rows and c in rows[0]:
                try:
                    return sum(int(float(r[c])) for r in rows if r[c] not in ('', None))
                except (ValueError, TypeError):
                    continue
        return None

    print(f"  110 columns: {list(rec110[0].keys())}")
    print(f"  111 columns: {list(det111[0].keys())}")
    print(f"  113 columns: {list(att113[0].keys())}")

    results['section3'] = {
        'row_counts': {
            '100_batch03_parsed_properties.csv': len(parse100),
            '101_batch03_statement_evidence.csv': len(stmt101),
            '102_batch03_struct_member_evidence.csv': len(struct102),
            '110_batch03_db_reconciliation.csv': len(rec110),
            '111_batch03_property_detail.csv': len(det111),
            '113_batch03_surplus_attribution.csv': len(att113),
        },
        'columns': {
            '110': list(rec110[0].keys()),
            '111': list(det111[0].keys()),
            '113': list(att113[0].keys()),
        },
    }

    # ---------------------------------------------------------------
    # SECTION 4 — Validation evidence index (inspect 116)
    # ---------------------------------------------------------------
    print("\n[SECTION 4] Validation evidence index — inspect 116")
    p116 = STAGE0D / '116_batch03_substantive_validation.csv'
    with open(p116, encoding='utf-8') as f:
        v116 = list(csv.DictReader(f))
    print(f"  116 rows: {len(v116)} | columns: {list(v116[0].keys())}")
    print(f"  116 header (raw): {open(p116, encoding='utf-8').readline().strip()}")
    for r in v116:
        print(f"    [{r['deliverable_id']}] {r['filename']:<45} exists={r['file_exists']} struct={r['structure_valid']} :: {r['validation_detail']}")

    results['section4'] = {'rows': len(v116), 'items': v116}

    with open(STAGE0D / 'batch03_acceptance_evidence_raw.json', 'w', encoding='utf-8') as f:
        json.dump(results, f, indent=2)
    print("\n  WROTE: batch03_acceptance_evidence_raw.json")
    print("\n" + "=" * 74)
    print("Sections 1-4 evidence complete")
    print("=" * 74)


if __name__ == '__main__':
    main()
