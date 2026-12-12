#!/usr/bin/env python3
"""Compute SHA-256 manifest for deliverables 57-62 (63 is self-referential)."""
import hashlib
from pathlib import Path

STAGE0D_DIR = Path('/agent_data/Projects/postal_rebuilt/analysis/phase2d/property_recovery/stage0d')

FILES = [
    '57_batch01_struct_record_reconciliation.csv',
    '58_batch01_db_property_identity_reconciliation.csv',
    '59_batch01_class_metric_reconciliation.csv',
    '60_batch01_primary_attribution_identity_totals.csv',
    '61_batch01_final_statistical_reconciliation_report.md',
    '62_batch01_final_statistical_reconciliation_validation.csv',
]

def sha256_file(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(8192), b''):
            h.update(chunk)
    return h.hexdigest()

lines = []
lines.append('# Stage 0D-2A — Batch 01 Final Statistical Reconciliation Manifest')
lines.append('# SHA-256 hashes of deliverables 57-62 (deliverable 63 is self-referential)')
lines.append('# Verify with: sha256sum -c 63_batch01_final_statistical_reconciliation_manifest.sha256')
lines.append('')

for fname in FILES:
    fpath = STAGE0D_DIR / fname
    if not fpath.exists():
        print(f'MISSING: {fname}')
        continue
    digest = sha256_file(fpath)
    lines.append(f'{digest}  {fname}')
    print(f'{digest}  {fname}')

lines.append('')
lines.append('# Note: deliverable 63 (this manifest) cannot contain its own hash.')
lines.append('# It is verified by recomputing hashes of 57-62 against the values above.')

manifest_path = STAGE0D_DIR / '63_batch01_final_statistical_reconciliation_manifest.sha256'
with open(manifest_path, 'w', encoding='utf-8') as f:
    f.write('\n'.join(lines) + '\n')

print(f'\nManifest written: {manifest_path}')
