#!/usr/bin/env python3
"""Step-5 43-package UScript symbol table + cross-package reference resolution.

Consumes compiler/uscript_stmt_parser.py ASTs (read-only over rebuild/) and emits:
  - compiler/COMPILER_STEP5_SYMBOLS.csv          (all declared symbols)
  - compiler/COMPILER_STEP5_REFERENCE_SUMMARY.csv (per-package resolution summary)
  - compiler/COMPILER_STEP5_UNRESOLVED_SYMBOLS.csv (grouped unresolved/ambiguous symbols)

UE2 has a single global class namespace across packages: class names are resolved
globally; same-package definitions win for the 6 duplicate-name groups (no external
inheritance in the 43-package corpus).
"""
from __future__ import annotations
import csv, glob, os, sys, collections
from dataclasses import dataclass,field
from typing import Optional, Any

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'compiler'))
import uscript_stmt_parser as sp

# Built-in scalar types / keywords that are not class symbols in the 43 packages.
BUILTIN_TYPES = {
    'bool', 'byte', 'int', 'float', 'double', 'string', 'name', 'vector',
    'rotator', 'color', 'plane', 'matrix', 'coords', 'range', 'indexbuffer',
    'pointer', 'void', 'object', 'class', 'array', 'struct', 'enum', 'delegate',
    'none', 'self', 'super', 'global', 'default', 'true', 'false',
}

@dataclass(slots=True)
class Symbol:
    kind: str             # class|function|operator|var|const|enum|enum_value|struct|struct_field|state|param|local|label
    name: str
    package: str
    class_name: str
    state_name: str = ''
    parent_name: str = ''     # class parent / state parent / enum parent / type display
    qual_name: str = ''
    type_display: str = ''
    line: int = 0
    file: str = ''
    flags: str = ''
    native_index: int = -1
    info: str = ''

    @property
    def key(self):
        return (self.kind, self.package.lower(), self.class_name.lower(),
                self.state_name.lower(), self.name.lower())

@dataclass(slots=True)
class Ref:
    category: str
    name: str
    status: str          # resolved_same|resolved_cross|builtin|ambiguous|unresolved
    package: str
    class_name: str
    state_name: str
    function_name: str
    line: int
    file: str
    context: str
    target: str = ''
    reason: str = ''

