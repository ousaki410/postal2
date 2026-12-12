#!/usr/bin/env python3
"""
Stage 0D-2A Batch 01 — Encoding Scope Reconciliation (artifact 33).

Reconcile all 18 UTF-16 files against:
  - The Batch 01 worklist (74 files)
  - The V2.1 full results
  - The database (read-only)

Produces 33_batch01_encoding_scope_reconciliation.csv with one row per UTF-16 file.
"""

import csv
import os
import re
import sqlite3

BASE = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.abspath(os.path.join(BASE, "..", "..", "..", "..", ".."))
WORKLIST_CSV = os.path.join(BASE, "18_batch01_74_revalidation_worklist.csv")
V21_JSON = os.path.join(BASE, "batch01_v21_full_results.json")
DB_PATH = os.path.join(PROJECT_ROOT, "database", "postal2_reverse.sqlite3")

# The 18 UTF-16 files from 25_encoding_and_count_audit.md
UTF16_FILES = [
    ("kizoky", "AWPStuff/Classes/ACTION_ClientMessage.uc", "UTF-16LE"),
    ("kizoky", "AWPStuff/Classes/ACTION_GiveInventoryToPlayer.uc", "UTF-16LE"),
    ("kizoky", "AWPStuff/Classes/ACTION_KillPlayer.uc", "UTF-16LE"),
    ("kizoky", "AWPStuff/Classes/ACTION_TakeInventoryFromPlayer.uc", "UTF-16LE"),
    ("kizoky", "AWPStuff/Classes/ACTION_WaitForValidGameInfo.uc", "UTF-16LE"),
    ("kizoky", "AWPStuff/Classes/AW7WeaponAttachment.uc", "UTF-16LE"),
    ("kizoky", "AWPStuff/Classes/AttachLight.uc", "UTF-16LE"),
    ("kizoky", "AWPStuff/Classes/BaseballBatPickup.uc", "UTF-16LE"),
    ("kizoky", "AWPStuffToo/Classes/DoorDestroyedMarker.uc", "UTF-16LE"),
    ("kizoky", "AWPStuffToo/Classes/DynamicFireStarterRingSmall.uc", "UTF-16LE"),
    ("kizoky", "AWPStuffToo/Classes/PitchforkDamage.uc", "UTF-16LE"),
    ("kizoky", "AWPawns/Classes/RandoPawnSpawner.uc", "UTF-16LE"),
    ("kizoky", "BaseFX/Classes/MinigunDamage.uc", "UTF-16LE"),
    ("kizoky", "BaseFX/Classes/SuperShotgunBodyDamage.uc", "UTF-16LE"),
    ("kizoky", "BaseFX/Classes/SuperShotgunDamage.uc", "UTF-16LE"),
    ("kizoky", "FPSGame/Classes/ACTION_TakeInventory.uc", "UTF-16LE"),
    ("kizoky", "Postal2Game/Classes/P2HUD.uc", "UTF-16BE"),
    ("kizoky", "Shell/Classes/MenuAudio.uc", "UTF-16BE"),
]


def detect_encoding(file_path):
    """Detect encoding by BOM."""
    with open(file_path, "rb") as f:
        raw = f.read(4)
    if len(raw) >= 3 and raw[:3] == b"\xef\xbb\xbf":
        return "UTF-8-BOM"
    if len(raw) >= 2 and raw[:2] == b"\xff\xfe":
        return "UTF-16LE"
    if len(raw) >= 2 and raw[:2] == b"\xfe\xff":
        return "UTF-16BE"
    return "UTF-8"


def decode_file(file_path):
    """Read raw bytes and decode with BOM detection."""
    with open(file_path, "rb") as f:
        raw = f.read()
    if len(raw) >= 3 and raw[:3] == b"\xef\xbb\xbf":
        return raw[3:].decode("utf-8"), "utf-8-bom"
    if len(raw) >= 2 and raw[:2] == b"\xff\xfe":
        return raw[2:].decode("utf-16-le"), "utf-16-le"
    if len(raw) >= 2 and raw[:2] == b"\xfe\xff":
        return raw[2:].decode("utf-16-be"), "utf-16-be"
    return raw.decode("utf-8", errors="replace"), "utf-8"


