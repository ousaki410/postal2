#!/usr/bin/env python3
"""
Phase 2E-1: NPC & AI System Reverse Engineering
================================================
Evidence-based analysis of the POSTAL 2 NPC/AI system.

READ-ONLY: does not modify database/postal2_reverse.sqlite3, game packages,
or reference repositories. Produces analysis artifacts only.

Outputs (in analysis/phase2e/npc_ai/):
  01_npc_ai_class_inventory.csv
  02_npc_ai_function_inventory.csv
  03_ai_state_machine.csv
  04_npc_lifecycle.csv
  05_perception_decision.csv
  06_relationships_social.csv
  07_movement_navigation.csv
  08_combat_ai.csv
  09_damage_death.csv
  10_function_evidence.csv
  11_cross_version_comparison.csv
  12_class_hierarchy.json
  13_npc_ai_statistics.json
  14_unresolved_items.csv
  15_evidence_index.csv
  16_confidence_summary.md

Plus 5 Mermaid diagrams + final report.
"""

import sqlite3
import json
import os
import re
import csv
from collections import defaultdict, Counter

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DB_PATH = os.path.join(ROOT, 'database', 'postal2_reverse.sqlite3')
OUT = os.path.join(ROOT, 'analysis', 'phase2e', 'npc_ai')
os.makedirs(OUT, exist_ok=True)

REF_STP = os.path.join(ROOT, 'ref', 'v1407-stp')
REF_KIZ = os.path.join(ROOT, 'ref', 'v1407-kizoky')
DECOMP = os.path.join(ROOT, 'decompiled_functions')

# ---------------------------------------------------------------------------
# Confidence levels
# ---------------------------------------------------------------------------
CONFIRMED = 'CONFIRMED'      # direct evidence in source code, unambiguous
CORROBORATED = 'CORROBORATED'  # multiple independent pieces of evidence agree
INFERRED = 'INFERRED'        # deduced from naming/structure, not directly proven
UNKNOWN = 'UNKNOWN'          # no evidence available


# ---------------------------------------------------------------------------
# Reference source index
# ---------------------------------------------------------------------------
class RefIndex:
    """Index of .uc reference class sources (v1407-stp preferred)."""

    def __init__(self):
        self.files = {}   # (ClassName, Package) -> filepath
        self.contents = {}  # (ClassName, Package) -> text
        self._build()

    def _build(self):
        for root, label in ((REF_STP, 'v1407-stp'), (REF_KIZ, 'v1407-kizoky')):
            if not os.path.isdir(root):
                continue
            for dp, dns, fns in os.walk(root):
                if os.path.basename(dp) != 'Classes':
                    continue
                pkg = os.path.basename(os.path.dirname(dp))
                for fn in fns:
                    if not fn.endswith('.uc'):
                        continue
                    fp = os.path.join(dp, fn)
                    cls = fn[:-3]
                    key = (cls, pkg)
                    # v1407-stp takes precedence (setdefault)
                    if key not in self.files:
                        self.files[key] = fp
                        try:
                            with open(fp, encoding='utf-8', errors='replace') as fh:
                                self.contents[key] = fh.read()
                        except OSError:
                            self.contents[key] = ''

    def get(self, cls, pkg=None):
        """Return (filepath, content) for a class; searches across packages."""
        if pkg is not None:
            key = (cls, pkg)
            if key in self.contents:
                return self.files[key], self.contents[key]
        for (c, p), txt in self.contents.items():
            if c == cls:
                return self.files[(c, p)], txt
        return None, None

    def find_class(self, cls):
        """Return list of (pkg, filepath, content) for a class name."""
        out = []
        for (c, p), txt in self.contents.items():
            if c == cls:
                out.append((p, self.files[(c, p)], txt))
        return out


# ---------------------------------------------------------------------------
# Class declaration / state / function parsing
# ---------------------------------------------------------------------------
CLASS_DECL_RE = re.compile(
    r'^\s*(?:native\s+)?(?:final\s+)?class\s+([A-Za-z_]\w*)\s*(?:extends\s+([A-Za-z_]\w*))?',
    re.IGNORECASE | re.MULTILINE)
STATE_RE = re.compile(r'^\s*state\s+([A-Za-z_]\w*)\s*(?:extends\s+([A-Za-z_]\w*))?',
                      re.IGNORECASE | re.MULTILINE)
FUNC_RE = re.compile(
    r'^\s*(?:(?:native|final|static|simulated|latent|singular|reliable|'
    r'unreliable|iterator|private|protected|public|event|exec|noexport|'
    r'nativereplication|const)\s+)*'
    r'(?:function|event|operator|preoperator|postoperator|delegate)\s+'
    r'(?:[\w<>\[\], .]+\s+)?([A-Za-z_]\w*)\s*\(',
    re.IGNORECASE | re.MULTILINE)


def parse_ref_states(text):
    """Return list of (state_name, parent_state, line_number)."""
    out = []
    for m in STATE_RE.finditer(text):
        line = text[:m.start()].count('\n') + 1
        out.append((m.group(1), m.group(2), line))
    return out


def parse_ref_functions(text):
    """Return list of (function_name, line_number)."""
    out = []
    for m in FUNC_RE.finditer(text):
        line = text[:m.start()].count('\n') + 1
        out.append((m.group(1), line))
    return out


