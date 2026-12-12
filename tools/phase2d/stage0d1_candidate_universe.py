#!/usr/bin/env python3
"""Stage 0D-1C/1G: candidate universe + importer selection reconstruction.

Read-only. Reimplements ONLY the index-selection rule (setdefault, STP before
Kizoky) in isolation; the importer module is never imported or executed.
"""
import json, os, sqlite3, csv
from collections import defaultdict
from pathlib import Path

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
OUT = os.path.join(ROOT, "analysis/phase2d/property_recovery/stage0d")
IDX = os.path.join(ROOT, "analysis/phase2d/property_recovery/.work/ref_index_verified.json")

idx = json.load(open(IDX))
stp, kiz = idx["v1407-stp"], idx["v1407-kizoky"]

db = Path(ROOT, "database/postal2_reverse.sqlite3").resolve()
c = sqlite3.connect(db.as_uri() + "?mode=ro", uri=True)
c.row_factory = sqlite3.Row
classes = c.execute("""SELECT cl.class_id, cl.class_name, cl.package_id, pk.internal_package_name ipn
                       FROM classes cl JOIN packages pk ON pk.package_id=cl.package_id""").fetchall()
byname = defaultdict(list)
for r in classes:
    byname[r["class_name"]].append((r["class_id"], r["package_id"], r["ipn"]))
pc = {r[0]: r[1] for r in c.execute(
    "SELECT class_id, COUNT(*) FROM properties GROUP BY class_id")}

keys = sorted(set(stp) | set(kiz))
rows = []
for k in keys:
    sc = stp.get(k, [])
    kc = kiz.get(k, [])
    matches = byname.get(k, [])
    n_stp, n_kiz = len(sc), len(kc)

    # candidate resolution category
    if n_stp == 0 and n_kiz == 0:
        cat = "NO_REFERENCE_CANDIDATE"
    elif n_stp > 1 and n_kiz > 1:
        cat = "MULTIPLE_CANDIDATES_BOTH_TREES"
    elif n_stp > 1:
        cat = "MULTIPLE_STP_CANDIDATES"
    elif n_kiz > 1:
        cat = "MULTIPLE_KIZOKY_CANDIDATES"
    elif n_stp == 1 and n_kiz == 1:
        cat = "SAME_BASENAME_BOTH_TREES"
    elif n_stp == 1:
        cat = "UNIQUE_STP_ONLY"
    else:
        cat = "UNIQUE_KIZOKY_ONLY"
    if not matches:
        cat = "NO_V5100_CLASS_MATCH"
    elif len(matches) > 1 and cat != "NO_V5100_CLASS_MATCH":
        cat = "V5100_CLASS_NAME_AMBIGUOUS"

    # Model A: setdefault with STP root first -> STP wins when present
    if sc:
        sel_tree, sel = "STP", sc[0]["rel"]
        shadowed = [x["rel"] for x in sc[1:]] + [x["rel"] for x in kc]
        precedence = "STP_ALWAYS_WINS_WHEN_PRESENT"
    elif kc:
        sel_tree, sel = "KIZOKY", kc[0]["rel"]
        shadowed = [x["rel"] for x in kc[1:]]
        precedence = "KIZOKY_ONLY_FALLBACK"
    else:
        sel_tree, sel, shadowed, precedence = "", "", [], "NONE"

    # historical uncertainty
    order_dep = (n_stp > 1) or (n_kiz > 1 and n_stp == 0) or (n_stp > 1 and n_kiz > 0)
    within_dep = "YES" if ((n_stp > 1) or (n_kiz > 1 and n_stp == 0)) else "NO"
    if not matches:
        hist = "NO_REFERENCE_CANDIDATE"
        conf = "CONFIRMED"
    elif len(matches) > 1:
        hist = "SOURCE_SELECTION_NOT_RECONSTRUCTABLE"
        conf = "CORROBORATED"
    elif within_dep == "YES":
        hist = "MULTIPLE_POSSIBLE_HISTORICAL_PATHS"
        conf = "CORROBORATED"
    elif n_stp and n_kiz:
        hist = "SOURCE_ORDER_CONFIRMED_INTERNAL_ORDER_UNKNOWN" if n_stp > 1 else "HISTORICAL_PATH_CONFIRMED"
        conf = "CONFIRMED" if n_stp == 1 else "CORROBORATED"
    elif n_stp == 1:
        hist, conf = "HISTORICAL_PATH_CONFIRMED", "CONFIRMED"
    else:
        hist = "HISTORICAL_PATH_CONFIRMED" if n_kiz == 1 else "MULTIPLE_POSSIBLE_HISTORICAL_PATHS"
        conf = "CONFIRMED" if n_kiz == 1 else "CORROBORATED"

    # selection classification per Stage 0D-1G spec
    if not matches:
        g = "HISTORICAL_SELECTION_UNKNOWN"
    elif len(matches) > 1:
        g = "DB_IDENTITY_AMBIGUOUS"
    elif sel == "":
        g = "HISTORICAL_SELECTION_UNKNOWN"
    elif within_dep == "YES":
        g = "WITHIN_TREE_ORDER_DEPENDENT"
    elif n_stp and n_kiz:
        g = "EXACT_SELECTION_REPRODUCIBLE"
    else:
        g = "SOURCE_TREE_PRECEDENCE_ONLY"

    pkg_status = ("MATCHED" if matches and all(m[2] == sc[0]["pkg"] if sc else m[2] == kc[0]["pkg"]
                                               for m in matches) else
                  "AMBIGUOUS" if len(matches) > 1 else
                  "NO_MATCH" if not matches else "PACKAGE_MISMATCH")

    rows.append({
        "logical_class_key": k,
        "stp_candidate_count": n_stp,
        "stp_candidate_paths": json.dumps([x["rel"] for x in sc]),
        "kizoky_candidate_count": n_kiz,
        "kizoky_candidate_paths": json.dumps([x["rel"] for x in kc]),
        "candidate_resolution_status": cat,
        "source_root_precedence": precedence,
        "old_importer_selection_behavior": (
            f"setdefault selects {sel_tree} path" if sel else "never indexed"),
        "historical_selection_status": hist,
        "matching_v5100_class_count": len(matches),
        "matching_v5100_class_ids": json.dumps([m[0] for m in matches]),
        "matching_v5100_package_ids": json.dumps([m[1] for m in matches]),
        "package_identity_status": pkg_status,
        "notes": "",
        # extra for 11_
        "model_a_selected_tree": sel_tree,
        "model_a_selected_path": sel,
        "shadowed_candidate_paths": json.dumps(shadowed),
        "source_tree_precedence_effect": precedence,
        "within_tree_order_dependency": within_dep,
        "selection_class": g,
        "confidence": conf,
    })

