#!/usr/bin/env python3
"""Static security checks over the decompiled framework in this repository.

Every rule below encodes a concrete, previously observed weakness in the smali
that ships on `lagos` (moto g06, MT6768, Android 15 / API 35).  The goal is not
to be a general-purpose analyser: it is to keep the findings in
`docs/security-report.md` reproducible, so a reviewer can re-run one command and
see the same call sites.

Usage:
  python3 tools/security-audit.py
  python3 tools/security-audit.py --root moto --out report.md

Rules:

  binder_no_caller_check
      A class whose name ends in `Service`, `ServiceImpl` or `ManagerImpl` and
      whose `.super` is a Binder `$Stub` is a system-service entry point.  Any
      `public` method on it that never calls a caller check
      (`checkEnterpriseAdapterApp`, `enforceCalling*`, `checkCalling*`,
      `getCallingUid`, `getCallingPid`) is reachable by any process that can
      bind to the service.  Callback stubs (`Foo$1`, `IWhatever$Stub`) are
      excluded on purpose: the system calls into those, they do not accept
      third-party calls.  Measured on the tree, `MotoEnterpriseLicenseManagerImpl
      -> enroll()` and `-> isCallerLicensed()` are the two methods in that
      service without a check.

  exported_receiver
      `Context.registerReceiver(receiver, filter, flags)` with `flags == 0x2`
      is `Context.RECEIVER_EXPORTED` (Context.smali:515).  If the intent action
      is also an OEM-specific string, any app can deliver it.

  prefix_package_gate
      A gate that reads `ActivityThread.currentOpPackageName()` and compares
      with `String.startsWith` is a package allow-list keyed on a client
      supplied name.  `CameraOntimAccessUtil` and `CameraTinnoAccessUtil` both
      do this; the value ultimately comes from an overridable
      `Application.getOpPackageName()`.
"""

import argparse
import os
import re
import sys

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# Tokens that prove a Binder method did try to attribute its caller.
CALLER_CHECKS = (
    "checkEnterpriseAdapterApp",
    "enforceCallingPermission",
    "enforceCallingOrSelfPermission",
    "checkCallingPermission",
    "checkCallingOrSelfPermission",
    "getCallingUid",
    "getCallingPid",
)

# Context.smali:515 -- RECEIVER_EXPORTED.
RECEIVER_EXPORTED = 0x2

_CONST_RE = re.compile(r"^\s*const(?:/4|/16)?\s+\w+,\s*(0x[0-9a-fA-F]+|-?\d+)\s*$")
_PUBLIC_METHOD_RE = re.compile(r"^\.method\s+(.+?)\s+([\w$<>]+)\(", re.M)


def iter_smali(root):
    for dirpath, _, files in os.walk(root):
        for f in files:
            if f.endswith(".smali"):
                yield os.path.join(dirpath, f)


def read_text(path):
    with open(path, encoding="utf-8", errors="ignore") as fh:
        return fh.read()


def split_methods(text):
    """Yields (signature, start_line, body_lines) for each `.method` block."""
    lines = text.split("\n")
    i = 0
    while i < len(lines):
        line = lines[i]
        if line.startswith(".method "):
            start = i
            sig = line
            body = []
            i += 1
            while i < len(lines) and not lines[i].startswith(".end method"):
                body.append(lines[i])
                i += 1
            yield sig, start + 1, body
        i += 1


def is_stub_impl(text):
    """True for a concrete class that extends a Binder `$Stub`."""
    for line in text.split("\n"):
        if line.startswith(".super "):
            sup = line.split()[-1]
            return sup.endswith("$Stub;")
    return False


# Service-side implementation classes. Callback stubs named `Foo$1` or
# `IBar$Stub` are the system calling into an app, not an app calling in.
_SERVICE_IMPL_RE = re.compile(r"(Service|ServiceImpl|ManagerImpl|ServiceImplBase)$")


