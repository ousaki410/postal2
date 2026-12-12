#!/usr/bin/env python3
"""
Batch 04 Evidence Freezing - Compute SHA-256 hashes of all frozen inputs
"""
import hashlib
import os
from pathlib import Path

STAGE0D_DIR = Path("analysis/phase2d/property_recovery/stage0d")
PARSER_V2_DIR = STAGE0D_DIR / "parser_v2"

# All frozen inputs that must be hashed before Batch 04 execution
FROZEN_INPUTS = [
    # Database files (read-only)
    "database/postal2_reverse.sqlite3",
    "database/postal_reverse.sqlite3",
    
    # Parser V2.1 source (exclusive parser for Batch 04)
    "tools/phase2d/pilot_var_parser.py",
    "analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py",
    "analysis/phase2d/property_recovery/stage0d/parser_v2/13_parser_v2_1_regression_tests.py",
    
    # Batch 01 frozen deliverables
    "analysis/phase2d/property_recovery/stage0d/14_stage0d2a_batch01_worklist.csv",
    "analysis/phase2d/property_recovery/stage0d/39_batch01_db_surplus_detail.csv",
    "analysis/phase2d/property_recovery/stage0d/40_batch01_db_surplus_class_summary.csv",
    "analysis/phase2d/property_recovery/stage0d/41_batch01_parent_declaration_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/42_batch01_old_importer_false_positive_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/43_batch01_v21_parse_miss_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/44_batch01_db_surplus_attribution_report.md",
    "analysis/phase2d/property_recovery/stage0d/45_batch01_db_surplus_validation.csv",
    "analysis/phase2d/property_recovery/stage0d/46_batch01_db_surplus_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/47_batch01_classification_row_audit.csv",
    "analysis/phase2d/property_recovery/stage0d/48_batch01_struct_member_inventory.csv",
    "analysis/phase2d/property_recovery/stage0d/49_batch01_classification_closure_report.md",
    "analysis/phase2d/property_recovery/stage0d/50_batch01_classification_closure_validation.csv",
    "analysis/phase2d/property_recovery/stage0d/51_batch01_classification_closure_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/52_batch01_struct_mapping_reconciliation.csv",
    "analysis/phase2d/property_recovery/stage0d/53_batch01_attribution_cross_check.csv",
    "analysis/phase2d/property_recovery/stage0d/54_batch01_worklist_identity_summary.csv",
    "analysis/phase2d/property_recovery/stage0d/55_batch01_consistency_seal_report.md",
    "analysis/phase2d/property_recovery/stage0d/56_batch01_consistency_seal_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/57_batch01_struct_record_reconciliation.csv",
    "analysis/phase2d/property_recovery/stage0d/58_batch01_db_property_identity_reconciliation.csv",
    "analysis/phase2d/property_recovery/stage0d/59_batch01_class_metric_reconciliation.csv",
    "analysis/phase2d/property_recovery/stage0d/60_batch01_primary_attribution_identity_totals.csv",
    "analysis/phase2d/property_recovery/stage0d/61_batch01_final_statistical_reconciliation_report.md",
    "analysis/phase2d/property_recovery/stage0d/62_batch01_final_statistical_reconciliation_validation.csv",
    "analysis/phase2d/property_recovery/stage0d/63_batch01_final_statistical_reconciliation_manifest.sha256",
    
    # Batch 02 frozen deliverables
    "analysis/phase2d/property_recovery/stage0d/64_batch02_worklist.csv",
    "analysis/phase2d/property_recovery/stage0d/65_remaining_property_class_manifest.csv",
    "analysis/phase2d/property_recovery/stage0d/66_batch02_reference_resolution.csv",
    "analysis/phase2d/property_recovery/stage0d/67_batch02_parsed_properties.csv",
    "analysis/phase2d/property_recovery/stage0d/68_batch02_statement_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/69_batch02_struct_member_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/70_batch02_db_reconciliation.csv",
    "analysis/phase2d/property_recovery/stage0d/71_batch02_property_detail.csv",
    "analysis/phase2d/property_recovery/stage0d/72_batch02_parent_declaration_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/73_batch02_surplus_attribution.csv",
    "analysis/phase2d/property_recovery/stage0d/74_batch02_classification_closure_report.md",
    "analysis/phase2d/property_recovery/stage0d/75_batch02_validation.csv",
    "analysis/phase2d/property_recovery/stage0d/76_batch02_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/77_batch02_acceptance_stop_condition.md",
    "analysis/phase2d/property_recovery/stage0d/78_batch02_final_evidence_package_index.md",
    "analysis/phase2d/property_recovery/stage0d/79_batch02_final_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/80_batch02_remaining_population_reconciliation.csv",
    "analysis/phase2d/property_recovery/stage0d/81_batch02_class_identity_seal.md",
    "analysis/phase2d/property_recovery/stage0d/82_batch02_property_set_reconciliation.csv",
    "analysis/phase2d/property_recovery/stage0d/83_batch02_unexplained_86_audit.csv",
    "analysis/phase2d/property_recovery/stage0d/84_batch02_unresolved_surplus_report.md",
    "analysis/phase2d/property_recovery/stage0d/85_batch02_struct_integrity_reconciliation.csv",
    "analysis/phase2d/property_recovery/stage0d/86_batch02_artifact_inventory.csv",
    "analysis/phase2d/property_recovery/stage0d/87_batch02_statistical_seal_validation.csv",
    "analysis/phase2d/property_recovery/stage0d/88_batch02_statistical_seal_report.md",
    "analysis/phase2d/property_recovery/stage0d/89_batch02_statistical_seal_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/90_batch02_75_parent_chain_audit.csv",
    "analysis/phase2d/property_recovery/stage0d/91_batch02_8_native_metadata_audit.csv",
    "analysis/phase2d/property_recovery/stage0d/92_batch02_3_normalization_audit.csv",
    "analysis/phase2d/property_recovery/stage0d/93_batch02_94_identity_final_attribution.csv",
    
    # Batch 03 frozen deliverables
    "analysis/phase2d/property_recovery/stage0d/97_batch03_worklist.csv",
    "analysis/phase2d/property_recovery/stage0d/98_batch03_reference_resolution.csv",
    "analysis/phase2d/property_recovery/stage0d/99_batch03_parsed_properties.json",
    "analysis/phase2d/property_recovery/stage0d/100_batch03_parsed_properties.csv",
    "analysis/phase2d/property_recovery/stage0d/101_batch03_statement_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/102_batch03_struct_member_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/110_batch03_db_reconciliation.csv",
    "analysis/phase2d/property_recovery/stage0d/111_batch03_property_detail.csv",
    "analysis/phase2d/property_recovery/stage0d/112_batch03_parent_declaration_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/113_batch03_surplus_attribution.csv",
    "analysis/phase2d/property_recovery/stage0d/114_batch03_final_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/115_batch03_validation.csv",
    "analysis/phase2d/property_recovery/stage0d/116_batch03_substantive_validation.csv",
    "analysis/phase2d/property_recovery/stage0d/117_batch03_closure_audit_report.md",
    "analysis/phase2d/property_recovery/stage0d/118_batch03_audit_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/119_batch03_post_remaining_class_manifest.csv",
    "analysis/phase2d/property_recovery/stage0d/120_batch03_manifest65_integrity_check.csv",
    "analysis/phase2d/property_recovery/stage0d/121_batch03_primary_tree_selection_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/122_batch03_statistical_definition_index.csv",
    "analysis/phase2d/property_recovery/stage0d/123_batch03_final_artifact_inventory.csv",
    "analysis/phase2d/property_recovery/stage0d/124_batch03_supplementary_evidence_index.csv",
    "analysis/phase2d/property_recovery/stage0d/125_batch03_validation_coverage_classification.csv",
    "analysis/phase2d/property_recovery/stage0d/126_batch03_frozen_input_audit.csv",
    "analysis/phase2d/property_recovery/stage0d/127_batch03_supplementary_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/128_batch03_consistency_resolution.csv",
    "analysis/phase2d/property_recovery/stage0d/129_batch03_final_consistency_report.md",
    "analysis/phase2d/property_recovery/stage0d/130_batch03_final_artifact_inventory_v2.csv",
    
    # Batch 04 worklist (just created)
    "analysis/phase2d/property_recovery/stage0d/131_batch04_worklist.csv",
]

