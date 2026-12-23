set pagination off
set confirm off
set width 0
python
import gdb, struct, time

INF = gdb.selected_inferior()
LOGF = open('/tmp/opencode/step7live/death_trace.log', 'a', buffering=1)

def emit(s):
    try:
        LOGF.write(s + '\n')
        LOGF.flush()
    except Exception:
        pass

def mem(a, n):
    return INF.read_memory(a, n).tobytes()
def r32(a):
    return struct.unpack('<I', mem(a, 4))[0]
def r16(a):
    return struct.unpack('<H', mem(a, 2))[0]
def r8(a):
    return mem(a, 1)[0]
def ri32(a):
    return struct.unpack('<i', mem(a, 4))[0]
def rf32(a):
    return struct.unpack('<f', mem(a, 4))[0]

def read_utf16(a, maxchars=128):
    raw = mem(a, maxchars * 2)
    s = raw.decode('utf-16-le', errors='replace')
    z = s.find('\x00')
    return s[:z] if z >= 0 else s

_FN = {}
def fname(idx):
    idx &= 0x3ffff
    if idx == 0:
        return 'None'
    if idx in _FN:
        return _FN[idx]
    try:
        arr = r32(0x862e56c)
        ent = r32(arr + idx * 4) if arr else 0
        s = read_utf16(ent + 12) if ent else '?%d' % idx
    except Exception:
        s = '?err%d' % idx
    _FN[idx] = s
    return s

def oname(o):
    if not o:
        return 'None'
    return fname(r32(o + 0x20))
def cname(o):
    if not o:
        return 'None'
    c = r32(o + 0x24)
    return 'None' if c == 0 else fname(r32(c + 0x20))

def opath(o, depth=2):
    parts = []
    cur = o
    for _ in range(depth):
        if not cur:
            break
        oo = r32(cur + 0x18)
        if not oo:
            break
        parts.append(oname(oo))
        cur = oo
    return '.'.join(reversed(parts))

def cpath(c):
    parts = []
    cur = c
    for _ in range(7):
        if not cur:
            break
        try:
            parts.append(oname(cur))
        except Exception:
            parts.append('?')
            break
        try:
            cur = r32(cur + 0x18)
        except Exception:
            break
    return '.'.join(reversed(parts))

def full(o):
    if not o:
        return 'None'
    try:
        return '%s.%s [%s] flags=0x%08x' % (opath(o, 3), oname(o), cpath(r32(o + 0x24)), r32(o + 0x1c))
    except Exception as e:
        return '0x%08x(?%s)' % (o, e)

def fvec(a):
    try:
        return '(%.2f,%.2f,%.2f)' % (rf32(a), rf32(a + 4), rf32(a + 8))
    except Exception:
        return '(?)'

_props_cache = {}
def class_props(cls):
    if not cls:
        return {}
    if cls in _props_cache:
        return _props_cache[cls]
    d = {}
    cur = cls
    seen = set()
    while cur and cur not in seen:
        seen.add(cur)
        try:
            p = r32(cur + 0x64)
        except Exception:
            break
        ps = set()
        while p and p not in ps:
            ps.add(p)
            try:
                nm = oname(p)
                off = r32(p + 0x48)
                dim = r32(p + 0x34)
                es = r32(p + 0x38)
                tp = cname(p)
                pf = r32(p + 0x3c)
                if nm not in d:
                    d[nm] = (off, dim, es, tp, p, pf)
            except Exception:
                break
            try:
                p = r32(p + 0x4c)
            except Exception:
                break
        try:
            cur = r32(cur + 0x28)
        except Exception:
            break
    _props_cache[cls] = d
    return d

def get_prop(o, nm):
    try:
        c = r32(o + 0x24)
        pr = class_props(c)
        if nm not in pr:
            return None
        off, dim, es, tp, p, pf = pr[nm]
        if tp == 'BoolProperty':
            return (r32(o + off) & r32(p + 0x6c)) != 0
        if tp == 'FloatProperty':
            return rf32(o + off)
        if tp == 'IntProperty':
            return ri32(o + off)
        if tp == 'ByteProperty':
            return r8(o + off)
        return r32(o + off)
    except Exception:
        return None

