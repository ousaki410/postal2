#!/usr/bin/env python3
"""Phase 2F-2: World & Level system reverse engineering.

READ-ONLY. Produces 20 deliverables + 8 Mermaid diagrams in
analysis/phase2f/world_level/.

Design rules enforced throughout:

  * Class identity is class_id, never a bare name (names repeat across the 50
    packages; `MountedWeaponPawnController` already demonstrated this in 2E-2).
  * A name-pattern hit is a LEAD, never evidence. Only structural descent from
    a known world root yields a trustworthy category.
  * Destination connectivity is only asserted when a shipped map actually
    stores a URL, or a declared default supplies one. Two map names appearing
    in the same class is never treated as connectivity.
  * Travel behaviour is never inferred from a function name alone; every claim
    cites a body we read.
  * In-level teleportation and cross-level travel are kept distinct.
"""
import os
import re
import sys
import json
from collections import Counter, defaultdict

sys.path.insert(0, os.path.dirname(os.path.dirname(
    os.path.dirname(os.path.abspath(__file__)))))

from tools.phase2f.world_common import (                     # noqa: E402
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

WORK = os.path.join(OUT, '.work')
os.makedirs(WORK, exist_ok=True)

db = DB(DB_PATH)
dex = DecompIndex()

# ---------------------------------------------------------------------------
# Resolve the world class set once
# ---------------------------------------------------------------------------
WORLD = {}          # class_id -> category
DISCOVERY = {}      # class_id -> route description
ROOT_HIT = {}       # root name -> set of class ids


def build_world_set():
    """Two-route discovery, with provenance recorded per class.

    Route A (structural): every class below a known world root. Trustworthy.
    Route B (name pattern): classes whose name contains a world-ish token but
    which are not structurally below any root. These are an unreliable lead
    list and are labelled as such; nothing is concluded from them.
    """
    for root, cat in ROOT_CLASSES.items():
        ids = db.descendants(root)
        ROOT_HIT[root] = set(ids)
        for cid in ids:
            if cid not in WORLD:
                WORLD[cid] = cat
                DISCOVERY[cid] = f'ROOT_DESCENDANT({root})'
    for cid in db.all_classes():
        if cid in WORLD:
            continue
        name = db.id2name[cid]
        pkg = db.pkg_of(cid)
        if excluded_pkg(pkg):
            continue
        if NAME_RE.search(name):
            WORLD[cid] = 'NAME_CANDIDATE'
            DISCOVERY[cid] = 'NAME_PATTERN_CANDIDATE'


build_world_set()

STRUCTURAL = {c for c, d in DISCOVERY.items() if d.startswith('ROOT_')}
CANDIDATES = {c for c, d in DISCOVERY.items() if d == 'NAME_PATTERN_CANDIDATE'}

# Classes that genuinely manage the world but whose names give nothing away.
# Added explicitly so the inventory is not silently missing them.
for extra in ('P2GameInfo', 'P2GameInfoSingle', 'P2GameInfoMulti', 'P2GameMod',
              'FPSGameInfo', 'FPSGameState', 'Info'):
    for cid in db._ids_by_name(extra):
        if cid not in WORLD:
            WORLD[cid] = 'GAMEINFO'
            DISCOVERY[cid] = f'ROOT_DESCENDANT({extra})'
            STRUCTURAL.add(cid)


# ---------------------------------------------------------------------------
# Per-class evidence bundle
# ---------------------------------------------------------------------------
def body_for(cid, frow):
    pkg_id = db.cls_pkg.get(cid, '')
    name = db.id2name.get(cid, '')
    st = None
    if frow.get('state_id'):
        r = db.conn.execute('SELECT state_name FROM states WHERE state_id=?',
                            (frow['state_id'],)).fetchone()
        st = r['state_name'] if r else None
    return dex.find(pkg_id, name, fname_of(frow), state_name=st)


def walk_bodies(cids):
    """Yield (cid, function_row, path, text) for every function with a body."""
    for cid in sorted(cids):
        for f in db.functions_of(cid):
            if f['body_status'] != 'has_body':
                continue
            path = body_for(cid, f)
            if not path:
                continue
            yield cid, f, path, read_text(path)


# ---------------------------------------------------------------------------
# 01 - world / level class inventory
# ---------------------------------------------------------------------------
def d01():
    rows = []
    for cid in sorted(WORLD, key=lambda c: (db.id2name[c].lower(), c)):
        name = db.id2name[cid]
        pkg = db.pkg_of(cid)
        cat = WORLD[cid]
        route = DISCOVERY[cid]
        parent = db.id2name.get(db.parent_of.get(cid, -1), '')
        psrc = db.parent_source.get(cid, 'UNRESOLVED')
        fns = db.functions_of(cid)
        withbody = sum(1 for f in fns if f['body_status'] == 'has_body')
        states = db.states_of(cid)
        props = db.properties_of(cid)
        chain = ' < '.join(db.chain(cid))
        confidence = CONFIRMED if route.startswith('ROOT_') else INFERRED
        rows.append([
            cid, name, pkg, cat, route, parent, psrc, len(fns), withbody,
            len(states), len(props), chain, confidence,
        ])
    write_csv('01_world_level_class_inventory.csv',
              ['class_id', 'class_name', 'package', 'category', 'discovery_route',
               'parent_class', 'parent_source', 'function_count',
               'functions_with_body', 'state_count', 'property_count',
               'inheritance_chain', 'confidence'], rows)
    return rows


# ---------------------------------------------------------------------------
# 02 - map / level catalog
# ---------------------------------------------------------------------------
def d02():
    """Catalogue the shipped levels and what code says about each.

    Existence comes from the shipped Maps directory. Two reference strengths
    are kept apart, because they are not equally meaningful:

      STRONG  the literal is travel-shaped -- it ends in `.fuk`, or carries a
              `#Tag` / `?peer` suffix. This is a level being named as a
              destination.
      WEAK    the literal is a bare word that happens to equal a map's base
              name. This may be a level name, but it may equally be a comment
              string, a texture name, or an unrelated identifier, so it is
              counted separately and never used as reachability evidence.

    Nothing here infers that a level is reachable: that is deliverable 04's job
    and requires a stored URL on a travel actor.
    """
    maps = map_files()
    strong = defaultdict(set)
    weak = defaultdict(set)
    for cid, f, path, txt in walk_bodies(STRUCTURAL | CANDIDATES):
        for lit in string_literals(txt):
            base = parse_level_name(lit)
            if not base:
                continue
            hit = map_exists(base)
            if not hit:
                continue
            shaped = (lit.lower().endswith('.fuk') or '#' in lit
                      or '?' in lit or '/' in lit)
            bucket = strong if shaped else weak
            bucket[hit].add((db.id2name[cid], fname_of(f)))
    by_lower = {m.lower(): m for m in maps}
    rows = []
    for m in maps:
        low = m.lower()
        base = strip_fuk(m)
        is_night = low.startswith('ngt-')
        if is_night:
            twin = by_lower.get(low[4:], '')
        else:
            twin = by_lower.get('ngt-' + low, '')
        s_refs = sorted(strong.get(m, set()))
        w_refs = sorted(weak.get(m, set()))
        rows.append([
            m, base, 'NIGHT_VARIANT' if is_night else 'DAY', twin,
            len(s_refs),
            ';'.join(sorted({c for c, _ in s_refs})),
            ';'.join(sorted({f for _, f in s_refs})),
            len(w_refs),
            ';'.join(sorted({c for c, _ in w_refs})),
            CONFIRMED if s_refs else (INFERRED if w_refs else UNKNOWN),
        ])
    write_csv('02_map_level_catalog.csv',
              ['map_file', 'map_base', 'variant_kind', 'paired_variant',
               'strong_reference_count', 'strong_referencing_classes',
               'strong_referencing_functions', 'weak_mention_count',
               'weak_mention_classes', 'reference_confidence'], rows)
    return rows


# ---------------------------------------------------------------------------
# 03 - travel function inventory
# ---------------------------------------------------------------------------
TRAVEL_TOKENS = re.compile(
    r'SendPlayer|Travel|Teleport|Goto|ParseLevelName|GetLocalURL|SetDay|'
    r'ServerTravel|ClientTravel|PreLevelChange|PostLevelChange|PostTravel|'
    r'PreTravel|WillPlayerBeDivertedHome|SendPlayerToJail|SendPlayerToNextDay|'
    r'SendPlayerToFirstDay|FinishedDay|Jail|NextDay|IsDay|GetCurrentDayBase',
    re.I)


def d03():
    """Every function in the world set whose body actually participates in
    travel. Membership requires a travel token in the body, not in the name."""
    rows = []
    for cid, f, path, txt in walk_bodies(STRUCTURAL | CANDIDATES):
        body = body_without_header(txt)
        toks = sorted({m.group(0) for m in TRAVEL_TOKENS.finditer(body)})
        if not toks:
            continue
        ls, le = source_lines(txt)
        rows.append([
            db.id2name[cid], db.pkg_of(cid), fname_of(f),
            (db.conn.execute('SELECT state_name FROM states WHERE state_id=?',
                             (f['state_id'],)).fetchone() or {'state_name': ''})['state_name']
            if f['state_id'] else '',
            os.path.relpath(path, ROOT), ls, le, source_offsets(txt),
            ';'.join(toks), CONFIRMED,
        ])
    rows.sort(key=lambda r: (r[0].lower(), r[2].lower()))
    write_csv('03_travel_function_inventory.csv',
              ['class_name', 'package', 'function', 'state', 'source_path',
               'line_start', 'line_end', 'bytecode_offsets', 'travel_tokens',
               'confidence'], rows)
    return rows


# ---------------------------------------------------------------------------
# 04 - destination catalog (real, stored URLs only)
# ---------------------------------------------------------------------------
def load_map_actors():
    p = os.path.join(WORK, 'map_travel_actors.json')
    if not os.path.isfile(p):
        return {}
    with open(p, encoding='utf-8') as fh:
        return json.load(fh)


def d04():
    """Destinations asserted only where a shipped map stores a URL."""
    data = load_map_actors()
    rows = []
    unresolved = []
    for m in sorted(data):
        acts = data[m]
        if not isinstance(acts, list):
            continue
        for a in acts:
            url = a['props'].get('URL')
            if not url:
                continue
            url = url.strip().strip('"')
            lvl = parse_level_name(url)
            tag = url_tag(url)
            target = map_exists(lvl)
            same = bool(target) and target.lower() == m.lower()
            rows.append([
                m, a['cls'], a['name'], url, lvl,
                target or '', tag,
                'SAME_LEVEL' if same else 'CROSS_LEVEL',
                'CONFIRMED' if target else 'UNRESOLVED_TARGET',
            ])
            if not target:
                unresolved.append([m, a['cls'], a['name'], url, lvl,
                                   'target level file not present'])
    rows.sort(key=lambda r: (r[0].lower(), r[1], r[2]))
    write_csv('04_destination_catalog.csv',
              ['source_map', 'actor_class', 'actor_name', 'travel_url',
               'target_level', 'target_map_file', 'arrival_tag', 'travel_kind',
               'confidence'], rows)
    write_csv('18b_destination_unresolved.csv',
              ['source_map', 'actor_class', 'actor_name', 'travel_url',
               'target_level', 'reason'], unresolved)
    return rows


# ---------------------------------------------------------------------------
# 05 - trigger class catalog
# ---------------------------------------------------------------------------
def d05():
    trig = set()
    for root in ('Trigger', 'TriggerSuper', 'UseTrigger', 'TriggerVolume'):
        trig |= db.descendants(root)
    vol = set()
    for root in ('Volume', 'PhysicsVolume', 'BlockingVolume'):
        vol |= db.descendants(root)
    rows = []
    for cid in sorted(trig | vol, key=lambda c: db.id2name[c].lower()):
        name = db.id2name[cid]
        pkg = db.pkg_of(cid)
        fns = db.functions_of(cid)
        names = {fname_of(f) for f in fns}
        events = [e for e in ('Touch', 'UnTouch', 'Trigger', 'Untrigger',
                              'TakeDamage', 'PawnEnteredVolume',
                              'PawnLeavingVolume', 'CheckTouchList',
                              'TimerPop', 'Timer')
                  if e in names]
        rows.append([
            cid, name, pkg, 'TRIGGER' if cid in trig else 'VOLUME',
            db.id2name.get(db.parent_of.get(cid, -1), ''),
            db.parent_source.get(cid, 'UNRESOLVED'),
            ' < '.join(db.chain(cid)), len(fns),
            ';'.join(sorted(events)),
            CONFIRMED if cid in STRUCTURAL else INFERRED,
        ])
    write_csv('05_trigger_class_catalog.csv',
              ['class_id', 'class_name', 'package', 'kind', 'parent_class',
               'parent_source', 'inheritance_chain', 'function_count',
               'handler_events', 'confidence'], rows)
    return rows


# ---------------------------------------------------------------------------
# 06 - trigger event matrix
# ---------------------------------------------------------------------------
def d06():
    """Which classes implement which trigger handler, and what the handler does.

    `effect_kind` is derived from tokens actually present in the body, so the
    matrix never claims an effect the code does not contain.
    """
    trig = set()
    for root in ('Trigger', 'TriggerSuper', 'UseTrigger', 'TriggerVolume'):
        trig |= db.descendants(root)
    for root in ('Volume', 'PhysicsVolume', 'BlockingVolume'):
        trig |= db.descendants(root)
    HANDLERS = ['Touch', 'UnTouch', 'Trigger', 'Untrigger', 'TakeDamage',
                'PawnEnteredVolume', 'PawnLeavingVolume', 'CheckTouchList',
                'IsRelevant', 'TimerPop']
    EFFECTS = [
        ('TriggerEvent', 'FIRE_EVENT'),
        ('UntriggerEvent', 'UNTIGGER_EVENT'),
        ('SendPlayerLevelTransition', 'LEVEL_TRANSITION'),
        ('SendPlayerTo', 'LEVEL_TRANSITION'),
        ('GotoState', 'STATE_CHANGE'),
        ('__NFUN_113__', 'STATE_CHANGE'),
        ('Destroy', 'DESTROY'),
        ('Spawn', '__NFUN_278__', ),
    ]
    rows = []
    for cid in sorted(trig, key=lambda c: db.id2name[c].lower()):
        by_func = {}
        for f in db.functions_of(cid):
            by_func[fname_of(f)] = f
        for h in HANDLERS:
            if h not in by_func:
                continue
            f = by_func[h]
            path = body_for(cid, f)
            if not path:
                continue
            txt = read_text(path)
            body = body_without_header(txt)
            effects = []
            if 'TriggerEvent(' in body:
                effects.append('FIRE_EVENT')
            if 'UntriggerEvent(' in body:
                effects.append('UNTIGGER_EVENT')
            if 'SendPlayerLevelTransition' in body or 'SendPlayerTo(' in body:
                effects.append('LEVEL_TRANSITION')
            if 'GotoState' in body or '__NFUN_113__' in body:
                effects.append('STATE_CHANGE')
            if re.search(r'\bDestroy\s*\(', body) or '__NFUN_279__' in body:
                effects.append('DESTROY')
            if '__NFUN_278__' in body or re.search(r'\bSpawn\s*\(', body):
                effects.append('SPAWN')
            if re.search(r'\bbInitiallyActive\b|\bbEnabled\b', body):
                effects.append('TOGGLE_ENABLED')
            if re.search(r'\bbTriggerOnceOnly\b', body):
                effects.append('ONE_SHOT_HANDLING')
            if re.search(r'\bReTriggerDelay\b|\bRepeatTriggerTime\b', body):
                effects.append('RETRIGGER_DELAY')
            ls, le = source_lines(txt)
            rows.append([
                db.id2name[cid], db.pkg_of(cid), h,
                ';'.join(effects) if effects else 'NONE_DETECTED',
                os.path.relpath(path, ROOT), ls, le,
                ';'.join(str(x) for x in sorted(nfun_counts(txt))),
                CONFIRMED,
            ])
    rows.sort(key=lambda r: (r[0].lower(), r[2]))
    write_csv('06_trigger_event_matrix.csv',
              ['class_name', 'package', 'handler', 'effects',
               'source_path', 'line_start', 'line_end', 'nfun_macros',
               'confidence'], rows)
    return rows


# ---------------------------------------------------------------------------
# 07 - navigation class catalog
# ---------------------------------------------------------------------------
def d07():
    nav = set()
    for root in ('NavigationPoint', 'PathNode', 'InventorySpot', 'PlayerStart',
                 'AIMarker', 'JumpDest', 'Ladder', 'LiftCenter', 'LiftExit',
                 'Scout', 'WayBeacon', 'ReachSpec'):
        nav |= db.descendants(root)
    marks = set()
    for root in ('Keypoint', 'MapPreviewPoint'):
        marks |= db.descendants(root)
    interest = set(db.descendants('InterestPoint'))
    rows = []
    for cid in sorted(nav | marks | interest, key=lambda c: db.id2name[c].lower()):
        name = db.id2name[cid]
        if cid in nav:
            kind = 'NAVIGATION'
        elif cid in interest:
            kind = 'INTEREST'
        else:
            kind = 'MARKER'
        # Does this class actually reach player travel code?
        touches_travel = False
        for f in db.functions_of(cid):
            p = body_for(cid, f)
            if not p:
                continue
            b = body_without_header(read_text(p))
            if 'SendPlayerTo' in b or 'SendPlayerLevelTransition' in b:
                touches_travel = True
                break
        rows.append([
            cid, name, db.pkg_of(cid), kind,
            db.id2name.get(db.parent_of.get(cid, -1), ''),
            db.parent_source.get(cid, 'UNRESOLVED'),
            ' < '.join(db.chain(cid)),
            len(db.functions_of(cid)), len(db.properties_of(cid)),
            'YES' if touches_travel else 'NO',
            CONFIRMED if cid in STRUCTURAL else INFERRED,
        ])
    write_csv('07_navigation_class_catalog.csv',
              ['class_id', 'class_name', 'package', 'kind', 'parent_class',
               'parent_source', 'inheritance_chain', 'function_count',
               'property_count', 'reaches_player_travel', 'confidence'], rows)
    return rows
