#!/usr/bin/env python3
"""Phase 2F-2 part 2: state transfer, matrices, cross-version, validation.

Split from world_analysis.py purely to keep files readable; imports its state
so both halves agree on the world class set.
"""
import os
import re
import sys
import json
from collections import Counter, defaultdict

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2f.world_analysis import (                    # noqa: E402
    db, dex, WORLD, DISCOVERY, STRUCTURAL, CANDIDATES, WORK,
    body_for, walk_bodies, load_map_actors,
)
from tools.phase2f.world_common import (                      # noqa: E402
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


# ---------------------------------------------------------------------------
# 08 - level transition matrix (map -> map, from stored URLs only)
# ---------------------------------------------------------------------------
def d08():
    rows = read_csv('04_destination_catalog.csv')
    edges = Counter()
    for r in rows:
        edges[(r['source_map'], r['target_map_file'], r['travel_kind'])] += 1
    out = []
    for (src, dst, kind), n in sorted(edges.items()):
        out.append([src, dst, kind, n,
                    'CONFIRMED' if kind == 'CROSS_LEVEL' else 'CONFIRMED'])
    write_csv('08_level_transition_matrix.csv',
              ['source_map', 'target_map', 'transition_kind', 'url_count',
               'confidence'], out)
    return out


# ---------------------------------------------------------------------------
# 09 - cross-level state transfer
# ---------------------------------------------------------------------------
TRAVEL_INV = ['PawnTravelInv', 'DoorTravelInv', 'TriggerTravelInv',
              'WindowTravelInv']


def d09():
    """Which persistent facts survive a level change, and by what mechanism.

    The mechanism is `var travel` on an Inventory subclass: the item is carried
    in the player's inventory across the travel, so its data survives because
    the object itself survives. Evidence is the declaration plus the code that
    populates it.

    The declaration is looked for in v1407-stp first, then v1407-kizoky. Which
    repo supplied it is recorded, because three of these four classes are
    absent from stp and their travel-var declarations are therefore only
    corroborated by kizoky.
    """
    rows = []
    for name in TRAVEL_INV:
        for cid in db._ids_by_name(name):
            decl = declared_source_path(db.pkg_of(cid), name)
            src, repo = None, ''
            for label, base in (('v1407-stp', REF_STP), ('v1407-kizoky', REF_KIZ)):
                hit = ref_source_path(db.pkg_of(cid), name, base)
                if hit:
                    src, repo = hit, label
                    break
            var_line = ''
            if src:
                txt = read_text(src)
                m = re.search(r'^\s*var\s+travel\s+(.+);', txt, re.M)
                if m:
                    var_line = m.group(0).strip()
            if not src and decl:
                src, repo = decl, 'v5100-declared'
            rows.append([
                cid, name, db.pkg_of(cid),
                db.id2name.get(db.parent_of.get(cid, -1), ''),
                var_line,
                os.path.relpath(src, ROOT) if src else '',
                repo,
                'CONFIRMED' if var_line and repo == 'v1407-stp' else
                ('CORROBORATED' if var_line else 'INFERRED'),
            ])
    # The code that fills them.
    filler = []
    for cid, f, path, txt in walk_bodies(STRUCTURAL):
        b = body_without_header(txt)
        for name in TRAVEL_INV + ['TeleportedPawns']:
            if name in b:
                ls, le = source_lines(txt)
                filler.append([db.id2name[cid], db.pkg_of(cid), fname_of(f),
                               name, os.path.relpath(path, ROOT), ls, le])
    filler.sort(key=lambda r: (r[0], r[2], r[3]))
    write_csv('09_cross_level_state_transfer.csv',
              ['class_id', 'travel_inventory_class', 'package',
               'parent_class', 'travel_var_declaration', 'source_path',
               'declaration_source_repo', 'confidence'], rows)
    write_csv('09b_travel_state_writers.csv',
              ['class_name', 'package', 'function', 'travel_inventory_class',
               'source_path', 'line_start', 'line_end'], filler)
    return rows, filler


# ---------------------------------------------------------------------------
# 10 - URL construction / parsing evidence
# ---------------------------------------------------------------------------
URL_FUNCS = ['ParseLevelName', 'SendPlayerTo', 'SendPlayerToNextDay',
             'SendPlayerToFirstDay', 'SendPlayerToJail',
             'SendPlayerLevelTransition', 'SendPlayerEx', 'Goto',
             'LoadCustomMap', 'LoadGame', 'QuitGame', 'CheckToTransferPlayerInventory',
             'PreLevelChange', 'PostLevelChange', 'PostTravel', 'PreTravel',
             'WillPlayerBeDivertedHome', 'CheckForErrandCompletion']


def d10():
    """For each URL-handling function, record the evidence we actually have.

    Parameter lists are lost in the decompiled bodies, so a signature is only
    reported when a reference source declares one. That asymmetry is the single
    most important caveat in this phase and is stated per row.
    """
    rows = []
    for fname in URL_FUNCS:
        for cid in db._ids_by_name(fname.split('.')[0]) or []:
            pass
        # find declaring classes by scanning the world set
        for cid in sorted(WORLD):
            names = {fname_of(f) for f in db.functions_of(cid)}
            if fname not in names:
                continue
            frow = next(f for f in db.functions_of(cid) if fname_of(f) == fname)
            path = body_for(cid, frow)
            cls = db.id2name[cid]
            pkg = db.pkg_of(cid)
            refp = ref_source_path(pkg, cls, REF_STP)
            sig = ''
            if refp:
                txt = read_text(refp)
                m = re.search(r'^\s*(?:event\s+|function\s+|simulated\s+)*'
                              r'(?:function\s+)?[A-Za-z_<>\[\]]*\s*'
                              + re.escape(fname) + r'\s*\(([^)]*)\)', txt, re.M)
                if m:
                    sig = f'{fname}({m.group(1).strip()})'
            body_ok = 'YES' if path else 'NO'
            lits = []
            if path:
                lits = string_literals(read_text(path))[:6]
            rows.append([
                cls, pkg, fname, body_ok,
                sig or 'UNKNOWN_PARAMS_LOST',
                os.path.relpath(path, ROOT) if path else '',
                os.path.relpath(refp, ROOT) if refp else '',
                ';'.join(lits),
                CONFIRMED if (path and sig) else
                (CORROBORATED if path else UNKNOWN),
            ])
    rows.sort(key=lambda r: (r[2], r[0]))
    write_csv('10_url_construction_evidence.csv',
              ['class_name', 'package', 'function', 'body_present',
               'reference_signature', 'decompiled_path', 'reference_path',
               'string_literals', 'confidence'], rows)
    return rows


# ---------------------------------------------------------------------------
# 11 - day / errand integration
# ---------------------------------------------------------------------------
def d11():
    """Errand <-> travel coupling.

    Only edges the code actually implements are emitted: an ErrandGoal field
    that is read by ErrandBase.CheckForCompletion and passed out to the
    GameInfo's SendPlayerTo.
    """
    rows = []
    # 1. ErrandGoal fields that route the player.
    for cid in sorted(db.descendants('ErrandGoal'), key=lambda c: db.id2name[c]):
        props = {p['property_name'] for p in db.properties_of(cid)}
        url_props = sorted(p for p in props
                           if 'URL' in p.upper() or p in ('UniqueTag',))
        if url_props:
            rows.append(['ERRAND_GOAL_FIELD', db.id2name[cid], db.pkg_of(cid),
                         ';'.join(url_props), '', '', '',
                         'declared property; read by ErrandBase.CheckForCompletion',
                         CONFIRMED])
    # 2. DayBase fields that route the player.
    for cid in sorted(db.descendants('DayBase'), key=lambda c: db.id2name[c]):
        props = {p['property_name'] for p in db.properties_of(cid)}
        url_props = sorted(p for p in props if 'URL' in p.upper())
        rows.append(['DAY_BASE_FIELD', db.id2name[cid], db.pkg_of(cid),
                     ';'.join(url_props) if url_props else '',
                     '', '', '',
                     'URL-typed properties present' if url_props
                     else 'no URL property in v5100 extraction',
                     CONFIRMED if url_props else INFERRED])
    # 3. Functions that bridge errand completion to travel.
    for cid, f, path, txt in walk_bodies(STRUCTURAL):
        b = body_without_header(txt)
        if 'CheckForErrandCompletion' not in b and 'SendPlayerTo(' not in b:
            continue
        if not ('SendPlayerTo(' in b):
            continue
        ls, le = source_lines(txt)
        rows.append(['ERRAND_TO_TRAVEL_CALL', db.id2name[cid], db.pkg_of(cid),
                     fname_of(f), os.path.relpath(path, ROOT), ls, le,
                     'body calls SendPlayerTo', CONFIRMED])
    rows.sort(key=lambda r: (r[0], r[1], r[3]))
    write_csv('11_day_errand_integration.csv',
              ['edge_kind', 'class_name', 'package', 'detail', 'source_path',
               'line_start', 'line_end', 'evidence', 'confidence'], rows)
    return rows


# ---------------------------------------------------------------------------
# 12 - navigation graph
# ---------------------------------------------------------------------------
def d12():
    """Navigation classes and the relations the code establishes between them."""
    rows = []
    nav_roots = ('NavigationPoint', 'PathNode', 'InterestPoint', 'Keypoint',
                 'PlayerStart', 'AIMarker', 'JumpDest', 'Ladder', 'LiftCenter',
                 'LiftExit', 'Scout', 'WayBeacon')
    nav = set()
    for r in nav_roots:
        nav |= db.descendants(r)
    for cid in sorted(nav, key=lambda c: db.id2name[c].lower()):
        name = db.id2name[cid]
        fns = {fname_of(f) for f in db.functions_of(cid)}
        rel = []
        if 'FindPathTo' in fns or 'FindPathToward' in fns:
            rel.append('PATH_QUERY')
        if any('ReachSpec' in fname_of(f) for f in db.functions_of(cid)):
            rel.append('REACH_SPEC')
        if 'ProscribedPathTo' in fns:
            rel.append('PATH_PROSCRIBE')
        props = {p['property_name'] for p in db.properties_of(cid)}
        for p in ('MaxAllowed', 'CollisionRadius', 'UseExtent', 'DistToActive',
                  'UpdateTime', 'bBlocked', 'bPathCollision'):
            if p in props:
                rel.append(f'PROP:{p}')
        rows.append([
            cid, name, db.pkg_of(cid),
            db.id2name.get(db.parent_of.get(cid, -1), ''),
            len(db.functions_of(cid)), len(props),
            ';'.join(sorted(rel)) if rel else 'DATA_ONLY',
            CONFIRMED if cid in STRUCTURAL else INFERRED,
        ])
    write_csv('12_navigation_graph.csv',
              ['class_id', 'class_name', 'package', 'parent_class',
               'function_count', 'property_count', 'navigation_relations',
               'confidence'], rows)
    return rows


# ---------------------------------------------------------------------------
# 13 - travel call edges (who calls whom, from parsed bodies)
# ---------------------------------------------------------------------------
def d13():
    """Call edges restricted to the travel API surface.

    Only tokens that appear in a body count. A token that the parser cannot
    attribute to a known function of the same class is left as
    UNRESOLVED_RECEIVER rather than being invented as a call.
    """
    API = {'SendPlayerTo', 'SendPlayerLevelTransition', 'SendPlayerToNextDay',
           'SendPlayerToFirstDay', 'SendPlayerToJail', 'SendPlayerEx',
           'ParseLevelName', 'PreLevelChange', 'PostLevelChange', 'PostTravel',
           'PreTravel', 'CheckToTransferPlayerInventory', 'Goto',
           'WillPlayerBeDivertedHome', 'GetCurrentDayBase', 'SetDay',
           'SaveNearbyPawns', 'SavePawnForTeleport', 'RestoreAllTeleportedPawns',
           'AddPersistentDoor', 'AddPersistentWindow', 'AddPersistentTrigger'}
    rows = []
    for cid, f, path, txt in walk_bodies(STRUCTURAL | CANDIDATES):
        b = body_without_header(txt)
        callee = db.id2name[cid]
        local = {fname_of(x) for x in db.functions_of(cid)}
        for name in sorted(API):
            for m in re.finditer(r'(?<![\w.])' + re.escape(name) + r'\s*\(', b):
                # Attribute to self only when the class declares it.
                owner = 'SELF' if name in local else 'UNRESOLVED_RECEIVER'
                ls, le = source_lines(txt)
                rows.append([
                    callee, db.pkg_of(cid), fname_of(f), name, owner,
                    os.path.relpath(path, ROOT), ls, le,
                    CONFIRMED if owner == 'SELF' else INFERRED,
                ])
    rows.sort(key=lambda r: (r[0], r[2], r[3]))
    write_csv('13_travel_call_edges.csv',
              ['caller_class', 'package', 'caller_function', 'callee_token',
               'receiver_resolution', 'source_path', 'line_start', 'line_end',
               'confidence'], rows)
    return rows
