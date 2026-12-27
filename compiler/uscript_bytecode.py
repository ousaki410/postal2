"""UE2 118/2 UScript bytecode decoder (read-only).

Implements the serialized bytecode format of the shipped POSTAL 2 packages
(Package version 118, licensee version 2) based on byte-level evidence from
`ReopeningJune2016Scr.u` and the UELib UE2 token map.  The decoder is a Python
translation of the v118 branches of UELib's token deserializers; it consumes
only the bytes present in the package serial region.

Key v118 facts encoded here:
  * FCompactIndex (signed) for package indices, object references, FName refs.
  * UObject property tags (UE1 layout) precede UField/UStruct fields.
  * UFunction/UStruct serial header:
        property tags ... "None"
        Super compact, NextField compact, ScriptText compact, Children compact
        FriendlyName name-index compact, Line i32, TextPos i32, ByteScriptSize i32
    then serialized bytecode, then:
        NativeToken u16, OperPrecedence u8, FunctionFlags u32 [RepOffset u16 if Net]
  * ByteScriptSize is the *memory* token size (4 bytes per name ref, 4 bytes per
    object ref for v118), not the number of serialized bytes.  Decoding stops
    when the accumulated memory position reaches/exceeds ByteScriptSize.

CLI:
  python3 compiler/uscript_bytecode.py <package.u> [function-name]
  python3 compiler/uscript_bytecode.py --dump-reopening
"""
from __future__ import annotations

import json
import struct
import sys
from collections import Counter, defaultdict

import ue2_package as ue2

# Token names for the UE2 (version 118) BuildTokenMap in UELib.
TOKEN_NAMES = {
    0x00: "LocalVariable", 0x01: "InstanceVariable", 0x02: "DefaultVariable",
    0x03: "Bad", 0x04: "Return", 0x05: "Switch", 0x06: "Jump",
    0x07: "JumpIfNot", 0x08: "Stop", 0x09: "Assert", 0x0A: "Case",
    0x0B: "Nothing", 0x0C: "LabelTable", 0x0D: "GotoLabel",
    0x0E: "EatString", 0x0F: "Let", 0x10: "DynamicArrayElement",
    0x11: "New", 0x12: "ClassContext", 0x13: "MetaClassCast",
    0x14: "LetBool", 0x15: "LineNumber", 0x16: "EndFunctionParms",
    0x17: "Self", 0x18: "Skip", 0x19: "Context", 0x1A: "ArrayElement",
    0x1B: "VirtualFunction", 0x1C: "FinalFunction", 0x1D: "IntConst",
    0x1E: "FloatConst", 0x1F: "StringConst", 0x20: "ObjectConst",
    0x21: "NameConst", 0x22: "RotationConst", 0x23: "VectorConst",
    0x24: "ByteConst", 0x25: "IntZero", 0x26: "IntOne", 0x27: "True",
    0x28: "False", 0x29: "NativeParameter", 0x2A: "NoObject",
    0x2B: "Bad", 0x2C: "IntConstByte", 0x2D: "BoolVariable",
    0x2E: "DynamicCast", 0x2F: "Iterator", 0x30: "IteratorPop",
    0x31: "IteratorNext", 0x32: "StructCmpEq", 0x33: "StructCmpNe",
    0x34: "UnicodeStringConst", 0x35: "RangeConst/Bad", 0x36: "StructMember",
    0x37: "DynamicArrayLength", 0x38: "GlobalFunction",
    0x39: "PrimitiveCast", 0x3A: "ReturnNothing", 0x3B: "DelegateCmpEq",
    0x3C: "DelegateCmpNe", 0x3D: "DelegateFunctionCmpEq",
    0x3E: "DelegateFunctionCmpNe", 0x3F: "EmptyDelegate",
    0x40: "DynamicArrayInsert", 0x41: "DynamicArrayRemove",
    0x42: "DebugInfo", 0x43: "DelegateFunction", 0x44: "DelegateProperty",
    0x45: "LetDelegate", 0x46: "Bad", 0x47: "EndOfScript",
    0x48: "Conditional",
}
for _op in range(0x49, 0x60):
    TOKEN_NAMES.setdefault(_op, "Bad")

