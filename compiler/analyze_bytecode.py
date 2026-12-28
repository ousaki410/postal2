"""Scan shipped .u packages and emit UE2 118/2 bytecode evidence CSVs.

Outputs (in compiler/):
  COMPILER_OPCODE_MAP_UE2_118.csv       one row per raw opcode byte 0x00..0xFF
  COMPILER_BYTECODE_COVERAGE_50.csv     per-package function/bytecode coverage
  COMPILER_REOPENING_BYTECODE_TOKENS.csv byte-by-byte token dump of 4 known functions

Usage:
  python3 compiler/analyze_bytecode.py
  python3 compiler/analyze_bytecode.py <package.u> ...
"""
from __future__ import annotations

import csv
import glob
import json
import os
import sys
from collections import Counter, defaultdict

import ue2_package as ue2
import uscript_bytecode as ub

OUT_DIR = os.path.dirname(os.path.abspath(__file__))

# Construct categories for aggregate coverage accounting.
CATEGORY = {
    0x00: "variable/field", 0x01: "variable/field", 0x02: "variable/field",
    0x29: "variable/field", 0x2D: "variable/field", 0x36: "variable/field",
    0x17: "variable/field",
    0x04: "control/return", 0x05: "control/switch", 0x06: "control/jump",
    0x07: "control/branch", 0x08: "control", 0x09: "control/assert",
    0x0A: "control/switch", 0x0B: "control/nothing", 0x0C: "control/label",
    0x0D: "control/goto", 0x18: "control/skip", 0x2F: "control/foreach",
    0x30: "control/foreach", 0x31: "control/foreach", 0x48: "control/conditional",
    0x0F: "assignment", 0x14: "assignment", 0x45: "assignment",
    0x1B: "call/virtual", 0x1C: "call/final", 0x38: "call/global",
    0x43: "call/delegate", 0x16: "call/delimiter",
    0x1D: "constant", 0x1E: "constant", 0x1F: "constant", 0x20: "constant",
    0x21: "constant", 0x22: "constant", 0x23: "constant", 0x24: "constant",
    0x25: "constant", 0x26: "constant", 0x27: "constant", 0x28: "constant",
    0x2A: "constant", 0x2C: "constant", 0x34: "constant", 0x35: "constant",
    0x12: "context/cast", 0x13: "context/cast", 0x19: "context/cast",
    0x1A: "array", 0x10: "array", 0x37: "array", 0x40: "array", 0x41: "array",
    0x2E: "context/cast", 0x39: "context/cast", 0x11: "object/new",
    0x32: "struct/compare", 0x33: "struct/compare",
    0x0E: "misc", 0x44: "delegate", 0x3B: "delegate", 0x3C: "delegate",
    0x3D: "delegate", 0x3E: "delegate", 0x3F: "delegate",
    0x42: "debug", 0x46: "bad", 0x47: "control/end", 0x3A: "control/return",
}

for _op in range(0x49, 0x60):
    CATEGORY[_op] = "bad"
CATEGORY[0x03] = "bad"
CATEGORY[0x2B] = "bad"


def cat_of(op, kind):
    if kind == "NativeFunction":
        return "call/native"
    return CATEGORY.get(op, "other")


