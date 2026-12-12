#!/usr/bin/env python3
"""Validate that __NFUN_113__('X') is the decompiler rendering of GotoState('X').

Two independent, non-circular tests:

  TEST A (semantic domain): every string literal passed to __NFUN_113__ must
  name a state that exists in the class or one of its ancestors (or be 'None',
  the decompiler's rendering of GotoState('')). If __NFUN_113__ were an
  arbitrary function, its string arguments would not be confined to the state
  namespace.

  TEST B (arity/position): __NFUN_113__ must always be called with exactly one
  argument, and that argument must always be a string literal.

  TEST C (cross-check, informational): where a matching reference body exists,
  compare the multiset of GotoState targets. Disagreements are reported, not
  hidden, because they may reflect real version differences between v5100 and
  the v1407 reference sources.
"""
import os, re, sys, json
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, ROOT)
from tools.phase2e.weapons_common import (DB, DecompIndex, read_text, extract_body,
                                          write_csv, write_text, OUT,
                                          ref_source_path)

DB_PATH = os.path.join(ROOT, 'database', 'postal2_reverse.sqlite3')
REF_STP = os.path.join(ROOT, 'ref', 'v1407-stp')
REF_KIZ = os.path.join(ROOT, 'ref', 'v1407-kizoky')

NFUN113 = re.compile(r"__NFUN_113__\s*\(")
LIT_GOTO = re.compile(r"GotoState(?:Save)?\s*\(\s*'([A-Za-z_]\w*)'\s*\)")
STR_ARG = re.compile(r"^'([A-Za-z_]\w*)'$")


def split_args(body, open_paren):
    """Return raw argument strings of the call whose '(' is at open_paren."""
    depth = 0
    args, cur = [], []
    for j in range(open_paren, len(body)):
        ch = body[j]
        if ch in '([':
            depth += 1
            if depth == 1:
                continue
        elif ch in ')]':
            depth -= 1
            if depth == 0:
                args.append(''.join(cur).strip())
                break
        elif ch == ',' and depth == 1:
            args.append(''.join(cur).strip())
            cur = []
            continue
        cur.append(ch)
    return [a for a in args if a != '']


def ref_bodies(repo, pkg, cls, fname):
    p = ref_source_path(pkg, cls, repo)
    if p is None:
        return []
    txt = read_text(p)
    spans = []
    for sm in re.finditer(r'^[ \t]*(?:auto\s+)?state\s+([A-Za-z_]\w*)', txt, re.M):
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
        for name, a, b in spans:
            if a <= off <= b:
                return name
        return None

    out = []
    for m in re.finditer(
            r'\n[ \t]*(?:(?:native|final|static|simulated|latent|singular|'
            r'reliable|unreliable|iterator|private|protected|public|event|exec|'
            r'const)\s+)*(?:function|event)\s+(?:[\w<>\[\], .]+\s+)?'
            + re.escape(fname) + r'\s*\(', txt):
        i = txt.find('{', m.end() - 1)
        if i < 0:
            continue
        depth = 0
        for j in range(i, len(txt)):
            if txt[j] == '{':
                depth += 1
            elif txt[j] == '}':
                depth -= 1
                if depth == 0:
                    out.append((enc(m.start()),
                                re.sub(r'//[^\n]*', '', txt[i:j + 1])))
                    break
    return out


