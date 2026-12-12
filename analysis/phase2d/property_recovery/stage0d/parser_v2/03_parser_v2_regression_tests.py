#!/usr/bin/env python3
"""
Regression test suite for Parser V2 (pilot_var_parser_v2.py).

Test Groups:
  Test Group A — Actor.uc source fixtures & structural tests
  Test Group B — CashierController.uc source fixtures & structural tests
  Test Group C — Old parser comment defect fixture (CustomerPawn)
  Test Group D — Multi-name and empty edit-group declarations
  Test Group E — Encoding audit on the 18 UTF-16 files & sample files
  Test Group F — General structural tests (braces in comments/strings, etc.)

Module location:
  analysis/phase2d/property_recovery/stage0d/parser_v2/03_parser_v2_regression_tests.py

Run:
  python3 analysis/phase2d/property_recovery/stage0d/parser_v2/03_parser_v2_regression_tests.py
"""

import os
import sys
import unittest
import csv

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", "..", ".."))
sys.path.insert(0, HERE)

import pilot_var_parser_v2 as P2  # noqa: E402


# --------------------------------------------------------------------------
# Fixtures derived from actual source syntax (CRLF normalised to LF)
# --------------------------------------------------------------------------

ACTOR_FIXTURE = """\
// Reduced from ref/v1407-stp/Engine/Classes/Actor.uc
class Actor extends Object
\tabstract
\tnative
\tnativereplication;

// A var(...) declaration whose type is an inline enum block.
var(Movement) const enum EPhysics
{
\tPHYS_None,
\tPHYS_Walking,
\tPHYS_Falling,
\tPHYS_Swimming
} Physics;

// Standalone enum declaration (not a var statement)
enum ENetRole
{
\tROLE_None,
\tROLE_DumbProxy,
\tROLE_SimulatedProxy,
\tROLE_AutonomousProxy,
\tROLE_Authority,
};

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
    Role=ROLE_Authority
}
"""

CASHIER_FIXTURE = """\
// Reduced from ref/v1407-stp/AIPack/Classes/CashierController.uc
class CashierController extends BystanderController;

var Name QPointTag;
var P2MocapPawn CustomerPawn; // Interest pawn ... interestpawn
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
    CustomerDoesntBuy=0.1
}
"""


class TestGroupA_Actor(unittest.TestCase):
    """Test group A — Actor.uc fixture assertions."""

    def setUp(self):
        self.tmp_path = "/tmp/test_actor_fixture.uc"
        with open(self.tmp_path, "w") as f:
            f.write(ACTOR_FIXTURE)

    def tearDown(self):
        if os.path.exists(self.tmp_path):
            os.remove(self.tmp_path)

    def test_first_inner_enum_brace_is_not_class_body_end(self):
        res = P2.analyse_file(self.tmp_path, "Actor")
        self.assertTrue(res["class_found"], "Actor class declaration should be found")
        # Boundary hi should be at or near defaultproperties, not at line 92 (offset ~300)
        dp_offset = res["dp_offset"]
        hi = res["hi"]
        self.assertGreater(hi, 300, "Parse boundary must extend past the inline enum block")
        self.assertEqual(hi, dp_offset, "Parse boundary for brace-less class must stop at defaultproperties")

    def test_role_recovered_as_direct_class_property(self):
        res = P2.analyse_file(self.tmp_path, "Actor")
        all_names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                all_names.update(s.get("names", []))
        self.assertIn("Role", all_names, "Role must be recovered as a class property")
        self.assertIn("RemoteRole", all_names, "RemoteRole must be recovered as a class property")

    def test_later_class_scope_declarations_retained(self):
        res = P2.analyse_file(self.tmp_path, "Actor")
        all_names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                all_names.update(s.get("names", []))
        self.assertIn("DrawScale", all_names, "DrawScale (after function block) must be retained")
        self.assertIn("Location", all_names, "Location (after function block) must be retained")

    def test_no_enum_member_leaks_into_property_inventory(self):
        res = P2.analyse_file(self.tmp_path, "Actor")
        all_names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                all_names.update(s.get("names", []))
        for member in ("PHYS_None", "PHYS_Walking", "PHYS_Falling", "ROLE_Authority", "ROLE_None"):
            self.assertNotIn(member, all_names, f"Enum member {member} must not leak as a property name")

    def test_defaultproperties_assignments_excluded(self):
        res = P2.analyse_file(self.tmp_path, "Actor")
        # Verify no statement spans past defaultproperties
        dp_offset = res["dp_offset"]
        for s in res["statements"]:
            # If statement dict has start_offset, verify it's < dp_offset
            raw = s.get("raw_statement", "")
            self.assertNotIn("DrawScale=1.0", raw, "defaultproperties assignment must not be in statements")

    def test_inline_enum_declaration_handled_or_unparsed(self):
        res = P2.analyse_file(self.tmp_path, "Actor")
        # Look for the EPhysics statement
        physics_stmt = None
        for s in res["statements"]:
            raw = s.get("raw_statement", "")
            if "EPhysics" in raw or "Physics" in s.get("names", []):
                physics_stmt = s
                break
        self.assertIsNotNone(physics_stmt, "Inline enum statement should be processed by the parser")
        # Either PARSED with names=['Physics'] or UNPARSED with raw preserved
        if physics_stmt["status"] == "PARSED":
            self.assertIn("Physics", physics_stmt["names"])
        else:
            self.assertEqual(physics_stmt["status"], "UNPARSED")
            self.assertIn("raw_type", physics_stmt)


