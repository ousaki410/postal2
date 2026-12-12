#!/usr/bin/env python3
"""Phase 2F-2: World, Map, Level, Travel and Trigger system reverse engineering.

READ-ONLY analysis. Does not modify database/postal2_reverse.sqlite3, game
packages, reference repositories, or any Phase 2E / Phase 2F-1 artifact.

Outputs 20 deliverables + 8 Mermaid diagrams in
analysis/phase2f/world_level/.
"""
import os
import re
import csv
import json
import sqlite3
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DB_PATH = os.path.join(ROOT, 'database', 'postal2_reverse.sqlite3')
DECOMP = os.path.join(ROOT, 'decompiled_functions')
DECLARED = os.path.join(ROOT, 'decompiled')
REF_STP = os.path.join(ROOT, 'ref', 'v1407-stp')
REF_KIZ = os.path.join(ROOT, 'ref', 'v1407-kizoky')
GAME = os.path.join(ROOT, 'game', 'POSTAL 2')
OUT = os.path.join(ROOT, 'analysis', 'phase2f', 'world_level')
os.makedirs(OUT, exist_ok=True)

CONFIRMED = 'CONFIRMED'
CORROBORATED = 'CORROBORATED'
INFERRED = 'INFERRED'
UNKNOWN = 'UNKNOWN'

# ---------------------------------------------------------------------------
# World-domain roots, keyed by class name. Category drives Part 2's hierarchy.
# Only structural roots are listed here; descendants are discovered by walking
# the resolved parent graph, never by guessing from names.
# ---------------------------------------------------------------------------
ROOT_CLASSES = {
    # Game / level management
    'GameInfo': 'GAMEINFO',
    'LevelInfo': 'LEVELINFO',
    'RevLevelInfo': 'LEVELINFO',
    'LevelSummary': 'LEVELINFO',
    'GameEngine': 'GAMEINFO',
    'LevelLoadingView': 'LEVELINFO',
    # Persistent state
    'GameState': 'GAMESTATE',
    'GameReplicationInfo': 'GAMESTATE',
    # Travel
    'Teleporter': 'TRAVEL',
    'TravelInv': 'TRAVEL_INV',
    'Telemarketer': 'TRAVEL_ANCHOR',
    # Triggers and volumes
    'Trigger': 'TRIGGER',
    'TriggerSuper': 'TRIGGER',
    'UseTrigger': 'TRIGGER',
    'TriggerVolume': 'TRIGGER_VOLUME',
    'PhysicsVolume': 'VOLUME',
    'Volume': 'VOLUME',
    'BlockingVolume': 'VOLUME',
    # Navigation and markers
    'NavigationPoint': 'NAVIGATION',
    'Keypoint': 'MARKER',
    'InterestPoint': 'INTEREST',
    'PathNode': 'NAVIGATION',
    'InventorySpot': 'NAVIGATION',
    'PlayerStart': 'SPAWN',
    'AIMarker': 'NAVIGATION',
    'JumpDest': 'NAVIGATION',
    'Ladder': 'NAVIGATION',
    'LiftCenter': 'NAVIGATION',
    'LiftExit': 'NAVIGATION',
    'Scout': 'NAVIGATION',
    'WayBeacon': 'NAVIGATION',
    'MapPreviewPoint': 'MARKER',
    'ReachSpec': 'NAVIGATION',
    # Day / errand data
    'DayBase': 'DAY',
    'ErrandBase': 'ERRAND',
    'ErrandGoal': 'ERRAND_GOAL',
    # Map UI
    'MapScreen': 'MAP_UI',
}

# Packages that are pure UI / engine plumbing: excluded from the name-pattern
# candidate sweep so the lead list stays about the game world.
EXCLUDE_PKGS = {'UWindow', 'UBrowser', 'UTBrowser', 'UDebugMenu', 'UTServerAdmin',
                'UWeb', 'IpDrv', 'UnrealEd', 'Editor'}