def mem_rule(op, kind):
    if kind == "NativeFunction":
        if 0x60 <= op < 0x70:
            return "1 opcode + 1 ext byte + nested parms + optional DebugInfo; native_index=((op-0x60)<<8)|ext"
        return "1 opcode + nested parms + optional DebugInfo; native_index=op"
    rules = {
        0x00: "1 + 4 (object ref)", 0x01: "1 + 4 (object ref)",
        0x02: "1 + 4 (object ref)", 0x29: "1 + 4 (object ref)",
        0x04: "1 + nested", 0x05: "1 + 1 (PropertyType) + nested",
        0x06: "1 + 2 (CodeOffset)", 0x07: "1 + 2 (CodeOffset) + nested",
        0x08: "1", 0x09: "1 + 2 (Line) + nested",
        0x0A: "1 + 2 (CodeOffset) + nested unless 0xFFFF",
        0x0B: "1", 0x0C: "1 + n*(4 FName + 4 i32)",
        0x0D: "1 + nested", 0x0E: "1 + nested",
        0x0F: "1 + nested x2", 0x10: "1 + nested x2",
        0x11: "1 + nested x4", 0x12: "1 + nested + 2 (Skip) + 1 (PropertyType) + nested",
        0x13: "1 + 4 (object ref) + nested", 0x14: "1 + nested x2",
        0x15: "1 + 2 (Line) + nested", 0x16: "1", 0x17: "1",
        0x18: "1 + 2 (Size) + nested", 0x19: "1 + nested + 2 (Skip) + 1 (PropertyType) + nested",
        0x1A: "1 + nested x2", 0x1B: "1 + 4 (FName) + nested parms + optional DebugInfo",
        0x1C: "1 + 4 (object ref) + nested parms + optional DebugInfo",
        0x1D: "1 + 4 (i32)", 0x1E: "1 + 4 (f32)",
        0x1F: "1 + ANSI bytes incl NUL", 0x20: "1 + 4 (object ref)",
        0x21: "1 + 4 (FName ref)", 0x22: "1 + 12", 0x23: "1 + 12",
        0x24: "1 + 1", 0x25: "1", 0x26: "1", 0x27: "1", 0x28: "1",
        0x2A: "1", 0x2C: "1 + 1", 0x2D: "1 + nested",
        0x2E: "1 + 4 (object ref) + nested", 0x2F: "1 + nested + 2 (CodeOffset)",
        0x30: "1", 0x31: "1", 0x32: "1 + 4 (object ref) + nested x2",
        0x33: "1 + 4 (object ref) + nested x2", 0x34: "1 + UTF-16LE bytes incl NUL",
        0x35: "1 + 8 if RangeConst else 1", 0x36: "1 + 4 (object ref) + nested",
        0x37: "1 + nested", 0x38: "1 + 4 (FName) + nested parms + optional DebugInfo",
        0x39: "1 + 1 (CastOpCode) + nested", 0x3A: "1",
        0x3B: "1 + nested x3", 0x3C: "1 + nested x3", 0x3D: "1 + nested x3",
        0x3E: "1 + nested x3", 0x3F: "1",
        0x40: "1 + nested x3 + optional DebugInfo",
        0x41: "1 + nested x3 + optional DebugInfo",
        0x42: "1 + 13", 0x43: "1 + 4 (object ref) + 4 (FName) + nested parms + optional DebugInfo",
        0x44: "1 + 4 (FName)", 0x45: "1 + nested x2", 0x46: "1",
        0x47: "1", 0x48: "1 + nested + 2 + nested + 2 + nested",
    }
    return rules.get(op, "1" + (" (BadToken)" if op < 0x60 else ""))


def discover_packages(args):
    if args:
        paths = []
        for a in args:
            if os.path.isdir(a):
                paths += glob.glob(os.path.join(a, "**", "*.u"), recursive=True)
            else:
                paths.append(a)
        return sorted(paths)
    return sorted(glob.glob(os.path.join("game", "**", "*.u"), recursive=True))


def example_for_token(pkg, fr, tok):
    return {
        "package": os.path.basename(pkg.path),
        "function": fr["function"],
        "outer": fr.get("outer_name"),
        "export_idx": fr["export_idx"],
        "bytecode_raw_offset": tok["raw_offset"],
        "file_offset": fr["script_offset_abs"] + tok["raw_offset"],
        "raw_size": tok["raw_size"],
        "mem_size": tok["mem_size"],
        "storage_prefix_hex": tok["storage"][:24].hex(" "),
    }