class TestGroupB_CashierController(unittest.TestCase):
    """Test group B — CashierController.uc fixture assertions."""

    def setUp(self):
        self.tmp_path = "/tmp/test_cashier_fixture.uc"
        with open(self.tmp_path, "w") as f:
            f.write(CASHIER_FIXTURE)

    def tearDown(self):
        if os.path.exists(self.tmp_path):
            os.remove(self.tmp_path)

    def test_function_braces_do_not_define_class_boundary(self):
        res = P2.analyse_file(self.tmp_path, "CashierController")
        self.assertTrue(res["class_found"])
        self.assertEqual(res["hi"], res["dp_offset"])

    def test_properties_before_and_after_function_handled(self):
        res = P2.analyse_file(self.tmp_path, "CashierController")
        all_names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                all_names.update(s.get("names", []))
        # Before function: QPointTag, CustomerPawn, bResetInterests
        self.assertIn("QPointTag", all_names)
        self.assertIn("CustomerPawn", all_names)
        self.assertIn("bResetInterests", all_names)
        # After function: CustomerDoesntBuy, DudeGetsMad
        self.assertIn("CustomerDoesntBuy", all_names)
        self.assertIn("DudeGetsMad", all_names)

    def test_function_locals_do_not_leak(self):
        res = P2.analyse_file(self.tmp_path, "CashierController")
        all_names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                all_names.update(s.get("names", []))
        self.assertNotIn("usepawn", all_names, "Local variable inside function must not leak as property")

    def test_defaultproperties_boundary_respected(self):
        res = P2.analyse_file(self.tmp_path, "CashierController")
        for s in res["statements"]:
            raw = s.get("raw_statement", "")
            self.assertNotIn("CustomerDoesntBuy=0.1", raw)


class TestGroupC_CommentDefect(unittest.TestCase):
    """Test group C — Trailing comment text defect."""

    def test_trailing_comment_does_not_create_second_variable(self):
        raw_stmt = "var P2MocapPawn CustomerPawn; // Interest pawn ... interestpawn"
        masked, line_map = P2.mask_comments_and_strings(raw_stmt)
        res = P2.parse_var_statement(raw_stmt, masked)
        self.assertIsNotNone(res)
        self.assertEqual(res["status"], "PARSED")
        self.assertEqual(res["names"], ["CustomerPawn"])
        self.assertNotIn("interestpawn", res["names"], "Token in trailing comment must not become a property name")