# For operand descriptions / opcode map CSV.
TOKEN_OPERANDS = {
    0x00: "compact object ref (field); mem+4",
    0x01: "compact object ref (field); mem+4",
    0x02: "compact object ref (field); mem+4",
    0x03: "none (BadToken)",
    0x04: "nested expression; mem+=nested",
    0x05: "u8 PropertyType; nested expression",
    0x06: "u16 CodeOffset; mem+2",
    0x07: "u16 CodeOffset; nested condition expression",
    0x08: "none",
    0x09: "u16 Line; nested condition expression (v118: no IsDebug byte)",
    0x0A: "u16 CodeOffset; nested condition unless offset==0xFFFF",
    0x0B: "none",
    0x0C: "loop { compact FName; i32 LabelPos } until FName=='None'",
    0x0D: "nested label expression",
    0x0E: "nested expression",
    0x0F: "nested LHS expr; nested RHS expr",
    0x10: "nested key expr; nested array expr",
    0x11: "4 nested exprs (Outer, Name, Flags, Class); no template in v118",
    0x12: "nested expr; u16 Skip; u8 PropertyType; nested expr",
    0x13: "compact object ref (class); nested expr",
    0x14: "nested LHS expr; nested RHS expr",
    0x15: "u16 Line; nested expression",
    0x16: "none",
    0x17: "none",
    0x18: "u16 Size; nested expression",
    0x19: "nested expr; u16 Skip; u8 PropertyType; nested expr",
    0x1A: "nested key expr; nested array expr",
    0x1B: "compact FName; expression parms until EndFunctionParms; debug lookahead",
    0x1C: "compact object ref (UFunction); parms until EndFunctionParms; debug lookahead",
    0x1D: "i32 value; mem+4",
    0x1E: "f32 value; mem+4",
    0x1F: "ANSI NUL-terminated string; mem+=(strlen+1)",
    0x20: "compact object ref",
    0x21: "compact FName ref",
    0x22: "12 bytes rotator (3x i32/f32 raw); mem+12",
    0x23: "12 bytes vector (3x f32); mem+12",
    0x24: "u8 value; mem+1",
    0x25: "none",
    0x26: "none",
    0x27: "none",
    0x28: "none",
    0x29: "compact object ref (field); mem+4",
    0x2A: "none",
    0x2B: "none (BadToken in v118)",
    0x2C: "u8 value; mem+1",
    0x2D: "nested bool expression",
    0x2E: "compact object ref (class); nested expr",
    0x2F: "nested expr; u16 CodeOffset",
    0x30: "none",
    0x31: "none",
    0x32: "compact object ref; nested expr; nested expr",
    0x33: "compact object ref; nested expr; nested expr",
    0x34: "UTF-16LE NUL-terminated string; mem+=(chars*2+2)",
    0x35: "RangeConst (8 bytes) only if Build==UE2; otherwise BadToken (0 bytes)",
    0x36: "compact object ref (field); nested expr (v118: no Struct/IsCopy/IsMod)",
    0x37: "nested array expr",
    0x38: "compact FName; parms until EndFunctionParms; debug lookahead",
    0x39: "u8 CastOpCode; nested expr",
    0x3A: "none in v118 (<201: no ReturnValueProperty ref)",
    0x3B: "nested expr x3 (Left, Right, End)",
    0x3C: "nested expr x3 (Left, Right, End)",
    0x3D: "nested expr x3 (Left, Right, End)",
    0x3E: "nested expr x3 (Left, Right, End)",
    0x3F: "none",
    0x40: "nested array expr; nested param1; nested param2; debug lookahead",
    0x41: "nested array expr; nested param1; nested param2; debug lookahead",
    0x42: "i32 Version; i32 Line; i32 TextPos; u8 DebugOpCode; mem+13",
    0x43: "compact object ref (delegate UProperty); compact FName; parms; debug lookahead",
    0x44: "compact FName (v118 <611: no field object)",
    0x45: "nested LHS expr; nested RHS expr",
    0x46: "none (BadToken)",
    0x47: "none",
    0x48: "nested cond; u16; nested true expr; u16; nested false expr",
    0x60: "ExtendedNative: u8 extension byte then NativeFunction parms+debug lookahead",
    0x70: "NativeFunction direct index: parms until EndFunctionParms; debug lookahead",
}

MEM_NAME_REF = 4      # v118 <343: FName is one compact index in memory
MEM_OBJECT_REF = 4    # v118 <587: object ref is 4 bytes in memory
MEM_PROPERTY_TYPE = 1 # v118: PropertyType is u8 in Context/ClassContext/Switch


class DecodeError(Exception):
    pass


