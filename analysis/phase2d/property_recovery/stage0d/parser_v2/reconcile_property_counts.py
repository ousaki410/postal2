#!/usr/bin/env python3
"""
Stage 0D-2A Batch 01 — Property Count Reconciliation.

Compute all required counts from the V2.1 results:
1. Total source-specific property records
2. Distinct property names across all 74 file instances
3. Distinct property names within STP
4. Distinct property names within Kizoky
5. Distinct names per V5100 class identity
6. Duplicate property names within one source file
7. Same class/name declared in both source trees
8. Same property name appearing across different packages

Record identity: source_tree, package_id, class_id, property_name
"""

import json
import csv
import os
from collections import defaultdict

BASE = os.path.dirname(os.path.abspath(__file__))
V21_JSON = os.path.join(BASE, "batch01_v21_full_results.json")
PROP_INV_CSV = os.path.join(BASE, "20_batch01_74_property_inventory.csv")
WORKLIST_CSV = os.path.join(BASE, "18_batch01_74_revalidation_worklist.csv")


def load_v21_json():
    with open(V21_JSON, "r") as f:
        return json.load(f)


def load_prop_inventory():
    rows = []
    with open(PROP_INV_CSV, "r") as f:
        reader = csv.DictReader(f)
        for row in reader:
            rows.append(row)
    return rows


def load_worklist():
    rows = []
    with open(WORKLIST_CSV, "r") as f:
        reader = csv.DictReader(f)
        for row in reader:
            rows.append(row)
    return rows


