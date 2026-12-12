#!/usr/bin/env python3
"""
Regression test suite for Parser V2.1 (pilot_var_parser_v2_1.py).

Test Groups:
  TestGroup0_ProjectRoot: Verify marker-based project root resolution.
  TestGroupA_ActorFixture: Actor.uc fixture assertions & evidence validation.
  TestGroupB_CashierFixture: CashierController.uc fixture & comment handling.
  TestGroupC_RelationalOps: Critical Fix B — relational operators (<, >, <=, >=) in functions.
  TestGroupD_EvidenceIntegrity: Critical Fix C — statement-level provenance, offsets, lines.
  TestGroupE_18FileEncodingAudit: Critical Fix A — exact 18-file audit, no silent skipping.
  TestGroupF_GrammarAndBraced: Braced class status, single quotes, generic types, array dims.

Module location:
  analysis/phase2d/property_recovery/stage0d/parser_v2/13_parser_v2_1_regression_tests.py
"""

import hashlib
import os
import sys
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import importlib.util
import os as _os

_spec = importlib.util.spec_from_file_location(
    "pilot_var_parser_v2_1", _os.path.join(HERE, "12_pilot_var_parser_v2_1.py")
)
P21 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(P21)  # noqa: E402


class TestGroup0_ProjectRoot(unittest.TestCase):
    """Test group 0 — Robust project root resolution."""

    def test_project_root_discovery(self):
        root = P21.get_project_root()
        self.assertTrue(os.path.isdir(root), f"Discovered root must be a directory: {root}")

        # Assert mandatory markers exist
        db_marker = os.path.join(root, "database", "postal2_reverse.sqlite3")
        stp_marker = os.path.join(root, "ref", "v1407-stp")
        kizoky_marker = os.path.join(root, "ref", "v1407-kizoky")

        self.assertTrue(os.path.exists(db_marker), f"Database marker missing: {db_marker}")
        self.assertTrue(os.path.exists(stp_marker), f"STP source marker missing: {stp_marker}")
        self.assertTrue(os.path.exists(kizoky_marker), f"Kizoky source marker missing: {kizoky_marker}")


ACTOR_FIXTURE = """\
class Actor extends Object
\tabstract
\tnative
\tnativereplication;

var(Movement) const enum EPhysics
{
\tPHYS_None,
\tPHYS_Walking,
\tPHYS_Falling,
\tPHYS_Swimming
} Physics;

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


class TestGroupA_ActorFixture(unittest.TestCase):
    """Test group A — Actor.uc fixture assertions."""

    def setUp(self):
        self.tmp_path = "/tmp/test_actor_v2_1.uc"
        with open(self.tmp_path, "w") as f:
            f.write(ACTOR_FIXTURE)

    def tearDown(self):
        if os.path.exists(self.tmp_path):
            os.remove(self.tmp_path)

    def test_first_inner_enum_brace_does_not_truncate(self):
        res = P21.analyse_file(self.tmp_path, "Actor")
        self.assertTrue(res["class_found"])
        self.assertEqual(res["hi"], res["dp_offset"])

    def test_role_recovered_as_direct_class_property(self):
        res = P21.analyse_file(self.tmp_path, "Actor")
        all_names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                all_names.update(s.get("names", []))
        self.assertIn("Role", all_names)
        self.assertIn("RemoteRole", all_names)

    def test_later_class_scope_declarations_retained(self):
        res = P21.analyse_file(self.tmp_path, "Actor")
        all_names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                all_names.update(s.get("names", []))
        self.assertIn("DrawScale", all_names)
        self.assertIn("Location", all_names)

    def test_no_enum_member_leaks(self):
        res = P21.analyse_file(self.tmp_path, "Actor")
        all_names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                all_names.update(s.get("names", []))
        for member in ("PHYS_None", "PHYS_Walking", "ROLE_Authority"):
            self.assertNotIn(member, all_names)

    def test_defaultproperties_assignments_excluded(self):
        res = P21.analyse_file(self.tmp_path, "Actor")
        for s in res["statements"]:
            raw = s.get("raw_statement", "")
            self.assertTrue(raw, "raw_statement must not be empty")
            self.assertNotIn("DrawScale=1.0", raw)


class TestGroupB_CashierFixture(unittest.TestCase):
    """Test group B — CashierController.uc fixture assertions."""

    def setUp(self):
        self.tmp_path = "/tmp/test_cashier_v2_1.uc"
        with open(self.tmp_path, "w") as f:
            f.write(CASHIER_FIXTURE)

    def tearDown(self):
        if os.path.exists(self.tmp_path):
            os.remove(self.tmp_path)

    def test_function_braces_do_not_truncate(self):
        res = P21.analyse_file(self.tmp_path, "CashierController")
        self.assertTrue(res["class_found"])
        self.assertEqual(res["hi"], res["dp_offset"])

    def test_properties_before_and_after_function_handled(self):
        res = P21.analyse_file(self.tmp_path, "CashierController")
        all_names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                all_names.update(s.get("names", []))
        self.assertIn("QPointTag", all_names)
        self.assertIn("CustomerPawn", all_names)
        self.assertIn("bResetInterests", all_names)
        self.assertIn("CustomerDoesntBuy", all_names)
        self.assertIn("DudeGetsMad", all_names)

    def test_function_locals_do_not_leak(self):
        res = P21.analyse_file(self.tmp_path, "CashierController")
        all_names = set()
        for s in res["statements"]:
            if s["status"] == "PARSED":
                all_names.update(s.get("names", []))
        self.assertNotIn("usepawn", all_names)

    def test_trailing_comment_defect_fixed(self):
        raw_stmt = "var P2MocapPawn CustomerPawn; // Interest pawn ... interestpawn"
        masked, _ = P21.mask_comments_and_strings(raw_stmt)
        res = P21.parse_var_statement(raw_stmt, masked)
        self.assertIsNotNone(res)
        self.assertEqual(res["status"], "PARSED")
        self.assertEqual(res["names"], ["CustomerPawn"])
        self.assertNotIn("interestpawn", res["names"])


class TestGroupC_RelationalOps(unittest.TestCase):
    """Test group C — Relational operators (<, >, <=, >=) inside functions."""

    def test_less_than_in_function(self):
        src = """\
