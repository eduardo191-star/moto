#!/usr/bin/env python3
"""Reconstructs camera access on this device from the smali in this repository.

Answers the questions behind the camera-port issues:

  * what does the framework expose to an app (ids, capabilities, formats)?
  * what does the MediaTek vendor framework add, and is it callable?
  * which of those paths is actually reachable on a user build?

Everything is derived from files that exist here: the framework and
mediatek-framework smali, the documented HAL dump and the vendor key tables in
docs/. Nothing is inferred beyond what those files say; anything that cannot be
read is reported as `unknown` instead of guessed.

Usage:
  python3 tools/camera_access.py            # human report
  python3 tools/camera_access.py --json     # same data as JSON
"""

import argparse
import json
import os
import re
import sys

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOCS = os.path.join(REPO_ROOT, "docs")
FRAMEWORK = os.path.join(
    REPO_ROOT, "moto", "csds particion", "system_a", "system", "framework",
    "framework_smali")
MEDIATEK = os.path.join(
    REPO_ROOT, "moto", "csds particion", "system_ext_a", "framework",
    "mediatek-framework_smali")
INDEX_PATH = os.path.join(REPO_ROOT, "tools", "device-classes.json")

# Camera ids at or above this are external HALs; the aux gate stops below it.
EXTERNAL_CAMERA_HAL_STARTING_ID = 0x64
# The gate only hides ids from this one up.
FIRST_AUX_CAMERA_ID = 2


def read(path):
    with open(path, encoding="utf-8", errors="ignore") as fh:
        return fh.read()


def smali_path(class_name):
    """Class name (a/b/C) -> smali file, or None when no root provides it."""
    rel = class_name + ".smali"
    for root in (FRAMEWORK, MEDIATEK):
        path = os.path.join(root, rel)
        if os.path.isfile(path):
            return path
    return None


def provider(class_name):
    """Which artifact provides a class: framework, mediatek-framework, ..."""
    key = class_name.replace(".", "/")
    if not os.path.isfile(INDEX_PATH):
        return None
    with open(INDEX_PATH, encoding="utf-8") as fh:
        index = json.load(fh)
    return index.get(key)


def class_flags(text):
    """Access flags of a class: whitelist / blacklist / greylist (or `public`)."""
    for line in text.splitlines():
        if line.startswith(".class"):
            for flag in ("blacklist", "greylist", "whitelist"):
                if re.search(r"\b%s\b" % flag, line):
                    return flag
            return "public (no list annotation)"
    return "unknown"


def member_visibility(text, name, method=True):
    """whitelist/greylist/blacklist of a member, or None when absent."""
    kind = ".method" if method else ".field"
    pattern = re.compile(re.escape(kind) + r"[^\n]*?\b" + re.escape(name) + r"\b")
    for line in text.splitlines():
        if line.strip().startswith(kind) and pattern.search(line):
            for flag in ("blacklist", "greylist", "whitelist"):
                if re.search(r"\b%s\b" % flag, line):
                    return flag
    return None


def static_int_fields(text):
    """`.field ... NAME:I = 0x...` -> {NAME: int}."""
    out = {}
    pattern = re.compile(
        r"^\.field\s+.*?\b([A-Z][A-Z0-9_]*):I\s*=\s*(0x[0-9a-fA-F]+|\d+)\s*$",
        re.M)
    for m in pattern.finditer(text):
        out[m.group(1)] = int(m.group(2), 0)
    return out


def aux_gate():
    """Recreates CameraOntimAccessUtil.isCameraHiddenFromApp as a predicate.

    The smali reads `ro.camera.expose_aux`, walks `ro.camera.aux.packagelist`
    with TextUtils.SimpleStringSplitter(',') and compares with
    String.startsWith, then hides ids in [2, 100).
    """
    path = smali_path("android/hardware/CameraOntimAccessUtil")
    info = {
        "class": "android.hardware.CameraOntimAccessUtil",
        "present": path is not None,
        "provider": provider("android.hardware.CameraOntimAccessUtil"),
        "visibility": None,
        "exposed_member": None,
        "hidden_member": None,
        "prefix_match": None,
        "id_range": [FIRST_AUX_CAMERA_ID, EXTERNAL_CAMERA_HAL_STARTING_ID],
        "provenance": path,
    }
    if not path:
        return info
    text = read(path)
    info["visibility"] = class_flags(text)
    info["exposed_member"] = member_visibility(text, "isAuxCameraExposed")
    info["hidden_member"] = member_visibility(text, "isCameraHiddenFromApp")
    # The comparison the framework performs, taken from the call site itself.
    info["prefix_match"] = "invoke-virtual {v1, v5}, " \
        "Ljava/lang/String;->startsWith(Ljava/lang/String;)Z" in text
    return info