# Name tokens that suggest world/level responsibility. Used ONLY to build a
# lead list of unclassified candidates; a hit here is never evidence of
# behaviour.
NAME_TOKENS = [
    'map', 'level', 'travel', 'teleport', 'telepad', 'linkpad', 'trigger',
    'volume', 'nav', 'path', 'qpoint', 'spawn', 'stream', 'world', 'day',
    'zone', 'region', 'area', 'door', 'portal', 'location', 'district',
    'checkpoint', 'save', 'load', 'transition', 'dest', 'entrance', 'exit',
    'marker', 'point', 'start', 'errand',
]
NAME_RE = re.compile('|'.join(NAME_TOKENS), re.I)


def excluded_pkg(name):
    return name in EXCLUDE_PKGS


# ---------------------------------------------------------------------------
# Class declaration headers
# ---------------------------------------------------------------------------
CLASS_RE = re.compile(
    r'^\s*(?:native\s+)?(?:final\s+)?class\s+([A-Za-z_]\w*)\s*'
    r'(?:extends\s+([A-Za-z_]\w*))?', re.I | re.M)


def read_text(path):
    try:
        with open(path, encoding='utf-8', errors='replace') as fh:
            return fh.read()
    except OSError:
        return ''


def ref_source_path(pkg, cls, repo):
    """Locate a reference class source case-insensitively.

    UnrealScript identifiers are case-insensitive and the reference trees
    disagree with v5100 on capitalisation in places, so an exact-case lookup
    would silently report present classes as absent.
    """
    base = os.path.join(repo, pkg, 'Classes')
    if not os.path.isdir(base):
        return None
    exact = os.path.join(base, cls + '.uc')
    if os.path.isfile(exact):
        return exact
    want = (cls + '.uc').lower()
    for entry in os.listdir(base):
        if entry.lower() == want:
            return os.path.join(base, entry)
    return None


def declared_source_path(pkg, cls):
    """v5100 class-level source under decompiled/<pkgdir>/<Cls>.uc.

    Unlike decompiled_functions/, this tree keeps the `class X extends Y`
    header and the `defaultproperties` block, which is the only place v5100
    class defaults survive decompilation.
    """
    base = os.path.join(DECLARED, pkg)
    if not os.path.isdir(base):
        return None
    want = (cls + '.uc').lower()
    for entry in os.listdir(base):
        if entry.lower() == want:
            return os.path.join(base, entry)
    return None


# ---------------------------------------------------------------------------
# Decompiled function body index
# ---------------------------------------------------------------------------
class DecompIndex:
    """Index decompiled_functions/<pkgdir>/<Class>/<file>.uc."""

    def __init__(self):
        self.by_pkg_class = defaultdict(list)
        for pkgdir in os.listdir(DECOMP):
            pd = os.path.join(DECOMP, pkgdir)
            if not os.path.isdir(pd):
                continue
            for cls in os.listdir(pd):
                cd = os.path.join(pd, cls)
                if not os.path.isdir(cd):
                    continue
                for fn in sorted(os.listdir(cd)):
                    if fn.endswith('.uc'):
                        self.by_pkg_class[(pkgdir, cls)].append(
                            os.path.join(cd, fn))

    def find(self, pkg_id, class_name, func_name, state_name=None):
        cands = list(self.by_pkg_class.get((pkg_id, class_name), []))
        if not cands:
            for (p, c), v in self.by_pkg_class.items():
                if c == class_name:
                    cands.extend(v)
        if not cands:
            return None
        if state_name:
            want = f"{state_name}__{func_name}"
            for c in cands:
                b = os.path.basename(c)[:-3]
                if b == want or re.fullmatch(re.escape(want) + r'_\d+', b):
                    return c
        for c in cands:
            if os.path.basename(c)[:-3] == func_name:
                return c
        for c in cands:
            if re.fullmatch(re.escape(func_name) + r'(_\d+)?',
                            os.path.basename(c)[:-3]):
                return c
        return None


