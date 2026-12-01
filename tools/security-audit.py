#!/usr/bin/env python3
"""Inventory and static security review of the binaries mirrored in this repo.

The repository is a raw dump of the Motorola moto g06 (`lagos`, MT6768,
Android 15 / API 35): every boot-classpath JAR and every APEX payload is
decompiled to smali, next to the original `.jar` / `.apex` / `.so` / `.apk`
files. This script walks that dump and prints a Markdown security report:

  * the components (frameworks) that are actually present;
  * the SEPolicy / SELinux label files shipped in the APEX payloads;
  * risky API use in the smali (world-readable/writable files, shell
    execution, reflective class loading, logging of secrets);
  * listener / middleware classes that look like they act on attacker
    supplied data;
  * fingerprint of binaries that are known to be closed-source vendor code.

It does not talk to a device and it does not prove exploitability: every
finding is a review *lead* tied to the exact file and line that produced it,
so it can be triaged and (if confirmed) turned into a report towards Motorola.

Usage:
  python3 tools/security-audit.py --repo . [--out docs/security-report.md]

The script only uses the standard library so it can run in the same
environment as the decompile workflow.
"""

import argparse
import json
import os
import re
import sys

# Classes analysed by the decompile workflow live in `<artifact>_smali` dirs.
SMALI_SUFFIX = "_smali"

# Directories that hold a non-code inventory worth reporting.
BINARY_SUFFIXES = (".so", ".jar", ".apk", ".apex", ".odex", ".vdex", ".oat", ".img")

# Patterns are deliberately anchored on smali instruction text so a hit can be
# traced back to a file and a line without parsing the whole language.
PATTERNS = {
    # mode 0x1 (WORLD_READABLE) / 0x2 (WORLD_WRITEABLE) / 0x0 (private)
    "world-mode": re.compile(r"const/16[^\n]*0x([123])\b[^\n]*\n[^\n]*Context;->openOrCreateDatabase"),
    "shell-exec": re.compile(r'Runtime;->exec(?:\s|\(|")'),
    "shell-start": re.compile(r"ProcessBuilder;->start"),
    "reflective-load": re.compile(r"Ljava/lang/Class;->forName"),
    "reflective-dex": re.compile(r"Ldalvik/system/(?:DexClassLoader|PathClassLoader);-><init>"),
    "crypto-md5": re.compile(r"Ljava/security/MessageDigest;->getInstance[^\n]*\"MD5\""),
    "crypto-ecb": re.compile(r"\"AES/ECB/PKCS5Padding\""),
    "webview-js": re.compile(r"Landroid/webkit/WebSettings;->setJavaScriptEnabled"),
    "webview-file": re.compile(r"Landroid/webkit/WebSettings;->setAllowFileAccess"),
    "trust-all": re.compile(r"Ljava/security/cert/X509TrustManager;"),
    # A constant that names a credential/PII and is passed to Log within a few
    # instructions: the shape of an accidental secret in logcat.
    "log-sensitive": re.compile(
        r'const-string [^\n]*"[^"\n]*(?i:(?:password|passwd|secret|token|api[_-]?key|imei|imsi|'
        r'advertis(?:er|ing)[_-]?id|android_id|msisdn|iccid))[^"\n]*"'
        r'[\s\S]{0,400}?Landroid/util/Log;->'
    ),
}

# Only javac-generated `-IA` / `-i18n` / `-IA` shims and `R$`/`R` resource classes
# are noise for the review; skip them when a hit is reported.
SKIP_NAME = re.compile(r"(?:-IA|-i18n|/R\$|/R\.smali$)")

# Vendor/middleware code that is not plain AOSP. These are the packages whose
# behaviour a Motorola report has to describe: enterprise, telemetry (duraspeed),
# OMADM/OTA, the MTK radio extensions and the fingerprint HAL client.
MIDDLEWARE = re.compile(
    r"(?:moto-enterprise|moto-enterprise-internal|/duraspeed/|/omadm/|"
    r"/mtkradioex/|com/fingerprints/extension)",
    re.IGNORECASE,
)


def walk(repo, suffix):
    for dirpath, dirnames, filenames in os.walk(repo):
        if ".git" in dirpath.split(os.sep):
            dirnames[:] = []
            continue
        for name in filenames:
            if name.endswith(suffix):
                yield os.path.join(dirpath, name)


def walk_dirs(repo, suffix):
    for dirpath, dirnames, _ in os.walk(repo):
        if ".git" in dirpath.split(os.sep):
            dirnames[:] = []
            continue
        for name in list(dirnames):
            if name.endswith(suffix):
                yield os.path.join(dirpath, name)


def rel(repo, path):
    return os.path.relpath(path, repo).replace(os.sep, "/")


def inventory(repo):
    """Per-top-level-directory counts, keyed by artifact suffix."""
    counts = {}
    for path in walk(repo, ""):
        if not path.endswith(BINARY_SUFFIXES):
            continue
        ext = os.path.splitext(path)[1]
        top = rel(repo, path).split("/")[0]
        counts.setdefault(top, {}).setdefault(ext, 0)
        counts[top][ext] += 1
    return counts


def smali_roots(repo):
    """Every `<artifact>_smali` directory in the dump."""
    return list(walk_dirs(repo, SMALI_SUFFIX))


