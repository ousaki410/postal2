"""Reconcile compiler AST of one package against database/postal2_reverse.sqlite3."""
import csv, json, sqlite3, sys, collections
from pathlib import Path
import uscript_parser as up

ROOT=Path(__file__).resolve().parent.parent
DB=ROOT/'database/postal2_reverse.sqlite3'

def db_rows(pkg_name):
    c=sqlite3.connect(str(DB))
    return dict(
      classes=set(r[0] for r in c.execute("select cl.class_name from classes cl join packages pk on cl.package_id=pk.package_id where pk.internal_package_name=?",(pkg_name,))),
      parents={r[0]:r[1] for r in c.execute("select cl.class_name,cl.parent_class_name from classes cl join packages pk on cl.package_id=pk.package_id where pk.internal_package_name=?",(pkg_name,))},
      funcs=collections.Counter(r[0].split('.')[-1] for r in c.execute("select f.full_path from functions f join classes cl on f.class_id=cl.class_id join packages pk on cl.package_id=pk.package_id where pk.internal_package_name=?",(pkg_name,))),
      props=collections.Counter(r[0] for r in c.execute("select p.property_name from properties p join classes cl on p.class_id=cl.class_id join packages pk on cl.package_id=pk.package_id where pk.internal_package_name=?",(pkg_name,))),
      states=collections.Counter(r[0] for r in c.execute("select s.state_name from states s join classes cl on s.class_id=cl.class_id join packages pk on cl.package_id=pk.package_id where pk.internal_package_name=?",(pkg_name,))),
    )

def reconcile(pkg_name, ast_pkg):
    db=db_rows(pkg_name)
    ast_classes={c.name:c for c in ast_pkg['classes']}
    ast_funcs=collections.Counter()
    ast_vars=collections.Counter()
    ast_states=collections.Counter()
    for c in ast_pkg['classes']:
        for f in c.functions: ast_funcs[f.name]+=1
        for v in c.vars: ast_vars[v.name]+=1
        for s in c.states: ast_states[s.name]+=1
    def diff(astc,dbc):
        a=set(astc); b=set(dbc)
        return dict(ast_total=sum(astc.values()),db_total=sum(dbc.values()),
                    matched=sum(min(astc[k],dbc[k]) for k in a&b),
                    ast_only=sorted((a-b)),db_only=sorted((b-a)),
                    count_mismatch={k:(astc[k],dbc[k]) for k in a&b if astc[k]!=dbc[k]})
    parent_match=sum(1 for n,c in ast_classes.items() if (c.parent or '')==(db['parents'].get(n) or ''))
    return dict(package=pkg_name,parser_errors=len(ast_pkg['errors']),
                classes=dict(ast=len(ast_classes),db=len(db['classes']),matched=len(set(ast_classes)&db['classes']),
                             ast_only=sorted(set(ast_classes)-db['classes']),db_only=sorted(db['classes']-set(ast_classes)),
                             parent_match=parent_match,parent_mismatch={n:(c.parent,db['parents'].get(n)) for n,c in ast_classes.items() if (c.parent or '')!=(db['parents'].get(n) or '')}),
                functions=diff(ast_funcs,db['funcs']),
                properties=diff(ast_vars,db['props']),
                states=diff(ast_states,db['states']))

if __name__=='__main__':
    pkg=sys.argv[1]
    ast=up.parse_package(pkg)
    rep=reconcile(pkg,ast)
    print(json.dumps(rep,ensure_ascii=False,indent=2))
    # write report json if requested
    if len(sys.argv)>2: Path(sys.argv[2]).write_text(json.dumps(rep,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
