#!/usr/bin/env python3
"""Tests for tools/camera_access.py.

Run with:
    python3 -m unittest discover -s tools -p 'test_*.py'

Two kinds of checks:

  * the gate predicate, which mirrors CameraOntimAccessUtil.isCameraHiddenFromApp
    and must stay wrong in the same way the framework is wrong (prefix match,
    ids starting at 2, external HALs left alone);
  * the report, which must be built from files that exist in this repository,
    so a wrong provider or a wrong id range fails here instead of shipping in a
    document.

The second kind is what catches a report that guesses: it asserts that the
numbers match the smali and the documented HAL dump.
"""

import os
import sys
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import camera_access as cam  # noqa: E402


PREFIXES = [
    "com.android.camera2",
    "com.ape.factory",
    "com.motorola.motocit",
    "com.ape.camfaccalibration",
    "com.mediatek.camera",
    "com.android.settings",
    "com.bv.LCTestTool",
    "com.ape.mtbf",
    "android.virtualdevice.cts.camera",
    "net.sourceforge.opencamera",
]


class GateTest(unittest.TestCase):
    """The predicate must reproduce the framework's behaviour, not an ideal one."""

    def test_listed_package_sees_every_id(self):
        for i in range(2, 0x64):
            self.assertFalse(cam.is_camera_hidden(
                i, expose_aux=True, package="com.android.camera2",
                prefixes=PREFIXES))

    def test_unlisted_package_loses_aux_ids(self):
        for i in (2, 3, 4, 6, 99):
            self.assertTrue(cam.is_camera_hidden(
                i, expose_aux=True, package="com.example.camera",
                prefixes=PREFIXES))

    def test_primary_pair_is_never_hidden(self):
        for i in (0, 1):
            self.assertFalse(cam.is_camera_hidden(
                i, expose_aux=True, package="com.example.camera",
                prefixes=PREFIXES))

    def test_external_hal_ids_are_not_gated(self):
        for i in (0x64, 0x65):
            self.assertFalse(cam.is_camera_hidden(
                i, expose_aux=True, package="com.example.camera",
                prefixes=PREFIXES))

    def test_gate_is_off_when_expose_aux_is_unset(self):
        self.assertFalse(cam.is_camera_hidden(
            2, expose_aux=False, package="com.example.camera",
            prefixes=PREFIXES))

    def test_prefix_not_equality(self):
        # The framework compares with startsWith, so a suffix passes the gate.
        self.assertFalse(cam.is_camera_hidden(
            2, expose_aux=True, package="com.mediatek.camera.gcammodapps",
            prefixes=PREFIXES))
        # ... and a package that merely starts like a listed one also passes.
        self.assertFalse(cam.is_camera_hidden(
            2, expose_aux=True, package="com.android.camera2anything",
            prefixes=PREFIXES))

    def test_empty_list_entry_matches_nothing(self):
        # TextUtils.isEmpty(str) guards the loop; an empty prefix would
        # otherwise match every package.
        self.assertTrue(cam.is_camera_hidden(
            2, expose_aux=True, package="com.example.camera",
            prefixes=["", "com.android.camera2"]))


