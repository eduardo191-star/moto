# adb, shell, root and developer options on `lagos` — and how to build a Shizuku-like client

Device: moto g06 (`lagos`), MediaTek MT6768, Android 15 / API 35.
Everything below is derived from the decompiled smali in this repository; each
claim carries a `file:line` reference. `tools/adb-surface.py` re-derives every
finding mechanically:

```
python3 tools/adb-surface.py --format md
python3 -m unittest discover -s tests
```

Statements that cannot be verified from this tree (missing build props, SELinux
policy, `/system/etc` permission XMLs) are marked **unverified**.

---

## 1. How adb works on this device

### 1.1 adbd

adbd ships in the mainline APEX `com.google.android.adbd`
(`moto/apex/system_a/system/apex/com.google.android.adbd_compressed_extracted/`).
Its init.rc defines the service:

```
service adbd /apex/com.android.adbd/bin/adbd --root_seclabel=u:r:su:s0 --tim_seclabel=u:r:adbd_tradeinmode:s0
    socket adbd seqpacket 660 system system
    seclabel u:r:adbd:s0
    user root
```

(`etc/init.rc:1-8`). Two facts matter later:

- adbd runs as **root** but in the SELinux domain `u:r:adbd:s0`; the
  `--root_seclabel=u:r:su:s0` flag is the hook that `adb root` uses to switch
  the daemon into the `su` domain (see §3).
- adbd exposes a **reserved-namespace local socket named `adbd`**, which is the
  control channel the framework uses.

### 1.2 AdbService in system_server

`AdbService` is started by `SystemServer` (`services_smali/com/android/server/SystemServer.smali:9455-9480`,
guarded by the `"StartAdbService"` string at :9455). It:

- observes the settings keys `adb_enabled` (`AdbService.smali:405`) and
  `adb_wifi_enabled` (:422) — defined in
  `framework_smali/android/provider/Settings$Global.smali:46` and `:51`;
- starts and stops the daemon through the init control properties:
  `SystemProperties.set("ctl.start", "adbd")` / `("ctl.stop", "adbd")`
  (`AdbService.smali:716-745`; constants `CTL_START`/`CTL_STOP`/`ADBD` at
  :18-22). Only `system_server` may set `ctl.*` — a shell process cannot
  restart adbd this way;
- drives the wireless (TLS) transport with the property
  `persist.adb.tls_server.enable` (`AdbService.smali:490`, `:1592`);
- learns the current wireless port from `service.adb.tls.port`
  (`AdbDebuggingManager$AdbConnectionPortPoller.smali:36`, `:127`);
- distinguishes transports with `AdbTransportType`: `USB = 0`, `WIFI = 1`
  (`framework_smali/android/debug/AdbTransportType.smali:10,12`).

The framework↔adbd control channel is the local socket from §1.1:
`AdbDebuggingManager$AdbDebuggingThread.openSocketLocked()` connects a
`LocalSocket` to `"adbd"` in `LocalSocketAddress.Namespace.RESERVED`
(`AdbDebuggingManager$AdbDebuggingThread.smali:862-880`, string at :874).

### 1.3 Wireless debugging and pairing

The full binder surface is `android/debug/IAdbManager.smali:23-135`:

```
allowDebugging(Z, String)            denyDebugging()
allowWirelessDebugging(Z, String)    denyWirelessDebugging()
enablePairingByPairingCode()         enablePairingByQrCode(String, String)
disablePairing()                     getPairedDevices() / unpairDevice(String)
getAdbWirelessPort()                 isAdbWifiSupported() / isAdbWifiQrSupported()
registerCallback(IAdbCallback)       unregisterCallback(IAdbCallback)
clearDebuggingKeys()
```

Every one of these is enforced with
`android.permission.MANAGE_DEBUGGING` — `Context.enforceCallingOrSelfPermission`
at the top of each implementation (`AdbService.smali:767` is the first of 13
occurrences). In AOSP `MANAGE_DEBUGGING` is a signature-class permission (its
definition lives in the manifest, which is not part of this tree) and is not
part of the shell grant set, so `adb shell` cannot toggle wireless debugging
through this API.

