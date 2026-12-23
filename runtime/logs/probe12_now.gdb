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
def opath(o, depth=3):
    parts=[]; cur=o
    for _ in range(depth):
        if not cur: break
        oo=r32(cur+0x18)
        if not oo: break
        parts.append(oname_safe(oo)); cur=oo
    return '.'.join(reversed(parts))
def full(o):
    try: return '%s.%s [%s] flags=0x%08x'%(opath(o),oname_safe(o),cname_safe(o),r32(o+0x1c))
    except Exception: return '0x%08x'%o
num=r32(0x8632618+4)
print('GOBJ_NUM=%d'%num)
data=r32(0x8632618)
raw=mem(data, num*4)
objs=[struct.unpack_from('<I',raw,i*4)[0] for i in range(num)]
counts={}
for o in objs:
    if not o: continue
    tag=opath(o,2); cn=cname_safe(o)
    if tag.startswith('suburbs-3'):
        counts[cn]=counts.get(cn,0)+1
print('suburbs3_count=%d total_tagged=%d'%(sum(counts.values()), len(counts)))
print('top_suburbs3_classes=%s'%sorted(counts.items(), key=lambda x:-x[1])[:20])
for o in objs:
    if not o: continue
    try:
        tag=opath(o,2); cn=cname_safe(o)
        if tag.startswith('suburbs-3') and cn in ('GameSinglePlayer','AWDudePlayer','AWPostalDude','MoneyPickup'):
            print('  OBJ', full(o))
        if cn in ('GameSinglePlayer','AWDudePlayer') and tag and not tag.startswith('suburbs-3'):
            print('  OTHER_GAME', full(o))
    except Exception: pass
print('level_tags=')
tags=set()
for o in objs:
    if not o: continue
    try:
        tag=opath(o,2)
        if tag and '.' not in tag and not tag.startswith('Package') and o in ():
            pass
    except Exception: pass
# list active GameSinglePlayer objects anywhere
for o in objs:
    if not o: continue
    try:
        if cname_safe(o) in ('GameSinglePlayer','GameInfo'):
            print('GAMEINFO_ANY', full(o))
    except Exception: pass
print('done')
end
detach
quit
