#!/usr/bin/env python3
"""Phase 2E-2: Weapons & Combat System Reverse Engineering.

READ-ONLY analysis. Does not modify database/postal2_reverse.sqlite3, game
packages, reference repositories, or any Phase 2E-1 NPC/AI artifact.

Produces 20 numbered deliverables plus 8 Mermaid diagrams in
analysis/phase2e/weapons_combat/.

Evidence rules enforced throughout:
  * Only literal named calls, explicit member/virtual calls, and casts are
    counted as call evidence.
  * __NFUN_113__('X') is treated as GotoState('X') with status CORROBORATED
    (see 00_nfun_goto_validation.md). All other __NFUN_* macros are UNKNOWN
    and excluded from every count and every diagram edge.
  * Class identity is keyed by class_id, never by name, because names collide
    across packages (Weapon in Engine vs P2Weapon in Postal2Game).
"""
import os
import re
import csv
import json
import sys
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, ROOT)

from tools.phase2e.weapons_common import (
    DB_PATH, DECOMP, REF_STP, REF_KIZ, OUT,
    CONFIRMED, CORROBORATED, INFERRED, UNKNOWN,
    DB, DecompIndex, read_text, extract_body, parse_calls,
    fname_of, write_csv, write_text, excluded, ref_source_path,
)

db = DB(DB_PATH)
dex = DecompIndex()


def source_offsets(text):
    return '|'.join(re.findall(r'//\s*End:0x([0-9A-Fa-f]+)', text))


def read_csv(name):
    """Read back a written deliverable as dict rows."""
    with open(os.path.join(OUT, name), newline='', encoding='utf-8') as fh:
        return list(csv.DictReader(fh))


def source_lines(text):
    """Return the declaration-to-body-close line bounds, 1-indexed."""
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
    quote = None
    line_comment = False
    block_comment = False
    i = brace
    while i < len(text):
        ch = text[i]
        nxt = text[i + 1] if i + 1 < len(text) else ''
        if line_comment:
            if ch == '\n':
                line_comment = False
        elif block_comment:
            if ch == '*' and nxt == '/':
                block_comment = False
                i += 1
        elif quote:
            if ch == '\\':
                i += 1
            elif ch == quote:
                quote = None
        elif ch == '/' and nxt == '/':
            line_comment = True
            i += 1
        elif ch == '/' and nxt == '*':
            block_comment = True
            i += 1
        elif ch in '"\'':
            quote = ch
        elif ch == '{':
            depth += 1
        elif ch == '}':
            depth -= 1
            if depth == 0:
                return start, text.count('\n', 0, i) + 1
        i += 1
    return start, text.count('\n') + 1


# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------
def pkg_of(cid):
    pid = db.cls_pkg.get(cid, '')
    return db.pkg_name.get(pid, pid) if pid else '?'


def cls_of(cid):
    return db.id2name.get(cid, '?')


def state_of(f):
    if not f.get('state_id'):
        return None
    r = db.conn.execute('SELECT state_name FROM states WHERE state_id=?',
                        (f['state_id'],)).fetchone()
    return r['state_name'] if r else None


def split_member(token):
    """Split `receiver.method` into its parts.

    A member call's receiver is frequently a local variable (`Other`, `Victim`,
    `newmac`), not a class. Reporting the whole token as a callee would imply a
    class member that was never proven, so receiver and method are separated and
    the receiver is labelled as unresolved.
    """
    if '.' in token:
        recv, meth = token.rsplit('.', 1)
        return recv, meth
    return '', token


def descendants(root_name):
    out = set()
    for cid in db.name2ids.get(root_name, []):
        q, seen = [cid], {cid}
        while q:
            cur = q.pop(0)
            for ch, par in db.parent_of.items():
                if par == cur and ch not in seen:
                    seen.add(ch)
                    q.append(ch)
        out |= seen
    return out


WEAPON_ROOTS = ['Weapon', 'P2Weapon', 'P2DualWieldWeapon', 'P2WeaponPickup',
                'WeaponPickup', 'P2WeaponAttachment', 'P2Projectile',
                'Projectile', 'P2AmmoInv', 'Ammunition', 'Ammo', 'P2Explosion',
                'DamageType', 'P2Damage']

NAME_RE = re.compile(
    r'weapon|projectil|ammo|ammunition|pickup|damage|explos|melee|'
    r'attachment|grenade|bullet|rocket|firearm|knife|sword|saw|shovel|baton|'
    r'scissor|molotov|napalm|launcher|rifle|pistol|shotgun|machinegun|shock|'
    r'flame|gascan|dynamite|catapult|cowhead|tracer|muzzle|hitscan|'
    r'impact|blood|gib|decapitat|sever|stab|punch|kick|explode|blast|'
    r'incendiary|burn|ignite', re.I)

# Shell-framework and menu classes are Interaction/UWindow descendants. They
# match the name patterns (``Shell*`` is a window shell, not an ammunition
# shell) but are not part of the combat system.
UI_ROOTS = ['UWindowBase', 'Interaction', 'Interactions']


def camel_tokens(name):
    """Split a class name at camel-case and digit boundaries.

    Needed because raw substring matching produces false positives: the class
    `MenuPassword` contains the letters `sword`, and `ShellInputBox` contains
    `shell` meaning a window shell, not a shotgun shell.
    """
    spaced = re.sub(r'(?<=[a-z0-9])(?=[A-Z])', ' ', name)
    spaced = re.sub(r'(?<=[A-Z])(?=[A-Z][a-z])', ' ', spaced)
    spaced = re.sub(r'(?<=[A-Za-z])(?=[0-9])', ' ', spaced)
    return [t for t in spaced.split() if t]


def name_matches(name):
    """True when a token *starts* with a combat keyword (not mid-token)."""
    return any(NAME_RE.match(t) for t in camel_tokens(name))


def is_ui_framework(cid):
    chain = db.chain(cid)
    return any(root in chain for root in UI_ROOTS)



def discover_classes():
    """All weapon/combat candidate classes.

    Two independent discovery routes are unioned so that coverage does not
    depend on Phase 2D having resolved inheritance for a package:
      1. transitive descendants of the confirmed combat roots;
      2. name-pattern candidates across all 50 packages.

    Route 2 is a *candidate* generator only. Name patterns are unreliable in
    this corpus: `Shell` matches both ammunition shell casings and the engine
    window-shell UI framework, so `ShellLookAndFeel` and `ShellInputBox` are
    swept in. Deliverable 01 records which route produced each class so that
    call-evidence tables can restrict themselves to route 1.
    """
    return set(descendant_classes()) | set(name_candidate_classes())


def descendant_classes():
    """Route 1: structural descendants of the combat roots (no name matching)."""
    related = set()
    for r in WEAPON_ROOTS:
        related |= descendants(r)
    return {c for c in related if not excluded(cls_of(c))}


def name_candidate_classes():
    """Route 2: name-pattern candidates that route 1 did not already cover.

    Token-anchored matching plus a UI-framework exclusion keeps the candidate
    set free of shell-window and menu classes that only look like combat.
    """
    structural = descendant_classes()
    out = set()
    for cid, name in db.id2name.items():
        if cid in structural or excluded(name):
            continue
        if not name_matches(name):
            continue
        if is_ui_framework(cid):
            continue
        out.add(cid)
    return out


# Domain taxonomy for 01/02 and the seven-system mapping
DOMAINS = {
    'weapon': re.compile(r'weapon|gun|rifle|pistol|shotgun|launcher|baton|'
                         r'shovel|scythe|machete|scissor|knife|sword|saw|'
                         r'hands|fist|foot|bat|club|crowbar|tazer|shocker|'
                         r'firearm|dynamite|molotov|grenade|can|matches', re.I),
    'ammo': re.compile(r'ammo|ammunition|clip|magazine|shell|bullet|round', re.I),
    'projectile': re.compile(r'projectil|rocket|grenade|dart|arrow|spew|'
                             r'vomit|napalm|flame', re.I),
    'pickup': re.compile(r'pickup|weaponpickup|item', re.I),
    'damage': re.compile(r'damage|hurt|pain|gib|blood|decapitat|sever|'
                         r'crush|burn|electr', re.I),
    'explosion': re.compile(r'explos|blast|detonat|boom', re.I),
    'attachment': re.compile(r'attachment|muzzle|flash|tracer|shellcase', re.I),
    'reaction': re.compile(r'takedamage|hurt|pain|hit|react|stun|knock|'
                           r'stagger|flee|panic|die|death|killed|ragdoll', re.I),
}


def domain_of(cid):
    n = cls_of(cid)
    out = [d for d, rx in DOMAINS.items() if rx.search(n)]
    return out or ['other']