# ---------------------------------------------------------------------------
# Body parsing
# ---------------------------------------------------------------------------
DECL_RE = re.compile(
    r'^\s*(?:(?:native|final|static|simulated|latent|singular|reliable|'
    r'unreliable|iterator|private|protected|public|event|exec|noexport|'
    r'const)\s+)*(?:function|event|operator|preoperator|postoperator)\s+'
    r'(?:[\w<>\[\], .]+\s+)?([A-Za-z_]\w*)\s*\(', re.I | re.M)

NFUN_RE = re.compile(r'__NFUN_(\d+)__')
GOTO_RE = re.compile(r"GotoState(?:Save)?\s*\(\s*'([A-Za-z_]\w*)'\s*\)")
LIT_STR_RE = re.compile(r'"([^"\n]*)"')
LIT_NAME_RE = re.compile(r"'([A-Za-z_]\w*)'")


def extract_body(text):
    m = DECL_RE.search(text)
    if not m:
        return ''
    return text[m.start():]


def body_without_header(text):
    body = extract_body(text)
    m = DECL_RE.match(body)
    if m:
        body = body[m.end():]
    return body


def nfun_counts(text):
    """Count each __NFUN_nn__ macro used in a body."""
    return Counter(int(x) for x in NFUN_RE.findall(body_without_header(text)))


def string_literals(text):
    return LIT_STR_RE.findall(body_without_header(text))


def source_lines(text):
    m = re.search(r'^\s*(?:(?:native|final|static|simulated|latent|singular|'
                  r'reliable|unreliable|iterator|private|protected|public|'
                  r'event|exec|const)\s+)*(?:function|event|operator|'
                  r'preoperator|postoperator)\b', text, re.I | re.M)
    if not m:
        return '', ''
    start = text.count('\n', 0, m.start()) + 1
    brace = text.find('{', m.end())
    if brace < 0:
        return start, text.count('\n') + 1
    depth = 0
    for j in range(brace, len(text)):
        if text[j] == '{':
            depth += 1
        elif text[j] == '}':
            depth -= 1
            if depth == 0:
                return start, text.count('\n', 0, j) + 1
    return start, text.count('\n') + 1


def source_offsets(text):
    return '|'.join(re.findall(r'//\s*End:0x([0-9A-Fa-f]+)', text))


def defaultproperties(text):
    """Return the parsed defaultproperties block as (key, value) pairs."""
    m = re.search(r'defaultproperties\s*\{', text, re.I)
    if not m:
        return {}
    i = text.find('{', m.start())
    depth = 0
    for j in range(i, len(text)):
        if text[j] == '{':
            depth += 1
        elif text[j] == '}':
            depth -= 1
            if depth == 0:
                block = text[i + 1:j]
                break
    else:
        return {}
    out = {}
    for line in block.splitlines():
        line = line.strip()
        if not line or line.startswith('//'):
            continue
        mm = re.match(r'([A-Za-z_]\w*)\s*=\s*(.*)$', line)
        if mm:
            out.setdefault(mm.group(1), mm.group(2).strip())
    return out


