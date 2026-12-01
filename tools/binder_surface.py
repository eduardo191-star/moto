#!/usr/bin/env python3
"""Inventory the Binder services registered by the smali in this repository.

`tools/security-audit.py` reports text patterns. This tool answers a narrower
question that matters for a security report: which system services do the
MediaTek/Motorola classes publish on `ServiceManager`, what operations does each
one expose over Binder, and does the server side check the caller's permission?

The dump only contains framework and vendor JARs (no APKs, no
`AndroidManifest.xml`, no SELinux policy), so every row is a *lead*: a service
whose transactions contain no `enforceCalling*` / `checkCalling*` is a candidate
for a report, not a demonstrated vulnerability. The implementation may check the
caller indirectly (for example by delegating to a component that does), which
has to be confirmed by reading the listed call path.

Two registration shapes are recognised:

  * AIDL server: a subclass of `...$Stub` whose constructor calls
    `ServiceManager.addService(name, this)`;
  * manual: any `ServiceManager.addService(name, <binder>)` call elsewhere.

Usage:
  python3 tools/binder_surface.py --repo .            # Markdown on stdout
  python3 tools/binder_surface.py --repo . --json     # machine readable
  python3 tools/binder_surface.py --repo . --md out.md
"""

import argparse
import json
import os
import re
import sys

SMALI_SUFFIX = "_smali"

ADD_SERVICE = "Landroid/os/ServiceManager;->addService("

# Calls that make the server side of a Binder transaction reject a caller.
GUARD = re.compile(
    r"enforceCallingOrSelfPermission|enforceCallingPermission|"
    r"checkCallingOrSelfPermission|checkCallingPermission|"
    r"enforceCallingOrSelfUriPermission|enforceCallingUriPermission|"
    r"getCallingUid|getCallingPid|getCallingUserHandle|"
    r"TelephonyPermissions;|SmsPermissions;"
)

# Binder plumbing that is not an operation of the interface.
PLUMBING = frozenset({
    "asInterface",
    "onTransact",
    "asBinder",
    "getInterfaceDescriptor",
    "getInterfaceVersion",
    "getInterfaceHash",
    "getDefaultTransactionName",
    "getMaxTransactionId",
    "getTransactionName",
})

CLASS_RE = re.compile(r"^\.class\b.*\sL(?P<name>[^;]+);")
SUPER_RE = re.compile(r"^\.super\s+L(?P<name>[^;]+);")
INTERFACE_RE = re.compile(r"^\.implements\s+L(?P<name>[^;]+);")
METHOD_RE = re.compile(r"^\.method\b.*?\s(?P<name>[^\s(]+)\(")
STRING_RE = re.compile(r'^const-string(?:/jumbo)? (?P<register>v\d+), "(?P<value>(?:[^"\\]|\\.)*)"')
MOVE_RE = re.compile(r"^move-object(?:/from16)? (?P<dst>v\d+), (?P<src>v\d+)")
ARGS_RE = re.compile(r"\{([^}]*)\}")
FIELD_RE = re.compile(
    r"^(?P<op>iget|sget)-object(?:/from16)? (?P<dst>v\d+), .*?"
    r"L(?P<owner>[^;]+);->(?P<field>[^:]+):L(?P<type>[^;]+);"
)

# Packages written by the OEM (or its SoC vendor) rather than AOSP. A finding in
# these is something Motorola/MediaTek can patch; an AOSP one belongs upstream.
VENDOR_PACKAGE = re.compile(
    r"^(?:com/mediatek|com/motorola|vendor/|mediatek/|com/fingerprints|com/tms)"
)



def walk(root, suffix):
    """Every file under `root` ending in `suffix`, skipping `.git`."""
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames[:] = [d for d in dirnames if d != ".git"]
        for name in filenames:
            if name.endswith(suffix):
                yield os.path.join(dirpath, name)


def smali_roots(repo):
    return [os.path.join(base, name) for base, dirs, _ in os.walk(repo)
            if ".git" not in base.split(os.sep)
            for name in dirs if name.endswith(SMALI_SUFFIX)]


def rel(repo, path):
    return os.path.relpath(path, repo).replace(os.sep, "/")