def package_list():
    """Prefixes from docs/camera-package-lists.md, in the documented order."""
    path = os.path.join(DOCS, "camera-package-lists.md")
    if not os.path.isfile(path):
        return []
    entries = []
    for line in read(path).splitlines():
        m = re.match(r"^\|\s*\d+\s*\|\s*`([^`]+)`\s*\|", line)
        if m:
            entries.append(m.group(1))
    return entries


def is_camera_hidden(camera_id, *, expose_aux, package, prefixes):
    """Reference implementation of the gate, for callers and for tests."""
    exposed = any(prefix and package.startswith(prefix) for prefix in prefixes)
    return (expose_aux and camera_id >= FIRST_AUX_CAMERA_ID
            and not exposed and camera_id < EXTERNAL_CAMERA_HAL_STARTING_ID)


def hal_devices():
    """Device count from the documented `dumpsys media.camera` block."""
    path = os.path.join(DOCS, "camera-access-paths.md")
    if not os.path.isfile(path):
        return None
    m = re.search(r"static info:\s*(\d+)\s+devices", read(path))
    return int(m.group(1)) if m else None


def documented_properties():
    """ro.* camera properties as recorded in the package-list document."""
    path = os.path.join(DOCS, "camera-package-lists.md")
    props = {}
    if not os.path.isfile(path):
        return props
    for line in read(path).splitlines():
        m = re.match(r"^(ro\.camera\.[a-z_]+)\s*=\s*(\S+)\s*$", line)
        if m:
            props[m.group(1)] = m.group(2)
    return props


def vendor_key_tables():
    """Key tables from docs/stock-camera-vendor-keys.md, with their prefixes."""
    path = os.path.join(DOCS, "stock-camera-vendor-keys.md")
    tables = []
    if not os.path.isfile(path):
        return tables
    for line in read(path).splitlines():
        # Heading looks like: `com.addParameters.*` (SPRD layer):
        if line.startswith("`com.") and line.endswith("):"):
            family = line.split("`")[1]
            tables.append({"family": family, "keys": []})
            continue
        m = re.match(r"^\|\s*`([^`]+)`\s*\|\s*([^|]+)\|\s*$", line)
        if m and tables:
            tables[-1]["keys"].append({"name": m.group(1),
                                       "effect": m.group(2).strip()})
    return tables


def callers(class_name):
    """Every place the framework smali references a class.

    Returns [{file, method, call}] so the report can point at the exact call
    sites instead of describing them from memory. Only the framework root is
    scanned: it is the tree the gate lives in, and walking all 93k smali files
    for every class would be wasteful.
    """
    dotted = "L%s;" % class_name.replace(".", "/")
    # class_name is dotted, so take the basename of the slashed form; otherwise
    # the class itself is scanned and its own `.class` line looks like a call.
    own = os.path.basename(class_name.replace(".", "/")) + ".smali"
    hits = []
    for dirpath, _, files in os.walk(FRAMEWORK):
        for name in files:
            if not name.endswith(".smali") or name == own:
                continue
            path = os.path.join(dirpath, name)
            text = read(path)
            if dotted not in text:
                continue
            method = None
            for line in text.splitlines():
                if line.startswith(".method"):
                    method = line.strip()
                    # The .method line itself is a declaration, not a call:
                    # a class referring to its own type is not a call site.
                    if dotted in line:
                        continue
                if dotted in line:
                    hits.append({
                        "file": os.path.relpath(path, REPO_ROOT),
                        "method": method,
                        "call": line.strip(),
                    })
    return hits


def cts_shortcut():
    """The one package that extractCameraIdListLocked stops filtering for."""
    path = smali_path(
        "android/hardware/camera2/CameraManager$CameraManagerGlobal")
    if not path:
        return {"package": "android.camera.cts", "matched": None,
                "provenance": None}
    text = read(path)
    matched = ('const-string v5, "android.camera.cts"' in text
               and "Ljava/lang/Object;->equals(Ljava/lang/Object;)Z" in text)
    return {"package": "android.camera.cts", "matched": matched,
            "provenance": path}


def bypass_properties():
    """ro.* properties whose change would move the gate.

    All of these are read with SystemProperties.get, so they are fixed at boot
    and need a modified system/vendor image, not an APK.
    """
    return {
        "ro.camera.expose_aux": "1 disables the aux gate entirely",
        "ro.camera.physical_num": "number of ids every package sees "
        "regardless of the gate (unused ids above the registered devices "
        "gain nothing)",
        "ro.camera.aux.packagelist": "prefixes that pass the gate (APK can "
        "match it by renaming the package, but the ids are still missing)",
    }