class PackageView:
    def __init__(self, path):
        self.path = path
        self.r = ue2.read_package(path)
        self.d = self.r["raw"]
        self.names = [s for s, _ in self.r["names"]]
        self.imports = self.r["imports"]
        self.exports = self.r["exports"]
        self.header = self.r["header"]

    def name_of(self, idx):
        if idx < 0 or idx >= len(self.names):
            return f"<bad-name-index:{idx}>"
        return self.names[idx]

    def ref_raw(self, idx):
        if idx > 0:
            if idx > len(self.exports):
                return {"kind": "export", "index": idx, "name": f"<bad-export:{idx}>"}
            e = self.exports[idx - 1]
            return {
                "kind": "export", "index": idx, "table_index": idx - 1,
                "name": self.name_of(e["object_name"]),
                "class_index": e["class_index"], "outer_index": e["outer_index"],
            }
        if idx < 0:
            j = -idx - 1
            if j >= len(self.imports):
                return {"kind": "import", "index": idx, "name": f"<bad-import:{idx}>"}
            im = self.imports[j]
            return {
                "kind": "import", "index": idx, "table_index": j,
                "name": self.name_of(im["object_name"]),
                "class_index": im["class_name"], "class_package": im["class_package"],
                "outer_index": im["outer"],
            }
        return {"kind": "none", "index": 0, "name": "None"}

    def ref_name(self, idx):
        return self.ref_raw(idx)["name"]

    def ref_class_name(self, idx):
        """For a class-reference index (export.class_index), return class name.

        In UE2 both positive (export of class object) and negative (import of
        class object, e.g. Core.Function) references resolve to an object whose
        ObjectName is the class name.  Do NOT use an import's ClassName field:
        for import 9 (Core.ObjectProperty) that field is 'Class', not
        'ObjectProperty'.
        """
        return self.ref_name(idx)

    def ref_target_class_name(self, idx):
        """Resolve the actual runtime class of the referenced object."""
        info = self.ref_raw(idx)
        if info["kind"] == "none":
            return "None"
        if info["kind"] == "import":
            im = self.imports[info["table_index"]]
            ci = im["class_name"]
            if 0 <= ci < len(self.names):
                return self.names[ci]
            return f"<bad-class-name:{ci}>"
        return self.ref_name(info.get("class_index", 0))

    def export_class_name(self, e):
        return self.ref_class_name(e["class_index"])

    def function_exports(self):
        out = []
        for i, e in enumerate(self.exports):
            if self.export_class_name(e) == "Function":
                out.append((i, e))
        return out


class Reader:
    def __init__(self, data, start=0, end=None):
        self.data = data
        self.p = start
        self.end = len(data) if end is None else end

    def need(self, n):
        if self.p + n > self.end:
            raise DecodeError(f"out of bounds at raw {self.p} (need {n}, end {self.end})")

    def byte(self):
        self.need(1)
        v = self.data[self.p]
        self.p += 1
        return v

    def u16(self):
        self.need(2)
        v = struct.unpack_from("<H", self.data, self.p)[0]
        self.p += 2
        return v

    def i16(self):
        self.need(2)
        v = struct.unpack_from("<h", self.data, self.p)[0]
        self.p += 2
        return v

    def i32(self):
        self.need(4)
        v = struct.unpack_from("<i", self.data, self.p)[0]
        self.p += 4
        return v

    def u32(self):
        self.need(4)
        v = struct.unpack_from("<I", self.data, self.p)[0]
        self.p += 4
        return v

    def f32(self):
        self.need(4)
        v = struct.unpack_from("<f", self.data, self.p)[0]
        self.p += 4
        return v

    def compact(self):
        try:
            v, np = ue2.read_compact(self.data, self.p)
        except Exception as exc:
            raise DecodeError(f"compact read failed at raw {self.p}: {exc}") from exc
        if np > self.end:
            raise DecodeError(f"compact read crossed end at raw {self.p}")
        self.p = np
        return v

    def ansi_nul(self):
        start = self.p
        z = self.data.find(b"\x00", self.p, self.end)
        if z < 0:
            raise DecodeError(f"unterminated ANSI string at raw {start}")
        raw = self.data[self.p:z]
        self.p = z + 1
        return raw.decode("latin1"), self.p - start

    def utf16_nul(self):
        start = self.p
        p = self.p
        while True:
            if p + 2 > self.end:
                raise DecodeError(f"unterminated UTF-16 string at raw {start}")
            w = self.data[p] | (self.data[p + 1] << 8)
            if w == 0:
                raw = self.data[start:p]
                self.p = p + 2
                return raw.decode("utf-16-le", errors="replace"), self.p - start
            p += 2

    def take(self, n):
        self.need(n)
        b = self.data[self.p:self.p + n]
        self.p += n
        return b


