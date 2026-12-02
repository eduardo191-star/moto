#!/usr/bin/env python3
"""Extract the adb / shell / root / developer-options surface of `lagos` from smali.

Every finding in `docs/adb-shell-and-shizuku-client.md` is pinned to a file:line
in this repository.  This tool re-derives those findings from the decompiled
tree so a reviewer can re-run one command and see the same evidence, and so the
document goes stale loudly (via tests/test_adb_surface.py) if the tree changes.

Usage:
  python3 tools/adb-surface.py
  python3 tools/adb-surface.py --root moto --format md
  python3 tools/adb-surface.py --format json --out report.json

Probes:

  settings_keys          adb / development / hidden-api keys in Settings$Global
  adb_manager_api        the IAdbManager binder surface (wireless debugging etc.)
  adb_service_gates      MANAGE_DEBUGGING enforcement and how AdbService drives adbd
  cmd_adb                the `cmd adb` subcommands built into AdbShellCommand
  wireless_debugging     pairing (NSD), the TLS port property, the adbd socket
  shell_uid              uid 2000: constant, shared user, component-access gate
  app_process            the app_process entry points a shell-spawned server needs
  binder_transport       ways to hand an IBinder from the server to an app
  hidden_api             hidden-API exemption levers present in this build
  adbd_apex              the adbd APEX init.rc flags and the moto boot classpath
  vendor_gateway_scan    su / root / exec gateways in the Motorola and MediaTek smali
"""

import argparse
import json
import os
import re
import sys

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

SYSTEM_FRAMEWORK = os.path.join("moto", "csds particion", "system_a", "system", "framework")
APEX_SYSTEM = os.path.join("moto", "apex", "system_a", "system", "apex")

REL_SETTINGS_GLOBAL = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "android", "provider", "Settings$Global.smali")
REL_IADBMANAGER = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "android", "debug", "IAdbManager.smali")
REL_ADBSERVICE = os.path.join(SYSTEM_FRAMEWORK, "services_smali", "com", "android", "server", "adb", "AdbService.smali")
REL_ADBSHELLCOMMAND = os.path.join(SYSTEM_FRAMEWORK, "services_smali", "com", "android", "server", "adb", "AdbShellCommand.smali")
REL_PAIRING_THREAD = os.path.join(SYSTEM_FRAMEWORK, "services_smali", "com", "android", "server", "adb",
                                  "AdbDebuggingManager$PairingThread.smali")
REL_PORT_POLLER = os.path.join(SYSTEM_FRAMEWORK, "services_smali", "com", "android", "server", "adb",
                               "AdbDebuggingManager$AdbConnectionPortPoller.smali")
REL_ADB_THREAD = os.path.join(SYSTEM_FRAMEWORK, "services_smali", "com", "android", "server", "adb",
                              "AdbDebuggingManager$AdbDebuggingThread.smali")
REL_TRANSPORT_TYPE = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "android", "debug", "AdbTransportType.smali")
REL_PROCESS = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "android", "os", "Process.smali")
REL_PMS = os.path.join(SYSTEM_FRAMEWORK, "services_smali", "com", "android", "server", "pm", "PackageManagerService.smali")
REL_ACTIVITY_MANAGER = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "android", "app", "ActivityManager.smali")
REL_WRAPPER_INIT = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "com", "android", "internal", "os", "WrapperInit.smali")
REL_RUNTIME_INIT = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "com", "android", "internal", "os", "RuntimeInit.smali")
REL_ACTIVITY_THREAD = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "android", "app", "ActivityThread.smali")
REL_SERVICE_MANAGER = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "android", "os", "ServiceManager.smali")
REL_INTENT = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "android", "content", "Intent.smali")
REL_BUNDLE = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "android", "os", "Bundle.smali")
REL_VMRUNTIME = os.path.join(APEX_SYSTEM, "com.google.android.art_compressed_extracted", "javalib",
                             "core-libart_smali", "dalvik", "system", "VMRuntime.smali")
