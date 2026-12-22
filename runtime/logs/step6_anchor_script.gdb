set pagination off
set confirm off
set breakpoint pending on
python
import gdb, time
LOG=open('/tmp/opencode/step6/travel_attach.log','a')
HITS={}
T0=time.time()
class P(gdb.Breakpoint):
    def __init__(s,spec,name):
        super().__init__(spec,internal=True); s.name=name; HITS[name]=0
    def stop(s):
        HITS[s.name]+=1
        n=HITS[s.name]; dt=time.time()-T0
        extra=''
        try:
            ecx=int(gdb.parse_and_eval('$ecx'))&0xffffffff
            extra+=' ecx=0x%08x'%ecx
        except: pass
        try:
            if s.name in ('GUARD_read','PostLoadGame_dispatch'):
                ebp=int(gdb.parse_and_eval('$ebp'))&0xffffffff
                g=int(gdb.parse_and_eval('*(unsigned int*)(%d-0x48bc)'%ebp))&0xffffffff
                extra+=' GUARD=%d'%g
        except: pass
        LOG.write('HIT %06d t=%7.2fs %-24s%s\n'%(n,dt,s.name,extra)); LOG.flush()
        return False
ANCH=[(0x081d6b60,'LoadMap_ENTRY'),(0x081d6320,'SetClientTravel'),(0x081d6860,'ExportTravel'),
      (0x081d6fb7,'oldPC_destroy'),(0x081f2c20,'ULvl_SpawnPlayActor'),(0x081dbf62,'TravelInfo_consume'),
      (0x081dc37d,'BP1_PreBeginPlay'),(0x081dc3e4,'BP2_BeginPlay'),(0x081dc530,'BP3_PostBeginPlay'),
      (0x081dc5d5,'BP4_PostNetBeginPlay'),(0x081dc717,'GUARD_write_0'),(0x081dcf3a,'GUARD_write_1'),
      (0x081dca88,'PostLoadGame_dispatch')]
for a,n in ANCH: P('*0x%08x'%a,n)
import atexit
atexit.register(lambda:(LOG.write('=== TOTALS ===\n'+''.join('  %-24s %d\n'%(k,v) for k,v in HITS.items())+'\n'),LOG.flush()))
end
continue