Pairing works over mDNS: `AdbDebuggingManager$PairingThread` registers the
service type `"adb-tls-pairing"` (`PairingThread.smali:21`, `:75`) through
`NsdManager.registerService` (`:285`), for both the 6-digit code flow
(`AdbService.smali:1158`) and the QR-code flow (`:1185`).

The shell-facing surface is `cmd adb`:
`AdbService.handleShellCommand` (`AdbService.smali:1370`) delegates to
`AdbShellCommand`, which implements exactly two subcommands:

- `is-wifi-supported` (`AdbShellCommand.smali:69`)
- `is-wifi-qr-supported` (`:82`)

so from `adb shell` you can check wireless-debugging support with:

```
adb shell cmd adb is-wifi-supported
adb shell cmd adb is-wifi-qr-supported
```

### 1.4 What `adb shell` actually is

adbd (native, not in this tree) forks `/system/bin/sh` with uid/gid `shell`
(2000). The Java side of "shell" is:

- uid constant: `Process.SHELL_UID = 0x7d0` (2000)
  (`framework_smali/android/os/Process.smali:151`); root is `ROOT_UID = 0x0`
  (:127), system is `SYSTEM_UID = 0x3e8` (:163).
- PackageManagerService registers the shared user `android.uid.shell` with uid
  2000 at boot (`services_smali/com/android/server/pm/PackageManagerService.smali:3842-3844`).
- The permissions uid 2000 holds come from `/system/etc/permission` XMLs, which
  are **not part of this repository** — **unverified**. The AOSP-standard set
  (`WRITE_SECURE_SETTINGS`, `DUMP`, `READ_LOGS`, `PACKAGE_USAGE_STATS`,
  `SET_DEBUG_APP`, `GRANT_RUNTIME_PERMISSIONS` for `pm grant`, appops
  management, …) is what `pm`/`settings`/`dumpsys` from adb rely on; treat it
  as expected-but-unproven for this device.

One device-specific constraint is verifiable and important:
`ActivityManager.canAccessUnexportedComponents(uid)`
(`framework_smali/android/app/ActivityManager.smali:831-853`) grants access to
non-exported components only to appId `0` (root) and `0x3e8` (system) — the
method returns true only for those two appIds. **Shell (2000) is not in the
list**, and `checkComponentPermission` (`:863`, reached from
`ActivityManagerService.smali:8865`) falls through to the normal
permission check for everyone else. On older AOSP versions shell was
special-cased here; on this Android 15 build it is not. A shell-uid process
therefore cannot start or bind non-exported components of other apps.

What shell *can* run is anything on the boot classpath through `app_process`:
the system image ships the command tools as separate jars precisely for that —
`am` (`am_smali/com/android/commands/am/Am.smali:34`, `public static main`),
`content`, `bmgr`, `bu`, `sm`, `svc`, `hid`, `uinput`, `monkey`,
`requestsync`, `telecom`, `appwidget`, `uiautomator`, `incident-helper-cmd`,
`abx` (all under `moto/csds particion/system_a/system/framework/*_smali/com/android/commands/`).

---

## 2. Root

**There is no root path in the framework.** A scan of every Motorola
(`moto-*`) and MediaTek (`mediatek-*`) smali tree plus the Motorola APEX
javalibs finds:

- zero references to `u:r:su`, `/system/bin/su`, `/system/xbin/su` or `magisk`;
- zero `Runtime.exec` call sites;

(`tools/adb-surface.py`, probe `vendor_gateway_scan`; reproduced by
`tests/test_adb_surface.py::test_no_su_gateway_in_vendor_frameworks`).

The pieces that look root-adjacent are not:

- `adbd --root_seclabel=u:r:su:s0` (§1.1) only takes effect when adbd switches
  to root mode, which requires `service.adb.root` — honored only on
  `ro.debuggable=1` builds. The build properties are not in this repository;
  for a retail unit the assumption is a user build, so `adb root` is
  unavailable. **unverified**
- `MotoDevicePolicyManagerService`, `MotoSecurityManagerService`,
  `MotoSecureProxyService` and `MotoEnterpriseLicenseService` are started by
  `SystemServer` (`SystemServer.smali:66-74`) but they are policy
  *enforcers*: the enterprise service gates callers on
  `com.motorola.permission.READ_MOTO_DEVICE_POLICY_STATE`
  (`service-moto-enterprise_smali/.../a11n/Authorizer.smali:48-57`) and drives
  restrictions; it exposes no command-execution entry point.