def sha256_file(path):
    """Compute SHA-256 hash of a file."""
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(8192), b''):
            h.update(chunk)
    return h.hexdigest()

def main():
    print("=== Batch 04 Evidence Freezing - SHA-256 Manifest ===\n")
    
    results = []
    missing = []
    
    for rel_path in FROZEN_INPUTS:
        abs_path = Path(rel_path)
        if abs_path.exists():
            hash_val = sha256_file(abs_path)
            size = abs_path.stat().st_size
            results.append((rel_path, hash_val, size))
            print(f"{hash_val}  {size:>12}  {rel_path}")
        else:
            missing.append(rel_path)
            print(f"MISSING: {rel_path}")
    
    if missing:
        print(f"\nWARNING: {len(missing)} files missing!")
        for m in missing:
            print(f"  {m}")
    
    # Write manifest
    manifest_path = STAGE0D_DIR / "132_batch04_frozen_evidence_manifest.sha256"
    with open(manifest_path, 'w') as f:
        f.write("# Batch 04 Frozen Evidence SHA-256 Manifest\n")
        f.write("# Generated before Batch 04 execution\n")
        f.write("# Format: sha256  size_bytes  relative_path\n\n")
        for rel_path, hash_val, size in results:
            f.write(f"{hash_val}  {size}  {rel_path}\n")
    
    print(f"\nManifest written to: {manifest_path}")
    print(f"Total files hashed: {len(results)}")
    print(f"Missing files: {len(missing)}")

if __name__ == "__main__":
    main()