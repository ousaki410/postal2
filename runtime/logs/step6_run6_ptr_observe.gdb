set pagination off
set confirm off
set breakpoint pending on
python
import gdb, time, struct
LOGP='/tmp/opencode/step6/run6_observe.log'
LOG=open(LOGP,'a', buffering=1)
INF=gdb.selected_inferior()
T0=time.time()
HITS={}
def ms():
    return time.time()-T0
def mem(a,n):
    return INF.read_memory(a,n).tobytes()
def r32(a):
    return struct.unpack('<I', mem(a,4))[0]
def read_utf16(a, maxchars=64):
    raw=mem(a, maxchars*2)
    s=raw.decode('utf-16-le', errors='replace')
    z=s.find('\x00')
    return s[:z] if z>=0 else s
_FN={}
def fname(idx):
    idx &= 0x3ffff
    if idx==0: return 'None'
    if idx in _FN: return _FN[idx]
    try:
        data=r32(0x862e56c)
        ent=r32(data+idx*4) if data else 0
        s=read_utf16(ent+12) if ent else '?%d'%idx
    except Exception:
        s='?err'
    _FN[idx]=s
    return s
def obj_name(o): return fname(r32(o+0x20))
def obj_class_name(o):
    c=r32(o+0x24)
    return 'None' if c==0 else fname(r32(c+0x20))
def outer_path(o, depth=3):
    parts=[]
    cur=o
    for _ in range(depth):
        oo=r32(cur+0x18) if cur else 0
        if not oo: break
        parts.append(obj_name(oo)); cur=oo
    return '.'.join(reversed(parts))
def obj_info(o):
    try:
        if o==0: return 'NULL'
        if not (0x01000000 <= o < 0x70000000): return 'nonptr=0x%08x'%o
        return '%s.%s [%s] flags=0x%08x'%(outer_path(o), obj_name(o), obj_class_name(o), r32(o+0x1c))
    except Exception as e:
        return 'unreadable(0x%08x):%s'%(o, str(e)[:40])
TARGET_CLASSES=('AWGameState','AWPostalDude','GameSinglePlayer','AWDudePlayer')
def scan_states(tag):
    try:
        data=r32(0x8632618); num=r32(0x8632618+4)
        raw=mem(data, num*4)
        out=[]
        for i in range(num):
            o=struct.unpack_from('<I', raw, i*4)[0]
            if o==0: continue
            try:
                c=r32(o+0x24)
                if c==0: continue
                cn=fname(r32(c+0x20)) if False else None
                # use cached class names
                cn=obj_class_name(o)
                if cn in TARGET_CLASSES:
                    out.append('    #%d 0x%08x %s.%s [%s] flags=0x%08x'%(i,o,outer_path(o),obj_name(o),cn,r32(o+0x1c)))
            except Exception:
                continue
        LOG.write('SCAN %s t=%.2fs num=%d matches=%d\n'%(tag,ms(),num,len(out)))
        for line in out:
            LOG.write(line+'\n')
    except Exception as e:
        LOG.write('SCAN %s failed: %s\n'%(tag,e))
class P(gdb.Breakpoint):
    def __init__(s,spec,name):
        super().__init__(spec, internal=True)
        s.name=name; HITS[name]=0
    def stop(s):
        HITS[s.name]+=1
        n=HITS[s.name]
        extra=''
        try:
            extra+=' eax=0x%08x edx=0x%08x ecx=0x%08x'%(int(gdb.parse_and_eval('$eax'))&0xffffffff, int(gdb.parse_and_eval('$edx'))&0xffffffff, int(gdb.parse_and_eval('$ecx'))&0xffffffff)
        except Exception: pass
        try:
            if s.name in ('GUARD_read','PostLoadGame_dispatch'):
                ebp=int(gdb.parse_and_eval('$ebp'))&0xffffffff
                g=int(gdb.parse_and_eval('*(unsigned int*)(%d-0x48bc)'%ebp))&0xffffffff
                extra+=' GUARD=%d'%g
        except Exception: pass
        LOG.write('HIT %06d t=%.2fs %-22s%s\n'%(n,ms(),s.name,extra))
        if s.name=='ExportTravel':
            for reg in ('eax','edx','ecx','ebx','esi','edi'):
                try:
                    v=int(gdb.parse_and_eval('$'+reg))&0xffffffff
                    LOG.write('    ExportTravel %s=0x%08x -> %s\n'%(reg,v,obj_info(v)))
                except Exception: pass
        if s.name=='PostLoadGame_dispatch':
            scan_states('PostLoadGame_dispatch#%d'%n)
        if s.name=='LoadMap_ENTRY':
            scan_states('LoadMap_ENTRY#%d'%n)
        return False
ANCH=[(0x081d6b60,'LoadMap_ENTRY'),(0x081d6320,'SetClientTravel'),(0x081d6860,'ExportTravel'),
      (0x081d6fb7,'oldPC_destroy'),(0x081f2c20,'ULvl_SpawnPlayActor'),(0x081dbf62,'TravelInfo_consume'),
      (0x081dc717,'GUARD_write_0'),(0x081dcf3a,'GUARD_write_1'),(0x081dca88,'PostLoadGame_dispatch')]
for a,n in ANCH: P('*0x%08x'%a,n)
LOG.write('=== run6 observe attached at t=0 ===\n')
end
continue