def parse(path):
    """Return (header, methods) for a smali file.

    `header` holds the class name, superclass and implemented interfaces.
    `methods` maps a method name to the list of its instruction bodies, so the
    same name can appear more than once (synthetic bridge methods do).
    """
    header = {"class": None, "super": None, "implements": []}
    methods = {}
    name = body = None
    try:
        handle = open(path, encoding="utf-8", errors="ignore")
    except OSError:
        return header, methods
    with handle:
        for line in handle:
            line = line.rstrip("\n")
            if name is None:
                match = CLASS_RE.match(line)
                if match:
                    header["class"] = match.group("name")
                    continue
                match = SUPER_RE.match(line)
                if match:
                    header["super"] = match.group("name")
                    continue
                match = INTERFACE_RE.match(line)
                if match:
                    header["implements"].append(match.group("name"))
                    continue
            if line.startswith(".method"):
                match = METHOD_RE.match(line)
                name = match.group("name") if match else "?"
                body = []
            elif line.startswith(".end method") and name is not None:
                methods.setdefault(name, []).append(body)
                name = body = None
            elif name is not None:
                body.append(line)
    return header, methods


def resolve(body, register, upto):
    """What `register` holds just before `body[upto]`.

    Returns `("string", value)`, `("field", type)`, `("this", None)` or None.
    The search walks backwards through `move-object` aliases and stops at the
    first write it cannot interpret, so a register reused later in the method
    (a log message, a status code) is never mistaken for the service name.
    """
    seen = set()
    for line in reversed(body[:upto]):
        stripped = line.strip()
        match = STRING_RE.match(stripped)
        if match and match.group("register") == register:
            return ("string", match.group("value"))
        match = MOVE_RE.match(stripped)
        if match and match.group("dst") == register:
            src = match.group("src")
            if src in seen:
                return None
            seen.add(register)
            register = src
            continue
        match = FIELD_RE.match(stripped)
        if match and match.group("dst") == register:
            return ("field", match.group("type"))
        if stripped.startswith("new-instance") or stripped.startswith("move-object/16"):
            if re.search(r"\b" + re.escape(register) + r"\b", stripped.split(",", 1)[0] + ","):
                return None
        # A write to the register we are following invalidates older values.
        if re.match(r"(?:const|move|iget|sget|invoke|new-instance|array)", stripped) \
                and not stripped.startswith(("if-", "goto", "return", "invoke-")):
            first = stripped.split(",", 1)[0]
            if re.search(r"\b" + re.escape(register) + r"\s*$", first):
                return None
    if register == "p0":
        return ("this", None)
    return None


def scan(repo):
    """One pass over the dump: class headers, methods, and addService calls."""
    classes = {}   # fqcn -> path
    headers = {}   # path -> header
    methods = {}   # path -> {name: [body, ...]}
    calls = []     # (path, method, service_name, binder_origin)
    for root in smali_roots(repo):
        for path in walk(root, ".smali"):
            header, method_map = parse(path)
            if not header["class"]:
                continue
            classes[header["class"]] = path
            headers[path] = header
            methods[path] = method_map
            for method_name, bodies in method_map.items():
                for body in bodies:
                    for index, line in enumerate(body):
                        if ADD_SERVICE not in line:
                            continue
                        match = ARGS_RE.search(line)
                        if not match:
                            continue
                        args = [arg.strip() for arg in match.group(1).split(",")]
                        if len(args) < 2:
                            continue
                        name = resolve(body, args[0], index)
                        if not name or name[0] != "string":
                            continue
                        binder = resolve(body, args[1], index)
                        calls.append((path, method_name, name[1], binder))
    return classes, headers, methods, calls


def _find_line(path, needle):
    try:
        with open(path, encoding="utf-8", errors="ignore") as handle:
            for number, line in enumerate(handle, 1):
                if needle in line:
                    return number
    except OSError:
        pass
    return None


def _is_stub(class_name, by_name):
    """`com/x/IFoo` -> `com/x/IFoo$Stub` when that class exists in the dump."""
    if not class_name:
        return None
    candidate = class_name + "$Stub"
    return candidate if candidate in by_name else None


def _implementation(interface, by_name, headers):
    """The class extending `<interface>$Stub` (the AIDL server), if present."""
    stub = _is_stub(interface, by_name)
    if not stub:
        return None
    for class_name, path in by_name.items():
        if headers[path]["super"] == stub:
            return path
    return None


def _surface(interface, by_name, methods):
    """Public operations declared on the interface, minus Binder plumbing."""
    path = by_name.get(interface)
    if not path:
        return []
    return sorted(name for name in methods[path] if name not in PLUMBING)


def _guards(path, methods):
    """{method: whether its body contains a caller-identity check}."""
    if not path:
        return {}
    return {name: any(GUARD.search("\n".join(body)) for body in bodies)
            for name, bodies in methods[path].items()}