REL_APPLICATION_INFO = os.path.join(SYSTEM_FRAMEWORK, "framework_smali", "android", "content", "pm", "ApplicationInfo.smali")
REL_ADBD_INIT_RC = os.path.join(APEX_SYSTEM, "com.google.android.adbd_compressed_extracted", "etc", "init.rc")
REL_ENTERPRISE_BOOTCP = os.path.join(APEX_SYSTEM, "com.motorola.enterprise-signed_extracted",
                                     "etc", "classpaths", "bootclasspath.pb")
REL_SECURE_BOOTCP = os.path.join(APEX_SYSTEM, "com.motorola.motosecure-signed_extracted",
                                 "etc", "classpaths", "bootclasspath.pb")
REL_MOTO_SETTINGS = os.path.join(SYSTEM_FRAMEWORK, "moto-core_services_smali", "com", "motorola", "android",
                                 "provider", "MotorolaSettings.smali")
REL_MOTO_AUTHORIZER = os.path.join(APEX_SYSTEM, "com.motorola.enterprise-signed_extracted", "javalib",
                                   "service-moto-enterprise_smali", "com", "motorola", "server", "enterprise",
                                   "a11n", "Authorizer.smali")
REL_MOTOPROXYD_RC = os.path.join(APEX_SYSTEM, "com.motorola.enterprise-signed_extracted", "etc", "motoproxyd.rc")

FIELD_RE = re.compile(r"^\.field public static final (?:\S+\s+)?(\w+):\S+\s*=\s*(\"[^\"]*\"|0x[0-9a-fA-F]+|-?\d+)")
METHOD_RE = re.compile(r"^\.method public \w+ ?\(?")
CONST_RE = re.compile(r"const-string(?:/jumbo)?\s+\w+,\s*\"([^\"]*)\"|const(?:/4|/16|/jumbo)?\s+\w+,\s*(0x[0-9a-fA-F]+|-?\d+)")


def read_lines(rel):
    path = os.path.join(REPO_ROOT, rel)
    if not os.path.exists(path):
        return None
    with open(path, encoding="utf-8", errors="ignore") as fh:
        return fh.read().split("\n")


def find_lines(lines, needle):
    if lines is None:
        return []
    return [(i + 1, ln.strip()) for i, ln in enumerate(lines) if needle in ln]


def const_values(lines, needle):
    """const-string / const values on lines containing `needle`."""
    out = []
    for no, ln in find_lines(lines, needle):
        m = CONST_RE.search(ln)
        if m:
            out.append((no, m.group(1) if m.group(1) is not None else m.group(2)))
    return out


def field_values(lines):
    out = []
    for i, ln in enumerate(lines or []):
        m = FIELD_RE.match(ln.strip())
        if m:
            out.append((i + 1, m.group(1), m.group(2)))
    return out


def method_names(lines, prefix=".method public"):
    out = []
    for i, ln in enumerate(lines or []):
        if ln.startswith(prefix):
            out.append((i + 1, ln.strip().split("(")[0].split()[-1]))
    return out


def walk_smali(rel_dir):
    base = os.path.join(REPO_ROOT, rel_dir)
    if not os.path.isdir(base):
        return
    for dirpath, _, files in os.walk(base):
        for f in files:
            if f.endswith(".smali"):
                yield os.path.join(dirpath, f)


def rel_display(path):
    return os.path.relpath(path, REPO_ROOT)


# --------------------------------------------------------------------------- probes

def probe_settings_keys():
    lines = read_lines(REL_SETTINGS_GLOBAL)
    keys = {}
    for name in ("adb_enabled", "adb_wifi_enabled", "development_settings_enabled", "hidden_api_policy"):
        hits = find_lines(lines, ' = "%s"' % name)
        keys[name] = hits[0][0] if hits else None
    return {"file": REL_SETTINGS_GLOBAL, "keys": keys}


def probe_adb_manager_api():
    lines = read_lines(REL_IADBMANAGER)
    methods = [name for _, name in method_names(lines, ".method public abstract")]
    return {"file": REL_IADBMANAGER, "methods": methods}