- `motoproxyd` (native, `com.motorola.enterprise` APEX) runs as `user system`
  with only `capabilities NET_RAW` (`etc/motoproxyd.rc`) — a network proxy,
  not a privilege gateway.
- MediaTek's `MtkSystemServer` only hooks boot events into `SystemServer`
  (`SystemServer.smali:170`, `:337`); the mediatek framework/services trees
  contain nothing adb- or root-related.

Conclusion: a Shizuku-like server on this device tops out at **uid 2000
(shell)**, same as Shizuku itself. Nothing in the vendor frameworks raises
that.

---

## 3. Developer options

Keys that matter, all in `Settings$Global`:

| key | line |
|---|---|
| `adb_enabled` | `Settings$Global.smali:46` |
| `adb_wifi_enabled` | `Settings$Global.smali:51` |
| `development_settings_enabled` | `Settings$Global.smali:925` |
| `hidden_api_policy` | `Settings$Global.smali:1391` |

`development_settings_enabled` gates the Developer-options menu itself;
`adb_enabled` / `adb_wifi_enabled` are the two switches `AdbService` observes
(§1.2). Writing them requires `WRITE_SECURE_SETTINGS` — an adb-shell-level
capability, not an app capability.

Hidden-API enforcement levers present in this build:

- `dalvik.system.VMRuntime.setHiddenApiExemptions([Ljava/lang/String;)V`
  (`com.google.android.art` APEX, `core-libart_smali/dalvik/system/VMRuntime.smali:1166`);
- `ApplicationInfo.setHiddenApiEnforcementPolicy(I)`
  (`framework_smali/android/content/pm/ApplicationInfo.smali:5823`);
- the legacy global key `hidden_api_policy` (:1391).

A process started by `app_process` from adb shell is not an installed app, so
hidden-API enforcement does not apply to it the way it does to apps; if a
code path still trips the check, `setHiddenApiExemptions` is the escape hatch
Shizuku-style servers use.

---

## 4. Design: a Shizuku-like client for this device

### 4.1 Architecture (same shape as Shizuku, all blocks verified below)

```
adb (USB or wireless)  ──▶  adb shell  ──▶  app_process  ──▶  server.jar (uid 2000)
                                                                  │ IBinder
                                                                  ▼
                                                    manager app (holds the binder,
                                                    re-exposes it to API clients)
                                                                  │ Binder / AIDL
                                                                  ▼
                                                    client apps ("Shizuku-like API")
```

### 4.2 Server process

Start it exactly like Shizuku does:

```
adb shell sh -c 'CLASSPATH=/data/local/tmp/motolink.jar app_process /system/bin \
    --nice-name=motolink_server com.example.motolink.ServerMain &'
```

Verified building blocks in this tree:

- `com.android.internal.os.WrapperInit` is the `app_process` entry:
  `main(String[])` (`WrapperInit.smali:136`) → `execApplication(...)`
  (:21) → `preserveCapabilities()` (:281). `RuntimeInit` is present alongside
  it (`framework_smali/com/android/internal/os/RuntimeInit.smali`).
- The boot classpath already carries the vendor frameworks — the server can
  use Motorola classes with no extra classpath setup:
  - `/apex/com.motorola.enterprise/javalib/framework-moto-enterprise.jar`
    (`com.motorola.enterprise-signed_extracted/etc/classpaths/bootclasspath.pb:3`)
  - `/apex/com.motorola.motosecure/javalib/framework-moto-secure.jar`
    (`com.motorola.motosecure-signed_extracted/etc/classpaths/bootclasspath.pb:3`)
- To call system services the server needs a context:
  `ActivityThread.systemMain()` (`framework_smali/android/app/ActivityThread.smali:21547`)
  creates one for a non-app process, the same entry Shizuku's server uses.
- Hidden APIs: see §3 — the server process is exempt by default; use
  `VMRuntime.setHiddenApiExemptions` if a specific call is still blocked.

### 4.3 Handing the binder to apps

The server runs as uid 2000 and cannot rely on `ServiceManager.addService`
(`framework_smali/android/os/ServiceManager.smali:181/197/212`, `@hide`):
SELinux restricts `service_manager add` per domain, and the `shell` domain is
not expected to be allowed to publish arbitrary service names. **unverified**
(the policy files are not in this repo) — verify on device before relying on
it.

