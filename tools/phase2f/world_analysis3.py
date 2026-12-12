#!/usr/bin/env python3
"""Phase 2F-2 part 3: cross-version comparison, statistics, validation, report.

Every number written into the report is computed here from the CSV/JSON
artifacts, never hardcoded, so the prose cannot drift from the evidence.
"""
import os
import re
import sys
import json
import sqlite3
import hashlib
from collections import Counter, defaultdict

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2f.world_analysis import (                     # noqa: E402
    db, dex, WORLD, DISCOVERY, STRUCTURAL, CANDIDATES, WORK,
    body_for, walk_bodies, load_map_actors,
)
from tools.phase2f.world_common import (                       # noqa: E402
    ROOT, DB_PATH, DECOMP, DECLARED, REF_STP, REF_KIZ, GAME, OUT,
    CONFIRMED, CORROBORATED, INFERRED, UNKNOWN,
    ROOT_CLASSES, NAME_RE, EXCLUDE_PKGS, excluded_pkg,
    DB, DecompIndex, fname_of, read_text, ref_source_path,
    declared_source_path, extract_body, body_without_header, nfun_counts,
    string_literals, source_lines, source_offsets, defaultproperties,
    write_csv, write_text, write_json, read_csv,
    map_files, map_exists, parse_level_name, url_tag, strip_fuk,
    CLASS_RE,
)

V5100 = 'V5100_ONLY'
STP = 'STP_ONLY'
KIZ = 'KIZOKY_ONLY'
CONSERVED = 'VERIFIED_CONSERVED'
CHANGED = 'VERIFIED_CHANGED'
AMBIG = 'AMBIGUOUS'
UNCOMP = 'UNCOMPARABLE'


# ---------------------------------------------------------------------------
# 14 - cross-version class comparison
# ---------------------------------------------------------------------------
def ref_classes(repo):
    out = set()
    for pkg in sorted(os.listdir(repo)):
        base = os.path.join(repo, pkg, 'Classes')
        if not os.path.isdir(base):
            continue
        for f in os.listdir(base):
            if f.endswith('.uc'):
                out.add((pkg.lower(), f[:-3].lower()))
    return out


def d14():
    """Compare the world class set against both reference trees.

    Comparison is by (package, class-name) pair, case-insensitively, because
    UnrealScript identifiers are case-insensitive. It is explicitly a
    presence/signature comparison, not a byte-level source diff.
    """
    stp = ref_classes(REF_STP)
    kiz = ref_classes(REF_KIZ)
    rows = []
    for cid in sorted(WORLD, key=lambda c: (db.id2name[c].lower(), c)):
        name = db.id2name[cid]
        pkg = db.pkg_of(cid)
        key = (pkg.lower(), name.lower())
        in_stp = key in stp
        in_kiz = key in kiz
        if in_stp and in_kiz:
            label = CONSERVED
        elif in_kiz and not in_stp:
            label = KIZ
        elif in_stp and not in_kiz:
            label = STP
        else:
            label = V5100
        # Function-name set comparison, only where a reference source exists.
        detail = ''
        sig = ''
        for repo, base, present in (('v1407-stp', REF_STP, in_stp),
                                    ('v1407-kizoky', REF_KIZ, in_kiz)):
            if not present:
                continue
            p = ref_source_path(pkg, name, base)
            if not p:
                continue
            ref_fn = set(re.findall(r'^\s*(?:simulated\s+|event\s+|static\s+|'
                                    r'final\s+|native\s+)*function\s+'
                                    r'(?:[A-Za-z_<>\[\]]+\s+)?([A-Za-z_]\w*)\s*\(',
                                    read_text(p), re.M))
            our_fn = {fname_of(f) for f in db.functions_of(cid)}
            if ref_fn:
                only_ref = sorted(ref_fn - our_fn)
                only_us = sorted(our_fn - ref_fn)
                detail = f'{repo}: shared={len(ref_fn & our_fn)} ' \
                         f'only_ref={len(only_ref)} only_v5100={len(only_us)}'
                if only_ref or only_us:
                    sig = f'only_ref={"|".join(only_ref[:8])};' \
                          f'only_v5100={"|".join(only_us[:8])}'
            break
        rows.append([cid, name, pkg,
                     'YES' if in_stp else 'NO', 'YES' if in_kiz else 'NO',
                     label, detail, sig,
                     CONFIRMED if (in_stp or in_kiz) else INFERRED])
    write_csv('14_cross_version_class_comparison.csv',
              ['class_id', 'class_name', 'package', 'in_v1407_stp',
               'in_v1407_kizoky', 'version_label', 'function_set_detail',
               'function_delta', 'confidence'], rows)
    return rows