def probe_adb_service_gates():
    lines = read_lines(REL_ADBSERVICE)
    gates = find_lines(lines, "android.permission.MANAGE_DEBUGGING")
    return {
        "file": REL_ADBSERVICE,
        "manage_debugging_checks": len(gates),
        "first_check_line": gates[0][0] if gates else None,
        "ctl_start_adbd": find_lines(lines, '"ctl.start"'),
        "ctl_stop_adbd": find_lines(lines, '"ctl.stop"'),
        "adbd_service_name": find_lines(lines, '"adbd"'),
        "tls_server_prop": find_lines(lines, "persist.adb.tls_server.enable"),
        "observed_keys": [
            {"key": k, "line": hits[0][0]}
            for k in ("adb_enabled", "adb_wifi_enabled")
            for hits in [find_lines(lines, '"%s"' % k)]
            if hits
        ],
    }


def probe_cmd_adb():
    lines = read_lines(REL_ADBSHELLCOMMAND)
    cmds = [(no, v) for no, v in const_values(lines, "is-wifi") if not v.startswith(" ")]
    return {"file": REL_ADBSHELLCOMMAND, "subcommands": [{"value": v, "line": no} for no, v in cmds]}


def probe_wireless_debugging():
    pairing = read_lines(REL_PAIRING_THREAD)
    poller = read_lines(REL_PORT_POLLER)
    thread = read_lines(REL_ADB_THREAD)
    transport = read_lines(REL_TRANSPORT_TYPE)
    return {
        "pairing_mdns_service": const_values(pairing, "adb-tls-pairing"),
        "pairing_file": REL_PAIRING_THREAD,
        "nsd_register": find_lines(pairing, "NsdManager;->registerService"),
        "tls_port_prop": const_values(poller, "service.adb.tls.port"),
        "port_poller_file": REL_PORT_POLLER,
        "adbd_local_socket": const_values(thread, '"adbd"'),
        "adb_thread_file": REL_ADB_THREAD,
        "transport_types": [{"name": name, "value": value, "line": no}
                            for no, name, value in field_values(transport)],
        "transport_file": REL_TRANSPORT_TYPE,
    }


def probe_shell_uid():
    process = read_lines(REL_PROCESS)
    pms = read_lines(REL_PMS)
    uids = {}
    for no, name, value in field_values(process):
        if name in ("SHELL_UID", "ROOT_UID", "SYSTEM_UID"):
            uids[name] = {"value": value, "line": no}
    shell_shared_user = find_lines(pms, '"android.uid.shell"')
    return {
        "process_file": REL_PROCESS,
        "uids": uids,
        "shell_shared_user": [{"line": no, "value": v} for no, v in const_values(pms, "android.uid.shell")],
        "pms_file": REL_PMS,
    }


def probe_component_gate():
    lines = read_lines(REL_ACTIVITY_MANAGER)
    if lines is None:
        return {"file": REL_ACTIVITY_MANAGER, "allowed_app_ids": [], "shell_allowed": False, "found": False}
    start = None
    for no, ln in enumerate(lines, 1):
        if ".method public static blacklist canAccessUnexportedComponents" in ln:
            start = no
            break
    if start is None:
        return {"file": REL_ACTIVITY_MANAGER, "allowed_app_ids": [], "shell_allowed": False, "found": False}
    body = []
    for ln in lines[start:]:
        if ln.startswith(".end method"):
            break
        body.append(ln)
    ids = []
    for ln in body:
        m = re.search(r"const/16\s+\w+,\s*(0x[0-9a-fA-F]+|\d+)", ln)
        if m:
            ids.append(int(m.group(1), 0))
    # appId == 0 (root) is tested with if-eqz on the appId register, not a const.
    if any(re.search(r"if-eqz\s+v0\b", ln) for ln in body):
        ids.append(0)
    allowed = sorted(set(ids))
    return {
        "file": REL_ACTIVITY_MANAGER,
        "method_line": start,
        "allowed_app_ids": allowed,
        "shell_allowed": 2000 in allowed,
        "found": True,
    }