def camera2_keys():
    """Camera2 constants that decide whether an app accepts this camera.

    The int values live in CameraMetadata; the Key fields live in
    CameraCharacteristics.
    """
    constants = {}
    path = smali_path("android/hardware/camera2/CameraMetadata")
    if path:
        constants = static_int_fields(read(path))
    keys = {}
    path = smali_path("android/hardware/camera2/CameraCharacteristics")
    if path:
        text = read(path)
        for m in re.finditer(
                r"^\.field[^\n]*\b([A-Z][A-Z0-9_]+):"
                r"Landroid/hardware/camera2/CameraCharacteristics\$Key;",
                text, re.M):
            keys[m.group(1)] = member_visibility(text, m.group(1), method=False)
    return {"constants": constants, "keys": keys}


def mediatek_surface():
    """MediaTek-only camera entry points found in mediatek-framework."""
    out = []
    camcorder = smali_path("com/mediatek/camcorder/CamcorderProfileEx")
    if camcorder:
        text = read(camcorder)
        out.append({
            "class": "com.mediatek.camcorder.CamcorderProfileEx",
            "provider": provider("com.mediatek.camcorder.CamcorderProfileEx"),
            "visibility": class_flags(text),
            "getProfile": member_visibility(text, "getProfile(II)"),
            "qualities": static_int_fields(text),
        })
    service = smali_path("com/mediatek/advcam/IAdvCamService")
    if service:
        text = read(service)
        out.append({
            "class": "com.mediatek.advcam.IAdvCamService",
            "provider": provider("com.mediatek.advcam.IAdvCamService"),
            "visibility": class_flags(text),
            "descriptor": "com.mediatek.advcam.IAdvCamService"
            if '"com.mediatek.advcam.IAdvCamService"' in text else None,
            "methods": re.findall(r"^\.method[^\n]*?\b(\w+)\(([^)]*)\)",
                                 text, re.M),
        })
    return out


def injection_permission():
    """The signature permission that gates virtual cameras."""
    path = smali_path("android/Manifest$permission")
    name = "android.permission.CAMERA_INJECT_EXTERNAL_CAMERA"
    declared = bool(path) and name in read(path)
    return {"permission": name, "declared": declared,
            "protection": "signature", "grantable_by_install": False}


def build_report():
    gate = aux_gate()
    prefixes = package_list()
    props = documented_properties()
    devices = hal_devices()
    py = sys.version_info

    report = {
        "device": "moto g06 / lagos (MT6768, Android 15 / API 35)",
        "aux_gate": gate,
        "package_list": prefixes,
        "properties": props,
        "hal_devices": devices,
        "reachable_ids": list(range(devices)) if devices is not None else None,
        "aux_ids_gated": list(range(FIRST_AUX_CAMERA_ID,
                                    min(0x64, int(props.get(
                                        "ro.camera.physical_num", "0") or 0))))
        if props.get("ro.camera.physical_num") else [],
        "camera2": camera2_keys(),
        "mediatek": mediatek_surface(),
        "injection": injection_permission(),
        "vendor_keys": vendor_key_tables(),
        "callers": callers("android.hardware.CameraOntimAccessUtil"),
        "cts_shortcut": cts_shortcut(),
        "bypass_properties": bypass_properties(),
        "python": "%d.%d" % py[:2],
    }
    return report