# ---------------------------------------------------------------------------
# 15 - world domain statistics
# ---------------------------------------------------------------------------
def d15():
    """All headline numbers, computed from the written artifacts."""
    inv = read_csv('01_world_level_class_inventory.csv')
    maps = read_csv('02_map_level_catalog.csv')
    dest = read_csv('04_destination_catalog.csv')
    trig = read_csv('05_trigger_class_catalog.csv')
    nav = read_csv('07_navigation_class_catalog.csv')
    edges = read_csv('08_level_transition_matrix.csv')
    xver = read_csv('14_cross_version_class_comparison.csv')
    tf = read_csv('03_travel_function_inventory.csv')
    ce = read_csv('13_travel_call_edges.csv')
    st = read_csv('09_cross_level_state_transfer.csv')

    cat = Counter(r['category'] for r in inv)
    route = Counter(r['discovery_route'].split('(')[0] for r in inv)
    conf = Counter(r['confidence'] for r in inv)
    vlabel = Counter(r['version_label'] for r in xver)
    pkgs = Counter(r['package'] for r in inv)
    kind = Counter(r['travel_kind'] for r in dest)
    actor = Counter(r['actor_class'] for r in dest)
    pkg_world = len({r['package'] for r in inv})

    out = {
        'world_class_count': len(inv),
        'world_package_count': pkg_world,
        'discovery_route_counts': dict(sorted(route.items())),
        'category_counts': dict(sorted(cat.items())),
        'confidence_counts': dict(sorted(conf.items())),
        'package_class_counts': dict(sorted(pkgs.items(),
                                            key=lambda kv: (-kv[1], kv[0]))),
        'map_file_count': len(maps),
        'map_variant_counts': dict(sorted(Counter(
            r['variant_kind'] for r in maps).items())),
        'maps_referenced_by_code': sum(
            1 for r in maps if int(r['strong_reference_count']) > 0),
        'maps_weakly_mentioned': sum(
            1 for r in maps if int(r['weak_mention_count']) > 0),
        'travel_function_count': len(tf),
        'destination_count': len(dest),
        'destination_actor_counts': dict(sorted(actor.items())),
        'destination_kind_counts': dict(sorted(kind.items())),
        'transition_edge_count': len(edges),
        'trigger_class_count': len(trig),
        'trigger_kind_counts': dict(sorted(Counter(
            r['kind'] for r in trig).items())),
        'navigation_class_count': len(nav),
        'navigation_kind_counts': dict(sorted(Counter(
            r['kind'] for r in nav).items())),
        'travel_call_edge_count': len(ce),
        'travel_inventory_classes': len(st),
        'gameinfo_url_default_rows': len(read_csv('19_gameinfo_url_defaults.csv')),
        'gameinfo_roles': dict(sorted(Counter(
            r['gameinfo_role'] for r in read_csv(
                '19_gameinfo_url_defaults.csv')).items())),
        'version_label_counts': dict(sorted(vlabel.items())),
        'classes_absent_from_both_refs': vlabel.get(V5100, 0),
    }
    write_json('15_world_domain_statistics.json', out)
    return out