def probe_app_process():
    wrapper = read_lines(REL_WRAPPER_INIT)
    runtime = read_lines(REL_RUNTIME_INIT)
    thread = read_lines(REL_ACTIVITY_THREAD)
    return {
        "wrapper_init": [{"line": no, "method": name} for no, name in method_names(wrapper, ".method public static blacklist")],
        "wrapper_file": REL_WRAPPER_INIT,
        "runtime_init_present": bool(method_names(runtime, ".method")),
        "runtime_file": REL_RUNTIME_INIT,
        "system_main": find_lines(thread, ".method public static greylist systemMain()"),
        "thread_file": REL_ACTIVITY_THREAD,
    }


def probe_binder_transport():
    sm = read_lines(REL_SERVICE_MANAGER)
    intent = read_lines(REL_INTENT)
    bundle = read_lines(REL_BUNDLE)
    return {
        "add_service": find_lines(sm, ".method public static greylist addService"),
        "get_service": find_lines(sm, ".method public static greylist getService(Ljava/lang/String;)"),
        "service_manager_file": REL_SERVICE_MANAGER,
        "intent_put_extra_ibinder": find_lines(intent, ".method public greylist putExtra(Ljava/lang/String;Landroid/os/IBinder;)"),
        "intent_file": REL_INTENT,
        "bundle_put_binder": find_lines(bundle, ".method public whitelist putBinder"),
        "bundle_file": REL_BUNDLE,
    }


def probe_hidden_api():
    vm = read_lines(REL_VMRUNTIME)
    appinfo = read_lines(REL_APPLICATION_INFO)
    settings = read_lines(REL_SETTINGS_GLOBAL)
    return {
        "set_hidden_api_exemptions": find_lines(vm, "setHiddenApiExemptions"),
        "vmruntime_file": REL_VMRUNTIME,
        "set_enforcement_policy": find_lines(appinfo, ".method public greylist-max-o setHiddenApiEnforcementPolicy"),
        "application_info_file": REL_APPLICATION_INFO,
        "hidden_api_policy_key": find_lines(settings, '"hidden_api_policy"'),
        "settings_file": REL_SETTINGS_GLOBAL,
    }


def probe_adbd_apex():
    rc = read_lines(REL_ADBD_INIT_RC)
    service_line = find_lines(rc, "service adbd")
    root_seclabel = find_lines(rc, "root_seclabel")
    jar_re = re.compile(r"/apex/[^\x00-\x1f\"' ]*?\.jar")
    bootcp = []
    for rel in (REL_ENTERPRISE_BOOTCP, REL_SECURE_BOOTCP):
        lines = read_lines(rel)
        if lines is None:
            continue
        for no, ln in enumerate(lines, 1):
            if "javalib" in ln:
                m = jar_re.search(ln)
                bootcp.append({"file": rel, "line": no, "value": m.group(0) if m else ln.strip()})
    return {
        "init_rc_file": REL_ADBD_INIT_RC,
        "service_line": service_line,
        "root_seclabel": root_seclabel,
        "moto_boot_classpath_jars": bootcp,
    }


SU_EXACT = {"su", "/system/bin/su", "/system/xbin/su", "/system/xbin/mu", "magisk"}