# UE1 property tag types (UELib PropertyType enum).
PROP_STRUCT = 10
PROP_BOOL = 3
PROP_ARRAY = 9

SIZE_PACK = {0x00: 1, 0x10: 2, 0x20: 4, 0x30: 12, 0x40: 16}


def read_property_tags(pkg: PackageView, rd: Reader):
    """Consume UE1 UObject property tags until 'None'. Returns tag list."""
    tags = []
    while True:
        tag_start = rd.p
        name_idx = rd.compact()
        name = pkg.name_of(name_idx)
        if name_idx < 0 or name_idx >= len(pkg.names):
            raise DecodeError(f"property tag bad name index {name_idx} at raw {tag_start}")
        if name == "None":
            return tags
        info = rd.byte()
        ptype = info & 0x0F
        struct_name = None
        if ptype == PROP_STRUCT:
            sn_idx = rd.compact()
            struct_name = pkg.name_of(sn_idx)
        pack = info & 0x70
        if pack in SIZE_PACK:
            size = SIZE_PACK[pack]
        elif pack == 0x50:
            size = rd.byte()
        elif pack == 0x60:
            size = rd.u16()
        elif pack == 0x70:
            size = rd.i32()
        else:
            raise DecodeError(f"unknown property size pack 0x{pack:02x} at raw {tag_start}")
        array_index = 0
        if ptype == PROP_BOOL:
            array_index = 1 if (info & 0x80) else 0
        elif info & 0x80:
            b = rd.byte()
            if (b & 0x80) == 0:
                array_index = b
            elif (b & 0xC0) == 0x80:
                c = rd.byte()
                array_index = ((b & 0x7F) << 8) + c
            else:
                c = rd.byte(); d = rd.byte(); e = rd.byte()
                array_index = ((b & 0x3F) << 24) + (c << 16) + (d << 8) + e
        value_pos = rd.p
        rd.take(size)
        tags.append({
            "name": name, "type": ptype, "struct": struct_name,
            "size": size, "array_index": array_index,
            "tag_offset": tag_start, "value_offset": value_pos,
        })


