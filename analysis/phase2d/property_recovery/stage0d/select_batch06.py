#!/usr/bin/env python3
"""
Select Batch 06 classes (next 50 PENDING classes in deterministic order)
and produce 161_batch06_worklist.csv and 162_batch06_post_remaining_class_manifest.csv.
"""
import csv
from pathlib import Path

STAGE0D = Path("analysis/phase2d/property_recovery/stage0d")
MANIFEST_IN = STAGE0D / "149_batch05_post_remaining_class_manifest.csv"
WORKLIST_OUT = STAGE0D / "161_batch06_worklist.csv"
MANIFEST_OUT = STAGE0D / "162_batch06_post_remaining_class_manifest.csv"


def main():
    print("=== Batch 06 Selection & Post-Remaining Manifest Generation ===\n")

    with open(MANIFEST_IN, "r", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))

    print(f"Loaded {len(rows)} classes from {MANIFEST_IN.name}")

    pending_rows = [r for r in rows if r.get("assigned_batch") == "PENDING"]
    print(f"Found {len(pending_rows)} PENDING classes")

    selected = pending_rows[:50]
    print(f"Selected first {len(selected)} classes for Batch 06")

    # Prepare worklist rows
    worklist_rows = []
    selected_keys = set()

    for idx, r in enumerate(selected, 1):
        key = (r["class_id"], r["package_id"])
        selected_keys.add(key)
        
        w_row = dict(r)
        w_row["assigned_batch"] = "BATCH_06"
        w_row["original_manifest_pos"] = str(rows.index(r) + 1)
        w_row["selection_seq"] = str(idx)
        w_row["selection_rationale"] = f"Deterministic ascending (class_id, package_id) order from Artifact 149"
        worklist_rows.append(w_row)

    # Write 161_batch06_worklist.csv
    worklist_fieldnames = list(rows[0].keys())
    for extra in ["original_manifest_pos", "selection_seq", "selection_rationale"]:
        if extra not in worklist_fieldnames:
            worklist_fieldnames.append(extra)

    with open(WORKLIST_OUT, "w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=worklist_fieldnames)
        writer.writeheader()
        writer.writerows(worklist_rows)
    print(f"Wrote {len(worklist_rows)} rows to {WORKLIST_OUT.name}")

    # Prepare updated manifest
    post_rows = []
    for r in rows:
        r_copy = dict(r)
        key = (r["class_id"], r["package_id"])
        if key in selected_keys:
            r_copy["assigned_batch"] = "BATCH_06"
        post_rows.append(r_copy)

    with open(MANIFEST_OUT, "w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        writer.writerows(post_rows)
    print(f"Wrote {len(post_rows)} rows to {MANIFEST_OUT.name}")

    # Summary
    b06_count = sum(1 for r in post_rows if r["assigned_batch"] == "BATCH_06")
    pending_count = sum(1 for r in post_rows if r["assigned_batch"] == "PENDING")
    print(f"\nSummary: BATCH_06={b06_count}, PENDING={pending_count}")


if __name__ == "__main__":
    main()