def main():
    v21 = load_v21_json()
    prop_inv = load_prop_inventory()
    worklist = load_worklist()

    # Build mappings from worklist
    # class_id -> (package_id, package_name, class_name)
    class_info = {}
    for row in worklist:
        class_info[row["class_id"]] = {
            "package_id": row["package_id"],
            "package_name": row["package_name"],
            "class_name": row["class_name"],
        }

    # 1. Total source-specific property records
    # This is the total rows in property_inventory.csv (1612)
    total_source_records = len(prop_inv)

    # 2. Distinct property names across all 74 file instances
    all_names = set()
    for row in prop_inv:
        all_names.add(row["property_name"])
    distinct_all = len(all_names)

    # 3. Distinct property names within STP
    stp_names = set()
    for row in prop_inv:
        if row["source_tree"] == "stp":
            stp_names.add(row["property_name"])
    distinct_stp = len(stp_names)

    # 4. Distinct property names within Kizoky
    kizoky_names = set()
    for row in prop_inv:
        if row["source_tree"] == "kizoky":
            kizoky_names.add(row["property_name"])
    distinct_kizoky = len(kizoky_names)

    # 5. Distinct names per V5100 class identity
    # class_id -> set of property names
    class_names = defaultdict(set)
    for row in prop_inv:
        class_names[row["class_id"]].add(row["property_name"])

    # 6. Duplicate property names within one source file
    # (source_tree, source_path, property_name) -> count
    file_name_counts = defaultdict(int)
    for row in prop_inv:
        key = (row["source_tree"], row["source_path"], row["property_name"])
        file_name_counts[key] += 1

    duplicates_within_file = {k: v for k, v in file_name_counts.items() if v > 1}

    # 7. Same class/name declared in both source trees
    # (class_id, property_name) -> set of source_trees
    class_name_trees = defaultdict(set)
    for row in prop_inv:
        key = (row["class_id"], row["property_name"])
        class_name_trees[key].add(row["source_tree"])

    both_trees = {k: v for k, v in class_name_trees.items() if len(v) == 2}

    # 8. Same property name appearing across different packages
    # property_name -> set of package_ids (via class_id -> package_id mapping)
    name_packages = defaultdict(set)
    for row in prop_inv:
        cid = row["class_id"]
        pkg_id = class_info.get(cid, {}).get("package_id", "")
        name_packages[row["property_name"]].add(pkg_id)

    cross_package = {k: v for k, v in name_packages.items() if len(v) > 1}

    # Also compute: total statements
    total_statements = sum(item["parsed_count"] for item in v21)

    # Per-file duplicate details
    file_dup_details = []
    for (source_tree, source_path, prop_name), count in sorted(duplicates_within_file.items()):
        file_dup_details.append({
            "source_tree": source_tree,
            "source_path": source_path,
            "property_name": prop_name,
            "count": count,
        })

    # Both trees details
    both_trees_details = []
    for (class_id, prop_name), trees in sorted(both_trees.items()):
        info = class_info.get(class_id, {})
        both_trees_details.append({
            "class_id": class_id,
            "class_name": info.get("class_name", ""),
            "package_name": info.get("package_name", ""),
            "property_name": prop_name,
            "trees": ";".join(sorted(trees)),
        })

    # Cross-package details
    cross_package_details = []
    for prop_name, packages in sorted(cross_package.items()):
        cross_package_details.append({
            "property_name": prop_name,
            "package_count": len(packages),
            "packages": ";".join(sorted(packages)),
        })

    # Write the main reconciliation CSV
    out_csv = os.path.join(BASE, "31_batch01_property_count_reconciliation.csv")
    with open(out_csv, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow([
            "metric", "value", "definition"
        ])
        writer.writerow([
            "total_source_specific_property_records",
            total_source_records,
            "Total rows in 20_batch01_74_property_inventory.csv (one row per source file per property name per declaration)"
        ])
        writer.writerow([
            "distinct_property_names_all_74_files",
            distinct_all,
            "Unique property_name values across all 74 file instances (both trees combined)"
        ])
        writer.writerow([
            "distinct_property_names_stp",
            distinct_stp,
            "Unique property_name values in STP tree only"
        ])
        writer.writerow([
            "distinct_property_names_kizoky",
            distinct_kizoky,
            "Unique property_name values in Kizoky tree only"
        ])
        writer.writerow([
            "total_parsed_statements",
            total_statements,
            "Sum of parsed_count across all 74 V2.1 results (1,559)"
        ])
        writer.writerow([
            "duplicate_names_within_one_source_file",
            len(duplicates_within_file),
            "Count of (source_tree, source_path, property_name) tuples appearing >1 time"
        ])
        writer.writerow([
            "same_class_name_in_both_trees",
            len(both_trees),
            "Count of (class_id, property_name) pairs present in both STP and Kizoky"
        ])
        writer.writerow([
            "same_property_name_across_packages",
            len(cross_package),
            "Count of property_name values appearing in >1 distinct package_id"
        ])

    print(f"Wrote: {out_csv}")
    print(f"Total source records: {total_source_records}")
    print(f"Distinct all: {distinct_all}")
    print(f"Distinct STP: {distinct_stp}")
    print(f"Distinct Kizoky: {distinct_kizoky}")
    print(f"Total statements: {total_statements}")
    print(f"Duplicates within file: {len(duplicates_within_file)}")
    print(f"Same class/name both trees: {len(both_trees)}")
    print(f"Cross-package names: {len(cross_package)}")

    # Write detailed duplicates CSV
    dup_csv = os.path.join(BASE, "31b_batch01_duplicates_within_file.csv")
    with open(dup_csv, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["source_tree", "source_path", "property_name", "count"])
        for d in file_dup_details:
            writer.writerow([d["source_tree"], d["source_path"], d["property_name"], d["count"]])
    print(f"Wrote: {dup_csv}")

    # Write both trees CSV
    both_csv = os.path.join(BASE, "31c_batch01_same_class_both_trees.csv")
    with open(both_csv, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["class_id", "class_name", "package_name", "property_name", "trees"])
        for d in both_trees_details:
            writer.writerow([d["class_id"], d["class_name"], d["package_name"], d["property_name"], d["trees"]])
    print(f"Wrote: {both_csv}")

    # Write cross-package CSV
    cross_csv = os.path.join(BASE, "31d_batch01_cross_package_names.csv")
    with open(cross_csv, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["property_name", "package_count", "packages"])
        for d in cross_package_details:
            writer.writerow([d["property_name"], d["package_count"], d["packages"]])
    print(f"Wrote: {cross_csv}")

    # Write per-class distinct names CSV
    class_csv = os.path.join(BASE, "31e_batch01_distinct_names_per_class.csv")
    with open(class_csv, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["class_id", "class_name", "package_name", "distinct_name_count", "names"])
        for class_id, names in sorted(class_names.items()):
            info = class_info.get(class_id, {})
            writer.writerow([
                class_id,
                info.get("class_name", ""),
                info.get("package_name", ""),
                len(names),
                ";".join(sorted(names))
            ])
    print(f"Wrote: {class_csv}")


if __name__ == "__main__":
    main()