"""Minimal UScript lexer + declaration AST parser (read-only on rebuild/).
Declaration surface only: class/const/enum/struct/var/function/event/state/replication/
defaultproperties; statement bodies lexed and brace-balanced, not compiled.
"""
import re, json, os, sys, collections
from dataclasses import dataclass,field

TOKEN_RE=re.compile(r'''
 (?P<WS>\s+)
 |(?P<LINECOMMENT>//[^\n]*)
 |(?P<BLOCKCOMMENT>/\*[\s\S]*?\*/)
 |(?P<STRING>"(?:\\.|[^"\\])*")
 |(?P<CHAR>'(?:\\.|[^'\\])*')
 |(?P<NUMBER>0[xX][0-9a-fA-F]+|\d+(?:\.\d+)?)
 |(?P<IDENT>[A-Za-z_][A-Za-z0-9_]*)
 |(?P<PUNCT>[{}()\[\];,.:=<>!+\-*/%&|^~?@#$\\])
''',re.X)

@dataclass
class Tok:
    kind:str; text:str; line:int; pos:int

def lex(src):
    out=[]; p=0; line=1
    while p<len(src):
        m=TOKEN_RE.match(src,p)
        if not m: raise SyntaxError(f'unlexed char {src[p]!r} at line {line}')
        k=m.lastgroup; t=m.group(); nl=t.count('\n')
        if k not in ('WS','LINECOMMENT','BLOCKCOMMENT'): out.append(Tok(k,t,line,p))
        line+=nl; p=m.end()
    return out

@dataclass
class VarDecl:
    name:str; typ:str; flags:list; line:int; raw:str
@dataclass
class FuncDecl:
    name:str; ret:str; modifiers:list; params:str; line:int; body_line_count:int; native_index:int|None
@dataclass
class StateDecl:
    name:str; modifiers:list; line:int; ignores:list; functions:list
@dataclass
class ClassDecl:
    name:str; parent:str; modifiers:list; line:int; file:str;
    consts:list=field(default_factory=list); enums:list=field(default_factory=list)
    structs:list=field(default_factory=list); vars:list=field(default_factory=list)
    functions:list=field(default_factory=list); states:list=field(default_factory=list)
    replication:bool=False; defaultproperties:bool=False; cpptext:bool=False
    state_functions_skipped:int=0

MODIFIERS={'simulated','static','native','final','exec','event','singular','iterator',
           'latent','private','protected','const','abstract','notplaceable','placeable',
           'config','editinline','export','noexport','transient','travel','globalconfig',
           'auto','localized','deprecated','input','edfindable','editconst','instanced'}
VAR_FLAGS={'travel','transient','const','native','globalconfig','config','editinline','export',
           'localized','private','protected','input','edfindable','deprecated','editconst'}

def skip_paren(toks,i,open_='(',close_=')'):
    assert toks[i].text==open_, (i,toks[i])
    depth=0
    while i<len(toks):
        if toks[i].text==open_: depth+=1
        elif toks[i].text==close_:
            depth-=1
            if depth==0: return i+1
        i+=1
    raise SyntaxError('unbalanced paren')

def skip_brace(toks,i): return skip_paren(toks,i,'{','}')

def _raw(src,toks,a,b): return src[toks[a].pos:toks[b-1].pos+len(toks[b-1].text)]

def _find_native_index(toks,i,j):
    for k in range(i,j):
        if toks[k].text=='native' and k+2<j and toks[k+1].text=='(' and toks[k+2].kind=='NUMBER':
            return int(toks[k+2].text,0)
    return None

def _parse_var_group(src,toks,i,j,cls,line):
    """Parse one var declaration statement tokens [i,j) (excluding trailing ';')."""
    # strip leading 'var' and optional (specifiers)
    k=i+1
    flags=[]
    if k<j and toks[k].text=='(':
        e=skip_paren(toks,k)
        flags=[x.text for x in toks[k+1:e-1] if x.kind=='IDENT']
        k=e
    body=[x for x in toks[k:j] if x.text!=',']
    # identify type index: first IDENT not in VAR_FLAGS / group specifier / modifier
    ti=None
    for p,x in enumerate(body):
        if x.kind=='IDENT' and x.text.lower() not in VAR_FLAGS and x.text.capitalize() not in {f.capitalize() for f in flags} and x.text not in ('var','array','class'):
            ti=p; break
    if ti is None: return
    typ=body[ti].text
    # declarators: each IDENT at depth 0 after type, separated by ','
    depth=0; names=[]
    for x in body[ti+1:]:
        if x.text in ('(','['): depth+=1; continue
        if x.text in (')',']'): depth-=1; continue
        if depth==0 and x.kind=='IDENT': names.append(x.text)
    # Phase-2 fix #2: capture ALL comma-separated declarators in one var statement
    for nm in names:
        cls.vars.append(VarDecl(name=nm,typ=typ,flags=flags,line=line,raw=_raw(src,toks,i,j)))

