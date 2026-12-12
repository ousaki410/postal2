#!/usr/bin/env python3
"""Phase 2E-2: Weapons & Combat System Reverse Engineering.

READ-ONLY analysis. Does not modify database/postal2_reverse.sqlite3, game
packages, reference repositories, or any Phase 2E-1 NPC/AI artifact.

Outputs 20 deliverables + 8 Mermaid diagrams in
analysis/phase2e/weapons_combat/.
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
REF_STP = os.path.join(ROOT, 'ref', 'v1407-stp')
REF_KIZ = os.path.join(ROOT, 'ref', 'v1407-kizoky')
OUT = os.path.join(ROOT, 'analysis', 'phase2e', 'weapons_combat')
os.makedirs(OUT, exist_ok=True)

CONFIRMED = 'CONFIRMED'
CORROBORATED = 'CORROBORATED'
INFERRED = 'INFERRED'
UNKNOWN = 'UNKNOWN'

# ---------------------------------------------------------------------------
# Weapon domain roots (from DB class_inheritance)
# ---------------------------------------------------------------------------
ROOT_CLASSES = {
    'Weapon': 'weapon',
    'P2Weapon': 'weapon',
    'P2DualWieldWeapon': 'weapon',
    'P2WeaponPickup': 'pickup',
    'WeaponPickup': 'pickup',
    'P2WeaponAttachment': 'attachment',
    'P2Projectile': 'projectile',
    'Projectile': 'projectile',
    'P2AmmoInv': 'ammo',
    'Ammunition': 'ammo',
    'Ammo': 'ammo',
    'P2Explosion': 'explosion',
    'DamageType': 'damage',
    'P2Damage': 'damage',
    'Inventory': 'inventory',
}

# Non-gameplay exclusions (engine scripting helpers)
EXCLUDE_PATTERNS = [
    r'^ACTION_', r'^xMutator', r'^UBrowser', r'^UTBrowser', r'^UWindow',
    r'^UDebugMenu', r'^UTServerAdmin', r'^Web', r'^Udp', r'^Tcp',
    r'^Palette$', r'^Builder', r'^SheetBuilder',
]


def excluded(name):
    return any(re.search(p, name) for p in EXCLUDE_PATTERNS)


# ---------------------------------------------------------------------------
# Decompiled body access
# ---------------------------------------------------------------------------
DECL_RE = re.compile(
    r'^\s*(?:(?:native|final|static|simulated|latent|singular|reliable|'
    r'unreliable|iterator|private|protected|public|event|exec|noexport|'
    r'const)\s+)*(?:function|event|operator|preoperator|postoperator)\s+'
    r'(?:[\w<>\[\], .]+\s+)?([A-Za-z_]\w*)\s*\(', re.I | re.M)

STATE_DECL_RE = re.compile(
    r'^\s*(?:auto\s+)?state\s+([A-Za-z_]\w*)', re.I | re.M)


def read_text(path):
    try:
        with open(path, encoding='utf-8', errors='replace') as fh:
            return fh.read()
    except OSError:
        return ''


def ref_source_path(pkg, cls, repo):
    """Locate a reference class source case-insensitively.

    UnrealScript identifiers are case-insensitive, and the reference trees
    disagree with v5100 on capitalisation in places (v5100 declares
    `MachineGunMuzzleFlash`, the reference file is
    `MachinegunMuzzleFlash.uc`). An exact-case lookup would silently report
    such classes as absent from the reference, which is a false V5100_ONLY.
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


class DecompIndex:
    """Index decompiled_functions/<pkg>/<Class>/<file>.uc."""

    def __init__(self):
        self.by_class = defaultdict(list)  # class_name -> [paths]
        self.by_pkg_class = defaultdict(list)
        for pkgdir in os.listdir(DECOMP):
            pd = os.path.join(DECOMP, pkgdir)
            if not os.path.isdir(pd):
                continue
            for cls in os.listdir(pd):
                cd = os.path.join(pd, cls)
                if not os.path.isdir(cd):
                    continue
                for fn in os.listdir(cd):
                    if fn.endswith('.uc'):
                        p = os.path.join(cd, fn)
                        self.by_class[cls].append(p)
                        self.by_pkg_class[(pkgdir, cls)].append(p)

    def find(self, pkg_internal, class_name, func_name, state_name=None):
        """Locate decompiled file; supports State__Function.uc naming."""
        cands = []
        for pkgdir, cls in self.by_pkg_class:
            if cls != class_name:
                continue
            if pkg_internal and ('__' + pkg_internal + '__') not in pkgdir \
               and pkgdir != pkg_internal:
                continue
            cands.extend(self.by_pkg_class[(pkgdir, cls)])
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
        exact = [c for c in cands if os.path.basename(c)[:-3] == func_name]
        if exact:
            return exact[0]
        # state-scoped variants for this function name
        variants = [c for c in cands
                    if re.fullmatch(re.escape(func_name) + r'(_\d+)?',
                                    os.path.basename(c)[:-3])]
        if variants:
            return variants[0]
        return None