class BytecodeDecoder:
    """Decode serialized v118 bytecode until memory script position reaches ByteScriptSize."""

    def __init__(self, pkg: PackageView, buf: bytes, script_size: int,
                 range_const: bool = False, strict: bool = True):
        self.pkg = pkg
        self.rd = Reader(buf)
        self.buf = buf
        self.script_size = script_size
        self.range_const = range_const
        self.strict = strict
        self.mem = 0
        self.tokens = []
        self._next_id = 0
        self.root_ids = []

    # -- helpers ---------------------------------------------------------
    def _emit(self, kind, opcode, extra=None, parent=None):
        tid = self._next_id
        self._next_id += 1
        tok = {
            "id": tid, "kind": kind, "opcode": opcode, "name": None,
            "children": [], "parent": parent,
            "raw_offset": self._tok_raw_start, "raw_size": 0,
            "mem_offset": self._tok_mem_start, "mem_size": 0,
            "storage": b"",
        }
        if extra:
            tok.update(extra)
        self.tokens.append(tok)
        return tok

    def _finish(self, tok):
        tok["raw_size"] = self.rd.p - tok["raw_offset"]
        tok["mem_size"] = self.mem - tok["mem_offset"]
        tok["storage"] = self.buf[tok["raw_offset"]:self.rd.p]
        tok["storage_hex"] = tok["storage"].hex(" ")

    def _child(self, parent):
        t = self._decode_next(parent["id"])
        parent["children"].append(t["id"])
        return t

    def _parms(self, parent):
        while True:
            t = self._child(parent)
            if t["kind"] == "EndFunctionParms":
                return

    def _maybe_debug(self, parent):
        # UELib DeserializeDebugToken: script_pos + 1 + 4 >= ByteScriptSize => return
        if self.mem + 5 >= self.script_size:
            return
        p = self.rd.p
        if p >= self.rd.end:
            return
        op = self.buf[p]
        if op >= 0x60:
            return
        version = 0
        if op == 0x42 and p + 5 <= self.rd.end:
            version = struct.unpack_from("<i", self.buf, p + 1)[0]
        if version == 100:
            self._child(parent)

    # -- token decoding --------------------------------------------------
    def _decode_next(self, parent=None):
        self._tok_raw_start = self.rd.p
        self._tok_mem_start = self.mem
        op = self.rd.byte()
        self.mem += 1

        if 0x60 <= op < 0x70:
            ext = self.rd.byte()
            self.mem += 1
            native_index = ((op - 0x60) << 8) | ext
            tok = self._emit("NativeFunction", op, {
                "name": "NativeFunction", "native_index": native_index,
                "extended": True,
            }, parent)
            self._parms(tok)
            self._maybe_debug(tok)
            self._finish(tok)
            return tok
        if op >= 0x70:
            native_index = op
            tok = self._emit("NativeFunction", op, {
                "name": "NativeFunction", "native_index": native_index,
                "extended": False,
            }, parent)
            self._parms(tok)
            self._maybe_debug(tok)
            self._finish(tok)
            return tok

        kind = TOKEN_NAMES.get(op, f"Bad_{op:02x}")
        # RangeConst vs Bad depends on package Build in UELib; v118 UE2 default
        # decoder accepts 0x35 as RangeConst only when explicitly enabled.
        if op == 0x35 and not self.range_const:
            kind = "Bad"
        tok = self._emit(kind, op, {"name": kind}, parent)

        try:
            if op in (0x00, 0x01, 0x02, 0x29):
                idx = self.rd.compact()
                self.mem += MEM_OBJECT_REF
                tok["object_ref"] = idx
                tok["object_name"] = self.pkg.ref_name(idx)
                tok["object_class"] = self.pkg.ref_class_name(idx)
                tok["object_kind"] = self.pkg.ref_raw(idx)["kind"]
            elif op == 0x04:
                self._child(tok)
            elif op == 0x05:
                tok["property_type"] = self.rd.byte()
                self.mem += MEM_PROPERTY_TYPE
                self._child(tok)
            elif op == 0x06:
                tok["code_offset"] = self.rd.u16()
                self.mem += 2
            elif op == 0x07:
                tok["code_offset"] = self.rd.u16()
                self.mem += 2
                self._child(tok)
            elif op == 0x08:
                pass
            elif op == 0x09:
                tok["line"] = self.rd.u16()
                self.mem += 2
                self._child(tok)
            elif op == 0x0A:
                off = self.rd.u16()
                self.mem += 2
                tok["code_offset"] = off
                if off != 0xFFFF:
                    self._child(tok)
            elif op == 0x0B:
                pass
            elif op == 0x0C:
                labels = []
                while True:
                    ni = self.rd.compact()
                    self.mem += MEM_NAME_REF
                    pos = self.rd.i32()
                    self.mem += 4
                    nm = self.pkg.name_of(ni)
                    labels.append([ni, nm, pos])
                    if ni < 0 or ni >= len(self.pkg.names):
                        raise DecodeError(f"bad label name index {ni}")
                    if nm.lower() == "none":
                        break
                    if len(labels) > 100000:
                        raise DecodeError("LabelTable runaway")
                tok["labels"] = labels
            elif op == 0x0D:
                self._child(tok)
            elif op == 0x0E:
                self._child(tok)
            elif op == 0x0F:
                self._child(tok); self._child(tok)
            elif op == 0x10:
                self._child(tok); self._child(tok)
            elif op == 0x11:
                for _ in range(4):
                    self._child(tok)
            elif op in (0x12, 0x19):
                self._child(tok)
                tok["skip"] = self.rd.u16()
                self.mem += 2
                tok["property_type"] = self.rd.byte()
                self.mem += MEM_PROPERTY_TYPE
                self._child(tok)
            elif op in (0x13, 0x2E):
                idx = self.rd.compact()
                self.mem += MEM_OBJECT_REF
                tok["object_ref"] = idx
                tok["object_name"] = self.pkg.ref_name(idx)
                self._child(tok)
            elif op == 0x14:
                self._child(tok); self._child(tok)
            elif op == 0x15:
                tok["line"] = self.rd.u16()
                self.mem += 2
                self._child(tok)
            elif op == 0x16:
                pass
            elif op == 0x17:
                pass
            elif op == 0x18:
                tok["size"] = self.rd.u16()
                self.mem += 2
                self._child(tok)
            elif op == 0x1A:
                self._child(tok); self._child(tok)
            elif op == 0x1B:
                ni = self.rd.compact()
                self.mem += MEM_NAME_REF
                tok["function_name_index"] = ni
                tok["function_name"] = self.pkg.name_of(ni)
                self._parms(tok)
                self._maybe_debug(tok)
            elif op == 0x1C:
                idx = self.rd.compact()
                self.mem += MEM_OBJECT_REF
                tok["object_ref"] = idx
                tok["object_name"] = self.pkg.ref_name(idx)
                tok["object_class"] = self.pkg.ref_class_name(idx)
                tok["object_kind"] = self.pkg.ref_raw(idx)["kind"]
                self._parms(tok)
                self._maybe_debug(tok)
            elif op == 0x1D:
                tok["value"] = self.rd.i32()
                self.mem += 4
            elif op == 0x1E:
                tok["value"] = self.rd.f32()
                self.mem += 4
            elif op == 0x1F:
                s, consumed = self.rd.ansi_nul()
                self.mem += consumed
                tok["value"] = s
            elif op == 0x20:
                idx = self.rd.compact()
                self.mem += MEM_OBJECT_REF
                tok["object_ref"] = idx
                tok["object_name"] = self.pkg.ref_name(idx)
                tok["object_class"] = self.pkg.ref_class_name(idx)
                tok["object_kind"] = self.pkg.ref_raw(idx)["kind"]
            elif op == 0x21:
                ni = self.rd.compact()
                self.mem += MEM_NAME_REF
                tok["name_index"] = ni
                tok["name_value"] = self.pkg.name_of(ni)
            elif op in (0x22, 0x23):
                raw = self.rd.take(12)
                self.mem += 12
                tok["raw12"] = raw.hex(" ")
            elif op in (0x24, 0x2C):
                tok["value"] = self.rd.byte()
                self.mem += 1
            elif op in (0x25, 0x26, 0x27, 0x28, 0x2A, 0x30, 0x31, 0x3A, 0x3F, 0x47):
                pass
            elif op == 0x2D:
                self._child(tok)
            elif op == 0x2F:
                self._child(tok)
                tok["code_offset"] = self.rd.u16()
                self.mem += 2
            elif op in (0x32, 0x33):
                idx = self.rd.compact()
                self.mem += MEM_OBJECT_REF
                tok["object_ref"] = idx
                tok["object_name"] = self.pkg.ref_name(idx)
                self._child(tok); self._child(tok)
            elif op == 0x34:
                s, consumed = self.rd.utf16_nul()
                self.mem += consumed
                tok["value"] = s
            elif op == 0x35:
                if self.range_const:
                    raw = self.rd.take(8)
                    self.mem += 8
                    tok["raw8"] = raw.hex(" ")
                else:
                    tok["kind"] = "Bad"
                    tok["name"] = "Bad"
            elif op == 0x36:
                idx = self.rd.compact()
                self.mem += MEM_OBJECT_REF
                tok["object_ref"] = idx
                tok["object_name"] = self.pkg.ref_name(idx)
                self._child(tok)
            elif op == 0x37:
                self._child(tok)
            elif op == 0x38:
                ni = self.rd.compact()
                self.mem += MEM_NAME_REF
                tok["function_name_index"] = ni
                tok["function_name"] = self.pkg.name_of(ni)
                self._parms(tok)
                self._maybe_debug(tok)
            elif op == 0x39:
                tok["cast_opcode"] = self.rd.byte()
                self.mem += 1
                self._child(tok)
            elif op == 0x3B or op == 0x3C or op == 0x3D or op == 0x3E:
                self._child(tok); self._child(tok); self._child(tok)
            elif op in (0x40, 0x41):
                # UELib DynamicArrayInsert/Remove: Array, Param1, Param2;
                # no EFP or skip size in v118 (both were added at v>Huxley),
                # then DeserializeDebugToken lookahead.
                self._child(tok); self._child(tok)
                self._maybe_debug(tok)
            elif op == 0x42:
                tok["version"] = self.rd.i32(); self.mem += 4
                tok["line"] = self.rd.i32(); self.mem += 4
                tok["text_pos"] = self.rd.i32(); self.mem += 4
                tok["debug_opcode"] = self.rd.byte(); self.mem += 1
            elif op == 0x43:
                idx = self.rd.compact()
                self.mem += MEM_OBJECT_REF
                tok["object_ref"] = idx
                tok["object_name"] = self.pkg.ref_name(idx)
                ni = self.rd.compact()
                self.mem += MEM_NAME_REF
                tok["function_name_index"] = ni
                tok["function_name"] = self.pkg.name_of(ni)
                self._parms(tok)
                self._maybe_debug(tok)
            elif op == 0x44:
                ni = self.rd.compact()
                self.mem += MEM_NAME_REF
                tok["name_index"] = ni
                tok["name_value"] = self.pkg.name_of(ni)
            elif op == 0x45:
                self._child(tok); self._child(tok)
            elif op == 0x48:
                self._child(tok)
                tok["skip_true"] = self.rd.u16(); self.mem += 2
                self._child(tok)
                tok["skip_false"] = self.rd.u16(); self.mem += 2
                self._child(tok)
            else:
                # Bad/BadToken opcodes and unknown opcodes consume no operands.
                tok["bad"] = True
        except Exception:
            self._finish(tok)
            raise
        self._finish(tok)
        return tok

    def decode(self):
        self.root_ids = []
        while self.mem < self.script_size:
            before = self.mem
            t = self._decode_next(None)
            self.root_ids.append(t["id"])
            if self.mem <= before:
                raise DecodeError(f"no memory progress at mem {self.mem}")
            if len(self.tokens) > 2_000_000:
                raise DecodeError("token runaway")
        return self.tokens


