#!/usr/bin/env python3
"""Phase 2G: Inventory & Economy system reverse engineering.

READ-ONLY analysis. Does not modify database/postal2_reverse.sqlite3, game
packages, reference repositories, or any Phase 2E / 2F artifact.

Outputs 28 deliverables + 10 Mermaid diagrams in
analysis/phase2g/inventory_economy/.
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
OUT = os.path.join(ROOT, 'analysis', 'phase2g', 'inventory_economy')
WORK = os.path.join(OUT, '.work')
os.makedirs(OUT, exist_ok=True)
os.makedirs(WORK, exist_ok=True)

CONFIRMED = 'CONFIRMED'
CORROBORATED = 'CORROBORATED'
INFERRED = 'INFERRED'
UNKNOWN = 'UNKNOWN'

# ---------------------------------------------------------------------------
# Inventory / economy roots.
#
# Only structural roots are named here. Descendants are discovered by walking
# the resolved parent graph, never by guessing from a class name. A name match
# produces a LEAD (see NAME_TOKENS), never a classification.
# ---------------------------------------------------------------------------
ROOT_CLASSES = {
    # Base Unreal inventory
    'Inventory': 'BASE_INVENTORY',
    'InventoryAttachment': 'ATTACHMENT',
    'Weapon': 'WEAPON',
    'Ammunition': 'AMMUNITION',
    'Pickup': 'PICKUP',
    'WeaponPickup': 'PICKUP',
    'Ammo': 'AMMUNITION',
    'TournamentPickup': 'PICKUP',
    # POSTAL 2 inventory extensions
    'P2PowerupInv': 'POWERUP',
    'P2AmmoInv': 'AMMUNITION',
    'P2Weapon': 'WEAPON',
    'P2DualWieldWeapon': 'WEAPON',
    'OwnedInv': 'OWNED_ITEM',
    'OwnedPickup': 'PICKUP',
    'P2PowerupPickup': 'PICKUP',
    'P2AmmoPickup': 'PICKUP',
    'P2WeaponPickup': 'PICKUP',
    'P2WeaponPickupErrand': 'PICKUP',
    'P2DualWieldWeaponPickup': 'PICKUP',
    'P2BloodWeaponPickup': 'PICKUP',
    # Travel inventory (Phase 2F cross-check)
    'TravelInv': 'TRAVEL_INV',
    # Economy
    'MoneyInv': 'CURRENCY',
    'MoneyPickup': 'CURRENCY_PICKUP',
    'StorePoint': 'STORE',
    'ATMTrigger': 'ATM',
    'RobbedInv': 'SPECIAL_ITEM',
    'MoneyMarker': 'ECONOMY_MARKER',
    # Errand-linked inventory goals
    'ErrandGoalGetPickup': 'ERRAND_ITEM',
    'ErrandGoalGetInvClass': 'ERRAND_ITEM',
    'ErrandGoalGiveInventory': 'ERRAND_ITEM',
    'ErrandGoalUseUpInventory': 'ERRAND_ITEM',
    'ErrandGoalDropOffPickup': 'ERRAND_ITEM',
    'ErrandGoalGetInvClassFromPerson': 'ERRAND_ITEM',
    # Pickup spawner / markers
    'PickupSpawner': 'PICKUP_SPAWNER',
}

# Pure UI / engine plumbing: excluded from the name-pattern sweep so the lead
# list stays about gameplay.
EXCLUDE_PKGS = {'UWindow', 'UBrowser', 'UTBrowser', 'UDebugMenu', 'UTServerAdmin',
                'UWeb', 'IpDrv', 'UnrealEd', 'Editor', 'Shell', 'AWShell',
                'PLShell', 'ReopeningJune2016Scr'}

# Tokens that suggest inventory/economy responsibility. LEAD GENERATION ONLY.
NAME_TOKENS = [
    'inv', 'inventory', 'pickup', 'weapon', 'ammo', 'powerup', 'money',
    'cash', 'price', 'store', 'shop', 'cashier', 'atm', 'robbed', 'rob',
    'buy', 'sell', 'pay', 'cost', 'currency', 'dollar', 'item', 'food',
    'medkit', 'consum', 'throw', 'drop', 'loot', 'trade', 'receipt',
]
NAME_RE = re.compile('|'.join(NAME_TOKENS), re.I)


def excluded_pkg(name):
    return name in EXCLUDE_PKGS


# ---------------------------------------------------------------------------
# Source reading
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
    """Locate a reference class source case-insensitively."""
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
    """v5100 class-level source under decompiled/<pkgdir>/<Cls>.uc."""
    base = os.path.join(DECLARED, pkg)
    if not os.path.isdir(base):
        return None
    want = (cls + '.uc').lower()
    for entry in os.listdir(base):
        if entry.lower() == want:
            return os.path.join(base, entry)
    return None


def find_ref_class(cls, pkg_hint=None):
    """Find a class .uc in either reference tree, preferring pkg_hint.

    Returns (path, repo_name, package_name) or (None, None, None).
    """
    repos = (('v1407-stp', REF_STP), ('v1407-kizoky', REF_KIZ))
    for repo_name, repo in repos:
        if not os.path.isdir(repo):
            continue
        if pkg_hint:
            p = ref_source_path(pkg_hint, cls, repo)
            if p:
                return p, repo_name, pkg_hint
    # Fall back to a full-tree search.
    want = (cls + '.uc').lower()
    for repo_name, repo in repos:
        if not os.path.isdir(repo):
            continue
        for dp, dns, fns in os.walk(repo):
            if os.path.basename(dp) != 'Classes':
                continue
            for fn in fns:
                if fn.lower() == want:
                    pkg = os.path.basename(os.path.dirname(dp))
                    return os.path.join(dp, fn), repo_name, pkg
    return None, None, None


# ---------------------------------------------------------------------------
# Decompiled body index
# ---------------------------------------------------------------------------
class DecompIndex:
    """Index decompiled_functions/<pkgdir>/<Class>/<file>.uc.

    Filenames encode state scope as `<State>__<Function>.uc`, so the same
    function name can appear once per state. Those are NOT merged: the state
    is preserved as part of the identity.
    """

    def __init__(self):
        self.by_pkg_class = defaultdict(list)
        self.by_class = defaultdict(list)
        self.pkgdir_by_internal = {}
        for pkgdir in sorted(os.listdir(DECOMP)):
            pd = os.path.join(DECOMP, pkgdir)
            if not os.path.isdir(pd):
                continue
            # Recover the internal package name from the directory name.
            # Layout is `<vendor>__<Package>__<hash>` (optionally with a
            # `name_conflict` marker), so the middle field is the name.
            parts = pkgdir.split('__')
            if len(parts) >= 2:
                internal = parts[1]
                if internal == 'name_conflict' and len(parts) >= 3:
                    internal = parts[2]
                self.pkgdir_by_internal.setdefault(internal.lower(), pkgdir)
            for cls in sorted(os.listdir(pd)):
                cd = os.path.join(pd, cls)
                if not os.path.isdir(cd):
                    continue
                for fn in sorted(os.listdir(cd)):
                    if not fn.endswith('.uc'):
                        continue
                    full = os.path.join(cd, fn)
                    self.by_pkg_class[(pkgdir, cls)].append(full)
                    self.by_class[cls].append(full)

    @staticmethod
    def split_name(base):
        """Split `<State>__<Function>` into (state, function)."""
        if '__' in base:
            state, _, func = base.partition('__')
            return state, func
        return None, base

    def find(self, pkg_id, class_name, func_name, state_name=None):
        """Locate a decompiled body.

        `pkg_id` may be a package_id string (the decompiled directory name) or
        an internal package name such as `Postal2Game`. Both are normalised to
        the directory form before lookup.
        """
        cands = []
        if pkg_id:
            pid = str(pkg_id)
            if os.path.isdir(os.path.join(DECOMP, pid)):
                cands = list(self.by_pkg_class.get((pid, class_name), []))
            else:
                d = self.pkgdir_by_internal.get(pid.lower())
                if d:
                    cands = list(self.by_pkg_class.get((d, class_name), []))
        if not cands:
            cands = list(self.by_class.get(class_name, []))
        if not cands:
            return None
        if state_name:
            want = f"{state_name}__{func_name}"
            for c in cands:
                b = os.path.basename(c)[:-3]
                if b == want or re.fullmatch(re.escape(want) + r'_\d+', b):
                    return c
        for c in cands:
            st, fn = self.split_name(os.path.basename(c)[:-3])
            if fn == func_name and (state_name is None or st == state_name):
                return c
        for c in cands:
            st, fn = self.split_name(os.path.basename(c)[:-3])
            if re.fullmatch(re.escape(func_name) + r'(_\d+)?', fn):
                return c
        return None

    def list_for(self, class_name):
        return list(self.by_class.get(class_name, []))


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
    return Counter(int(x) for x in NFUN_RE.findall(body_without_header(text)))


def string_literals(text):
    return LIT_STR_RE.findall(body_without_header(text))


def source_lines(text):
    """1-based (start, end) line range of the function in its source file."""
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
    m = re.search(r'defaultproperties\s*\{', text, re.I)
    if not m:
        return {}
    i = text.find('{', m.start())
    depth = 0
    block = None
    for j in range(i, len(text)):
        if text[j] == '{':
            depth += 1
        elif text[j] == '}':
            depth -= 1
            if depth == 0:
                block = text[i + 1:j]
                break
    if block is None:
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


def var_declarations(text):
    """Parse `var` declarations into {name: (type, raw_line, is_travel)}."""
    out = {}
    for m in re.finditer(r'^\s*(var|const)\b([^;\n]*);', text, re.M):
        raw = m.group(0).strip()
        decl = m.group(2)
        is_travel = bool(re.search(r'\btravel\b', decl, re.I))
        # Strip modifiers to isolate the type and name.
        toks = re.sub(r'\b(?:travel|config|globalconfig|localized|private|'
                      r'protected|public|native|transient|const|editconst|'
                      r'editinline|input|export|noexport|deprecated)\b',
                      ' ', decl, flags=re.I).split()
        if len(toks) < 2:
            continue
        # Last token may be the name (or `name[dim]`).
        name = toks[-1].split('[')[0]
        ptype = ' '.join(toks[:-1])
        if not re.fullmatch(r'[A-Za-z_]\w*', name):
            continue
        out.setdefault(name, (ptype, raw, is_travel))
    return out


# ---------------------------------------------------------------------------
# DB wrapper (read-only) with a three-source parent resolver
# ---------------------------------------------------------------------------
class DB:
    """Read-only view of the Phase 2D database.

    Two extraction gaps must be worked around, and both are recorded rather
    than hidden:

    1. `functions.function_name` is EMPTY for all 18965 rows; the name is only
       present in `full_path`. fname_of() derives it.
    2. `Postal2Game` has 0 class_inheritance rows, and that package holds most
       inventory/economy classes. Parents are resolved from three sources in
       priority order, recording which source produced each edge.
    """

    def __init__(self, path):
        self.conn = sqlite3.connect('file:' + path + '?mode=ro', uri=True)
        self.conn.row_factory = sqlite3.Row
        # package_id is a STRING (the decompiled directory name), not an int.
        self.pkg_name = {r['package_id']: r['internal_package_name']
                         for r in self.conn.execute(
                             'SELECT package_id, internal_package_name FROM packages')}
        self.id2name, self.cls_pkg, self.cls_path = {}, {}, {}
        self.cls_flags = {}
        for r in self.conn.execute(
                'SELECT class_id, class_name, package_id, full_path, class_flags '
                'FROM classes'):
            self.id2name[r['class_id']] = r['class_name']
            self.cls_pkg[r['class_id']] = r['package_id']
            self.cls_path[r['class_id']] = r['full_path']
            self.cls_flags[r['class_id']] = r['class_flags']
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

    def ids_by_name(self, name):
        return self._ids_by_name(name)

    def pkg_of(self, cid):
        return self.pkg_name.get(self.cls_pkg.get(cid, ''), '')

    def chain(self, cid):
        out, cur, seen = [], cid, set()
        while cur and cur not in seen:
            seen.add(cur)
            out.append(self.id2name.get(cur, '?'))
            cur = self.parent_of.get(cur)
        return out

    def is_descendant_of(self, cid, root_name):
        return root_name.lower() in [n.lower() for n in self.chain(cid)[1:]]

    def descendants(self, root_name, include_root=False):
        out, stack = set(), []
        for cid in self._ids_by_name(root_name):
            stack.append(cid)
        if include_root:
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
            'is_state_scoped, function_type, native_status, body_status, '
            'source_output_path FROM functions WHERE class_id=? '
            'ORDER BY function_id', (cid,))]

    def states_of(self, cid):
        return [dict(r) for r in self.conn.execute(
            'SELECT state_id, state_name, parent_state FROM states '
            'WHERE class_id=? ORDER BY state_name', (cid,))]

    def properties_of(self, cid):
        return [dict(r) for r in self.conn.execute(
            'SELECT property_name, property_type, raw_declaration, property_flags '
            'FROM properties WHERE class_id=? ORDER BY property_name', (cid,))]

    def all_classes(self):
        return sorted(self.id2name)

    def close(self):
        self.conn.close()


def fname_of(row):
    """Derive the function name.

    `functions.function_name` is empty across the whole database, so the name
    must come from `full_path` (Package.Class.Function) or, failing that, from
    the recorded source output filename.
    """
    fn = row.get('function_name') or ''
    if fn:
        return fn
    fp = row.get('full_path') or ''
    if fp:
        return fp.rsplit('.', 1)[-1]
    sp = row.get('source_output_path') or ''
    if sp:
        base = os.path.basename(sp)[:-3]
        return DecompIndex.split_name(base)[1]
    return ''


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


def work_path(name):
    return os.path.join(WORK, name)