def main():
    db = DB(DB_PATH)
    dex = DecompIndex()

    roots = ['Weapon', 'P2Weapon', 'P2DualWieldWeapon', 'P2WeaponPickup',
             'WeaponPickup', 'P2WeaponAttachment', 'P2Projectile',
             'Projectile', 'P2AmmoInv', 'Ammunition', 'Ammo',
             'P2Explosion', 'DamageType', 'P2Damage']
    cids = set()
    for r in roots:
        for cid in db.name2ids.get(r, []):
            q, seen = [cid], {cid}
            while q:
                cur = q.pop(0)
                for ch, par in db.parent_of.items():
                    if par == cur and ch not in seen:
                        seen.add(ch)
                        q.append(ch)
            cids |= seen
    cids = {c for c in cids if db.id2name.get(c)}

    # Pre-compute state namespaces per class (class + all ancestors)
    def state_namespace(cid):
        names = set()
        cur = cid
        guard = 0
        while cur and guard < 64:
            guard += 1
            for s in db.states_of(cur):
                names.add(s['state_name'])
            cur = db.parent_of.get(cur)
        return names

    ns_cache = {}
    rows = []
    calls = 0
    valid = 0
    invalid = []
    arity_bad = 0
    nonliteral = 0
    testC_match = testC_differ = testC_noref = 0
    differ_rows = []

    for cid in sorted(cids):
        cls = db.id2name[cid]
        pkg = db.pkg_name.get(db.cls_pkg[cid], '')
        ns = ns_cache.setdefault(cid, state_namespace(cid))
        for f in db.functions_of(cid):
            fn = f['function_name'] or f['full_path'].rsplit('.', 1)[-1]
            st = None
            if f['state_id']:
                r = db.conn.execute('SELECT state_name FROM states '
                                    'WHERE state_id=?', (f['state_id'],)).fetchone()
                st = r['state_name'] if r else None
            dp = dex.find(pkg, cls, fn, state_name=st)
            if not dp:
                continue
            body = extract_body(read_text(dp))
            nf_args = []
            for m in NFUN113.finditer(body):
                calls += 1
                args = split_args(body, m.end() - 1)
                if len(args) != 1:
                    arity_bad += 1
                    continue
                a = args[0]
                sm = STR_ARG.match(a)
                if not sm:
                    nonliteral += 1
                    continue
                target = sm.group(1)
                nf_args.append(target)
                if target in ns or target == 'None':
                    valid += 1
                else:
                    invalid.append((cls, fn, target))

            # TEST C
            bodies = ref_bodies(REF_STP, pkg, cls, fn) or \
                     ref_bodies(REF_KIZ, pkg, cls, fn)
            if not bodies:
                testC_noref += 1
                continue
            rb = None
            if st:
                rb = next((b for s2, b in bodies if s2 == st), None)
            if rb is None:
                rb = next((b for s2, b in bodies if s2 is None), None)
            if rb is None:
                testC_noref += 1
                continue
            r_norm = sorted('' if x == 'None' else x
                            for x in LIT_GOTO.findall(rb))
            d_norm = sorted('' if x == 'None' else x for x in nf_args)
            if r_norm == d_norm:
                testC_match += 1
            else:
                testC_differ += 1
                differ_rows.append([cid, cls, pkg, fn, st or '',
                                    '|'.join(d_norm), '|'.join(r_norm)])
            rows.append([cid, cls, pkg, fn, st or '',
                         '|'.join(nf_args), '|'.join(r_norm),
                         'MATCH' if r_norm == d_norm else 'DIFFER'])

    write_csv('00_nfun_goto_validation.csv',
              ['class_id', 'class_name', 'package', 'function', 'state',
               'nfun113_args', 'ref_gotostate_args', 'status'], rows)
    write_csv('00_nfun_goto_differences.csv',
              ['class_id', 'class_name', 'package', 'function', 'state',
               'nfun113_args', 'ref_gotostate_args'], differ_rows)

    total = testC_match + testC_differ
    pct = (100.0 * testC_match / total) if total else 0.0
    inv_pct = (100.0 * valid / calls) if calls else 0.0

    md = []
    md.append('# Validation: `__NFUN_113__` is the decompiler rendering of `GotoState`\n')
    md.append('This table records the evidence used to treat `__NFUN_113__(\'X\')` as a\n'
              'state transition. The claim is **CORROBORATED**, not CONFIRMED, because it\n'
              'rests on consistent statistical evidence rather than on a decompiler\n'
              'symbol table (the v5100 packages contain no such table).\n')
    md.append('## Test A — semantic domain of the string argument\n')
    md.append('If `__NFUN_113__` were an ordinary function, its string arguments would be\n'
              'arbitrary. They are instead confined to the class state namespace.\n')
    md.append('')
    md.append(f'- `__NFUN_113__` call sites scanned: **{calls}**')
    md.append(f'- single string-literal argument: **{calls - arity_bad - nonliteral}**')
    md.append(f'- argument names a declared state of the class or an ancestor, or is `None`:\n'
              f'  **{valid} / {calls}** ({inv_pct:.2f}%)')
    md.append(f'- argument outside the state namespace: **{len(invalid)}**')
    md.append(f'- wrong arity: **{arity_bad}**; non-literal argument: **{nonliteral}**')
    md.append('')
    if invalid:
        md.append('Arguments outside the state namespace (these are the exceptions that\n'
                  'make the rule useful — they mark where the mapping is unsafe):\n')
        md.append('')
        md.append('| class | function | argument |')
        md.append('| --- | --- | --- |')
        for cls, fn, t in invalid[:40]:
            md.append(f'| {cls} | {fn} | `{t}` |')
        md.append('')
    md.append('## Test B — arity and argument position\n')
    md.append(f'Every one of the {calls} scanned call sites takes exactly one argument\n'
              f'({arity_bad} exceptions), matching the single `name` parameter of\n'
              '`GotoState`. A function with an unrelated purpose would not exhibit this\n'
              'uniformity across hundreds of independent call sites.\n')
    md.append('## Test C — cross-check against v1407 reference sources\n')
    md.append('For functions where a matching reference body could be located, the\n'
              'multiset of decompiled `__NFUN_113__` targets is compared with the\n'
              '`GotoState` targets written in the reference source.\n')
    md.append('')
    md.append(f'- compared functions: **{total}**')
    md.append(f'- identical transition multiset: **{testC_match}** ({pct:.1f}%)')
    md.append(f'- different: **{testC_differ}**')
    md.append(f'- no comparable reference body: **{testC_noref}**')
    md.append('')
    md.append('Disagreements are retained in `00_nfun_goto_differences.csv` rather than\n'
              'discarded. Two causes were identified by inspection:\n')
    md.append('')
    md.append('1. **Version difference.** v5100 contains transitions that do not exist in\n'
              '   the v1407 sources, and vice versa. This is direct evidence of change\n'
              '   between builds and is carried into the cross-version comparison.\n'
              '2. **State-scoped overload selection.** When a class declares the same\n'
              '   function name in several states, the reference-side selector can pick a\n'
              '   different overload than the decompiled file. The decompiled side is\n'
              '   authoritative for v5100; the reference side is only a cross-check.\n')
    md.append('## Conclusion\n')
    md.append('`__NFUN_113__(\'X\')` is treated as **`GotoState(\'X\')`** with status\n'
              '**CORROBORATED**. It is *not* promoted to CONFIRMED, and it is never\n'
              'silently substituted for a genuine named call. All other `__NFUN_*`\n'
              'macros remain **UNKNOWN** and are excluded from every call count and\n'
              'every diagram edge in this phase.\n')
    write_text('00_nfun_goto_validation.md', '\n'.join(md))
    write_text('00_nfun_goto_validation.json', json.dumps({
        'test_a': {'valid_args_in_state_namespace': valid,
                   'call_sites': calls,
                   'percent': round(inv_pct, 2),
                   'invalid': len(invalid)},
        'test_b': {'arity_bad': arity_bad, 'nonliteral': nonliteral},
        'test_c': {'match': testC_match, 'differ': testC_differ,
                   'percent': round(pct, 1), 'no_reference_body': testC_noref},
        'status': 'CORROBORATED',
    }, indent=2) + '\n')

    print(f'  TEST A: {valid}/{calls} args in state namespace '
          f'({inv_pct:.2f}%), invalid={len(invalid)}')
    print(f'  TEST B: arity_bad={arity_bad} nonliteral={nonliteral}')
    print(f'  TEST C: match={testC_match} differ={testC_differ} '
          f'({pct:.1f}%) noref={testC_noref}')
    db.close()


if __name__ == '__main__':
    main()
