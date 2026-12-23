set pagination off
set confirm off
python
import gdb, struct
INF=gdb.selected_inferior()
def mem(a,n): return INF.read_memory(a,n).tobytes()
def r32(a): return struct.unpack('<I', mem(a,4))[0]
def rf32(a): return struct.unpack('<f', mem(a,4))[0]
def read_utf16(a, maxchars=128):
    raw=mem(a, maxchars*2); s=raw.decode('utf-16-le', errors='replace'); z=s.find('\x00'); return s[:z] if z>=0 else s
_FN={}
def fname(idx):
    idx &= 0x3ffff
    if idx==0: return 'None'
    if idx in _FN: return _FN[idx]
    try:
        arr=r32(0x862e56c); ent=r32(arr+idx*4) if arr else 0
        s=read_utf16(ent+12) if ent else '?%d'%idx
    except Exception: s='?err'
    _FN[idx]=s; return s
def oname_safe(o):
    try: return fname(r32(o+0x20))
    except Exception: return '?'
def cname_safe(o):
    try:
        c=r32(o+0x24); return 'None' if c==0 else fname(r32(c+0x20))
    except Exception: return '?'
def outer_top(o):
    cur=o; last=None
    for _ in range(20):
        if not cur: break
        last=cur
        try: cur=r32(cur+0x18)
        except Exception: break
        if not cur: break
    try: return oname_safe(last)
    except Exception: return '?'
def full(o):
    try: return '%s.%s [%s] flags=0x%08x'%(outer_top(o),oname_safe(o),cname_safe(o),r32(o+0x1c))
    except Exception: return '0x%08x'%o
def class_props(cls):
    d={}; cur=cls; seen=set()
    while cur and cur not in seen:
        seen.add(cur); p=r32(cur+0x64); ps=set()
        while p and p not in ps:
            ps.add(p)
            try:
                nm=oname_safe(p); off=r32(p+0x48); dim=r32(p+0x34); es=r32(p+0x38); tp=cname_safe(p)
                d.setdefault(nm,(off,dim,es,tp,p))
            except Exception: break
            p=r32(p+0x4c)
        cur=r32(cur+0x28)
    return d
def pv(o, pr, nm, default=None):
    if nm not in pr: return default
    off,dim,es,tp,p=pr[nm]
    try:
        if tp=='BoolProperty': return (r32(o+off)&r32(p+0x6c))!=0
        if tp=='FloatProperty': return rf32(o+off)
        if tp=='IntProperty': return struct.unpack('<i', mem(o+off,4))[0]
        return r32(o+off)
    except Exception: return default
num=r32(0x8632618+4); raw=mem(r32(0x8632618), num*4)
objs=[struct.unpack_from('<I',raw,i*4)[0] for i in range(num)]
pkg={}
for o in objs:
    if not o: continue
    try:
        t=outer_top(o); pkg[t]=pkg.get(t,0)+1
    except Exception: pass
print('GOBJ_NUM=%d top_pkgs=%s'%(num, sorted(pkg.items(), key=lambda x:-x[1])[:15]))
for o in objs:
    if not o: continue
    try:
        cn=cname_safe(o); nm=oname_safe(o)
        if cn in ('AWPostalDude','AWDudePlayer','GameSinglePlayer','MoneyPickup','CatPawn','AWCatController','DeadBodyMarker','DeadDudeMarker'):
            pr=class_props(r32(o+0x24))
            extra=''
            if cn=='AWPostalDude':
                extra=' Health=%s bPlayer=%s Inv=0x%08x Weapon=0x%08x Selected=0x%08x'%(pv(o,pr,'Health'),pv(o,pr,'bPlayer'),r32(o+152),pv(o,pr,'Weapon') or 0,pv(o,pr,'SelectedItem') or 0)
            elif cn=='AWDudePlayer':
                extra=' Pawn=0x%08x bDeleteMe=%s'%(pv(o,pr,'Pawn') or 0, pv(o,pr,'bDeleteMe'))
            elif cn=='MoneyPickup':
                extra=' AmountToAdd=%s bPersistent=%s Dropper=%s bDeleteMe=%s'%(pv(o,pr,'AmountToAdd'),pv(o,pr,'bPersistent'),full(pv(o,pr,'DropperController')) if pv(o,pr,'DropperController') else 'None',pv(o,pr,'bDeleteMe'))
            print('  OBJ', full(o), extra)
    except Exception as e: pass
print('done')
end
detach
quit