f04 = ["logical_class_key", "stp_candidate_count", "stp_candidate_paths", "kizoky_candidate_count",
       "kizoky_candidate_paths", "candidate_resolution_status", "source_root_precedence",
       "old_importer_selection_behavior", "historical_selection_status",
       "matching_v5100_class_count", "matching_v5100_class_ids", "matching_v5100_package_ids",
       "package_identity_status", "notes"]
with open(os.path.join(OUT, "04_reference_candidate_universe.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=f04, extrasaction="ignore"); w.writeheader(); w.writerows(rows)

f11 = ["logical_class_key", "model_a_selected_tree", "model_a_selected_path",
       "shadowed_candidate_paths", "source_tree_precedence_effect",
       "within_tree_order_dependency", "v5100_class_match_count", "matched_class_ids",
       "historical_selection_status", "selection_class", "confidence", "notes"]
with open(os.path.join(OUT, "11_importer_selection_reconstruction.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=f11, extrasaction="ignore")
    w.writeheader()
    for r in rows:
        r2 = dict(r); r2["v5100_class_match_count"] = r["matching_v5100_class_count"]
        r2["matched_class_ids"] = r["matching_v5100_class_ids"]
        w.writerow(r2)

print(f"keys: {len(rows)}")
from collections import Counter
for col in ("candidate_resolution_status", "selection_class", "historical_selection_status", "package_identity_status"):
    print(f"\n{col}:")
    for k, v in Counter(r[col] for r in rows).most_common():
        print(f"  {k:42} {v}")
