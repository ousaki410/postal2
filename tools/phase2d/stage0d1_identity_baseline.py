#!/usr/bin/env python3
"""Stage 0D-1D/1E: V5100 class mapping audit + properties baseline. Read-only DB."""
import json, os, sqlite3, csv
from collections import defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
OUT = os.path.join(ROOT, "analysis/phase2d/property_recovery/stage0d")
IDX = os.path.join(ROOT, "analysis/phase2d/property_recovery/.work/ref_index_verified.json")

idx = json.load(open(IDX))
stp, kiz = idx["v1407-stp"], idx["v1407-kizoky"]

db = ROOT + "/database/postal2_reverse.sqlite3"
c = sqlite3.connect("file:" + db + "?mode=ro", uri=True)
c.row_factory = sqlite3.Row

classes = c.execute("""SELECT cl.class_id, cl.class_name, cl.full_path, cl.package_id, cl.source_file,
                              pk.internal_package_name ipn, pk.source_set_id
                       FROM classes cl JOIN packages pk ON pk.package_id = cl.package_id
                       ORDER BY cl.class_id""").fetchall()
props = defaultdict(list)
for r in c.execute("SELECT class_id, property_name, property_type FROM properties ORDER BY class_id, property_name"):
    props[r["class_id"]].append((r["property_name"], r["property_type"]))

byname = defaultdict(list)
for r in classes:
    byname[r["class_name"]].append(r["class_id"])

newest = {"v1407-stp": 0, "v1407-kizoky": 0}

# ---------- 05 ----------
f05 = ["class_id", "class_name", "package_id", "package_name", "source_set_id", "full_path",
       "property_count", "distinct_property_name_count", "duplicate_property_name_count",
       "has_stp_candidate", "has_kizoky_candidate", "importer_can_resolve_by_name",
       "importer_selected_tree", "class_name_ambiguous", "identity_status", "notes"]
rows5 = []
for r in classes:
    n = r["class_name"]
    pl = props[r["class_id"]]
    names = [p[0] for p in pl]
    amb = len(byname[n]) > 1
    can = n in stp or n in kiz
    sel = "STP" if n in stp else ("KIZOKY" if n in kiz else "")
    if amb:
        ident = "AMBIGUOUS_CLASS_NAME"
    elif not can:
        ident = "NO_REFERENCE_FILE"
    elif r["ipn"] in (stp.get(n, [{}])[0].get("pkg"), kiz.get(n, [{}])[0].get("pkg")):
        ident = "RESOLVED_UNIQUE"
    else:
        ident = "PACKAGE_MISMATCH"
    rows5.append({
        "class_id": r["class_id"], "class_name": n, "package_id": r["package_id"],
        "package_name": r["ipn"], "source_set_id": r["source_set_id"],
        "full_path": r["full_path"],
        "property_count": len(pl), "distinct_property_name_count": len(set(names)),
        "duplicate_property_name_count": len(names) - len(set(names)),
        "has_stp_candidate": "YES" if n in stp else "NO",
        "has_kizoky_candidate": "YES" if n in kiz else "NO",
        "importer_can_resolve_by_name": "YES" if can else "NO",
        "importer_selected_tree": sel,
        "class_name_ambiguous": "YES" if amb else "NO",
        "identity_status": ident,
        "notes": "class_id %d in duplicate-name group" % r["class_id"] if amb else "",
    })
rows5.sort(key=lambda x: x["class_id"])
with open(os.path.join(OUT, "05_v5100_class_mapping_audit.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=f05); w.writeheader(); w.writerows(rows5)

# ---------- 06 ----------
f06 = ["class_name", "group_size", "class_ids", "package_ids", "package_names",
       "has_stp_candidate", "has_kizoky_candidate", "any_member_has_properties",
       "property_counts_by_class", "ambiguity_impact", "notes"]
rows6 = []
for n in sorted(byname):
    if len(byname[n]) < 2:
        continue
    mem = [r for r in classes if r["class_name"] == n]
    pcs = [len(props[m["class_id"]]) for m in mem]
    rows6.append({
        "class_name": n, "group_size": len(mem),
        "class_ids": json.dumps([m["class_id"] for m in mem]),
        "package_ids": json.dumps([m["package_id"] for m in mem]),
        "package_names": json.dumps([m["ipn"] for m in mem]),
        "has_stp_candidate": "YES" if n in stp else "NO",
        "has_kizoky_candidate": "YES" if n in kiz else "NO",
        "any_member_has_properties": "YES" if any(pcs) else "NO",
        "property_counts_by_class": json.dumps(pcs),
        "ambiguity_impact": ("WOULD_AFFECT_PROPERTIES" if any(pcs) else "NO_PROPERTY_IMPACT"),
        "notes": "",
    })
with open(os.path.join(OUT, "06_v5100_class_name_collisions.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=f06); w.writeheader(); w.writerows(rows6)

# ---------- 07 ----------
f07 = ["class_id", "package_id", "class_name", "package_name", "property_count",
       "distinct_property_name_count", "duplicate_property_name_count",
       "property_names", "identity_status"]
rows7 = [{"class_id": r["class_id"], "package_id": r["package_id"], "class_name": r["class_name"],
          "package_name": r["package_name"], "property_count": r["property_count"],
          "distinct_property_name_count": r["distinct_property_name_count"],
          "duplicate_property_name_count": r["duplicate_property_name_count"],
          "property_names": json.dumps([p[0] for p in props[r["class_id"]]]),
          "identity_status": r["identity_status"]} for r in rows5]
rows7.sort(key=lambda x: x["class_id"])
with open(os.path.join(OUT, "07_properties_database_baseline.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=f07); w.writeheader(); w.writerows(rows7)

# ---------- 08 ----------
f08 = ["aggregation_level", "group_key", "class_count", "classes_with_properties",
       "classes_without_properties", "property_row_count", "avg_properties_per_class_with_props"]
agg = defaultdict(lambda: {"cls": 0, "with": 0, "rows": 0})
for r in rows5:
    for lvl, key in (("package", r["package_name"]), ("source_set", str(r["source_set_id"])),
                     ("total", "ALL")):
        a = agg[(lvl, key)]
        a["cls"] += 1
        if r["property_count"]:
            a["with"] += 1
            a["rows"] += r["property_count"]
rows8 = []
for (lvl, key), a in agg.items():
    rows8.append({
        "aggregation_level": lvl, "group_key": key, "class_count": a["cls"],
        "classes_with_properties": a["with"],
        "classes_without_properties": a["cls"] - a["with"],
        "property_row_count": a["rows"],
        "avg_properties_per_class_with_props": round(a["rows"] / a["with"], 2) if a["with"] else 0,
    })
rows8.sort(key=lambda x: (x["aggregation_level"] != "total", x["aggregation_level"], x["group_key"]))
with open(os.path.join(OUT, "08_properties_database_aggregate.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, fieldnames=f08); w.writeheader(); w.writerows(rows8)

print(f"05: {len(rows5)} classes")
print(f"06: {len(rows6)} duplicate-name groups")
print(f"07: {len(rows7)} classes")
print(f"08: {len(rows8)} aggregate rows")
print(f"props total: {sum(r['property_count'] for r in rows5)}")
print("identity_status:", {k: sum(1 for r in rows5 if r['identity_status'] == k) for k in
                           {r['identity_status'] for r in rows5}})
