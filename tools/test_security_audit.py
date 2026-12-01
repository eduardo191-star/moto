"""Tests for tools/security-audit.py.

The repository only ships a read-only dump of the device (JARs, APEXes and their
smali), so the audit has no dependencies and is tested on a synthetic tree that
mirrors the layout the decompile workflow produces:

    moto/<partition>_a/<artifact>_smali/<pkg>/<Class>.smali

Run with:  python3 -m unittest discover -s tools -p 'test_*.py'
"""

import importlib.util
import os
import sys
import tempfile
import textwrap
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
SCRIPT = os.path.join(HERE, "security-audit.py")


def load_module():
    spec = importlib.util.spec_from_file_location("security_audit", SCRIPT)
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    return module


sa = load_module()


def write(root, relative, content):
    path = os.path.join(root, relative)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as fh:
        fh.write(textwrap.dedent(content))
    return path


class SecurityAuditTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.repo = self.tmp.name
        self.smali = os.path.join(
            self.repo, "moto", "csds particion", "system_a", "system", "framework",
            "vendor_smali",
        )

    def tearDown(self):
        self.tmp.cleanup()

    def test_smali_roots_finds_decompiled_payloads(self):
        write(self.smali, "com/vendor/Thing.smali", ".class public Lcom/vendor/Thing;\n")
        write(self.smali, "com/vendor/notes.txt", "not code\n")
        self.assertEqual(sa.smali_roots(self.repo), [self.smali])

    def test_components_count_classes_per_artifact(self):
        write(self.smali, "com/vendor/A.smali", ".class public Lcom/vendor/A;\n")
        write(self.smali, "com/vendor/B.smali", ".class public Lcom/vendor/B;\n")
        write(self.smali, "com/vendor/sub/C.smali", ".class public Lcom/vendor/C;\n")
        self.assertEqual(sa.components(self.repo), [("vendor", "smali", 3)])

    def test_scan_reports_file_and_line(self):
        write(
            self.smali,
            "com/vendor/Shell.smali",
            """\
            .method public run()V
                const-string v1, "cat /proc/meminfo"
                invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
                invoke-virtual {v2, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
            .end method
            """,
        )
        hits = sa.scan(self.repo)
        self.assertIn("shell-exec", hits)
        path, line, text = hits["shell-exec"][0]
        self.assertTrue(path.endswith("com/vendor/Shell.smali"))
        self.assertEqual(line, 4)
        self.assertIn("Runtime;->exec", text)

    def test_scan_skips_generated_shims(self):
        write(
            self.smali,
            "com/vendor/Thing-IA.smali",
            """\
            .method public run()V
                invoke-virtual {v2, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
            .end method
            """,
        )
        self.assertEqual(sa.scan(self.repo), {})

    def test_scan_reports_sensitive_log_strings(self):
        write(
            self.smali,
            "com/vendor/Log.smali",
            """\
            .method public dump()V
                const-string v0, "device_token"
                invoke-static {v0}, Landroid/util/Log;->d(Ljava/lang/String;)I
            .end method
            """,
        )
        self.assertIn("log-sensitive", sa.scan(self.repo))

    def test_inventory_counts_binaries_by_extension(self):
        write(self.smali, "com/vendor/A.smali", ".class public Lcom/vendor/A;\n")
        write(self.repo, "moto/csds particion/vendor_a/framework/libfoo.so", "ELF")
        write(self.repo, "moto/csds particion/vendor_a/framework/foo.jar", "PK")
        inventory = sa.inventory(self.repo)
        self.assertEqual(inventory["moto"][".jar"], 1)
        self.assertEqual(inventory["moto"][".so"], 1)

    def test_middleware_lists_vendor_packages_only(self):
        write(self.smali, "com/mediatek/duraspeed/utils/X.smali", ".class public Lcom/mediatek/duraspeed/utils/X;\n")
        write(self.smali, "android/app/Y.smali", ".class public Landroid/app/Y;\n")
        packages = [pkg for pkg, _ in sa.middleware(self.repo)]
        self.assertTrue(any("/duraspeed/" in pkg for pkg in packages))
        self.assertFalse(any(pkg.endswith("android/app") for pkg in packages))

    def test_report_never_claims_a_cve_was_assigned(self):
        write(self.smali, "com/vendor/A.smali", ".class public Lcom/vendor/A;\n")
        report = sa.build_report(self.repo)
        self.assertIn("A CVE identifier is issued by a CNA", report)
        self.assertIn("## Components present in the dump", report)

    def test_cli_writes_report_file(self):
        write(self.smali, "com/vendor/A.smali", ".class public Lcom/vendor/A;\n")
        out = os.path.join(self.repo, "docs", "security-report.md")
        self.assertEqual(sa.main(["--repo", self.repo, "--out", out]), 0)
        with open(out, encoding="utf-8") as fh:
            self.assertIn("vendor", fh.read())


if __name__ == "__main__":
    unittest.main()
