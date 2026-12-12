#!/usr/bin/env python3
"""Freeze Batch 07 source and historical evidence with SHA-256 hashes."""
from __future__ import annotations

import csv
import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
STAGE0D = ROOT / "analysis/phase2d/property_recovery/stage0d"
WORKLIST = STAGE0D / "174_batch07_worklist.csv"
OUTPUT = STAGE0D / "176_batch07_frozen_evidence_manifest.sha256"

# Immutable upstream inputs used to select and reconcile Batch 07. Missing historical
# artifacts are reported, not silently omitted from the audit output.
FIXED_INPUTS = [
    # Database files (read-only)
    "database/postal2_reverse.sqlite3",
    "database/postal_reverse.sqlite3",
    
    # Parser V2.1 source (exclusive parser for Batch 07)
    "tools/phase2d/pilot_var_parser.py",
    "analysis/phase2d/property_recovery/stage0d/parser_v2/12_pilot_var_parser_v2_1.py",
    "analysis/phase2d/property_recovery/stage0d/parser_v2/13_parser_v2_1_regression_tests.py",
    
    # Batch 01 frozen deliverables
    "analysis/phase2d/property_recovery/stage0d/14_stage0d2a_batch01_worklist.csv",
    "analysis/phase2d/property_recovery/stage0d/63_batch01_final_statistical_reconciliation_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/64_batch02_worklist.csv",
    "analysis/phase2d/property_recovery/stage0d/65_remaining_property_class_manifest.csv",
    "analysis/phase2d/property_recovery/stage0d/79_batch02_final_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/97_batch03_worklist.csv",
    "analysis/phase2d/property_recovery/stage0d/114_batch03_final_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/119_batch03_post_remaining_class_manifest.csv",
    "analysis/phase2d/property_recovery/stage0d/129_batch03_final_consistency_report.md",
    "analysis/phase2d/property_recovery/stage0d/131_batch04_worklist.csv",
    "analysis/phase2d/property_recovery/stage0d/132_batch04_frozen_evidence_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/133_batch04_reference_resolution.csv",
    "analysis/phase2d/property_recovery/stage0d/134_batch04_parsed_properties.json",
    "analysis/phase2d/property_recovery/stage0d/135_batch04_parsed_properties.csv",
    "analysis/phase2d/property_recovery/stage0d/136_batch04_statement_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/137_batch04_struct_member_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/138_batch04_consolidated_properties.csv",
    "analysis/phase2d/property_recovery/stage0d/139_batch04_db_reconciliation.csv",
    "analysis/phase2d/property_recovery/stage0d/140_batch04_property_detail.csv",
    "analysis/phase2d/property_recovery/stage0d/141_batch04_parent_declaration_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/142_batch04_surplus_attribution.csv",
    "analysis/phase2d/property_recovery/stage0d/143_batch04_remaining_933_manifest.csv",
    "analysis/phase2d/property_recovery/stage0d/144_batch04_primary_tree_selection_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/145_batch04_statistical_definition_index.csv",
    "analysis/phase2d/property_recovery/stage0d/146_batch04_final_artifact_inventory.csv",
    "analysis/phase2d/property_recovery/stage0d/147_batch04_supplementary_manifest.sha256",
    
    # Batch 05 frozen deliverables
    "analysis/phase2d/property_recovery/stage0d/148_batch05_worklist.csv",
    "analysis/phase2d/property_recovery/stage0d/149_batch05_post_remaining_class_manifest.csv",
    "analysis/phase2d/property_recovery/stage0d/150_batch05_frozen_evidence_manifest.sha256",
    
    # Batch 06 frozen deliverables
    "analysis/phase2d/property_recovery/stage0d/161_batch06_worklist.csv",
    "analysis/phase2d/property_recovery/stage0d/162_batch06_post_remaining_class_manifest.csv",
    "analysis/phase2d/property_recovery/stage0d/163_batch06_frozen_evidence_manifest.sha256",
    "analysis/phase2d/property_recovery/stage0d/164_batch06_source_resolution.csv",
    "analysis/phase2d/property_recovery/stage0d/165_batch06_parsed_properties.json",
    "analysis/phase2d/property_recovery/stage0d/166_batch06_parsed_properties.csv",
    "analysis/phase2d/property_recovery/stage0d/167_batch06_statement_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/168_batch06_struct_member_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/169_batch06_consolidated_properties.csv",
    "analysis/phase2d/property_recovery/stage0d/170_batch06_db_reconciliation.csv",
    "analysis/phase2d/property_recovery/stage0d/171_batch06_property_detail.csv",
    "analysis/phase2d/property_recovery/stage0d/172_batch06_parent_declaration_evidence.csv",
    "analysis/phase2d/property_recovery/stage0d/173_batch06_surplus_attribution.csv",
    "analysis/phase2d/property_recovery/stage0d/116_batch06_substantive_validation.csv",
    "analysis/phase2d/property_recovery/stage0d/117_batch06_closure_audit_report.md",
    "analysis/phase2d/property_recovery/stage0d/118_batch06_audit_manifest.sha256",
]


def sha256_file(path: Path) -> str:
    """Compute SHA-256 hash of a file."""
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def main() -> int:
    if not WORKLIST.is_file():
        raise SystemExit(f"Missing required worklist: {WORKLIST.relative_to(ROOT)}")

    inputs: set[str] = set(FIXED_INPUTS)
    with WORKLIST.open(newline="", encoding="utf-8-sig") as stream:
        rows = list(csv.DictReader(stream))
    if len(rows) != 50:
        raise SystemExit(f"Expected 50 worklist rows, found {len(rows)}")

    # Freeze all extant candidate source files cited in the worklist, including the
    # non-primary alternative when both trees contain a class.
    for row in rows:
        for field in ("available_stp_paths", "available_kizoky_paths"):
            source_path = row.get(field, "").strip()
            if source_path:
                inputs.add(source_path)

    hashed: list[tuple[str, str, int]] = []
    missing: list[str] = []
    for relative in sorted(inputs):
        path = ROOT / relative
        if not path.is_file():
            missing.append(relative)
            continue
        hashed.append((relative, sha256_file(path), path.stat().st_size))

    with OUTPUT.open("w", encoding="utf-8", newline="\n") as stream:
        stream.write("# Batch 07 Frozen Evidence SHA-256 Manifest\n")
        stream.write("# Generated before Batch 07 parsing and reconciliation\n")
        stream.write("# Format: sha256  size_bytes  relative_path\n")
        for relative, digest, size in hashed:
            stream.write(f"{digest}  {size}  {relative}\n")
        stream.write(f"# Missing inputs: {len(missing)}\n")
        for relative in missing:
            stream.write(f"# MISSING  {relative}\n")

    print(f"Worklist identities: {len(rows)}")
    print(f"Evidence files hashed: {len(hashed)}")
    print(f"Missing inputs: {len(missing)}")
    print(f"Manifest: {OUTPUT.relative_to(ROOT)}")
    return 1 if missing else 0


if __name__ == "__main__":
    raise SystemExit(main())