# ---------------------------------------------------------------------------
# DB access
# ---------------------------------------------------------------------------
class DB:
    def __init__(self, path):
        self.conn = sqlite3.connect(path)
        self.conn.row_factory = sqlite3.Row
        self.pkg_names = dict(self.conn.execute(
            "SELECT package_id, internal_package_name FROM packages").fetchall())

    def pkg_of(self, class_id):
        row = self.conn.execute(
            "SELECT package_id FROM classes WHERE class_id=?", (class_id,)).fetchone()
        if not row:
            return '?'
        return self.pkg_names.get(row[0], row[0])

    def classes(self):
        return [dict(r) for r in self.conn.execute(
            "SELECT class_id, class_name, package_id, full_path, parent_class_name "
            "FROM classes ORDER BY class_id").fetchall()]

    def functions(self):
        return [dict(r) for r in self.conn.execute(
            "SELECT function_id, class_id, function_name, full_path, state_id, "
            "is_state_scoped, function_type, native_status, body_status "
            "FROM functions ORDER BY function_id").fetchall()]

    def states(self):
        return [dict(r) for r in self.conn.execute(
            "SELECT state_id, class_id, state_name, parent_state "
            "FROM states ORDER BY state_id").fetchall()]

    def inheritance(self):
        return [dict(r) for r in self.conn.execute(
            "SELECT child_class_id, parent_class_id, parent_name, resolution_status "
            "FROM class_inheritance").fetchall()]

    def close(self):
        self.conn.close()


# ---------------------------------------------------------------------------
# NPC/AI classification
# ---------------------------------------------------------------------------
AI_ROOT_CLASSES = {'Controller', 'Pawn', 'AIController', 'AIPawn'}
# Non-gameplay / engine infrastructure excluded from NPC/AI scope
EXCLUDE_PATTERNS = [
    r'ACTION_',           # UnrealScript action sequences (FPSGame scripting)
    r'^xMutator', r'^Mut',
    r'^UBrowser', r'^UTBrowser', r'^UWindow', r'^UDebugMenu', r'^UTServerAdmin',
    r'^Web', r'^Udp', r'^Tcp', r'^UWeb',
    r'Shell', r'^Menu',
    r'^Palette$', r'^Texture', r'^Material', r'^Shader', r'^Bitmap',
    r'^Terrain', r'^Builder', r'^SheetBuilder', r'^Volumetric',
    r'Damage$', r'^FX', r'Emitter$', r'Trail$', r'^Splat',
    r'Pickup$', r'^Pickup', r'^AmmoInv$', r'^WeaponAttachment',
    r'^Proj', r'Projectile$',
]


def is_excluded(class_name):
    for pat in EXCLUDE_PATTERNS:
        if re.search(pat, class_name):
            return True
    return False


class HierarchyResolver:
    """Resolve full ancestor chains using DB inheritance + reference declarations."""

    def __init__(self, db, ref):
        self.db = db
        self.ref = ref
        self.rows = db.classes()
        self.id2name = {r['class_id']: r['class_name'] for r in self.rows}
        self.id2pkg = {r['class_id']: db.pkg_names.get(r['package_id'], '?')
                       for r in self.rows}
        self.name2ids = defaultdict(list)
        for r in self.rows:
            self.name2ids[r['class_name']].append(r['class_id'])
        self.parent_of = {}
        for r in db.inheritance():
            if r['parent_class_id']:
                self.parent_of[r['child_class_id']] = r['parent_class_id']
        # reference declaration parents (fallback)
        self.ref_parent = {}
        for (cls, pkg), txt in ref.contents.items():
            m = CLASS_DECL_RE.search(txt)
            if m:
                self.ref_parent[(cls, pkg)] = m.group(2)

    def chain(self, class_id):
        """Return list of class names from self upward."""
        out = []
        cur = class_id
        seen = set()
        while cur is not None and cur not in seen:
            seen.add(cur)
            out.append(self.id2name.get(cur, '?'))
            p = self.parent_of.get(cur)
            if p is None:
                # fallback to reference declaration
                nm = self.id2name.get(cur)
                pk = self.id2pkg.get(cur)
                rp = self.ref_parent.get((nm, pk))
                if rp:
                    cands = self.name2ids.get(rp)
                    if cands:
                        cur = cands[0]
                        continue
                    out.append(rp)
                break
            cur = p
        return out

    def is_descendant(self, class_id, root_names):
        return bool(set(self.chain(class_id)) & root_names)