def read_uc(path):
    raw=open(path,'rb').read()
    if raw.startswith(b'\xff\xfe'): return raw[2:].decode('utf-16-le')
    if raw.startswith(b'\xfe\xff'): return raw[2:].decode('utf-16-be')
    return raw.decode('utf-8',errors='replace')

def parse_file(path):
    src=read_uc(path)
    toks=lex(src); n=len(toks); cls=None; i=0
    state_body_ranges=[]
    while i<n:
        t=toks[i]
        if t.kind!='IDENT': i+=1; continue
        w=t.text
        if w=='class' and cls is None and i+1<n and toks[i+1].kind=='IDENT':
            j=i+1; name=toks[j].text; j+=1; mods=[]; parent=''
            while j<n and toks[j].text not in (';','{'):
                if toks[j].text=='extends' and j+1<n: parent=toks[j+1].text; j+=2; continue
                if toks[j].kind=='IDENT': mods.append(toks[j].text)
                j+=1
            cls=ClassDecl(name=name,parent=parent,modifiers=mods,line=t.line,file=path)
            if j<n and toks[j].text=='{': i=skip_brace(toks,j)
            else: i=j+1
            continue
        if cls is None: i+=1; continue
        if w=='const' and i+1<n and toks[i+1].kind=='IDENT':
            cls.consts.append((toks[i+1].text,t.line)); i+=2
            while i<n and toks[i].text!=';': i+=1
            i+=1; continue
        if w=='enum' and i+1<n and toks[i+1].kind=='IDENT':
            en=toks[i+1].text; j=i+2
            if j<n and toks[j].text=='{':
                e=skip_brace(toks,j); vals=[x.text for x in toks[j+1:e-1] if x.kind=='IDENT']
                cls.enums.append((en,vals,t.line)); i=e
                while i<n and toks[i].text!=';': i+=1
                i+=1; continue
        if w=='struct' and i+1<n and toks[i+1].kind=='IDENT':
            sn=toks[i+1].text; j=i+2
            while j<n and toks[j].text not in ('{',';'): j+=1
            if j<n and toks[j].text=='{':
                e=skip_brace(toks,j); cls.structs.append((sn,t.line)); i=e
                while i<n and toks[i].text!=';': i+=1
                i+=1; continue
        if w=='var':
            j=i+1; depth=0; start=i
            while j<n:
                if toks[j].text in ('(','['): depth+=1
                elif toks[j].text in (')',']'): depth-=1
                elif depth==0 and toks[j].text in (';','{'): break
                j+=1
            if j<n and toks[j].text==';': _parse_var_group(src,toks,start,j,cls,t.line); i=j+1
            elif j<n and toks[j].text=='{':
                try: e=skip_brace(toks,j)
                except SyntaxError:
                    i=j+1; continue
                while e<n and toks[e].text!=';': e+=1
                i=e+1 if e<n else j+1
            else: i=j+1
            continue
        if w in ('function','event'):
            j=i+1; ret=''
            if j<n and toks[j].kind=='IDENT' and toks[j].text not in MODIFIERS and not (j+1<n and toks[j+1].text=='('):
                ret=toks[j].text; j+=1
            if j<n and toks[j].text=='(' and ret=='':
                fname=toks[i+1].text; ret=''; j=i+2
            elif j<n and toks[j].kind=='IDENT':
                fname=toks[j].text; j+=1
            else: i+=1; continue
            p=j
            while p<n and toks[p].text!='(' and toks[p].text not in (';','{'): p+=1
            if p<n and toks[p].text=='(': q=skip_paren(toks,p); params=_raw(src,toks,p,q)
            else: params=''; q=p
            h=q
            while h<n and toks[h].text not in (';','{'): h+=1
            mods=[x.text for x in toks[i+1:p] if x.kind=='IDENT' and x.text in MODIFIERS]
            nidx=_find_native_index(toks,i,h)
            bl=0
            header_start=i
            in_state = any(a<=header_start<b for a,b in state_body_ranges)
            if h<n and toks[h].text=='{':
                e=skip_brace(toks,h)
                bl=0 if in_state else toks[e-1].line-toks[h].line+1
                if in_state:
                    # skip only this function's body; continue scanning remaining state-body declarations
                    i=h+1
                    while i<e:
                        if toks[i].kind=='IDENT' and (toks[i].text=='state' or (toks[i].text=='auto' and i+1<n and toks[i+1].text=='state')):
                            break
                        if toks[i].kind=='IDENT' and toks[i].text in ('function','event'):
                            break
                        i+=1
                else: i=e
            else: i=h+1
            if in_state:
                cls.state_functions_skipped+=1
            else:
                cls.functions.append(FuncDecl(name=fname,ret=ret,modifiers=mods,params=params,line=t.line,body_line_count=bl,native_index=nidx))
            continue
        if (w=='state' or (w=='auto' and i+1<n and toks[i+1].text=='state')) and cls is not None:
            j=i+2 if w=='auto' else i+1
            sname=toks[j].text if j<n and toks[j].kind=='IDENT' else ''
            k=j+1
            while k<n and toks[k].text not in ('{',';'): k+=1
            if k<n and toks[k].text=='{':
                e=skip_brace(toks,k); mods=[x.text for x in toks[j+1:k] if x.kind=='IDENT' and x.text in MODIFIERS]
                cls.states.append(StateDecl(name=sname,modifiers=mods,line=t.line,ignores=[],functions=[]))
                state_body_ranges.append((k,e))
                i=k+1; continue
        if w in ('replication','defaultproperties','cpptext'):
            j=i+1
            while j<n and toks[j].text not in ('{',';'): j+=1
            if j<n and toks[j].text=='{':
                try: e=skip_brace(toks,j)
                except SyntaxError: i=j+1; continue
                if w=='replication': cls.replication=True
                elif w=='defaultproperties': cls.defaultproperties=True
                else: cls.cpptext=True
                i=e; continue
        i+=1
    return cls

