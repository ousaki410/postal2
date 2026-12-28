#!/usr/bin/env python3
"""Generate compiler/COMPILER_LANGUAGE_SURFACE.csv from the step-5 statement/expression AST.

AST truth comes from uscript_stmt_parser.py (case-insensitive keywords, 43 packages,
2,331 .uc files); regex columns are retained for backward-compatible feature
coverage and are explicitly marked as lexical regex counts, not AST counts.
"""
import csv, glob, os, re, collections, sqlite3
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent
import sys
sys.path.insert(0, str(ROOT / 'compiler'))
import uscript_stmt_parser as sp

OUT = ROOT / 'compiler/COMPILER_LANGUAGE_SURFACE.csv'
COLS = [
    'package', 'files', 'bytes', 'lines', 'db_classes', 'parse_errors', 'parse_warnings',
    'ast_classes', 'ast_functions', 'ast_functions_state', 'ast_functions_total',
    'ast_operators', 'ast_vars', 'ast_consts', 'ast_enums_standalone', 'ast_enums_inline',
    'ast_structs_standalone', 'ast_structs_inline', 'ast_struct_fields', 'ast_states',
    'state_function_skipped', 'defaultproperties', 'replication', 'native_index',
    'cpptext', 'exec_directive', 'auto_state', 'ignores', 'array_type',
    'operator_decl', 'stmt_total', 'expr_total',
    'lex_stmt_if', 'lex_stmt_return', 'lex_stmt_for', 'lex_stmt_foreach',
    'lex_stmt_while', 'lex_stmt_switch', 'lex_stmt_case', 'lex_stmt_spawn',
    'lex_stmt_new', 'lex_stmt_super', 'lex_stmt_goto', 'var_travel', 'var_transient',
]

REGEX_FEATURES = [
    ('native_index', r'\bnative\s*\(\s*\d+\s*\)'), ('cpptext', r'\bcpptext\s*\{'),
    ('exec_directive', r'(?m)^\s*#exec\s+'), ('auto_state', r'(?m)^\s*auto\s+state\s+\w+'),
    ('ignores', r'\bignores\b'), ('array_type', r'\barray<'),
    ('operator_decl', r'\boperator\s*\('),
    ('var_travel', r'(?m)^\s*var\s+(?:\([^)]*\)\s*)?[^\r\n;]*\btravel\b'),
    ('var_transient', r'(?m)^\s*var\s+(?:\([^)]*\)\s*)?[^\r\n;]*\btransient\b'),
    ('lex_stmt_if', r'\bif\b'), ('lex_stmt_return', r'\breturn\b'),
    ('lex_stmt_for', r'\bfor\b'), ('lex_stmt_foreach', r'\bforeach\b'),
    ('lex_stmt_while', r'\bwhile\b'), ('lex_stmt_switch', r'\bswitch\b'),
    ('lex_stmt_case', r'\bcase\b'), ('lex_stmt_spawn', r'\bspawn\b'),
    ('lex_stmt_new', r'\bnew\b'), ('lex_stmt_super', r'\bsuper\b'),
    ('lex_stmt_goto', r'\bgoto\b'),
]

db = sqlite3.connect(str(ROOT / 'database/postal2_reverse.sqlite3'))
dbpkgs = {r[0]: r[1] for r in db.execute(
    'select pk.internal_package_name,count(*) from classes cl '
    'join packages pk on cl.package_id=pk.package_id where pk.source_set_id=1 group by 1')}