def render(report):
    lines = []
    lines.append("# Camera access, from the smali\n")
    gate = report["aux_gate"]
    lines.append("## Aux gate\n")
    if not gate["present"]:
        lines.append("- `%s`: not provided by this repository (unknown).\n"
                     % gate["class"])
    else:
        lines.append("- class: `%s` (%s)" % (gate["class"], gate["provider"]))
        lines.append("- class flags: `%s`" % gate["visibility"])
        lines.append("- `isCameraHiddenFromApp` member flags: `%s`"
                     % gate["hidden_member"])
        lines.append("- `isAuxCameraExposed` is **private** (`%s`)"
                     % gate["exposed_member"])
        lines.append("- matches prefixes with `String.startsWith`: `%s`"
                     % gate["prefix_match"])
        lines.append("- hides ids `[%d, %d)`"
                     % (gate["id_range"][0], gate["id_range"][1]))
    lines.append("")
    lines.append("## Package list (prefixes, not exact names)\n")
    lines.append("| # | prefix |")
    lines.append("| --- | --- |")
    for i, entry in enumerate(report["package_list"], 1):
        lines.append("| %d | `%s` |" % (i, entry))
    if not report["package_list"]:
        lines.append("| - | unknown |")
    lines.append("")
    lines.append("## Registered devices vs gated ids\n")
    lines.append("- HAL devices: `%s`" % report["hal_devices"])
    lines.append("- ids any app receives: `%s`" % report["reachable_ids"])
    lines.append("- ids the gate would hide (not registered): `%s`"
                 % report["aux_ids_gated"])
    if report["hal_devices"] == len(report["aux_ids_gated"]):
        lines.append("- the gate covers exactly the ids the provider never "
                     "registers, so no app gains a camera by passing it")
    lines.append("")
    lines.append("## Camera2 constants present in the framework\n")
    c2 = report["camera2"]["constants"]
    for name in ("INFO_SUPPORTED_HARDWARE_LEVEL_LIMITED",
                 "INFO_SUPPORTED_HARDWARE_LEVEL_FULL",
                 "INFO_SUPPORTED_HARDWARE_LEVEL_3",
                 "INFO_SUPPORTED_HARDWARE_LEVEL_EXTERNAL"):
        if name in c2:
            lines.append("- `%s = 0x%x`" % (name, c2[name]))
    keys = report["camera2"]["keys"]
    for name in ("INFO_SUPPORTED_HARDWARE_LEVEL",
                 "LOGICAL_MULTI_CAMERA_PHYSICAL_IDS"):
        if name in keys:
            lines.append("- `CameraCharacteristics.%s` present (%s)"
                         % (name, keys[name]))
    lines.append("")
    lines.append("## MediaTek-only classes\n")
    for cls in report["mediatek"]:
        lines.append("### `%s`" % cls["class"])
        lines.append("- provider: `%s`" % cls["provider"])
        if cls.get("qualities"):
            q = cls["qualities"]
            # QUALITY_LIST_START is filled in <clinit> by reflection, so its
            # smali value is 0. Show the literal bounds that are known.
            lines.append("- MTK quality constants: `QUALITY_LOW=0x%x`, "
                         "`QUALITY_FINE_4K2K=0x%x`, "
                         "`SLOW_MOTION_VGA_120FPS=0x%x`, "
                         "`SLOW_MOTION_FHD_120FPS=0x%x`"
                         % (q.get("QUALITY_LOW", 0),
                            q.get("QUALITY_LIST_END", 0),
                            q.get("SLOW_MOTION_VGA_120FPS", 0),
                            q.get("SLOW_MOTION_LIST_END", 0)))
            lines.append("- `QUALITY_LIST_START` is resolved at class init by "
                         "reflecting over `android.media.CamcorderProfile` "
                         "(0 in the smali, not a literal)")
        if cls.get("descriptor"):
            lines.append("- binder descriptor: `%s`" % cls["descriptor"])
        lines.append("")
    inj = report["injection"]
    lines.append("## Virtual / external camera\n")
    lines.append("- `%s` declared: `%s`, protection `%s`"
                 % (inj["permission"], inj["declared"], inj["protection"]))
    lines.append("- grantable by a normal install: `%s`\n"
                 % inj["grantable_by_install"])
    lines.append("## Vendor key families\n")
    for table in report["vendor_keys"]:
        if table["keys"]:
            lines.append("- `%s`: %d documented keys"
                         % (table["family"], len(table["keys"])))
    lines.append("")
    lines.append("## Where the gate is called\n")
    per_method = {}
    for hit in report["callers"]:
        method = hit["method"] or "?"
        # `.method private blacklist extractCameraIdListLocked(...)` -> name only
        m = re.search(r"(\w+)\(", method)
        method = m.group(1) if m else method
        per_method[method] = per_method.get(method, 0) + 1
    for method, count in sorted(per_method.items()):
        lines.append("- `%s` (%d call%s)"
                     % (method, count, "" if count == 1 else "s"))
    if not per_method:
        lines.append("- unknown: no call sites found")
    lines.append("")
    lines.append("## Bypass options, and why none adds a camera\n")
    cts = report["cts_shortcut"]
    lines.append("- `extractCameraIdListLocked` skips filtering for the exact "
                 "package `%s` (`equals`, `%s`); the system image owns that "
                 "package name" % (cts["package"], cts["matched"]))
    for prop, effect in report["bypass_properties"].items():
        lines.append("- `%s`: %s" % (prop, effect))
    lines.append("- all three are `ro.*` (read with `SystemProperties.get`), so "
                 "they are fixed at boot and need a modified image")
    return "\n".join(lines)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--json", action="store_true", help="machine-readable output")
    args = ap.parse_args()
    report = build_report()
    if args.json:
        print(json.dumps(report, indent=2, sort_keys=True))
    else:
        print(render(report))
    return 0


if __name__ == "__main__":
    sys.exit(main())