def extract_body(text):
    """Return the UnrealScript body (from first declaration to end)."""
    m = DECL_RE.search(text)
    if not m:
        m = STATE_DECL_RE.search(text)
    if not m:
        return ''
    return text[m.start():]


KEYWORDS = {
    'if', 'else', 'while', 'for', 'foreach', 'switch', 'case', 'default',
    'return', 'break', 'continue', 'goto', 'state', 'function', 'event',
    'local', 'class', 'extends', 'new', 'delete', 'static', 'const', 'var',
    'struct', 'enum', 'native', 'final', 'simulated', 'latent', 'singular',
    'reliable', 'unreliable', 'iterator', 'private', 'protected', 'public',
    'exec', 'noexport', 'super', 'self', 'global', 'default', 'true', 'false',
    'none', 'bool', 'byte', 'int', 'float', 'string', 'name', 'vector',
    'rotator', 'array', 'out', 'optional', 'coerce', 'skip', 'assert', 'log',
    'warn', 'error', 'until', 'do', 'begin', 'end', 'elseif',
}

CALL_RE = re.compile(r'(?<![.\w])([A-Za-z_]\w*)\s*\(')
VIRTUAL_RE = re.compile(r'\b([A-Za-z_]\w*)\s*\.\s*([A-Za-z_]\w*)\s*\(')
CAST_RE = re.compile(r'\b([A-Za-z_]\w*)\s*\(\s*([A-Za-z_]\w*)\s*\)')
NFUN_RE = re.compile(r'__NFUN_(\d+)__')
GOTO_RE = re.compile(r"GotoState(?:Save)?\s*\(\s*'([A-Za-z_]\w*)'\s*\)")
GOTONEXT_RE = re.compile(r'GotoNextState\s*\(')


def parse_calls(text):
    """Parse call evidence from a decompiled body.

    Returns dict of direct / virtual / cast / nfun / state-transition tokens.
    The declaration header is removed first so a function's own name is not
    counted as a call to itself.
    """
    body = extract_body(text)
    # Remove the leading declaration line (up to its opening paren/brace)
    decl_m = DECL_RE.match(body)
    if decl_m:
        body = body[decl_m.end():]
    direct, virtual, casts = set(), set(), set()
    for m in CALL_RE.finditer(body):
        n = m.group(1)
        if n.lower() in KEYWORDS or n.startswith('__NFUN_'):
            continue
        direct.add(n)
    for m in VIRTUAL_RE.finditer(body):
        obj, fn = m.group(1), m.group(2)
        if fn.lower() in KEYWORDS or fn.startswith('__NFUN_'):
            continue
        virtual.add(f'{obj}.{fn}')
    for m in CAST_RE.finditer(body):
        c = m.group(1)
        if c.lower() not in KEYWORDS:
            casts.add(c)
    nfuns = sorted({int(x) for x in NFUN_RE.findall(body)})
    gotos = GOTO_RE.findall(body)
    return {
        'direct': sorted(direct),
        'virtual': sorted(virtual),
        'casts': sorted(casts),
        'nfun': nfuns,
        'nfun_count': len(nfuns),
        'gotos': gotos,
        'goto_next': len(GOTONEXT_RE.findall(body)),
        'body_len': len(body),
    }


