#!/usr/bin/env python3
"""Stage 0D-2A — regression test for the class-scope boundary defect.

Purpose
-------
Pin down, in isolation, the defect found in `pilot_var_parser.find_class_body_end()`
while auditing Batch 01, and lock in the required behaviour before any repair
of the production parser is attempted.

The defect
----------
`analyse_file()` bounds the parse region with

    body_start = find_class_body_end(masked, cls_m.end())
    hi = min(defaultproperties_offset, body_start)

`find_class_body_end()` assumes the class declaration owns a `{ ... }` body and
returns the offset of the matching `}`. UnrealScript class declarations in this
corpus are **brace-less** and end at `;`:

    class Actor extends Object
        abstract
        native
        nativereplication;

With no class brace, the function instead finds the **first `{` that follows
the declaration** — the body of an inner `enum`, `struct`, function, state or
event — and returns *that* block's closing brace. Everything between that brace
and `defaultproperties` is then excluded from parsing, so class-scope `var`
declarations after the first inner block are silently dropped.

Fixtures
--------
The two fixtures below are reduced from real source, preserving the exact
syntactic shapes that trigger the bug:

  * `ACTOR_FIXTURE`  — brace-less multi-line class header, an `enum { ... }`
    block inside a `var(...)` declaration, then class-scope `var` statements,
    then an inner `function { ... }` block, then more class-scope `var`s.
    Reduced from `ref/v1407-stp/Engine/Classes/Actor.uc` (class header lines
    18-21, enum block 75-92, `var ENetRole Role;` line 102).
  * `CASHIER_FIXTURE` — brace-less single-line class header, class-scope vars,
    then a `function Possess(Pawn aPawn) { ... }` block whose `local` variable
    must never be treated as a property.
    Reduced from `ref/v1407-stp/AIPack/Classes/CashierController.uc`
    (class line 29, vars 34-56, function block 70-81).

No production file is imported or modified. The reference tree is not read.
Run:  python3 analysis/phase2d/property_recovery/stage0d/26_parser_scope_regression_test.py
"""

import os
import re
import sys
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "tools", "phase2d"))

import pilot_var_parser as P  # noqa: E402  (read-only use; not modified)


# --------------------------------------------------------------------------
# Fixtures derived from actual source syntax (CRLF normalised to LF)
# --------------------------------------------------------------------------
ACTOR_FIXTURE = """\
// Reduced from ref/v1407-stp/Engine/Classes/Actor.uc
class Actor extends Object
\tabstract
\tnative
\tnativereplication;

// A var(...) declaration whose initialiser is an enum block. The opening
// brace here is what find_class_body_end() mistakenly treats as the class body.
var(Movement) const enum EPhysics
{
\tPHYS_None,
\tPHYS_Walking,
\tPHYS_Falling,
\tPHYS_Swimming
} Physics;

var ENetRole Role;
var ENetRole RemoteRole;

function bool IsPhysicsVolume()
{
\tlocal int notAProperty;
\treturn false;
}

var float DrawScale;
var vector Location;

defaultproperties
{
    DrawScale=1.0
    Physics=PHYS_Walking
}
"""

CASHIER_FIXTURE = """\
// Reduced from ref/v1407-stp/AIPack/Classes/CashierController.uc
class CashierController extends BystanderController;

var Name QPointTag;
var P2MocapPawn CustomerPawn;
var bool bResetInterests;

function Possess(Pawn aPawn)
{
\tlocal FPSPawn usepawn;

\tusepawn = FPSPawn(aPawn);
\tSuper.Possess(aPawn);
}

var float CustomerDoesntBuy;
var float DudeGetsMad;

defaultproperties
{
    bResetInterests=false
}
"""

# The `var(...) enum EPhysics { ... } Physics;` statement is a *different* known
# limitation: an inline enum body inside a declaration. Both the old importer and
# the Stage 0C parser report it UNPARSED and recover no name from it, so
# `Physics` is deliberately NOT expected here. It is asserted separately below.
EXPECTED = {
    "Actor": ["Role", "RemoteRole", "DrawScale", "Location"],
    "CashierController": ["QPointTag", "CustomerPawn", "bResetInterests",
                          "CustomerDoesntBuy", "DudeGetsMad"],
}

# Names that live strictly after the defective boundary in each fixture.
AFTER_BOUNDARY = {"Actor": ["DrawScale", "Location"],
                  "CashierController": ["CustomerDoesntBuy", "DudeGetsMad"]}