class ReportTest(unittest.TestCase):
    """The report has to agree with the files it reads."""

    @classmethod
    def setUpClass(cls):
        cls.report = cam.build_report()

    def test_gate_class_is_provided_by_framework(self):
        gate = self.report["aux_gate"]
        self.assertTrue(gate["present"])
        self.assertEqual(gate["provider"], "framework")

    def test_gate_members_are_not_public(self):
        gate = self.report["aux_gate"]
        # Hidden member is the one CameraManagerGlobal calls; it is blacklist,
        # so an app cannot call it, and the helper it calls is private.
        self.assertEqual(gate["hidden_member"], "blacklist")
        self.assertEqual(gate["exposed_member"], "blacklist")
        self.assertTrue(gate["prefix_match"])

    def test_gate_id_range(self):
        self.assertEqual(self.report["aux_gate"]["id_range"], [2, 0x64])

    def test_package_list_comes_from_the_docs(self):
        self.assertEqual(self.report["package_list"], PREFIXES)

    def test_only_two_devices_are_registered(self):
        self.assertEqual(self.report["hal_devices"], 2)
        self.assertEqual(self.report["reachable_ids"], [0, 1])

    def test_gated_ids_are_the_unregistered_ones(self):
        # ro.camera.physical_num = 3, so the gate covers id 2 only, and the
        # provider never registers id 2.
        self.assertEqual(self.report["aux_ids_gated"], [2])
        self.assertFalse(set(self.report["aux_ids_gated"])
                         & set(self.report["reachable_ids"]))

    def test_documented_properties(self):
        props = self.report["properties"]
        self.assertEqual(props.get("ro.camera.expose_aux"), "1")
        self.assertEqual(props.get("ro.camera.physical_num"), "3")

    def test_mediatek_classes_are_in_mediatek_framework(self):
        providers = {c["class"]: c["provider"]
                     for c in self.report["mediatek"]}
        self.assertEqual(providers.get("com.mediatek.camcorder.CamcorderProfileEx"),
                         "mediatek-framework")
        self.assertEqual(providers.get("com.mediatek.advcam.IAdvCamService"),
                         "mediatek-framework")

    def test_camcorder_profile_ex_is_not_whitelisted(self):
        cls = next(c for c in self.report["mediatek"]
                   if c["class"].endswith("CamcorderProfileEx"))
        # The class line carries no list annotation, so it stays "public"; every
        # member is blacklist, which is what keeps a normal app off the API.
        self.assertEqual(cls["visibility"], "public (no list annotation)")
        self.assertEqual(cls["getProfile"], "blacklist")
        qualities = cls["qualities"]
        self.assertEqual(qualities["QUALITY_LIST_END"], 0x7B)
        self.assertEqual(qualities["SLOW_MOTION_LIST_START"], 0x8B7)
        self.assertEqual(qualities["SLOW_MOTION_LIST_END"], 0x8CB)

    def test_injection_needs_a_signature_permission(self):
        inj = self.report["injection"]
        self.assertTrue(inj["declared"])
        self.assertEqual(inj["protection"], "signature")
        self.assertFalse(inj["grantable_by_install"])

    def test_gate_call_sites_are_recorded(self):
        methods = "\n".join(hit["method"] or "" for hit in self.report["callers"])
        for name in ("extractCameraIdListLocked", "onStatusChangedLocked",
                     "onPhysicalCameraStatusChangedLocked",
                     "onTorchStatusChangedLocked", "setTorchMode"):
            self.assertIn(name, methods)

    def test_call_sites_are_calls_not_declarations(self):
        # The gate class must not appear among its own callers: scanning
        # `.method` lines is what used to produce a `?` entry in the report.
        files = {hit["file"] for hit in self.report["callers"]}
        self.assertNotIn("CameraOntimAccessUtil.smali",
                         "\n".join(files))
        for hit in self.report["callers"]:
            self.assertIn("->", hit["call"])

    def test_cts_shortcut_is_exact_name(self):
        cts = self.report["cts_shortcut"]
        self.assertEqual(cts["package"], "android.camera.cts")
        self.assertTrue(cts["matched"])

    def test_bypass_properties_are_ro(self):
        props = self.report["bypass_properties"]
        self.assertIn("ro.camera.expose_aux", props)
        self.assertIn("ro.camera.physical_num", props)
        self.assertIn("ro.camera.aux.packagelist", props)
        for name in props:
            self.assertTrue(name.startswith("ro."))

    def test_vendor_key_families(self):
        families = [t["family"] for t in self.report["vendor_keys"]]
        self.assertIn("com.addParameters.*", families)
        self.assertIn("com.mediatek.*", families)


class UnknownTest(unittest.TestCase):
    """Missing input must be reported, never invented."""

    def test_smali_path_returns_none_for_absent_class(self):
        self.assertIsNone(cam.smali_path("android/hardware/NoSuchCameraThing"))

    def test_provider_returns_none_for_absent_class(self):
        self.assertIsNone(cam.provider("android.hardware.NoSuchCameraThing"))


if __name__ == "__main__":
    unittest.main()
