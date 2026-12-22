set pagination off
set confirm off
python
import gdb, struct
inf = gdb.selected_inferior()
def mem(a,n):
    return inf.read_memory(a,n).tobytes()
def r32(a): return struct.unpack('<I', mem(a,4))[0]
def read_utf16(a, maxchars=64):
    raw = mem(a, maxchars*2)
    s = raw.decode('utf-16-le', errors='replace')
    z = s.find('\x00')
    return s[:z] if z>=0 else s
def fname(idx):
    if idx == 0: return 'None'
    data = r32(0x862e56c)
    ent = r32(data + (idx & 0x3ffff)*4)
    if ent == 0: return '?%d'%idx
    return read_utf16(ent+12)
def obj_name(o): return fname(r32(o+0x20))
def obj_class_name(o):
    c = r32(o+0x24)
    return 'None' if c==0 else fname(r32(c+0x20))
def outer_path(o, depth=4):
    parts=[]
    cur=o
    for _ in range(depth):
        oo = r32(cur+0x18) if cur else 0
        if not oo: break
        parts.append(obj_name(oo))
        cur=oo
    return '.'.join(reversed(parts))
data = r32(0x8632618); num = r32(0x8632618+4)
print('GObjObjects data=0x%x num=%d'%(data,num))
for i in range(num):
    o = r32(data + i*4)
    if o == 0: continue
    try:
        cn = obj_class_name(o); on = obj_name(o)
        if cn == 'AWGameState' or cn == 'AWPostalDude' or cn == 'GameSinglePlayer' or cn == 'AWDudePlayer':
            op = outer_path(o)
            flags = r32(o+0x1c)
            print('  #%d obj=0x%08x flags=0x%08x name=%s class=%s outer=%s' % (i,o,flags,on,cn,op))
    except Exception:
        continue
end
detach
quit
