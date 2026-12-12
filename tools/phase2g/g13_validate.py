#!/usr/bin/env python3
"""Phase 2G step 13: quality validation (15 checks) and input manifests.

Checks compare artifacts against each other and against the read-only inputs.
A check that cannot be evaluated is reported as UNKNOWN, never as PASS.
"""
import hashlib
import csv
import os
import re
import sys
from collections import Counter

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2g import inv_common as C

REQUIRED = ['00_preflight_evidence_quality.csv',
            '01_inventory_class_inventory.csv', '02_item_taxonomy.csv',
            '03_inventory_function_inventory.csv',
            '04_pickup_lifecycle_matrix.csv',
            '05_consumption_classification.csv', '06_money_model.csv',
            '07_price_table.csv', '08_store_transactions.csv',
            '09_atm_theft.csv', '10_travel_save_integration.csv',
            '11_npc_inventory.csv', '12_economy_data_model.csv',
            '13_errand_inventory_link.csv',
            '14_cross_version_comparison.csv',
            '15_weapon_ammo_integration.csv', '16_evidence_ledger.csv',
            '17_confidence_summary.csv', '19_unresolved_questions.csv',
            '20_class_category_summary.csv',
            '21_cross_system_integration.csv', '22_limitations.csv',
            '23_derived_counts.csv']


def md5(path, chunk=1 << 20):
    h = hashlib.md5()
    with open(path, 'rb') as fh:
        while True:
            b = fh.read(chunk)
            if not b:
                break
            h.update(b)
    return h.hexdigest()


def manifest(paths):
    out = []
    for p in paths:
        if os.path.isfile(p):
            out.append(f'{md5(p)}  {os.path.relpath(p, C.ROOT)}')
    return sorted(out)


def collect_inputs():
    """Read-only inputs: the database, decompiled bodies, shipped packages, refs."""
    pats = []
    db = os.path.join(C.ROOT, 'database/postal2_reverse.sqlite3')
    if os.path.isfile(db):
        pats.append(db)
    for dirpath, _, files in os.walk(os.path.join(C.ROOT, 'decompiled_functions')):
        for f in files:
            if f.endswith('.uc'):
                pats.append(os.path.join(dirpath, f))
    for dirpath, _, files in os.walk(os.path.join(C.ROOT, 'ref')):
        for f in files:
            if f.endswith('.uc'):
                pats.append(os.path.join(dirpath, f))
    return pats