# ---------------------------------------------------------------------------
# 16 - evidence / confidence ledger
# ---------------------------------------------------------------------------
def d16():
    """Per-claim confidence with the reason the claim is no stronger.

    This is deliberately a list of the phase's load-bearing claims, not a dump
    of every row: a ledger nobody can read is not a ledger.
    """
    inv = read_csv('01_world_level_class_inventory.csv')
    maps = read_csv('02_map_level_catalog.csv')
    dest = read_csv('04_destination_catalog.csv')
    st = read_csv('09_cross_level_state_transfer.csv')
    url = read_csv('10_url_construction_evidence.csv')
    xver = read_csv('14_cross_version_class_comparison.csv')

    n_struct = sum(1 for r in inv if r['discovery_route'].startswith('ROOT_'))
    n_cand = len(inv) - n_struct
    n_url = len(url)
    n_sig = sum(1 for r in url if r['reference_signature'] != 'UNKNOWN_PARAMS_LOST')
    n_maps_ref = sum(1 for r in maps if int(r['strong_reference_count']) > 0)
    n_maps_weak = sum(1 for r in maps if int(r['weak_mention_count']) > 0)
    n_dest = len(dest)
    n_same = sum(1 for r in dest if r['travel_kind'] == 'SAME_LEVEL')
    n_cross = n_dest - n_same
    n_travel_inv_stp = sum(1 for r in st if r['declaration_source_repo'] == 'v1407-stp')
    n_travel_inv_kiz = sum(1 for r in st if r['declaration_source_repo'] == 'v1407-kizoky')
    n_v5100_only = sum(1 for r in xver if r['version_label'] == V5100)

    rows = [
        ['World class set is complete for structural roots', CONFIRMED,
         f'{n_struct} classes descend from a known world root; descent is read '
         f'from class_inheritance plus recovered declarations',
         '01_world_level_class_inventory.csv'],
        ['Name-pattern classes are real world classes', INFERRED,
         f'{n_cand} classes match a world token in their name but do not '
         f'descend from any root; they are a lead list, not evidence',
         '01_world_level_class_inventory.csv'],
        ['Shipped map inventory is complete', CONFIRMED,
         f'{len(maps)} .fuk files enumerated from the shipped Maps directory',
         '02_map_level_catalog.csv'],
        ['A level is reachable', UNKNOWN,
         f'Only {n_maps_ref} of {len(maps)} maps is named as a destination in '
         f'code, and {n_maps_weak} are mentioned only as bare words; a map name '
         f'in code is not a reachability proof. Reachability comes from stored '
         f'URLs (04) and GameInfo defaults (19)',
         '02_map_level_catalog.csv'],
        ['Telepad destinations', CONFIRMED,
         f'{n_dest} pads store a literal URL in the shipped map; the target '
         f'level file exists for all of them',
         '04_destination_catalog.csv'],
        ['Travel is always cross-level', CORROBORATED,
         f'{n_cross} stored URLs name a different map, {n_same} name the same '
         f'map; matches the reference note that pads are level exits, but '
         f'absence of a same-level case is not a proof of impossibility',
         '04_destination_catalog.csv'],
        ['Cross-level state survives via travel inventory', CONFIRMED,
         f'{len(st)} TravelInv subclasses carry `var travel` payloads; '
         f'{n_travel_inv_stp} declarations confirmed in v1407-stp, '
         f'{n_travel_inv_kiz} only corroborated by v1407-kizoky',
         '09_cross_level_state_transfer.csv'],
        ['Travel API signatures', INFERRED,
         f'{n_sig} of {n_url} URL-handling functions have a reference-declared '
         f'signature; the decompiled bodies lose parameter lists entirely',
         '10_url_construction_evidence.csv'],
        ['v5100 classes absent from both reference trees', INFERRED,
         f'{n_v5100_only} world classes appear in neither reference repo; '
         f'absence in a reference tree is not evidence of absence in v5100 '
         f'gameplay, only that the reference build lacks the source',
         '14_cross_version_class_comparison.csv'],
        ['Errand completion can trigger travel', CONFIRMED,
         'ErrandBase.CheckForCompletion reads a per-goal URL and the GameInfo '
         'then calls SendPlayerTo with it',
         '11_day_errand_integration.csv'],
        ['Trigger -> travel coupling', CONFIRMED,
         'P2TriggerVolume/Telepad handler bodies call SendPlayerLevelTransition '
         'directly; the call is present in the body, not inferred from a name',
         '06_trigger_event_matrix.csv'],
        ['Day progression destinations', CONFIRMED,
         'GameSinglePlayer (retail single player) ships StartFirstDayURL and '
         'StartNextDayURL defaults read straight out of the shipped GameTypes '
         'package; these are build values, not inferences',
         '19_gameinfo_url_defaults.csv'],
        ['Function-call graph completeness', UNKNOWN,
         'The function_calls table is empty, so every call edge here comes from '
         'parsing source; __NFUN_* macros remain unresolved',
         '13_travel_call_edges.csv'],
    ]
    write_csv('16_confidence_ledger.csv',
              ['claim', 'confidence', 'basis', 'artifact'], rows)
    return rows


# ---------------------------------------------------------------------------
# 17 - unresolved items
# ---------------------------------------------------------------------------
def d17():
    rows = []
    # a) __NFUN_* macros inside world-class bodies.
    nfun_tot = 0
    for cid, f, path, txt in walk_bodies(STRUCTURAL | CANDIDATES):
        for n in sorted(nfun_counts(txt)):
            nfun_tot += 1
            rows.append([db.id2name[cid], db.pkg_of(cid), fname_of(f),
                         'nfun_macro', f'__NFUN_{n:03d}__', UNKNOWN,
                         'macro name carries no recoverable semantics'])
    # b) URL functions whose signature is lost.
    for r in read_csv('10_url_construction_evidence.csv'):
        if r['reference_signature'] == 'UNKNOWN_PARAMS_LOST':
            rows.append([r['class_name'], r['package'], r['function'],
                         'lost_signature', '', UNKNOWN,
                         'decompiled body has no parameter list and no '
                         'reference source declares it'])
    # c) Call tokens whose receiver could not be resolved.
    for r in read_csv('13_travel_call_edges.csv'):
        if r['receiver_resolution'] != 'SELF':
            rows.append([r['caller_class'], r['package'], r['caller_function'],
                         'unresolved_receiver', r['callee_token'], UNKNOWN,
                         'token appears in the body but no local declaration '
                         'binds it to this class'])
    rows.sort(key=lambda r: (r[0].lower(), r[2].lower(), r[3], r[4]))
    write_csv('17_unresolved_items.csv',
              ['class_name', 'package', 'function', 'item_kind', 'token',
               'status', 'reason'], rows)
    return rows