# ---------------------------------------------------------------------------
# DB wrapper (read-only)
# ---------------------------------------------------------------------------
class DB:
    def __init__(self, path):
        self.conn = sqlite3.connect('file:' + path + '?mode=ro', uri=True)
        self.conn.row_factory = sqlite3.Row
        self.pkg_name = {r['package_id']: r['internal_package_name']
                         for r in self.conn.execute(
                             'SELECT package_id, internal_package_name FROM packages')}
        self.id2name = {}
        self.cls_pkg = {}
        self.cls_path = {}
        for r in self.conn.execute(
                'SELECT class_id, class_name, package_id, full_path FROM classes'):
            self.id2name[r['class_id']] = r['class_name']
            self.cls_pkg[r['class_id']] = r['package_id']
            self.cls_path[r['class_id']] = r['full_path']
        self.name2ids = defaultdict(list)
        for cid, n in self.id2name.items():
            self.name2ids[n].append(cid)
        # Case-folded index: UnrealScript identifiers are case-insensitive, so
        # a reference-side name must still match a v5100 name that differs only
        # in capitalisation.
        self.name2ids_ci = defaultdict(list)
        for cid, n in self.id2name.items():
            self.name2ids_ci[n.lower()].append(cid)
        self.parent_of = {}
        for r in self.conn.execute(
                'SELECT child_class_id, parent_class_id FROM class_inheritance'):
            if r['parent_class_id']:
                self.parent_of[r['child_class_id']] = r['parent_class_id']
        # ref-declared parents as fallback
        self.ref_parent = {}
        for root in (REF_STP, REF_KIZ):
            if not os.path.isdir(root):
                continue
            for dp, dns, fns in os.walk(root):
                if os.path.basename(dp) != 'Classes':
                    continue
                pkg = os.path.basename(os.path.dirname(dp))
                for fn in fns:
                    if not fn.endswith('.uc'):
                        continue
                    txt = read_text(os.path.join(dp, fn))
                    m = re.search(r'^\s*(?:native\s+)?(?:final\s+)?class\s+'
                                  r'([A-Za-z_]\w*)\s*(?:extends\s+([A-Za-z_]\w*))?',
                                  txt, re.I | re.M)
                    if m and m.group(2):
                        # UnrealScript identifiers are case-insensitive, and the
                        # reference trees differ from v5100 in capitalisation
                        # (e.g. v5100 `catinv` vs reference `CatInv`). Store
                        # case-folded keys and values so the fallback lookup
                        # below actually fires.
                        self.ref_parent.setdefault(
                            (m.group(1).lower(), pkg.lower()),
                            m.group(2))
        # Merge ref-declared parents into parent_of for classes the DB left
        # unresolved (e.g. Postal2Game classes whose class_inheritance rows are
        # absent). Only fill gaps; DB data always wins.
        for cid, name in self.id2name.items():
            if cid in self.parent_of:
                continue
            pkg = self.pkg_name.get(self.cls_pkg.get(cid, ''), '')
            rp = self.ref_parent.get((name.lower(), pkg.lower()))
            if not rp:
                continue
            targets = self._ids_by_name(rp)
            if targets:
                # prefer a target in the same package, else first
                same = [t for t in targets
                        if self.cls_pkg.get(t) == self.cls_pkg.get(cid)]
                self.parent_of[cid] = (same or targets)[0]

    def _ids_by_name(self, name):
        """Class ids for a name, case-insensitively."""
        hits = self.name2ids.get(name)
        if hits:
            return hits
        return self.name2ids_ci.get((name or '').lower(), [])

    def chain(self, cid):
        out = []
        cur = cid
        seen = set()
        while cur and cur not in seen:
            seen.add(cur)
            out.append(self.id2name.get(cur, '?'))
            p = self.parent_of.get(cur)
            if p is None:
                nm = self.id2name.get(cur)
                pk = self.pkg_name.get(self.cls_pkg.get(cur, ''), '')
                rp = self.ref_parent.get((nm.lower(), pk.lower()))
                if rp and self._ids_by_name(rp):
                    cur = self._ids_by_name(rp)[0]
                    continue
                break
            cur = p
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

    def close(self):
        self.conn.close()


def fname_of(row):
    return row['function_name'] or row['full_path'].rsplit('.', 1)[-1]


def write_csv(name, header, rows):
    path = os.path.join(OUT, name)
    with open(path, 'w', newline='', encoding='utf-8') as fh:
        w = csv.writer(fh)
        w.writerow(header)
        w.writerows(rows)
    print(f'      wrote {name} ({len(rows)} rows)')


def write_text(name, text):
    with open(os.path.join(OUT, name), 'w', encoding='utf-8') as fh:
        fh.write(text)
    print(f'      wrote {name}')