The transport that needs no special privilege is a Binder-in-Intent handoff,
which this framework supports directly:

- `Intent.putExtra(String, IBinder)` (`framework_smali/android/content/Intent.smali:14358`);
- `Bundle.putBinder(String, IBinder)` (`framework_smali/android/os/Bundle.smali:1675`).

Flow:

1. the server sends a broadcast to the manager app's package with the binder
   in an extra (shell may send broadcasts; the `am` command jar proves the
   path);
2. the manager app stores it and re-exposes it to API clients through its own
   exported service or content-provider `call()` (a `Bundle` returned by
   `ContentResolver.call` can carry the same IBinder);
3. client apps talk AIDL straight to the server's binder from then on; the
   server authenticates each caller with `Binder.getCallingUid()` plus a
   package/signature check, and re-checks on every transaction.

### 4.4 Capability matrix for a uid-2000 server on `lagos`

| capability | status | evidence |
|---|---|---|
| read/write `settings global/secure/system` | expected (shell grant), **unverified** | keys in §3 |
| `pm grant` / `pm revoke` runtime permissions | expected (shell grant), **unverified** | `PackageManagerService` handles grants; grant list XMLs not in repo |
| `dumpsys` / `am` / `content` / `cmd` passthrough | works — these jars run as shell today | §1.4 |
| start non-exported components of other apps | **not possible** | `canAccessUnexportedComponents` excludes uid 2000 (`ActivityManager.smali:831-853`) |
| toggle adb / wireless debugging via `AdbManager` | **not possible** | every `IAdbManager` method needs `MANAGE_DEBUGGING` (`AdbService.smali:767+`); not a shell grant |
| read wireless-debugging support state | works | `cmd adb is-wifi-supported` (`AdbShellCommand.smali:69`) |
| root / `su` | **not possible** | §2 |
| restart adbd | **not possible** | `ctl.start`/`ctl.stop` are system_server-only (`AdbService.smali:716-745`) |
| use Motorola settings namespace | maybe — provider not in repo | authority `com.motorola.android.providers.settings` (`moto-core_services_smali/.../MotorolaSettings.smali:23`) |

### 4.5 Device-specific notes

- **Wireless-only operation**: after one-time pairing (QR or 6-digit code —
  both supported, §1.3), the server can be (re)started over `adb connect
  ip:port`; the port is what `getAdbWirelessPort` guards and what adbd writes
  to `service.adb.tls.port` (`AdbConnectionPortPoller.smali:36`). A manager
  app can display it but cannot change it (needs `MANAGE_DEBUGGING`).
- **Process lifetime**: a shell process spawned by adbd is not an installed
  app, so Motorola's `duraspeed` app-management (`system_ext/framework/duraspeed_smali`)
  does not kill it; the *manager app*, however, should run a foreground
  service while it holds the binder.
- **No root, ever**: §2. Any feature needing root is out of scope for this
  design; everything must be expressible with uid 2000 + the shell SELinux
  domain (`u:r:shell:s0` — **unverified**, policy not in repo).

### 4.6 Concrete module plan

1. **`server.jar`** — pure-Java AIDL server. `ServerMain`: `ActivityThread.systemMain()`
   → build `Context` → create the binder stub (`IMotoLinkService`: `exec`,
   `newProcess`, `getSetting`/`putSetting`, `grantRuntimePermission`,
   `checkPermission`, `ping`) → publish via broadcast to the manager → serve
   forever. Compile against `framework.jar` + the two moto boot-classpath jars
   from this repo.
2. **starter script** — pushed to `/data/local/tmp`; the exact §4.2 command;
   retry loop; version handshake with the manager.
3. **manager APK** — receives the binder broadcast, shows server state and
   the wireless port, restarts the server, re-exposes the binder to clients
   via an exported service.
4. **client AAR** — `MotoLink.bind(ctx)` → fetch binder from manager → wrap
   AIDL → per-call permission helpers mirroring `Shizuku`'s API shape.

### 4.7 Reproducing this analysis

```
python3 tools/adb-surface.py --format md      # every finding above, re-derived
python3 -m unittest discover -s tests         # pins the findings to the tree
```
