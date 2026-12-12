#!/usr/bin/env python3
"""Phase 2D: Export the relationship graph in JSON, GraphML, and CSV formats.

Nodes: Packages / Classes / States / Functions / Properties
Edges: IMPORTS / EXTENDS / OWNS_STATE / DEFINES_FUNCTION / OWN_PROPERTY / CALLS / VERSION_MATCHES

Run: python3 tools/phase2d/export_graph.py [--db path]
"""
import json
import csv
import sys
import os
import sqlite3
import xml.etree.ElementTree as ET

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DB_PATH = os.path.join(ROOT, "database/postal2_reverse.sqlite3")


def build_graph(db_path):
    """Return (nodes, edges) lists describing the whole database relationship graph."""
    conn = sqlite3.connect(db_path)
    conn.execute("PRAGMA foreign_keys=ON")

    nodes = []
    edges = []

    # ── Nodes: Packages ──
    for pid, iname, ssid, sname in conn.execute(
        "SELECT p.package_id, p.internal_package_name, p.source_set_id, ss.source_name "
        "FROM packages p JOIN source_sets ss ON p.source_set_id = ss.source_set_id"
    ).fetchall():
        nodes.append({"id": pid, "label": iname, "type": "package",
                      "source_set_id": ssid, "source_set": sname})

    # ── Nodes: Classes ──
    for cid, cname, fpath, pkg in conn.execute(
        "SELECT class_id, class_name, full_path, package_id FROM classes"
    ).fetchall():
        nodes.append({"id": cid, "label": cname, "type": "class",
                      "full_path": fpath, "package_id": pkg})

    # ── Nodes: States ──
    for sid, cid, sname in conn.execute(
        "SELECT state_id, class_id, state_name FROM states"
    ).fetchall():
        nodes.append({"id": sid, "label": sname or "unnamed", "type": "state",
                      "class_id": cid})

    # ── Nodes: Functions ──
    for fid, cid, fname, fpath, issns, ftype, nstatus, bstatus in conn.execute(
        "SELECT function_id, class_id, function_name, full_path, is_state_scoped, "
        "function_type, native_status, body_status FROM functions"
    ).fetchall():
        nodes.append({"id": fid, "label": fname, "type": "function",
                      "class_id": cid, "full_path": fpath,
                      "is_state_scoped": issns, "body_status": bstatus,
                      "function_type": ftype, "native_status": nstatus})

    # ── Nodes: Properties ──
    for pid, cid, pname, ptype in conn.execute(
        "SELECT property_id, class_id, property_name, property_type FROM properties"
    ).fetchall():
        nodes.append({"id": pid, "label": pname, "type": "property",
                      "class_id": cid, "property_type": ptype})

    # ── Edges: IMPORTS ──
    for imp_pkg, imported_name, resolved_id, status in conn.execute(
        "SELECT importing_package_id, imported_package_name, resolved_package_id, "
        "resolution_status FROM package_imports"
    ).fetchall():
        edges.append({
            "source": imp_pkg,
            "target": resolved_id if resolved_id else imported_name,
            "edge_type": "imports", "label": f"IMPORT ({status})",
            "resolution": status,
        })

    # ── Edges: EXTENDS ──
    for child, parent, status in conn.execute(
        "SELECT child_class_id, parent_class_id, resolution_status "
        "FROM class_inheritance WHERE parent_class_id IS NOT NULL"
    ).fetchall():
        edges.append({"source": child, "target": parent, "edge_type": "extends",
                      "label": f"EXTENDS ({status})", "resolution": status})

    # ── Edges: OWNS_STATE (function -> state) ──
    for fid, sid in conn.execute(
        "SELECT function_id, state_id FROM functions "
        "WHERE is_state_scoped = 1 AND state_id IS NOT NULL"
    ).fetchall():
        edges.append({"source": fid, "target": sid, "edge_type": "owns_state",
                      "label": "OWNS_STATE"})

    # ── Edges: DEFINES_FUNCTION (class -> function) ──
    for cid, fid in conn.execute("SELECT class_id, function_id FROM functions").fetchall():
        edges.append({"source": cid, "target": fid, "edge_type": "defines_function",
                      "label": "DEFINES_FUNCTION"})

    # ── Edges: OWN_PROPERTY (class -> property) ──
    for cid, pid in conn.execute("SELECT class_id, property_id FROM properties").fetchall():
        edges.append({"source": cid, "target": pid, "edge_type": "own_property",
                      "label": "OWN_PROPERTY"})

    # ── Edges: CALLS ──
    for scid, tid, tgt_sym, kind, status in conn.execute(
        "SELECT source_function_id, target_function_id, target_symbol, "
        "call_kind, resolution_status FROM function_calls"
    ).fetchall():
        edges.append({"source": scid, "target": tid if tid is not None else tgt_sym,
                      "edge_type": "calls", "label": f"CALL ({kind})",
                      "resolution": status})

    # ── Edges: VERSION_MATCHES ──
    for sfid, tfid, method, conf, mstatus in conn.execute(
        "SELECT source_function_id, target_function_id, mapping_method, "
        "confidence, mapping_status FROM symbol_mappings"
    ).fetchall():
        edges.append({"source": sfid, "target": tfid, "edge_type": "version_matches",
                      "label": f"VERSION_MATCH ({method})", "mapping_method": method,
                      "confidence": conf, "mapping_status": mstatus})

    conn.close()
    return nodes, edges