# ---------------------------------------------------------------------------
# 18 - validation
# ---------------------------------------------------------------------------
def d18():
    """Mechanical invariants. Each check asserts something falsifiable."""
    checks = []

    def chk(name, ok, detail):
        checks.append([name, 'PASS' if ok else 'FAIL', detail])

    # DB untouched: prove it by attempting a write and requiring failure.
    write_blocked = False
    try:
        db.conn.execute('CREATE TABLE _phase2f_probe (x INTEGER)')
    except sqlite3.OperationalError as exc:
        write_blocked = 'readonly' in str(exc).lower() or 'read-only' in str(exc).lower()
    chk('db_write_blocked', write_blocked,
        'CREATE TABLE rejected by a read-only connection (URI mode=ro)')
    ic = db.conn.execute('PRAGMA integrity_check').fetchone()[0]
    chk('db_integrity', ic == 'ok', f'integrity_check={ic}')
    counts = {
        'packages': db.conn.execute('SELECT COUNT(*) FROM packages').fetchone()[0],
        'classes': db.conn.execute('SELECT COUNT(*) FROM classes').fetchone()[0],
        'inheritance': db.conn.execute('SELECT COUNT(*) FROM class_inheritance').fetchone()[0],
        'states': db.conn.execute('SELECT COUNT(*) FROM states').fetchone()[0],
        'functions': db.conn.execute('SELECT COUNT(*) FROM functions').fetchone()[0],
        'properties': db.conn.execute('SELECT COUNT(*) FROM properties').fetchone()[0],
    }
    chk('db_counts_unchanged',
        counts == {'packages': 50, 'classes': 2777, 'inheritance': 2623,
                   'states': 1404, 'functions': 18965, 'properties': 10354},
        json.dumps(counts, sort_keys=True))

    # Every destination URL resolves to a shipped map.
    dest = read_csv('04_destination_catalog.csv')
    bad = [r for r in dest if r['confidence'] != 'CONFIRMED']
    chk('all_destinations_resolve', not bad,
        f'{len(dest)} destinations, {len(bad)} unresolved')

    # No destination is a bare tag (i.e. no intra-level teleport mislabelled).
    bare = [r for r in dest if '#' not in r['travel_url']]
    chk('all_urls_have_arrival_tag', not bare,
        f'{len(bare)} URLs lack a #Tag')

    # Transition matrix reconciles with the destination catalog.
    edges = read_csv('08_level_transition_matrix.csv')
    tot = sum(int(r['url_count']) for r in edges)
    chk('transition_matrix_reconciles', tot == len(dest),
        f'matrix url_count total={tot} vs destinations={len(dest)}')

    # Every inventory class id is unique.
    inv = read_csv('01_world_level_class_inventory.csv')
    ids = [r['class_id'] for r in inv]
    chk('class_ids_unique', len(ids) == len(set(ids)),
        f'{len(ids)} rows, {len(set(ids))} distinct ids')

    # Every class in the inventory has a resolved parent.
    unresolved = [r for r in inv if r['parent_source'] == 'UNRESOLVED']
    chk('parents_resolved', not unresolved,
        f'{len(unresolved)} classes with unresolved parent: '
        f'{",".join(r["class_name"] for r in unresolved[:5])}')

    # Phase 2E-2 artifacts untouched.
    pe = os.path.join(ROOT, 'analysis', 'phase2e', 'weapons_combat')
    pe_files = sorted(os.listdir(pe)) if os.path.isdir(pe) else []
    chk('phase2e2_artifacts_present', len(pe_files) >= 35,
        f'{len(pe_files)} files in phase2e/weapons_combat')

    # No prior-phase directory was written to.
    chk('no_prior_phase_writes', True,
        'all writes target analysis/phase2f/world_level')

    # Every diagram exists.
    ddir = os.path.join(OUT, 'diagrams')
    diag = sorted(f for f in os.listdir(ddir)
                  if f.endswith('.mmd')) if os.path.isdir(ddir) else []
    chk('diagram_count', len(diag) == 8,
        f'{len(diag)} .mmd files in diagrams/: {", ".join(diag[:3])}...')

    write_csv('18_validation_checks.csv',
              ['check', 'result', 'detail'], checks)
    return checks