# ---------------------------------------------------------------------------
# DB wrapper (read-only) with a three-source parent resolver
# ---------------------------------------------------------------------------
class DB:
    """Read-only view of the Phase 2D database.

    The database has no class_inheritance rows for 154 classes, and 136 of
    those are the entire Postal2Game package - which is where nearly every
    world/travel/trigger class lives. Parent links are therefore resolved from
    three sources in priority order and every resolved edge records which
    source produced it, so the report can state how much of the hierarchy is
    database-backed and how much is recovered from declarations.
    """

    def __init__(self, path):
        self.conn = sqlite3.connect('file:' + path + '?mode=ro', uri=True)
        self.conn.row_factory = sqlite3.Row
        self.pkg_name = {r['package_id']: r['internal_package_name']
                         for r in self.conn.execute(
                             'SELECT package_id, internal_package_name FROM packages')}
        self.id2name, self.cls_pkg, self.cls_path = {}, {}, {}
        for r in self.conn.execute(
                'SELECT class_id, class_name, package_id, full_path FROM classes'):
            self.id2name[r['class_id']] = r['class_name']
            self.cls_pkg[r['class_id']] = r['package_id']
            self.cls_path[r['class_id']] = r['full_path']
        self.name2ids = defaultdict(list)
        self.name2ids_ci = defaultdict(list)
        for cid, n in self.id2name.items():
            self.name2ids[n].append(cid)
            self.name2ids_ci[n.lower()].append(cid)

        # Source 1: the database itself.
        self.parent_of = {}
        self.parent_source = {}
        for r in self.conn.execute(
                'SELECT child_class_id, parent_class_id FROM class_inheritance'):
            if r['parent_class_id']:
                self.parent_of[r['child_class_id']] = r['parent_class_id']
                self.parent_source[r['child_class_id']] = 'DB'

        # Source 2: v5100 class declarations under decompiled/<pkg>/.
        self.decl_parent = {}
        for pkgdir in os.listdir(DECLARED):
            pd = os.path.join(DECLARED, pkgdir)
            if not os.path.isdir(pd):
                continue
            for fn in os.listdir(pd):
                if not fn.endswith('.uc'):
                    continue
                txt = read_text(os.path.join(pd, fn))
                m = CLASS_RE.search(txt)
                if m and m.group(2):
                    self.decl_parent.setdefault(
                        (m.group(1).lower(), pkgdir.lower()), m.group(2))

        # Source 3: the v1407 reference trees.
        self.ref_parent = {}
        for repo in (REF_STP, REF_KIZ):
            if not os.path.isdir(repo):
                continue
            for dp, dns, fns in os.walk(repo):
                if os.path.basename(dp) != 'Classes':
                    continue
                pkg = os.path.basename(os.path.dirname(dp))
                for fn in fns:
                    if not fn.endswith('.uc'):
                        continue
                    txt = read_text(os.path.join(dp, fn))
                    m = CLASS_RE.search(txt)
                    if m and m.group(2):
                        self.ref_parent.setdefault(
                            (m.group(1).lower(), pkg.lower()), m.group(2))

        # Fill gaps only; database data always wins.
        self.unresolved_parent = []
        for cid, name in self.id2name.items():
            if cid in self.parent_of:
                continue
            pkg = self.pkg_name.get(self.cls_pkg.get(cid, ''), '')
            key = (name.lower(), pkg.lower())
            rp = self.decl_parent.get(key)
            src = 'DECLARATION'
            if not rp:
                rp = self.ref_parent.get(key)
                src = 'REFERENCE'
            if not rp:
                self.unresolved_parent.append(cid)
                continue
            targets = self._ids_by_name(rp)
            if not targets:
                self.unresolved_parent.append(cid)
                continue
            same = [t for t in targets
                    if self.cls_pkg.get(t) == self.cls_pkg.get(cid)]
            self.parent_of[cid] = (same or targets)[0]
            self.parent_source[cid] = src

        self.children = defaultdict(list)
        for ch, pa in self.parent_of.items():
            self.children[pa].append(ch)

    def _ids_by_name(self, name):
        hits = self.name2ids.get(name)
        if hits:
            return hits
        return self.name2ids_ci.get((name or '').lower(), [])

    def pkg_of(self, cid):
        return self.pkg_name.get(self.cls_pkg.get(cid, ''), '')

    def chain(self, cid):
        out, cur, seen = [], cid, set()
        while cur and cur not in seen:
            seen.add(cur)
            out.append(self.id2name.get(cur, '?'))
            cur = self.parent_of.get(cur)
        return out

    def descendants(self, root_name, include_root=False):
        """All class ids structurally below every class named root_name."""
        out, stack = set(), []
        for cid in self._ids_by_name(root_name):
            stack.append(cid)
        if not include_root:
            out |= set(stack)
        seen = set()
        while stack:
            cur = stack.pop()
            if cur in seen:
                continue
            seen.add(cur)
            for ch in self.children.get(cur, []):
                if ch not in seen:
                    out.add(ch)
                    stack.append(ch)
        return out

    def functions_of(self, cid):
        return [dict(r) for r in self.conn.execute(
            'SELECT function_id, class_id, function_name, full_path, state_id, '
            'is_state_scoped, function_type, native_status, body_status '
            'FROM functions WHERE class_id=? ORDER BY function_id', (cid,))]

    def states_of(self, cid):
        return [dict(r) for r in self.conn.execute(
            'SELECT state_id, state_name, parent_state FROM states '
            'WHERE class_id=? ORDER BY state_name', (cid,))]

    def properties_of(self, cid):
        return [dict(r) for r in self.conn.execute(
            'SELECT property_name, property_type, raw_declaration '
            'FROM properties WHERE class_id=? ORDER BY property_name', (cid,))]

    def all_classes(self):
        return sorted(self.id2name)

    def close(self):
        self.conn.close()