def param_dict(uf, frame):
    out = []
    try:
        loc = r32(frame + 0x10)
        parmsize = r16(uf + 0x7a)
        p = r32(uf + 0x3c)
        seen = set()
        n = 0
        while p and p not in seen and n < 96:
            seen.add(p)
            n += 1
            try:
                pf = r32(p + 0x3c)
                if pf & 0x80:
                    nm = oname(p)
                    tp = cname(p)
                    off = r32(p + 0x48)
                    dim = r32(p + 0x34)
                    es = r32(p + 0x38)
                    val = '?'
                    if loc and off < max(parmsize, 4):
                        if tp == 'BoolProperty':
                            val = str((r32(loc + off) & r32(p + 0x6c)) != 0)
                        elif tp == 'IntProperty':
                            val = str(ri32(loc + off))
                        elif tp == 'FloatProperty':
                            val = '%.4g' % rf32(loc + off)
                        elif tp == 'ByteProperty':
                            val = str(r8(loc + off) if es == 1 else ri32(loc + off))
                        elif tp in ('ObjectProperty', 'ClassProperty'):
                            ptr = r32(loc + off)
                            val = ('0x%08x %s' % (ptr, full(ptr))) if ptr else 'None'
                        elif tp == 'NameProperty':
                            val = fname(r32(loc + off))
                        elif tp == 'StructProperty':
                            if es == 12:
                                val = fvec(loc + off)
                            else:
                                val = 'hex:' + mem(loc + off, min(es, 16)).hex()
                        elif tp == 'StringProperty':
                            val = 'ptr=0x%08x' % r32(loc + off)
                        else:
                            val = '0x%08x' % r32(loc + off)
                    out.append('%s=%s' % (nm, val))
            except Exception as e:
                out.append('??=%s' % e)
            try:
                p = r32(p + 0x2c)
            except Exception:
                break
    except Exception as e:
        out.append('<param_err %s>' % e)
    return '{' + ', '.join(out) + '}'

def find_param_ptr(uf, frame, want):
    try:
        loc = r32(frame + 0x10)
        p = r32(uf + 0x3c)
        seen = set()
        n = 0
        while p and p not in seen and n < 96:
            seen.add(p); n += 1
            try:
                if (r32(p + 0x3c) & 0x80) and oname(p) == want:
                    return r32(loc + r32(p + 0x48))
            except Exception:
                pass
            try:
                p = r32(p + 0x2c)
            except Exception:
                break
    except Exception:
        pass
    return 0

# Baseline scan: pawn/controller/gameinfo/inventory under suburbs-3
GObjData = r32(0x8632618)
GObjNum = r32(0x8632618 + 4)
raw = mem(GObjData, GObjNum * 4)
objs = [struct.unpack_from('<I', raw, i * 4)[0] for i in range(GObjNum)]
pawn_addr = 0
gameinfo_addr = 0
controller_addr = 0
pre_pickups = []
for o in objs:
    if not o:
        continue
    try:
        cn = cname(o)
        nm = oname(o)
        tag = opath(o, 2)
        if tag.startswith('suburbs-3'):
            if cn == 'AWPostalDude':
                pawn_addr = o
            elif cn == 'GameSinglePlayer':
                gameinfo_addr = o
            elif cn == 'AWDudePlayer':
                controller_addr = o
            if 'Pickup' in cn:
                pre_pickups.append(o)
    except Exception:
        pass

inv_addrs = []
inv_names = {}
inv_cur = r32(pawn_addr + 152) if pawn_addr else 0
guard = 0
while inv_cur and inv_cur not in inv_addrs and guard < 300:
    inv_addrs.append(inv_cur)
    try:
        inv_names[inv_cur] = '%s.%s [%s]' % (opath(inv_cur, 2), oname(inv_cur), cname(inv_cur))
    except Exception:
        inv_names[inv_cur] = '0x%08x' % inv_cur
    guard += 1
    try:
        inv_cur = r32(inv_cur + 152)
    except Exception:
        inv_cur = 0

tracked_objects = set([x for x in (pawn_addr, gameinfo_addr, controller_addr) if x])
tracked_objects.update(inv_addrs)
pre_pickup_set = set(pre_pickups)

always_funcs = set('''TakeDamage Died Killed DiscardInventory DiscardPowerupStart DiscardPowerupVerify
TossWeapon TossThisInventory DropFrom DestroyAllInventory Destroyed PlayDying PlayDyingAnim
ForceDeathUpdate ForceEndFire HasAmmo ReduceAmount UsedUp DetachFromPawn DeleteInventory
InitDroppedPickupFor TakeAmountFromInv PreventDeath ScoreKill NotifyKilled DropArmorDead
CheckHurtRadius Explode ExplodeHead GrenadeSuicide Suicide Aneurism Spawn SpawnCopy
NotifyTakeHit AcceptHit ModifyDamageByBodyLocation GameOver GameOverRestart ShowDeath
StartDeath UpdateDeath AllowRagdoll UnhookRagdoll GiveBackRagdoll SetDefaultDisplayProperties
StopAnimating PrepForGrabbing TransferStateBack TransferOwnershipBack Sound_Play'''.split())

