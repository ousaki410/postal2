#!/usr/bin/env python3
"""Full UScript lexer/parser: declarations + statements + expressions + AST.

Read-only over rebuild/.  Case-insensitive UScript keywords, source line on every
node, declaration/statement/expression coverage including class-level functions,
state-body functions and state-level code, inline enums/structs, operators,
defaultproperties (tolerant block parse, explicit truncated warning), cpptext
and preprocessor directives.

This module is the statement/expression AST source of truth for compiler step 5.
Symbol-table collection/resolution lives in build_symbol_table.py (uses this AST).
"""
from __future__ import annotations
import re, os, sys, math
from dataclasses import dataclass, field
from typing import Any, Optional

# ---------------------------------------------------------------------------
# Source decoding + lexer
# ---------------------------------------------------------------------------
def decode_uc_bytes(raw: bytes) -> str:
    if raw.startswith(b'\xff\xfe'):
        return raw[2:].decode('utf-16-le')
    if raw.startswith(b'\xfe\xff'):
        return raw[2:].decode('utf-16-be')
    return raw.decode('utf-8', errors='replace')

def read_uc(path: str) -> str:
    with open(path, 'rb') as f:
        return decode_uc_bytes(f.read())

@dataclass(slots=True)
class Token:
    kind: str       # IDENT NUMBER STRING PUNCT DIRECTIVE
    text: str
    line: int
    pos: int
    end: int

    @property
    def low(self) -> str:
        return self.text.lower()

_NUMBER_RE = re.compile(
    r'0[xX][0-9A-Fa-f]+|'
    r'(?:\d+\.\d*|\.\d+|\d+)(?:[eE][+-]?\d+)?[fF]?'
)
_IDENT_RE = re.compile(r'[A-Za-z_][A-Za-z0-9_]*')
_DIRECTIVE_RE = re.compile(
    r'#[ \t]*(?:exec|if|ifdef|ifndef|else|elif|endif|include|define|undef|pragma|error|warning)\b',
    re.I,
)
_MULTI_OPS = (
    '>>>=', '<<=', '>>=', '>>>', '**', '<<', '>>', '==', '!=', '<=', '>=',
    '&&', '||', '^^', '++', '--', '+=', '-=', '*=', '/=', '%=', '~=', '$=',
    '@=', '&=', '|=', '^=', '::', '->', '...', '..',
)

def lex(src: str) -> list[Token]:
    out: list[Token] = []
    p = 0
    n = len(src)
    line = 1
    line_has_code = False
    while p < n:
        c = src[p]
        if c == '\n':
            line += 1
            p += 1
            line_has_code = False
            continue
        if c in ' \t\r\f\v':
            p += 1
            continue
        if c == '/' and p + 1 < n and src[p + 1] == '/':
            q = src.find('\n', p + 2)
            if q < 0:
                break
            p = q
            continue
        if c == '/' and p + 1 < n and src[p + 1] == '*':
            q = src.find('*/', p + 2)
            if q < 0:
                q = n
                end = n
            else:
                end = q + 2
            seg = src[p:end]
            nl = seg.count('\n')
            if nl:
                line += nl
                tail = seg.rsplit('\n', 1)[-1]
                line_has_code = bool(tail.strip())
            p = end
            continue
        if c in ('"', "'"):
            quote = c
            q = p + 1
            while q < n:
                ch = src[q]
                if ch == '\\':
                    q += 2
                    continue
                if ch == quote:
                    q += 1
                    break
                if ch == '\n':
                    # UScript strings do not span lines; stop before newline so
                    # the diagnostic points at the exact line.
                    break
                q += 1
            out.append(Token('STRING', src[p:q], line, p, q))
            line_has_code = True
            p = q
            continue
        if c == '#' and not line_has_code:
            m = _DIRECTIVE_RE.match(src, p)
            if m:
                q = src.find('\n', p)
                if q < 0:
                    q = n
                out.append(Token('DIRECTIVE', src[p:q].strip(), line, p, q))
                line_has_code = True
                p = q
                continue
        if c.isdigit() or (c == '.' and p + 1 < n and src[p + 1].isdigit()):
            m = _NUMBER_RE.match(src, p)
            if m:
                out.append(Token('NUMBER', m.group(0), line, p, m.end()))
                line_has_code = True
                p = m.end()
                continue
        m = _IDENT_RE.match(src, p)
        if m:
            out.append(Token('IDENT', m.group(0), line, p, m.end()))
            line_has_code = True
            p = m.end()
            continue
        matched = None
        for op in _MULTI_OPS:
            if src.startswith(op, p):
                matched = op
                break
        if matched:
            out.append(Token('PUNCT', matched, line, p, p + len(matched)))
            line_has_code = True
            p += len(matched)
            continue
        # Any remaining single character (including '#' in ###Text, C++ chars
        # inside skipped cpptext, etc.).  Keeping it as PUNCT lets the parser
        # diagnose unexpected text precisely instead of failing in the lexer.
        out.append(Token('PUNCT', c, line, p, p + 1))
        line_has_code = True
        p += 1
    return out

def unquote(s: str) -> str:
    if len(s) >= 2 and s[0] == s[-1] and s[0] in ("'", '"'):
        body = s[1:-1]
        return re.sub(r'\\(.)', r'\1', body)
    return s

# ---------------------------------------------------------------------------
# AST node definitions
# ---------------------------------------------------------------------------
@dataclass(slots=True)
class TypeRef:
    kind: str = 'simple'       # simple | class | array | dotted
    name: str = ''
    line: int = 0
    parts: list[str] = field(default_factory=list)
    arg: Optional['TypeRef'] = None

    def display(self) -> str:
        if self.kind == 'class':
            return f'class<{self.arg.display() if self.arg else ""}>'
        if self.kind == 'array':
            return f'array<{self.arg.display() if self.arg else ""}>'
        if self.kind == 'dotted':
            return '.'.join(self.parts)
        return self.name

@dataclass(slots=True)
class Expr:
    kind: str
    line: int
    text: str = ''
    children: list['Expr'] = field(default_factory=list)

@dataclass(slots=True)
class Stmt:
    kind: str
    line: int
    exprs: list[Optional[Expr]] = field(default_factory=list)
    stmts: list['Stmt'] = field(default_factory=list)
    extra: dict[str, Any] = field(default_factory=dict)

@dataclass(slots=True)
class Param:
    name: str
    type: TypeRef
    modifiers: list[str] = field(default_factory=list)
    default: Optional[Expr] = None
    line: int = 0
    array_dims: list[str] = field(default_factory=list)

@dataclass(slots=True)
class VarDecl:
    name: str
    type: TypeRef
    line: int
    flags: list[str] = field(default_factory=list)
    group: str = ''
    array_dims: list[str] = field(default_factory=list)
    context: str = 'class'      # class | struct | inline_struct
    raw: str = ''

@dataclass(slots=True)
class ConstDecl:
    name: str
    line: int
    value: Optional[Expr] = None
    raw: str = ''

@dataclass(slots=True)
class EnumDecl:
    name: str
    line: int
    values: list[str] = field(default_factory=list)
    inline: bool = False
    raw: str = ''

@dataclass(slots=True)
class StructDecl:
    name: str
    line: int
    parent: str = ''
    modifiers: list[str] = field(default_factory=list)
    fields: list[VarDecl] = field(default_factory=list)
    enums: list[EnumDecl] = field(default_factory=list)
    inline: bool = False
    raw: str = ''

