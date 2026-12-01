#!/usr/bin/env python3
"""Tests for tools/security-audit.py.

The rule engine is the contract the security report depends on: if a rule stops
matching the real smali, `docs/security-report.md` silently goes stale.  These
tests pin each rule to a minimal fixture that reproduces the pattern seen on
`lagos`, and pin the benign counter-cases so the rules do not over-report.

Run with:
  python3 -m unittest discover -s tests
"""

import importlib.util
import os
import sys
import tempfile
import unittest

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TOOL_PATH = os.path.join(REPO_ROOT, "tools", "security-audit.py")


def load_tool():
    spec = importlib.util.spec_from_file_location("security_audit", TOOL_PATH)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


sa = load_tool()


def write(tmp, rel, text):
    path = os.path.join(tmp, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as fh:
        fh.write(text)
    return path


STUB_NO_CHECK = """\
.class public Lcom/x/FooManagerImpl;
.super Lcom/x/IFooService$Stub;
.source "FooManagerImpl.java"

.method public enroll(Ljava/lang/String;)V
    .registers 2
    invoke-direct {p0}, Lcom/x/Enroller;->go()V
    return-void
.end method
"""

STUB_WITH_CHECK = """\
.class public Lcom/x/BarManagerImpl;
.super Lcom/x/IBarService$Stub;
.source "BarManagerImpl.java"

.method public storeLicense(Ljava/lang/String;)V
    .registers 2
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I
    return-void
.end method
"""

CALLBACK_STUB = """\
.class public Lcom/x/IBaz$Stub;
.super Landroid/os/Binder;
.source "IBaz.java"

.method public onEvent(I)V
    .registers 2
    return-void
.end method
"""

RECEIVER_EXPORTED = """\
.class public Lcom/x/AutomationReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AutomationReceiver.java"

.method private wire()V
    .registers 4
    new-instance v0, Landroid/content/IntentFilter;
    const-string v1, "com.motorola.enterprise.tests.automation.ACTION_CLEAR_LICENSE"
    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    const/4 v2, 0x2
    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    return-void
.end method
"""

RECEIVER_NOT_EXPORTED = """\
.class public Lcom/x/SafeReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SafeReceiver.java"

.method private wire()V
    .registers 4
    const/4 v2, 0x4
    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    return-void
.end method
"""

PREFIX_GATE = """\
.class public Landroid/hardware/CameraOntimAccessUtil;
.super Ljava/lang/Object;
.source "CameraOntimAccessUtil.java"

.method private static isAuxCameraExposed()Z
    .registers 7
    invoke-static {}, Landroid/app/ActivityThread;->currentOpPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v6
    return v6
.end method
"""


class RuleTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp()

    def scan_one(self, rel, text):
        path = write(self.tmp, rel, text)
        findings = []
        for rule in sa.RULES:
            findings.extend(rule(path, sa.read_text(path)))
        return findings

    def test_flags_service_method_without_caller_check(self):
        found = self.scan_one(
            "smali/com/x/FooManagerImpl.smali", STUB_NO_CHECK
        )
        rules = [f["rule"] for f in found]
        self.assertIn("binder_no_caller_check", rules)
        detail = [f["detail"] for f in found if f["rule"] == "binder_no_caller_check"]
        self.assertTrue(any("enroll" in d for d in detail))

    def test_caller_check_clears_service_method(self):
        found = self.scan_one(
            "smali/com/x/BarManagerImpl.smali", STUB_WITH_CHECK
        )
        self.assertFalse(
            any(f["rule"] == "binder_no_caller_check" for f in found)
        )

    def test_callback_stub_is_ignored(self):
        found = self.scan_one("smali/com/x/IBaz$Stub.smali", CALLBACK_STUB)
        self.assertFalse(
            any(f["rule"] == "binder_no_caller_check" for f in found)
        )

    def test_flags_reciver_exported_with_oem_action(self):
        found = self.scan_one(
            "smali/com/x/AutomationReceiver.smali", RECEIVER_EXPORTED
        )
        hits = [f for f in found if f["rule"] == "exported_receiver"]
        self.assertEqual(len(hits), 1)
        self.assertIn("ACTION_CLEAR_LICENSE", hits[0]["detail"])

    def test_not_exported_receiver_is_ignored(self):
        found = self.scan_one(
            "smali/com/x/SafeReceiver.smali", RECEIVER_NOT_EXPORTED
        )
        self.assertFalse(
            any(f["rule"] == "exported_receiver" for f in found)
        )

    def test_flags_prefix_package_gate(self):
        found = self.scan_one(
            "smali/android/hardware/CameraOntimAccessUtil.smali", PREFIX_GATE
        )
        hits = [f for f in found if f["rule"] == "prefix_package_gate"]
        self.assertEqual(len(hits), 1)


class RealTreeTests(unittest.TestCase):
    """Guard the specific files the report cites."""

    def test_license_enroll_is_reported_without_check(self):
        rel = os.path.join(
            "moto", "apex", "system_a", "system", "apex",
            "com.motorola.enterprise-signed_extracted", "javalib",
            "service-moto-enterprise_smali", "com", "motorola", "server",
            "enterprise", "license", "manager", "controllers",
            "MotoEnterpriseLicenseManagerImpl.smali",
        )
        path = os.path.join(REPO_ROOT, rel)
        self.assertTrue(os.path.exists(path), path)
        found = sa.rule_binder_no_caller_check(path, sa.read_text(path))
        details = [f["detail"] for f in found]
        self.assertTrue(any("enroll" in d for d in details), details)
        self.assertFalse(any("storeLicense" in d for d in details), details)

    def test_camera_gate_is_reported(self):
        rel = os.path.join(
            "moto", "csds particion", "system_a", "system", "framework",
            "framework_smali", "android", "hardware",
            "CameraOntimAccessUtil.smali",
        )
        path = os.path.join(REPO_ROOT, rel)
        self.assertTrue(os.path.exists(path), path)
        found = sa.rule_prefix_package_gate(path, sa.read_text(path))
        self.assertEqual(len(found), 1)

    def test_license_data_receiver_is_exported(self):
        rel = os.path.join(
            "moto", "apex", "system_a", "system", "apex",
            "com.motorola.enterprise-signed_extracted", "javalib",
            "service-moto-enterprise_smali", "com", "motorola", "server",
            "enterprise", "license", "manager", "entrypoints", "automation",
            "AutomationClearLicenseReceiver.smali",
        )
        path = os.path.join(REPO_ROOT, rel)
        self.assertTrue(os.path.exists(path), path)
        found = sa.rule_exported_receiver(path, sa.read_text(path))
        self.assertEqual(len(found), 1)
        self.assertIn("ACTION_CLEAR_LICENSE", found[0]["detail"])


if __name__ == "__main__":
    unittest.main()