def fname_of(row):
    return row['function_name'] or row['full_path'].rsplit('.', 1)[-1]


# ---------------------------------------------------------------------------
# Output helpers (deterministic)
# ---------------------------------------------------------------------------
def write_csv(name, header, rows):
    path = os.path.join(OUT, name)
    with open(path, 'w', newline='', encoding='utf-8') as fh:
        w = csv.writer(fh, lineterminator='\n')
        w.writerow(header)
        w.writerows(rows)
    print(f'      wrote {name} ({len(rows)} rows)')


def write_text(name, text):
    with open(os.path.join(OUT, name), 'w', encoding='utf-8', newline='\n') as fh:
        fh.write(text)
    print(f'      wrote {name} ({len(text.splitlines())} lines)')


def write_json(name, obj):
    with open(os.path.join(OUT, name), 'w', encoding='utf-8', newline='\n') as fh:
        json.dump(obj, fh, indent=2, sort_keys=True)
        fh.write('\n')
    print(f'      wrote {name}')


def read_csv(name):
    with open(os.path.join(OUT, name), newline='', encoding='utf-8') as fh:
        return list(csv.DictReader(fh))


# ---------------------------------------------------------------------------
# v5100 map inventory (ground truth from the shipped assets)
# ---------------------------------------------------------------------------
def map_files():
    """The shipped v5100 level files, which are the authority on what exists.

    This is the only place the analysis asserts that a map exists: everything
    else about map connectivity is derived from code or declared URLs.
    """
    d = os.path.join(GAME, 'Maps')
    if not os.path.isdir(d):
        return []
    return sorted(f for f in os.listdir(d) if f.lower().endswith('.fuk'))


MAP_BY_LOWER = {}


def map_exists(name):
    """Resolve a level name to its shipped map file, case-insensitively.

    Travel URLs name levels without an extension (`Industry#BrewPad`), so the
    index is keyed both by the full filename and by the bare base name.
    """
    if not MAP_BY_LOWER:
        for f in map_files():
            MAP_BY_LOWER[f.lower()] = f
            MAP_BY_LOWER[strip_fuk(f).lower()] = f
    key = (name or '').lower()
    hit = MAP_BY_LOWER.get(key)
    if hit:
        return hit
    return MAP_BY_LOWER.get(strip_fuk(key))


def parse_level_name(url):
    """Reimplement ParseLevelName semantics for analysis of declared URLs.

    Confirmed against P2GameInfo.ParseLevelName: cut at the first '#' or '?',
    whichever comes first.
    """
    if not url:
        return ''
    i = url.find('#')
    j = url.find('?')
    if i >= 0:
        if j >= 0:
            i = min(i, j)
    else:
        i = j
    return url[:i] if i >= 0 else url


def url_tag(url):
    """Return the '#' tag of a travel URL, if any."""
    if not url:
        return ''
    i = url.find('#')
    if i < 0:
        return ''
    tail = url[i + 1:]
    for sep in ('?',):
        k = tail.find(sep)
        if k >= 0:
            tail = tail[:k]
    return tail


def strip_fuk(name):
    return re.sub(r'\.fuk$', '', name or '', flags=re.I)