def main():
    db = C.DB(C.DB_PATH)
    checks = []

    def chk(name, ok, detail):
        checks.append({'check': name,
                       'result': ok if ok in ('PASS', 'FAIL', 'UNKNOWN',
                                              'WARN') else
                                 ('PASS' if ok else 'FAIL'),
                       'detail': detail})

    # 1-3: artifact presence and shape
    missing = [f for f in REQUIRED if not os.path.isfile(os.path.join(C.OUT, f))]
    chk('1_required_artifacts_present', 'PASS' if not missing else 'FAIL',
        f'{len(REQUIRED) - len(missing)}/{len(REQUIRED)} present'
        + (f'; missing {missing}' if missing else ''))

    empty = []
    for f in REQUIRED:
        p = os.path.join(C.OUT, f)
        if os.path.isfile(p) and len(C.read_csv(f)) == 0:
            empty.append(f)
    chk('2_artifacts_non_empty', 'PASS' if not empty else 'FAIL',
        f'{len(REQUIRED) - len(empty)}/{len(REQUIRED)} have rows'
        + (f'; empty {empty}' if empty else ''))

    # 3: every CSV parses cleanly with a stable column count
    ragged = []
    for f in REQUIRED:
        p = os.path.join(C.OUT, f)
        if not os.path.isfile(p):
            continue
        with open(p, encoding='utf-8', newline='') as fh:
            rdr = csv.reader(fh)
            try:
                hdr = next(rdr)
            except StopIteration:
                ragged.append((f, 'no header'))
                continue
            for ln, row in enumerate(rdr, start=2):
                if len(row) != len(hdr):
                    ragged.append((f, f'line {ln}: {len(row)} vs {len(hdr)}'))
                    break
    chk('3_csv_columns_well_formed', 'PASS' if not ragged else 'FAIL',
        f'{len(ragged)} files with ragged rows'
        + (f'; {ragged[:3]}' if ragged else ''))

    # 4: every CSV has a confidence column and only allowed values
    allowed = {C.CONFIRMED, C.CORROBORATED, C.INFERRED, C.UNKNOWN, ''}
    bad_conf = []
    for f in REQUIRED:
        try:
            rows = C.read_csv(f)
        except OSError:
            continue
        if not rows or 'confidence' not in rows[0]:
            continue
        for r in rows:
            if r['confidence'] not in allowed:
                bad_conf.append((f, r['confidence']))
    chk('4_confidence_values_valid', 'PASS' if not bad_conf else 'FAIL',
        f'{len(bad_conf)} out-of-vocabulary confidence values'
        + (f'; e.g. {bad_conf[:3]}' if bad_conf else ''))

    # 5: class_id consistency between artifacts. Keyed on class_id, not on the
    #    bare name: PLGameState exists in two packages (class_id 274 and 383),
    #    so a name-keyed check reports a false disagreement.
    idname = {r['class_id']: r['class_name']
              for r in C.read_csv('01_inventory_class_inventory.csv')}
    mism = []
    for f in ('02_item_taxonomy.csv', '05_consumption_classification.csv'):
        for r in C.read_csv(f):
            cid = r['class_id']
            if cid in idname and r['class_name'] != idname[cid]:
                mism.append((f, cid, r['class_name'], idname[cid]))
    chk('5_class_id_consistent', 'PASS' if not mism else 'FAIL',
        f'{len(mism)} (class_id, class_name) disagreements across artifacts'
        + (f'; e.g. {mism[:3]}' if mism else ''))

    # 6: every catalogued class exists in the database
    ids = {str(i) for i in db.id2name}
    ghost = [r['class_name'] for r in C.read_csv('01_inventory_class_inventory.csv')
             if r['class_id'] not in ids]
    chk('6_classes_exist_in_db', 'PASS' if not ghost else 'FAIL',
        f'{len(ghost)} catalogued classes are absent from the database')

    # 7: price table values are non-empty and numeric. The shipped value lives
    #    in price_numeric; price_v5100_binary keeps the raw string form.
    price_bad = []
    for r in C.read_csv('07_price_table.csv'):
        v = r.get('price_numeric', '')
        if not re.fullmatch(r'-?\d+(\.0+)?', v or ''):
            price_bad.append((r.get('class_name'), v))
    chk('7_prices_numeric', 'PASS' if not price_bad else 'FAIL',
        f'{len(price_bad)} non-numeric price values'
        + (f'; {price_bad[:3]}' if price_bad else ''))

    # 8: prices were read from the shipped binary, not transcribed
    src_bad = [r for r in C.read_csv('07_price_table.csv')
               if 'v5100' not in (r.get('evidence_source', ''))]
    chk('8_prices_from_shipped_binary', 'PASS' if not src_bad else 'FAIL',
        f'{len(src_bad)} price rows lack a v5100 shipped-package source tag')

    # 9: ATM negative finding is recorded, not guessed
    atm = C.read_csv('09_atm_theft.csv')
    atm_rows = [r for r in atm if r['area'] == 'ATM']
    unsupported = [r for r in atm_rows
                   if 'does NOT' in r['claim'] or 'UNSUPPORTED' in r['claim']
                   or 'no money' in r['claim'].lower()]
    chk('9_atm_recorded_as_unsupported',
        'PASS' if atm_rows and unsupported else 'FAIL',
        f'{len(unsupported)} of {len(atm_rows)} ATM rows state the money logic '
        'is absent')

    # 10: pickup stage coverage
    p4 = C.read_csv('04_pickup_lifecycle_matrix.csv')
    stages = Counter(r['stage'] for r in p4)
    impl = sum(1 for r in p4 if r['implementation'] != 'NOT_FOUND')
    chk('10_pickup_matrix_populated', 'PASS' if len(stages) >= 10 and impl > 0 else 'FAIL',
        f'{len(stages)} stages, {impl} resolved implementations of {len(p4)} rows')

    # 11: consumption decisions are split, not conflated
    c5 = C.read_csv('05_consumption_classification.csv')
    has_split = c5 and 'decrements_on_use' in c5[0] and 'destroy_path' in c5[0]
    chk('11_consumption_split_reported', 'PASS' if has_split else 'FAIL',
        'decrements_on_use and destroy_path are separate columns')

    # 12: cross-version statuses are in vocabulary
    vocab = {'VERIFIED_CONSERVED', 'VERIFIED_CHANGED', 'V5100_ONLY', 'STP_ONLY',
             'KIZOKY_ONLY', 'CANDIDATE', 'AMBIGUOUS', 'UNCOMPARABLE'}
    c14 = C.read_csv('14_cross_version_comparison.csv')
    bad_status = [r['status'] for r in c14 if r['status'] not in vocab]
    chk('12_cross_version_vocabulary', 'PASS' if not bad_status else 'FAIL',
        f'{len(bad_status)} invalid statuses')

    # 13: cross-version presence must not be inferred from a decompiled file
    #     (only Postal2Game was decompiled, so any v5100=NO would be a bug)
    wrong_absent = [r['class_name'] for r in c14 if r['in_v5100'] == 'NO']
    chk('13_v5100_presence_from_database',
        'PASS' if not wrong_absent else 'FAIL',
        f'{len(wrong_absent)} rows claim a class is absent from v5100; every '
        'catalogued class comes from the v5100 database, so this must be 0')

    # 14: figures quoted in the report exist in an artifact
    report = os.path.join(C.OUT, 'inventory_economy_final_report.md')
    if os.path.isfile(report):
        txt = open(report, encoding='utf-8').read()
        quoted = set(re.findall(r'\b(\d{2,4})\b', txt))
        known = set()
        for f in REQUIRED:
            p = os.path.join(C.OUT, f)
            if not os.path.isfile(p):
                continue
            for line in open(p, encoding='utf-8'):
                known.update(re.findall(r'\b(\d{2,4})\b', line))
        # Derived aggregates are declared in 23_derived_counts.csv with their
        # own source column, so a figure may be a row there rather than a
        # literal elsewhere.
        for r in C.read_csv('23_derived_counts.csv'):
            known.add(str(r['value']).strip())
        orphan = sorted(q for q in quoted if q not in known)
        # Numbers up to 40 are allowed as section/index references.
        orphan = [o for o in orphan if not (len(o) <= 2 and int(o) <= 40)]
        chk('14_report_figures_traceable',
            'PASS' if not orphan else 'WARN',
            f'{len(orphan)} numbers in the report not found in any artifact'
            + (f': {orphan[:10]}' if orphan else ''))
    else:
        chk('14_report_figures_traceable', 'UNKNOWN',
            'final report not yet written')

    # 15: diagrams exist and are non-trivial
    ddir = os.path.join(C.OUT, 'diagrams')
    mmd = sorted(f for f in os.listdir(ddir) if f.endswith('.mmd')) \
        if os.path.isdir(ddir) else []
    thin = []
    for f in mmd:
        body = open(os.path.join(ddir, f), encoding='utf-8').read()
        if len(body.splitlines()) < 6:
            thin.append(f)
    chk('15_diagrams_present', 'PASS' if len(mmd) >= 10 and not thin else 'FAIL',
        f'{len(mmd)} diagrams, {len(thin)} too thin')

    # 16: absence from a reference tree must be qualified when the whole package
    #     is missing, otherwise a coverage gap reads as a removal.
    c14b = C.read_csv('14_cross_version_comparison.csv')
    silent = [r['class_name'] for r in c14b
              if r['status'] == 'V5100_ONLY' and 'coverage gap' not in r['note']
              and r['package_in_stp_tree'] == 'NO'
              and r['package_in_kizoky_tree'] == 'NO']
    chk('16_absence_claims_qualified', 'PASS' if not silent else 'FAIL',
        f'{len(silent)} V5100_ONLY rows omit the coverage-gap qualification')

    # 17: every limitation names how it is handled
    lim = C.read_csv('22_limitations.csv')
    unhandled = [r['limitation'] for r in lim if not r['handling'].strip()]
    chk('17_limitations_handled', 'PASS' if lim and not unhandled else 'FAIL',
        f'{len(lim)} limitations, {len(unhandled)} without a handling note')

    C.write_csv('18_quality_validation.csv', ['check', 'result', 'detail'],
                [[c['check'], c['result'], c['detail']] for c in checks])

    # --- manifests ------------------------------------------------------
    arts = []
    for dirpath, _, files in os.walk(C.OUT):
        for f in files:
            if f.endswith(('.csv', '.mmd', '.md', '.json')):
                arts.append(os.path.join(dirpath, f))
    C.write_text('.work/manifest_artifacts.md5', '\n'.join(manifest(arts)) + '\n')

    ins = collect_inputs()
    C.write_text('.work/manifest_inputs.md5', '\n'.join(manifest(ins)) + '\n')

    npass = sum(1 for c in checks if c['result'] == 'PASS')
    print(f'    checks: {npass}/{len(checks)} PASS')
    for c in checks:
        if c['result'] != 'PASS':
            print(f'      {c["result"]:8} {c["check"]}: {c["detail"][:100]}')
    print(f'    artifacts hashed: {len(arts)}')
    print(f'    inputs hashed: {len(ins)}')
    db.close()
    return 0 if npass == len(checks) else 1


if __name__ == '__main__':
    sys.exit(main())