def class_scope_vars(src):
    """Ground-truth extractor, independent of `find_class_body_end`.

    Walks the text up to `defaultproperties` and accepts a `var` statement
    only when it terminates at brace depth 0, so members of inner
    struct/enum/function/state bodies are excluded.
    """
    masked = P.mask_comments(src)
    dp = P.find_defaultproperties(masked)
    depth = 0
    start = 0
    names = []
    i = 0
    while i < dp:
        ch = masked[i]
        if ch == "{":
            depth += 1
            if depth == 1:
                # entering a top-level block (struct/enum/function/state body):
                # its contents are never class-scope declarations, so the next
                # statement candidate begins after the block closes.
                start = i + 1
        elif ch == "}":
            depth = max(0, depth - 1)
            if depth == 0:
                start = i + 1
        elif ch == ";" and depth == 0:
            seg_masked = masked[start:i + 1]
            if re.match(r"^\s*var\b", seg_masked.strip(), re.I):
                rec = P.parse_var_statement(src[start:i + 1], seg_masked)
                if rec and rec["status"] == "PARSED":
                    names.extend(rec["names"])
            start = i + 1
        i += 1
    return names


def _decl_offset(src, name):
    """Offset of the `var ... <name>;` declaration for `name`."""
    m = re.search(r"\bvar\b[^;{}]*\b" + re.escape(name) + r"\b\s*(?:\[[^\]]*\])?\s*;", src)
    return m.start() if m else len(src) + 1


def defective_hi(src, cls):
    """Reproduce exactly what `analyse_file()` computes as its upper bound.

    Returns (hi, defaultproperties_offset, raw_class_body_end).
    """
    masked = P.mask_comments(src)
    dp = P.find_defaultproperties(masked)
    m = re.search(r"\bclass\s+" + re.escape(cls) + r"\b", masked, re.I)
    if not m:
        return dp, dp, None
    body_end = P.find_class_body_end(masked, m.end())
    return min(dp, body_end), dp, body_end


class TestBraceLessHeader(unittest.TestCase):
    """A brace-less class header must not been mistaken for a braced body."""

    def test_header_terminates_at_semicolon_before_any_brace(self):
        for src, cls in ((ACTOR_FIXTURE, "Actor"),
                         (CASHIER_FIXTURE, "CashierController")):
            masked = P.mask_comments(src)
            m = re.search(r"\bclass\s+" + re.escape(cls) + r"\b", masked, re.I)
            self.assertIsNotNone(m, f"class {cls} not found in fixture")
            semi = masked.find(";", m.end())
            first_brace = masked.find("{", m.end())
            self.assertLess(semi, first_brace,
                            f"{cls}: ';' should terminate the header before any '{{'")

    def test_first_brace_belongs_to_an_inner_block(self):
        """The first post-header '{' opens an enum/function, never the class."""
        src = ACTOR_FIXTURE
        masked = P.mask_comments(src)
        m = re.search(r"\bclass\s+Actor\b", masked, re.I)
        first_brace = masked.find("{", m.end())
        preceding = masked[m.end():first_brace]
        self.assertRegex(preceding, r"\benum\b",
                         "Actor fixture: first brace should follow an enum declaration")

        src = CASHIER_FIXTURE
        masked = P.mask_comments(src)
        m = re.search(r"\bclass\s+CashierController\b", masked, re.I)
        first_brace = masked.find("{", m.end())
        preceding = masked[m.end():first_brace]
        self.assertRegex(preceding, r"\bfunction\b",
                         "Cashier fixture: first brace should follow a function declaration")


