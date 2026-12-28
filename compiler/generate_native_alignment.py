#!/usr/bin/env python3
"""Reproduce COMPILER_NATIVE_INDEX_ALIGNMENT.csv from native/01 + native/08 + bytecode scan.

Step 4 deliverable, retained as a reproducible script in step 5:
  - source declarations: native/01_NATIVE_DECL_RECONCILIATION_490.csv rows with native_index
  - handlers: native/08_NATIVE_REGISTRY_MAP.csv kind=register rows (index)
  - bytecode calls: all game/**/*.u scanned with compiler/uscript_bytecode.py
  - name alignment uses the same finite operator->handler-prefix convention as the
    original step-4 table; non-mapped operators are recorded as fuzzy (False).
"""
from __future__ import annotations

import csv
import glob
import os
import sys
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)

import uscript_bytecode as ub

FIELDS = [
    "decl_id", "pkg", "cls", "name", "kind", "native_index",
    "decl_match_status", "handler_index", "handler_cls", "handler_fn",
    "handler_addr", "handler_table", "match_basis", "cls_aligned",
    "name_aligned", "index_consistent", "in_bytecode", "bytecode_call_count",
    "signature",
]

# Finite operator symbol -> handler-name prefix convention used in the step-4
# alignment table.  Operators outside this map are recorded as name fuzzy-match.
OP_PREFIX = {
    "!": "execNot_",
    "==": "execEqualEqual_",
    "!=": "execNotEqual_",
    "&&": "execAndAnd_",
    "^^": "execXorXor_",
    "||": "execOrOr_",
    "~": "execComplement_",
    "-": "execSubtract_",
    "*": "execMultiply_",
    "/": "execDivide_",
    "+": "execAdd_",
}

OUT = os.path.join(HERE, "COMPILER_NATIVE_INDEX_ALIGNMENT.csv")


def read_csv(path):
    with open(path, "r", encoding="utf-8-sig", newline="") as f:
        return list(csv.DictReader(f))


def scan_bytecode_counts():
    counts = Counter()
    paths = sorted(glob.glob(os.path.join(ROOT, "game", "**", "*.u"), recursive=True))
    if not paths:
        raise SystemExit("no game/**/*.u packages found")
    for path in paths:
        pkg = ub.PackageView(path)
        for ei, _e in pkg.function_exports():
            fr = ub.parse_function(pkg, ei)
            if not fr.get("ok"):
                raise SystemExit(f"bytecode decode error in {path} export {ei}")
            for t in fr.get("tokens", []):
                if t["kind"] == "NativeFunction":
                    counts[t["native_index"]] += 1
    return counts, len(paths)


def main():
    decls = read_csv(os.path.join(ROOT, "native", "01_NATIVE_DECL_RECONCILIATION_490.csv"))
    decls = [r for r in decls if r["native_index"].strip()]
    regs = read_csv(os.path.join(ROOT, "native", "08_NATIVE_REGISTRY_MAP.csv"))
    handler_by_idx = {}
    for r in regs:
        if r["kind"] != "register":
            continue
        idx = int(r["index"])
        if idx in handler_by_idx:
            raise SystemExit(f"duplicate register index {idx}")
        handler_by_idx[idx] = r

    call_counts, n_pkgs = scan_bytecode_counts()

    rows = []
    for d in decls:
        ni = int(d["native_index"])
        h = handler_by_idx.get(ni)
        base = {
            "decl_id": d["decl_id"], "pkg": d["pkg"], "cls": d["cls"],
            "name": d["name"], "kind": d["kind"], "native_index": str(ni),
        }
        if h is None:
            row = dict(base)
            row.update({
                "decl_match_status": "MISSING", "handler_index": "",
                "handler_cls": "", "handler_fn": "", "handler_addr": "",
                "handler_table": "", "match_basis": "无对应 handler",
                "cls_aligned": "False", "name_aligned": "False",
                "index_consistent": "False",
            })
        else:
            hcls = h["cls"]
            hfn = h["fn"]
            cls_aligned = hcls in ("U" + d["cls"], "A" + d["cls"])
            if d["kind"] == "function" or d["kind"] == "event":
                name_aligned = hfn == "exec" + d["name"]
            else:
                pref = OP_PREFIX.get(d["name"])
                name_aligned = bool(pref) and hfn.startswith(pref)
            index_consistent = int(h["index"]) == ni
            if cls_aligned and name_aligned:
                basis = "index+cls+name 全对齐"
            elif cls_aligned:
                basis = "index+cls 对齐，name 模糊匹配"
            else:
                basis = "index 对齐，cls/name 部分匹配"
            row = dict(base)
            row.update({
                "decl_match_status": "FOUND", "handler_index": h["index"],
                "handler_cls": hcls, "handler_fn": hfn,
                "handler_addr": h["handler_addr"], "handler_table": h["table"],
                "match_basis": basis,
                "cls_aligned": str(cls_aligned), "name_aligned": str(name_aligned),
                "index_consistent": str(index_consistent),
            })
        cnt = call_counts.get(ni, 0)
        row["in_bytecode"] = str(cnt > 0)
        row["bytecode_call_count"] = str(cnt)
        row["signature"] = d["signature"]
        rows.append(row)

    with open(OUT, "w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=FIELDS, lineterminator="\n")
        w.writeheader()
        w.writerows(rows)

    status = Counter(r["decl_match_status"] for r in rows)
    basis = Counter(r["match_basis"] for r in rows)
    inbc = Counter(r["in_bytecode"] for r in rows)
    print(f"packages_scanned={n_pkgs} decls={len(rows)} status={dict(status)}")
    print(f"match_basis={dict(basis)} in_bytecode={dict(inbc)}")
    print(f"distinct_native_indexes_in_bytecode={len(call_counts)} total_native_tokens={sum(call_counts.values())}")
    print(f"wrote {OUT}")


if __name__ == "__main__":
    main()