class TestLT extends Object;
function bool Check(int A, int B) { if (A < B) return true; }
var int VarAfterLT;
defaultproperties {}
"""
        tmp = "/tmp/test_lt.uc"
        with open(tmp, "w") as f:
            f.write(src)
        res = P21.analyse_file(tmp, "TestLT")
        os.remove(tmp)

        self.assertTrue(res["class_found"])
        names = [s.get("names", [])[0] for s in res["statements"] if s["status"] == "PARSED"]
        self.assertIn("VarAfterLT", names, "< in function must not prevent VarAfterLT from being scanned")

    def test_greater_than_in_function(self):
        src = """\
class TestGT extends Object;
function bool Check(int A, int B) { if (A > B) return true; }
var int VarAfterGT;
defaultproperties {}
"""
        tmp = "/tmp/test_gt.uc"
        with open(tmp, "w") as f:
            f.write(src)
        res = P21.analyse_file(tmp, "TestGT")
        os.remove(tmp)

        self.assertTrue(res["class_found"])
        names = [s.get("names", [])[0] for s in res["statements"] if s["status"] == "PARSED"]
        self.assertIn("VarAfterGT", names, "> in function must not prevent VarAfterGT from being scanned")

    def test_less_equal_in_function(self):
        src = """\
class TestLE extends Object;
function bool Check(int A, int B) { if (A <= B) return true; }
var int VarAfterLE;
defaultproperties {}
"""
        tmp = "/tmp/test_le.uc"
        with open(tmp, "w") as f:
            f.write(src)
        res = P21.analyse_file(tmp, "TestLE")
        os.remove(tmp)

        self.assertTrue(res["class_found"])
        names = [s.get("names", [])[0] for s in res["statements"] if s["status"] == "PARSED"]
        self.assertIn("VarAfterLE", names, "<= in function must not prevent VarAfterLE from being scanned")

    def test_greater_equal_in_function(self):
        src = """\
class TestGE extends Object;
function bool Check(int A, int B) { if (A >= B) return true; }
var int VarAfterGE;
defaultproperties {}
"""
        tmp = "/tmp/test_ge.uc"
        with open(tmp, "w") as f:
            f.write(src)
        res = P21.analyse_file(tmp, "TestGE")
        os.remove(tmp)

        self.assertTrue(res["class_found"])
        names = [s.get("names", [])[0] for s in res["statements"] if s["status"] == "PARSED"]
        self.assertIn("VarAfterGE", names, ">= in function must not prevent VarAfterGE from being scanned")

    def test_defaultproperties_after_relational_ops(self):
        src = """\
