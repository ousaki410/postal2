#!/usr/bin/env python3
"""Generate compiler/COMPILER_LANGUAGE_SURFACE.csv from AST + per-file syntax feature scan.
Deliverable for step-2 fix #3: language-surface feature generator is now in compiler/.
"""
import csv, glob, re, collections, sys
from pathlib import Path
ROOT=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(ROOT/'compiler'))
import uscript_parser as up

OUT=ROOT/'compiler/COMPILER_LANGUAGE_SURFACE.csv'
COLS=['package','files','bytes','lines','db_classes','parse_errors',
      'ast_classes','ast_functions','ast_vars','ast_consts','ast_enums','ast_structs','ast_states',
      'state_function_skipped','defaultproperties','replication','native_index','cpptext','exec_directive',
      'auto_state','ignores','array_type','operator_decl','var_travel','var_transient',
      'stmt_if','stmt_return','stmt_for','stmt_foreach','stmt_while','stmt_switch','stmt_case',
      'stmt_spawn','stmt_new','stmt_super','stmt_goto']

import sqlite3
db=sqlite3.connect(str(ROOT/'database/postal2_reverse.sqlite3'))
dbpkgs={r[0]:r[1] for r in db.execute("select pk.internal_package_name,count(*) from classes cl join packages pk on cl.package_id=pk.package_id where pk.source_set_id=1 group by 1")}

FEATURES=[
 ('native_index',r'\bnative\s*\(\s*\d+\s*\)'),('cpptext',r'\bcpptext\s*\{'),
 ('exec_directive',r'(?m)^\s*#exec\s+'),('auto_state',r'(?m)^\s*auto\s+state\s+\w+'),
 ('ignores',r'\bignores\b'),('array_type',r'\barray<'),
 ('operator_decl',r'\boperator\s*\('),('var_travel',r'(?m)^\s*var\s+(?:\([^)]*\)\s*)?[^\r\n;]*\btravel\b'),
 ('var_transient',r'(?m)^\s*var\s+(?:\([^)]*\)\s*)?[^\r\n;]*\btransient\b'),
 ('stmt_if',r'\bif\b'),('stmt_return',r'\breturn\b'),('stmt_for',r'\bfor\b'),
 ('stmt_foreach',r'\bforeach\b'),('stmt_while',r'\bwhile\b'),('stmt_switch',r'\bswitch\b'),
 ('stmt_case',r'\bcase\b'),('stmt_spawn',r'\bspawn\b'),('stmt_new',r'\bnew\b'),
 ('stmt_super',r'\bsuper\b'),('stmt_goto',r'\bgoto\b'),
]

def main():
    dirs=sorted({p.relative_to(ROOT).parts[1] for p in (ROOT/'rebuild').glob('*/Classes/*.uc')})
    rows=[]
    for d in dirs:
        ast=up.parse_package(d,str(ROOT/'rebuild'))
        cnt=collections.Counter(r['kind'] for r in up.to_rows(ast))
        files=sorted(glob.glob(str(ROOT/'rebuild'/d/'Classes/*.uc')))
        texts=[up.read_uc(f) for f in files]
        src='\n'.join(texts)
        row=dict(package=d,files=len(files),
                 bytes=sum(len(t.encode('utf-8')) for t in texts),
                 lines=sum(t.count('\n') for t in texts),
                 db_classes=dbpkgs.get(d,''),parse_errors=len(ast['errors']),
                 ast_classes=cnt['class'],ast_functions=cnt['function'],ast_vars=cnt['var'],
                 ast_consts=cnt['const'],ast_enums=cnt['enum'],ast_structs=cnt['struct'],
                 ast_states=cnt['state'],state_function_skipped=cnt['state_function_skipped'],
                 defaultproperties=cnt['defaultproperties'],
                 replication=cnt['replication'])
        for name,pat in FEATURES: row[name]=len(re.findall(pat,src))
        rows.append(row)
    with OUT.open('w',encoding='utf-8',newline='') as f:
        w=csv.DictWriter(f,fieldnames=COLS,lineterminator='\n'); w.writeheader(); w.writerows(rows)
    sums={k:sum(r[k] for r in rows if isinstance(r[k],int)) for k in COLS if k!='db_classes' and k!='package'}
    return rows,sums

if __name__=='__main__':
    rows,sums=main()
    print('ROWS',len(rows),'COLS',len(COLS))
    print('SUMS',sums)