def probe_vendor_gateway_scan():
    """Look for su / root-exec gateways in the Motorola and MediaTek smali."""
    vendor_roots = [
        os.path.join(SYSTEM_FRAMEWORK, d)
        for d in sorted(os.listdir(os.path.join(REPO_ROOT, SYSTEM_FRAMEWORK)))
        if d.startswith("moto") and d.endswith("_smali")
    ]
    vendor_roots += [
        os.path.join("moto", "csds particion", "system_ext_a", "framework", d)
        for d in sorted(os.listdir(os.path.join(REPO_ROOT, "moto", "csds particion", "system_ext_a", "framework")))
        if d.startswith("mediatek") and d.endswith("_smali")
    ]
    for d in ("com.motorola.enterprise-signed_extracted", "com.motorola.motosecure-signed_extracted"):
        vendor_roots += [
            os.path.join(APEX_SYSTEM, d, "javalib", "service-moto-enterprise_smali"),
            os.path.join(APEX_SYSTEM, d, "javalib", "service-moto-secure_smali"),
            os.path.join(APEX_SYSTEM, d, "javalib", "framework-moto-enterprise_smali"),
            os.path.join(APEX_SYSTEM, d, "javalib", "framework-moto-secure_smali"),
            os.path.join(APEX_SYSTEM, d, "etc", "motoproxyd.rc"),
        ]
    su_hits = []
    exec_hits = []
    for root in vendor_roots:
        full = os.path.join(REPO_ROOT, root)
        if os.path.isfile(full):
            targets = [full]
        elif os.path.isdir(full):
            targets = list(walk_smali(root))
        else:
            continue
        for path in targets:
            rel = rel_display(path)
            with open(path, encoding="utf-8", errors="ignore") as fh:
                for no, ln in enumerate(fh, 1):
                    if "Runtime;->exec" in ln:
                        exec_hits.append({"file": rel, "line": no, "text": ln.strip()})
                    if "u:r:su" in ln:
                        su_hits.append({"file": rel, "line": no, "text": ln.strip()})
                        continue
                    m = CONST_RE.search(ln)
                    if m and m.group(1) is not None and m.group(1) in SU_EXACT:
                        su_hits.append({"file": rel, "line": no, "text": ln.strip()})
    return {
        "su_gateway_hits": su_hits,
        "runtime_exec_hits": exec_hits,
        "scanned_roots": [rel_display(os.path.join(REPO_ROOT, r)) for r in vendor_roots
                          if os.path.exists(os.path.join(REPO_ROOT, r))],
    }


def probe_moto_settings_authority():
    lines = read_lines(REL_MOTO_SETTINGS)
    auth = find_lines(lines, "com.motorola.android.providers.settings")
    return {"file": REL_MOTO_SETTINGS, "authority_line": auth[0][0] if auth else None,
            "authority": "com.motorola.android.providers.settings" if auth else None}


def probe_moto_authorizer():
    lines = read_lines(REL_MOTO_AUTHORIZER)
    perm = find_lines(lines, "com.motorola.permission.READ_MOTO_DEVICE_POLICY_STATE")
    return {"file": REL_MOTO_AUTHORIZER, "permission_line": perm[0][0] if perm else None}


PROBES = [
    ("settings_keys", probe_settings_keys),
    ("adb_manager_api", probe_adb_manager_api),
    ("adb_service_gates", probe_adb_service_gates),
    ("cmd_adb", probe_cmd_adb),
    ("wireless_debugging", probe_wireless_debugging),
    ("shell_uid", probe_shell_uid),
    ("component_gate", probe_component_gate),
    ("app_process", probe_app_process),
    ("binder_transport", probe_binder_transport),
    ("hidden_api", probe_hidden_api),
    ("adbd_apex", probe_adbd_apex),
    ("vendor_gateway_scan", probe_vendor_gateway_scan),
    ("moto_settings_authority", probe_moto_settings_authority),
    ("moto_authorizer", probe_moto_authorizer),
]


def to_markdown(report):
    out = ["# adb / shell / root surface of lagos (auto-generated)", ""]
    for name, probe in PROBES:
        data = report.get(name)
        out.append("## %s" % name)
        out.append("```json")
        out.append(json.dumps(data, indent=2, ensure_ascii=False))
        out.append("```")
        out.append("")
    return "\n".join(out)


def main(argv=None):
    global REPO_ROOT
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--root", default=REPO_ROOT, help="repository root (default: script parent)")
    ap.add_argument("--format", choices=("json", "md"), default="json")
    ap.add_argument("--out", default=None, help="write report to this file instead of stdout")
    args = ap.parse_args(argv)

    REPO_ROOT = os.path.abspath(args.root)

    report = {}
    for name, probe in PROBES:
        try:
            report[name] = probe()
        except Exception as exc:  # keep going; a missing file is a finding too
            report[name] = {"error": "%s: %s" % (type(exc).__name__, exc)}

    text = json.dumps(report, indent=2, ensure_ascii=False) if args.format == "json" else to_markdown(report)
    if args.out:
        with open(args.out, "w", encoding="utf-8") as fh:
            fh.write(text)
    else:
        sys.stdout.write(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