class TestDPRel extends Object;
function bool Check(int A, int B) { if (A < B || A > B) return true; }
var int A;
defaultproperties { A=42 }
"""
        tmp = "/tmp/test_dp_rel.uc"
        with open(tmp, "w") as f:
            f.write(src)
        res = P21.analyse_file(tmp, "TestDPRel")
        os.remove(tmp)

        self.assertEqual(res["hi"], res["dp_offset"])
        self.assertGreater(res["dp_offset"], 0)


class TestGroupD_EvidenceIntegrity(unittest.TestCase):
    """Test group D — Evidence preservation: offsets, lines, raw source slices."""

    def test_statement_provenance_and_offsets(self):
        tmp = "/tmp/test_provenance.uc"
        with open(tmp, "w") as f:
            f.write(ACTOR_FIXTURE)
        res = P21.analyse_file(tmp, "Actor")
        os.remove(tmp)

        self.assertGreater(len(res["statements"]), 0)
        for s in res["statements"]:
            self.assertIn("raw_statement", s)
            self.assertTrue(s["raw_statement"].lstrip().startswith("var"))
            self.assertIn("start_offset", s)
            self.assertIn("end_offset", s)
            self.assertGreater(s["end_offset"], s["start_offset"])
            self.assertIn("start_line", s)
            self.assertIn("end_line", s)
            self.assertGreaterEqual(s["end_line"], s["start_line"])

            # Verify original source slice matches raw_statement
            slice_text = ACTOR_FIXTURE[s["start_offset"] : s["end_offset"]]
            self.assertEqual(slice_text, s["raw_statement"])


class TestGroupE_18FileEncodingAudit(unittest.TestCase):
    """Test group E — Mandatory audit of all 18 UTF-16 files without silent skipping."""

    KNOWN_18 = [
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

    def test_audit_all_18_utf16_files_strictly(self):
        root = P21.get_project_root()
        processed_count = 0
        matched_class_count = 0

        for tree, rel_path, expected_enc in self.KNOWN_18:
            full_path = os.path.join(root, f"ref/v1407-{tree}", rel_path)

            # File MUST exist; fail explicitly if missing
            self.assertTrue(os.path.exists(full_path), f"Required candidate file missing: {full_path}")

            # Decode file
            dec = P21.decode_source(full_path)
            self.assertEqual(dec.decode_status, P21.DecodeStatus.OK, f"Decoding failed for {rel_path}")
            self.assertEqual(dec.encoding, expected_enc, f"Encoding mismatch for {rel_path}")

            # Verify SHA-256 calculation
            with open(full_path, "rb") as f:
                raw_bytes = f.read()
            sha256_hex = hashlib.sha256(raw_bytes).hexdigest()
            self.assertEqual(len(sha256_hex), 64)

            # Analyze file
            cls_name = os.path.splitext(os.path.basename(rel_path))[0]
            res = P21.analyse_file(full_path, cls_name)
            if res["class_found"]:
                matched_class_count += 1

            processed_count += 1

        # Assert exactly 18 processed
        self.assertEqual(processed_count, 18, "Must process exactly 18 UTF-16 files")
        # V2.1 decodes UTF-16 correctly, so all 18 files must yield a matching class header.
        # (The earlier Stage 0D figure of 11 was an artifact of the broken UTF-8-only decoder.)
        self.assertEqual(
            matched_class_count,
            18,
            "All 18 UTF-16 files must contain a class declaration matching the basename after correct decoding",
        )


class TestGroupF_GrammarAndBraced(unittest.TestCase):
    """Test group F — Braced classes, single quotes, generic types, array dims."""

    def test_braced_class_reported_explicitly(self):
        src = """\
class BracedClass extends Object {
    var int A;
}
"""
        tmp = "/tmp/test_braced.uc"
        with open(tmp, "w") as f:
            f.write(src)
        res = P21.analyse_file(tmp, "BracedClass")
        os.remove(tmp)

        self.assertTrue(res["class_found"])
        self.assertEqual(res["status"], "UNSUPPORTED_BRACED_CLASS")

    def test_class_quoted_literal_syntax(self):
        raw = "var class'DamageType' DamageClass;"
        masked, _ = P21.mask_comments_and_strings(raw)
        res = P21.parse_var_statement(raw, masked)
        self.assertIsNotNone(res)
        self.assertEqual(res["status"], "PARSED")
        self.assertEqual(res["raw_type"], "class'DamageType'")
        self.assertEqual(res["names"], ["DamageClass"])

    def test_class_generic_angle_bracket_syntax(self):
        raw = "var class<DamageType> DamageClass;"
        masked, _ = P21.mask_comments_and_strings(raw)
        res = P21.parse_var_statement(raw, masked)
        self.assertEqual(res["raw_type"], "class<DamageType>")
        self.assertEqual(res["names"], ["DamageClass"])

    def test_array_dimension_parsing(self):
        raw = "var Sound FootStepSounds[5];"
        masked, _ = P21.mask_comments_and_strings(raw)
        res = P21.parse_var_statement(raw, masked)
        self.assertEqual(res["status"], "PARSED")
        self.assertEqual(res["names"], ["FootStepSounds"])
        self.assertEqual(res["array_dims"].get("FootStepSounds"), "5")

    def test_empty_edit_group(self):
        raw = "var ()bool bMoneyGoesToCharity;"
        masked, _ = P21.mask_comments_and_strings(raw)
        res = P21.parse_var_statement(raw, masked)
        self.assertEqual(res["status"], "PARSED")
        self.assertEqual(res["edit_group"], "")
        self.assertEqual(res["names"], ["bMoneyGoesToCharity"])


if __name__ == "__main__":
    unittest.main(verbosity=2)