state_fields = ['Health','Amount','AmmoAmount','MaxAmmo','PickupAmmoCount','bCanThrow',
                'bThrowIndividually','bDeleteMe','bTossedOut','PickupClass','AmountToAdd',
                'InventoryType','bPersistent','DropperController','bPlayer','Weapon',
                'SelectedItem','Inventory']

def state_brief(obj):
    if obj in tracked_objects or obj == pawn_addr:
        bits = []
        for nm in state_fields:
            v = get_prop(obj, nm)
            if v is not None:
                if isinstance(v, bool):
                    bits.append('%s=%s' % (nm, 'True' if v else 'False'))
                elif isinstance(v, float):
                    bits.append('%s=%.3g' % (nm, v))
                elif nm in ('InventoryType', 'PickupClass', 'DropperController'):
                    bits.append('%s=0x%x' % (nm, v) if v else '%s=None' % nm)
                elif nm == 'Weapon':
                    bits.append('%s=0x%x' % (nm, v) if v else '%s=None' % nm)
                elif nm == 'SelectedItem':
                    bits.append('%s=0x%x' % (nm, v) if v else '%s=None' % nm)
                elif nm == 'Inventory':
                    bits.append('%s=0x%x' % (nm, v) if v else '%s=None' % nm)
                else:
                    bits.append('%s=%s' % (nm, v))
        if bits:
            return '{' + ', '.join(bits) + '}'
    return ''

T0 = time.monotonic()
seq = 0
def next_seq():
    global seq
    seq += 1
    return seq

def stamp():
    return time.monotonic() - T0

trace_active = False
trace_start_wall = 0.0
trace_reason = ''
hits_active = 0
seen_died = False
seen_died_wall = 0.0
seen_playd = False
seen_playd_wall = 0.0
seen_discard = False
finished = False
all_bps = []

def start_trace(reason):
    global trace_active, trace_start_wall, trace_reason
    if trace_active or finished:
        return
    trace_active = True
    trace_start_wall = time.monotonic()
    trace_reason = reason
    emit('[%8.3f] #%04d TRACE_ON  reason=%s (PI tracer enabled + %d tracked objects)' % (stamp(), next_seq(), reason, len(tracked_objects)))
    try:
        pi_bp.enabled = True
    except Exception as e:
        emit('TRACE_ON enable err: %s' % e)

def finish_trace(reason):
    global finished
    if finished:
        return
    finished = True
    try:
        for b in all_bps:
            b.enabled = False
    except Exception:
        pass
    emit('[%8.3f] #%04d TRACE_OFF reason=%s hits_active=%d seq=%d seen_died=%s seen_discard=%s seen_playd=%s' % (
        stamp(), next_seq(), reason, hits_active, seq, seen_died, seen_discard, seen_playd))
    def _go():
        try:
            gdb.execute('detach')
        except Exception as e:
            emit('DETACH_ERR %s' % e)
        try:
            gdb.execute('quit')
        except Exception as e:
            emit('QUIT_ERR %s' % e)
    try:
        gdb.post_event(_go)
    except Exception as e:
        emit('POST_EVENT_ERR %s' % e)

def maybe_finish():
    if not trace_active or finished:
        return
    now = time.monotonic()
    if seen_playd and (now - seen_playd_wall) > 1.2:
        finish_trace('post_playd_1.2s')
    elif seen_died and (now - seen_died_wall) > 5.0:
        finish_trace('post_died_5s')
    elif (now - trace_start_wall) > 10.0:
        finish_trace('trace_10s')
    elif hits_active > 15000:
        finish_trace('hit_limit_15000')

def log_native(kind, actor, extra):
    emit('[%8.3f] #%04d %-10s actor=%s %s' % (stamp(), next_seq(), kind, full(actor), extra))

class PI_BP(gdb.Breakpoint):
    def __init__(self):
        super().__init__('*0x0813d0f0', internal=True)
        self.enabled = False
    def stop(self):
        global hits_active, seen_died, seen_died_wall, seen_playd, seen_playd_wall, seen_discard
        try:
            if trace_active and not finished:
                hits_active += 1
                sp = int(gdb.parse_and_eval('$esp')) & 0xffffffff
                frame = r32(sp + 8)
                uf = r32(frame + 4)
                obj = r32(frame + 8)
                fn = oname(uf)
                relevant = (fn in always_funcs) or (obj in tracked_objects)
                if relevant:
                    fowner = opath(r32(uf + 0x18), 2)
                    p = param_dict(uf, frame)
                    st = state_brief(obj)
                    emit('[%8.3f] #%04d PI %-7s %s.%s obj=%s %s%s' % (
                        stamp(), next_seq(), 'HIT', fowner, fn, full(obj), p,
                        (' state=' + st) if st else ''))
                    if obj and obj not in tracked_objects:
                        try:
                            cp = cpath(r32(obj + 0x24))
                            tag = opath(obj, 2)
                            if tag.startswith('suburbs-3') and (fn in ('CheckHurtRadius', 'InitDroppedPickupFor', 'DropFrom', 'TakeDamage', 'Died', 'Destroyed', 'PlayDying', 'ForceDeathUpdate', 'DiscardInventory')):
                                tracked_objects.add(obj)
                        except Exception:
                            pass
                    if fn == 'Died' and obj == pawn_addr and not seen_died:
                        seen_died = True
                        seen_died_wall = time.monotonic()
                    if fn == 'PlayDying' and obj == pawn_addr and not seen_playd:
                        seen_playd = True
                        seen_playd_wall = time.monotonic()
                    if fn == 'DiscardInventory':
                        seen_discard = True
            maybe_finish()
        except Exception as e:
            emit('[%8.3f] PI_ERR %s' % (stamp(), e))
        return False