# ---------------------------------------------------------------------------
# Domain keyword maps (for the seven core systems)
# ---------------------------------------------------------------------------
DOMAINS = {
    'lifecycle': {
        'label': 'A. NPC Lifecycle',
        'keywords': ['Possess', 'UnPossess', 'Spawn', 'BeginPlay', 'PreBeginPlay',
                     'PostBeginPlay', 'Destroyed', 'Died', 'Killed', 'Ragdoll',
                     'Restart', 'Respawn', 'Init', 'Setup', 'Created', 'Stasis',
                     'HookHero', 'UnhookHero', 'Teleport'],
    },
    'state_machine': {
        'label': 'B. AI State Machine',
        'keywords': ['BeginState', 'EndState', 'GotoState', 'Tick', 'Timer',
                     'Begin', 'End', 'StateChange', 'SetState', 'Latent'],
    },
    'perception': {
        'label': 'C. Perception / Decision Making',
        'keywords': ['CanSee', 'See', 'Hear', 'LineOfSight', 'Detect', 'Perceive',
                     'Threat', 'Determine', 'Decide', 'React', 'Notice',
                     'Observe', 'Watch', 'Recognize', 'Assess', 'Aware',
                     'Investigate', 'Find'],
    },
    'relationships': {
        'label': 'D. Relationships / Social Behavior',
        'keywords': ['SameGang', 'Friend', 'Enemy', 'Gang', 'Hate', 'Like',
                     'Attitude', 'Relation', 'Team', 'Greet', 'Talk', 'Say',
                     'Respond', 'Rat', 'Report', 'Accost', 'Harass', 'Insult',
                     'Donate', 'Help', 'Share', 'Group', 'Squad', 'Ally'],
    },
    'movement': {
        'label': 'E. Movement / Navigation',
        'keywords': ['MoveTo', 'MoveToward', 'Path', 'Navigation', 'Reach',
                     'Walk', 'Run', 'Flee', 'Patrol', 'Destination', 'Goal',
                     'Strafe', 'Dodge', 'Jump', 'Climb', 'Step', 'Travel',
                     'Rotate', 'Turn', 'Follow', 'Route', 'Point'],
    },
    'combat': {
        'label': 'F. Combat AI',
        'keywords': ['Attack', 'Shoot', 'Fire', 'Aim', 'Weapon', 'Target',
                     'Kick', 'Block', 'Melee', 'Shot', 'Reload', 'Ammo',
                     'Cover', 'Tactical', 'Strategy', 'Battle', 'Fight',
                     'Damage', 'Hit', 'Kill', 'Charge'],
    },
    'damage_death': {
        'label': 'G. Damage / Death Reactions',
        'keywords': ['TakeDamage', 'NotifyTakeHit', 'DamageAttitude', 'Died',
                     'Dying', 'Death', 'Killed', 'Health', 'Hurt', 'Pain',
                     'Injured', 'Corpse', 'Gib', 'Blood', 'Wound', 'Dead',
                     'KnockOut', 'Crawl', 'Bleed'],
    },
}


def classify_function(name, path=''):
    """Return list of domain keys a function belongs to."""
    hay = (name + ' ' + path).lower()
    hits = []
    for key, spec in DOMAINS.items():
        for kw in spec['keywords']:
            if kw.lower() in hay:
                hits.append(key)
                break
    return hits


# ---------------------------------------------------------------------------
# Function evidence classification (from decompiled .uc files)
# ---------------------------------------------------------------------------
NFUN_RE = re.compile(r'__NFUN_(\d+)__')
CALL_RE = re.compile(r'\b([A-Za-z_]\w*)\s*\(')
VIRTUAL_CALL_RE = re.compile(r'\b([A-Za-z_]\w*)\s*\.\s*([A-Za-z_]\w*)\s*\(')
CAST_RE = re.compile(r'\b([A-Za-z_]\w*)\s*\(\s*([A-Za-z_]\w*)\s*\)')

# UnrealScript keywords that are not function calls
KEYWORDS = {
    'if', 'else', 'while', 'for', 'foreach', 'switch', 'case', 'default',
    'return', 'break', 'continue', 'goto', 'state', 'function', 'event',
    'local', 'class', 'extends', 'new', 'delete', 'static', 'const',
    'var', 'struct', 'enum', 'native', 'final', 'simulated', 'latent',
    'singular', 'reliable', 'unreliable', 'iterator', 'private', 'protected',
    'public', 'exec', 'noexport', 'super', 'self', 'global', 'default',
    'true', 'false', 'none', 'bool', 'byte', 'int', 'float', 'string',
    'name', 'vector', 'rotator', 'string', 'array', 'out', 'optional',
    'coerce', 'skip', 'assert', 'log', 'warn', 'error',
}


def classify_calls(text):
    """
    Analyse a decompiled function body for call evidence.
    Returns dict with direct/virtual/dynamic/unresolved counts and names.
    """
    body = text
    # Strip the header block (everything up to the first '{')
    m = re.search(r'^function\s|^event\s|^state\s', body, re.MULTILINE)
    if m:
        body = body[m.start():]

    nfun_ids = sorted({int(x) for x in NFUN_RE.findall(body)})

    # Direct calls: named function calls not preceded by '.'
    direct = set()
    for mm in re.finditer(r'(?<![.\w])([A-Za-z_]\w*)\s*\(', body):
        nm = mm.group(1)
        if nm.lower() in KEYWORDS or nm.startswith('__NFUN_'):
            continue
        if re.match(r'^(float|int|byte|bool|string|name|vector|rotator)$', nm):
            continue
        direct.add(nm)

    # Virtual dispatch: Obj.Function(
    virtual = set()
    for mm in VIRTUAL_CALL_RE.finditer(body):
        obj, fn = mm.group(1), mm.group(2)
        if fn.lower() in KEYWORDS:
            continue
        virtual.add(f"{obj}.{fn}")

    # Casts: ClassName(Expr) -- indicates type-asserted dynamic dispatch
    casts = set()
    for mm in CAST_RE.finditer(body):
        cls, var = mm.group(1), mm.group(2)
        if cls.lower() in KEYWORDS:
            continue
        casts.add(cls)

    return {
        'direct_calls': sorted(direct),
        'virtual_calls': sorted(virtual),
        'casts': sorted(casts),
        'nfun_macros': nfun_ids,
        'nfun_count': len(nfun_ids),
        'call_count': len(direct) + len(virtual),
    }


