"""UE2 (version 118/2) package byte codec, generalized across all 50 shipped .u files.

Container layout (verified bit-exact on 50/50 packages):
  - 64-byte header (magic/version/licensee/flags/counts+offsets/GUID/generations)
  - names: NameCount * (u8 length_incl_NUL + bytes + NUL + u32 flags)
  - serial region (opaque preserved verbatim, including any non-table data)
  - imports: ImportCount * (compact ClassPackageIdx + compact ClassNameIdx
                            + i32 OuterFPackageIndex + compact ObjectNameIdx)
  - exports: ExportCount * (compact ClassIdx + compact SuperIdx + i32 OuterIdx
                            + compact ObjectNameIdx + u32 ObjectFlags
                            + compact SerialSize + compact SerialOffset)
  - trailing bytes (verified zero on all 50 packages)

No bytecode encoder/decoder. Read-only against game/.
"""
import struct, sys

MAGIC=0x9E2A83C1

def read_compact(b,p):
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
        self.guid=b''; self.trailer=b''; self.generations=()

def read_header(d):
    vals=struct.unpack_from('<IHHIIIIIII',d,0)
    h=Header(**dict(zip(Header.FIELDS,vals)))
    assert h.magic==MAGIC, hex(h.magic)
    h.guid=d[36:52]; h.trailer=d[52:64]
    h.generations=(struct.unpack_from('<III',d,52),)
    return h

def write_header(h, name_off, import_off, export_off):
    assert h.magic==MAGIC
    return struct.pack('<IHHIIIIIII',
        h.magic,h.version,h.licensee,h.flags,h.name_count,name_off,
        h.export_count,export_off,h.import_count,import_off) + h.guid + h.trailer

def read_names(d,h):
    """FNameEntry: compact length (incl NUL) + chars + NUL + u32 flags; >=64-char names use 2-byte compact length."""
    p=h.name_offset; out=[]
    for _ in range(h.name_count):
        n,p=read_compact(d,p)
        assert n>=1 and not (n&0x80000000), (n,p)
        s=d[p:p+n-1].decode('latin1'); p+=n
        fl=struct.unpack_from('<I',d,p)[0]; p+=4
        out.append((s,fl))
    return out,p

def write_names(names):
    buf=bytearray()
    for s,fl in names:
        b=s.encode('latin1')+b'\x00'
        buf+=write_compact(len(b))+b+struct.pack('<I',fl)
    return bytes(buf)

def read_imports(d,h):
    p=h.import_offset; out=[]
    for i in range(h.import_count):
        cp,p=read_compact(d,p); cn,p=read_compact(d,p)
        outer=int.from_bytes(d[p:p+4],'little',signed=True); p+=4
        on,p=read_compact(d,p)
        out.append(dict(idx=i,class_package=cp,class_name=cn,outer=outer,object_name=on))
    return out,p

def write_imports(imps):
    buf=bytearray()
    for im in imps:
        buf+=write_compact(im['class_package'])+write_compact(im['class_name'])
        buf+=int(im['outer']).to_bytes(4,'little',signed=True)
        buf+=write_compact(im['object_name'])
    return bytes(buf)

def read_exports(d,h):
    p=h.export_offset; out=[]
    for i in range(h.export_count):
        start=p
        class_idx,p=read_compact(d,p); super_idx,p=read_compact(d,p)
        outer=int.from_bytes(d[p:p+4],'little',signed=True); p+=4
        name,p=read_compact(d,p)
        flags=int.from_bytes(d[p:p+4],'little'); p+=4
        serial_size,p=read_compact(d,p)
        serial_offset,p=read_compact(d,p)
        out.append(dict(idx=i,table_offset=start,table_size=p-start,
                        class_index=class_idx,super_index=super_idx,outer_index=outer,
                        object_name=name,object_flags=flags,
                        serial_size=serial_size,serial_offset=serial_offset))
    return out,p

def write_exports(exps):
    buf=bytearray()
    for e in exps:
        buf+=write_compact(e['class_index'])+write_compact(e['super_index'])
        buf+=int(e['outer_index']).to_bytes(4,'little',signed=True)
        buf+=write_compact(e['object_name'])+struct.pack('<I',e['object_flags'])
        buf+=write_compact(e['serial_size'])+write_compact(e['serial_offset'])
    return bytes(buf)

def read_package(path_or_bytes):
    d=open(path_or_bytes,'rb').read() if isinstance(path_or_bytes,str) else path_or_bytes
    h=read_header(d); names,nend=read_names(d,h)
    imps,iend=read_imports(d,h); exps,eend=read_exports(d,h)
    return dict(header=h,names=names,imports=imps,exports=exps,
                names_end=nend,imports_end=iend,exports_end=eend,raw=d)

def reconstruct(d):
    """Re-encode header + names + imports + exports; preserve serial & trailing verbatim."""
    h=read_header(d); names,nend=read_names(d,h)
    imps,iend=read_imports(d,h); exps,eend=read_exports(d,h)
    out=(write_header(h,64,h.import_offset,h.export_offset)+write_names(names)
         + d[nend:h.import_offset]+write_imports(imps)+write_exports(exps)+d[eend:])
    return dict(ok=(out==d),reconstructed=out,header=h,names=names,imports=imps,exports=exps,
                names_end=nend,imports_end=iend,exports_end=eend,
                diff_bytes=sum(1 for a,b in zip(out,d) if a!=b),
                first_diff=next((i for i,(a,b) in enumerate(zip(out,d)) if a!=b),None))

def verify_roundtrip(path,verbose=True):
    d=open(path,'rb').read(); r=reconstruct(d)
    if verbose:
        h=r['header']
        print(f'FILE {path}: bytes={len(d)} header={h.version}/{h.licensee} names={len(r["names"])} imports={len(r["imports"])} exports={len(r["exports"])}')
        print(f'  names_end={r["names_end"]} import_offset={h.import_offset} imports_end={r["imports_end"]} export_offset={h.export_offset} exports_end={r["exports_end"]}')
        print(f'  BIT-EXACT_ROUNDTRIP: {r["ok"]} (diff bytes={r["diff_bytes"]})')
    return r

if __name__=='__main__':
    r=verify_roundtrip(sys.argv[1])
    sys.exit(0 if r['ok'] else 1)