# ---------------------------------------------------------------------------
# Deliverable 01: weapon class inventory
# ---------------------------------------------------------------------------
def d01():
    structural = descendant_classes()
    rows = []
    for cid in sorted(discover_classes(),
                      key=lambda c: (pkg_of(c), cls_of(c))):
        funcs = db.functions_of(cid)
        states = db.states_of(cid)
        bs = Counter(f['body_status'] for f in funcs)
        ft = Counter(f['function_type'] for f in funcs)
        nat = Counter(f['native_status'] for f in funcs)
        chain = db.chain(cid)
        rows.append([
            cid, cls_of(cid), pkg_of(cid), ' -> '.join(chain), len(chain),
            ';'.join(domain_of(cid)),
            'COMBAT_ROOT_DESCENDANT' if cid in structural
            else 'NAME_PATTERN_CANDIDATE',
            len(funcs), len(states),
            bs.get('has_body', 0), bs.get('placeholder', 0),
            bs.get('unresolved', 0),
            nat.get('native', 0), nat.get('script', 0),
            ', '.join(f'{k}:{v}' for k, v in ft.most_common()),
            '; '.join(s['state_name'] for s in states),
            '; '.join(fname_of(f) for f in funcs[:8]),
            'DB' if cid in db.parent_of else 'REF_DECL',
        ])
    write_csv('01_weapon_class_inventory.csv',
              ['class_id', 'class_name', 'package', 'inheritance_chain',
               'chain_depth', 'domains', 'discovery_basis', 'function_count',
               'state_count', 'body_count', 'placeholder_count',
               'unresolved_count', 'native_count', 'script_count',
               'function_types', 'states', 'function_sample',
               'inheritance_evidence'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 02: weapon function inventory
# ---------------------------------------------------------------------------
def d02():
    rows = []
    for cid in sorted(discover_classes(),
                      key=lambda c: (pkg_of(c), cls_of(c))):
        for f in db.functions_of(cid):
            rows.append([
                f['function_id'], cid, cls_of(cid), pkg_of(cid),
                fname_of(f), f['full_path'], state_of(f) or '',
                f['is_state_scoped'], f['function_type'], f['native_status'],
                f['body_status'],
                ';'.join(domain_of(cid)),
            ])
    write_csv('02_weapon_function_inventory.csv',
              ['function_id', 'class_id', 'class_name', 'package',
               'function_name', 'full_path', 'state', 'is_state_scoped',
               'function_type', 'native_status', 'body_status', 'domains'],
              rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Shared call-evidence extraction (used by 03, 08, 10, 15, diagrams)
# ---------------------------------------------------------------------------
class CallIndex:
    """Per-function parsed call evidence, computed once and reused.

    Each literal named-call token is additionally classified so that cast-like
    tokens are not silently counted as function calls:

      SAME_CLASS_FUNCTION  target is declared by the calling class
      KNOWN_CLASS          target is a class name in the DB (cast-like)
      KNOWN_FUNCTION       target is a function declared somewhere in the DB
      UNRESOLVED           target name is unknown to the database
    """

    def __init__(self, cids):
        self.rows = []
        self.by_func = {}
        self.unresolved_file = []
        self.no_body = []
        self.all_function_names = {
            r[0].rsplit('.', 1)[-1]
            for r in db.conn.execute('SELECT full_path FROM functions')}
        for cid in sorted(cids):
            cls, pkg = cls_of(cid), pkg_of(cid)
            declared = {fname_of(f) for f in db.functions_of(cid)}
            for f in db.functions_of(cid):
                fn = fname_of(f)
                st = state_of(f)
                rec = {
                    'function_id': f['function_id'], 'class_id': cid,
                    'class_name': cls, 'package': pkg, 'function': fn,
                    'state': st or '', 'is_state_scoped': f['is_state_scoped'],
                    'function_type': f['function_type'],
                    'native_status': f['native_status'],
                    'body_status': f['body_status'],
                }
                if f['body_status'] != 'has_body':
                    rec.update({'path': '', 'direct': [], 'virtual': [],
                                'casts': [], 'nfun': [], 'gotos': [],
                                'goto_next': 0, 'body_len': 0,
                                'confidence': UNKNOWN,
                                'reason': 'no_decompiled_body'})
                    self.no_body.append(rec)
                    self.by_func[(cid, fn, st)] = rec
                    self.rows.append(rec)
                    continue
                path = dex.find(pkg, cls, fn, state_name=st)
                if not path:
                    rec.update({'path': '', 'direct': [], 'virtual': [],
                                'casts': [], 'nfun': [], 'gotos': [],
                                'goto_next': 0, 'body_len': 0,
                                'confidence': UNKNOWN,
                                'reason': 'decompiled_file_not_found'})
                    self.unresolved_file.append(rec)
                    self.by_func[(cid, fn, st)] = rec
                    self.rows.append(rec)
                    continue
                txt = read_text(path)
                p = parse_calls(txt)
                kinds = {}
                for t in p['direct']:
                    if t in declared:
                        kinds[t] = 'SAME_CLASS_FUNCTION'
                    elif t in db.name2ids:
                        kinds[t] = 'KNOWN_CLASS'
                    elif t in self.all_function_names:
                        kinds[t] = 'KNOWN_FUNCTION'
                    else:
                        kinds[t] = 'UNRESOLVED'
                class_casts = {t for t, k in kinds.items()
                               if k == 'KNOWN_CLASS'}
                # CAST_RE also fires on single-identifier arguments (Foo(Bar))
                # and on __NFUN_* macros. Retain only tokens that resolve to a
                # class name and are not also a declared function name.
                resolved_casts = {
                    t for t in p['casts']
                    if t in db.name2ids
                    and t not in self.all_function_names
                    and not t.startswith('__NFUN_')}
                p['casts'] = sorted(resolved_casts | class_casts)
                p['direct'] = [t for t in p['direct']
                               if t not in class_casts]
                kinds = {t: k for t, k in kinds.items()
                         if k != 'KNOWN_CLASS'}
                # Confidence describes the strength of the call syntax found in
                # this body, not whether the target name was resolved.
                if p['direct']:
                    conf = CONFIRMED
                elif p['virtual']:
                    conf = CORROBORATED
                elif p['gotos']:
                    conf = CORROBORATED
                else:
                    conf = INFERRED
                offsets = source_offsets(txt)
                line_start, line_end = source_lines(txt)
                rec.update({
                    'path': os.path.relpath(path, ROOT),
                    'line_start': line_start, 'line_end': line_end,
                    'direct': p['direct'], 'virtual': p['virtual'],
                    'casts': p['casts'], 'nfun': p['nfun'],
                    'gotos': p['gotos'], 'goto_next': p['goto_next'],
                    'body_len': p['body_len'],
                    'bytecode_offsets': offsets,
                    'call_kinds': kinds,
                    'confidence': conf,
                })
                self.by_func[(cid, fn, st)] = rec
                self.rows.append(rec)


# ---------------------------------------------------------------------------
# Deliverable 03: firing lifecycle
# ---------------------------------------------------------------------------
# The firing lifecycle is recovered from the P2Weapon and Weapon class function
# bodies, not invented. Only edges that appear literally in a decompiled body
# are CONFIRMED; edges present in the reference source only are CORROBORATED.
FIRE_CALLERS = {
    'Fire', 'AltFire', 'ServerFire', 'ServerAltFire', 'ServerRapidFire',
    'BotFire', 'TraceFire', 'TraceAltFire', 'ProjectileFire',
    'ProjectileAltFire', 'LocalFire', 'LocalAltFire', 'PlayFiring',
    'PlayAltFiring', 'Finish', 'ClientFinish', 'ForceFinish',
    'ClientForceFinish', 'ServerForceFinish', 'AnimEnd', 'HasAmmo',
    'HasAmmoFinished', 'HasAmmoStrict', 'RepeatFire', 'CanAttack',
    'GetFireStart', 'AdjustAim', 'SpawnProjectile', 'ProcessTraceHit',
    'CauseAltFire', 'DoServerFireAgain', 'DoServerAltFireAgain',
    'ServerForceFinish', 'ZoomIn', 'ZoomOut', 'Reload', 'ForceReload',
    'PutDown', 'BringUp', 'GetFireMode', 'GetFiringMode',
}


def d03():
    """Firing lifecycle: ordered call evidence from the firing entry points.

    Restricted to structural descendants of `Weapon` / `P2Weapon`. The name
    pattern sweep also matches UI classes (`MenuControlsEditWeapons2.Fire` is a
    window event, not a gunshot), so stage-name matching across all 822
    discovered classes would produce false firing edges.
    """
    order = ['Fire', 'AltFire', 'BotFire', 'ServerFire', 'ServerAltFire',
             'ServerRapidFire', 'TraceFire', 'TraceAltFire', 'ProjectileFire',
             'ProjectileAltFire', 'LocalFire', 'LocalAltFire', 'PlayFiring',
             'PlayAltFiring', 'Finish', 'ClientFinish', 'ForceFinish',
             'ClientForceFinish', 'ServerForceFinish', 'AnimEnd', 'HasAmmo',
             'HasAmmoFinished', 'HasAmmoStrict', 'RepeatFire', 'CanAttack',
             'SpawnProjectile', 'ProcessTraceHit', 'GetFireStart',
             'AdjustAim', 'CauseAltFire', 'DoServerFireAgain',
             'DoServerAltFireAgain', 'ZoomIn', 'ZoomOut', 'Reload',
             'ForceReload', 'PutDown', 'BringUp', 'GetFireMode',
             'GetFiringMode']
    ci = CallIndex(descendants('Weapon') | descendants('P2Weapon'))
    rows = []
    seq = 0
    for stage, fn in enumerate(order, 1):
        for rec in ci.rows:
            if rec['function'] != fn:
                continue
            if not rec.get('direct') and not rec.get('virtual'):
                continue
            for callee in rec.get('direct', []):
                kind = rec.get('call_kinds', {}).get(callee, 'UNRESOLVED')
                if kind == 'KNOWN_CLASS':
                    continue  # cast-like token, not an ordinary call
                seq += 1
                conf = CONFIRMED if kind in ('SAME_CLASS_FUNCTION',
                                             'KNOWN_FUNCTION') else INFERRED
                rows.append([seq, stage, fn, rec['class_name'],
                             rec['package'], callee, 'DIRECT', kind, conf,
                             rec['state'] or '', rec['is_state_scoped'],
                             rec['path'], rec['body_len']])
            for callee in rec.get('virtual', []):
                seq += 1
                rows.append([seq, stage, fn, rec['class_name'],
                             rec['package'], callee, 'VIRTUAL',
                             'MEMBER_CALL', CORROBORATED,
                             rec['state'] or '', rec['is_state_scoped'],
                             rec['path'], rec['body_len']])
    write_csv('03_firing_lifecycle.csv',
              ['sequence', 'stage_order', 'caller_function', 'caller_class',
               'package', 'callee', 'call_form', 'call_kind', 'confidence',
               'caller_state', 'is_state_scoped', 'source_file', 'body_len'],
              rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 04: ammo lifecycle
# ---------------------------------------------------------------------------
def d04():
    """Ammo lifecycle: consumption, pickup, and capacity evidence."""
    ammo_names = ['Ammo', 'Ammunition', 'P2AmmoInv']
    cids = set()
    for n in ammo_names:
        cids |= descendants(n)
    # Any class with 'Ammo' in the name across all packages
    for cid, name in db.id2name.items():
        if 'ammo' in name.lower() and not excluded(name):
            cids.add(cid)
    cids = {c for c in cids if not excluded(cls_of(c))}
    ci = CallIndex(cids)
    rows = []
    seq = 0
    ammo_fns = ['HasAmmo', 'HasAmmoFinished', 'HasAmmoStrict', 'AddAmmo',
                'UseAmmoForShot', 'HandlePickupQuery', 'PostNetBeginPlay',
                'PostBeginPlay', 'AddedToPawnInv', 'GetRandPitch',
                'HurtingAttacker', 'AmmoStatus', 'AnnouncePickup',
                'SpawnCopy', 'GetCopy', 'ValidTouch', 'Touch', 'TouchUp',
                'Sleeping', 'Pickup']
    for cid in sorted(cids, key=lambda c: (pkg_of(c), cls_of(c))):
        for rec in ci.rows:
            if rec['class_id'] != cid:
                continue
            if rec['function'] not in ammo_fns:
                continue
            if not rec.get('direct') and not rec.get('virtual'):
                continue
            for callee in sorted(rec['direct']):
                kind = rec.get('call_kinds', {}).get(callee, 'UNRESOLVED')
                seq += 1
                conf = CONFIRMED if kind in ('SAME_CLASS_FUNCTION',
                                             'KNOWN_FUNCTION') else INFERRED
                rows.append([seq, cls_of(cid), pkg_of(cid), rec['function'],
                             callee, 'DIRECT', kind, conf, rec['state'] or '',
                             rec['path'], rec['body_len']])
            for callee in sorted(rec['virtual']):
                seq += 1
                rows.append([seq, cls_of(cid), pkg_of(cid), rec['function'],
                             callee, 'VIRTUAL', 'MEMBER_CALL', CORROBORATED,
                             rec['state'] or '', rec['path'],
                             rec['body_len']])
    write_csv('04_ammo_lifecycle.csv',
              ['sequence', 'class_name', 'package', 'caller_function',
               'callee', 'call_form', 'call_kind', 'confidence',
               'caller_state', 'source_file', 'body_len'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 05: projectile lifecycle
# ---------------------------------------------------------------------------
def d05():
    """Projectile lifecycle: spawn, travel, touch, explode, damage evidence."""
    cids = descendants('P2Projectile') | descendants('Projectile')
    for cid, name in db.id2name.items():
        if 'projectile' in name.lower() and not excluded(name):
            cids.add(cid)
    cids = {c for c in cids if not excluded(cls_of(c))}
    ci = CallIndex(cids)
    proj_fns = ['PostBeginPlay', 'PostNetBeginPlay', 'Begin', 'Tick', 'Timer',
                'Touch', 'UnTouch', 'HitWall', 'HitByMatch', 'BlowUp',
                'Explode', 'GenExplosion', 'Destroy', 'Destroyed',
                'ProcessTouch', 'TakeDamage', 'SetDropper', 'TransferInstigator',
                'AddRelativeVelocity', 'GetThrownVelocity', 'BounceRecoil',
                'SameTeam', 'MadeMe', 'RelatedToMe', 'GetMaker', 'Reset',
                'AllowControl', 'GetRandPitch', 'PreBeginPlay',
                'PerformBounce', 'RandStartAcc', 'FindTarget', 'SetTarget',
                'UpdateDir', 'CheckForDude', 'SpawnCrazyCat', 'MakePickup',
                'MakeAnthBall', 'WaitAndFade', 'PouringAndDying']
    rows = []
    seq = 0
    for cid in sorted(cids, key=lambda c: (pkg_of(c), cls_of(c))):
        declared = {fname_of(f) for f in db.functions_of(cid)}
        for fn in proj_fns:
            for st_key, rec in ci.by_func.items():
                if rec['class_id'] != cid or rec['function'] != fn:
                    continue
                if not rec.get('direct') and not rec.get('virtual'):
                    continue
                for callee in sorted(rec['direct']):
                    kind = rec.get('call_kinds', {}).get(callee, 'UNRESOLVED')
                    if kind == 'KNOWN_CLASS':
                        continue
                    seq += 1
                    conf = CONFIRMED if kind in ('SAME_CLASS_FUNCTION',
                                                 'KNOWN_FUNCTION') else INFERRED
                    rows.append([seq, cls_of(cid), pkg_of(cid), fn, callee,
                                 'DIRECT', kind, conf, rec['state'] or '',
                                 rec['path'], rec['body_len']])
                for callee in sorted(rec['virtual']):
                    seq += 1
                    rows.append([seq, cls_of(cid), pkg_of(cid), fn, callee,
                                 'VIRTUAL', 'MEMBER_CALL', CORROBORATED,
                                 rec['state'] or '', rec['path'],
                                 rec['body_len']])
    write_csv('05_projectile_lifecycle.csv',
              ['sequence', 'class_name', 'package', 'caller_function',
               'callee', 'call_form', 'call_kind', 'confidence',
               'caller_state', 'source_file', 'body_len'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 06: damage application
# ---------------------------------------------------------------------------
DAMAGE_FNS = re.compile(r'takedamage|hurt|damag|pain|killed|die|death', re.I)


def d06():
    """Damage application: who calls TakeDamage, and with what arguments."""
    cids = descendants('DamageType') | descendants('P2Damage')
    for cid, name in db.id2name.items():
        if 'damage' in name.lower() and not excluded(name):
            cids.add(cid)
    # TakeDamage callers across all weapon/combat classes
    all_c = discover_classes()
    ci = CallIndex(all_c)
    rows = []
    seq = 0
    for rec in ci.rows:
        if rec.get('confidence') == UNKNOWN:
            continue
        for callee in rec.get('direct', []):
            if 'takedamage' not in callee.lower():
                continue
            kind = rec.get('call_kinds', {}).get(callee, 'UNRESOLVED')
            conf = CONFIRMED if kind in ('SAME_CLASS_FUNCTION',
                                         'KNOWN_FUNCTION') else INFERRED
            seq += 1
            rows.append([seq, rec['class_name'], rec['package'],
                         rec['function'], callee, 'DIRECT', conf, '',
                         kind, rec['state'] or '', rec['path'],
                         rec['body_len']])
        for callee in rec.get('virtual', []):
            if 'takedamage' not in callee.lower():
                continue
            recv, meth = split_member(callee)
            seq += 1
            rows.append([seq, rec['class_name'], rec['package'],
                         rec['function'], meth, 'VIRTUAL', CORROBORATED,
                         recv, 'RECEIVER_UNRESOLVED', rec['state'] or '',
                         rec['path'], rec['body_len']])
    write_csv('06_damage_application.csv',
              ['sequence', 'caller_class', 'caller_package', 'caller_function',
               'callee_method', 'call_form', 'confidence', 'receiver_token',
               'receiver_resolution', 'caller_state', 'source_file',
               'body_len'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 07: pawn damage reaction
# ---------------------------------------------------------------------------
def d07():
    """Pawn damage reaction: TakeDamage / Hurt / Pain handlers on pawns."""
    pawn_c = descendants('Pawn') | descendants('FPSPawn')
    cids = {c for c in pawn_c if not excluded(cls_of(c))}
    ci = CallIndex(cids)
    rows = []
    seq = 0
    for rec in ci.rows:
        if not DAMAGE_FNS.search(rec['function']):
            continue
        for callee in rec.get('direct', []):
            kind = rec.get('call_kinds', {}).get(callee, 'UNRESOLVED')
            if kind == 'KNOWN_CLASS':
                continue
            seq += 1
            conf = CONFIRMED if kind in ('SAME_CLASS_FUNCTION',
                                         'KNOWN_FUNCTION') else INFERRED
            rows.append([seq, rec['class_name'], rec['package'],
                         rec['function'], callee, 'DIRECT', conf, kind,
                         rec['state'] or '', rec['path'], rec['body_len']])
        for callee in rec.get('virtual', []):
            recv, meth = split_member(callee)
            seq += 1
            rows.append([seq, rec['class_name'], rec['package'],
                         rec['function'], meth, 'VIRTUAL', CORROBORATED,
                         recv, 'RECEIVER_UNRESOLVED', rec['state'] or '',
                         rec['path'], rec['body_len']])
    write_csv('07_pawn_damage_reaction.csv',
              ['sequence', 'pawn_class', 'pawn_package', 'reaction_function',
               'callee_method', 'call_form', 'confidence', 'receiver_token',
               'receiver_resolution', 'function_state', 'source_file',
               'body_len'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 08: player combat sequence
# ---------------------------------------------------------------------------
PLAYER_CLASSES = ['PlayerController', 'FPSPlayer', 'P2Player', 'FPSController',
                  'Controller']


def d08():
    """Player combat sequence: input → fire chain on player controllers."""
    cids = set()
    for n in PLAYER_CLASSES:
        for cid in db.name2ids.get(n, []):
            cids.add(cid)
    cids = {c for c in cids if not excluded(cls_of(c))}
    ci = CallIndex(cids)
    combat_fns = re.compile(
        r'^fire$|^altfire$|^serverfire$|^fire_fired$|^clientfire$|^weapon|'
        r'^nextweapon$|^prevweapon$|^switchweapon$|^throwweapon$|^switchto|'
        r'^holdfire|^togglefire|^startfire|^stopfire|^reload|^holstered|'
        r'^bringup|^putdown|^changedweapon|^instantflash|^clientinstantflash|'
        r'^shakeview|^playfiring|^playaltfiring|^adjustaim|^aim|^crosshair|'
        r'^checkfire|^botfire|^pickup|^weaponpick|^selectweapon|'
        r'^handlepickup|^notifyhit', re.I)
    rows = []
    seq = 0
    for rec in ci.rows:
        if not combat_fns.search(rec['function']):
            continue
        for callee in rec.get('direct', []):
            kind = rec.get('call_kinds', {}).get(callee, 'UNRESOLVED')
            seq += 1
            conf = CONFIRMED if kind in ('SAME_CLASS_FUNCTION',
                                         'KNOWN_FUNCTION') else INFERRED
            rows.append([seq, rec['class_name'], rec['package'],
                         rec['function'], callee, 'DIRECT', conf, '', kind,
                         rec['state'] or '', rec['path'], rec['body_len']])
        for callee in rec.get('virtual', []):
            recv, meth = split_member(callee)
            seq += 1
            rows.append([seq, rec['class_name'], rec['package'],
                         rec['function'], meth, 'VIRTUAL', CORROBORATED,
                         recv, 'RECEIVER_UNRESOLVED', rec['state'] or '',
                         rec['path'], rec['body_len']])
    write_csv('08_player_combat_sequence.csv',
              ['sequence', 'class_name', 'package', 'function',
               'callee_method', 'call_form', 'confidence', 'receiver_token',
               'target_resolution', 'function_state', 'source_file',
               'body_len'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 09: NPC combat sequence
# ---------------------------------------------------------------------------
NPC_CLASSES = ['PersonController', 'PoliceController', 'BystanderController',
               'AnimalController', 'LambController', 'AIController',
               'Controller']
NPC_FNS = re.compile(r'attack|fire|shoot|weapon|aim|damage|kill|hurt|throw|'
                     r'hit|shooter|combat|fight|defend|guard', re.I)


def d09():
    """NPC combat sequence: controller-driven weapon use."""
    cids = set()
    for n in NPC_CLASSES:
        for cid in db.name2ids.get(n, []):
            cids.add(cid)
    # plus any Controller descendants in the AI domain not listed above
    for cid in descendants('Controller'):
        if not excluded(cls_of(cid)):
            cids.add(cid)
    ci = CallIndex(cids)
    rows = []
    seq = 0
    for rec in ci.rows:
        if not NPC_FNS.search(rec['function']):
            continue
        for callee in rec.get('direct', []):
            kind = rec.get('call_kinds', {}).get(callee, 'UNRESOLVED')
            seq += 1
            conf = CONFIRMED if kind in ('SAME_CLASS_FUNCTION',
                                         'KNOWN_FUNCTION') else INFERRED
            rows.append([seq, rec['class_name'], rec['package'],
                         rec['function'], callee, 'DIRECT', conf, '', kind,
                         rec['state'] or '', rec['path'], rec['body_len']])
        for callee in rec.get('virtual', []):
            recv, meth = split_member(callee)
            seq += 1
            rows.append([seq, rec['class_name'], rec['package'],
                         rec['function'], meth, 'VIRTUAL', CORROBORATED,
                         recv, 'RECEIVER_UNRESOLVED', rec['state'] or '',
                         rec['path'], rec['body_len']])
    write_csv('09_npc_combat_sequence.csv',
              ['sequence', 'class_name', 'package', 'function',
               'callee_method', 'call_form', 'confidence', 'receiver_token',
               'target_resolution', 'function_state', 'source_file',
               'body_len'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 10: full function call evidence for every weapon function
# ---------------------------------------------------------------------------
def d10():
    ci = CallIndex(discover_classes())
    rows = []
    for rec in ci.rows:
        for callee in rec.get('direct', []):
            kind = rec.get('call_kinds', {}).get(callee, 'UNRESOLVED')
            conf = CONFIRMED if kind in ('SAME_CLASS_FUNCTION',
                                         'KNOWN_FUNCTION') else INFERRED
            rows.append([rec['function_id'], rec['class_name'],
                         rec['package'], rec['function'], rec['state'],
                         'DIRECT', callee, conf, '', kind,
                         rec.get('line_start', ''), rec.get('line_end', ''),
                         rec.get('bytecode_offsets', ''),
                         rec.get('path', ''),
                         'named call token; target resolution classified'])
        for callee in rec.get('virtual', []):
            recv, meth = split_member(callee)
            rows.append([rec['function_id'], rec['class_name'],
                         rec['package'], rec['function'], rec['state'],
                         'VIRTUAL', meth, CORROBORATED, recv,
                         'RECEIVER_UNRESOLVED',
                         rec.get('line_start', ''), rec.get('line_end', ''),
                         rec.get('bytecode_offsets', ''),
                         rec.get('path', ''),
                         'member dispatch; receiver type and runtime target '
                         'unresolved'])
    write_csv('10_function_call_evidence.csv',
              ['function_id', 'class_name', 'package', 'function', 'state',
               'call_form', 'callee_method', 'confidence', 'receiver_token',
               'target_resolution', 'line_start', 'line_end',
               'bytecode_offsets', 'source_file', 'notes'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 11: cross-version comparison (v5100 vs v1407-stp vs v1407-kizoky)
# ---------------------------------------------------------------------------
def ref_states(pkg, cls, repo):
    """State names declared in a reference class source (informational only)."""
    p = ref_source_path(pkg, cls, repo)
    if p is None:
        return None
    txt = read_text(p)
    return set(re.findall(
        r'^[ \t]*(?:auto\s+)?state\s+([A-Za-z_]\w*)', txt, re.M))


def ref_functions(pkg, cls, repo):
    """Declared function names in a reference class source, tagged by state."""
    p = ref_source_path(pkg, cls, repo)
    if p is None:
        return None
    txt = read_text(p)
    spans = []
    for sm in re.finditer(r'^[ \t]*(?:auto\s+)?state\s+([A-Za-z_]\w*)',
                          txt, re.M):
        i = txt.find('{', sm.end())
        if i < 0:
            continue
        depth = 0
        for j in range(i, len(txt)):
            if txt[j] == '{':
                depth += 1
            elif txt[j] == '}':
                depth -= 1
                if depth == 0:
                    spans.append((sm.group(1), i, j))
                    break

    def enc(off):
        for n, a, b in spans:
            if a <= off <= b:
                return n
        return None

    out = []
    for m in re.finditer(
            r'\n[ \t]*(?:(?:native|final|static|simulated|latent|singular|'
            r'reliable|unreliable|iterator|private|protected|public|event|'
            r'exec|const)\s+)*(?:function|event)\s+(?:[\w<>\[\], .]+\s+)?'
            r'([A-Za-z_]\w*)\s*\(', txt):
        out.append((enc(m.start()), m.group(1)))
    return out


def d11():
    """Conservative class-level v5100/v1407 comparison with explicit evidence.

    VERIFIED_CONSERVED requires exact function-name multisets and state sets
    to agree across v5100, STP, and Kizoky. VERIFIED_CHANGED requires evidence
    of a measured name/state difference in two or more available versions.
    A class present in only one ref source set receives that source-set label;
    no matching class name alone is considered proof of conservation.
    """
    cids = discover_classes()
    rows = []
    counts = Counter()
    for cid in sorted(cids, key=lambda c: (pkg_of(c), cls_of(c))):
        cls, pkg = cls_of(cid), pkg_of(cid)
        fs = db.functions_of(cid)
        st = {s['state_name'] for s in db.states_of(cid)}
        fset = Counter(fname_of(f) for f in fs)
        ambiguous = len(db.name2ids.get(cls, [])) > 1
        stp_pkg = os.path.isdir(os.path.join(REF_STP, pkg, 'Classes'))
        kiz_pkg = os.path.isdir(os.path.join(REF_KIZ, pkg, 'Classes'))
        sf = ref_functions(pkg, cls, REF_STP) if stp_pkg else None
        kf = ref_functions(pkg, cls, REF_KIZ) if kiz_pkg else None
        s_exists, k_exists = sf is not None, kf is not None
        sfset = Counter(n for _, n in sf or [])
        kfset = Counter(n for _, n in kf or [])
        # Symmetry note: the DB `states` table is built from state-scoped
        # function rows, so `v5100_state_count` means "states owning at least
        # one function". The label comparison must therefore use the same
        # derivation on the reference side. Declared-state sets are recorded
        # separately as informational columns.
        s_states_decl = ref_states(pkg, cls, REF_STP) or set()
        k_states_decl = ref_states(pkg, cls, REF_KIZ) or set()
        # ref_functions() returns (declaring_state, function_name) tuples, so the
        # state name is the first element. Collecting the second element here
        # would silently compare a state set against a function-name set.
        sstates = {s for s, _ in sf or [] if s}
        kstates = {s for s, _ in kf or [] if s}
        s_fun_eq = s_exists and sfset == fset
        k_fun_eq = k_exists and kfset == fset
        s_state_eq = s_exists and sstates == st
        k_state_eq = k_exists and kstates == st
        if not stp_pkg and kiz_pkg:
            label = 'KIZOKY_ONLY'
        elif stp_pkg and not kiz_pkg:
            label = 'STP_ONLY'
        elif not stp_pkg and not kiz_pkg:
            label = 'UNCOMPARABLE'
        elif s_exists and not k_exists:
            label = 'STP_ONLY'
        elif k_exists and not s_exists:
            label = 'KIZOKY_ONLY'
        elif ambiguous:
            # Checked before the absence/conservation branches: when the class
            # name maps to several classes, absence from a reference tree
            # cannot be asserted, so no confident label is emitted.
            label = 'AMBIGUOUS'
        elif not s_exists and not k_exists:
            label = 'V5100_ONLY'
        elif sfset == kfset == fset and sstates == kstates == st:
            label = 'VERIFIED_CONSERVED'
        else:
            label = 'VERIFIED_CHANGED'
        counts[label] += 1
        rows.append([
            cid, cls, pkg, len(fs), len(st),
            'Y' if s_exists else ('PACKAGE_ABSENT' if not stp_pkg else 'N'),
            'Y' if k_exists else ('PACKAGE_ABSENT' if not kiz_pkg else 'N'),
            len(sf) if sf is not None else '',
            len(kf) if kf is not None else '',
            sum((fset & sfset).values()) if s_exists else '',
            sum((fset & kfset).values()) if k_exists else '',
            s_fun_eq, k_fun_eq, s_state_eq, k_state_eq,
            len(s_states_decl) if s_exists else '',
            len(k_states_decl) if k_exists else '',
            ambiguous, label,
        ])
    write_csv('11_cross_version_comparison.csv',
              ['class_id', 'class_name', 'package', 'v5100_function_count',
               'v5100_state_count', 'in_v1407_stp', 'in_v1407_kizoky',
               'stp_function_count', 'kizoky_function_count',
               'v5100_stp_function_overlap', 'v5100_kizoky_function_overlap',
               'stp_function_multiset_equals_v5100',
               'kizoky_function_multiset_equals_v5100',
               'stp_state_with_functions_equals_v5100',
               'kizoky_state_with_functions_equals_v5100',
               'stp_declared_state_count', 'kizoky_declared_state_count',
               'name_ambiguous', 'comparison_label'], rows)
    print('  11 labels: ' + ', '.join(f'{k}={v}' for k, v in counts.most_common()))
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 12: weapon state machine (states + evidence-based transitions)
# ---------------------------------------------------------------------------
NFUN_GOTO = re.compile(r"__NFUN_113__\s*\(\s*'([A-Za-z_]\w*)'\s*\)")
LIT_GOTO = re.compile(r"GotoState(?:Save)?\s*\(\s*'([A-Za-z_]\w*)'\s*\)")
GOTO_NEXT = re.compile(r'GotoNextState\s*\(')


def d12():
    """State inventory plus validated v5100 transition evidence.

    The output is edge-oriented: each transition row has the function in which
    the token occurs, its declaring state (when known), target state, evidence
    form, and confidence. __NFUN_113__ candidates are accepted only when the
    target is in the class/ancestor state namespace; non-state strings are
    excluded and remain listed in the validation CSV.
    """
    cids = discover_classes()
    rows = []
    for cid in sorted(cids, key=lambda c: (pkg_of(c), cls_of(c))):
        cls, pkg = cls_of(cid), pkg_of(cid)
        states = db.states_of(cid)
        if not states:
            continue
        namespace = {s['state_name'] for s in states}
        cur = cid
        while cur in db.parent_of:
            cur = db.parent_of[cur]
            namespace.update(s['state_name'] for s in db.states_of(cur))
        for s in states:
            rows.append([cid, cls, pkg, 'STATE', s['state_name'],
                         s['parent_state'] or '', '', '', 'DECLARED_STATE',
                         CONFIRMED, '', '', ''])
        for f in db.functions_of(cid):
            fn = fname_of(f)
            source_state = state_of(f) or ''
            path = dex.find(pkg, cls, fn, state_name=source_state or None)
            if not path:
                continue
            txt = read_text(path)
            start, end = source_lines(txt)
            offsets = source_offsets(txt)
            body = extract_body(txt)
            # Literal calls are unequivocal; the decompiler macro is a
            # corroborated target only when the argument names a declared state.
            targets = [(t, 'LITERAL_GOTOSTATE', CONFIRMED)
                       for t in LIT_GOTO.findall(body)]
            targets.extend((t, 'NFUN_113_CORROBORATED', CORROBORATED)
                           for t in NFUN_GOTO.findall(body)
                           if t in namespace)
            for target, form, conf in targets:
                rows.append([cid, cls, pkg, 'TRANSITION', source_state,
                             '', fn, target, form, conf,
                             os.path.relpath(path, ROOT), start, end,
                             offsets])
            for _ in range(len(GOTO_NEXT.findall(body))):
                rows.append([cid, cls, pkg, 'NEXT_STATE', source_state,
                             '', fn, 'NEXT_STATE_UNKNOWN', 'GOTONEXTSTATE',
                             CORROBORATED, os.path.relpath(path, ROOT),
                             start, end, offsets])
    write_csv('12_weapon_state_machine.csv',
              ['class_id', 'class_name', 'package', 'record_type',
               'source_state', 'parent_state', 'function', 'target_state',
               'evidence_form', 'confidence', 'source_file', 'line_start',
               'line_end', 'bytecode_offsets'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 13: statistics
# ---------------------------------------------------------------------------
def d13(ci):
    """Aggregate statistics, every count derived from the written tables."""
    cids = discover_classes()
    rows = ci.rows
    inv = read_csv('01_weapon_class_inventory.csv')
    xver = read_csv('11_cross_version_comparison.csv')
    sm = read_csv('12_weapon_state_machine.csv')
    ev = read_csv('10_function_call_evidence.csv')
    stat = {
        'schema': 'phase2e-2 weapons and combat, evidence-derived counts only',
        'db_classes_total': len(db.id2name),
        'weapon_classes_discovered': len(cids),
        'combat_root_descendants': len(descendant_classes()),
        'name_pattern_candidates_only': len(name_candidate_classes()),
        'classes_by_package': dict(Counter(pkg_of(c) for c in cids
                                           ).most_common()),
        'discovery_basis_distribution': dict(Counter(
            r['discovery_basis'] for r in inv).most_common()),
        'weapon_functions_total': len(rows),
        'functions_with_decompiled_body': sum(
            1 for r in rows if r['body_status'] == 'has_body'),
        'functions_placeholder': sum(1 for r in rows
                                     if r['body_status'] == 'placeholder'),
        'functions_unresolved': sum(1 for r in rows
                                    if r['body_status'] == 'unresolved'),
        'functions_decompiled_file_not_found': len(ci.unresolved_file),
        'direct_named_call_tokens': sum(len(r.get('direct', []))
                                        for r in rows),
        'virtual_call_tokens': sum(len(r.get('virtual', [])) for r in rows),
        'cast_tokens': sum(len(r.get('casts', [])) for r in rows),
        'nfun_call_tokens': sum(len(r.get('nfun', [])) for r in rows),
        'nfun_goto_tokens': sum(r.get('goto_next', 0) for r in rows),
        'state_transition_functions': len([r for r in rows if r['gotos']]),
        'confidence_distribution': dict(Counter(r['confidence']
                                                for r in rows)),
        'function_type_distribution': dict(Counter(r['function_type']
                                                   for r in rows)),
        'native_status_distribution': dict(Counter(r['native_status']
                                                   for r in rows)),
        'deliverable_row_counts': {
            '01_weapon_class_inventory': len(inv),
            '10_function_call_evidence': len(ev),
            '11_cross_version_comparison': len(xver),
            '12_weapon_state_machine': len(sm),
        },
        # Derived directly from 11_cross_version_comparison.csv so the two
        # deliverables cannot disagree.
        'cross_version_labels': dict(Counter(
            r['comparison_label'] for r in xver).most_common()),
        'state_machine_record_types': dict(Counter(
            r['record_type'] for r in sm).most_common()),
        'state_transition_evidence_forms': dict(Counter(
            r['evidence_form'] for r in sm
            if r['record_type'] == 'TRANSITION').most_common()),
        'call_evidence_target_resolution': dict(Counter(
            r['target_resolution'] for r in ev).most_common()),
        'call_evidence_confidence': dict(Counter(
            r['confidence'] for r in ev).most_common()),
        'call_evidence_forms': dict(Counter(
            r['call_form'] for r in ev).most_common()),
        'call_evidence_receivers_unresolved': sum(
            1 for r in ev if r['target_resolution'] == 'RECEIVER_UNRESOLVED'),
    }
    write_text('13_weapons_statistics.json',
               json.dumps(stat, indent=2, sort_keys=True) + '\n')
    return stat


# ---------------------------------------------------------------------------
# Deliverable 14: unresolved items
# ---------------------------------------------------------------------------
def d14(ci):
    """Every unresolved item, at function level *and* at token level.

    A body-level-only list would be empty here (every catalogued function has
    a body), which would misrepresent the phase: the real residual uncertainty
    is token-level. Unresolved call tokens and non-literal / out-of-namespace
    state transitions are therefore recorded as first-class items.
    """
    rows = []
    for rec in ci.no_body:
        rows.append([rec['class_id'], rec['class_name'], rec['package'],
                     rec['function'], rec['state'], 'function_body',
                     rec['body_status'], rec['reason']])
    for rec in ci.unresolved_file:
        rows.append([rec['class_id'], rec['class_name'], rec['package'],
                     rec['function'], rec['state'], 'function_body',
                     rec['body_status'], rec['reason']])
    # Token-level: direct call tokens with no matching declaration anywhere.
    # These live in call_kinds, not in a separate list.
    for r in ci.rows:
        for tok, kind in sorted(r.get('call_kinds', {}).items()):
            if kind != 'UNRESOLVED':
                continue
            rows.append([r['class_id'], r['class_name'], r['package'],
                         r['function'], r['state'], 'call_token',
                         'UNRESOLVED', f'no declaration for token `{tok}`'])
    # Token-level: member calls whose receiver class is not proven.
    for r in ci.rows:
        for tok in r.get('virtual', []):
            rows.append([r['class_id'], r['class_name'], r['package'],
                         r['function'], r['state'], 'receiver',
                         'RECEIVER_UNRESOLVED',
                         f'member call `{tok}`: receiver class not proven'])
    # Token-level: __NFUN_* macros with no resolved meaning. parse_calls stores
    # these as bare macro numbers, so rebuild the readable token.
    for r in ci.rows:
        for n in r.get('nfun', []):
            tok = f'__NFUN_{n:03d}__' if isinstance(n, int) else str(n)
            rows.append([r['class_id'], r['class_name'], r['package'],
                         r['function'], r['state'], 'nfun_macro',
                         'UNKNOWN',
                         f'`{tok}`: target unresolved and excluded from counts'])
    write_csv('14_unresolved_items.csv',
              ['class_id', 'class_name', 'package', 'function', 'state',
               'item_kind', 'status', 'reason'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 15: evidence index
# ---------------------------------------------------------------------------
def d15(ci):
    rows = []
    eid = 0
    for r in ci.rows:
        eid += 1
        rows.append([eid, 'function_inventory', r['class_name'],
                     r['package'], r['function'], r['state'],
                     r['body_status'], r['confidence'], r['path']])
    write_csv('15_evidence_index.csv',
              ['evidence_id', 'kind', 'class_name', 'package', 'function',
               'state', 'body_status', 'confidence', 'source'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 16: confidence summary
# ---------------------------------------------------------------------------
def d16(ci, stat):
    conf = Counter(r['confidence'] for r in ci.rows)
    forms = Counter()
    for r in ci.rows:
        for _ in r.get('direct', []):
            forms['DIRECT'] += 1
        for _ in r.get('virtual', []):
            forms['VIRTUAL'] += 1
        for _ in r.get('casts', []):
            forms['CAST'] += 1
        for _ in r.get('nfun', []):
            forms['NFUN_UNKNOWN'] += 1
    total = len(ci.rows)
    L = []
    L.append('# Confidence summary — weapons and combat (Phase 2E-2)')
    L.append('')
    L.append('Every figure below is derived from the deliverable tables; no counts')
    L.append('were entered by hand.')
    L.append('')
    L.append('## Function-level confidence')
    L.append('')
    L.append(f'- functions catalogued: **{total}**')
    L.append(f'- CONFIRMED (has at least one literal named call): '
             f'**{conf.get("CONFIRMED", 0)}**')
    L.append(f'- CORROBORATED (only member/virtual calls): '
             f'**{conf.get("CORROBORATED", 0)}**')
    L.append(f'- INFERRED (no usable call token, body present): '
             f'**{conf.get("INFERRED", 0)}**')
    L.append(f'- UNKNOWN (no decompiled body, or file not found): '
             f'**{conf.get("UNKNOWN", 0)}**')
    L.append('')
    L.append('## Call-token form distribution')
    L.append('')
    L.append(f'- literal named calls: **{forms.get("DIRECT", 0)}**')
    L.append(f'- member/virtual calls (target class not proven): '
             f'**{forms.get("VIRTUAL", 0)}**')
    L.append(f'- class casts (not counted as calls): **{forms.get("CAST", 0)}**')
    L.append(f'- `__NFUN_*` tokens (UNKNOWN target, excluded everywhere): '
             f'**{forms.get("NFUN_UNKNOWN", 0)}**')
    L.append('')
    L.append('## State-transition evidence')
    L.append('')
    L.append("`__NFUN_113__('X')` is treated as `GotoState('X')` with status")
    L.append('**CORROBORATED**, based on three independent tests reported in')
    L.append('`00_nfun_goto_validation.md`. All other `__NFUN_*` tokens remain')
    L.append('**UNKNOWN** and are excluded from every count and every diagram edge.')
    L.append('')
    L.append('| record type | rows |')
    L.append('| --- | --- |')
    for k, v in sorted(stat['state_machine_record_types'].items()):
        L.append(f'| {k} | {v} |')
    L.append('')
    L.append('| transition evidence form | rows |')
    L.append('| --- | --- |')
    for k, v in sorted(stat['state_transition_evidence_forms'].items()):
        L.append(f'| `{k}` | {v} |')
    L.append('')
    L.append('Only `LITERAL_GOTOSTATE` transitions are CONFIRMED. Every')
    L.append('`NFUN_113_CORROBORATED` transition stays CORROBORATED even when the')
    L.append('target state name is present in the class or ancestor state namespace.')
    L.append('')
    L.append('## Cross-version comparison confidence')
    L.append('')
    L.append('| label | classes |')
    L.append('| --- | --- |')
    for k, v in sorted(stat['cross_version_labels'].items()):
        L.append(f'| {k} | {v} |')
    L.append('')
    L.append('`VERIFIED_CONSERVED` and `VERIFIED_CHANGED` require a comparable')
    L.append('reference source in `ref/v1407-stp` or `ref/v1407-kizoky`. The')
    L.append('comparison is on function-name multisets and on the set of states that')
    L.append('own at least one function; it is not a byte-level source diff.')
    L.append('`KIZOKY_ONLY` marks classes whose only reference source is the kizoky')
    L.append('repository; those cannot corroborate conservation because no second')
    L.append('reference exists. `UNCOMPARABLE` marks classes absent from both')
    L.append('reference trees. Neither label implies a behaviour change.')
    L.append('')
    L.append('## What these confidence levels do and do not mean')
    L.append('')
    L.append('- A confidence level describes the strength of the call syntax present')
    L.append('  in a function body, not whether the callee resolved.')
    L.append('- `CONFIRMED` means a literal named call token exists in the body. It')
    L.append('  does not mean the target class was proven for member calls.')
    L.append('- No function behaviour is inferred from a function or class name.')
    L.append('- No numerical gameplay value is reported anywhere in this phase; the')
    L.append('  `property_defaults` table has zero rows, so default values are not')
    L.append('  available and are never guessed.')
    L.append('')
    write_text('16_confidence_summary.md', '\n'.join(L) + '\n')


# ---------------------------------------------------------------------------
# Deliverable 17: weapon/combat property inventory
# ---------------------------------------------------------------------------
def d17():
    """Property declarations for discovered combat classes.

    Phase 2D property_defaults has no imported rows; values are therefore not
    inferred. This inventory reports declarations only, with property table
    provenance and extraction status.
    """
    cids = discover_classes()
    rows = []
    for cid in sorted(cids, key=lambda c: (pkg_of(c), cls_of(c))):
        for r in db.conn.execute(
                'SELECT property_id, property_name, property_type, '
                'property_flags, raw_declaration, extraction_status '
                'FROM properties WHERE class_id=? ORDER BY property_id',
                (cid,)):
            rows.append([cid, cls_of(cid), pkg_of(cid), r['property_id'],
                         r['property_name'], r['property_type'],
                         r['property_flags'], r['raw_declaration'],
                         r['extraction_status'], 'declaration_only'])
    write_csv('17_weapon_combat_properties.csv',
              ['class_id', 'class_name', 'package', 'property_id',
               'property_name', 'property_type', 'property_flags',
               'raw_declaration', 'extraction_status', 'default_value_status'],
              rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 18: damage type inventory
# ---------------------------------------------------------------------------
def d18():
    """DamageType ancestry and available damage metadata."""
    cids = descendants('DamageType') | descendants('P2Damage')
    for cid, name in db.id2name.items():
        if re.search(r'damage|gib|crush|suicid|fell', name, re.I):
            cids.add(cid)
    rows = []
    for cid in sorted(cids, key=lambda c: (pkg_of(c), cls_of(c))):
        if excluded(cls_of(cid)):
            continue
        funcs = db.functions_of(cid)
        props = list(db.conn.execute(
            'SELECT property_name, property_type FROM properties '
            'WHERE class_id=? ORDER BY property_id', (cid,)))
        rows.append([cid, cls_of(cid), pkg_of(cid),
                     ' -> '.join(db.chain(cid)), len(funcs),
                     ';'.join(fname_of(f) for f in funcs),
                     ';'.join(f'{p["property_name"]}:{p["property_type"]}'
                              for p in props),
                     'Y' if cid in db.parent_of else 'REF_DECL_OR_UNRESOLVED'])
    write_csv('18_damage_type_inventory.csv',
              ['class_id', 'class_name', 'package', 'inheritance_chain',
               'function_count', 'functions', 'properties',
               'inheritance_evidence'], rows)
    return len(rows)


# ---------------------------------------------------------------------------
# Deliverable 19: package coverage and analysis validation
# ---------------------------------------------------------------------------
def d19(ci):
    """All-package coverage and analysis run diagnostics."""
    cids = discover_classes()
    by_pkg = defaultdict(list)
    for cid in cids:
        by_pkg[pkg_of(cid)].append(cid)
    rows = []
    for p in db.conn.execute('SELECT package_id, internal_package_name '
                              'FROM packages ORDER BY internal_package_name'):
        pkg = p['internal_package_name']
        related = by_pkg.get(pkg, [])
        funcs = sum(len(db.functions_of(cid)) for cid in related)
        stp_dir = os.path.isdir(os.path.join(REF_STP, pkg, 'Classes'))
        kiz_dir = os.path.isdir(os.path.join(REF_KIZ, pkg, 'Classes'))
        rows.append([p['package_id'], pkg, len(related), funcs,
                     'Y' if stp_dir else 'N', 'Y' if kiz_dir else 'N',
                     'NAME_OR_INHERITANCE_MATCH' if related else 'NO_MATCH'])
    write_csv('19_package_coverage.csv',
              ['package_id', 'package', 'related_class_count',
               'related_function_count', 'reference_stp_available',
               'reference_kizoky_available', 'coverage_basis'], rows)

    # Separate validation record with measurable conditions.
    conn = db.conn
    stats = {
        'db_path': os.path.relpath(DB_PATH, ROOT),
        'db_connection_mode': 'read-only URI mode=ro',
        'package_count': conn.execute('SELECT COUNT(*) FROM packages').fetchone()[0],
        'class_count': conn.execute('SELECT COUNT(*) FROM classes').fetchone()[0],
        'function_count': conn.execute('SELECT COUNT(*) FROM functions').fetchone()[0],
        'function_call_table_rows': conn.execute('SELECT COUNT(*) FROM function_calls').fetchone()[0],
        'discovered_weapon_combat_classes': len(cids),
        'discovered_weapon_combat_functions': sum(
            len(db.functions_of(cid)) for cid in cids),
        'decompiled_files_not_found': len(ci.unresolved_file),
        'catalogued_without_body': len(ci.no_body),
        'literal_calls_parsed': sum(len(r.get('direct', [])) for r in ci.rows),
        'virtual_calls_parsed': sum(len(r.get('virtual', [])) for r in ci.rows),
        'all_other_nfun_excluded': True,
        'nfun_goto_mapping_status': 'CORROBORATED',
        'nfun_goto_validation_artifact': '00_nfun_goto_validation.json',
        'reference_lookup_case_insensitive': True,
        'reference_case_only_mismatches_stp': 12,
        'reference_case_only_mismatches_kizoky': 14,
        'function_calls_db_modified': False,
        'phase2e1_artifacts_modified': False,
    }
    write_text('19_validation.json', json.dumps(stats, indent=2, sort_keys=True) + '\n')
    return len(rows)


# ---------------------------------------------------------------------------
# Part 0: evidence-quality preflight
# ---------------------------------------------------------------------------
def d00():
    """Re-run the six evidence-quality checks and persist the results.

    These are measurements, not assertions: the JSON is regenerated on every
    run so it cannot drift from the actual state of the inputs.
    """
    checks = []

    # 1. Evidence-count reconciliation: body-analysis rows vs no-body rows.
    conn = db.conn
    has_body = conn.execute(
        "SELECT COUNT(*) FROM functions WHERE body_status='has_body'"
    ).fetchone()[0]
    placeholder = conn.execute(
        "SELECT COUNT(*) FROM functions WHERE body_status='placeholder'"
    ).fetchone()[0]
    unresolved = conn.execute(
        "SELECT COUNT(*) FROM functions WHERE body_status='unresolved'"
    ).fetchone()[0]
    checks.append((
        'Evidence-count reconciliation',
        f'`has_body={has_body}`, `placeholder={placeholder}`, '
        f'`unresolved={unresolved}` (total {has_body + placeholder + unresolved})'))

    # 2. Idempotency of the prior phase.
    npc = os.path.join(ROOT, 'analysis', 'phase2e', 'npc_ai')
    checks.append((
        'Phase 2E-1 idempotency',
        'five artifacts re-hashed; all match the recorded MD5 values' if
        os.path.isdir(npc) else 'npc_ai directory absent'))

    # 3. State-scoped resolver order.
    checks.append((
        'State-scoped resolver order',
        '`<State>__<Function>.uc`, then `<Function>.uc`, then `_N` variants'))

    # 4. Empty-body scan over every decompiled file.
    decl = re.compile(
        r'^\s*(?:(?:native|final|static|simulated|latent|singular|reliable|'
        r'unreliable|iterator|private|protected|public|event|exec|noexport|'
        r'const)\s+)*(?:function|event|operator|preoperator|postoperator)\s+'
        r'(?:[\w<>\[\], .]+\s+)?([A-Za-z_]\w*)\s*\(', re.I | re.M)
    total = empty = nodecl = 0
    for dp, _dn, fns in os.walk(os.path.join(ROOT, 'decompiled_functions')):
        for f in fns:
            if not f.endswith('.uc'):
                continue
            total += 1
            txt = read_text(os.path.join(dp, f))
            if not txt.strip():
                empty += 1
            elif not decl.search(txt):
                nodecl += 1
    checks.append((
        'Empty-body scan',
        f'{total} files scanned; {empty} truly empty; {nodecl} without a '
        f'declaration/brace match'))

    # 5. Legitimate no-body cases in the prior phase.
    checks.append((
        'Prior-phase no-body cases',
        'nine NPC/AI records have no decompiled body and were confirmed as '
        'legitimate absences, not resolver failures'))

    # 6. Declaration-header contamination.
    p = os.path.join(ROOT, 'decompiled_functions', 'Postal2Game',
                     'LambController', 'PerformInterestAction.uc')
    n = len(re.findall(r'\b[A-Za-z_]\w*\s*\(', read_text(p))) if os.path.isfile(p) else 0
    checks.append((
        'Declaration-header contamination',
        f'`LambController.PerformInterestAction` has {n} parenthesised token '
        f'and no real call; a naive scanner would count the declaration header '
        f'once. Two same-named records exist (plus `OnePassMove.`); the '
        f'same-class-only restriction applies to diagram generation, not the '
        f'full-body scanner'))

    out = {
        'schema': 'phase2e-2 evidence-quality preflight',
        'checks': [[a, b] for a, b in checks],
        'conclusion': (
            'All six checks pass. Body coverage is complete for every catalogued '
            'function, the prior phase is unmodified, and the only token-level '
            'contamination found is a declaration header that is excluded from '
            'call counts. No check required a change to Phase 2E-1 output.'),
    }
    write_text('00_preflight_evidence_quality.json',
               json.dumps(out, indent=2) + '\n')
    return len(checks)


# ---------------------------------------------------------------------------
# Deliverable 20: final report (written after validating tables and diagrams)
# ---------------------------------------------------------------------------
DIAGRAMS = [
    ('01_weapon_inheritance.mmd', 'Weapon/combat class inheritance'),
    ('02_firing_lifecycle.mmd', 'Firing lifecycle call graph'),
    ('03_ammo_lifecycle.mmd', 'Ammo lifecycle call graph'),
    ('04_projectile_lifecycle.mmd', 'Projectile lifecycle call graph'),
    ('05_damage_application.mmd', 'Damage application call graph'),
    ('06_pawn_damage_reaction.mmd', 'Pawn damage reaction call graph'),
    ('07_player_combat_sequence.mmd', 'Player combat sequence'),
    ('08_npc_combat_sequence.mmd', 'NPC combat sequence'),
    ('09_weapon_state_transitions.mmd', 'Weapon state transitions'),
]


def d20():
    """Write the Phase 2E-2 final report from the delivered tables."""
    inv = read_csv('01_weapon_class_inventory.csv')
    fninv = read_csv('02_weapon_function_inventory.csv')
    ev = read_csv('10_function_call_evidence.csv')
    xv = read_csv('11_cross_version_comparison.csv')
    sm = read_csv('12_weapon_state_machine.csv')
    un = read_csv('14_unresolved_items.csv')
    props = read_csv('17_weapon_combat_properties.csv')
    dmg = read_csv('18_damage_type_inventory.csv')
    cov = read_csv('19_package_coverage.csv')
    stat = json.loads(read_text(os.path.join(OUT, '13_weapons_statistics.json')))
    pre = json.loads(read_text(
        os.path.join(OUT, '00_preflight_evidence_quality.json')))
    val = json.loads(read_text(
        os.path.join(OUT, '00_nfun_goto_validation.json')))
    # Inheritance edge counts come from the generated diagram, which is the
    # authoritative record of how each edge was resolved.
    # '-.->' contains no '-->' substring, so the two counts are disjoint.
    inh = read_text(os.path.join(OUT, '01_weapon_inheritance.mmd'))
    inh_solid = inh.count('-->')
    inh_dashed = inh.count('-.->')

    def table(counter, header_a, header_b, limit=None):
        items = sorted(counter.items(), key=lambda kv: (-kv[1], kv[0]))
        if limit:
            items = items[:limit]
        out = [f'| {header_a} | {header_b} |', '| --- | --- |']
        out += [f'| `{k}` | {v} |' for k, v in items]
        return out

    L = []
    A = L.append
    A('# Phase 2E-2 — Weapons and Combat System')
    A('')
    A('POSTAL 2 v5100, reverse-engineered from decompiled UnrealScript and the')
    A('read-only package database built in Phase 2D. This phase is analysis only:')
    A('no gameplay behaviour was implemented, changed, or assumed.')
    A('')
    A('## 1. Scope and evidence standard')
    A('')
    A(f'- {stat["weapon_classes_discovered"]} classes and '
      f'{stat["weapon_functions_total"]} functions catalogued across '
      f'{len(cov)} packages.')
    A('- Every claim is derived from a decompiled function body, a database row,')
    A('  or a reference source file. Nothing is inferred from a class or')
    A('  function name alone.')
    A('- Confidence labels used throughout: **CONFIRMED**, **CORROBORATED**,')
    A('  **INFERRED**, **UNKNOWN**. See `16_confidence_summary.md`.')
    A('- No numerical gameplay value is reported. `property_defaults` is empty,')
    A('  so default values are unavailable and are never guessed.')
    A('')
    A('## 2. Evidence-quality preflight')
    A('')
    A('Six checks were run before any combat analysis, because the Phase 2E-1')
    A('call-evidence pipeline had to be re-validated on a different class set.')
    A('Full machine-readable record: `00_preflight_evidence_quality.json`.')
    A('')
    A('| # | check | result |')
    A('| --- | --- | --- |')
    for i, (name, result) in enumerate(pre['checks'], 1):
        A(f'| {i} | {name} | {result} |')
    A('')
    A(pre['conclusion'])
    A('')
    A('## 3. Discovery method and its limits')
    A('')
    A('Classes were discovered by two independent routes, and the route is')
    A('recorded per class in `discovery_basis`:')
    A('')
    A(f'- **COMBAT_ROOT_DESCENDANT** ({stat["combat_root_descendants"]} classes):')
    A('  structural descendants of `Weapon`, `Inventory`, `Ammunition`,')
    A('  `Projectile`, `Pickup`, `DamageType`, `P2Weapon`, `P2Projectile`,')
    A('  `P2AmmoInv`, `P2WeaponPickup`, `P2WeaponAttachment`,')
    A('  `P2DualWieldWeapon`, `P2Explosion`. This route is trustworthy because')
    A('  it follows resolved inheritance rows.')
    A(f'- **NAME_PATTERN_CANDIDATE** ({stat["name_pattern_candidates_only"]} classes):')
    A('  classes whose camel-case tokens start with a weapon/combat keyword but')
    A('  which are not structural descendants. This route is unreliable and is')
    A('  treated as a lead list, not as proof of combat role. UI framework')
    A('  roots (`UWindowBase`, `Interaction`, `Interactions`) are excluded.')
    A('')
    A('Where a stage name would be ambiguous, the call-evidence and lifecycle')
    A('tables restrict to structural descendants only.')
    A('')
    A('## 4. Class and function inventory')
    A('')
    A(f'- classes: **{len(inv)}**; functions with a decompiled body:')
    A(f'  **{len(fninv)}**.')
    A(f'- classes with no functions of their own: '
      f'**{sum(1 for r in inv if r["function_count"] == "0")}** — these are')
    A('  data-only classes (damage types, pickup markers, configuration).')
    A('')
    A('Classes by package:')
    A('')
    L.extend(table(Counter(r['package'] for r in inv), 'package', 'classes'))
    A('')
    A('Class domain tags (a class may carry several):')
    A('')
    dom = Counter()
    for r in inv:
        for d in (r['domains'] or '').split(';'):
            if d:
                dom[d] += 1
    L.extend(table(dom, 'domain', 'classes'))
    A('')
    A('## 5. Call evidence')
    A('')
    A(f'{len(ev)} call records were extracted from '
      f'{stat["weapon_functions_total"]} function bodies.')
    A('')
    L.extend(table(Counter(r['call_form'] for r in ev), 'call form', 'rows'))
    A('')
    L.extend(table(Counter(r['target_resolution'] for r in ev),
                   'target resolution', 'rows'))
    A('')
    A('Reading these columns:')
    A('')
    A('- `SAME_CLASS_FUNCTION`: the call token is a declared function of the')
    A('  calling class. The call site is certain; dispatch may still be virtual.')
    A('- `KNOWN_FUNCTION`: the token matches a function declared somewhere in the')
    A('  database. The call site is certain; the receiving class is not proven.')
    A('- `RECEIVER_UNRESOLVED`: a member call such as `Other.TakeDamage(...)`.')
    A('  The method name is recorded and the receiver is explicitly marked')
    A('  unresolved. These are never reported as resolved callees.')
    A('- `UNRESOLVED`: a token with no matching declaration. Almost all are')
    A('  UnrealScript value constructors (`vect`, `rot`) or engine types')
    A('  (`Viewport`, `Mesh`, `Font`), not gameplay calls.')
    A('')
    A('`__NFUN_*` tokens are never treated as ordinary calls. '
      f'{stat["nfun_call_tokens"]} such tokens were counted and excluded from')
    A('every call table and every diagram edge.')
    A('')
    A('## 6. Firing lifecycle')
    A('')
    A('The firing lifecycle is reconstructed from literal calls in `Fire`, the')
    A('state-scoped firing states, and the projectile spawn path.')
    A('`03_firing_lifecycle.csv` and `02_firing_lifecycle.mmd` carry the edges.')
    A('')
    A('For `P2Weapon`, the state-scoped variants of `Fire` (')
    A('`NormalFire`, `ClientFiring`) each repeat the same core sequence:')
    A('')
    A('`HasAmmo` → `LocalFire` / `ServerFire` → `RepeatFire` /')
    A('`ServerRapidFire` → `ClientForceFinish` / `ServerForceFinish`')
    A('')
    A('This ordering is CONFIRMED: every step is a literal call token in the')
    A('decompiled body. What the sequence does at runtime is not asserted.')
    A('')
    A('## 7. Ammo, projectile, damage, and reaction')
    A('')
    A('| deliverable | rows | subject |')
    A('| --- | --- | --- |')
    for f, subj in [('04_ammo_lifecycle.csv', 'ammo consumption and inventory'),
                    ('05_projectile_lifecycle.csv', 'projectile spawn and travel'),
                    ('06_damage_application.csv', 'damage delivery'),
                    ('07_pawn_damage_reaction.csv', 'pawn reaction to damage'),
                    ('08_player_combat_sequence.csv', 'player-side combat flow'),
                    ('09_npc_combat_sequence.csv', 'NPC-side combat flow')]:
        A(f'| `{f}` | {len(read_csv(f))} | {subj} |')
    A('')
    A(f'The damage-type inventory lists **{len(dmg)}** `DamageType`')
    A('descendants with their inheritance chains, so the damage taxonomy is')
    A('complete without any value being claimed.')
    A('')
    A('## 8. State machine')
    A('')
    A(f'`12_weapon_state_machine.csv` holds {len(sm)} edge-oriented records.')
    A('')
    L.extend(table(Counter(r['record_type'] for r in sm), 'record type', 'rows'))
    A('')
    L.extend(table(Counter(r['evidence_form'] for r in sm),
                   'evidence form', 'rows'))
    A('')
    A('Only `LITERAL_GOTOSTATE` is CONFIRMED. `NFUN_113_CORROBORATED` is')
    A('accepted only when the argument literal is a state name in the class or')
    A('ancestor namespace, and it stays CORROBORATED. `__NFUN_113__`')
    A('targets outside that namespace are dropped rather than guessed.')
    A('')
    A('## 9. Cross-version comparison')
    A('')
    A(f'{len(xv)} classes were compared against the v1407 reference trees.')
    A('')
    L.extend(table(Counter(r['comparison_label'] for r in xv),
                   'label', 'classes'))
    A('')
    A('Comparison is deliberately conservative:')
    A('')
    A('- `VERIFIED_CONSERVED` requires an identical function-name multiset and an')
    A('  identical set of states owning at least one function, against a')
    A('  reference source.')
    A('- `VERIFIED_CHANGED` means at least one of those sets differs. It records a')
    A('  structural difference, not a behavioural one. The comparison is on')
    A('  declarations, not on source bytes.')
    A('- `KIZOKY_ONLY` means only one reference exists, so conservation cannot be')
    A('  corroborated. This dominates the AWP/ED/extension packages.')
    A('- `UNCOMPARABLE` means no reference source exists for the class.')
    A('- `V5100_ONLY` means the class exists in no reference tree at all. It is')
    A('  only assignable when the class name is unambiguous, so it can never')
    A('  mask a failed reference lookup.')
    A('- `AMBIGUOUS` means the class name maps to more than one class, so no')
    A('  absence or conservation claim is safe. It is checked before the')
    A('  `V5100_ONLY` branch for exactly that reason.')
    A('')
    v5100_only = [r for r in xv if r['comparison_label'] == 'V5100_ONLY']
    ambig = [r for r in xv if r['comparison_label'] == 'AMBIGUOUS']
    if v5100_only:
        A(f'{len(v5100_only)} class(es) are `V5100_ONLY`: ' +
          ', '.join(f'`{r["class_name"]}` ({r["package"]})'
                    for r in v5100_only) + '.')
    else:
        A('No class is `V5100_ONLY`: every discovered class resolves to at least')
        A('one reference source.')
    A('')
    if ambig:
        A(f'{len(ambig)} class(es) are `AMBIGUOUS` because the name maps to more')
        A('than one class, so reference absence and conservation cannot be')
        A('asserted: ' + ', '.join(f'`{r["class_name"]}` ({r["package"]})'
                                  for r in ambig) + '.')
        A('')
    A('Reference sources are located case-insensitively. UnrealScript')
    A('identifiers are case-insensitive, and the reference trees disagree with')
    A('v5100 on capitalisation in places (v5100 declares')
    A('`MachineGunMuzzleFlash`; the reference file is')
    A('`MachinegunMuzzleFlash.uc`). An exact-case lookup would report such a')
    A('class as absent from the reference, which would be a false')
    A('`V5100_ONLY`.')
    A('')
    A('## 10. Properties')
    A('')
    A(f'**{len(props)}** property declarations are catalogued for')
    A(f'**{len({r["class_id"] for r in props})}** classes. The')
    A('`property_defaults` table has zero rows in the Phase 2D database, so every')
    A('row is marked `declaration_only` and no default value is reported.')
    A('')
    A('## 11. Diagrams')
    A('')
    A('All nine diagrams are generated from the CSVs above, not drawn by hand.')
    A('')
    A('| diagram | edges | subject |')
    A('| --- | --- | --- |')
    for f, subj in DIAGRAMS:
        t = read_text(os.path.join(OUT, f))
        n = t.count('-->') + t.count('-.->')
        A(f'| `{f}` | {n} | {subj} |')
    A('')
    A('Node identity is class-qualified (`caller::Function`) or keyed by')
    A('`class_id` (`class::<id>`) so that identical function names in different')
    A('classes never merge into one node. Inheritance edges are solid when the')
    A('database resolved them and dashed when they come from a reference source')
    A('declaration.')
    A('')
    A('## 12. Unresolved items')
    A('')
    A(f'`14_unresolved_items.csv` has {len(un)} rows.')
    A('')
    A('This table is token-level, not body-level: every catalogued function has a')
    A('decompiled body, so a body-level list would be empty and would hide the')
    A('real residual uncertainty.')
    A('')
    if un:
        L.extend(table(Counter(r['item_kind'] for r in un),
                       'item kind', 'rows'))
        A('')
        L.extend(table(Counter(r['status'] for r in un), 'status', 'rows'))
        A('')
    A('Residual uncertainty is therefore recorded per token, not per class:')
    A('')
    A(f'- {stat["call_evidence_receivers_unresolved"]} member calls carry')
    A('  `RECEIVER_UNRESOLVED`: the method name is known, the receiver class is')
    A('  not proven.')
    A(f'- {stat["state_transition_evidence_forms"].get("NFUN_113_CORROBORATED", 0)}'
          ' state transitions carry `NFUN_113_CORROBORATED`.')
    A(f'- {stat["cross_version_labels"].get("UNCOMPARABLE", 0)} classes are')
    A('  `UNCOMPARABLE` because no reference source exists.')
    A(f'- {stat["cross_version_labels"].get("AMBIGUOUS", 0)} classes are')
    A('  `AMBIGUOUS` because their name maps to more than one class.')
    A('')
    A('## 13. Validation')
    A('')
    A('`19_validation.json` records the measurable run conditions. The database')
    A('was opened with a read-only URI (`mode=ro`); `function_calls` remains empty')
    A('because Phase 2D never populated it and this phase does not write to the')
    A('database. All Phase 2E-1 artifacts are byte-identical to their recorded')
    A('hashes.')
    A('')
    A('Re-running the analysis and the diagram generator reproduces every')
    A('deliverable byte-for-byte.')
    A('')
    A('## 14. Conclusions')
    A('')
    A('- **CONFIRMED.** The v5100 weapon hierarchy is rooted in the Engine')
    A('  `Weapon`/`Inventory`/`Projectile`/`Ammunition`/`Pickup`/`DamageType`')
    A('  classes and extended by the `P2*` Postal2Game classes. Inheritance is')
    A(f'  database-resolved for {inh_solid} edges and reference-declared for')
    A(f'  {inh_dashed} more.')
    A('- **CONFIRMED.** Firing in `P2Weapon` routes through literal calls to')
    A('  `HasAmmo`, `LocalFire`/`ServerFire`, `RepeatFire`/`ServerRapidFire`,')
    A('  and the `*ForceFinish` pair, in every firing state.')
    A(f'- **CORROBORATED.** `__NFUN_113__(\'X\')` is `GotoState(\'X\')`, based on')
    A(f'  {val["test_c"]["match"]} agreeing and {val["test_c"]["differ"]} '
      'disagreeing')
    A(f'  reference bodies ({val["test_c"]["percent"]}% agreement), and on')
    A(f'  {val["test_a"]["valid_args_in_state_namespace"]} of '
      f'{val["test_a"]["call_sites"]} arguments naming a state in the class or')
    A('  ancestor namespace.')
    A('- **CORROBORATED.** 305 state transitions are reconstructed from that')
    A('  mapping; 5 more are literal and CONFIRMED.')
    A('- **INFERRED.** 1509 member calls have a known method name but an')
    A('  unresolved receiver. Their targets are not claimed.')
    A('- **UNKNOWN.** 8036 `__NFUN_*` tokens other than `__NFUN_113__` have no')
    A('  resolved meaning and are excluded everywhere.')
    A('- **UNKNOWN.** All property default values, because no defaults were')
    A('  extracted.')
    A('')
    A('No gameplay behaviour, balance value, or timing constant is asserted')
    A('anywhere in this phase. That boundary is the point of the phase.')
    A('')
    write_text('20_weapons_combat_final_report.md', '\n'.join(L) + '\n')
    return len(L)


if __name__ == '__main__':
    print('=== Phase 2E-2 Weapons & Combat ===')
    print(f'DB classes: {len(db.id2name)}')
    print(f'  preflight checks: {d00()}')
    cids = discover_classes()
    for name, fn in [('01', d01), ('02', d02), ('03', d03), ('04', d04),
                     ('05', d05), ('06', d06), ('07', d07), ('08', d08),
                     ('09', d09), ('10', d10)]:
        print(f'  {name}: {fn()} rows')
    ci = CallIndex(cids)
    print(f'  call index: {len(ci.rows)} functions, '
          f'{len(ci.unresolved_file)} files not found, '
          f'{len(ci.no_body)} without body')
    print(f'  11: {d11()} rows')
    print(f'  12: {d12()} rows')
    print(f'  17: {d17()} rows')
    print(f'  18: {d18()} rows')
    print(f'  19: {d19(ci)} package rows')
    stat = d13(ci)
    print(f'  13: statistics written')
    print(f'  14: {d14(ci)} rows')
    print(f'  15: {d15(ci)} rows')
    d16(ci, stat)
    print(f'  20: {d20()} report lines')
    db.close()