class NAT_BP(gdb.Breakpoint):
    def __init__(self, addr, kind):
        super().__init__('*0x%08x' % addr, internal=True)
        self.kind = kind
    def stop(self):
        try:
            sp = int(gdb.parse_and_eval('$esp')) & 0xffffffff
            if self.kind == 'exec_spawn' or self.kind == 'exec_destroy' or self.kind == 'hurt_ex' or self.kind == 'hurt':
                this = r32(sp + 4)
                frame = r32(sp + 8)
                uf = r32(frame + 4) if frame else 0
                fn = oname(uf) if uf else '?'
                p = param_dict(uf, frame) if uf else '{}'
                log_native(self.kind, this, 'uf=%s %s' % (fn, p))
                if self.kind == 'exec_spawn':
                    cls = find_param_ptr(uf, frame, 'SpawnClass') if uf else 0
                    if cls and oname(cls) == 'GrenadeHeadExplosion':
                        start_trace('execSpawn:GrenadeHeadExplosion')
                elif self.kind in ('hurt_ex', 'hurt'):
                    start_trace(self.kind)
            elif self.kind == 'spawn_actor':
                this = r32(sp + 4)
                cls = r32(sp + 8)
                tag = r32(sp + 12)
                locx = rf32(sp + 16); locy = rf32(sp + 20); locz = rf32(sp + 24)
                own = r32(sp + 40)
                inst = r32(sp + 56)
                log_native(self.kind, this, 'class=%s tag=%s loc=(%.2f,%.2f,%.2f) owner=%s instigator=%s' % (
                    full(cls), fname(tag), locx, locy, locz, full(own), full(inst)))
                if cls and oname(cls) == 'GrenadeHeadExplosion':
                    start_trace('SpawnActor:GrenadeHeadExplosion')
            elif self.kind == 'destroy':
                this = r32(sp + 4)
                log_native(self.kind, this, '')
            else:
                log_native(self.kind, 0, '')
            maybe_finish()
        except Exception as e:
            emit('[%8.3f] NAT_ERR kind=%s %s' % (stamp(), self.kind, e))
        return False

emit('=== TRACE_SESSION_START pid=%d t0=%.3f ===' % (INF.pid, time.time()))
emit('BASELINE pawn=%s gameinfo=%s controller=%s inventory_count=%d pre_pickups=%d' % (
    full(pawn_addr), full(gameinfo_addr), full(controller_addr), len(inv_addrs), len(pre_pickups)))
for i, a in enumerate(inv_addrs):
    emit('  BASE_INV#%02d 0x%08x %s' % (i, a, inv_names.get(a, '?')))

pi_bp = PI_BP()
bps = [
    pi_bp,
    NAT_BP(0x08281090, 'exec_spawn'),
    NAT_BP(0x081f20a0, 'spawn_actor'),
    NAT_BP(0x0827a0e0, 'exec_destroy'),
    NAT_BP(0x0818c2b0, 'destroy'),
    NAT_BP(0x08282410, 'hurt_ex'),
    NAT_BP(0x0827dff0, 'hurt'),
]
all_bps.extend(bps)
emit('[%8.3f] #%04d ARMED breakpoints=%d pi_enabled=%s' % (stamp(), next_seq(), len(bps), pi_bp.enabled))
try:
    gdb.execute('continue')
except (gdb.error, KeyboardInterrupt) as e:
    emit('[%8.3f] CONTINUE_ENDED %r' % (stamp(), e))
except Exception as e:
    emit('[%8.3f] CONTINUE_OTHER_ERR %r' % (stamp(), e))
try:
    emit('[%8.3f] SCRIPT_END seq=%d finished=%s' % (stamp(), seq, finished))
except Exception:
    pass
try:
    gdb.execute('detach')
except Exception:
    pass
end
quit
