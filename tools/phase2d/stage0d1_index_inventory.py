#!/usr/bin/env python3
"""Stage 0D-1B: reference index inventory (metadata only, no .uc reads).

Reads the already-verified index; verifies file existence via os.stat only.
"""
import json, os, csv

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
OUT = os.path.join(ROOT, "analysis/phase2d/property_recovery/stage0d")
IDX = os.path.join(ROOT, "analysis/phase2d/property_recovery/.work/ref_index_verified.json")

idx = json.load(open(IDX))
trees = {"v1407-stp": "stp", "v1407-kizoky": "kizoky"}

rows = []
for tree_dir, tag in trees.items():
    for base in sorted(idx[tree_dir]):
        cands = idx[tree_dir][base]
        for c in cands:
            rel = c["rel"]
            full = os.path.join(ROOT, "ref", tree_dir, rel)
            pkg_rel = rel.split("/Classes/")[0] if "/Classes/" in rel else ""
            # cross-tree: does the OTHER tree also carry this basename?
            other = "v1407-kizoky" if tree_dir == "v1407-stp" else "v1407-stp"
            cross = base in idx[other]
            rows.append({
                "source_tree": tag,
                "relative_path": rel,
                "basename": base + ".uc",
                "normalized_basename": base.lower(),
                "package_relative_path": pkg_rel,
                "path_exists": "YES" if os.path.isfile(full) else "NO",
                "duplicate_basename_within_tree": "YES" if len(cands) > 1 else "NO",
                "cross_tree_name_collision": "YES" if cross else "NO",
                "notes": "",
            })

rows.sort(key=lambda r: (r["source_tree"], r["relative_path"]))
fields = ["source_tree", "relative_path", "basename", "normalized_basename",
          "package_relative_path", "path_exists", "duplicate_basename_within_tree",
          "cross_tree_name_collision", "notes"]
with open(os.path.join(OUT, "02_reference_index_inventory.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=fields); w.writeheader(); w.writerows(rows)

print(f"rows: {len(rows)}")
for tag in ("stp", "kizoky"):
    sub = [r for r in rows if r["source_tree"] == tag]
    print(f"  {tag:7} entries={len(sub):5} unique_basenames={len({r['basename'] for r in sub}):5} "
          f"dups={sum(1 for r in sub if r['duplicate_basename_within_tree']=='YES'):3} "
          f"missing={sum(1 for r in sub if r['path_exists']=='NO')}")
print(f"  cross-tree collisions: {len({r['basename'] for r in rows if r['cross_tree_name_collision']=='YES'})}")
print(f"  total entries: {len(rows)}")
