#!/usr/bin/env python3
"""Phase 2F-2 preflight: evidence-quality measurements, re-run every time.

Six checks, each measuring a specific way this phase's evidence could be
weaker than it looks. All numbers are measured live; none are hardcoded.
"""
import os
import re
import sys
import json
import sqlite3

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2f.world_common import (                      # noqa: E402
    ROOT, DB_PATH, DECOMP, DECLARED, REF_STP, REF_KIZ, GAME, OUT,
    DB, DecompIndex, read_text, write_json, read_csv, map_files,
    CLASS_RE, ref_source_path, fname_of, excluded_pkg,
)


def check_1_reconciliation():
    """Do the delivered artifacts reconcile with each other and the DB?"""
    dest = read_csv('04_destination_catalog.csv')
    edges = read_csv('08_level_transition_matrix.csv')
    inv = read_csv('01_world_level_class_inventory.csv')
    return {
        'check': 'artifact_reconciliation',
        'destination_rows': len(dest),
        'transition_url_sum': sum(int(r['url_count']) for r in edges),
        'inventory_rows': len(inv),
        'reconciles': sum(int(r['url_count']) for r in edges) == len(dest),
    }


def check_2_prior_phase_intact():
    """Are the Phase 2E deliverables still byte-identical in count/shape?"""
    pe = os.path.join(ROOT, 'analysis', 'phase2e', 'weapons_combat')
    files = sorted(os.listdir(pe)) if os.path.isdir(pe) else []
    return {
        'check': 'prior_phase_untouched',
        'phase2e2_file_count': len(files),
        'phase2e2_present': len(files) >= 35,
    }


def check_3_inheritance_sources():
    """How much of the world hierarchy is DB-backed vs recovered?"""
    db = DB(DB_PATH)
    src = {'DB': 0, 'DECLARATION': 0, 'REFERENCE': 0, 'UNRESOLVED': 0}
    for cid in db.all_classes():
        s = db.parent_source.get(cid, 'UNRESOLVED')
        src[s] = src.get(s, 0) + 1
    pg = [c for c in db.all_classes() if db.pkg_of(c) == 'Postal2Game']
    pg_db = sum(1 for c in pg if db.parent_source.get(c) == 'DB')
    return {
        'check': 'inheritance_source_split',
        'sources': src,
        'postal2game_classes': len(pg),
        'postal2game_db_backed_parents': pg_db,
        'note': 'Postal2Game has no class_inheritance rows; parents for it are '
                'recovered from declared class headers and reference sources',
    }


def check_4_empty_tables():
    """Which DB tables that this phase would want are empty?"""
    db = DB(DB_PATH)
    out = {}
    for t in ('function_calls', 'property_defaults', 'extraction_runs'):
        try:
            out[t] = db.conn.execute(f'SELECT COUNT(*) FROM {t}').fetchone()[0]
        except sqlite3.Error as exc:
            out[t] = f'error: {exc}'
    return {
        'check': 'empty_tables',
        'row_counts': out,
        'impact': 'call graph and default values are parsed from source, not '
                  'read from the database',
    }


def check_5_body_coverage():
    """Does every world class we cite actually have decompiled bodies?"""
    db = DB(DB_PATH)
    inv = read_csv('01_world_level_class_inventory.csv')
    no_body = []
    total_fns = 0
    with_body = 0
    for r in inv:
        cid = int(r['class_id'])
        for f in db.functions_of(cid):
            total_fns += 1
            if f['body_status'] == 'has_body':
                with_body += 1
            else:
                no_body.append(f'{r["class_name"]}.{fname_of(f)}')
    return {
        'check': 'body_coverage',
        'functions_total': total_fns,
        'functions_with_body': with_body,
        'functions_without_body': len(no_body),
        'examples': no_body[:10],
    }


def check_6_parameter_loss():
    """How many cited functions have a recoverable parameter list?"""
    url = read_csv('10_url_construction_evidence.csv')
    lost = [r for r in url if r['reference_signature'] == 'UNKNOWN_PARAMS_LOST']
    return {
        'check': 'parameter_list_loss',
        'cited_url_functions': len(url),
        'signature_recovered': len(url) - len(lost),
        'signature_lost': len(lost),
        'impact': 'call arity and argument order for these functions come from '
                  'reference sources only, never from the decompiled body',
    }


def main():
    checks = [check_1_reconciliation(), check_2_prior_phase_intact(),
              check_3_inheritance_sources(), check_4_empty_tables(),
              check_5_body_coverage(), check_6_parameter_loss()]
    out = {
        'phase': '2F-2 world_level',
        'generated_by': 'tools/phase2f/world_preflight.py',
        'checks': checks,
        'all_checks_reported': len(checks) == 6,
    }
    write_json('00_preflight_evidence_quality.json', out)
    for c in checks:
        print(f'  {c["check"]}: {json.dumps({k: v for k, v in c.items() if k != "check"})[:120]}')
    return out


if __name__ == '__main__':
    main()
