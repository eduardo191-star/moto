"""Guards for docs/security-report.md.

The report is evidence, not prose: every `Name.smali:N` reference has to match a
file that exists in this checkout, at a line the file actually has. This catches
a report that drifts after the dump is regenerated, and keeps it from claiming
an identifier that no CNA has issued.
"""

import os
import re
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
REPORT = os.path.join(REPO, "docs", "security-report.md")

REFERENCE = re.compile(r"`(?:moto/[^`]*?/)?(?P<name>[A-Za-z0-9_$]+\.smali):(?P<line>\d+)")
CVE = re.compile(r"CVE-\d{4}-\d{4,}")


def index(repo):
    """{basename: [path, ...]} for every smali file in the dump."""
    found = {}
    for root, dirnames, filenames in os.walk(os.path.join(repo, "moto")):
        dirnames[:] = [d for d in dirnames if d != ".git"]
        for filename in filenames:
            if filename.endswith(".smali"):
                found.setdefault(filename, []).append(os.path.join(root, filename))
    return found


class SecurityReportTest(unittest.TestCase):
    def setUp(self):
        with open(REPORT, encoding="utf-8") as handle:
            self.text = handle.read()
        self.files = index(REPO)

    def test_report_exists_and_has_findings(self):
        self.assertIn("Resumen ejecutivo", self.text)
        self.assertIn("## 4. Hallazgos", self.text)
        self.assertGreater(len(REFERENCE.findall(self.text)), 10)

    def test_every_reference_names_a_file_in_the_dump(self):
        for name, _ in REFERENCE.findall(self.text):
            self.assertIn(name, self.files, name)

    def test_every_reference_is_inside_its_file(self):
        for name, line in REFERENCE.findall(self.text):
            full = self.files[name][0]
            with open(full, encoding="utf-8", errors="ignore") as handle:
                total = sum(1 for _ in handle)
            self.assertLessEqual(int(line), total, "{}:{}".format(name, line))

    def test_report_does_not_claim_a_cve_number(self):
        self.assertIn("Ningún CVE asignado", self.text)
        self.assertIsNone(CVE.search(self.text))


if __name__ == "__main__":
    unittest.main()