def count_var_declarations(file_path):
    """Count class-scope var declarations using correct encoding."""
    text, enc = decode_file(file_path)
    # Mask comments
    masked = list(text)
    i = 0
    n = len(masked)
    while i < n:
        if i + 1 < n and masked[i] == '/' and masked[i+1] == '/':
            while i < n and masked[i] != '\n':
                masked[i] = ' '
                i += 1
            continue
        if i + 1 < n and masked[i] == '/' and masked[i+1] == '*':
            masked[i] = ' '
            masked[i+1] = ' '
            i += 2
            while i < n:
                if i + 1 < n and masked[i] == '*' and masked[i+1] == '/':
                    masked[i] = ' '
                    masked[i+1] = ' '
                    i += 2
                    break
                if masked[i] != '\n':
                    masked[i] = ' '
                i += 1
            continue
        if masked[i] == '"':
            masked[i] = ' '
            i += 1
            while i < n:
                if masked[i] == '\\' and i + 1 < n:
                    if masked[i+1] != '\n':
                        masked[i+1] = ' '
                    masked[i] = ' '
                    i += 2
                    continue
                if masked[i] == '"':
                    masked[i] = ' '
                    i += 1
                    break
                if masked[i] != '\n':
                    masked[i] = ' '
                i += 1
            continue
        i += 1
    masked_str = ''.join(masked)

    # Find class declaration
    m = re.search(r'\bclass\s+(\w+)\b', masked_str)
    if not m:
        return 0, enc, None
    class_name = m.group(1)
    semi = masked_str.find(';', m.end())
    if semi < 0:
        return 0, enc, class_name
    class_end = semi + 1

    # Find defaultproperties
    dp_m = re.search(r'\bdefaultproperties\b', masked_str[class_end:])
    dp = class_end + dp_m.start() if dp_m else len(masked_str)

    # Count var statements at depth 0
    region = masked_str[class_end:dp]
    count = 0
    i = 0
    n2 = len(region)
    depth = 0
    while i < n2:
        c = region[i]
        if c == '{':
            depth += 1
            i += 1
            continue
        elif c == '}':
            depth -= 1
            i += 1
            continue
        if depth == 0:
            if i + 3 <= n2 and region[i:i+3] == 'var' and (i == 0 or region[i-1] in ' \t\n\r'):
                if i + 3 < n2 and region[i+3] not in ' \t\n\r(':
                    i += 1
                    continue
                count += 1
                # Skip to end of statement
                j = i
                stmt_depth = 0
                while j < n2:
                    cj = region[j]
                    if cj == '{':
                        stmt_depth += 1
                    elif cj == '}':
                        stmt_depth -= 1
                    elif cj == ';' and stmt_depth == 0:
                        break
                    elif cj == '(':
                        stmt_depth += 1
                    elif cj == ')':
                        stmt_depth -= 1
                    j += 1
                i = j + 1
                continue
        i += 1
    return count, enc, class_name


def load_worklist():
    """Load worklist and return set of source_paths."""
    paths = set()
    with open(WORKLIST_CSV, "r") as f:
        reader = csv.DictReader(f)
        for row in reader:
            paths.add(row["source_path"])
    return paths


def load_v21_results():
    """Load V2.1 results and return dict source_path -> result."""
    import json
    with open(V21_JSON, "r") as f:
        data = json.load(f)
    results = {}
    for item in data:
        sp = item.get("source_path", "")
        results[sp] = item
    return results


def query_db_class(class_name):
    """Query database for class_id and property count by class_name (read-only).

    Uses the actual schema: classes.class_id, classes.package_id,
    properties.class_id.  Never joins by class_name alone.
    """
    uri = f"file:{DB_PATH}?mode=ro"
    conn = sqlite3.connect(uri, uri=True)
    conn.row_factory = sqlite3.Row
    try:
        row = conn.execute(
            "SELECT class_id, package_id FROM classes WHERE class_name = ?",
            (class_name,)
        ).fetchone()
        if not row:
            return None, None, 0
        class_id = row["class_id"]
        package_id = row["package_id"]
        count = conn.execute(
            "SELECT COUNT(*) FROM properties WHERE class_id = ?",
            (class_id,)
        ).fetchone()[0]
        return class_id, package_id, count
    finally:
        conn.close()