class TestRequiredScope(unittest.TestCase):
    """Required behaviour: inner blocks must not truncate the class scope."""

    def test_all_class_scope_declarations_are_recovered(self):
        for src, cls in ((ACTOR_FIXTURE, "Actor"),
                         (CASHIER_FIXTURE, "CashierController")):
            self.assertEqual(class_scope_vars(src), EXPECTED[cls],
                             f"{cls}: full class scope not recovered")

    def test_declarations_after_inner_blocks_remain_in_scope(self):
        """Declarations placed after an inner enum/function block stay in scope."""
        for src, cls in ((ACTOR_FIXTURE, "Actor"),
                         (CASHIER_FIXTURE, "CashierController")):
            truth = class_scope_vars(src)
            for name in AFTER_BOUNDARY[cls]:
                self.assertIn(name, truth,
                              f"{cls}: {name} missing from ground-truth scope")

    def test_parsing_stops_at_defaultproperties(self):
        """Nothing at or after defaultproperties may be treated as a declaration."""
        for src, cls in ((ACTOR_FIXTURE, "Actor"),
                         (CASHIER_FIXTURE, "CashierController")):
            masked = P.mask_comments(src)
            dp = P.find_defaultproperties(masked)
            self.assertNotEqual(dp, len(masked),
                                f"{cls}: fixture must actually contain defaultproperties")
            self.assertEqual(masked.count("var", dp, len(masked)), 0,
                             f"{cls}: no 'var' token may follow defaultproperties")

    def test_function_locals_are_not_properties(self):
        truth = class_scope_vars(CASHIER_FIXTURE)
        self.assertNotIn("usepawn", truth)

    def test_enum_members_are_not_properties(self):
        truth = class_scope_vars(ACTOR_FIXTURE)
        for member in ("PHYS_None", "PHYS_Walking", "PHYS_Falling", "PHYS_Swimming"):
            self.assertNotIn(member, truth, "enum constant leaked as a property name")

    def test_inline_enum_declaration_is_unparsed_not_guessed(self):
        """A `var(...) enum E { ... } Name;` statement must be UNPARSED, with raw kept.

        This is the second, independent limitation surfaced by the fixture. It is
        recorded rather than fixed: the parser must never guess a name for it.
        """
        masked = P.mask_comments(ACTOR_FIXTURE)
        dp = P.find_defaultproperties(masked)
        enum_stmts = []
        for lo, hi, _ in P.split_statements(masked, 0, dp):
            seg = masked[lo:hi]
            if re.match(r"^\s*var\b", seg.strip(), re.I) and "enum" in seg:
                enum_stmts.append((lo, hi, seg))
        self.assertEqual(len(enum_stmts), 1, "fixture should contain one inline-enum var")
        lo, hi, seg = enum_stmts[0]
        rec = P.parse_var_statement(ACTOR_FIXTURE[lo:hi], seg)
        self.assertIsNotNone(rec)
        self.assertEqual(rec["status"], "UNPARSED",
                         "inline enum body must not be silently parsed")
        self.assertEqual(rec["names"], [], "no name may be invented")
        self.assertIn("reason", rec)  # raw text retained by the caller


class TestDefectIsMaterial(unittest.TestCase):
    """The defect must be demonstrated, not merely described."""

    def test_boundary_lands_inside_the_class_scope(self):
        for src, cls in ((ACTOR_FIXTURE, "Actor"),
                         (CASHIER_FIXTURE, "CashierController")):
            hi, dp, body_end = defective_hi(src, cls)
            self.assertLess(hi, dp,
                            f"{cls}: expected truncation (hi < defaultproperties)")
            self.assertIsNotNone(body_end)

    def test_affected_declarations_lie_beyond_the_boundary(self):
        for src, cls in ((ACTOR_FIXTURE, "Actor"),
                         (CASHIER_FIXTURE, "CashierController")):
            hi, dp, _ = defective_hi(src, cls)
            for name in AFTER_BOUNDARY[cls]:
                offset = src.index(name)
                self.assertGreater(offset, hi,
                                   f"{cls}: {name} should be beyond the truncated boundary")
                self.assertLess(offset, dp,
                                f"{cls}: {name} should be before defaultproperties")

    def test_current_parser_undercount_on_fixtures(self):
        """Documents the present defect as a quantified failing behaviour.

        Asserted so the suite records the exact loss. When the production
        parser is repaired this assertion should be inverted, not deleted.
        """
        observed = {}
        for src, cls in ((ACTOR_FIXTURE, "Actor"),
                         (CASHIER_FIXTURE, "CashierController")):
            hi, _, _ = defective_hi(src, cls)
            truth = class_scope_vars(src)
            kept = [n for n in truth if src.index("var ") < hi and
                    _decl_offset(src, n) < hi]
            observed[cls] = (len(kept), len(truth))
        # Actor: 0 of 4 kept (Role/RemoteRole/DrawScale/Location are all after
        # the enum block). Cashier: 3 of 5 kept (the two tail vars are lost).
        self.assertEqual(observed, {"Actor": (0, 4), "CashierController": (3, 5)},
                         "documented truncation ratios changed")


if __name__ == "__main__":
    print(f"parser under test : {P.__file__}")
    print(f"parser size       : {os.path.getsize(P.__file__)} bytes")
    print()
    unittest.main(verbosity=2)