class TestGroupD_MultiNameAndEditGroup(unittest.TestCase):
    """Test group D — Multi-name and edit-group syntax."""

    def test_multi_name_declaration(self):
        raw = "var float WeaponSpeedCharge, StartFrame;"
        masked, _ = P2.mask_comments_and_strings(raw)
        res = P2.parse_var_statement(raw, masked)
        self.assertIsNotNone(res)
        self.assertEqual(res["status"], "PARSED")
        self.assertEqual(res["names"], ["WeaponSpeedCharge", "StartFrame"])
        self.assertEqual(res["raw_type"], "float")

    def test_empty_edit_group_declaration(self):
        raw = "var ()bool bMoneyGoesToCharity;"
        masked, _ = P2.mask_comments_and_strings(raw)
        res = P2.parse_var_statement(raw, masked)
        self.assertIsNotNone(res)
        self.assertEqual(res["status"], "PARSED")
        self.assertEqual(res["names"], ["bMoneyGoesToCharity"])
        self.assertEqual(res["edit_group"], "")
        self.assertEqual(res["raw_type"], "bool")

    def test_generic_and_dotted_types(self):
        raw1 = "var class<DamageType> DamageClass;"
        masked1, _ = P2.mask_comments_and_strings(raw1)
        res1 = P2.parse_var_statement(raw1, masked1)
        self.assertEqual(res1["raw_type"], "class<DamageType>")

        raw2 = "var P2MoCapPawn.SBoltOn BoltOnSpec;"
        masked2, _ = P2.mask_comments_and_strings(raw2)
        res2 = P2.parse_var_statement(raw2, masked2)
        self.assertEqual(res2["raw_type"], "P2MoCapPawn.SBoltOn")


class TestGroupE_Encoding(unittest.TestCase):
    """Test group E — Encoding detection and decoding tests."""

    def test_utf16_le_bom_detection(self):
        path = os.path.join(ROOT, "ref/v1407-kizoky/AWPStuff/Classes/ACTION_ClientMessage.uc")
        if os.path.exists(path):
            dec = P2.decode_source(path)
            self.assertEqual(dec.decode_status, P2.DecodeStatus.OK)
            self.assertEqual(dec.encoding, "utf-16-le")
            self.assertTrue(dec.bom_present)

    def test_utf16_be_bom_detection(self):
        path = os.path.join(ROOT, "ref/v1407-kizoky/Postal2Game/Classes/P2HUD.uc")
        if os.path.exists(path):
            dec = P2.decode_source(path)
            self.assertEqual(dec.decode_status, P2.DecodeStatus.OK)
            self.assertEqual(dec.encoding, "utf-16-be")
            self.assertTrue(dec.bom_present)

    def test_utf8_stp_file(self):
        path = os.path.join(ROOT, "ref/v1407-stp/Engine/Classes/Actor.uc")
        if os.path.exists(path):
            dec = P2.decode_source(path)
            self.assertEqual(dec.decode_status, P2.DecodeStatus.OK)
            self.assertEqual(dec.encoding, "utf-8")
            self.assertFalse(dec.bom_present)

    def test_audit_all_18_utf16_files(self):
        """Audit the 18 known non-UTF-8 files."""
        known_18 = [
            ("kizoky", "AWPStuff/Classes/ACTION_ClientMessage.uc", "utf-16-le"),
            ("kizoky", "AWPStuff/Classes/ACTION_GiveInventoryToPlayer.uc", "utf-16-le"),
            ("kizoky", "AWPStuff/Classes/ACTION_KillPlayer.uc", "utf-16-le"),
            ("kizoky", "AWPStuff/Classes/ACTION_TakeInventoryFromPlayer.uc", "utf-16-le"),
            ("kizoky", "AWPStuff/Classes/ACTION_WaitForValidGameInfo.uc", "utf-16-le"),
            ("kizoky", "AWPStuff/Classes/AW7WeaponAttachment.uc", "utf-16-le"),
            ("kizoky", "AWPStuff/Classes/AttachLight.uc", "utf-16-le"),
            ("kizoky", "AWPStuff/Classes/BaseballBatPickup.uc", "utf-16-le"),
            ("kizoky", "AWPStuffToo/Classes/DoorDestroyedMarker.uc", "utf-16-le"),
            ("kizoky", "AWPStuffToo/Classes/DynamicFireStarterRingSmall.uc", "utf-16-le"),
            ("kizoky", "AWPStuffToo/Classes/PitchforkDamage.uc", "utf-16-le"),
            ("kizoky", "AWPawns/Classes/RandoPawnSpawner.uc", "utf-16-le"),
            ("kizoky", "BaseFX/Classes/MinigunDamage.uc", "utf-16-le"),
            ("kizoky", "BaseFX/Classes/SuperShotgunBodyDamage.uc", "utf-16-le"),
            ("kizoky", "BaseFX/Classes/SuperShotgunDamage.uc", "utf-16-le"),
            ("kizoky", "FPSGame/Classes/ACTION_TakeInventory.uc", "utf-16-le"),
            ("kizoky", "Postal2Game/Classes/P2HUD.uc", "utf-16-be"),
            ("kizoky", "Shell/Classes/MenuAudio.uc", "utf-16-be"),
        ]
        results = []
        for tree, rel, expected_enc in known_18:
            full_path = os.path.join(ROOT, f"ref/v1407-{tree}", rel)
            if not os.path.exists(full_path):
                continue
            dec = P2.decode_source(full_path)
            cls_name = os.path.splitext(os.path.basename(rel))[0]
            cls_m = P2.find_class_header(P2.mask_comments_and_strings(dec.text)[0], cls_name) if dec.text else None
            results.append({
                "tree": tree,
                "path": rel,
                "expected_encoding": expected_enc,
                "detected_encoding": dec.encoding,
                "decode_status": dec.decode_status.value,
                "class_matched": cls_m is not None,
            })
            self.assertEqual(dec.decode_status, P2.DecodeStatus.OK)
            self.assertEqual(dec.encoding, expected_enc)

        # Write audit results CSV deliverable 06
        out_csv = os.path.join(HERE, "06_encoding_audit_18_files.csv")
        with open(out_csv, "w", newline="") as f:
            writer = csv.DictWriter(f, fieldnames=["tree", "path", "expected_encoding", "detected_encoding", "decode_status", "class_matched"])
            writer.writeheader()
            writer.writerows(results)