# ---------------------------------------------------------------------------
# Locate decompiled function file
# ---------------------------------------------------------------------------
def find_decompiled(pkg_internal, class_name, func_name, state_name=None):
    """Locate the .uc file for a function in decompiled_functions/.

    Phase 2B layout:  decompiled_functions/Postal2Game/<Class>/<Func>.uc
    Phase 2C layout:  decompiled_functions/<pkg_id>/<Class>/<Func>.uc
    """
    pkg_dirs = []
    for d in os.listdir(DECOMP):
        full = os.path.join(DECOMP, d)
        if not os.path.isdir(full):
            continue
        if d == pkg_internal or d.endswith('__' + pkg_internal + '__' + d.rsplit('__', 1)[-1]) \
           or ('__' + pkg_internal + '__') in d:
            pkg_dirs.append(full)
    if not pkg_dirs:
        return None
    cls_dir = None
    for pd in pkg_dirs:
        cand = os.path.join(pd, class_name)
        if os.path.isdir(cand):
            cls_dir = cand
            break
    if not cls_dir:
        return None
    base = func_name
    candidates = []
    # Phase 2C state-scoped layout: <State>__<Function>.uc
    if state_name:
        pref = os.path.join(cls_dir, f"{state_name}__{base}")
        if os.path.isfile(pref + '.uc'):
            candidates.append(pref + '.uc')
        i = 1
        while os.path.isfile(f"{pref}_{i}.uc"):
            candidates.append(f"{pref}_{i}.uc")
            i += 1
        if candidates:
            return candidates[0]
    exact = os.path.join(cls_dir, base + '.uc')
    if os.path.isfile(exact):
        candidates.append(exact)
    i = 1
    while True:
        p = os.path.join(cls_dir, f"{base}_{i}.uc")
        if os.path.isfile(p):
            candidates.append(p)
            i += 1
        else:
            break
    if not candidates:
        return None
    if state_name:
        for c in candidates:
            head = read_file(c)[:4000]
            if re.search(r'\.' + re.escape(state_name) + r'\.' + re.escape(func_name),
                         head):
                return c
    return candidates[0]


def read_file(path):
    try:
        with open(path, encoding='utf-8', errors='replace') as fh:
            return fh.read()
    except OSError:
        return ''


# ---------------------------------------------------------------------------
# Evidence index
# ---------------------------------------------------------------------------
class EvidenceIndex:
    """Accumulates evidence records for traceability."""

    def __init__(self):
        self.records = []
        self._counter = 0

    def add(self, kind, subject, detail, confidence, source):
        self._counter += 1
        eid = f"E2E-{self._counter:05d}"
        self.records.append({
            'evidence_id': eid,
            'kind': kind,
            'subject': subject,
            'detail': detail,
            'confidence': confidence,
            'source': source,
        })
        return eid


# ---------------------------------------------------------------------------
# Main analysis
# ---------------------------------------------------------------------------
# Core classes analysed in depth for function-level call evidence
CORE_CLASSES = [
    'Controller', 'AIController', 'Pawn', 'ScriptedController', 'FPSController',
    'FPSPawn', 'LambController', 'PersonController', 'AnimalController',
    'P2Pawn', 'P2MoCapPawn', 'AnimalPawn', 'P2Player', 'FPSPlayer',
    'PlayerController', 'BystanderController', 'PoliceController',
    'AWBystanderController', 'AWZombieController', 'AWZombie',
    'AWCowController', 'AWDogController', 'AWElephantController',
    'AWMilitaryController', 'AWPerson', 'PersonPawn', 'MpPawn',
]

# Cross-version comparison targets (v5100 vs v1407-stp vs v1407-kizoky)
CROSS_VERSION_TARGETS = [
    ('Controller', 'Engine'), ('AIController', 'Engine'),
    ('Pawn', 'Engine'), ('PlayerController', 'Engine'),
    ('ScriptedController', 'FPSGame'), ('FPSController', 'FPSGame'),
    ('FPSPawn', 'FPSGame'), ('FPSPlayer', 'FPSGame'),
    ('LambController', 'Postal2Game'), ('PersonController', 'Postal2Game'),
    ('AnimalController', 'Postal2Game'), ('P2Pawn', 'Postal2Game'),
    ('P2MoCapPawn', 'Postal2Game'), ('AnimalPawn', 'Postal2Game'),
    ('P2Player', 'Postal2Game'), ('BystanderController', 'AIPack'),
    ('PoliceController', 'AIPack'), ('RedneckController', 'AIPack'),
    ('ProtestorController', 'AIPack'), ('RobberController', 'AIPack'),
    ('VinceController', 'AIPack'), ('PriestController', 'AIPack'),
    ('SeekerController', 'AIPack'), ('RWSController', 'AIPack'),
    ('AWBystanderController', 'AWPawns'), ('AWZombieController', 'AWPawns'),
    ('AWCowController', 'AWPawns'), ('AWElephantController', 'AWPawns'),
    ('AWMilitaryController', 'AWPawns'), ('AWScaredGaryController', 'AWPawns'),
    ('AWHeadDogController', 'AWPawns'), ('AWCowBossController', 'AWPawns'),
]


def write_csv(name, header, rows):
    path = os.path.join(OUT, name)
    with open(path, 'w', newline='', encoding='utf-8') as fh:
        w = csv.writer(fh)
        w.writerow(header)
        w.writerows(rows)
    print(f"      wrote {name} ({len(rows)} rows)")
    return path


