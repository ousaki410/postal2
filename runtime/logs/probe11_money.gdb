set pagination off
set confirm off
python
import gdb, struct, time
INF=gdb.selected_inferior()
def mem(a,n): return INF.read_memory(a,n).tobytes()
def r32(a): return struct.unpack('<I', mem(a,4))[0]
def rf32(a): return struct.unpack('<f', mem(a,4))[0]
def read_utf16(a, maxchars=128):
    raw=mem(a, maxchars*2)
    s=raw.decode('utf-16-le', errors='replace'); z=s.find('\x00')
    return s[:z] if z>=0 else s
_FN={}
def fname(idx):
    idx &= 0x3ffff
    if idx==0: return 'None'
    if idx in _FN: return _FN[idx]
    try:
        arr=r32(0x862e56c); ent=r32(arr+idx*4) if arr else 0
        s=read_utf16(ent+12) if ent else '?%d'%idx
    except Exception: s='?err%d'%idx
    _FN[idx]=s; return s
def oname_safe(o):
    try: return fname(r32(o+0x20))
    except Exception: return '?'
def cname_safe(o):
    try:
        c=r32(o+0x24)
        return 'None' if c==0 else fname(r32(c+0x20))
    except Exception: return '?'
def cpath(o):
    try:
        c=r32(o+0x24); parts=[]; cur=c
        for _ in range(8):
            if not cur: break
            parts.append(oname_safe(cur)); cur=r32(cur+0x18)
        return '.'.join(reversed(parts))
    except Exception: return '?'
def opath(o, depth=3):
    parts=[]; cur=o
    for _ in range(depth):
        if not cur: break
        oo=r32(cur+0x18)
        if not oo: break
        parts.append(oname_safe(oo)); cur=oo
    return '.'.join(reversed(parts))
def full(o):
    if not o: return 'None'
    try: return '%s.%s [%s] flags=0x%08x'%(opath(o),oname_safe(o),cpath(o),r32(o+0x1c))
    except Exception: return '0x%08x'%o
def fvec(a):
    try: return '(%.2f, %.2f, %.2f)'%(rf32(a),rf32(a+4),rf32(a+8))
    except Exception: return '(?)'

def class_props(cls):
    d={}; cur=cls; seen=set()
    while cur and cur not in seen:
        seen.add(cur)
        p=r32(cur+0x64); ps=set()
        while p and p not in ps:
            ps.add(p)
            try:
                nm=oname_safe(p); off=r32(p+0x48); dim=r32(p+0x34); es=r32(p+0x38); pf=r32(p+0x3c)
                tp=cname_safe(p)
                d.setdefault(nm,(off,dim,es,tp,p,pf))
            except Exception: break
            p=r32(p+0x4c)
        cur=r32(cur+0x28)
    return d

def propval(o, pr, nm, default=None):
    if nm not in pr: return default
    off,dim,es,tp,p,pf=pr[nm]
    try:
        if tp=='BoolProperty': return (r32(o+off)&r32(p+0x6c))!=0
        if tp=='FloatProperty': return rf32(o+off)
        if tp=='IntProperty': return struct.unpack('<i',mem(o+off,4))[0]
        return r32(o+off)
    except Exception:
        return default

data=r32(0x8632618); num=r32(0x8632618+4)
raw=mem(data, num*4)
objs=[struct.unpack_from('<I',raw,i*4)[0] for i in range(num)]
t0=time.time()
# collect class objects and their super chains
class_objs=[]; classes={}
for o in objs:
    if not o: continue
    try:
        if cname_safe(o)=='Class':
            cn=oname_safe(o)
            class_objs.append(o)
            classes[o]=cn
    except Exception: pass
print('CLASS_OBJS=%d'%len(class_objs))
# find classes whose superclass chain includes Pawn
pawn_classes=set()
def super_of(c):
    try: return r32(c+0x28)
    except Exception: return 0
for c in class_objs:
    cur=c; seen=set(); names=[]
    while cur and cur not in seen:
        seen.add(cur)
        nm=classes.get(cur)
        if nm is not None: names.append(nm)
        if nm=='Pawn':
            pawn_classes.add(c); break
        cur=super_of(cur)
        if cur and cur not in classes:
            try: classes[cur]=oname_safe(cur)
            except Exception: break
