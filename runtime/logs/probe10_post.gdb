set pagination off
set confirm off
python
import gdb, struct
INF=gdb.selected_inferior()
def mem(a,n): return INF.read_memory(a,n).tobytes()
def r32(a): return struct.unpack('<I', mem(a,4))[0]
def r16(a): return struct.unpack('<H', mem(a,2))[0]
def r8(a): return mem(a,1)[0]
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
    except Exception: s='?err'
    _FN[idx]=s; return s
def oname(o): return fname(r32(o+0x20))
def cname(o):
    c=r32(o+0x24)
    return 'None' if c==0 else fname(r32(c+0x20))
def oname_safe(o):
    try: return oname(o)
    except Exception: return '?'
def cname_safe(o):
    try: return cname(o)
    except Exception: return '?'
def cpath(o):
    c=r32(o+0x24); parts=[]; cur=c
    for _ in range(6):
        if not cur: break
        parts.append(oname_safe(cur)); cur=r32(cur+0x18)
    return '.'.join(reversed(parts))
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
    try:
        return '%s.%s [%s] flags=0x%08x'%(opath(o),oname_safe(o),cpath(o),r32(o+0x1c))
    except Exception as e:
        return '0x%08x(?%s)'%(o,e)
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

data=r32(0x8632618); num=r32(0x8632618+4)
raw=mem(data, num*4)
objs=[struct.unpack_from('<I',raw,i*4)[0] for i in range(num)]
pawns=[]; ginfos=[]; pickups=[]; controllers=[]; markers=[]; cats=[]; limbs=[]
for o in objs:
    if not o: continue
    try:
        cn=cname_safe(o); nm=oname_safe(o); tag=opath(o,2)
        if tag.startswith('suburbs-3'):
            if cn=='AWPostalDude' or nm.startswith('AWPostalDude'):
                pawns.append(o)
            if cn in ('GameSinglePlayer','P2GameInfoSingle','AWGameInfoSingle'):
                ginfos.append(o)
            if 'Pickup' in cn:
                pickups.append(o)
            if cn=='AWDudePlayer' or nm.startswith('AWDudePlayer'):
                controllers.append(o)
            if cn in ('DeadDudeMarker','DeadBodyMarker','Stump','LimbExplode','AWDudeHead','TorsoGuts'):
                markers.append(o)
            if 'Cat' in cn and cn not in ('catinv',):
                cats.append(o)
            if cn in ('Stump','AWDudeHead','TorsoGuts') or 'Stump' in cn or 'Guts' in cn:
                limbs.append(o)
    except Exception: pass
print('OBJ_SCAN total=%d pawns=%s ginfos=%s controllers=%s pickups=%d markers=%d'%(
    num, ','.join('0x%08x'%p for p in pawns), ','.join('0x%08x'%g for g in ginfos), ','.join('0x%08x'%c for c in controllers), len(pickups), len(markers)))
for g in ginfos:
    print('GAMEINFO 0x%08x %s'%(g, full(g)))
for p in controllers:
    pr=class_props(r32(p+0x24))
    def pval2(o, nm, default=None):
        if nm not in pr: return default
        off,dim,es,tp,pp,pf=pr[nm]
        if tp=='BoolProperty': return (r32(o+off)&r32(pp+0x6c))!=0
        if tp=='FloatProperty': return rf32(o+off)
        if tp=='IntProperty': return struct.unpack('<i',mem(o+off,4))[0]
        return r32(o+off)
    print('CONTROLLER 0x%08x %s Pawn=0x%08x bDeleteMe=%s bFrozen=%s'%(p, full(p), pval2(p,'Pawn') or 0, pval2(p,'bDeleteMe'), pval2(p,'bFrozen')))
