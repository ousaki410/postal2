#!/usr/bin/env python3
"""
Build final Batch 03 manifest with SHA-256 hashes for all deliverables.
"""
import hashlib
import csv
from pathlib import Path

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')

def sha256_file(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(8192), b''):
            h.update(chunk)
    return h.hexdigest()

def main():
    # All Batch 03 deliverables
    deliverables = [
        '97_batch03_worklist.csv',
        '98_batch03_reference_resolution.csv',
        '99_batch03_parsed_properties.json',
        '100_batch03_parsed_properties.csv',
        '101_batch03_statement_evidence.csv',
        '102_batch03_struct_member_evidence.csv',
        '110_batch03_db_reconciliation.csv',
        '111_batch03_property_detail.csv',
        '112_batch03_parent_declaration_evidence.csv',
        '113_batch03_surplus_attribution.csv',
    ]
    
    # Also include frozen inputs for integrity
    frozen_inputs = [
        '63_batch01_final_statistical_reconciliation_manifest.sha256',
        '79_batch02_final_manifest.sha256',
        '89_batch02_statistical_seal_manifest.sha256',
        '96_batch02_attribution_confidence_manifest.sha256',
    ]
    
    # Database and parser files
    db_files = [
        '../../database/postal2_reverse.sqlite3',
        '../../database/postal_reverse.sqlite3',
    ]
    
    parser_files = [
        '../../tools/phase2d/pilot_var_parser.py',
        'parser_v2/12_pilot_var_parser_v2_1.py',
        'parser_v2/13_parser_v2_1_regression_tests.py',
    ]
    
    all_files = deliverables + frozen_inputs + db_files + parser_files
    
    out_file = STAGE0D_DIR / '114_batch03_final_manifest.sha256'
    with open(out_file, 'w') as f:
        for rel_path in all_files:
            full_path = STAGE0D_DIR / rel_path
            if full_path.exists():
                h = sha256_file(full_path)
                f.write(f"{h}  {rel_path}\n")
            else:
                f.write(f"MISSING  {rel_path}\n")
    
    print(f"Wrote manifest: {out_file}")
    
    # Also create a validation CSV
    validation_rows = []
    for rel_path in all_files:
        full_path = STAGE0D_DIR / rel_path
        if full_path.exists():
            h = sha256_file(full_path)
            size = full_path.stat().st_size
            validation_rows.append({
                'file': rel_path,
                'sha256': h,
                'size_bytes': size,
                'exists': 'Y'
            })
        else:
            validation_rows.append({
                'file': rel_path,
                'sha256': 'MISSING',
                'size_bytes': 0,
                'exists': 'N'
            })
    
    val_file = STAGE0D_DIR / '115_batch03_validation.csv'
    with open(val_file, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=['file', 'sha256', 'size_bytes', 'exists'])
        writer.writeheader()
        writer.writerows(validation_rows)
    
    print(f"Wrote validation: {val_file}")

if __name__ == '__main__':
    main()