def main():
    worklist_paths = load_worklist()
    v21_results = load_v21_results()

    out_csv = os.path.join(BASE, "33_batch01_encoding_scope_reconciliation.csv")
    rows = []

    for tree, rel_path, declared_enc in UTF16_FILES:
        source_path = f"ref/v1407-{tree}/{rel_path}"
        full_path = os.path.join(PROJECT_ROOT, source_path)

        # Verify encoding
        if os.path.exists(full_path):
            detected_enc = detect_encoding(full_path)
            var_count, decode_enc, class_name = count_var_declarations(full_path)
        else:
            detected_enc = "FILE_NOT_FOUND"
            var_count = 0
            decode_enc = ""
            class_name = ""

        # Check if in Batch 01
        in_batch01 = source_path in worklist_paths

        # Check V2.1 results
        v21_entry = v21_results.get(source_path)
        v21_parsed = v21_entry.get("v21_parsed_count", "") if v21_entry else "NOT_IN_V21"

        # Check database
        db_class_id, db_package_id, db_prop_count = None, None, 0
        if class_name:
            try:
                db_class_id, db_package_id, db_prop_count = query_db_class(class_name)
            except Exception:
                db_class_id, db_package_id, db_prop_count = None, None, -1

        # Check if STP twin exists
        stp_path = source_path.replace("ref/v1407-kizoky/", "ref/v1407-stp/")
        stp_exists = os.path.exists(os.path.join(PROJECT_ROOT, stp_path))

        rows.append({
            "source_tree": tree,
            "relative_path": rel_path,
            "source_path": source_path,
            "declared_encoding": declared_enc,
            "detected_encoding": detected_enc,
            "encoding_match": "YES" if declared_enc == detected_enc else "NO",
            "class_name": class_name or "",
            "var_count_correct_decoding": var_count,
            "in_batch01": "YES" if in_batch01 else "NO",
            "v21_parsed_count": v21_parsed,
            "stp_twin_exists": "YES" if stp_exists else "NO",
            "db_class_id": db_class_id or "",
            "db_package_id": db_package_id or "",
            "db_property_count": db_prop_count,
            "db_has_rows": "YES" if db_prop_count and db_prop_count > 0 else "NO",
        })

    with open(out_csv, "w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=[
            "source_tree", "relative_path", "source_path",
            "declared_encoding", "detected_encoding", "encoding_match",
            "class_name", "var_count_correct_decoding",
            "in_batch01", "v21_parsed_count",
            "stp_twin_exists",
            "db_class_id", "db_package_id", "db_property_count", "db_has_rows",
        ])
        writer.writeheader()
        for r in rows:
            writer.writerow(r)

    print(f"Wrote: {out_csv}")

    # Summary
    total = len(rows)
    enc_match = sum(1 for r in rows if r["encoding_match"] == "YES")
    in_batch = sum(1 for r in rows if r["in_batch01"] == "YES")
    stp_twins = sum(1 for r in rows if r["stp_twin_exists"] == "YES")
    db_rows = sum(1 for r in rows if r["db_has_rows"] == "YES")
    class_found = sum(1 for r in rows if r["class_name"])

    print(f"\nTotal UTF-16 files: {total}")
    print(f"Encoding verified (BOM match): {enc_match}")
    print(f"Class declaration recovered: {class_found}")
    print(f"In Batch 01 worklist: {in_batch}")
    print(f"STP twin exists: {stp_twins}")
    print(f"DB has rows: {db_rows}")

    print("\n=== Per-file detail ===")
    for r in rows:
        print(f"  {r['relative_path']}: enc={r['detected_encoding']} class={r['class_name']} "
              f"vars={r['var_count_correct_decoding']} batch01={r['in_batch01']} "
              f"stp_twin={r['stp_twin_exists']} db_rows={r['db_property_count']}")


if __name__ == "__main__":
    main()
