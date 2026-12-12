#!/usr/bin/env python3
"""DayBase property comparison: v5100 shipped package vs reference trees.

Why this script exists: the decompiled class header for DayBase is a stub with no
`var` declarations, and `obj get` only exposes explicitly-serialised defaults, so
neither can answer "does this property exist?". The package's own object table can:
it lists one property object per declared property. That table is the witness used
here.

Inputs (all read-only):
  .work/daybase_v5100_property_objects.txt   object-table dump, filtered to DayBase
  ref/v1407-{stp,kizoky}/Postal2Game/Classes/DayBase.uc
  decompiled/Postal2Game/DayBase.uc          (recorded, but known to be a stub)
  Phase 2D properties table

Output: 20_daybase_version_field_comparison.csv
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2f.world_common import DB, DB_PATH, ROOT, write_csv

OUTDIR = os.path.join(ROOT, 'analysis', 'phase2f', 'world_level')
RAW = os.path.join(OUTDIR, '.work', 'daybase_v5100_property_objects.txt')

URL_FIELDS = ('StartDayURL', 'FinishedDayURL', 'JailURL')


def declared(txt, name):
    """True if `var ... <name>;` appears, in any var form."""
    return bool(re.search(r'^\s*var[^;\n]*\b' + re.escape(name) + r'\s*;', txt, re.M))


def object_table_props():
    """Top-level DayBase property objects: name -> type, from the object table."""
    props = {}
    with open(RAW, encoding='utf-8') as fh:
        for line in fh:
            m = re.match(r"^(\w*?)Property'Postal2Game\.DayBase\.([A-Za-z_]\w*)'$",
                         line.strip())
            if m:
                props[m.group(2)] = m.group(1) or 'Unknown'
    return props


def main():
    db = DB(DB_PATH)
    cid = db._ids_by_name('DayBase')[0]
    db_props = {p['property_name'] for p in db.properties_of(cid)}

    table = object_table_props()
    kiz = open(os.path.join(ROOT, 'ref/v1407-kizoky/Postal2Game/Classes/DayBase.uc'),
               encoding='utf-8', errors='replace').read()
    stp = open(os.path.join(ROOT, 'ref/v1407-stp/Postal2Game/Classes/DayBase.uc'),
               encoding='utf-8', errors='replace').read()
    v5100 = open(os.path.join(ROOT, 'decompiled/Postal2Game/DayBase.uc'),
                 encoding='utf-8', errors='replace').read()

    rows = []
    for name in sorted(table, key=str.lower):
        in_db = name in db_props
        in_kiz = declared(kiz, name)
        in_stp = declared(stp, name)
        in_hdr = declared(v5100, name)   # recorded for completeness; stub => False
        if in_db and in_kiz:
            label = 'VERIFIED_CONSERVED'
        elif in_kiz and not in_db:
            label = 'NOT_EXTRACTED'
        elif in_db and not in_kiz:
            label = 'V5100_ONLY'
        elif in_hdr:
            label = 'NOT_EXTRACTED'
        else:
            label = 'UNRESOLVED'
        rows.append([
            cid, name, table[name],
            'YES' if in_db else 'NO',
            'YES' if in_kiz else 'NO',
            'YES' if in_stp else 'NO',
            'YES' if in_hdr else 'NO',
            'v5100 package object table',
            label,
        ])

    write_csv('20_daybase_version_field_comparison.csv',
              ['class_id', 'property', 'v5100_type', 'in_phase2d_db',
               'in_v1407_kizoky', 'in_v1407_stp', 'in_v5100_decompiled_header',
               'v5100_evidence_source', 'classification'], rows)

    counts = {}
    for r in rows:
        counts[r[-1]] = counts.get(r[-1], 0) + 1
    print(f'  {len(rows)} properties: {counts}')
    for r in rows:
        if r[1] in URL_FIELDS:
            print(f'    URL field {r[1]:16} type={r[2]:6} db={r[3]:3} '
                  f'kiz={r[4]:3} -> {r[-1]}')


if __name__ == '__main__':
    main()