def parse_package(pkg_dir,root='rebuild'):
    cdir=f'{root}/{pkg_dir}/Classes'
    files=sorted(f'{cdir}/{x}' for x in os.listdir(cdir) if x.endswith('.uc')) if os.path.isdir(cdir) else []
    classes=[]; errors=[]
    for f in files:
        try:
            c=parse_file(f)
            if c: classes.append(c)
        except Exception as ex: errors.append((f,repr(ex)))
    return dict(package=pkg_dir,files=len(files),classes=classes,errors=errors)

def to_rows(pkg):
    rows=[]
    for c in pkg['classes']:
        rows.append(dict(kind='class',package=pkg['package'],name=c.name,parent=c.parent,line=c.line,file=c.file,extra=';'.join(c.modifiers)))
        for n,l in c.consts: rows.append(dict(kind='const',package=pkg['package'],name=n,parent=c.name,line=l,file=c.file,extra=''))
        for n,v,l in c.enums: rows.append(dict(kind='enum',package=pkg['package'],name=n,parent=c.name,line=l,file=c.file,extra=','.join(v)))
        for n,l in c.structs: rows.append(dict(kind='struct',package=pkg['package'],name=n,parent=c.name,line=l,file=c.file,extra=''))
        for v in c.vars: rows.append(dict(kind='var',package=pkg['package'],name=v.name,parent=c.name,line=v.line,file=c.file,extra=v.typ+(' ['+','.join(v.flags)+']' if v.flags else '')))
        for f in c.functions: rows.append(dict(kind='function',package=pkg['package'],name=f.name,parent=c.name,line=f.line,file=c.file,extra=('native(%d)'%f.native_index if f.native_index else 'script')+';ret='+f.ret+';body_lines='+str(f.body_line_count)))
        for s in c.states: rows.append(dict(kind='state',package=pkg['package'],name=s.name,parent=c.name,line=s.line,file=c.file,extra=';'.join(s.modifiers)))
        for _ in range(c.state_functions_skipped): rows.append(dict(kind='state_function_skipped',package=pkg['package'],name='(state body function)',parent=c.name,line=0,file=c.file,extra='not counted in AST class/function rows'))
        if c.replication:
            rows.append(dict(kind='replication',package=pkg['package'],name='replication',parent=c.name,line=0,file=c.file,extra=''))
        if c.defaultproperties: rows.append(dict(kind='defaultproperties',package=pkg['package'],name='defaultproperties',parent=c.name,line=0,file=c.file,extra=''))
    return rows

if __name__=='__main__':
    pkg=parse_package(sys.argv[1],sys.argv[2] if len(sys.argv)>2 else 'rebuild')
    rows=to_rows(pkg)
    print('PACKAGE',pkg['package'],'files',pkg['files'],'classes',len(pkg['classes']),'errors',len(pkg['errors']))
    for e in pkg['errors'][:10]: print(' ERR',e)
    print('AST_ROWS',len(rows),dict(collections.Counter(r['kind'] for r in rows)))