def main(argv):
    paths = discover_packages(argv[1:])
    if not paths:
        print("no packages found", file=sys.stderr)
        return 1

    coverage_rows = []
    opcode_obs = Counter()             # raw opcode byte -> token count
    opcode_funcs = defaultdict(set)    # raw opcode -> (pkg, export_idx)
    opcode_pkgs = defaultdict(set)
    opcode_example = {}
    native_index_obs = Counter()
    native_opcode_indices = defaultdict(set)  # raw opcode -> native indexes
    native_examples = {}
    kind_counts = Counter()
    category_counts = Counter()
    cat_bytes = Counter()  # approximate by token top-level? use all token raw_size not additive due nesting; skip
    text_samples = {}
    total = {
        "packages": 0, "function_exports": 0, "functions_zero_bytecode": 0,
        "functions_with_bytecode": 0, "functions_ok": 0, "decode_errors": 0,
        "bad_tokens": 0, "bytecode_serialized_bytes": 0, "bytecode_memory_bytes": 0,
        "token_count": 0, "tail7": 0, "tail9": 0,
        "header_sizes": Counter(), "function_serial_bytes": 0,
        "tail_bytes": 0,
    }
    all_tokens_reopening = []

    for path in paths:
        pkg = ub.PackageView(path)
        funcs = pkg.function_exports()
        prow = {
            "package": os.path.splitext(os.path.basename(path))[0],
            "file": path,
            "size_bytes": len(pkg.d),
            "function_exports": len(funcs),
            "functions_zero_bytecode": 0,
            "functions_with_bytecode": 0,
            "functions_ok": 0,
            "decode_errors": 0,
            "bad_tokens": 0,
            "bytecode_serialized_bytes": 0,
            "bytecode_memory_bytes": 0,
            "token_count": 0,
            "tail7_functions": 0,
            "tail9_functions": 0,
            "distinct_raw_opcodes": 0,
            "distinct_native_indexes": 0,
        }
        pkg_raw_ops = set()
        pkg_native_idx = set()
        total["packages"] += 1
        for ei, e in funcs:
            fr = ub.parse_function(pkg, ei)
            total["function_exports"] += 1
            total["function_serial_bytes"] += e["serial_size"]
            if "header_size" in fr:
                total["header_sizes"][fr["header_size"]] += 1
            if not fr.get("ok"):
                total["decode_errors"] += 1
                prow["decode_errors"] += 1
                if "tokens" in fr:
                    for t in fr["tokens"]:
                        if t["kind"] == "Bad":
                            total["bad_tokens"] += 1
                            prow["bad_tokens"] += 1
                continue
            total["functions_ok"] += 1
            prow["functions_ok"] += 1
            if fr.get("tail_size") == 9:
                total["tail9"] += 1
                prow["tail9_functions"] += 1
                total["tail_bytes"] += 9
            else:
                total["tail7"] += 1
                prow["tail7_functions"] += 1
                total["tail_bytes"] += 7
            if fr["byte_script_size"] == 0:
                total["functions_zero_bytecode"] += 1
                prow["functions_zero_bytecode"] += 1
            else:
                total["functions_with_bytecode"] += 1
                prow["functions_with_bytecode"] += 1
            total["bytecode_serialized_bytes"] += fr["bytecode_raw_size"]
            total["bytecode_memory_bytes"] += fr["byte_script_size"]
            total["token_count"] += fr["token_count"]
            prow["bytecode_serialized_bytes"] += fr["bytecode_raw_size"]
            prow["bytecode_memory_bytes"] += fr["byte_script_size"]
            prow["token_count"] += fr["token_count"]
            for t in fr["tokens"]:
                op = t["opcode"]
                pkg_raw_ops.add(op)
                opcode_obs[op] += 1
                opcode_funcs[op].add((path, ei))
                opcode_pkgs[op].add(path)
                if op not in opcode_example:
                    opcode_example[op] = example_for_token(pkg, fr, t)
                if t["kind"] == "Bad":
                    total["bad_tokens"] += 1
                    prow["bad_tokens"] += 1
                kind_counts[t["kind"]] += 1
                category_counts[cat_of(op, t["kind"])] += 1
                if t["kind"] == "NativeFunction":
                    ni = t["native_index"]
                    native_index_obs[ni] += 1
                    native_opcode_indices[op].add(ni)
                    pkg_native_idx.add(ni)
                    if ni not in native_examples:
                        native_examples[ni] = example_for_token(pkg, fr, t)
            if os.path.basename(path) == "ReopeningJune2016Scr.u":
                for t in fr["tokens"]:
                    all_tokens_reopening.append((pkg, fr, t))
        prow["distinct_raw_opcodes"] = len(pkg_raw_ops)
        prow["distinct_native_indexes"] = len(pkg_native_idx)
        coverage_rows.append(prow)

    # ---- opcode map CSV ----
    opcode_fields = [
        "opcode_hex", "opcode_dec", "token_name", "operands_encoding",
        "memory_size_rule", "observed_count_all50", "observed_functions_all50",
        "observed_packages_all50", "example_package", "example_function",
        "example_outer", "example_export_idx", "example_bytecode_raw_offset",
        "example_file_offset", "example_raw_size", "example_mem_size",
        "example_storage_prefix_hex", "native_indices_observed", "notes",
    ]
    opcode_path = os.path.join(OUT_DIR, "COMPILER_OPCODE_MAP_UE2_118.csv")
    with open(opcode_path, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=opcode_fields, lineterminator="\n")
        w.writeheader()
        for op in range(256):
            if 0x60 <= op < 0x70:
                name = "NativeFunction (ExtendedNative high byte)"
                operands = ("u8 extension byte; native_index=((op-0x60)<<8)|ext; "
                            "expression parms until EndFunctionParms; debug lookahead")
            elif op >= 0x70:
                name = f"NativeFunction (direct native index {op})"
                operands = "direct native_index=op; expression parms until EndFunctionParms; debug lookahead"
            else:
                name = ub.TOKEN_NAMES.get(op, "Bad")
                operands = ub.TOKEN_OPERANDS.get(op, "unknown")
            kind_for_rule = "NativeFunction" if op >= 0x60 else name
            ex = opcode_example.get(op, {})
            nis = sorted(native_opcode_indices.get(op, ()))
            if op >= 0x70:
                ni_desc = f"0x{op:02x} ({op})"
            elif 0x60 <= op < 0x70:
                if nis:
                    ni_desc = f"{len(nis)} distinct: " + ",".join(f"0x{n:x}" for n in nis)
                else:
                    ni_desc = ""
            else:
                ni_desc = ""
            if op >= 0x60:
                notes = ("native opcode; semantic native name requires engine native "
                         "table (out of scope for bytecode encoding)")
            elif op in (0x03, 0x2B, 0x46) or 0x49 <= op <= 0x5F:
                notes = "BadToken in UELib v118 map; 0 occurrences in 50 shipped packages"
            elif op == 0x35:
                notes = ("RangeConst only when UELib Build==UE2 else BadToken; 0 occurrences "
                         "in 50 shipped packages (build variant not exercised)")
            elif opcode_obs.get(op, 0) == 0:
                notes = "implemented per UELib v118; 0 occurrences in 50 shipped packages (not byte-exercised)"
            else:
                notes = ""
            row = {
                "opcode_hex": f"0x{op:02x}",
                "opcode_dec": op,
                "token_name": name,
                "operands_encoding": operands,
                "memory_size_rule": mem_rule(op, kind_for_rule),
                "observed_count_all50": opcode_obs.get(op, 0),
                "observed_functions_all50": len(opcode_funcs.get(op, ())),
                "observed_packages_all50": len(opcode_pkgs.get(op, ())),
                "example_package": ex.get("package", ""),
                "example_function": ex.get("function", ""),
                "example_outer": ex.get("outer", ""),
                "example_export_idx": ex.get("export_idx", ""),
                "example_bytecode_raw_offset": ex.get("bytecode_raw_offset", ""),
                "example_file_offset": ex.get("file_offset", ""),
                "example_raw_size": ex.get("raw_size", ""),
                "example_mem_size": ex.get("mem_size", ""),
                "example_storage_prefix_hex": ex.get("storage_prefix_hex", ""),
                "native_indices_observed": ni_desc,
                "notes": notes,
            }
            w.writerow(row)

    # ---- coverage CSV ----
    cov_fields = list(coverage_rows[0].keys())
    cov_path = os.path.join(OUT_DIR, "COMPILER_BYTECODE_COVERAGE_50.csv")
    with open(cov_path, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=cov_fields, lineterminator="\n")
        w.writeheader()
        w.writerows(coverage_rows)

    # ---- Reopening token evidence CSV ----
    reo_fields = [
        "package", "export_idx", "outer_name", "function", "script_offset_abs",
        "byte_script_size", "bytecode_raw_size", "token_id", "token_mem_offset",
        "token_mem_size", "token_raw_offset", "token_raw_size", "opcode_hex",
        "token_name", "operands_summary", "storage_hex",
    ]
    reo_path = os.path.join(OUT_DIR, "COMPILER_REOPENING_BYTECODE_TOKENS.csv")
    known_order = {
        ("DialogMikeJSteme", "FillInLines"): 0,
        ("ACTION_LinkSkelAnim", "InitActionFor"): 1,
        ("ACTION_SetActorHidden", "InitActionFor"): 2,
        ("ACTION_AttachActorToBone", "InitActionFor"): 3,
    }
    with open(reo_path, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=reo_fields, lineterminator="\n")
        w.writeheader()
        for pkg, fr, t in all_tokens_reopening:
            if (fr["outer_name"], fr["function"]) not in known_order:
                continue
            parts = []
            for k in ("object_ref", "object_name", "object_class", "object_kind",
                      "function_name", "function_name_index", "name_value",
                      "name_index", "value", "code_offset", "property_type",
                      "skip", "cast_opcode", "native_index", "line", "text_pos",
                      "version", "debug_opcode", "labels", "size", "raw12",
                      "raw8"):
                if k in t:
                    parts.append(f"{k}={t[k]!r}")
            w.writerow({
                "package": os.path.basename(pkg.path),
                "export_idx": fr["export_idx"],
                "outer_name": fr.get("outer_name", ""),
                "function": fr["function"],
                "script_offset_abs": fr["script_offset_abs"],
                "byte_script_size": fr["byte_script_size"],
                "bytecode_raw_size": fr["bytecode_raw_size"],
                "token_id": t["id"],
                "token_mem_offset": t["mem_offset"],
                "token_mem_size": t["mem_size"],
                "token_raw_offset": t["raw_offset"],
                "token_raw_size": t["raw_size"],
                "opcode_hex": f"0x{t['opcode']:02x}",
                "token_name": t["kind"],
                "operands_summary": "; ".join(parts),
                "storage_hex": t["storage_hex"],
            })

    # ---- console summary ----
    logical_ops = sorted(op for op in opcode_obs if op < 0x60)
    observed_native_total = sum(v for k, v in kind_counts.items() if k == "NativeFunction")
    summary = {
        "packages": total["packages"],
        "function_exports": total["function_exports"],
        "functions_ok": total["functions_ok"],
        "decode_errors": total["decode_errors"],
        "functions_zero_bytecode": total["functions_zero_bytecode"],
        "functions_with_bytecode": total["functions_with_bytecode"],
        "bad_tokens": total["bad_tokens"],
        "bytecode_serialized_bytes": total["bytecode_serialized_bytes"],
        "bytecode_memory_bytes": total["bytecode_memory_bytes"],
        "function_serial_bytes": total["function_serial_bytes"],
        "tail7_functions": total["tail7"],
        "tail9_functions": total["tail9"],
        "tail_bytes": total["tail_bytes"],
        "token_count": total["token_count"],
        "native_token_count": observed_native_total,
        "non_native_token_count": total["token_count"] - observed_native_total,
        "distinct_non_native_opcodes": len(logical_ops),
        "distinct_native_indexes": len(native_index_obs),
        "distinct_raw_opcode_bytes": len(opcode_obs),
        "header_sizes": dict(sorted(total["header_sizes"].items())),
        "categories": dict(category_counts.most_common()),
        "top_opcodes": [(f"0x{k:02x}", v) for k, v in opcode_obs.most_common(25)],
        "observed_non_native_opcodes": [f"0x{k:02x}" for k in logical_ops],
        "unobserved_non_native_opcodes": [
            f"0x{k:02x}" for k in range(0x60)
            if k not in opcode_obs
        ],
        "native_index_min": min(native_index_obs) if native_index_obs else None,
        "native_index_max": max(native_index_obs) if native_index_obs else None,
        "native_extended_raw_counts": {
            f"0x{k:02x}": opcode_obs[k] for k in sorted(opcode_obs) if 0x60 <= k < 0x70
        },
        "native_top": native_index_obs.most_common(15),
        "files": {
            "opcode_map": opcode_path,
            "coverage": cov_path,
            "reopening_tokens": reo_path,
        },
    }
    print(json.dumps(summary, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