print('PAWN_CLASSES=%d elapsed=%.1f'%(len(pawn_classes), time.time()-t0))

moneyinv=[]; catpawns=[]; catctrl=[]
for o in objs:
    if not o: continue
    try:
        cls=r32(o+0x24)
        cn=classes.get(cls) or cname_safe(o)
        nm=oname_safe(o)
        if cn=='MoneyInv' or nm.startswith('MoneyInv'):
            moneyinv.append((o,cls,cn))
        if cn=='CatPawn':
            catpawns.append(o)
        if cn=='AWCatController':
            catctrl.append(o)
    except Exception: pass
print('MONEYINV_OBJS=%s'%', '.join('0x%08x %s flags=0x%08x'%(o, full(o), r32(o+0x1c)) for o,_,_ in moneyinv))
print('MONEYINV count=%d'%len(moneyinv))
for p in catpawns:
    pr=class_props(r32(p+0x24))
    print('CATPAWN 0x%08x %s bDeleteMe=%s Health=%s loc=%s vel=%s'%(p, full(p), propval(p,pr,'bDeleteMe'), propval(p,pr,'Health'), fvec(p+224), fvec(p+248)))
for c in catctrl:
    pr=class_props(r32(c+0x24))
    print('CATCTRL 0x%08x %s bDeleteMe=%s Pawn=0x%08x'%(c, full(c), propval(c,pr,'bDeleteMe'), propval(c,pr,'Pawn') or 0))

# scan all pawn-class objects for inventories
owners=[]
for o in objs:
    if not o: continue
    try:
        cls=r32(o+0x24)
        if cls not in pawn_classes: continue
        inv=r32(o+152)
        if not inv: continue
        chain=[]; cur=inv; seen=set()
        while cur and cur not in seen and len(chain)<200:
            seen.add(cur); chain.append(cur)
            cur=r32(cur+152)
        has_money = any(cname_safe(x)=='MoneyInv' for x in chain)
        if has_money:
            owners.append((o,cls,chain))
    except Exception: pass
print('PAWNS_WITH_MONEY=%d'%len(owners))
for o,cls,chain in owners:
    pr=class_props(cls)
    print('OWNER 0x%08x %s Health=%s bPlayer=%s Controller=0x%08x loc=%s'%(o, full(o), propval(o,pr,'Health'), propval(o,pr,'bPlayer'), propval(o,pr,'Controller') or 0, fvec(o+224)))
    for x in chain:
        cn=cname_safe(x); nm=oname_safe(x)
        if cn=='MoneyInv' or 'Money' in nm:
            xpr=class_props(r32(x+0x24))
            print('   ITEM 0x%08x %s Amount=%s bDeleteMe=%s'%(x, full(x), propval(x,xpr,'Amount'), propval(x,xpr,'bDeleteMe')))
# also list any pawns whose flags are pending? skip
# nearby NPCs inventory non-empty summary
npc_inv=[]
for o in objs:
    if not o: continue
    try:
        cls=r32(o+0x24)
        if cls not in pawn_classes: continue
        cn=classes.get(cls) or cname_safe(o)
        if cn=='AWPostalDude' and oname_safe(o) in ('AWPostalDude2','AWPostalDude3'): pass
        inv=r32(o+152)
        if not inv: continue
        cnt=0; cur=inv; seen=set(); names=[]
        while cur and cur not in seen and cnt<20:
            seen.add(cur); cnt+=1; names.append(cname_safe(cur)); cur=r32(cur+152)
        if cnt>0:
            npc_inv.append((o,cn,names))
    except Exception: pass
print('PAWNS_WITH_INVENTORY=%d'%len(npc_inv))
for o,cn,names in npc_inv[:60]:
    print('  INVOWNER 0x%08x %s %s [%s]'%(o, full(o), names, cpath(o)))
print('ELAPSED=%.1f'%(time.time()-t0))
end
detach
quit
