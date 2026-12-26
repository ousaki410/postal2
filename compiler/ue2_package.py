"""UE2 (version 118/2) package byte codec subset, verified against shipped AWGame.u.

Scope: header, names, imports, exports, serial-region slicing.
No bytecode encoder/decoder (black-box). Read-only against game/.
"""
import struct, io, csv

MAGIC=0x9E2A83C1

def read_compact(b,p):
    """UE1/UE2 FCompactIndex (signed 6+7*N bit). Returns (value, next_pos)."""
    b0=b[p]; p+=1
    v=b0&0x3f; sh=6
    if b0&0x40:
        while True:
            bx=b[p]; p+=1
            v|=(bx&0x7f)<<sh; sh+=7
            if not (bx&0x80): break
    if b0&0x80: v=-v
    return v,p

def write_compact(v):
    neg=v<0; v=abs(v)
    b0=v&0x3f
    if neg: b0|=0x80
    v>>=6
    if v: b0|=0x40
    out=[b0]
    while v:
        c=v&0x7f; v>>=7
        out.append(c|(0x80 if v else 0))
    return bytes(out)

class Header:
    FIELDS=('magic','version','licensee','flags','name_count','name_offset',
            'export_count','export_offset','import_count','import_offset')
    def __init__(self,**kw):
        for k in self.FIELDS: setattr(self,k,kw[k])
        self.guid=b''; self.generations=()

def read_header(d):
    vals=struct.unpack_from('<IHHIIIIIII',d,0)
    h=Header(**dict(zip(Header.FIELDS,vals)))
    assert h.magic==MAGIC, hex(h.magic)
    h.guid=d[36:52]
    h.trailer=d[52:64]
    h.generations=(struct.unpack_from('<III',d,52),)
    return h

def write_header(h, name_off, import_off, export_off):
    assert h.magic==MAGIC
    return struct.pack('<IHHIIIIIII',
        h.magic,h.version,h.licensee,h.flags,h.name_count,name_off,
        h.export_count,export_off,h.import_count,import_off) + h.guid + h.trailer

def read_names(d,h):
    """Returns list of (name_str, flags_u32) for each FNameEntry."""
    p=h.name_offset; out=[]
    for _ in range(h.name_count):
        n=d[p]; p+=1
        s=d[p:p+n-1].decode('latin1'); p+=n
        fl=struct.unpack_from('<I',d,p)[0]; p+=4
        out.append((s,fl))
    return out,p

def write_names(names):
    buf=bytearray()
    for s,fl in names:
        b=s.encode('latin1')+b'\x00'
        buf+=bytes([len(b)])+b+struct.pack('<I',fl)
    return bytes(buf)

def read_imports(d,h):
    """UE2 import entry verified on AWGame.u: 1B ClassPackage nameidx, 1B ClassName nameidx, 4B signed outer FPackageIndex, 1B ObjectName nameidx (7B total)."""
    p=h.import_offset; out=[]
    for _ in range(h.import_count):
        cp=d[p]; cn=d[p+1]
        outer=struct.unpack_from('<i',d,p+2)[0]
        on=d[p+6]; p+=7
        out.append(dict(class_package=cp,class_name=cn,outer=outer,object_name=on))
    return out,p

def write_imports(imps):
    buf=bytearray()
    for im in imps:
        buf+=bytes([im['class_package'],im['class_name']])+struct.pack('<i',im['outer'])+bytes([im['object_name']])
    return bytes(buf)

def read_exports(d,h):
    """UE2 export entry verified on AWGame.u (15B):
    6 compact signed ints (class, super, outer, template?, ?, ?) + 1 compact ObjectName nameidx
    + u32 ObjectFlags + u8 SerialSize + u8 reserved(1) + compact SerialOffset.
    TableOffset and TableSize are implicit from per-entry cumulative offsets.
    """
    p=h.export_offset; out=[]
    for i in range(h.export_count):
        start=p; vals=[]
        for _ in range(7):
            v,p=read_compact(d,p); vals.append(v)
        flags=struct.unpack_from('<I',d,p)[0]; p+=4
        serial_size,p=read_compact(d,p)
        serial_offset,p=read_compact(d,p)
        out.append(dict(idx=i,table_offset=start,table_size=p-start,
                        class_index=vals[0],super_index=vals[1],outer_index=vals[2],
                        reserved_indexes=vals[3:6],object_name=vals[6],object_flags=flags,
                        serial_size=serial_size,serial_offset=serial_offset))
    return out,p

def write_exports(exps):
    buf=bytearray()
    for e in exps:
        v=e['reserved_indexes']
        assert len(v)==3
        buf+=write_compact(e['class_index'])+write_compact(e['super_index'])+write_compact(e['outer_index'])
        for x in v: buf+=write_compact(x)
        buf+=write_compact(e['object_name'])+struct.pack('<I',e['object_flags'])
        buf+=write_compact(e['serial_size'])+write_compact(e['serial_offset'])
    return bytes(buf)

def read_package(path_or_bytes):
    d=open(path_or_bytes,'rb').read() if isinstance(path_or_bytes,str) else path_or_bytes
    h=read_header(d); names,nend=read_names(d,h)
    imps,iend=read_imports(d,h); exps,eend=read_exports(d,h)
    return dict(header=h,names=names,imports=imps,exports=exps,
                names_end=nend,imports_end=iend,exports_end=eend,raw=d)

def verify_roundtrip(path, verbose=True):
    d=open(path,'rb').read(); h=read_header(d); names,nend=read_names(d,h); imps,iend=read_imports(d,h); exps,eend=read_exports(d,h)
    reconstructed = (write_header(h,64,h.import_offset,h.export_offset)+write_names(names)
                     + d[nend:h.import_offset]+write_imports(imps)+write_exports(exps)+d[eend:])
    ok = reconstructed==d
    if verbose:
        print(f'FILE {path}: bytes={len(d)} header={h.version}/{h.licensee} names={len(names)} imports={len(imps)} exports={len(exps)}')
        print(f'  headers+n names_end={nend} (serial/gap bytes before import_offset={h.import_offset}: {h.import_offset-nend})')
        print(f'  imports_end={iend} == export_offset={h.export_offset}: {iend==h.export_offset}')
        print(f'  exports_end={eend} == len={len(d)}: {eend==len(d)}')
        print(f'  BIT-EXACT_ROUNDTRIP: {ok} (diff bytes={sum(1 for a,b in zip(reconstructed,d) if a!=b)})')
    return dict(ok=ok,header=h,names=names,imports=imps,exports=exps,
                names_end=nend,imports_end=iend,exports_end=eend,roundtrip_bytes=len(reconstructed))

if __name__=='__main__':
    import sys
    r=verify_roundtrip(sys.argv[1])
    sys.exit(0 if r['ok'] else 1)