def main():
    dirs = sorted({p.relative_to(ROOT).parts[1] for p in (ROOT / 'rebuild').glob('*/Classes/*.uc')})
    rows = []
    for d in dirs:
        files = sorted(glob.glob(str(ROOT / 'rebuild' / d / 'Classes/*.uc')))
        texts = [sp.read_uc(f) for f in files]
        src = '\n'.join(texts)
        row = dict(package=d, files=len(files),
                   bytes=sum(len(t.encode('utf-8')) for t in texts),
                   lines=sum(t.count('\n') for t in texts),
                   db_classes=dbpkgs.get(d, ''),
                   parse_errors=0, parse_warnings=0,
                   ast_classes=0, ast_functions=0, ast_functions_state=0,
                   ast_functions_total=0, ast_operators=0, ast_vars=0,
                   ast_consts=0, ast_enums_standalone=0, ast_enums_inline=0,
                   ast_structs_standalone=0, ast_structs_inline=0, ast_struct_fields=0,
                   ast_states=0, state_function_skipped=0, defaultproperties=0,
                   replication=0, native_index=0, cpptext=0, exec_directive=0,
                   auto_state=0, ignores=0, array_type=0, operator_decl=0,
                   stmt_total=0, expr_total=0)
        stmt_kinds = collections.Counter()
        expr_kinds = collections.Counter()

        def walk_expr(e):
            if e is None:
                return
            expr_kinds[e.kind] += 1
            for ch in e.children:
                walk_expr(ch)

        def walk_stmt(s):
            if s is None:
                return
            stmt_kinds[s.kind] += 1
            for e in s.exprs:
                walk_expr(e)
            for ch in s.stmts:
                walk_stmt(ch)

        for f in files:
            ast = sp.parse_file(f, d)
            row['parse_errors'] += len(ast.errors)
            for c in ast.classes:
                row['ast_classes'] += 1
                row['parse_warnings'] += len(c.warnings)
                row['ast_consts'] += len(c.consts)
                row['ast_enums_standalone'] += sum(
                    1 for e in c.enums if not e.inline and e not in c.inline_enum_vars)
                row['ast_enums_inline'] += len(c.inline_enum_vars) + sum(
                    1 for st in c.structs for e in st.enums if e.inline)
                row['ast_structs_standalone'] += sum(
                    1 for st in c.structs if st not in c.inline_struct_vars)
                row['ast_structs_inline'] += len(c.inline_struct_vars)
                row['ast_struct_fields'] += sum(len(st.fields) for st in c.structs)
                row['ast_vars'] += len(c.vars)
                row['ast_states'] += len(c.states)
                row['ast_functions'] += len(c.nonoperator_functions)
                row['ast_functions_state'] += len(c.state_functions)
                row['ast_operators'] += len(c.operator_functions)
                row['native_index'] += sum(
                    1 for fn in list(c.functions) + [f2 for s in c.states for f2 in s.functions]
                    if fn.native_index is not None)
                row['defaultproperties'] += len(c.defaultproperties_blocks)
                row['replication'] += len(c.replication_blocks)
                row['cpptext'] += len(c.cpptext_blocks)
                row['exec_directive'] += sum(
                    1 for dd in c.directives if '#exec' in dd.text.lower())
                row['auto_state'] += sum(1 for s in c.states if s.is_auto)
                row['ignores'] += sum(len(ig.names) for s in c.states for ig in s.ignores)
                for fn in c.functions:
                    for st in fn.body:
                        walk_stmt(st)
                for s in c.states:
                    for fn in s.functions:
                        for st in fn.body:
                            walk_stmt(st)
                    for st in s.body:
                        walk_stmt(st)
        row['ast_functions_total'] = row['ast_functions'] + row['ast_functions_state']
        row['state_function_skipped'] = row['ast_functions_state']
        row['stmt_total'] = sum(stmt_kinds.values())
        row['expr_total'] = sum(expr_kinds.values())
        for name, pat in REGEX_FEATURES:
            row[name] = len(re.findall(pat, src))
        rows.append(row)
    with OUT.open('w', encoding='utf-8', newline='') as f:
        w = csv.DictWriter(f, fieldnames=COLS, lineterminator='\n')
        w.writeheader()
        w.writerows(rows)
    sums = {k: sum(r[k] for r in rows if isinstance(r[k], int)) for k in COLS if k != 'db_classes'}
    return rows, sums


if __name__ == '__main__':
    rows, sums = main()
    print('ROWS', len(rows), 'COLS', len(COLS))
    print('SUMS', sums)