@dataclass(slots=True)
class FunctionDecl:
    name: str
    line: int
    decl_kind: str = 'function'   # function | event | operator | preoperator | postoperator
    ret_type: TypeRef = field(default_factory=lambda: TypeRef('simple', '', 0))
    modifiers: list[str] = field(default_factory=list)
    params: list[Param] = field(default_factory=list)
    native_index: Optional[int] = None
    precedence: Optional[int] = None
    body: list[Stmt] = field(default_factory=list)
    has_body: bool = False
    end_line: int = 0
    state_name: str = ''
    class_name: str = ''
    package: str = ''
    raw_header: str = ''
    operator_symbol: str = ''

    @property
    def is_operator(self) -> bool:
        return self.decl_kind in ('operator', 'preoperator', 'postoperator')

@dataclass(slots=True)
class IgnoreClause:
    line: int
    names: list[str] = field(default_factory=list)

@dataclass(slots=True)
class StateDecl:
    name: str
    line: int
    modifiers: list[str] = field(default_factory=list)
    parent_state: str = ''
    ignores: list[IgnoreClause] = field(default_factory=list)
    functions: list[FunctionDecl] = field(default_factory=list)
    body: list[Stmt] = field(default_factory=list)
    body_labels: list[str] = field(default_factory=list)
    end_line: int = 0

    @property
    def is_auto(self) -> bool:
        return any(m.lower() == 'auto' for m in self.modifiers)

@dataclass(slots=True)
class DefaultPropBlock:
    line: int
    entries: list[str] = field(default_factory=list)
    begin_objects: int = 0
    end_objects: int = 0
    truncated: bool = False
    warnings: list[str] = field(default_factory=list)
    max_array_paren_depth: int = 0

@dataclass(slots=True)
class DirectiveDecl:
    kind: str
    line: int
    text: str

@dataclass(slots=True)
class ClassDecl:
    name: str
    line: int
    file: str
    package: str = ''
    parent: str = ''
    within: str = ''
    modifiers: list[str] = field(default_factory=list)
    header_line: int = 0
    header_end_line: int = 0
    consts: list[ConstDecl] = field(default_factory=list)
    enums: list[EnumDecl] = field(default_factory=list)
    structs: list[StructDecl] = field(default_factory=list)
    vars: list[VarDecl] = field(default_factory=list)
    functions: list[FunctionDecl] = field(default_factory=list)
    states: list[StateDecl] = field(default_factory=list)
    defaultproperties_blocks: list[DefaultPropBlock] = field(default_factory=list)
    replication_blocks: list[tuple[int, str]] = field(default_factory=list)
    cpptext_blocks: list[tuple[int, str]] = field(default_factory=list)
    directives: list[DirectiveDecl] = field(default_factory=list)
    warnings: list[str] = field(default_factory=list)
    inline_enum_vars: list[EnumDecl] = field(default_factory=list)
    inline_struct_vars: list[StructDecl] = field(default_factory=list)

    @property
    def nonoperator_functions(self) -> list[FunctionDecl]:
        return [f for f in self.functions if not f.is_operator]

    @property
    def operator_functions(self) -> list[FunctionDecl]:
        return [f for f in self.functions if f.is_operator]

    @property
    def state_functions(self) -> list[FunctionDecl]:
        out: list[FunctionDecl] = []
        for s in self.states:
            out.extend(s.functions)
        return out

    @property
    def defaultproperties(self) -> bool:
        return bool(self.defaultproperties_blocks)

@dataclass(slots=True)
class FileAST:
    path: str
    package: str
    classes: list[ClassDecl] = field(default_factory=list)
    warnings: list[str] = field(default_factory=list)
    errors: list[str] = field(default_factory=list)

# ---------------------------------------------------------------------------
# Parser
# ---------------------------------------------------------------------------
class ParseError(SyntaxError):
    pass

FUNC_DECL_KWS = {'function', 'event', 'operator', 'preoperator', 'postoperator'}
FUNC_PREFIX_MODS = {
    'native', 'static', 'final', 'simulated', 'exec', 'singular', 'latent',
    'private', 'protected', 'abstract', 'coerce', 'iterator', 'intrinsic',
    'reliable', 'unreliable', 'public', 'defined',
}
PARAM_MODS = {'out', 'optional', 'coerce', 'skip', 'const', 'in', 'init'}
VAR_FLAGS = {
    'travel', 'transient', 'const', 'native', 'globalconfig', 'config',
    'editinline', 'export', 'noexport', 'localized', 'private', 'protected',
    'input', 'edfindable', 'editconst', 'instanced', 'deprecated', 'repnotify',
    'databinding', 'notforconsole', 'editinlinenew', 'noteditinlinenew',
    'interp', 'duplicatetransient', 'edithide', 'editfixedsize', 'noimport',
    'autocomment', 'pointer', 'weakpointer', 'serializetext', 'atomic',
    'immutable', 'transient', 'editable', 'editinlineuse', 'savegame',
    'nontransactional', 'alwaysinit', 'nativereplication', 'repnotify', 'editinlinenotify',
}
BUILTIN_TYPE_WORDS = {
    'bool', 'byte', 'int', 'float', 'string', 'name', 'class', 'array',
    'struct', 'enum', 'vector', 'rotator', 'color', 'plane', 'matrix',
    'range', 'coords', 'indexbuffer', 'pointer', 'void', 'const',
}
STATE_PREFIX_MODS = {'auto', 'simulated'}