def parse_function(pkg: PackageView, export_idx: int, range_const=False):
    e = pkg.exports[export_idx]
    d = pkg.d
    base = e["serial_offset"]
    end = base + e["serial_size"]
    if base < 0 or end > len(d):
        return {"ok": False, "error": f"export serial bounds bad ({base}+{e['serial_size']})",
                "export_idx": export_idx, "function": pkg.name_of(e["object_name"])}
    buf = d[base:end]
    rd = Reader(buf, 0, len(buf))
    fn_name = pkg.name_of(e["object_name"])
    res = {
        "ok": False, "export_idx": export_idx, "function": fn_name,
        "export_serial_offset": base, "export_serial_size": e["serial_size"],
        "class_name": pkg.export_class_name(e),
        "object_flags": e["object_flags"], "outer_index": e["outer_index"],
        "outer_name": pkg.ref_name(e["outer_index"]),
    }
    try:
        tags = read_property_tags(pkg, rd)
        res["property_tags"] = tags
        res["property_tags_size"] = rd.p
        super_idx = rd.compact()
        next_idx = rd.compact()
        script_text_idx = rd.compact()
        children_idx = rd.compact()
        friendly_name_idx = rd.compact()
        line = rd.i32()
        text_pos = rd.i32()
        byte_script_size = rd.i32()
        header_end = rd.p
        res.update({
            "super_index": super_idx, "next_field_index": next_idx,
            "script_text_index": script_text_idx, "children_index": children_idx,
            "friendly_name_index": friendly_name_idx,
            "friendly_name": pkg.name_of(friendly_name_idx),
            "line": line, "text_pos": text_pos,
            "byte_script_size": byte_script_size,
            "header_size": header_end,
            "script_offset_in_serial": header_end,
            "script_offset_abs": base + header_end,
        })
        if byte_script_size < 0:
            raise DecodeError(f"negative ByteScriptSize {byte_script_size}")
        script_buf = buf[header_end:]
        dec = BytecodeDecoder(pkg, script_buf, byte_script_size,
                              range_const=range_const)
        tokens = dec.decode() if byte_script_size > 0 or True else []
        bytecode_raw_end = dec.rd.p
        res.update({
            "tokens": tokens,
            "token_count": len(tokens),
            "bytecode_raw_size": bytecode_raw_end,
            "bytecode_hex": script_buf[:bytecode_raw_end].hex(" "),
            "script_mem_final": dec.mem,
            "mem_matches_byte_script_size": dec.mem == byte_script_size,
            "tail_offset_in_serial": header_end + bytecode_raw_end,
            "tail_offset_abs": base + header_end + bytecode_raw_end,
        })
        # Parse UFunction tail fields.
        rest = script_buf[bytecode_raw_end:]
        res["tail_hex"] = rest.hex(" ")
        res["tail_size"] = len(rest)
        if len(rest) >= 7:
            native_token = struct.unpack_from("<H", rest, 0)[0]
            oper_prec = rest[2]
            func_flags = struct.unpack_from("<I", rest, 3)[0]
            res.update({"native_token": native_token, "oper_precedence": oper_prec,
                        "function_flags": func_flags})
            expected_tail = 9 if (func_flags & 0x40) else 7
            if len(rest) >= 9 and (func_flags & 0x40):
                res["rep_offset"] = struct.unpack_from("<H", rest, 7)[0]
            res["tail_expected"] = expected_tail
            res["tail_matches"] = len(rest) == expected_tail
        else:
            res["tail_matches"] = False
        bad_tokens = [t for t in tokens if t["kind"] == "Bad" or t.get("bad")]
        res["has_bad_token"] = bool(bad_tokens)
        res["kinds"] = dict(Counter(t["kind"] for t in tokens))
        res["ok"] = bool(res["mem_matches_byte_script_size"] and res["tail_matches"]
                         and not bad_tokens)
        if not res["ok"]:
            problems = []
            if not res["mem_matches_byte_script_size"]:
                problems.append(f"mem {dec.mem} != ByteScriptSize {byte_script_size}")
            if not res["tail_matches"]:
                problems.append(f"tail size {len(rest)} != expected {res.get('tail_expected')}")
            if bad_tokens:
                problems.append(f"{len(bad_tokens)} bad token(s)")
            res["error"] = "; ".join(problems)
    except Exception as exc:
        res["ok"] = False
        res["error"] = f"{type(exc).__name__}: {exc}"
        res["raw_prefix_hex"] = buf[:64].hex(" ")
    return res