def rule_binder_no_caller_check(path, text):
    if not is_stub_impl(text):
        return []
    cls = ""
    for line in text.split("\n"):
        if line.startswith(".class "):
            cls = line.split()[-1].lstrip("L").rstrip(";").replace("/", ".")
            break
    if not _SERVICE_IMPL_RE.search(cls):
        return []
    findings = []
    for sig, start, body in split_methods(text):
        if " public " not in " " + sig + " ":
            continue
        # Compiler-generated methods are not part of the attack surface.
        if "$r8$lambda$" in sig or "access$" in sig or "<clinit>" in sig:
            continue
        joined = "\n".join(body)
        if any(tok in joined for tok in CALLER_CHECKS):
            continue
        # Constructors cannot be reached over Binder.
        if "<init>" in sig:
            continue
        findings.append({
            "rule": "binder_no_caller_check",
            "file": path,
            "line": start,
            "class": cls,
            "detail": sig.strip(),
        })
    return findings


def rule_exported_receiver(path, text):
    if "registerReceiver" not in text:
        return []
    findings = []
    for sig, start, body in split_methods(text):
        joined = "\n".join(body)
        if "Landroid/content/Context;->registerReceiver(" not in joined:
            continue
        exported = False
        for line in body:
            m = _CONST_RE.match(line)
            if not m:
                continue
            try:
                val = int(m.group(1), 0)
            except ValueError:
                continue
            if val == RECEIVER_EXPORTED:
                exported = True
                break
        if not exported:
            continue
        action = None
        for line in body:
            if "const-string" in line and '"' in line and "." in line:
                candidate = line.split('"')[1]
                if "." in candidate:
                    action = candidate
                    break
        findings.append({
            "rule": "exported_receiver",
            "file": path,
            "line": start,
            "class": os.path.basename(path)[:-6],
            "detail": action or "(action built at runtime)",
        })
    return findings


def rule_prefix_package_gate(path, text):
    if "currentOpPackageName" not in text or "startsWith" not in text:
        return []
    line = None
    for idx, l in enumerate(text.split("\n"), 1):
        if "Landroid/app/ActivityThread;->currentOpPackageName()" in l:
            line = idx
            break
    if line is None:
        return []
    return [{
        "rule": "prefix_package_gate",
        "file": path,
        "line": line,
        "class": os.path.basename(path)[:-6],
        "detail": "currentOpPackageName() matched with String.startsWith",
    }]


RULES = (
    rule_binder_no_caller_check,
    rule_exported_receiver,
    rule_prefix_package_gate,
)


def scan(root):
    findings = []
    for path in iter_smali(root):
        text = read_text(path)
        for rule in RULES:
            findings.extend(rule(path, text))
    return findings


def rel(path, root):
    try:
        return os.path.relpath(path, root)
    except ValueError:
        return path


def render(findings, root):
    order = ("binder_no_caller_check", "exported_receiver", "prefix_package_gate")
    by_rule = {r: [] for r in order}
    for f in findings:
        by_rule.setdefault(f["rule"], []).append(f)

    lines = ["# Security audit\n"]
    lines.append(f"- root: `{rel(root, REPO_ROOT)}`")
    lines.append(f"- findings: **{len(findings)}**\n")
    titles = {
        "binder_no_caller_check": "Binder entry points without a caller check",
        "exported_receiver": "Exported broadcast receivers",
        "prefix_package_gate": "Client-controlled package gates",
    }
    for rule in order:
        hits = by_rule.get(rule, [])
        lines.append(f"## {titles.get(rule, rule)} ({len(hits)})\n")
        if not hits:
            lines.append("_none_\n")
            continue
        lines.append("| location | subject |")
        lines.append("| --- | --- |")
        for h in sorted(hits, key=lambda x: (x["file"], x["line"])):
            lines.append(f"| `{rel(h['file'], root)}:{h['line']}` | `{h['detail']}` |")
        lines.append("")
    return "\n".join(lines)


def main(argv=None):
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default=os.path.join(REPO_ROOT, "moto"),
                    help="directory of decompiled smali to scan")
    ap.add_argument("--out", metavar="FILE", help="write a markdown report")
    args = ap.parse_args(argv)

    if not os.path.isdir(args.root):
        print(f"not a directory: {args.root}", file=sys.stderr)
        return 2

    findings = scan(args.root)
    report = render(findings, args.root)
    if args.out:
        with open(args.out, "w", encoding="utf-8") as fh:
            fh.write(report)
        print(f"report -> {args.out}")
    print(report)
    return 0


if __name__ == "__main__":
    sys.exit(main())
