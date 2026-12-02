#!/usr/bin/env python3
"""Tests for tools/adb-surface.py.

The adb / shell / root findings in `docs/adb-shell-and-shizuku-client.md` are
pinned to file:line evidence in this repository.  These tests do two things:

  1. Unit tests pin each extractor rule to a minimal smali fixture, so a change
     in baksmali output style fails here instead of silently emptying the
     report.
  2. Integration tests run the probes against the real tree and assert the
     findings the document depends on.  If a firmware update moves a class or
     renames a key, the test names the probe that went stale.

Run with:
  python3 -m unittest discover -s tests
"""

import importlib.util
import json
import os
import subprocess
import sys
import tempfile
import unittest

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TOOL_PATH = os.path.join(REPO_ROOT, "tools", "adb-surface.py")


def load_tool():
    spec = importlib.util.spec_from_file_location("adb_surface", TOOL_PATH)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


asurf = load_tool()


def write(tmp, rel, text):
    path = os.path.join(tmp, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as fh:
        fh.write(text)
    return path


IADB_FIXTURE = """\
.class public interface abstract Landroid/debug/IAdbManager;
.super Ljava/lang/Object;
.source "IAdbManager.java"

.method public abstract blacklist isAdbWifiSupported()Z
.end method

.method public abstract blacklist getAdbWirelessPort()I
    .annotation build Landroid/annotation/EnforcePermission;
    .end annotation
.end method

.method public abstract blacklist enablePairingByQrCode(Ljava/lang/String;Ljava/lang/String;)V
.end method
"""

SETTINGS_FIXTURE = """\
.field public static final whitelist ADB_ENABLED:Ljava/lang/String; = "adb_enabled"
.field public static final blacklist ADB_WIFI_ENABLED:Ljava/lang/String; = "adb_wifi_enabled"
.field public static final whitelist DEVELOPMENT_SETTINGS_ENABLED:Ljava/lang/String; = "development_settings_enabled"
.field public static final blacklist HIDDEN_API_POLICY:Ljava/lang/String; = "hidden_api_policy"
"""

PROCESS_FIXTURE = """\
.field public static final whitelist ROOT_UID:I = 0x0
.field public static final whitelist SHELL_UID:I = 0x7d0
.field public static final whitelist SYSTEM_UID:I = 0x3e8
"""

GATE_FIXTURE = """\
.method public static blacklist canAccessUnexportedComponents(I)Z
    .registers 3
    invoke-static {p0}, Landroid/os/UserHandle;->getAppId(I)I
    move-result v0
    if-eqz v0, :cond_d
    const/16 v1, 0x3e8
    if-ne v0, v1, :cond_b
    goto :goto_d
    :cond_b
    const/4 v1, 0x0
    goto :goto_e
    :cond_d
    :goto_d
    const/4 v1, 0x1
    :goto_e
    return v1
.end method
"""

INIT_RC_FIXTURE = """\
service adbd /apex/com.android.adbd/bin/adbd --root_seclabel=u:r:su:s0 --tim_seclabel=u:r:adbd_tradeinmode:s0
    class core
    seclabel u:r:adbd:s0
    user root
"""

BOOTCP_FIXTURE = """\
\x08\x03
C/apex/com.motorola.enterprise/javalib/framework-moto-enterprise.jar\x10\x01
"""

TRANSPORT_FIXTURE = """\
.field public static final blacklist USB:B = 0x0t
.field public static final blacklist WIFI:B = 0x1t
"""

SU_HIT_FIXTURE = """\
.method public doBad()V
    const-string v0, "/system/xbin/su"
    invoke-static {v0}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
    return-void
.end method
"""


class ExtractorTests(unittest.TestCase):
    """Each probe is pinned to a minimal fixture written at the exact relative
    path the probe reads, so a change in baksmali output style fails here
    instead of silently emptying the report."""

    def setUp(self):
        self._old_root = asurf.REPO_ROOT
        self.tmp = tempfile.mkdtemp()
        asurf.REPO_ROOT = self.tmp

    def tearDown(self):
        asurf.REPO_ROOT = self._old_root

    def write(self, rel, text):
        return write(self.tmp, rel, text)

    def vendor_tree(self):
        """Create the minimum directory layout the vendor scan lists."""
        os.makedirs(os.path.join(self.tmp, "moto", "csds particion", "system_ext_a", "framework"), exist_ok=True)
        return os.path.join(asurf.SYSTEM_FRAMEWORK, "moto-test_smali", "x.smali")

    def test_iadb_manager_methods(self):
        # a missing file must degrade to an empty probe, never raise
        self.assertEqual(asurf.probe_adb_manager_api()["methods"], [])
        self.write(asurf.REL_IADBMANAGER, IADB_FIXTURE)
        probe = asurf.probe_adb_manager_api()
        self.assertIn("isAdbWifiSupported", probe["methods"])
        self.assertIn("getAdbWirelessPort", probe["methods"])
        self.assertIn("enablePairingByQrCode", probe["methods"])
        self.assertEqual(len(probe["methods"]), 3)

    def test_settings_keys(self):
        self.write(asurf.REL_SETTINGS_GLOBAL, SETTINGS_FIXTURE)
        probe = asurf.probe_settings_keys()
        self.assertEqual(probe["keys"]["adb_enabled"], 1)
        self.assertEqual(probe["keys"]["adb_wifi_enabled"], 2)
        self.assertEqual(probe["keys"]["development_settings_enabled"], 3)
        self.assertEqual(probe["keys"]["hidden_api_policy"], 4)

    def test_uid_constants(self):
        self.write(asurf.REL_PROCESS, PROCESS_FIXTURE)
        probe = asurf.probe_shell_uid()
        self.assertEqual(probe["uids"]["SHELL_UID"]["value"], "0x7d0")
        self.assertEqual(probe["uids"]["ROOT_UID"]["value"], "0x0")

    def test_component_gate_parses_root_and_system_only(self):
        self.write(asurf.REL_ACTIVITY_MANAGER, GATE_FIXTURE)
        probe = asurf.probe_component_gate()
        self.assertTrue(probe["found"])
        self.assertEqual(probe["allowed_app_ids"], [0, 1000])
        self.assertFalse(probe["shell_allowed"])

    def test_component_gate_missing_method(self):
        self.write(asurf.REL_ACTIVITY_MANAGER, ".class public LX\n.super Ljava/lang/Object\n")
        probe = asurf.probe_component_gate()
        self.assertFalse(probe["found"])

    def test_adbd_init_rc(self):
        self.write(asurf.REL_ADBD_INIT_RC, INIT_RC_FIXTURE)
        probe = asurf.probe_adbd_apex()
        self.assertTrue(probe["root_seclabel"])
        self.assertIn("u:r:su:s0", probe["root_seclabel"][0][1])

    def test_boot_classpath_jar_extraction(self):
        self.write(asurf.REL_ENTERPRISE_BOOTCP, BOOTCP_FIXTURE)
        probe = asurf.probe_adbd_apex()
        values = [e["value"] for e in probe["moto_boot_classpath_jars"]]
        self.assertEqual(values, ["/apex/com.motorola.enterprise/javalib/framework-moto-enterprise.jar"])

    def test_transport_types(self):
        self.write(asurf.REL_TRANSPORT_TYPE, TRANSPORT_FIXTURE)
        probe = asurf.probe_wireless_debugging()
        names = {t["name"]: t["value"] for t in probe["transport_types"]}
        self.assertEqual(names, {"USB": "0x0", "WIFI": "0x1"})

    def test_su_gateway_hit(self):
        rel = self.vendor_tree()
        self.write(rel, SU_HIT_FIXTURE)
        probe = asurf.probe_vendor_gateway_scan()
        self.assertEqual(len(probe["su_gateway_hits"]), 1)
        self.assertIn("/system/xbin/su", probe["su_gateway_hits"][0]["text"])

    def test_benign_paths_not_reported_as_su(self):
        rel = self.vendor_tree()
        self.write(rel,
                   'const-string v0, "/system/bin/surfaceflinger"\n'
                   'const-string v1, "/system/bin/sh"\n')
        probe = asurf.probe_vendor_gateway_scan()
        self.assertEqual(probe["su_gateway_hits"], [])

    def test_cmd_adb_ignores_help_text(self):
        self.write(asurf.REL_ADBSHELLCOMMAND,
                   '    const-string/jumbo v1, "is-wifi-supported"\n'
                   '    const-string v1, "  is-wifi-supported"\n')
        probe = asurf.probe_cmd_adb()
        self.assertEqual([c["value"] for c in probe["subcommands"]], ["is-wifi-supported"])


class RepoTreeTests(unittest.TestCase):
    """Integration: the probes must reproduce the documented findings on the
    real decompiled tree."""

    @classmethod
    def setUpClass(cls):
        cls.report = {}
        for name, probe in asurf.PROBES:
            cls.report[name] = probe()

    def test_adb_settings_keys_present(self):
        keys = self.report["settings_keys"]["keys"]
        self.assertEqual(keys["adb_enabled"], 46)
        self.assertEqual(keys["adb_wifi_enabled"], 51)
        self.assertEqual(keys["development_settings_enabled"], 925)
        self.assertEqual(keys["hidden_api_policy"], 1391)

    def test_wireless_debugging_binder_surface(self):
        methods = self.report["adb_manager_api"]["methods"]
        for m in ("isAdbWifiSupported", "isAdbWifiQrSupported", "enablePairingByQrCode",
                  "enablePairingByPairingCode", "getAdbWirelessPort", "getPairedDevices",
                  "unpairDevice", "allowWirelessDebugging", "denyWirelessDebugging"):
            self.assertIn(m, methods)

    def test_manage_debugging_enforced(self):
        gates = self.report["adb_service_gates"]
        self.assertGreaterEqual(gates["manage_debugging_checks"], 10)
        self.assertEqual(gates["first_check_line"], 767)
        self.assertEqual(gates["observed_keys"][0]["key"], "adb_enabled")
        self.assertEqual(gates["observed_keys"][1]["key"], "adb_wifi_enabled")

    def test_adbd_started_and_stopped_via_ctl_properties(self):
        gates = self.report["adb_service_gates"]
        self.assertTrue(gates["ctl_start_adbd"])
        self.assertTrue(gates["ctl_stop_adbd"])
        self.assertTrue(gates["tls_server_prop"])

    def test_cmd_adb_subcommands(self):
        values = [c["value"] for c in self.report["cmd_adb"]["subcommands"]]
        self.assertIn("is-wifi-supported", values)
        self.assertIn("is-wifi-qr-supported", values)

    def test_wireless_debugging_plumbing(self):
        w = self.report["wireless_debugging"]
        self.assertTrue(any(v == "adb-tls-pairing" for _, v in w["pairing_mdns_service"]))
        self.assertTrue(w["nsd_register"])
        self.assertTrue(any(v == "service.adb.tls.port" for _, v in w["tls_port_prop"]))
        self.assertTrue(any(v == "adbd" for _, v in w["adbd_local_socket"]))
        types = {t["name"]: t["value"] for t in w["transport_types"]}
        self.assertEqual(types, {"USB": "0x0", "WIFI": "0x1"})

    def test_shell_uid_and_shared_user(self):
        s = self.report["shell_uid"]
        self.assertEqual(s["uids"]["SHELL_UID"]["value"], "0x7d0")
        self.assertEqual(s["uids"]["ROOT_UID"]["value"], "0x0")
        self.assertTrue(any(e["value"] == "android.uid.shell" for e in s["shell_shared_user"]))

    def test_shell_cannot_reach_unexported_components(self):
        gate = self.report["component_gate"]
        self.assertTrue(gate["found"])
        self.assertEqual(gate["allowed_app_ids"], [0, 1000])
        self.assertFalse(gate["shell_allowed"])

    def test_app_process_entry_points(self):
        a = self.report["app_process"]
        names = [m["method"] for m in a["wrapper_init"]]
        self.assertIn("execApplication", names)
        self.assertIn("main", names)
        self.assertTrue(a["runtime_init_present"])
        self.assertTrue(a["system_main"])

    def test_binder_transport_primitives(self):
        b = self.report["binder_transport"]
        self.assertTrue(b["add_service"])
        self.assertTrue(b["get_service"])
        self.assertTrue(b["intent_put_extra_ibinder"])
        self.assertTrue(b["bundle_put_binder"])

    def test_hidden_api_levers(self):
        h = self.report["hidden_api"]
        self.assertTrue(h["set_hidden_api_exemptions"])
        self.assertTrue(h["set_enforcement_policy"])
        self.assertTrue(h["hidden_api_policy_key"])

    def test_adbd_apex_root_seclabel(self):
        a = self.report["adbd_apex"]
        self.assertTrue(a["service_line"])
        self.assertIn("--root_seclabel=u:r:su:s0", a["service_line"][0][1])
        jars = [e["value"] for e in a["moto_boot_classpath_jars"]]
        self.assertTrue(any("framework-moto-enterprise.jar" in j for j in jars))
        self.assertTrue(any("framework-moto-secure.jar" in j for j in jars))

    def test_no_su_gateway_in_vendor_frameworks(self):
        v = self.report["vendor_gateway_scan"]
        self.assertEqual(v["su_gateway_hits"], [])
        self.assertGreaterEqual(len(v["scanned_roots"]), 8)

    def test_moto_settings_authority(self):
        m = self.report["moto_settings_authority"]
        self.assertEqual(m["authority"], "com.motorola.android.providers.settings")
        self.assertEqual(m["authority_line"], 23)

    def test_moto_enterprise_permission_gate(self):
        m = self.report["moto_authorizer"]
        self.assertEqual(m["permission_line"], 54)


class CliTests(unittest.TestCase):
    def test_cli_json_runs_and_parses(self):
        out = subprocess.run(
            [sys.executable, TOOL_PATH, "--format", "json"],
            capture_output=True, text=True, cwd=REPO_ROOT, check=True,
        )
        report = json.loads(out.stdout)
        self.assertIn("settings_keys", report)
        self.assertIn("vendor_gateway_scan", report)

    def test_cli_missing_root_reports_error_not_crash(self):
        out = subprocess.run(
            [sys.executable, TOOL_PATH, "--format", "json", "--root", tempfile.mkdtemp()],
            capture_output=True, text=True, cwd=REPO_ROOT, check=True,
        )
        report = json.loads(out.stdout)
        # every probe must degrade to an error/empty entry, never raise
        for name, _ in asurf.PROBES:
            self.assertIn(name, report)


if __name__ == "__main__":
    unittest.main()