def scan_package(path, range_const=False, include_tokens=False):
    pkg = PackageView(path)
    funcs = pkg.function_exports()
    out = []
    for ei, e in funcs:
        fr = parse_function(pkg, ei, range_const=range_const)
        if not include_tokens and "tokens" in fr:
            # keep token kind counts only for bulk scans
            fr.pop("tokens", None)
        out.append(fr)
    return pkg, out


def print_function_dump(pkg: PackageView, fr, show_tokens=True):
    print(f"== export[{fr['export_idx']}] {fr.get('outer_name')}.{fr['function']} "
          f"serial@{fr['export_serial_offset']}+{fr['export_serial_size']} "
          f"script@{fr.get('script_offset_abs')} ByteScriptSize={fr.get('byte_script_size')} "
          f"raw_bytecode={fr.get('bytecode_raw_size')} ok={fr['ok']}")
    if fr.get("error"):
        print("   ERROR:", fr["error"])
    if "header_size" in fr:
        print(f"   header_size={fr['header_size']} tags={fr.get('property_tags')} "
              f"super={fr.get('super_index')} next={fr.get('next_field_index')} "
              f"script_text={fr.get('script_text_index')} children={fr.get('children_index')} "
              f"friendly={fr.get('friendly_name')} line={fr.get('line')} "
              f"textpos={fr.get('text_pos')}")
        print(f"   bytecode_hex={fr.get('bytecode_hex')}")
        print(f"   tail_hex={fr.get('tail_hex')} native={fr.get('native_token')} "
              f"prec={fr.get('oper_precedence')} flags=0x{fr.get('function_flags', 0):08x} "
              f"rep={fr.get('rep_offset')}")
    if show_tokens and "tokens" in fr:
        for t in fr["tokens"]:
            extras = []
            for k in ("object_ref", "object_name", "function_name", "name_value",
                      "value", "code_offset", "property_type", "skip", "cast_opcode",
                      "native_index", "labels", "line", "text_pos", "version",
                      "debug_opcode"):
                if k in t:
                    extras.append(f"{k}={t[k]!r}")
            print(f"   mem@{t['mem_offset']:04x} raw@{t['raw_offset']:04x} "
                  f"{t['kind']}(0x{t['opcode']:02x}) memsz={t['mem_size']} "
                  f"rawsz={t['raw_size']} hex=[{t.get('storage_hex')}] "
                  + " ".join(extras))


def _main(argv):
    if len(argv) >= 2 and argv[1] == "--dump-reopening":
        path = argv[2] if len(argv) > 2 else "game/POSTAL 2/System/ReopeningJune2016Scr.u"
        pkg = PackageView(path)
        for ei, e in pkg.function_exports():
            fr = parse_function(pkg, ei)
            print_function_dump(pkg, fr, show_tokens=True)
        return 0
    if len(argv) < 2:
        print(__doc__)
        return 2
    path = argv[1]
    filt = argv[2] if len(argv) > 2 else None
    pkg = PackageView(path)
    for ei, e in pkg.function_exports():
        if filt and pkg.name_of(e["object_name"]) != filt:
            continue
        fr = parse_function(pkg, ei)
        print_function_dump(pkg, fr, show_tokens=True)
    return 0


if __name__ == "__main__":
    sys.exit(_main(sys.argv))