def analyse(repo):
    classes, headers, methods, calls = scan(repo)

    rows = []
    seen = set()
    for path, method_name, service, binder in calls:
        if (service, path) in seen:
            continue
        seen.add((service, path))

        registrar = headers[path].get("class")
        impl = None
        if binder and binder[0] == "this" and headers[path]["super"] \
                and headers[path]["super"].endswith("$Stub"):
            impl = path
        elif binder and binder[0] == "field":
            impl = classes.get(binder[1])

        interface = None
        if impl:
            superclass = headers[impl]["super"] or ""
            if superclass.endswith("$Stub"):
                interface = superclass[: -len("$Stub")]
        elif registrar:
            for candidate in headers[path]["implements"]:
                if _is_stub(candidate, classes):
                    interface = candidate
                    break

        # Only a real AIDL interface (present in the dump, with a Stub) has a
        # transaction surface; a plain binder field (`Object`, an internal helper)
        # is reported without one instead of guessing.
        if interface and not _is_stub(interface, classes):
            interface = None

        if impl is None and interface:
            impl = _implementation(interface, classes, headers)

        surface = _surface(interface, classes, methods)
        guards = _guards(impl, methods)
        unguarded = [name for name in surface if guards.get(name) is False]
        vendor = bool(VENDOR_PACKAGE.search(registrar or "")) or \
            bool(impl and VENDOR_PACKAGE.search(headers[impl]["class"] or ""))

        rows.append({
            "service": service,
            "vendor": vendor,
            "interface": interface,
            "registrar": registrar,
            "registrar_method": method_name,
            "file": rel(repo, path),
            "line": _find_line(path, ADD_SERVICE),
            "implementation": rel(repo, impl) if impl else None,
            "transactions": surface,
            "guarded_transactions": sum(1 for name in surface if guards.get(name)),
            "unguarded_transactions": unguarded,
        })
    return sorted(rows, key=lambda row: (row["service"], row["file"]))


def _guarded_ratio(row):
    total = len(row["transactions"])
    return (row["guarded_transactions"] / total) if total else None


def build_markdown(rows):
    lines = [
        "# Binder services registered in the dump",
        "",
        "Generated by `tools/binder_surface.py`. `transactions` counts the public "
        "operations declared on the AIDL Stub and `guarded` how many of them contain "
        "a caller-identity check in the server implementation.",
        "",
        "A missing check is a *lead*: the implementation may delegate to a component "
        "that does check the caller, so confirm the call path before reporting.",
        "",
        "| service | type | interface | transactions | guarded | implementation |",
        "| --- | --- | --- | ---: | ---: | --- |",
    ]
    for row in rows:
        lines.append("| `{}` | {} | `{}` | {} | {}/{} | `{}` |".format(
            row["service"],
            "OEM" if row["vendor"] else "AOSP",
            row["interface"] or "-",
            len(row["transactions"]),
            row["guarded_transactions"],
            len(row["transactions"]),
            row["implementation"] or "-",
        ))
    lines.append("")

    flagged = [row for row in rows if row["unguarded_transactions"]]
    if not flagged:
        lines.append("_No registered service exposes an unguarded transaction._")
        return "\n".join(lines)

    lines.append("## Services with operations that contain no caller check")
    lines.append("")
    for row in flagged:
        lines.append("### `{}`{}".format(row["service"], "" if row["vendor"] else " (AOSP)"))
        lines.append("")
        lines.append("- registered from `{}:{}` (`{}.{}`)".format(
            row["file"], row["line"], row["registrar"], row["registrar_method"]))
        lines.append("- interface: `{}`".format(row["interface"]))
        lines.append("- implementation: `{}`".format(row["implementation"]))
        for name in row["unguarded_transactions"]:
            lines.append("- `{}`".format(name))
        lines.append("")
    return "\n".join(lines)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--repo", default=os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    parser.add_argument("--json", action="store_true", help="print the rows as JSON")
    parser.add_argument("--md", help="write the Markdown report to this file")
    args = parser.parse_args(argv)

    rows = analyse(os.path.abspath(args.repo))
    if args.json:
        print(json.dumps(rows, indent=2, sort_keys=True))
        return 0
    report = build_markdown(rows)
    if args.md:
        os.makedirs(os.path.dirname(os.path.abspath(args.md)), exist_ok=True)
        with open(args.md, "w", encoding="utf-8") as handle:
            handle.write(report)
    print(report)
    return 0


if __name__ == "__main__":
    sys.exit(main())
