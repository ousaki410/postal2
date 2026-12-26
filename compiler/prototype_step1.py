"""Step-1 minimal prototype driver: parse target package, reconcile DB, verify UE2 container round-trip."""
import csv, json, os, sys, collections
from pathlib import Path
ROOT=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(ROOT/'compiler'))
import ue2_package as ue2, uscript_parser as up, reconcile_db as rd

def collect_language_surface(dirs,root='rebuild'):
    rows=[]; counts=collections.Counter(); errs=[]
    for d in dirs:
        ast=up.parse_package(d,root)
        rr=up.to_rows(ast)
        rows+=rr; counts.update(r['kind'] for r in rr)
        counts['files']+=ast['files']; counts['packages']+=1; counts['parse_errors']+=len(ast['errors'])
        errs+=ast['errors']
    return rows,counts,errs

def main():
    pkg='ReopeningJune2016Scr'
    ast=up.parse_package(pkg)
    rep=rd.reconcile(pkg,ast)
    rows=up.to_rows(ast)
    # package .u byte-level verification (without game/ modification)
    u_path=ROOT/'game/POSTAL 2/System'/f'{pkg}.u'
    rt=ue2.verify_roundtrip(str(u_path),verbose=False)
    hdr=rt['header']
    rt_row=dict(package=pkg,file=str(u_path.relative_to(ROOT)),size_bytes=os.path.getsize(u_path),
                version=f'{hdr.version}/{hdr.licensee}',flags=hex(hdr.flags),
                name_count=len(rt['names']),import_count=len(rt['imports']),export_count=len(rt['exports']),
                header_offset=64,names_end=rt['names_end'],import_offset=hdr.import_offset,
                imports_end=rt['imports_end'],export_offset=hdr.export_offset,exports_end=rt['exports_end'],
                bit_exact_roundtrip=rt['ok'])
    out=ROOT/'compiler'
    cols=['kind','package','name','parent','line','file','extra']
    with (out/'COMPILER_PROTOTYPE_AST.csv').open('w',encoding='utf-8',newline='') as f:
        w=csv.DictWriter(f,fieldnames=cols,lineterminator='\n'); w.writeheader(); w.writerows(rows)
    rcols=['package','file','size_bytes','version','flags','name_count','import_count','export_count',
           'header_offset','names_end','import_offset','imports_end','export_offset','exports_end','bit_exact_roundtrip']
    with (out/'COMPILER_UE2_ROUNDTRIP.csv').open('w',encoding='utf-8',newline='') as f:
        w=csv.DictWriter(f,fieldnames=rcols,lineterminator='\n'); w.writeheader(); w.writerow(rt_row)
    (out/'COMPILER_PROTOTYPE_RECONCILE.json').write_text(json.dumps(rep,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    print('PROTOTYPE',pkg,'AST_ROWS',len(rows),'PARSE_ERRORS',rep['parser_errors'])
    print('DB_RECONCILE',json.dumps({k:(v['matched'] if isinstance(v,dict) and 'matched' in v else v) for k,v in rep.items() if k!='package'},ensure_ascii=False))
    print('UE2_ROUNDTRIP',json.dumps(rt_row,ensure_ascii=False))
    return 0 if (rt['ok'] and all(rep[k]['ast_only']==[] and rep[k]['db_only']==[] for k in ('classes','functions','properties','states')) and rep['parser_errors']==0) else 1

if __name__=='__main__': sys.exit(main())