class SymbolTable:
    def __init__(self):
        self.symbols: list[Symbol] = []
        self.classes_by_key: dict[tuple[str, str], Symbol] = {}
        self.classes_by_name: dict[str, list[Symbol]] = collections.defaultdict(list)
        # (pkg,cls) -> kind -> lower-name -> list[Symbol]
        self.members: dict[tuple[str, str], dict[str, dict[str, list[Symbol]]]] = {}
        # (pkg,cls,struct) -> lower-name -> list[Symbol]
        self.struct_members: dict[tuple[str, str, str], dict[str, list[Symbol]]] = {}
        # (pkg,cls) -> state lower-name -> Symbol
        self.states_by_key: dict[tuple[str, str], dict[str, Symbol]] = collections.defaultdict(dict)
        self.refs: list[Ref] = []
        self.files: dict[str, sp.FileAST] = {}
        self.duplicate_classes: dict[str, list[str]] = {}
        self.db_props: dict[str, set[str]] = collections.defaultdict(set)
        self.db_state_parents: dict[str, set[str]] = collections.defaultdict(set)
        self.db_func_names: set[str] = set()
        self.db_func_by_class: dict[str, set[str]] = collections.defaultdict(set)
        self.db_funcs_full: set[tuple[str, str, str]] = set()
        self.db_func_by_fullpath: set[str] = set()

    def add(self, sym: Symbol) -> Symbol:
        self.symbols.append(sym)
        if sym.kind == 'class':
            k = (sym.package.lower(), sym.class_name.lower())
            self.classes_by_key[k] = sym
            self.classes_by_name[sym.class_name.lower()].append(sym)
        return sym

    def load_db_hints(self):
        """Load DB property names and state parent names as *verification hints only*.

        The DB holds 50 shipped packages (properties table), so these hints cover
        classes whose source lives outside the 43 rebuild packages; they never add
        AST symbols and are reported separately as DB-evidence-backed resolutions.
        """
        import sqlite3
        db = os.path.join(ROOT, 'database', 'postal2_reverse.sqlite3')
        if not os.path.exists(db):
            return
        con = sqlite3.connect(db)
        try:
            for cn, pn in con.execute(
                    'select cl.class_name, p.property_name from properties p join classes cl on p.class_id=cl.class_id'):
                self.db_props[cn.lower()].add(pn.lower())
            for cn, sn, psn in con.execute(
                    'select cl.class_name, s.state_name, s.parent_state from states s join classes cl on s.class_id=cl.class_id'):
                if psn:
                    self.db_state_parents[(cn.lower(), sn.lower())].add(psn.lower())
            for (fn,) in con.execute('select distinct function_name from functions'):
                if fn:
                    self.db_func_names.add(fn.lower())
            for pkg, cn, fp in con.execute(
                    'select pk.internal_package_name, cl.class_name, f.full_path '
                    'from functions f join classes cl on f.class_id=cl.class_id '
                    'join packages pk on cl.package_id=pk.package_id'):
                self.db_func_by_class[cn.lower()].add(fp.split('.')[-1].lower())
                self.db_funcs_full.add((pkg, cn, fp))
                self.db_func_by_fullpath.add(fp.lower())
        finally:
            con.close()

    # ------------------------------------------------------------------ build
    def load_files(self, files: list[str]):
        self.load_db_hints()
        for f in files:
            ast = sp.parse_file(f)
            self.files[f] = ast
            for c in ast.classes:
                self._load_class(c)

    def _member_map(self, pkg: str, cls: str) -> dict:
        return self.members.setdefault(
            (pkg.lower(), cls.lower()),
            collections.defaultdict(lambda: collections.defaultdict(list)),
        )

    def _add_member(self, pkg: str, cls: str, kind: str, sym: Symbol):
        m = self._member_map(pkg, cls)
        m[kind].setdefault(sym.name.lower(), []).append(sym)

    def _load_class(self, c: sp.ClassDecl):
        pkg, cn = c.package, c.name
        cs = self.add(Symbol('class', cn, pkg, cn, '', '',
                             f'{pkg}.{cn}', '', c.line, c.file,
                             ' '.join(c.modifiers)))
        self._member_map(pkg, cn)
        for e in c.enums:
            en = self.add(Symbol('enum', e.name, pkg, cn, '', '',
                                 f'{pkg}.{cn}.{e.name}', '', e.line, c.file,
                                 'inline' if e.inline else ''))
            self._add_member(pkg, cn, 'enum', en)
            for v in e.values:
                ev = self.add(Symbol('enum_value', v, pkg, cn, '', e.name,
                                     f'{pkg}.{cn}.{v}', e.name, e.line, c.file, e.name))
                self._add_member(pkg, cn, 'enum_value', ev)
        for st in c.structs:
            ss = self.add(Symbol('struct', st.name, pkg, cn, '', st.parent,
                                 f'{pkg}.{cn}.{st.name}',
                                 ('struct native ' if 'native' in st.modifiers else 'struct ') + st.name,
                                 st.line, c.file, ' '.join(st.modifiers),
                                 info='inline' if st.inline else ''))
            self._add_member(pkg, cn, 'struct', ss)
            sm = self.struct_members.setdefault(
                (pkg.lower(), cn.lower(), st.name.lower()),
                collections.defaultdict(lambda: collections.defaultdict(list)),
            )
            for fld in st.fields:
                fs = self.add(Symbol('struct_field', fld.name, pkg, cn, '', st.name,
                                     f'{pkg}.{cn}.{st.name}.{fld.name}', fld.type.display(),
                                     fld.line, c.file, ' '.join(fld.flags)))
                sm['struct_field'].setdefault(fld.name.lower(), []).append(fs)
            for e in st.enums:
                en = self.add(Symbol('enum', e.name, pkg, cn, '', st.name,
                                     f'{pkg}.{cn}.{st.name}.{e.name}', '', e.line, c.file, 'inline'))
                sm['enum'].setdefault(e.name.lower(), []).append(en)
                for v in e.values:
                    ev = self.add(Symbol('enum_value', v, pkg, cn, '', e.name,
                                         f'{pkg}.{cn}.{v}', e.name, e.line, c.file, e.name))
                    sm['enum_value'].setdefault(v.lower(), []).append(ev)
                    self._add_member(pkg, cn, 'enum_value', ev)
        for k in c.consts:
            s = self.add(Symbol('const', k.name, pkg, cn, '', k.value.text if k.value else '',
                                f'{pkg}.{cn}.{k.name}',
                                k.value.text if k.value else '', k.line, c.file, 'const',
                                info=k.raw[:120]))
            self._add_member(pkg, cn, 'const', s)
        for v in c.vars:
            vs = self.add(Symbol('var', v.name, pkg, cn, '', v.type.display(),
                                 f'{pkg}.{cn}.{v.name}', v.type.display(), v.line, c.file,
                                 ' '.join(v.flags) + (f' [{v.group}]' if v.group else '')))
            self._add_member(pkg, cn, 'var', vs)
        for fn in c.functions:
            self._load_function(fn, '', c)
        for st in c.states:
            ss = self.add(Symbol('state', st.name, pkg, cn, st.name, st.parent_state,
                                 f'{pkg}.{cn}.{st.name}',
                                 ' '.join(st.modifiers), st.line, c.file,
                                 ' '.join(st.modifiers)))
            self._add_member(pkg, cn, 'state', ss)
            self.states_by_key[(pkg.lower(), cn.lower())][st.name.lower()] = ss
            for fn in st.functions:
                self._load_function(fn, st.name, c)
        return cs

    def _load_function(self, fn: sp.FunctionDecl, state_name: str, c: sp.ClassDecl):
        pkg, cn = c.package, c.name
        kind = 'operator' if fn.is_operator else 'function'
        sym = self.add(Symbol(kind, fn.name, pkg, cn, state_name, fn.ret_type.display(),
                              f'{pkg}.{cn}.' + (f'{state_name}.' if state_name else '') + fn.name,
                              fn.ret_type.display(), fn.line, c.file, ' '.join(fn.modifiers),
                              fn.native_index if fn.native_index is not None else -1,
                              info=fn.decl_kind))
        self._add_member(pkg, cn, kind, sym)
        if state_name and not fn.is_operator:
            # State-level functions also appear in the class function namespace for lookup.
            self._add_member(pkg, cn, 'state_function', sym)

    # -------------------------------------------------------------- resolution
    def resolve_class(self, name: str, prefer_pkg: str = '') -> tuple[str, Symbol]:
        """Return (status, symbol_or_none). status in resolved_same|resolved_cross|ambiguous|unresolved."""
        if not name:
            return 'unresolved', None
        lst = self.classes_by_name.get(name.lower(), [])
        if not lst:
            return 'unresolved', None
        if len(lst) == 1:
            s = lst[0]
            return ('resolved_same' if s.package.lower() == prefer_pkg.lower() else 'resolved_cross'), s
        same = [s for s in lst if s.package.lower() == prefer_pkg.lower()]
        if len(same) == 1:
            return 'resolved_same', same[0]
        return 'ambiguous', lst[0]

    def ancestors(self, pkg: str, cls: str) -> list[tuple[str, str]]:
        out: list[tuple[str, str]] = []
        seen = set()
        cur = (pkg.lower(), cls.lower())
        while cur not in seen and cur in self.classes_by_key:
            seen.add(cur)
            out.append(cur)
            s = self.classes_by_key[cur]
            p = s.parent_name
            if not p:
                break
            st, ps = self.resolve_class(p, pkg)
            if ps is None or st == 'ambiguous':
                break
            cur = (ps.package.lower(), ps.class_name.lower())
        return out

    def lookup_member(self, pkg: str, cls: str, name: str, kinds: tuple[str, ...],
                      include_ancestors: bool = True) -> tuple[str, Optional[Symbol], str]:
        """Find first member by name/kinds along class inheritance chain."""
        chain = self.ancestors(pkg, cls) if include_ancestors else [(pkg.lower(), cls.lower())]
        matches: list[tuple[str, Symbol]] = []
        low = name.lower()
        for cp, cn in chain:
            m = self.members.get((cp, cn), {})
            for kind in kinds:
                for s in m.get(kind, {}).get(low, []):
                    matches.append((('resolved_same' if cp == pkg.lower() else 'resolved_cross'), s))
            if matches:
                # Local declaration wins over inherited.
                return matches[0][0], matches[0][1], ''
            # DB-native member evidence on the inheritance chain (50 shipped packages):
            # mark db_hint, never fabricate an AST symbol.
            if low in self.db_func_by_class.get(cn, set()) or low in self.db_props.get(cn, set()):
                return 'db_hint', None, 'DB member on inheritance chain'
        return 'unresolved', None, 'not_found'

    def ref(self, category: str, name: str, status: str, ctx: dict, line: int = 0,
            target: str = '', reason: str = '') -> str:
        r = Ref(category, name, status,
                ctx.get('package', ''), ctx.get('class_name', ''), ctx.get('state_name', ''),
                ctx.get('function_name', ''), line, ctx.get('file', ''),
                ctx.get('context', ''), target, reason)
        self.refs.append(r)
        return status

    def record_class_name(self, name: str, category: str, ctx: dict, line: int = 0):
        if not name:
            return
        st, sym = self.resolve_class(name, ctx.get('package', ''))
        t = f'{sym.package}.{sym.class_name}' if sym else ''
        self.ref(category, name, st, ctx, line, t,
                  'duplicate class names' if st == 'ambiguous' else ('' if sym else 'no class definition in 43 packages'))

    def record_type(self, tref: Optional[sp.TypeRef], ctx: dict, line: int = 0):
        if tref is None or not tref.name:
            return
        if tref.kind == 'simple':
            low = tref.name.lower()
            if low in BUILTIN_TYPES:
                self.ref('type_ref', tref.name, 'builtin', ctx, line, tref.name, 'builtin scalar/keyword')
                return
            # Local type (enum/struct declared in class or ancestor)
            st, sym, _ = self.lookup_member(ctx.get('package', ''), ctx.get('class_name', ''),
                                             tref.name, ('enum', 'struct'))
            if sym:
                self.ref('type_ref', tref.name, st, ctx, line, sym.qual_name, '')
                return
            self.record_class_name(tref.name, 'type_ref', ctx, line)
        elif tref.kind == 'dotted':
            parts = tref.parts
            st, cls_sym = self.resolve_class(parts[0], ctx.get('package', ''))
            if cls_sym is None or st == 'ambiguous':
                self.record_class_name(parts[0], 'type_ref', ctx, line)
                return
            self.ref('type_ref', parts[0], st, ctx, line, cls_sym.qual_name, '')
            # Resolve remainder as member of that class (enum/struct/const).
            member = parts[-1]
            st2, sym2, _ = self.lookup_member(cls_sym.package, cls_sym.class_name, member,
                                              ('enum', 'struct', 'const', 'enum_value'))
            self.ref('qualified_type_member', tref.name, st2, ctx, line,
                     sym2.qual_name if sym2 else '',
                     '' if sym2 else 'no enum/struct/const member')
        elif tref.kind in ('class', 'array'):
            self.ref('type_construct', tref.name, 'builtin', ctx, line, tref.display(), 'generic type constructor')
            self.record_type(tref.arg, ctx, line)

    def _check_db_prop_hint(self, name: str, ctx: dict) -> bool:
        """DB property-name hint for variables inherited from native/engine classes."""
        low = name.lower()
        for cp, cn in self.ancestors(ctx.get('package', ''), ctx.get('class_name', '')):
            if low in self.db_props.get(cn, set()) or low in self.db_func_by_class.get(cn, set()):
                return True
        # The DB also carries classes from the 7 PL/Skr packages outside rebuild/.
        return any(low in props for props in self.db_props.values())

    def _resolve_expr_ident(self, name: str, ctx: dict, line: int = 0,
                            is_call: bool = False) -> tuple[str, Optional[Symbol], str]:
        low = name.lower()
        # 1. local / param scope
        for scope_kind in ('local', 'param'):
            if low in ctx.get(scope_kind, {}):
                s = ctx[scope_kind][low]
                return 'resolved_same', s, ''
        # 2. state name (bare), label, or enum/const/var/function along inheritance chain
        kinds = ('var', 'const', 'enum_value', 'enum', 'struct',
                 'state_function' if ctx.get('state_name') else 'function',
                 'function', 'state')
        st, sym, reason = self.lookup_member(ctx.get('package', ''), ctx.get('class_name', ''), name, kinds)
        if sym:
            return st, sym, ''
        # 3. global class name
        st, cs = self.resolve_class(name, ctx.get('package', ''))
        if cs:
            return st, cs, ''
        if self._check_db_prop_hint(name, ctx):
            return 'db_hint', None, 'DB property name on inheritance chain'
        return 'unresolved', None, 'not_found'

    def _infer_type_symbol(self, expr: Optional[sp.Expr], ctx: dict) -> Optional[Symbol]:
        """Best-effort static receiver type for member access."""
        if expr is None:
            return None
        k = expr.kind
        if k == 'ident':
            low = expr.text.lower()
            for sk in ('local', 'param'):
                if low in ctx.get(sk, {}):
                    s = ctx[sk][low]
                    return self._class_or_struct_of_type(s.type_display, ctx)
            _, s, _ = self.lookup_member(ctx.get('package', ''), ctx.get('class_name', ''),
                                         expr.text, ('var', 'const', 'enum', 'struct', 'function'))
            if s:
                return self._class_or_struct_of_type(s.type_display, ctx)
            st, cs = self.resolve_class(expr.text, ctx.get('package', ''))
            if cs:
                return cs
            return None
        if k in ('self', 'default', 'global'):
            st, cs = self.resolve_class(ctx.get('class_name', ''), ctx.get('package', ''))
            return cs
        if k == 'super':
            st, cs = self.resolve_class(ctx.get('parent_name', ''), ctx.get('package', ''))
            return cs
        if k == 'class_literal':
            return self.classes_by_key.get(('core', 'object'))
        if k == 'typed_literal':
            st, cs = self.resolve_class(expr.text, ctx.get('package', ''))
            return cs
        if k == 'new':
            tgt = expr.children[0] if expr.children else None
            if tgt:
                if tgt.kind == 'class_literal':
                    st, cs = self.resolve_class(tgt.text, ctx.get('package', ''))
                    return cs
                return self._infer_type_symbol(tgt, ctx)
        if k == 'call':
            callee = expr.children[0] if expr.children else None
            if callee and callee.kind == 'ident':
                # Explicit cast or constructor call: Pawn(Other)
                st, cs = self.resolve_class(callee.text, ctx.get('package', ''))
                if cs:
                    return cs
                _, s, _ = self.lookup_member(ctx.get('package', ''), ctx.get('class_name', ''),
                                              callee.text, ('function', 'state_function'))
                if s:
                    return self._class_or_struct_of_type(s.type_display, ctx)
            elif callee and callee.kind == 'member':
                return self._member_symbol_type(callee.text, self._infer_type_symbol(callee.children[0], ctx),
                                                ctx)
        if k == 'member':
            return self._member_symbol_type(expr.text, self._infer_type_symbol(expr.children[0], ctx), ctx)
        if k == 'paren' and expr.children:
            return self._infer_type_symbol(expr.children[0], ctx)
        return None

    def _class_or_struct_of_type(self, type_display: str, ctx: dict) -> Optional[Symbol]:
        if not type_display:
            return None
        t = type_display
        while '<' in t and t.endswith('>'):
            t = t[t.find('<') + 1:-1].strip()
        low = t.lower()
        if low in BUILTIN_TYPES:
            # Built-in structs Vector/Rotator/Color etc. live in Core.Object
            return self.classes_by_key.get(('core', 'object')) if low in (
                'vector', 'rotator', 'color', 'plane', 'matrix', 'coords', 'range') else None
        st, cs = self.resolve_class(t, ctx.get('package', ''))
        if cs:
            return cs
        # Struct declared in this class or ancestor
        _, s, _ = self.lookup_member(ctx.get('package', ''), ctx.get('class_name', ''), t, ('struct',))
        return s

    def _member_symbol_type(self, mname: str, owner: Optional[Symbol], ctx: dict) -> Optional[Symbol]:
        if owner is None:
            return None
        if owner.kind == 'class':
            _, s, _ = self.lookup_member(owner.package, owner.class_name, mname,
                                         ('var', 'function', 'state_function'))
            if s:
                return self._class_or_struct_of_type(s.type_display, ctx)
            return None
        if owner.kind == 'struct':
            sm = self.struct_members.get((owner.package.lower(), owner.class_name.lower(), owner.name.lower()), {})
            lst = sm.get('struct_field', {}).get(mname.lower(), [])
            if lst:
                return self._class_or_struct_of_type(lst[0].type_display, ctx)
        return None

    def resolve_member(self, mname: str, owner: Optional[Symbol], ctx: dict,
                       line: int = 0, category: str = 'member_ref') -> str:
        """Resolve `owner.mname`; when owner is None try class-context fallback."""
        if owner is not None and owner.kind == 'class':
            st, sym, _ = self.lookup_member(owner.package, owner.class_name, mname,
                                            ('var', 'function', 'state_function', 'const',
                                             'enum', 'struct', 'enum_value', 'state'))
            status = st
            target = sym.qual_name if sym else ''
        elif owner is not None and owner.kind == 'struct':
            sm = self.struct_members.get((owner.package.lower(), owner.class_name.lower(), owner.name.lower()), {})
            found = []
            for kind, d in sm.items():
                found.extend(d.get(mname.lower(), []))
            if found:
                status = 'resolved_same' if found[0].package.lower() == ctx.get('package', '').lower() else 'resolved_cross'
                target = found[0].qual_name
            else:
                # Structs inherit their parent struct's fields in UE2.
                if owner.parent_name:
                    st, sym, _ = self.lookup_member(owner.package, owner.class_name, mname,
                                                    ('var', 'function', 'state_function', 'const'))
                    status, target = st, (sym.qual_name if sym else '')
                else:
                    status, target = 'unresolved', ''
        else:
            # Receiver type could not be inferred: try unqualified class-chain fallback
            # then DB property-name hint, marking the evidence explicitly.
            st, sym, reason = self.lookup_member(ctx.get('package', ''), ctx.get('class_name', ''), mname,
                                                 ('var', 'function', 'state_function', 'const',
                                                  'enum', 'struct', 'enum_value', 'state'))
            status, target = st, (sym.qual_name if sym else '')
            owner = None
        reason = ''
        if status == 'db_hint':
            reason = 'DB member on inheritance chain'
        elif status == 'unresolved':
            if self._check_db_prop_hint(mname, ctx):
                status, reason = 'db_hint', 'DB property name on inheritance chain'
            else:
                reason = ('receiver_type_unknown' if owner is None else 'member_not_found')
        return self.ref(category, mname, status, ctx, line, target, reason)

    def resolve_expr(self, e: Optional[sp.Expr], ctx: dict, line: int = 0):
        if e is None:
            return
        k = e.kind
        if k == 'ident':
            st, sym, reason = self._resolve_expr_ident(e.text, ctx, line)
            self.ref('identifier', e.text, st, ctx, line, sym.qual_name if sym else '', reason)
        elif k == 'member':
            base = e.children[0] if e.children else None
            owner = self._infer_type_symbol(base, ctx)
            cat = 'member_call' if (base is not None and base.kind in ('self', 'super', 'global', 'default')) else 'member_ref'
            self.resolve_member(e.text, owner, ctx, e.line, cat)
            for ch in e.children:
                self.resolve_expr(ch, ctx, e.line)
        elif k == 'call':
            callee = e.children[0] if e.children else None
            if callee is not None and callee.kind == 'ident':
                # Distinguish class cast / constructor `Pawn(Other)` from function call.
                st, cs = self.resolve_class(callee.text, ctx.get('package', ''))
                if cs:
                    self.ref('cast_or_constructor', callee.text, st, ctx, e.line, cs.qual_name, '')
                else:
                    st, sym, reason = self.lookup_member(ctx.get('package', ''), ctx.get('class_name', ''),
                                                         callee.text, ('function', 'state_function'))
                    if st == 'unresolved' and callee.text.lower() in self.db_func_names:
                        reason = 'DB function name (native/inherited, no AST declaration)'
                        st = 'db_hint'
                    self.ref('function_call', callee.text, st, ctx, e.line,
                             sym.qual_name if sym else '', reason)
            elif callee is not None and callee.kind == 'member':
                owner = self._infer_type_symbol(callee.children[0], ctx) if callee.children else None
                self.resolve_member(callee.text, owner, ctx, e.line, 'function_call')
                self.resolve_expr(callee.children[0] if callee.children else None, ctx, e.line)
            else:
                self.resolve_expr(callee, ctx, e.line)
            for a in e.children[1:]:
                self.resolve_expr(a, ctx, e.line)
        elif k == 'new':
            self.ref('new_construct', 'new', 'builtin', ctx, e.line, '', 'operator')
            for ch in e.children:
                self.resolve_expr(ch, ctx, e.line)
        elif k == 'class_literal':
            # Package-qualified object path: e.g. Engine.GameReplicationInfo, Fx.SmokeHitPuffMelee
            parts = e.text.split('.')
            st, cs = self.resolve_class(parts[-1], ctx.get('package', ''))
            if st in ('resolved_same', 'resolved_cross'):
                st = 'db_hint' if (len(parts) > 1 and
                                 parts[0].lower() != cs.package.lower()) else st
            self.ref('class_literal', e.text, st, ctx, e.line,
                     cs.qual_name if cs else '',
                     '' if cs else 'no class definition in 43 packages')
        elif k == 'typed_literal':
            st, cs = self.resolve_class(e.text, ctx.get('package', ''))
            self.ref('typed_literal_type', e.text, st, ctx, e.line, cs.qual_name if cs else '',
                      '' if cs else 'no class definition in 43 packages')
        elif k in ('super', 'global', 'default', 'self'):
            self.ref('context_keyword', k, 'builtin', ctx, e.line, k, 'keyword')
        else:
            for ch in e.children:
                self.resolve_expr(ch, ctx, e.line)

    def resolve_stmt(self, s: sp.Stmt, ctx: dict):
        for e in s.exprs:
            self.resolve_expr(e, ctx, s.line)
        if s.kind == 'local':
            for v in s.extra.get('decls', []):
                sym = self.add(Symbol('local', v.name, ctx.get('package', ''),
                                      ctx.get('class_name', ''), ctx.get('state_name', ''),
                                      ctx.get('function_name', ''), '', v.type.display(),
                                      v.line, ctx.get('file', ''), ' '.join(v.flags)))
                ctx['local'][v.name.lower()] = sym
                self.record_type(v.type, ctx, v.line)
        elif s.kind == 'local_const':
            nm = s.extra.get('name', '')
            if nm:
                sym = self.add(Symbol('const', nm, ctx.get('package', ''),
                                      ctx.get('class_name', ''), ctx.get('state_name', ''),
                                      ctx.get('function_name', ''), '', '',
                                      s.line, ctx.get('file', ''), 'local const'))
                ctx['local'][nm.lower()] = sym
        elif s.kind == 'label':
            nm = s.extra.get('name', '')
            if nm:
                sym = self.add(Symbol('label', nm, ctx.get('package', ''),
                                      ctx.get('class_name', ''), ctx.get('state_name', ''),
                                      ctx.get('function_name', ''), '', '',
                                      s.line, ctx.get('file', '')))
                ctx['labels'].setdefault(nm.lower(), []).append(sym)
        elif s.kind == 'goto':
            tgts = [e.text for e in s.exprs if e is not None and e.kind == 'string']
            if tgts:
                nm = sp.unquote(tgts[0])
                found = nm.lower() in ctx.get('labels', {}) or nm.lower() in ctx.get('state_labels', {})
                self.ref('goto_label', nm, 'resolved_same' if found else 'unresolved', ctx, s.line,
                         '', '' if found else 'label not found in function/state')
        for c in s.stmts:
            self.resolve_stmt(c, ctx)

    def resolve_function_body(self, fn: sp.FunctionDecl, c: sp.ClassDecl, state_name: str = ''):
        ctx = dict(package=c.package, class_name=c.name,
                    parent_name=c.parent, state_name=state_name,
                    function_name=fn.name, file=c.file, context='body',
                    local={}, param={}, labels={}, state_labels={})
        for p in fn.params:
            sym = self.add(Symbol('param', p.name, c.package, c.name, state_name, fn.name, '',
                                  p.type.display(), p.line, c.file, ' '.join(p.modifiers)))
            ctx['param'][p.name.lower()] = sym
            self.record_type(p.type, ctx, p.line)
        self.record_type(fn.ret_type, ctx, fn.line)
        for st in fn.body:
            self.resolve_stmt(st, ctx)
        return ctx

    def resolve_all(self):
        for f, ast in self.files.items():
            for c in ast.classes:
                cs = self.classes_by_key[(c.package.lower(), c.name.lower())]
                ctx = dict(package=c.package, class_name=c.name, parent_name=c.parent,
                           state_name='', function_name='', file=c.file, context='class_header',
                           local={}, param={}, labels={}, state_labels={})
                if c.parent:
                    self.ref('parent_class', c.parent,
                             self.resolve_class(c.parent, c.package)[0], ctx, c.line,
                             self.resolve_class(c.parent, c.package)[1].qual_name
                             if self.resolve_class(c.parent, c.package)[1] else '',
                             'external inheritance' if self.resolve_class(c.parent, c.package)[0] == 'unresolved' else '')
                if c.within:
                    self.ref('within_class', c.within,
                             self.resolve_class(c.within, c.package)[0], ctx, c.line,
                             self.resolve_class(c.within, c.package)[1].qual_name
                             if self.resolve_class(c.within, c.package)[1] else '', '')
                for e in c.enums:
                    self.ref('enum_decl', e.name, 'resolved_same', ctx, e.line, f'{c.package}.{c.name}.{e.name}', 'definition')
                for st in c.structs:
                    if st.parent:
                        self.record_class_name(st.parent, 'struct_parent', ctx, st.line)
                    for fld in st.fields:
                        self.record_type(fld.type, ctx, fld.line)
                for k in c.consts:
                    self.resolve_expr(k.value, ctx, k.line)
                for v in c.vars:
                    self.record_type(v.type, ctx, v.line)
                for fn in c.functions:
                    self.resolve_function_body(fn, c, '')
                for st in c.states:
                    sctx = dict(ctx, state_name=st.name, context='state_header')
                    if st.parent_state:
                        spl = st.parent_state.lower()
                        # parent_state is resolved within the class' state set, then ancestors
                        found = spl in self.states_by_key[(c.package.lower(), c.name.lower())]
                        if not found:
                            for cp, cn in self.ancestors(c.package, c.name)[1:]:
                                if spl in self.states_by_key.get((cp, cn), {}):
                                    found = True
                                    break
                        if found:
                            self.ref('state_parent', st.parent_state, 'resolved_same', sctx, st.line, '', '')
                        elif spl in self.db_state_parents.get((c.name.lower(), st.name.lower()), set()):
                            self.ref('state_parent', st.parent_state, 'db_hint', sctx, st.line, '',
                                     'DB states.parent_state evidence')
                        else:
                            self.ref('state_parent', st.parent_state, 'unresolved', sctx, st.line, '',
                                     'parent state not found in class/ancestors/DB')
                    for ig in st.ignores:
                        for nm in ig.names:
                            stt, sym, _ = self.lookup_member(c.package, c.name, nm, ('function', 'state_function'))
                            self.ref('ignore_function', nm, stt, sctx, ig.line,
                                     sym.qual_name if sym else '',
                                     '' if sym else 'ignored function not found in class/ancestors')
                    labels = {x.lower() for x in st.body_labels}
                    for fn in st.functions:
                        fctx = self.resolve_function_body(fn, c, st.name)
                        fctx['state_labels'] = {x: None for x in labels}
                    for stmt in st.body:
                        self.resolve_stmt(stmt, dict(sctx, state_labels={x: None for x in labels}))
        # Class-qualified function calls: ClassName.Func(...) / Global.Func(...)
        for f, ast in self.files.items():
            for c in ast.classes:
                ctx = dict(package=c.package, class_name=c.name, parent_name=c.parent,
                           state_name='', function_name='', file=c.file, context='body',
                           local={}, param={}, labels={}, state_labels={})
                def scan_stmt(st, cctx):
                    for e in st.exprs:
                        self._scan_qualified_calls(e, cctx)
                    for ch in st.stmts:
                        scan_stmt(ch, cctx)
                def scan_fn(fn, sname):
                    fctx = dict(ctx, state_name=sname, function_name=fn.name)
                    for p in fn.params:
                        fctx['param'][p.name.lower()] = None
                    for st in fn.body:
                        scan_stmt(st, fctx)
                for fn in c.functions:
                    scan_fn(fn, '')
                for st in c.states:
                    for fn in st.functions:
                        scan_fn(fn, st.name)
                    for stm in st.body:
                        scan_stmt(stm, dict(ctx, state_name=st.name))
        self.duplicate_classes = {
            k: sorted(f'{s.package}.{s.class_name}' for s in v)
            for k, v in self.classes_by_name.items() if len(v) > 1
        }

    def _scan_qualified_calls(self, e: Optional[sp.Expr], ctx: dict):
        if e is None:
            return
        if e.kind == 'call' and e.children and e.children[0].kind == 'member':
            mem = e.children[0]
            base = mem.children[0] if mem.children else None
            if base is not None and base.kind == 'ident':
                st, cs = self.resolve_class(base.text, ctx.get('package', ''))
                if st in ('resolved_same', 'resolved_cross'):
                    mst, sym, _ = self.lookup_member(cs.package, cs.class_name, mem.text,
                                                    ('function', 'state_function'))
                    if mst == 'unresolved':
                        fp = f'{cs.package}.{cs.class_name}.{mem.text}'.lower()
                        mst = 'resolved_cross' if fp in self.db_func_by_fullpath else 'unresolved'
                        self.ref('qualified_call', f'{base.text}.{mem.text}', mst, ctx, e.line,
                                 fp if mst == 'resolved_cross' else '',
                                 '' if mst == 'resolved_cross' else 'class member not found in AST/DB')
        for ch in e.children:
            self._scan_qualified_calls(ch, ctx)

    # -------------------------------------------------------------- CSV output
    def write_csvs(self, outdir: str):
        os.makedirs(outdir, exist_ok=True)
        def wr(name, cols, rows):
            with open(os.path.join(outdir, name), 'w', encoding='utf-8', newline='') as f:
                w = csv.DictWriter(f, fieldnames=cols, lineterminator='\n')
                w.writeheader()
                for r in rows:
                    w.writerow(r)
        scols = ['symbol_id','kind','name','package','class_name','state_name','parent_name',
                 'qualified_name','type_display','line','file','flags','native_index','info']
        wr('COMPILER_STEP5_SYMBOLS.csv', scols, [
            dict(symbol_id=f'S{i:06d}', kind=s.kind, name=s.name, package=s.package,
                 class_name=s.class_name, state_name=s.state_name, parent_name=s.parent_name,
                 qualified_name=s.qual_name, type_display=s.type_display, line=s.line,
                 file=s.file, flags=s.flags, native_index=s.native_index, info=s.info)
            for i, s in enumerate(self.symbols, 1)])
        # Grouped unresolved / ambiguous symbols
        groups = collections.defaultdict(lambda: dict(count=0, files=set(), packages=set(),
                                                    samples=[], reasons=set()))
        for r in self.refs:
            if r.status in ('unresolved', 'ambiguous'):
                g = groups[(r.category, r.status, r.name)]
                g['count'] += 1
                g['files'].add(r.file)
                g['packages'].add(r.package)
                g['reasons'].add(r.reason or r.status)
                if len(g['samples']) < 3:
                    g['samples'].append(f'{r.file}:{r.line}')
        ucols = ['category','status','name','occurrences','package_count','reason',
                 'packages','sample_locations']
        urows = [dict(category=k[0], status=k[1], name=k[2], occurrences=v['count'],
                     package_count=len(v['packages']), reason='|'.join(sorted(v['reasons'])),
                     packages=';'.join(sorted(v['packages'])),
                     sample_locations=';'.join(v['samples']))
                  for k, v in groups.items()]
        urows.sort(key=lambda x: (-x['occurrences'], x['category'], x['name']))
        wr('COMPILER_STEP5_UNRESOLVED_SYMBOLS.csv', ucols, urows)
        # Per-package reference resolution summary
        pkgs = sorted({os.path.basename(os.path.dirname(os.path.dirname(f))) for f in self.files})
        bypkg = collections.defaultdict(lambda: collections.Counter())
        for r in self.refs:
            bypkg[r.package][r.status] += 1
        rcols = ['package','symbols_defined','references_total','resolved_same','resolved_cross',
                 'builtin','db_hint','ambiguous','unresolved','unresolved_pct']
        rrows = []
        for p in pkgs:
            c = bypkg[p]
            tot = sum(c.values())
            rrows.append(dict(package=p,
                              symbols_defined=sum(1 for s in self.symbols if s.package == p),
                              references_total=tot, resolved_same=c['resolved_same'],
                              resolved_cross=c['resolved_cross'], builtin=c['builtin'],
                              db_hint=c['db_hint'], ambiguous=c['ambiguous'], unresolved=c['unresolved'],
                              unresolved_pct=round(100.0 * (c['ambiguous'] + c['unresolved']) / tot, 2) if tot else 0))
        wr('COMPILER_STEP5_REFERENCE_SUMMARY.csv', rcols, rrows)
        return urows, rrows


def main():
    files = sorted(glob.glob(os.path.join(ROOT, 'rebuild', '*', 'Classes', '*.uc')))
    st = SymbolTable()
    st.load_files(files)
    st.resolve_all()
    urows, rrows = st.write_csvs(os.path.join(ROOT, 'compiler'))
    status = collections.Counter(r.status for r in st.refs)
    cat = collections.Counter((r.category, r.status) for r in st.refs if r.status in ('unresolved', 'ambiguous'))
    print('FILES', len(files), 'SYMBOLS', len(st.symbols), 'CLASSES', len(st.classes_by_key),
          'REFS', len(st.refs), 'STATUS', dict(status))
    print('DUPLICATE CLASSES', st.duplicate_classes)
    print('UNRESOLVED/AMBIGUOUS BY CATEGORY')
    for k, v in sorted(cat.items(), key=lambda x: -x[1]):
        print(' ', k, v)
    print('UNRESOLVED DISTINCT', len(urows))

if __name__ == '__main__':
    main()