def components(repo):
    """(artifact, kind, count) for every decompiled payload in the dump."""
    rows = []
    for root in smali_roots(repo):
        artifact = os.path.basename(root)[: -len(SMALI_SUFFIX)]
        total = sum(1 for _ in walk(root, ".smali"))
        if total:
            rows.append((artifact, "smali", total))
    return sorted(rows)


def scan(repo, patterns=PATTERNS):
    """{rule: [(file, line, text), ...]} for every rule that matches."""
    hits = {}
    roots = smali_roots(repo)
    if not roots:
        return hits
    for root in roots:
        for path in walk(root, ".smali"):
            if SKIP_NAME.search(rel(repo, path)):
                continue
            try:
                lines = open(path, encoding="utf-8", errors="ignore").read().splitlines()
            except OSError:
                continue
            text = "\n".join(lines)
            for rule, regex in patterns.items():
                for match in regex.finditer(text):
                    line_no = text.count("\n", 0, match.start()) + 1
                    hits.setdefault(rule, []).append((rel(repo, path), line_no, lines[line_no - 1].strip()))
    return hits


def middleware(repo, limit=40):
    """Smali packages whose path says they mediate phone/network state."""
    seen = {}
    for root in smali_roots(repo):
        for path in walk(root, ".smali"):
            r = rel(repo, path)
            if MIDDLEWARE.search(r):
                pkg = r.rsplit("/", 1)[0]
                seen[pkg] = seen.get(pkg, 0) + 1
    return sorted(seen.items(), key=lambda kv: (-kv[1], kv[0]))[:limit]


def sepolicies(repo):
    """SELinux/init policy files shipped inside the payloads."""
    out = []
    for path in walk(repo, ".policy"):
        out.append(rel(repo, path))
    for path in walk(repo, ".te"):
        out.append(rel(repo, path))
    for path in walk(repo, ".rc"):
        r = rel(repo, path)
        if "seclabel" in r or "/etc/init" in r:
            out.append(r)
    return sorted(set(out))


def build_report(repo):
    inv = inventory(repo)
    comps = components(repo)
    hits = scan(repo)
    mids = middleware(repo)
    policies = sepolicies(repo)

    lines = ["# moto g06 (`lagos`) — security review inventory", ""]
    lines.append("Generated by `tools/security-audit.py`. Every row is derived from a file in "
                 "this repository; nothing is fetched from the device.")
    lines.append("")
    lines.append("## Components present in the dump")
    lines.append("")
    lines.append("| top-level dir | file type | count |")
    lines.append("| --- | --- | ---: |")
    for top in sorted(inv):
        for ext in sorted(inv[top]):
            lines.append(f"| `{top}` | `{ext}` | {inv[top][ext]} |")
    lines.append("")
    lines.append("## Decompiled payloads")
    lines.append("")
    lines.append("| artifact | classes |")
    lines.append("| --- | ---: |")
    for artifact, _, total in comps:
        lines.append(f"| `{artifact}` | {total} |")
    lines.append("")
    lines.append("## Static rule hits")
    lines.append("")
    lines.append("Each hit is a review lead: the rule fires on an instruction, it does not "
                 "by itself prove a vulnerability. Confirm the surrounding call path, the "
                 "caller's UID/permission and the reachable entry point before reporting.")
    lines.append("")
    if not hits:
        lines.append("_No rule matched._")
    for rule in sorted(hits):
        found = hits[rule]
        lines.append(f"### `{rule}` ({len(found)} hits)")
        lines.append("")
        for path, line, text in found[:60]:
            lines.append(f"- `{path}:{line}` — `{text}`")
        if len(found) > 60:
            lines.append(f"- … {len(found) - 60} more")
        lines.append("")
    lines.append("## SELinux / init policy files")
    lines.append("")
    for path in policies[:200]:
        lines.append(f"- `{path}`")
    if len(policies) > 200:
        lines.append(f"- … {len(policies) - 200} more")
    lines.append("")
    lines.append("## Middleware / vendor entry points worth reviewing")
    lines.append("")
    for pkg, count in mids:
        lines.append(f"- `{pkg}` ({count} classes)")
    lines.append("")
    lines.append("## Naming a CVE")
    lines.append("")
    lines.append("A CVE identifier is issued by a CNA (Motorola/Google for Android, or MITRE) "
                 "*after* a report is accepted. This script cannot and does not assign one; "
                 "write the report with the file:line evidence above and request the "
                 "identifier from the vendor as part of the disclosure.")
    lines.append("")
    return "\n".join(lines)


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--repo", default=os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    ap.add_argument("--out", help="write the Markdown report to this file")
    ap.add_argument("--json", action="store_true", help="also print a machine readable summary")
    args = ap.parse_args(argv)

    repo = os.path.abspath(args.repo)
    if not os.path.isdir(os.path.join(repo, "moto")):
        print(f"warning: {repo} has no moto/ tree", file=sys.stderr)

    report = build_report(repo)
    if args.out:
        os.makedirs(os.path.dirname(os.path.abspath(args.out)), exist_ok=True)
        with open(args.out, "w", encoding="utf-8") as fh:
            fh.write(report)
    if args.json:
        hits = scan(repo)
        print(json.dumps({rule: len(found) for rule, found in hits.items()}, sort_keys=True))
    else:
        print(report)
    return 0


if __name__ == "__main__":
    sys.exit(main())