def main():
    print("=" * 78)
    print("Phase 2E-1: NPC & AI System Reverse Engineering")
    print("=" * 78)

    db = DB(DB_PATH)
    ref = RefIndex()
    ev = EvidenceIndex()

    all_classes = db.classes()
    all_funcs = db.functions()
    all_states = db.states()
    print(f"Reference class sources indexed: {len(ref.contents)}")
    print(f"DB: {len(all_classes)} classes, {len(all_funcs)} functions, "
          f"{len(all_states)} states")

    resolver = HierarchyResolver(db, ref)
    id2name = resolver.id2name
    id2pkg = resolver.id2pkg

    state_name = {s['state_id']: s['state_name'] for s in all_states}

    # ==================================================================
    # 1. Discover NPC/AI classes
    # ==================================================================
    print("\n[1/16] Discovering NPC/AI classes ...")
    npc_ai = []
    for r in all_classes:
        cname = r['class_name']
        if is_excluded(cname):
            continue
        chain = resolver.chain(r['class_id'])
        if not (set(chain) & AI_ROOT_CLASSES):
            continue
        kind = 'Controller' if 'Controller' in chain else 'Pawn'
        npc_ai.append({
            'class_id': r['class_id'],
            'class_name': cname,
            'package': id2pkg.get(r['class_id'], '?'),
            'package_id': r['package_id'],
            'full_path': r['full_path'],
            'parent': r['parent_class_name'],
            'chain': chain,
            'kind': kind,
            'depth': len(chain),
        })
    print(f"      NPC/AI classes: {len(npc_ai)} "
          f"(Controllers={sum(1 for c in npc_ai if c['kind']=='Controller')}, "
          f"Pawns={sum(1 for c in npc_ai if c['kind']=='Pawn')})")

    npc_ids = {c['class_id'] for c in npc_ai}

    for c in npc_ai:
        ev.add('class_discovery', f"{c['package']}.{c['class_name']}",
               'inherits: ' + ' -> '.join(c['chain']), CONFIRMED,
               'DB classes/class_inheritance + ref declarations')

    # ---- deliverable 01 ----
    write_csv('01_npc_ai_class_inventory.csv',
              ['class_id', 'class_name', 'package', 'kind', 'parent_class_name',
               'inheritance_depth', 'inheritance_chain', 'full_path',
               'reference_source_found', 'evidence_id'],
              [[c['class_id'], c['class_name'], c['package'], c['kind'],
                c['parent'] or '', c['depth'], ' -> '.join(c['chain']),
                c['full_path'],
                'yes' if ref.find_class(c['class_name']) else 'no',
                f"E2E-{i+1:05d}"] for i, c in enumerate(npc_ai)])

    # ==================================================================
    # 2. Function inventory
    # ==================================================================
    print("[2/16] Building NPC/AI function inventory ...")
    npc_funcs = []
    for f in all_funcs:
        if f['class_id'] not in npc_ids:
            continue
        fname = f['function_name'] or ''
        sname = state_name.get(f['state_id']) if f['state_id'] else None
        if not fname:
            # full_path: Package.Class[.State].Function
            fname = f['full_path'].rsplit('.', 1)[-1]
        d = dict(f)
        d['resolved_name'] = fname
        d['state_name'] = sname
        d['class_name'] = id2name.get(f['class_id'], '?')
        d['package'] = id2pkg.get(f['class_id'], '?')
        d['domains'] = classify_function(fname, f['full_path'])
        npc_funcs.append(d)
    print(f"      NPC/AI functions: {len(npc_funcs)} "
          f"(state-scoped={sum(1 for f in npc_funcs if f['is_state_scoped'])})")

    # ---- deliverable 02 ----
    write_csv('02_npc_ai_function_inventory.csv',
              ['function_id', 'class_name', 'package', 'function_name',
               'full_path', 'is_state_scoped', 'state_name', 'function_type',
               'native_status', 'body_status', 'domains'],
              [[f['function_id'], f['class_name'], f['package'],
                f['resolved_name'], f['full_path'], f['is_state_scoped'],
                f['state_name'] or '', f['function_type'], f['native_status'],
                f['body_status'], ';'.join(f['domains'])]
               for f in npc_funcs])

    # ==================================================================
    # 3. AI state machine
    # ==================================================================
    print("[3/16] Extracting AI state machine ...")
    ai_states = []
    for s in all_states:
        if s['class_id'] not in npc_ids:
            continue
        ai_states.append({
            'state_id': s['state_id'],
            'class_id': s['class_id'],
            'class_name': id2name.get(s['class_id'], '?'),
            'package': id2pkg.get(s['class_id'], '?'),
            'state_name': s['state_name'],
            'parent_state': s['parent_state'],
        })

    # reference state declarations per class
    ref_states = {}      # class_name -> {state_name: parent}
    ref_state_lines = {}  # class_name -> {state_name: line}
    for cname in {c['class_name'] for c in npc_ai}:
        fp, txt = ref.get(cname)
        if not txt:
            continue
        parsed = parse_ref_states(txt)
        if parsed:
            ref_states[cname] = {n: p for n, p, l in parsed}
            ref_state_lines[cname] = {n: l for n, p, l in parsed}

    # function counts per state
    state_func_count = Counter()
    for f in npc_funcs:
        if f['is_state_scoped'] and f['state_id']:
            state_func_count[f['state_id']] += 1

    for st in ai_states:
        st['function_count'] = state_func_count.get(st['state_id'], 0)
        cls = st['class_name']
        if cls in ref_states:
            st['ref_confirmed'] = st['state_name'] in ref_states[cls]
            st['ref_parent'] = ref_states[cls].get(st['state_name'])
            st['ref_line'] = ref_state_lines[cls].get(st['state_name'])
        else:
            st['ref_confirmed'] = None
            st['ref_parent'] = None
            st['ref_line'] = None

    n_conf = sum(1 for s in ai_states if s['ref_confirmed'] is True)
    n_den = sum(1 for s in ai_states if s['ref_confirmed'] is False)
    n_na = sum(1 for s in ai_states if s['ref_confirmed'] is None)
    print(f"      NPC/AI states: {len(ai_states)} "
          f"(ref-confirmed={n_conf}, not-in-ref={n_den}, no-ref={n_na})")

    for st in ai_states:
        if st['ref_confirmed'] is True:
            ev.add('state_declaration',
                   f"{st['class_name']}.{st['state_name']}",
                   f"declared at {st['class_name']}.uc:{st['ref_line']}"
                   + (f" extends {st['ref_parent']}" if st['ref_parent'] else ''),
                   CONFIRMED, 'ref/v1407-stp (or kizoky) source')
        elif st['ref_confirmed'] is False:
            ev.add('state_declaration',
                   f"{st['class_name']}.{st['state_name']}",
                   'state present in v5100 DB but absent from v1407 reference source',
                   CORROBORATED, 'DB states vs ref source diff')

    write_csv('03_ai_state_machine.csv',
              ['state_id', 'class_name', 'package', 'state_name', 'parent_state',
               'function_count', 'ref_confirmed', 'ref_declared_parent',
               'ref_line'],
              [[s['state_id'], s['class_name'], s['package'], s['state_name'],
                s['parent_state'] or '', s['function_count'],
                {True: 'yes', False: 'no', None: 'n/a'}[s['ref_confirmed']],
                s['ref_parent'] or '', s['ref_line'] or '']
               for s in ai_states])

    # ==================================================================
    # 4-9. Seven core systems (domain CSVs)
    # ==================================================================
    print("[4/16] Generating seven core-system deliverables ...")

    # Build name->function index for cross-referencing calls
    func_by_class_name = defaultdict(set)
    for f in npc_funcs:
        func_by_class_name[f['class_name']].add(f['resolved_name'])

    def domain_rows(domain_key):
        rows = []
        for f in npc_funcs:
            if domain_key not in f['domains']:
                continue
            rows.append([
                f['class_name'], f['package'], f['resolved_name'],
                f['full_path'], f['is_state_scoped'], f['state_name'] or '',
                f['function_type'], f['native_status'], f['body_status'],
                ';'.join(d for d in f['domains']),
            ])
        return rows

    domain_header = ['class_name', 'package', 'function_name', 'full_path',
                     'is_state_scoped', 'state_name', 'function_type',
                     'native_status', 'body_status', 'all_domains']

    for num, (key, fname) in enumerate([
        ('lifecycle', '04_npc_lifecycle.csv'),
        ('perception', '05_perception_decision.csv'),
        ('relationships', '06_relationships_social.csv'),
        ('movement', '07_movement_navigation.csv'),
        ('combat', '08_combat_ai.csv'),
        ('damage_death', '09_damage_death.csv'),
    ]):
        rows = domain_rows(key)
        write_csv(fname, domain_header, rows)

    # ==================================================================
    # 10. Function-level evidence (deep call analysis)
    # ==================================================================
    print("[5/16] Extracting function-level call evidence (core classes) ...")
    core_names = set(CORE_CLASSES)
    evidence_rows = []
    analysed = 0
    for f in npc_funcs:
        if f['class_name'] not in core_names:
            continue
        if f['body_status'] != 'has_body':
            evidence_rows.append([
                f['class_name'], f['resolved_name'], f['state_name'] or '',
                f['full_path'], 'no_body', 0, 0, 0, 0, '', '', '',
                'no decompiled body available'])
            continue
        path = find_decompiled(f['package'], f['class_name'],
                               f['resolved_name'], f['state_name'])
        if not path:
            evidence_rows.append([
                f['class_name'], f['resolved_name'], f['state_name'] or '',
                f['full_path'], 'file_missing', 0, 0, 0, 0, '', '', '',
                'decompiled .uc not located'])
            continue
        txt = read_file(path)
        info = classify_calls(txt)
        analysed += 1
        # determine evidence grade
        if info['direct_calls']:
            grade = CONFIRMED
        elif info['virtual_calls']:
            grade = CORROBORATED
        elif info['nfun_count']:
            grade = UNKNOWN
        else:
            grade = INFERRED
        rel = os.path.relpath(path, ROOT)
        evidence_rows.append([
            f['class_name'], f['resolved_name'], f['state_name'] or '',
            f['full_path'], 'body', len(info['direct_calls']),
            len(info['virtual_calls']), info['nfun_count'],
            len(info['casts']),
            ';'.join(info['direct_calls'][:40]),
            ';'.join(info['virtual_calls'][:40]),
            ';'.join(info['casts'][:20]),
            f"grade={grade}; src={rel}",
        ])
    print(f"      analysed {analysed} function bodies in {len(core_names)} core classes")

    write_csv('10_function_evidence.csv',
              ['class_name', 'function_name', 'state_name', 'full_path',
               'body_status', 'direct_call_count', 'virtual_call_count',
               'nfun_macro_count', 'cast_count', 'direct_calls',
               'virtual_calls', 'casts', 'note'],
              evidence_rows)

    # ==================================================================
    # 11. Cross-version comparison
    # ==================================================================
    print("[6/16] Cross-version comparison (v5100 vs v1407-stp vs v1407-kizoky) ...")
    cross_rows = []
    for cls, pkg in CROSS_VERSION_TARGETS:
        # v5100 (DB) side
        db_ids = [cid for cid, nm in id2name.items()
                  if nm == cls and id2pkg.get(cid) == pkg]
        v5100_funcs = set()
        v5100_states = set()
        for cid in db_ids:
            for f in npc_funcs:
                if f['class_id'] == cid:
                    v5100_funcs.add(f['resolved_name'])
            for s in ai_states:
                if s['class_id'] == cid:
                    v5100_states.add(s['state_name'])
        v5100_present = bool(db_ids)

        # reference side
        row = {
            'class': cls, 'package': pkg,
            'v5100_present': v5100_present,
            'v5100_functions': len(v5100_funcs),
            'v5100_states': len(v5100_states),
        }
        for label, root in (('stp', REF_STP), ('kizoky', REF_KIZ)):
            fp = os.path.join(root, pkg, 'Classes', cls + '.uc')
            if os.path.isfile(fp):
                txt = read_file(fp)
                fns = {n for n, l in parse_ref_functions(txt)}
                sts = {n for n, p, l in parse_ref_states(txt)}
                row[f'v1407_{label}_present'] = True
                row[f'v1407_{label}_functions'] = len(fns)
                row[f'v1407_{label}_states'] = len(sts)
                row[f'_{label}_fns'] = fns
                row[f'_{label}_sts'] = sts
            else:
                row[f'v1407_{label}_present'] = False
                row[f'v1407_{label}_functions'] = 0
                row[f'v1407_{label}_states'] = 0
                row[f'_{label}_fns'] = set()
                row[f'_{label}_sts'] = set()

        # overlap with v5100
        for label in ('stp', 'kizoky'):
            fns = row[f'_{label}_fns']
            sts = row[f'_{label}_sts']
            if v5100_funcs and fns:
                row[f'func_overlap_{label}'] = len(v5100_funcs & fns)
                row[f'func_v5100_only_{label}'] = len(v5100_funcs - fns)
                row[f'func_ref_only_{label}'] = len(fns - v5100_funcs)
            else:
                row[f'func_overlap_{label}'] = 0
                row[f'func_v5100_only_{label}'] = 0
                row[f'func_ref_only_{label}'] = 0
            if v5100_states and sts:
                row[f'state_overlap_{label}'] = len(v5100_states & sts)
            else:
                row[f'state_overlap_{label}'] = 0

        cross_rows.append(row)

    write_csv('11_cross_version_comparison.csv',
              ['class_name', 'package',
               'v5100_present', 'v5100_functions', 'v5100_states',
               'v1407_stp_present', 'v1407_stp_functions', 'v1407_stp_states',
               'v1407_kizoky_present', 'v1407_kizoky_functions',
               'v1407_kizoky_states',
               'stp_func_overlap', 'stp_func_v5100_only', 'stp_func_ref_only',
               'stp_state_overlap',
               'kizoky_func_overlap', 'kizoky_func_v5100_only',
               'kizoky_func_ref_only', 'kizoky_state_overlap'],
              [[r['class'], r['package'], r['v5100_present'],
                r['v5100_functions'], r['v5100_states'],
                r['v1407_stp_present'], r['v1407_stp_functions'],
                r['v1407_stp_states'],
                r['v1407_kizoky_present'], r['v1407_kizoky_functions'],
                r['v1407_kizoky_states'],
                r['func_overlap_stp'], r['func_v5100_only_stp'],
                r['func_ref_only_stp'], r['state_overlap_stp'],
                r['func_overlap_kizoky'], r['func_v5100_only_kizoky'],
                r['func_ref_only_kizoky'], r['state_overlap_kizoky']]
               for r in cross_rows])

    for r in cross_rows:
        if r['v5100_present'] and r['v1407_stp_present']:
            if r['func_overlap_stp'] > 0:
                ev.add('cross_version',
                       f"{r['package']}.{r['class']}",
                       f"{r['func_overlap_stp']}/{r['v5100_functions']} v5100 "
                       f"functions found in v1407-stp",
                       CORROBORATED, 'DB functions vs ref source function decls')

    # ==================================================================
    # 12. Class hierarchy JSON
    # ==================================================================
    print("[7/16] Writing class hierarchy ...")
    # Build tree grouped by kind
    hierarchy = {
        'controllers': [],
        'pawns': [],
        'base_chain': ['Object', 'Actor', 'Controller/Pawn', 'AIController',
                       'ScriptedController', 'FPSController', 'LambController',
                       'PersonController/AnimalController'],
    }
    for c in npc_ai:
        entry = {
            'class_id': c['class_id'],
            'class_name': c['class_name'],
            'package': c['package'],
            'parent': c['parent'],
            'chain': c['chain'],
            'function_count': sum(1 for f in npc_funcs if f['class_id'] == c['class_id']),
            'state_count': sum(1 for s in ai_states if s['class_id'] == c['class_id']),
            'has_ref_source': bool(ref.find_class(c['class_name'])),
        }
        (hierarchy['controllers'] if c['kind'] == 'Controller'
         else hierarchy['pawns']).append(entry)

    hierarchy['controllers'].sort(key=lambda x: (x['package'], x['class_name']))
    hierarchy['pawns'].sort(key=lambda x: (x['package'], x['class_name']))
    with open(os.path.join(OUT, '12_class_hierarchy.json'), 'w', encoding='utf-8') as fh:
        json.dump(hierarchy, fh, indent=2)
    print(f"      wrote 12_class_hierarchy.json "
          f"({len(hierarchy['controllers'])} controllers, "
          f"{len(hierarchy['pawns'])} pawns)")

    # ==================================================================
    # 13. Statistics JSON
    # ==================================================================
    print("[8/16] Computing statistics ...")
    func_types = Counter(f['function_type'] for f in npc_funcs)
    native_status = Counter(f['native_status'] for f in npc_funcs)
    body_status = Counter(f['body_status'] for f in npc_funcs)
    domain_counts = Counter()
    for f in npc_funcs:
        for d in f['domains']:
            domain_counts[d] += 1

    pkg_class_count = Counter(c['package'] for c in npc_ai)
    pkg_func_count = Counter(f['package'] for f in npc_funcs)

    top_controllers = sorted(
        [(c['class_name'], c['package'],
          sum(1 for f in npc_funcs if f['class_id'] == c['class_id']))
         for c in npc_ai if c['kind'] == 'Controller'],
        key=lambda x: -x[2])[:25]
    top_pawns = sorted(
        [(c['class_name'], c['package'],
          sum(1 for f in npc_funcs if f['class_id'] == c['class_id']))
         for c in npc_ai if c['kind'] == 'Pawn'],
        key=lambda x: -x[2])[:25]

    stats = {
        'phase': '2E-1',
        'generated': 'deterministic (no timestamp)',
        'source_sets': {
            'v5100_Linux': 'database/postal2_reverse.sqlite3 (primary)',
            'v1407-stp': 'ref/v1407-stp (comparison)',
            'v1407-kizoky': 'ref/v1407-kizoky (comparison)',
        },
        'totals': {
            'db_classes': len(all_classes),
            'db_functions': len(all_funcs),
            'db_states': len(all_states),
            'npc_ai_classes': len(npc_ai),
            'npc_ai_controllers': sum(1 for c in npc_ai if c['kind'] == 'Controller'),
            'npc_ai_pawns': sum(1 for c in npc_ai if c['kind'] == 'Pawn'),
            'npc_ai_functions': len(npc_funcs),
            'npc_ai_state_scoped_functions': sum(1 for f in npc_funcs if f['is_state_scoped']),
            'npc_ai_states': len(ai_states),
            'npc_ai_states_ref_confirmed': n_conf,
            'npc_ai_states_not_in_ref': n_den,
            'npc_ai_states_no_ref': n_na,
        },
        'function_types': dict(func_types),
        'native_status': dict(native_status),
        'body_status': dict(body_status),
        'domain_hits': dict(domain_counts),
        'classes_per_package': dict(pkg_class_count.most_common()),
        'functions_per_package': dict(pkg_func_count.most_common()),
        'top_controllers_by_function_count': top_controllers,
        'top_pawns_by_function_count': top_pawns,
        'reference_sources_indexed': len(ref.contents),
        'evidence_records': len(ev.records),
    }
    with open(os.path.join(OUT, '13_npc_ai_statistics.json'), 'w',
              encoding='utf-8') as fh:
        json.dump(stats, fh, indent=2)
    print(f"      wrote 13_npc_ai_statistics.json")

    # ==================================================================
    # 14. Unresolved items
    # ==================================================================
    print("[9/16] Recording unresolved items ...")
    unresolved = []
    # Functions with no body / unresolved body
    for f in npc_funcs:
        if f['body_status'] in ('placeholder', 'unresolved'):
            unresolved.append([
                'function', f"{f['class_name']}.{f['resolved_name']}",
                f['full_path'], f['body_status'],
                'no decompilable body (native-only or operator overload)',
                UNKNOWN])
    # Classes without reference source
    for c in npc_ai:
        if not ref.find_class(c['class_name']):
            unresolved.append([
                'class_reference', f"{c['package']}.{c['class_name']}",
                c['full_path'], 'no_ref_source',
                'no matching .uc in v1407-stp or v1407-kizoky',
                UNKNOWN])
    # States present in DB but not in ref
    for s in ai_states:
        if s['ref_confirmed'] is False:
            unresolved.append([
                'state_reference',
                f"{s['class_name']}.{s['state_name']}",
                f"state_id={s['state_id']}", 'ref_mismatch',
                'state in v5100 but not declared in v1407 reference source',
                CORROBORATED])
    # Functions whose decompiled file could not be located
    for row in evidence_rows:
        if row[4] in ('file_missing',):
            unresolved.append([
                'decompiled_file', f"{row[0]}.{row[1]}", row[3],
                'file_missing', row[12], UNKNOWN])

    write_csv('14_unresolved_items.csv',
              ['item_type', 'subject', 'location', 'status', 'detail',
               'confidence'], unresolved)

    # ==================================================================
    # 15. Evidence index
    # ==================================================================
    print("[10/16] Writing evidence index ...")
    write_csv('15_evidence_index.csv',
              ['evidence_id', 'kind', 'subject', 'detail', 'confidence',
               'source'],
              [[r['evidence_id'], r['kind'], r['subject'], r['detail'],
                r['confidence'], r['source']] for r in ev.records])

    # ==================================================================
    # Persist intermediate state for report/diagram generators
    # ==================================================================
    print("[11/16] Persisting analysis state ...")
    state_dump = {
        'npc_ai': npc_ai,
        'ai_states': ai_states,
        'stats': stats,
        'cross_rows': [
            {k: (sorted(v) if isinstance(v, set) else v)
             for k, v in r.items() if not k.startswith('_')}
            for r in cross_rows
        ],
        'core_classes': CORE_CLASSES,
        'domain_headers': domain_header,
        'top_controllers': top_controllers,
        'top_pawns': top_pawns,
    }
    with open('/tmp/phase2e_state.json', 'w', encoding='utf-8') as fh:
        json.dump(state_dump, fh, indent=2)

    db.close()
    print("\n" + "=" * 78)
    print("Core deliverables written to", OUT)
    print("=" * 78)


if __name__ == '__main__':
    main()