class Parser:
    def __init__(self, src: str, toks: list[Token], path: str = '', package: str = ''):
        self.src = src
        self.toks = toks
        self.n = len(toks)
        self.i = 0
        self.path = path
        self.package = package
        self.pending_directives: list[DirectiveDecl] = []

    # ---- token helpers ----
    def eof(self) -> bool:
        return self.i >= self.n

    def peek(self, off: int = 0) -> Optional[Token]:
        j = self.i + off
        return self.toks[j] if 0 <= j < self.n else None

    def low(self, off: int = 0) -> str:
        t = self.peek(off)
        return t.low if t is not None and t.kind == 'IDENT' else ''

    def at(self, text: str) -> bool:
        t = self.peek()
        return t is not None and t.text == text

    def at_kw(self, word: str) -> bool:
        return self.low() == word

    def advance(self) -> Token:
        t = self.toks[self.i]
        self.i += 1
        return t

    def accept(self, text: str) -> Optional[Token]:
        if self.at(text):
            return self.advance()
        return None

    def accept_kw(self, word: str) -> Optional[Token]:
        if self.at_kw(word):
            return self.advance()
        return None

    def expect(self, text: str) -> Token:
        if not self.at(text):
            t = self.peek()
            self.error(f"expected {text!r}, got {t.text!r}" if t else f"expected {text!r}, got EOF", t)
        return self.advance()

    def expect_ident(self) -> Token:
        t = self.peek()
        if t is None or t.kind != 'IDENT':
            self.error(f"expected identifier, got {t.text!r}" if t else 'expected identifier, got EOF', t)
        return self.advance()

    def error(self, msg: str, tok: Optional[Token] = None):
        if tok is None:
            tok = self.peek()
        line = tok.line if tok is not None else (self.toks[-1].line if self.toks else 0)
        raise ParseError(f"{self.path}:{line}: {msg}")

    def skip_balanced(self, open_: str = '(', close_: str = ')') -> list[Token]:
        """Consume a balanced group starting at open_, returning inner tokens."""
        start = self.expect(open_)
        depth = 1
        inner: list[Token] = []
        while not self.eof():
            t = self.advance()
            if t.text == open_:
                depth += 1
                inner.append(t)
            elif t.text == close_:
                depth -= 1
                if depth == 0:
                    return inner
                inner.append(t)
            else:
                inner.append(t)
        self.error(f"unbalanced {open_!r} opened at line {start.line}", start)
        return inner

    def raw_between(self, a: Token, b: Optional[Token]) -> str:
        if b is None:
            return self.src[a.pos:]
        return self.src[a.pos:b.end]

    def extract_native_index(self, toks: list[Token]) -> Optional[int]:
        for k in range(len(toks) - 2):
            if toks[k].kind == 'IDENT' and toks[k].low == 'native' and toks[k + 1].text == '(' and toks[k + 2].kind == 'NUMBER':
                try:
                    return int(toks[k + 2].text, 0)
                except ValueError:
                    return None
        return None

    # ---- top-level file / class ----
    def parse_file(self) -> FileAST:
        ast = FileAST(self.path, self.package)
        while not self.eof():
            t = self.peek()
            if t.kind == 'DIRECTIVE':
                self.advance()
                self.pending_directives.append(DirectiveDecl('directive', t.line, t.text))
                continue
            if t.kind == 'IDENT' and t.low == 'class':
                cls = self.parse_class_header()
                if self.pending_directives:
                    cls.directives.extend(self.pending_directives)
                    self.pending_directives = []
                ast.classes.append(cls)
                if self.at('{'):
                    self.advance()
                    self.parse_class_items(cls, end_on_brace=True)
                    self.expect('}')
                else:
                    self.parse_class_items(cls, end_on_brace=False)
                # A normal class body runs to EOF; if another class follows,
                # continue the outer loop for robustness.
                continue
            # A stray top-level token after a class file: be explicit.
            self.error(f"unexpected top-level token {t.text!r}", t)
        if self.pending_directives and ast.classes:
            ast.classes[-1].directives.extend(self.pending_directives)
        ast.warnings.extend(ast.classes[0].warnings if ast.classes else [])
        return ast

    def parse_class_header(self) -> ClassDecl:
        kw = self.advance()  # class (case-insensitive)
        name_tok = self.expect_ident()
        header_toks: list[Token] = []
        start_line = kw.line
        while not self.eof() and not self.at(';') and not self.at('{'):
            if self.at('('):
                inner = self.skip_balanced()
                header_toks.extend(inner)
                continue
            header_toks.append(self.advance())
        if self.eof():
            self.error(f"class {name_tok.text} header not terminated", kw)
        end_tok = self.advance()  # ';' or '{' -- '{' is re-examined by caller? no
        # If end_tok is '{', rewind so caller sees it (parse_file checks at('{'))
        if end_tok.text == '{':
            self.i -= 1
        parent = ''
        within = ''
        mods: list[str] = []
        k = 0
        while k < len(header_toks):
            t = header_toks[k]
            if t.kind == 'IDENT' and t.low == 'extends':
                if k + 1 < len(header_toks) and header_toks[k + 1].kind == 'IDENT':
                    parent = header_toks[k + 1].text
                    k += 2
                    continue
            if t.kind == 'IDENT' and t.low == 'within':
                if k + 1 < len(header_toks) and header_toks[k + 1].kind == 'IDENT':
                    within = header_toks[k + 1].text
                    k += 2
                    continue
            if t.kind == 'IDENT':
                mods.append(t.text.lower())
            k += 1
        cls = ClassDecl(
            name=name_tok.text,
            line=kw.line,
            file=self.path,
            package=self.package,
            parent=parent,
            within=within,
            modifiers=mods,
            header_line=kw.line,
            header_end_line=header_toks[-1].line if header_toks else name_tok.line,
        )
        return cls

    def parse_class_items(self, cls: ClassDecl, end_on_brace: bool = False):
        while not self.eof():
            if end_on_brace and self.at('}'):
                return
            t = self.peek()
            if t.kind == 'DIRECTIVE':
                self.advance()
                d = DirectiveDecl('directive', t.line, t.text)
                cls.directives.append(d)
                continue
            if t.kind != 'IDENT' and t.text != ';':
                self.error(f"unexpected token {t.text!r} in class {cls.name}", t)
            if self.at(';'):
                self.advance()
                continue
            word = self.low()
            if word == 'cpptext':
                self.parse_cpptext(cls)
                continue
            if word == 'defaultproperties':
                self.parse_defaultproperties(cls)
                continue
            if word == 'replication':
                self.parse_replication(cls)
                continue
            if word == 'const':
                self.parse_const(cls)
                continue
            if word == 'enum':
                en = self.parse_enum(inline=False)
                cls.enums.append(en)
                continue
            if word == 'struct':
                st = self.parse_struct(inline=False)
                cls.structs.append(st)
                continue
            if word == 'var':
                vdecls, inline_en, inline_st = self.parse_var_statement(cls_context=cls, context='class')
                if inline_en is not None:
                    cls.enums.append(inline_en)
                    cls.inline_enum_vars.append(inline_en)
                if inline_st is not None:
                    cls.structs.append(inline_st)
                    cls.inline_struct_vars.append(inline_st)
                cls.vars.extend(vdecls)
                continue
            if self.is_state_start():
                cls.states.append(self.parse_state(cls))
                continue
            if self.looks_like_function_start():
                fn = self.parse_function(cls_name=cls.name, state_name='', cls=cls)
                cls.functions.append(fn)
                continue
            self.error(f"unexpected class member token {t.text!r} in {cls.package}.{cls.name}", t)

    def is_state_start(self) -> bool:
        k = 0
        while True:
            w = self.low(k)
            if w in STATE_PREFIX_MODS:
                k += 1
                continue
            return w == 'state'

    # ---- simple declarations ----
    def parse_const(self, cls: ClassDecl):
        kw = self.advance()
        if self.peek() is None or self.peek().kind != 'IDENT':
            self.error('const requires name', kw)
        nt = self.advance()
        val: Optional[Expr] = None
        toks: list[Token] = []
        if self.accept('='):
            try:
                val = self.parse_expr()
            except ParseError:
                val = None
            while not self.eof() and not self.at(';'):
                toks.append(self.advance())
        else:
            while not self.eof() and not self.at(';'):
                toks.append(self.advance())
        self.accept(';')
        raw = self.raw_between(kw, toks[-1] if toks else nt)
        cls.consts.append(ConstDecl(name=nt.text, line=kw.line, value=val, raw=raw))

    def parse_enum(self, inline: bool = False) -> EnumDecl:
        kw = self.advance()  # enum
        name_tok = self.expect_ident()
        values: list[str] = []
        if self.accept('{'):
            while not self.eof() and not self.at('}'):
                if self.at(','):
                    self.advance()
                    continue
                t = self.peek()
                if t.kind == 'IDENT':
                    values.append(t.text)
                    self.advance()
                    if self.at('='):
                        self.advance()
                        # explicit enum value: consume through next comma / }
                        depth = 0
                        while not self.eof():
                            if self.at('(') or self.at('[') or self.at('{'):
                                depth += 1
                            elif self.at(')') or self.at(']') or self.at('}'):
                                if depth == 0 and self.at('}'):
                                    break
                                depth -= 1
                            if depth == 0 and (self.at(',') or self.at('}')):
                                break
                            self.advance()
                    continue
                self.advance()
            self.expect('}')
        self.accept(';')
        raw = self.raw_between(kw, self.toks[self.i - 1]) if self.i > 0 else ''
        return EnumDecl(name=name_tok.text, line=kw.line, values=values, inline=inline, raw=raw)

    def parse_struct(self, inline: bool = False) -> StructDecl:
        kw = self.advance()  # struct
        mods: list[str] = []
        while self.peek() is not None and self.peek().kind == 'IDENT' and self.low() in ('native', 'export', 'atomic', 'immutable'):
            mods.append(self.advance().text.lower())
        name_tok = self.expect_ident()
        parent = ''
        header_toks: list[Token] = []
        while not self.eof() and not self.at('{') and not self.at(';'):
            t = self.advance()
            header_toks.append(t)
            if t.kind == 'IDENT' and t.low == 'extends' and self.peek() and self.peek().kind == 'IDENT':
                parent = self.advance().text
        if self.at(';'):
            # forward/prototype struct
            sem = self.advance()
            return StructDecl(name=name_tok.text, line=kw.line, parent=parent, modifiers=mods, inline=inline,
                              raw=self.raw_between(kw, sem))
        self.expect('{')
        fields: list[VarDecl] = []
        enums: list[EnumDecl] = []
        while not self.eof() and not self.at('}'):
            if self.accept(';'):
                continue
            if self.at_kw('var'):
                vds, inline_en, inline_st = self.parse_var_statement(cls_context=None, context='struct')
                if inline_en is not None:
                    enums.append(inline_en)
                if inline_st is not None:
                    # Nested inline struct field: record its fields under this
                    # struct's list but keep the class symbol too.
                    fields.extend(inline_st.fields)
                    enums.extend(inline_st.enums)
                fields.extend(vds)
                continue
            # Tolerate struct-local const/enum declarations.
            if self.at_kw('const'):
                tmp = ClassDecl(name='(struct)', line=kw.line, file=self.path)
                self.parse_const(tmp)
                continue
            if self.at_kw('enum'):
                en = self.parse_enum(inline=True)
                enums.append(en)
                continue
            if self.at_kw('struct'):
                self.parse_struct(inline=True)
                continue
            t = self.peek()
            self.error(f"unexpected token {t.text!r} in struct {name_tok.text}", t)
        end = self.expect('}')
        self.accept(';')
        return StructDecl(name=name_tok.text, line=kw.line, parent=parent, modifiers=mods, fields=fields,
                          enums=enums, inline=inline, raw=self.raw_between(kw, end))

    def parse_type_ref(self) -> TypeRef:
        t = self.expect_ident()
        low = t.low
        if low in ('class', 'array') and self.at('<'):
            self.advance()  # <
            inner = self.parse_type_ref()
            # allow nested closing > (lexer emits >> if adjacent, but source has spaces)
            if self.at('>>'):
                # split logical '>>' for nested array<class<T>>
                toks = self.peek()
                self.error('adjacent >> in nested type is not expected by corpus', toks)
            self.expect('>')
            return TypeRef(kind=low, name=low, line=t.line, arg=inner)
        parts = [t.text]
        while self.at('.') and self.peek(1) is not None and self.peek(1).kind == 'IDENT':
            self.advance()
            parts.append(self.advance().text)
        if len(parts) > 1:
            return TypeRef(kind='dotted', name='.'.join(parts), line=t.line, parts=parts)
        return TypeRef(kind='simple', name=t.text, line=t.line)

    def parse_var_statement(self, cls_context: Optional[ClassDecl], context: str):
        """Parse one var statement. Returns (declarators, inline_enum, inline_struct)."""
        kw = self.advance()  # var
        group = ''
        flags: list[str] = []
        if self.at('('):
            inner = self.skip_balanced()
            group = ' '.join(t.text for t in inner)
        while self.peek() is not None and self.peek().kind == 'IDENT' and self.low() in VAR_FLAGS:
            flags.append(self.advance().text.lower())
            # Some flags can carry an argument group, e.g. config(Foo).
            if self.at('('):
                inner = self.skip_balanced()
                flags[-1] += '(' + ''.join(t.text for t in inner) + ')'
        inline_en: Optional[EnumDecl] = None
        inline_st: Optional[StructDecl] = None
        if self.at_kw('enum'):
            inline_en = self.parse_enum(inline=True)
            typ = TypeRef(kind='simple', name=inline_en.name, line=inline_en.line)
        elif self.at_kw('struct'):
            inline_st = self.parse_struct(inline=True)
            typ = TypeRef(kind='simple', name=inline_st.name, line=inline_st.line)
        else:
            typ = self.parse_type_ref()
        # Flags accidentally placed after type are accepted (some UE2 sources
        # use e.g. `var array<int> Foo`; flags are still recorded).
        while self.peek() is not None and self.peek().kind == 'IDENT' and self.low() in VAR_FLAGS and self.low(1) not in ('',) and not self.at(','):
            nxt = self.peek(1)
            if nxt is None or nxt.kind != 'IDENT':
                break
            flags.append(self.advance().text.lower())
        out: list[VarDecl] = []
        while not self.eof() and not self.at(';') and not (context in ('struct', 'inline_struct') and self.at('}')):
            if self.at(','):
                self.advance()
                continue
            nt = self.peek()
            if nt is None or nt.kind != 'IDENT':
                self.error(f"expected variable name, got {nt.text if nt else 'EOF'!r}", nt)
            self.advance()
            dims: list[str] = []
            while self.at('['):
                inner = self.skip_balanced('[', ']')
                dims.append(''.join(t.text for t in inner))
            raw = typ.display()
            out.append(VarDecl(name=nt.text, type=typ, line=kw.line, flags=list(flags), group=group,
                               array_dims=dims, context=context, raw=raw))
            if self.at('='):
                self.advance()
                try:
                    self.parse_expr()
                except ParseError:
                    while not self.eof() and not self.at(',') and not self.at(';') and not self.at('}'):
                        self.advance()
            if self.at(','):
                self.advance()
                continue
            if self.at(';') or (context in ('struct', 'inline_struct') and self.at('}')):
                break
            # Tolerate extra array declarator keyword oddity by stopping cleanly.
            nxt = self.peek()
            self.error(f"unexpected token {nxt.text!r} in var declaration", nxt)
        if self.at(';'):
            self.advance()
        elif context == 'class':
            self.error("var declaration missing ';'")
        return out, inline_en, inline_st

    def parse_cpptext(self, cls: ClassDecl):
        kw = self.advance()  # cpptext
        # optional tokens before { (normally immediately '{')
        while not self.eof() and not self.at('{'):
            if self.at(';'):
                self.advance()
                return
            self.advance()
        if self.eof():
            self.error('cpptext missing {', kw)
        open_tok = self.advance()
        depth = 1
        last = open_tok
        while not self.eof() and depth > 0:
            t = self.advance()
            last = t
            if t.text == '{':
                depth += 1
            elif t.text == '}':
                depth -= 1
        if depth != 0:
            cls.warnings.append(f"line {kw.line}: cpptext block missing closing brace")
        raw = self.raw_between(kw, last)
        cls.cpptext_blocks.append((kw.line, raw))

    def parse_replication(self, cls: ClassDecl):
        kw = self.advance()
        while not self.eof() and not self.at('{') and not self.at(';'):
            self.advance()
        if self.at(';'):
            sem = self.advance()
            cls.replication_blocks.append((kw.line, self.raw_between(kw, sem)))
            return
        if self.eof():
            self.error('replication missing {', kw)
        open_tok = self.advance()
        depth = 1
        last = open_tok
        while not self.eof() and depth > 0:
            t = self.advance()
            last = t
            if t.text == '{':
                depth += 1
            elif t.text == '}':
                depth -= 1
        if depth != 0:
            cls.warnings.append(f"line {kw.line}: replication block missing closing brace")
        cls.replication_blocks.append((kw.line, self.raw_between(kw, last)))

    def parse_defaultproperties(self, cls: ClassDecl):
        kw = self.advance()
        while not self.eof() and not self.at('{') and not self.at(';'):
            self.advance()
        if self.at(';'):
            sem = self.advance()
            cls.defaultproperties_blocks.append(DefaultPropBlock(line=kw.line, entries=[], truncated=False))
            return
        if self.eof():
            cls.warnings.append(f"line {kw.line}: defaultproperties missing '{{'")
            cls.defaultproperties_blocks.append(DefaultPropBlock(line=kw.line, truncated=True,
                                                                  warnings=['missing opening brace']))
            return
        open_tok = self.advance()
        depth = 1
        last_tok = open_tok
        closed = False
        while not self.eof():
            t = self.advance()
            last_tok = t
            if t.text == '{':
                depth += 1
            elif t.text == '}':
                depth -= 1
                if depth == 0:
                    closed = True
                    break
        # Raw text strictly inside the block (or to EOF when truncated).
        if closed:
            inner_start = open_tok.end
            inner_end = last_tok.pos
            raw = self.src[inner_start:inner_end]
        else:
            raw = self.src[open_tok.end:]
        block = self._parse_defaultproperties_raw(raw, kw.line, truncated=not closed)
        if not closed:
            block.warnings.append(f"line {kw.line}: defaultproperties block truncated at EOF (missing '}}'); recovered leniently")
            cls.warnings.append(block.warnings[-1])
        cls.defaultproperties_blocks.append(block)

    def _parse_defaultproperties_raw(self, raw: str, line0: int, truncated: bool) -> DefaultPropBlock:
        """Tolerant line/entry scan of a defaultproperties body.

        Tracks Begin Object / End Object, quoted strings, comments, array
        parentheses depth and semicolon/line entries.  It never rejects a line;
        malformed/truncated content is counted and left in entries for audit.
        """
        entries: list[str] = []
        begin_obj = 0
        end_obj = 0
        max_paren = 0
        # Strip comments while respecting strings, preserving newlines.
        cleaned_chars: list[str] = []
        i = 0
        n = len(raw)
        in_str = ''
        while i < n:
            c = raw[i]
            if in_str:
                cleaned_chars.append(c)
                if c == '\\' and i + 1 < n:
                    cleaned_chars.append(raw[i + 1])
                    i += 2
                    continue
                if c == in_str:
                    in_str = ''
                i += 1
                continue
            if c in ("'", '"'):
                in_str = c
                cleaned_chars.append(c)
                i += 1
                continue
            if c == '/' and i + 1 < n and raw[i + 1] == '/':
                while i < n and raw[i] != '\n':
                    i += 1
                continue
            if c == '/' and i + 1 < n and raw[i + 1] == '*':
                q = raw.find('*/', i + 2)
                if q < 0:
                    i = n
                else:
                    seg = raw[i:q + 2]
                    cleaned_chars.append('\n' * seg.count('\n'))
                    i = q + 2
                continue
            cleaned_chars.append(c)
            i += 1
        cleaned = ''.join(cleaned_chars)
        # Entry scanner: combine continuation lines while paren/bracket depth > 0.
        cur = ''
        cur_line = line0
        paren_depth = 0
        bracket_depth = 0
        in_str = ''
        j = 0
        L = len(cleaned)
        while j < L:
            c = cleaned[j]
            if in_str:
                cur += c
                if c == '\\' and j + 1 < L:
                    cur += cleaned[j + 1]
                    j += 2
                    continue
                if c == in_str:
                    in_str = ''
                j += 1
                continue
            if c in ("'", '"'):
                in_str = c
                cur += c
                j += 1
                continue
            if c == '(':
                paren_depth += 1
                max_paren = max(max_paren, paren_depth)
                cur += c
                j += 1
                continue
            if c == ')':
                paren_depth = max(0, paren_depth - 1)
                cur += c
                j += 1
                continue
            if c == '[':
                bracket_depth += 1
                cur += c
                j += 1
                continue
            if c == ']':
                bracket_depth = max(0, bracket_depth - 1)
                cur += c
                j += 1
                continue
            if c in '\r\n':
                if c == '\r' and j + 1 < L and cleaned[j + 1] == '\n':
                    j += 1
                if paren_depth == 0 and bracket_depth == 0:
                    if cur.strip():
                        entries.append(cur.strip())
                    cur = ''
                else:
                    cur += ' '
                j += 1
                continue
            cur += c
            j += 1
        if cur.strip():
            entries.append(cur.strip())
        for e in entries:
            low = e.lower()
            if re.match(r'^begin\s+object\b', low):
                begin_obj += 1
            elif re.match(r'^end\s+object\b', low):
                end_obj += 1
        return DefaultPropBlock(line=line0, entries=entries, begin_objects=begin_obj,
                                end_objects=end_obj, truncated=truncated,
                                max_array_paren_depth=max_paren)

    # ---- function / operator headers ----
    def looks_like_function_start(self) -> bool:
        k = 0
        while True:
            t = self.peek(k)
            if t is None or t.kind != 'IDENT':
                return False
            w = t.low
            if w == 'native':
                k += 1
                if self.peek(k) is not None and self.peek(k).text == '(':
                    # skip balanced native(...) in lookahead
                    depth = 0
                    while True:
                        tt = self.peek(k)
                        if tt is None:
                            return False
                        if tt.text == '(':
                            depth += 1
                        elif tt.text == ')':
                            depth -= 1
                            if depth == 0:
                                k += 1
                                break
                        k += 1
                continue
            if w in FUNC_PREFIX_MODS:
                k += 1
                continue
            if w == 'event':
                nxt = self.peek(k + 1)
                if nxt is not None and nxt.kind == 'IDENT' and (nxt.low in FUNC_DECL_KWS or nxt.kind == 'IDENT'):
                    return True
                return False
            if w in FUNC_DECL_KWS:
                return True
            return False

    def _type_from_tokens(self, toks: list[Token]) -> TypeRef:
        if not toks:
            return TypeRef('simple', '', 0)
        line = toks[0].line
        # Strip stray modifier tokens if any.
        toks = [t for t in toks if not (t.kind == 'IDENT' and t.low in VAR_FLAGS and len(toks) > 1)]
        if not toks:
            return TypeRef('simple', '', line)
        pos = 0
        def parse_one(p: int) -> tuple[TypeRef, int]:
            t = toks[p]
            low = t.low
            if low in ('class', 'array') and p + 1 < len(toks) and toks[p + 1].text == '<':
                inner, q = parse_one(p + 2)
                if q < len(toks) and toks[q].text == '>':
                    q += 1
                return TypeRef(kind=low, name=low, line=t.line, arg=inner), q
            parts = [t.text]
            q = p + 1
            while q + 1 < len(toks) and toks[q].text == '.' and toks[q + 1].kind == 'IDENT':
                parts.append(toks[q + 1].text)
                q += 2
            if len(parts) > 1:
                return TypeRef('dotted', '.'.join(parts), t.line, parts), q
            return TypeRef('simple', t.text, t.line), q
        ref, _ = parse_one(pos)
        return ref

    def parse_params(self) -> list[Param]:
        self.expect('(')
        params: list[Param] = []
        if self.accept(')'):
            return params
        while not self.eof():
            start_line = self.peek().line if self.peek() else 0
            mods: list[str] = []
            while self.peek() is not None and self.peek().kind == 'IDENT' and self.low() in PARAM_MODS:
                mods.append(self.advance().text.lower())
            # A parameter can occasionally be just a type/name without a type
            # in malformed native stubs; corpus has normal typed parameters.
            if self.peek() is None:
                self.error('unexpected EOF in parameter list')
            typ = self.parse_type_ref()
            name = ''
            if self.peek() is not None and self.peek().kind == 'IDENT':
                name = self.advance().text
            dims: list[str] = []
            while self.at('['):
                inner = self.skip_balanced('[', ']')
                dims.append(''.join(t.text for t in inner))
            default: Optional[Expr] = None
            if self.accept('='):
                default = self.parse_expr()
            params.append(Param(name=name, type=typ, modifiers=mods, default=default,
                                line=start_line, array_dims=dims))
            if self.accept(','):
                continue
            if self.accept(')'):
                break
            t = self.peek()
            self.error(f"expected ',' or ')' in parameter list, got {t.text if t else 'EOF'!r}", t)
        return params

    def parse_function(self, cls_name: str, state_name: str, cls: Optional[ClassDecl] = None) -> FunctionDecl:
        start_tok = self.peek()
        start_idx = self.i
        mods: list[str] = []
        native_index: Optional[int] = None
        decl_kind = ''
        # Prefix modifiers + decl keyword.
        while not self.eof():
            t = self.peek()
            if t.kind != 'IDENT':
                break
            w = t.low
            if w == 'native':
                self.advance()
                mods.append('native')
                if self.at('('):
                    inner = self.skip_balanced()
                    if inner and inner[0].kind == 'NUMBER':
                        try:
                            native_index = int(inner[0].text, 0)
                        except ValueError:
                            pass
                continue
            if w == 'event':
                # `event function Foo` (legal UE2) vs plain `event Foo`.
                if self.low(1) == 'function':
                    self.advance()
                    mods.append('event')
                    self.advance()  # function
                    mods.append('function')
                    decl_kind = 'event'
                    break
                self.advance()
                decl_kind = 'event'
                break
            if w in FUNC_PREFIX_MODS:
                mods.append(w)
                self.advance()
                continue
            if w in FUNC_DECL_KWS:
                self.advance()
                decl_kind = w
                break
            break
        if not decl_kind:
            self.error(f"expected function/event/operator declaration at {start_tok.text!r}", start_tok)
        # Modifiers allowed between declaration keyword and the rest.
        while not self.eof() and self.peek().kind == 'IDENT':
            w = self.low()
            if w == 'native':
                self.advance()
                mods.append('native')
                if self.at('('):
                    inner = self.skip_balanced()
                    if inner and inner[0].kind == 'NUMBER':
                        try:
                            native_index = int(inner[0].text, 0)
                        except ValueError:
                            pass
                continue
            if w in FUNC_PREFIX_MODS:
                mods.append(w)
                self.advance()
                continue
            if w == 'event' and decl_kind != 'event':
                mods.append('event')
                self.advance()
                continue
            break
        precedence: Optional[int] = None
        if decl_kind == 'operator' and self.at('('):
            # operator(24): precedence paren, not parameter list.
            inner = self.skip_balanced()
            if inner and inner[0].kind == 'NUMBER':
                try:
                    precedence = int(inner[0].text, 0)
                except ValueError:
                    pass
        header_toks: list[Token] = []
        while not self.eof() and not self.at('(') and not self.at(';') and not self.at('{'):
            if self.low() == 'native' and self.peek(1) is not None and self.peek(1).text == '(':
                mods.append('native')
                native_tok = self.advance()
                inner = self.skip_balanced()
                header_toks.append(native_tok)
                if inner and inner[0].kind == 'NUMBER':
                    try:
                        native_index = int(inner[0].text, 0)
                    except ValueError:
                        pass
                continue
            header_toks.append(self.advance())
        if self.at(';') or self.at('{') or self.eof():
            # Function declaration without a parameter list is not expected,
            # but handle it as an empty parameter list for resilience.
            params: list[Param] = []
        else:
            params = self.parse_params()
        # Header tail (modifiers after params, e.g. `native(123);`).
        tail_start = self.i
        tail_toks: list[Token] = []
        while not self.eof() and not self.at('{') and not self.at(';'):
            t = self.advance()
            tail_toks.append(t)
        if native_index is None:
            native_index = self.extract_native_index(header_toks + tail_toks)
        op_symbol = ''
        if decl_kind in ('operator', 'preoperator', 'postoperator'):
            if header_toks:
                op_symbol = header_toks[-1].text
                ret_toks = header_toks[:-1]
            else:
                ret_toks = []
            name = op_symbol
        else:
            if header_toks:
                # Function name is the last IDENT token; preceding tokens are
                # the return type (empty means void).
                last_ident_idx = max((k for k, t in enumerate(header_toks) if t.kind == 'IDENT'), default=-1)
                if last_ident_idx >= 0:
                    name = header_toks[last_ident_idx].text
                    ret_toks = header_toks[:last_ident_idx]
                else:
                    name = ''
                    ret_toks = header_toks
            else:
                name = ''
                ret_toks = []
        ret_type = self._type_from_tokens(ret_toks)
        if not ret_type.name and header_toks:
            ret_type = TypeRef('simple', '', start_tok.line)
        body: list[Stmt] = []
        has_body = False
        end_line = tail_toks[-1].line if tail_toks else (self.toks[self.i - 1].line if self.i > 0 else start_tok.line)
        header_end_tok = self.toks[self.i - 1] if self.i > 0 else start_tok
        raw_header = self.raw_between(start_tok, header_end_tok)
        if self.at('{'):
            body, end_line = self.parse_block()
            has_body = True
        elif self.at(';'):
            sem = self.advance()
            end_line = sem.line
        else:
            t = self.peek()
            self.error(f"expected '{{' or ';' after function header {name}, got {t.text if t else 'EOF'!r}", t)
        return FunctionDecl(
            name=name, line=start_tok.line, decl_kind=decl_kind, ret_type=ret_type,
            modifiers=mods, params=params, native_index=native_index, precedence=precedence,
            body=body, has_body=has_body, end_line=end_line, state_name=state_name,
            class_name=cls_name, package=self.package, raw_header=raw_header,
            operator_symbol=op_symbol,
        )

    # ---- state declarations ----
    def parse_state(self, cls: ClassDecl) -> StateDecl:
        start_tok = self.peek()
        mods: list[str] = []
        while self.peek() is not None and self.low() in STATE_PREFIX_MODS:
            mods.append(self.advance().text.lower())
        kw = self.advance()  # state
        if self.at('('):
            inner = self.skip_balanced()
            if not inner:
                mods.append('state()')
        if self.peek() is None or self.peek().kind != 'IDENT':
            self.error('state requires a name', kw)
        name_tok = self.advance()
        parent_state = ''
        while not self.eof() and not self.at('{') and not self.at(';'):
            t = self.peek()
            if t.kind == 'IDENT' and t.low == 'extends':
                self.advance()
                if self.peek() is not None and self.peek().kind == 'IDENT':
                    parent_state = self.advance().text
                continue
            if t.kind == 'IDENT':
                mods.append(self.advance().text.lower())
                continue
            self.advance()
        st = StateDecl(name=name_tok.text, line=kw.line, modifiers=mods, parent_state=parent_state)
        if self.at(';'):
            sem = self.advance()
            st.end_line = sem.line
            return st
        if self.eof():
            self.error(f"state {name_tok.text} missing '{{'", kw)
        self.expect('{')
        while not self.eof() and not self.at('}'):
            if self.at(';'):
                self.advance()
                continue
            if self.at_kw('ignores'):
                ig = self.advance()
                names: list[str] = []
                while not self.eof() and not self.at(';'):
                    if self.at(','):
                        self.advance()
                        continue
                    if self.peek().kind == 'IDENT':
                        names.append(self.advance().text)
                    else:
                        self.error(f"unexpected token in ignores: {self.peek().text!r}")
                self.accept(';')
                st.ignores.append(IgnoreClause(line=ig.line, names=names))
                continue
            if self.is_state_start():
                # Nested state is not legal in UScript; fail explicitly.
                self.error('nested state declaration')
            if self.looks_like_function_start():
                fn = self.parse_function(cls_name=cls.name, state_name=st.name, cls=cls)
                st.functions.append(fn)
                continue
            st_stmt = self.parse_statement()
            if st_stmt.kind == 'label':
                st.body_labels.append(st_stmt.extra['name'])
            st.body.append(st_stmt)
        end = self.expect('}')
        st.end_line = end.line
        return st

    # ---- statements ----
    def parse_block(self) -> tuple[list[Stmt], int]:
        open_tok = self.expect('{')
        stmts: list[Stmt] = []
        while not self.eof() and not self.at('}'):
            stmts.append(self.parse_statement())
        if self.eof():
            self.error(f"unbalanced '{{' from line {open_tok.line}", open_tok)
        close = self.expect('}')
        return stmts, close.line

    def parse_paren_expr(self) -> Expr:
        self.expect('(')
        e = self.parse_expr()
        self.expect(')')
        return e

    def parse_statement(self) -> Stmt:
        t = self.peek()
        if t is None:
            self.error('unexpected EOF while parsing statement')
        line = t.line
        if self.at(';'):
            self.advance()
            return Stmt('empty', line)
        if self.at('{'):
            body, end = self.parse_block()
            return Stmt('block', line, stmts=body, extra={'end_line': end})
        if t.kind != 'IDENT':
            expr = self.parse_expr()
            self.expect(';')
            return Stmt('expr', line, exprs=[expr])
        w = t.low
        if w == 'if':
            self.advance()
            cond = self.parse_paren_expr()
            then_s = self.parse_statement()
            else_s = None
            if self.accept_kw('else'):
                else_s = self.parse_statement()
            stmts = [then_s] + ([else_s] if else_s is not None else [])
            return Stmt('if', line, exprs=[cond], stmts=stmts, extra={'has_else': else_s is not None})
        if w == 'while':
            self.advance()
            cond = self.parse_paren_expr()
            body = self.parse_statement()
            return Stmt('while', line, exprs=[cond], stmts=[body])
        if w == 'do':
            self.advance()
            body = self.parse_statement()
            if not self.at_kw('until'):
                self.error("do statement requires 'until'")
            self.advance()
            cond = self.parse_paren_expr()
            self.accept(';')
            return Stmt('do', line, exprs=[cond], stmts=[body])
        if w == 'for':
            self.advance()
            self.expect('(')
            init: Optional[Expr] = None
            cond: Optional[Expr] = None
            step: Optional[Expr] = None
            if not self.at(';'):
                init = self.parse_expr()
            self.expect(';')
            if not self.at(';'):
                cond = self.parse_expr()
            self.expect(';')
            if not self.at(')'):
                step = self.parse_expr()
            self.expect(')')
            body = self.parse_statement()
            return Stmt('for', line, exprs=[init, cond, step], stmts=[body])
        if w == 'foreach':
            self.advance()
            iterator = self.parse_expr()
            body = self.parse_statement()
            return Stmt('foreach', line, exprs=[iterator], stmts=[body])
        if w == 'switch':
            self.advance()
            val = self.parse_paren_expr()
            self.expect('{')
            body: list[Stmt] = []
            while not self.eof() and not self.at('}'):
                if self.at_kw('case'):
                    ckw = self.advance()
                    vals: list[Expr] = []
                    if not self.at(':'):
                        vals.append(self.parse_expr())
                        while self.accept(','):
                            vals.append(self.parse_expr())
                    self.expect(':')
                    body.append(Stmt('case', ckw.line, exprs=vals))
                    continue
                if self.at_kw('default') and self.peek(1) is not None and self.peek(1).text == ':':
                    dkw = self.advance()
                    self.advance()
                    body.append(Stmt('default', dkw.line))
                    continue
                body.append(self.parse_statement())
            self.expect('}')
            return Stmt('switch', line, exprs=[val], stmts=body)
        if w == 'return':
            self.advance()
            val = None
            if not self.at(';'):
                val = self.parse_expr()
            self.expect(';')
            return Stmt('return', line, exprs=[val])
        if w in ('break', 'continue'):
            self.advance()
            self.expect(';')
            return Stmt(w, line)
        if w == 'stop' and self.peek(1) is not None and self.peek(1).text == ';':
            self.advance()
            self.advance()
            return Stmt('stop', line)
        if w == 'goto':
            self.advance()
            if self.at('('):
                self.advance()
                target = self.parse_expr()
                self.expect(')')
            else:
                target = self.parse_expr()
            self.expect(';')
            return Stmt('goto', line, exprs=[target])
        if w == 'assert' and self.peek(1) is not None and self.peek(1).text == '(':
            self.advance()
            cond = self.parse_paren_expr()
            self.expect(';')
            return Stmt('assert', line, exprs=[cond])
        if w == 'const':
            self.advance()
            nt = self.expect_ident()
            val = None
            if self.accept('='):
                val = self.parse_expr()
            self.expect(';')
            return Stmt('local_const', line, exprs=[val], extra={'name': nt.text})
        if w == 'local':
            self.advance()
            flags: list[str] = []
            while self.peek() is not None and self.peek().kind == 'IDENT' and self.low() in VAR_FLAGS:
                flags.append(self.advance().text.lower())
            typ = self.parse_type_ref()
            decls: list[VarDecl] = []
            while not self.eof() and not self.at(';'):
                if self.accept(','):
                    continue
                nt = self.expect_ident()
                dims: list[str] = []
                while self.at('['):
                    inner = self.skip_balanced('[', ']')
                    dims.append(''.join(x.text for x in inner))
                if self.at('='):
                    self.advance()
                    self.parse_expr()
                decls.append(VarDecl(name=nt.text, type=typ, line=nt.line, flags=list(flags),
                                     array_dims=dims, context='local', raw=typ.display()))
                if not self.at(','):
                    break
            self.expect(';')
            return Stmt('local', line, extra={'decls': decls})
        # Label statement: IDENT followed directly by ':' (switch labels were
        # consumed above).
        if t.kind == 'IDENT' and self.peek(1) is not None and self.peek(1).text == ':':
            self.advance()
            self.advance()
            return Stmt('label', line, extra={'name': t.text})
        # Expression statement.
        expr = self.parse_expr()
        self.expect(';')
        return Stmt('expr', line, exprs=[expr])

    # ---- expressions ----
    # UE2 operator precedence numbers increase for looser binding (Core.Object.uc
    # operator(N)); Pratt priority below is the inverse: higher = tighter binding.
    # `~=` is the approximate/ignore-case equality operator(24), NOT an assignment.
    BINARY_PREC: dict[str, tuple[int, bool]] = {
        '=': (1, True), '+=': (1, True), '-=': (1, True), '*=': (1, True),
        '/=': (1, True), '%=': (1, True), '$=': (1, True),
        '@=': (1, True), '&=': (1, True), '|=': (1, True), '^=': (1, True),
        '<<=': (1, True), '>>=': (1, True), '>>>=': (1, True),
        '$': (3, False), '@': (3, False),
        '||': (5, False),
        '&&': (7, False), '^^': (7, False),
        '|': (9, False), '^': (9, False), '&': (9, False),
        '!=': (11, False),
        '==': (13, False), '<': (13, False), '>': (13, False), '<=': (13, False),
        '>=': (13, False), '~=': (13, False), 'clockwisefrom': (13, False),
        '<<': (15, False), '>>': (15, False), '>>>': (15, False),
        '+': (17, False), '-': (17, False),
        '%': (19, False),
        '*': (21, False), '/': (21, False), 'dot': (21, False), 'cross': (21, False),
        '**': (25, True),
    }
    ASSIGN_OPS = {'=', '+=', '-=', '*=', '/=', '%=', '$=', '@=', '&=', '|=', '^=', '<<=', '>>=', '>>>='}
    PREFIX_OPS = {'!', '~', '-', '+', '++', '--'}

    def _binary_op_info(self, t: Token) -> Optional[tuple[str, int, bool]]:
        if t.kind == 'PUNCT':
            key = t.text
        elif t.kind == 'IDENT':
            key = t.low
        else:
            return None
        info = self.BINARY_PREC.get(key)
        if info is None:
            return None
        prec, right_assoc = info
        return key, prec, right_assoc

    def parse_expr(self, min_prec: int = 1) -> Expr:
        left = self.parse_unary()
        while not self.eof():
            t = self.peek()
            # Ternary (not present in corpus, supported for completeness).
            if min_prec <= 2 and t.text == '?':
                self.advance()
                then_e = self.parse_expr(1)
                self.expect(':')
                else_e = self.parse_expr(2)
                left = Expr('ternary', t.line, children=[left, then_e, else_e])
                continue
            info = self._binary_op_info(t)
            if info is None:
                break
            key, prec, right_assoc = info
            if prec < min_prec:
                break
            self.advance()
            rhs = self.parse_expr(prec if right_assoc else prec + 1)
            kind = 'assign' if key in self.ASSIGN_OPS else 'binary'
            left = Expr(kind, t.line, text=key, children=[left, rhs])
        return left

    def parse_unary(self) -> Expr:
        t = self.peek()
        if t is None:
            self.error('unexpected EOF in expression')
        if t.text in self.PREFIX_OPS:
            self.advance()
            operand = self.parse_unary()
            return Expr('unary', t.line, text=t.text, children=[operand])
        if t.kind == 'IDENT' and t.low == 'not':
            self.advance()
            operand = self.parse_unary()
            return Expr('unary', t.line, text='not', children=[operand])
        if t.kind == 'IDENT' and t.low == 'new':
            return self.parse_postfix(self.parse_new())
        primary = self.parse_primary()
        return self.parse_postfix(primary)

    def parse_new(self) -> Expr:
        kw = self.advance()  # new
        args: list[Expr] = []
        if self.at('('):
            self.advance()
            if not self.at(')'):
                while not self.eof():
                    if self.at(',') or self.at(')'):
                        args.append(Expr('empty_arg', kw.line))
                    else:
                        args.append(self.parse_expr())
                    if self.accept(','):
                        continue
                    break
            self.expect(')')
        # Target: class literal or identifier/dotted type.
        if self.at_kw('class') and self.peek(1) is not None and self.peek(1).kind == 'STRING':
            ct = self.advance()
            st = self.advance()
            target = Expr('class_literal', ct.line, text=unquote(st.text))
        else:
            nt = self.expect_ident()
            parts = [nt.text]
            while self.at('.') and self.peek(1) is not None and self.peek(1).kind == 'IDENT':
                self.advance()
                parts.append(self.advance().text)
            target = Expr('ident', nt.line, text='.'.join(parts))
        return Expr('new', kw.line, children=[target] + args)

    def parse_primary(self) -> Expr:
        t = self.peek()
        if t is None:
            self.error('unexpected EOF in expression')
        if t.kind == 'NUMBER':
            self.advance()
            return Expr('number', t.line, text=t.text)
        if t.kind == 'STRING':
            self.advance()
            return Expr('string', t.line, text=t.text)
        if t.kind == 'IDENT':
            w = t.low
            if w == 'class' and self.peek(1) is not None and self.peek(1).kind == 'STRING':
                self.advance()
                st = self.advance()
                return Expr('class_literal', t.line, text=unquote(st.text))
            if self.peek(1) is not None and self.peek(1).kind == 'STRING':
                # Typed object literal: Texture'MouseCursor', Sound'...',
                # StaticMesh'...', etc.
                self.advance()
                st = self.advance()
                return Expr('typed_literal', t.line, text=t.text,
                            children=[Expr('string', st.line, text=st.text)])
            if w in ('true', 'false'):
                self.advance()
                return Expr('bool', t.line, text=w)
            if w == 'none':
                self.advance()
                return Expr('none', t.line, text='None')
            if w in ('self', 'super', 'global', 'default'):
                self.advance()
                return Expr(w, t.line, text=w)
            self.advance()
            return Expr('ident', t.line, text=t.text)
        if t.text == '(':
            self.advance()
            e = self.parse_expr()
            self.expect(')')
            return Expr('paren', t.line, children=[e])
        self.error(f"unexpected token {t.text!r} in expression", t)
        return Expr('error', t.line)

    def parse_postfix(self, expr: Expr) -> Expr:
        while not self.eof():
            t = self.peek()
            if t.text == '(':
                self.advance()
                args: list[Expr] = []
                if not self.at(')'):
                    while not self.eof():
                        if self.at(',') or self.at(')'):
                            args.append(Expr('empty_arg', t.line))
                        else:
                            args.append(self.parse_expr())
                        if self.accept(','):
                            continue
                        break
                self.expect(')')
                expr = Expr('call', t.line, children=[expr] + args)
                continue
            if t.text == '[':
                self.advance()
                idx = self.parse_expr()
                self.expect(']')
                expr = Expr('index', t.line, children=[expr, idx])
                continue
            if t.text == '.':
                self.advance()
                mt = self.peek()
                if mt is None or mt.kind != 'IDENT':
                    self.error('expected member name after .', mt)
                self.advance()
                expr = Expr('member', t.line, text=mt.text, children=[expr])
                continue
            if t.text in ('++', '--'):
                self.advance()
                expr = Expr('postfix', t.line, text=t.text, children=[expr])
                continue
            break
        return expr

# ---------------------------------------------------------------------------
# Public parse entry points
# ---------------------------------------------------------------------------
def parse_source(src: str, path: str = '', package: str = '') -> FileAST:
    toks = lex(src)
    p = Parser(src, toks, path, package)
    return p.parse_file()

def parse_file(path: str, package: str = '') -> FileAST:
    src = read_uc(path)
    if not package:
        parts = os.path.normpath(path).split(os.sep)
        for k in range(len(parts) - 2, -1, -1):
            if parts[k] == 'rebuild':
                continue
            if k + 1 < len(parts) and parts[k + 1] == 'Classes':
                package = parts[k]
                break
    try:
        return parse_source(src, path, package)
    except ParseError as ex:
        ast = FileAST(path=path, package=package)
        ast.errors.append(str(ex))
        return ast
