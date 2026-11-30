#!/usr/bin/env python3
"""Builds a class index of this repository and audits an APK against it.

The repository mirrors the device: every JAR in the boot classpath, every APEX
payload and the csds partition, decompiled to smali. That makes it the reference
for "what can this phone actually resolve?", which is the only question that
matters when a ported APK dies with NoClassDefFoundError.

Usage:
  python3 tools/index-and-audit.py --index
  python3 tools/index-and-audit.py --audit <decompiled-apk-dir> [--out report.md]

A decompiled APK dir is what apktool/apkeditor leaves behind: it must contain
smali/, smali_classes2/, ... (or smali/classes*, smali/classes2*).
"""

import argparse
import json
import os
import re
import sys

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
INDEX_PATH = os.path.join(REPO_ROOT, "tools", "device-classes.json")


def smali_roots():
    """Every directory that holds decompiled classes, i.e. a `*_smali` payload."""
    roots = []
    for base in ("moto",):
        for dirpath, dirnames, _ in os.walk(os.path.join(REPO_ROOT, base)):
            keep = []
            for d in dirnames:
                if d.endswith("_smali"):
                    roots.append(os.path.join(dirpath, d))
                else:
                    keep.append(d)
            dirnames[:] = keep
    return roots


def class_name_from(rel_path):
    return rel_path[:-6].replace(os.sep, "/")


def build_index():
    """Maps every class the device provides to the artifact that provides it."""
    index = {}
    for root in smali_roots():
        artifact = os.path.basename(root)[:-len("_smali")]
        for dirpath, _, files in os.walk(root):
            for f in files:
                if not f.endswith(".smali"):
                    continue
                rel = os.path.relpath(os.path.join(dirpath, f), root)
                name = class_name_from(rel)
                # First provider wins: framework before APEX before vendor.
                index.setdefault(name, artifact)
    return index


def apk_classes_and_refs(apk_dir):
    """Classes the APK ships, plus every android/* type its code mentions."""
    bundled = set()
    refs = set()
    pattern = re.compile(r"L(android/[A-Za-z0-9_$/]+);")
    for dirpath, _, files in os.walk(apk_dir):
        for f in files:
            if not f.endswith(".smali"):
                continue
            path = os.path.join(dirpath, f)
            # Bundled class names come from the dex root, not from the file path,
            # because apktool layout nests them under smali/classes/ etc.
            text = open(path, encoding="utf-8", errors="ignore").read()
            m = re.search(r"^\.class\s+(?:\S+\s+)*L([A-Za-z0-9_$/]+);", text, re.M)
            if m:
                bundled.add(m.group(1))
            for r in pattern.finditer(text):
                refs.add(r.group(1))
    return bundled, refs


def usage_kinds(apk_dir, wanted):
    """How each missing type is used: load-forcing or only inside method bodies.

    One pass over the APK: `.field` and `.super`/`.implements` lines are the ones that
    make verification resolve a type, so only those decide whether a class fails to load.
    """
    kinds = {c: "cuerpo" for c in wanted}
    pattern = re.compile(r"L(android/[A-Za-z0-9_$/]+);")
    for dirpath, _, files in os.walk(apk_dir):
        for f in files:
            if not f.endswith(".smali"):
                continue
            text = open(os.path.join(dirpath, f), encoding="utf-8", errors="ignore").read()
            if "Landroid/" not in text:
                continue
            for line in text.split("\n"):
                t = line.strip()
                if t.startswith(".field"):
                    for m in pattern.finditer(t):
                        if m.group(1) in kinds:
                            kinds[m.group(1)] = "CAMPO"
                elif t.startswith(".super") or t.startswith(".implements"):
                    for m in pattern.finditer(t):
                        if m.group(1) in kinds:
                            kinds[m.group(1)] = "HEREDA"
    return kinds


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--index", action="store_true", help="rebuild the class index")
    ap.add_argument("--audit", metavar="APK_DIR", help="audit a decompiled APK")
    ap.add_argument("--out", metavar="FILE", help="write a markdown report")
    args = ap.parse_args()

    if args.index or (args.audit and not os.path.exists(INDEX_PATH)):
        index = build_index()
        os.makedirs(os.path.dirname(INDEX_PATH), exist_ok=True)
        with open(INDEX_PATH, "w", encoding="utf-8") as fh:
            json.dump(index, fh, separators=(",", ":"), sort_keys=True)
        print(f"index: {len(index)} classes -> {INDEX_PATH}")
        if not args.audit:
            return 0

    with open(INDEX_PATH, encoding="utf-8") as fh:
        index = json.load(fh)

    if not args.audit:
        print("nothing to do: pass --index or --audit")
        return 1

    bundled, refs = apk_classes_and_refs(args.audit)
    missing = sorted(r for r in refs if r not in index and r not in bundled)
    kinds = usage_kinds(args.audit, set(missing)) if missing else {}

    lines = []
    lines.append("# Framework API audit\n")
    lines.append(f"- device classes: **{len(index)}**")
    lines.append(f"- APK classes: **{len(bundled)}**")
    lines.append(f"- `android/*` references in the APK: **{len(refs)}**")
    lines.append(f"- references the device cannot resolve: **{len(missing)}**\n")

    critical = []
    if missing:
        lines.append("| class | usage |")
        lines.append("| --- | --- |")
        for cls in missing:
            kind = kinds[cls]
            if kind != "cuerpo":
                critical.append(cls)
            lines.append(f"| `{cls}` | {kind} |")
        lines.append("")
        lines.append("`HEREDA` and `CAMPO` break class loading; `cuerpo` only fails if that "
                     "code path runs.\n")
        if critical:
            lines.append("## Must be patched\n")
            for c in critical:
                lines.append(f"- `{c}`")
        else:
            lines.append("## Nothing blocks class loading\n")

    report = "\n".join(lines)
    if args.out:
        with open(args.out, "w", encoding="utf-8") as fh:
            fh.write(report)
        print(f"report -> {args.out}")
    print(report)
    return 0


if __name__ == "__main__":
    sys.exit(main())