class TestGroupF_GeneralStructural(unittest.TestCase):
    """Test group F — General structural parser behavior tests."""

    def test_braces_inside_comments_and_strings(self):
        src = """\
class TestBraces extends Object;

// Line comment with { braces } inside
/* Block comment { with braces } inside */
var string S; // S = "text { with brace }"

var int A;
defaultproperties
{
}
"""
        tmp_path = "/tmp/test_braces.uc"
        with open(tmp_path, "w") as f:
            f.write(src)

        res = P2.analyse_file(tmp_path, "TestBraces")
        if os.path.exists(tmp_path):
            os.remove(tmp_path)

        self.assertTrue(res["class_found"])
        names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                names.update(s.get("names", []))
        self.assertIn("S", names)
        self.assertIn("A", names)

    def test_defaultproperties_inside_comment(self):
        src = """\
class TestDPComment extends Object;

// defaultproperties inside comment
var int A;

defaultproperties
{
    A=1
}
"""
        tmp_path = "/tmp/test_dp_comment.uc"
        with open(tmp_path, "w") as f:
            f.write(src)

        res = P2.analyse_file(tmp_path, "TestDPComment")
        if os.path.exists(tmp_path):
            os.remove(tmp_path)

        self.assertTrue(res["class_found"])
        names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                names.update(s.get("names", []))
        self.assertIn("A", names)

    def test_invalid_encoding_fails_explicitly(self):
        # Create a file with invalid byte sequence
        tmp_path = "/tmp/test_invalid_encoding.uc"
        with open(tmp_path, "wb") as f:
            f.write(b"\x80\x81\x82\xff\xfe\x00\x00\x00\xfe\xff\x00")  # random invalid bytes

        res = P2.analyse_file(tmp_path, "Invalid")
        if os.path.exists(tmp_path):
            os.remove(tmp_path)

        self.assertEqual(res["decode_result"].decode_status, P2.DecodeStatus.DECODE_FAILED)
        self.assertEqual(res["status"], "DECODE_FAILED")


if __name__ == "__main__":
    unittest.main(verbosity=2)
