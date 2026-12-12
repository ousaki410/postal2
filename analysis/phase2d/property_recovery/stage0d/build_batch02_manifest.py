#!/usr/bin/env python3
"""
Generate SHA-256 manifest for Batch 02 deliverables (64-75).
"""
import hashlib
from pathlib import Path

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')

def sha256_file(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(8192), b''):
            h.update(chunk)
    return h.hexdigest()

def main():
    files = [
        '64_batch02_worklist.csv',
        '65_remaining_property_class_manifest.csv',
        '66_batch02_reference_resolution.csv',
        '67_batch02_parsed_properties.csv',
        '68_batch02_statement_evidence.csv',
        '69_batch02_struct_member_evidence.csv',
        '70_batch02_db_reconciliation.csv',
        '71_batch02_property_detail.csv',
        '72_batch02_parent_declaration_evidence.csv',
        '73_batch02_surplus_attribution.csv',
        '74_batch02_classification_closure_report.md',
        '75_batch02_validation.csv',
        '77_batch02_acceptance_stop_condition.md',
        '78_batch02_final_evidence_package_index.md',
    ]
    
    out_file = STAGE0D_DIR / '79_batch02_final_manifest.sha256'
    # Also write to 76 for backwards compatibility
    out_file_76 = STAGE0D_DIR / '76_batch02_manifest.sha256'
    
    with open(out_file, 'w') as f:
        for fname in files:
            path = STAGE0D_DIR / fname
            if path.exists():
                digest = sha256_file(path)
                f.write(f"{digest}  {fname}\n")
                print(f"  {digest}  {fname}")
            else:
                print(f"  MISSING: {fname}")
    
    # Duplicate to 76
    import shutil
    shutil.copyfile(out_file, out_file_76)
    
    print(f"\nWrote manifest: {out_file} (and copied to 76_batch02_manifest.sha256)")
    
    # Verify
    import subprocess
    result = subprocess.run(
        ['sha256sum', '-c', str(out_file)],
        cwd=str(STAGE0D_DIR),
        capture_output=True,
        text=True
    )
    print(f"\nVerification:\n{result.stdout}")
    if result.returncode != 0:
        print(f"Errors:\n{result.stderr}")

if __name__ == '__main__':
    main()