def export_json(nodes, edges, out_path):
    with open(out_path, "w") as f:
        json.dump({"nodes": nodes, "edges": edges}, f, indent=2)
    print(f"Exported JSON: {out_path} ({len(nodes)} nodes, {len(edges)} edges)")


def export_csv(edges, out_path):
    with open(out_path, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["source", "target", "label", "edge_type"])
        for e in edges:
            writer.writerow([e["source"], e["target"], e.get("label", ""), e["edge_type"]])
    print(f"Exported edges CSV: {out_path} ({len(edges)} edges)")


def export_graphml(nodes, edges, out_path):
    root = ET.Element("graphml")
    root.set("xmlns", "http://graphml.graphdrawing.org/xmlns")
    ET.SubElement(root, "key", id="label", **{"for": "node"}, attr_name="label",
                  attr_type="string")
    ET.SubElement(root, "key", id="type", **{"for": "node"}, attr_name="type",
                  attr_type="string")
    ET.SubElement(root, "key", id="etype", **{"for": "edge"}, attr_name="edge_type",
                  attr_type="string")
    graph = ET.SubElement(root, "graph", id="G", edgedefault="directed")

    for n in nodes:
        node_el = ET.SubElement(graph, "node", id=str(n["id"]))
        ET.SubElement(node_el, "data", key="label").text = str(n["label"])
        ET.SubElement(node_el, "data", key="type").text = n["type"]

    for i, e in enumerate(edges):
        edge_el = ET.SubElement(graph, "edge", id=f"e{i}",
                                source=str(e["source"]), target=str(e["target"]))
        ET.SubElement(edge_el, "data", key="etype").text = e["edge_type"]

    tree = ET.ElementTree(root)
    ET.indent(tree, space="  ")
    tree.write(out_path, encoding="UTF-8", xml_declaration=True)
    print(f"Exported GraphML: {out_path} ({len(nodes)} nodes, {len(edges)} edges)")


def main():
    ap = __import__("argparse").ArgumentParser(description="Phase 2D Graph Exporter")
    ap.add_argument("--db", default=DB_PATH)
    ap.add_argument("--out-json", default=os.path.join(ROOT, "graph/postal2_relationships.json"))
    ap.add_argument("--out-graphml", default=os.path.join(ROOT, "graph/postal2_relationships.graphml"))
    ap.add_argument("--out-csv", default=os.path.join(ROOT, "graph/postal2_relationships_edges.csv"))
    args = ap.parse_args()

    for d in {os.path.dirname(args.out_json), os.path.dirname(args.out_graphml),
              os.path.dirname(args.out_csv)}:
        os.makedirs(d, exist_ok=True)

    nodes, edges = build_graph(args.db)
    export_json(nodes, edges, args.out_json)
    export_csv(edges, args.out_csv)
    export_graphml(nodes, edges, args.out_graphml)
    print("\nAll graph exports complete.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