for pi,pawn in enumerate(pawns):
    pcls=r32(pawn+0x24); pp=class_props(pcls)
    def pval(o, nm, default=None):
        if nm not in pp: return default
        off,dim,es,tp,p,pf=pp[nm]
        if tp=='BoolProperty': return (r32(o+off)&r32(p+0x6c))!=0
        if tp=='FloatProperty': return rf32(o+off)
        if tp=='IntProperty': return struct.unpack('<i',mem(o+off,4))[0]
        return r32(o+off)
    print('PAWN#%d 0x%08x %s'%(pi,pawn,full(pawn)))
    print('  health=%s weapon=0x%08x selected=0x%08x controller=0x%08x location=%s velocity=%s rotation=(%d,%d,%d)'%(
        pval(pawn,'Health'), pval(pawn,'Weapon') or 0, pval(pawn,'SelectedItem') or 0, pval(pawn,'Controller') or 0,
        fvec(pawn+224), fvec(pawn+248), struct.unpack('<i',mem(pawn+236,4))[0], struct.unpack('<i',mem(pawn+240,4))[0], struct.unpack('<i',mem(pawn+244,4))[0]))
    print('  bPlayer=%s bDeleteMe=%s bHidden=%s bCanPickupInventory=%s bPlayerStarting=%s Physics=%s Base=%s'%(
        pval(pawn,'bPlayer'), pval(pawn,'bDeleteMe'), pval(pawn,'bHidden'), pval(pawn,'bCanPickupInventory'), pval(pawn,'bPlayerStarting'), pval(pawn,'Physics'), pval(pawn,'Base')))
    wptr=pval(pawn,'Weapon') or 0; sptr=pval(pawn,'SelectedItem') or 0
    chain=[]; cur=r32(pawn+152); guard=0
    while cur and cur not in chain and guard<300:
        chain.append(cur); guard+=1
        try: cur=r32(cur+152)
        except Exception: cur=0
    print('  INVENTORY count=%d head=0x%08x'%(len(chain), r32(pawn+152)))
    for i,o in enumerate(chain):
        c=r32(o+0x24); pr=class_props(c)
        def val(nm, default=None):
            if nm not in pr: return default
            off,dim,es,tp,p,pf=pr[nm]
            if tp=='BoolProperty': return (r32(o+off)&r32(p+0x6c))!=0
            if tp=='FloatProperty': return rf32(o+off)
            if tp=='IntProperty': return struct.unpack('<i',mem(o+off,4))[0]
            return r32(o+off)
        flags=[]
        if o==wptr: flags.append('CURRENT_WEAPON')
        if o==sptr: flags.append('SELECTED')
        print('  INV#%02d 0x%08x %s %s'%(i,o,full(o),','.join(flags)))
print('MARKERS_BEGIN count=%d'%len(markers))
for o in markers:
    print('  MARKER 0x%08x %s loc=%s'%(o, full(o), fvec(o+224)))
print('MARKERS_END')
print('CATS_BEGIN count=%d'%len(cats))
for o in cats:
    print('  CAT 0x%08x %s loc=%s vel=%s'%(o, full(o), fvec(o+224), fvec(o+248)))
print('CATS_END')
print('PICKUPS_BEGIN count=%d'%len(pickups))
for p in sorted(pickups, key=lambda x: oname_safe(x)):
    c=r32(p+0x24); pr=class_props(c)
    def pv(nm, default=None):
        if nm not in pr: return default
        off,dim,es,tp,pp,pf=pr[nm]
        if tp=='BoolProperty': return (r32(p+off)&r32(pp+0x6c))!=0
        if tp=='FloatProperty': return rf32(p+off)
        if tp=='IntProperty': return struct.unpack('<i',mem(p+off,4))[0]
        return r32(p+off)
    extra=[]
    ata=pv('AmountToAdd'); invt=pv('InventoryType'); pers=pv('bPersistent'); dc=pv('DropperController'); inv=pv('Inventory'); bdel=pv('bDeleteMe'); bfro=pv('bFrozen'); bcol=pv('bCollideWorld'); bhid=pv('bHidden')
    if ata is not None: extra.append('AmountToAdd=%s'%ata)
    if invt: extra.append('InventoryType=%s'%full(invt))
    if pers is not None: extra.append('bPersistent=%s'%pers)
    if dc: extra.append('DropperController=%s'%full(dc))
    if inv is not None: extra.append('Inventory=0x%08x'%inv)
    if bdel is not None: extra.append('bDeleteMe=%s'%bdel)
    if bfro is not None: extra.append('bFrozen=%s'%bfro)
    if bhid is not None: extra.append('bHidden=%s'%bhid)
    print('  PICKUP 0x%08x %s loc=%s vel=%s %s'%(p, full(p), fvec(p+224), fvec(p+248), ' '.join(extra)))
print('PICKUPS_END')
end
detach
quit
