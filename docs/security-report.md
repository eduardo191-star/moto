# Security report — Motorola moto g06 (`lagos`), Android 15 / API 35

Status: **draft for Motorola PSIRT**. Prepared from the decompiled framework in
this repository; every finding below cites the file and line it was read from.

- Device: `moto g06` / `lagos`, MediaTek MT6768, Android 15 (API 35)
- Source: `moto/` — framework `*.jar` files and their `_smali` decompilation
- Scope: every JAR in the tree (128 original artifacts, 61 inside APEX payloads),
  prioritising OEM code (Motorola APEX, MediaTek `system_ext`, vendor framework)
  over AOSP classes.
- Reproduce: `python3 tools/security-audit.py --root moto`

> **CVE note.** This document does not assign CVE IDs. Only a CVE Numbering
> Authority (here, Motorola as vendor, or MITRE) can do that. The IDs used below
> (`MOTO-LAGOS-…`) are local tracking keys for the report and the CVE request in
> §7. Do not ship them as real CVE identifiers.

---

## 1. How the analysis was done

`tools/security-audit.py` is a small rule engine over the smali. It encodes three
concrete weaknesses found by reading the code, and re-derives the call sites so
the report can be re-checked instead of trusted:

| rule | what it looks for | why it matters |
| --- | --- | --- |
| `binder_no_caller_check` | a `*Service` / `*ManagerImpl` class extending a Binder `$Stub` with a `public` method that never calls `getCallingUid`/`enforceCalling*`/`checkEnterpriseAdapterApp` | system-service method callable by any process that can bind |
| `exported_receiver` | `Context.registerReceiver(..., flags=0x2)` | `0x2` is `Context.RECEIVER_EXPORTED` (`Context.smali:515`); any app can deliver the intent |
| `prefix_package_gate` | `ActivityThread.currentOpPackageName()` combined with `String.startsWith` | package allow-list keyed on a value the caller controls |

The rules are pinned by `tests/test_security_audit.py`, which runs the same
checks over single-file fixtures and over the three real files cited in §2–§4.

---

## 2. MOTO-LAGOS-01 — License `enroll()` accepts calls from any app

**Severity: High (privilege boundary).** Verified call path:

1. `MotoEnterpriseLicenseService.onStart()` publishes the binder as
   `mot_ent_license_service`
   (`…/license/manager/MotoEnterpriseLicenseService.smali:114-118`).
2. The binder is `MotoEnterpriseLicenseManagerImpl`, which extends
   `IMotoEnterpriseLicenseService$Stub`
   (`…/controllers/MotoEnterpriseLicenseManagerImpl.smali:1-2`).
3. Every *mutating* method that changes license state attributes its caller:
   - `checkLicense` → `Binder.getCallingUid()` (line 44)
   - `enforceLicense` → `checkEnterpriseAdapterApp` (line 86)
   - `onEnrollSucceeded` → `checkEnterpriseAdapterApp` (line 171)
   - `storeLicense` → `checkEnterpriseAdapterApp` (line 192)
4. **`enroll(String)` has no such guard** (lines 96–105):

```
.method public enroll(Ljava/lang/String;)V
    .registers 2
    iget-object p0, p0, …/MotoEnterpriseLicenseManagerImpl;->mEnroller:…
    invoke-virtual {p0, p1}, …/LicenseEnroller;->enroll(Ljava/lang/String;)V
    return-void
.end method
```

5. It reaches `LicenseEnroller.enroll`
   (`…/domain/interactors/LicenseEnroller.smali:213`), which calls
   `checkEnrollmentState(callingUid)`. That check only does something **if a
   license is already stored** (`LicenseValidator.smali:353-370`): on a device
   with no enrollment it falls straight through to `requestLicenseEnrollment`.
   The result is that an unauthenticated caller drives the license enrollment
   state machine (server round-trip via `LicenseEnrollmentRequester.start`,
   `LicenseEnroller.smali:184-198`).

**Why it is real, not static noise.** The neighbouring methods prove the author
knew the check was required — `enroll` is the one that lost it. The check that
exists, `LicenseAuthorizer.checkEnterpriseAdapterApp`
(`…/gateways/a11n/LicenseAuthorizer.smali:228-264`), pins the caller to the
`com.motorola.enterprise.adapter.service` package **and** verifies its signature
through `isMotoApp`. `enroll` skips both.

**Reachability caveat (state honestly).** The service is discoverable through
`ServiceManager.getService("mot_ent_license_service")`, and the interface lives
in `framework-moto-enterprise.jar`, which the APEX declares on the boot
classpath (`etc/classpaths/bootclasspath.pb`). Whether a third-party app can
`find` the service also depends on SELinux `servicemanager` policy, which is not
in this repository. Treat the cross-app reach as a hypothesis to confirm on a
device; treat the missing authorization check as a fact.

**Fix.** Add the same guard used by `storeLicense`:

```java
public void enroll(String licenseId) {
    int uid = Binder.getCallingUid();
    mLicenseAuthorizer.checkEnterpriseAdapterApp(uid);
    mEnroller.enroll(licenseId);
}
```

**Secondary (same file).** `isCallerLicensed(int uid, String pkg)` (smali line
107) also has no caller check: it accepts an arbitrary `uid` from the caller and
answers whether that uid holds a license, after `clearCallingIdentity()` (smali
line 111, source line 86). That is an authorization oracle for other packages'
license state. Lower impact than `enroll`, but the same fix pattern applies —
ignore the caller-supplied uid and use `Binder.getCallingUid()`.

---

## 3. MOTO-LAGOS-02 — License-clear broadcast is delivered from any app

**Severity: Medium.** `AutomationClearLicenseReceiver` registers an OEM action
with `flags = 0x2` (`RECEIVER_EXPORTED`):

```
…/entrypoints/automation/AutomationClearLicenseReceiver.smali
 55:  const-string v1, "com.motorola.enterprise.tests.automation.ACTION_CLEAR_LICENSE"
 62:  const/4 v2, 0x2                      # Context.RECEIVER_EXPORTED
 64:  invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(...)
```

`onReceive` then calls `LicenseEnroller.clearLicense()`, which wipes
`LicenseMemoryStore.mLicenseDescriptorModel`
(`…/storage/LicenseMemoryStore.smali:22-29`). The only gate is
`isSecureHardware()` (line 46). `HardwareAdapter.isSecureHardware()`
(`…/gateways/adapters/HardwareAdapter.smali:113-131`) returns **true** when the
enterprise device-policy adapter is *absent*, and otherwise delegates to
`IMotoDevicePolicyAdapterService.isSecureHardware()`. Because registration is
skipped when the value is true, the receiver is only live on devices that have
the adapter **and** report `isSecureHardware() == false`. On those devices any
installed app can send:

```
adb shell am broadcast -a com.motorola.enterprise.tests.automation.ACTION_CLEAR_LICENSE
```

and drop the enterprise license at runtime. The blast radius is accordingly
narrower than "every device"; state that in the CVE request rather than
overstating it.

The same pattern appears on `MobilePushListener`
(`…/entrypoints/MobilePushListener.smali:44-51`, action
`com.motorola.enterprise.license.ACTION_FCM_MESSAGE`, flags `0x2`) and
`AutomationResetReceiver`
(`…/com/motorola/server/enterprise/tests/automation/AutomationResetReceiver.smali:59-68`,
action `com.motorola.enterprise.tests.automation.ACTION_RESET_POLICIES`), which
calls `MotoDevicePolicyManagerService.resetPolicies()` on receipt.

The full list from the scanner on the enterprise APEX is 17 receivers; re-run
`python3 tools/security-audit.py --root moto/apex/system_a/system/apex/com.motorola.enterprise-signed_extracted`
to print every location so PSIRT can triage which are intentional.

**Fix.** Register with `Context.RECEIVER_NOT_EXPORTED` (`0x4`) and/or require a
 signature-level permission on the broadcast.

---

## 4. MOTO-LAGOS-03 — Camera gate trusts a caller-controlled package name

**Severity: Low (defence-in-depth; does not expose extra sensors on this unit).**
`CameraOntimAccessUtil.isAuxCameraExposed()` reads the aux-camera allow-list and
compares it with the *current operation package name* via prefix match:

```
…/framework_smali/android/hardware/CameraOntimAccessUtil.smali
151:  invoke-static {}, Landroid/app/ActivityThread;->currentOpPackageName()Ljava/lang/String;
157:  const-string/jumbo v2, "ro.camera.aux.packagelist"
210:  invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
```

`isCameraHiddenFromApp` (`…:268`) uses the result to hide ids `2..99`
(`…:348-359`) from any package not in the list.
`CameraManager$CameraManagerGlobal.extractCameraIdListLocked` also hard-codes
`android.camera.cts` and `com.android.settings` / `com.motorola.motocit`
(`CameraManager$CameraManagerGlobal.smali:738, 776, 789`).

Two weaknesses:

- **Prefix, not equality.** An entry `com.android.camera2` also matches a
  package named `com.android.camera2.helper`, and an entry with a trailing
  separator is not enforced.
- **Source of the name.** `currentOpPackageName()` returns
  `Application.getOpPackageName()`, which an app may override
  (`ActivityThread.smali:2419-2450`; default is
  `ContextImpl.mAttributionSource.getPackageName()`,
  `ContextImpl.smali:9469-9476`). A malicious override could impersonate a
  listed package for the *allow-list* comparison.

The identical logic exists in `CameraTinnoAccessUtil.smali:151` (a second OEM
layer from a reference device), so a fix has to cover both classes.

**Why Low.** The provider registers only two sensors on this unit (see
`docs/camera-access-paths.md`), so bypassing the gate does not reach a third
camera. The impact is on consistency of the per-package policy, not on sensor
exposure. Still worth fixing because the same gate is what a reviewer will trust
for "which app may see which camera".

**Fix.** Compare the value returned by the *system* side
(`Binder.getCallingUid()` → `PackageManager.getNameForUid`) instead of a
client-supplied string, and use `TextUtils.equals` per entry rather than
`startsWith`.

---

## 5. MediaTek `system_ext` — large untriaged surface

The scanner reports 106 Binder entry points and 14 exported receivers in
`moto/csds particion/system_ext_a`. Most are first-party `system_server`
plumbing and are not findings on their own, but two are worth a second look:

- **`MtkRIL` test receiver** —
  `framework/mediatek-telephony-common_smali/com/mediatek/internal/telephony/MtkRIL.smali:1763-1770`
  registers `com.mtk.TEST_TRM` at `0x2` (`RECEIVER_EXPORTED`). The guard is
  `TelephonyUtils.IS_USER`, which `TelephonyUtils.smali:17-29` sets to
  `"user".equals(Build.TYPE)` — **true** on a production build. The branch
  `if-nez v1, :cond_30e` (line 1760) therefore skips registration when
  `IS_USER == false` and installs the receiver when `IS_USER == true`, i.e. on
  production `user` builds. This is the opposite of "inert on user": treat the
  exported `com.mtk.TEST_TRM` receiver as live on retail units and hand it to
  MediaTek for triage.
- **`NetworkPolicyServiceImpl`** —
  `framework/mediatek-services_smali/com/mediatek/networkpolicyservice/NetworkPolicyServiceImpl.smali`
  exposes 7 public methods (plus the constructor) with a single caller check in
  the whole file (`configBoosterInfo`, smali line 430, uses
  `Binder.getCallingUid()`). The remaining six — including
  `addFastSwitchListener`, `configFastSwitchInfo` and
  `configFastSwitchInfoWithIntResult`, which mutate network-policy state — do
  not attribute their caller. Whether the service is reachable beyond system UID
  is an open question for MediaTek, not settled by this repo.

These are **not** counted as confirmed vulnerabilities. They are included so the
report does not claim more coverage than was actually achieved.

---

## 6. Inventory — what was checked

| component | artifact | result |
| --- | --- | --- |
| Motorola Enterprise APEX | `service-moto-enterprise.jar` | 2 Binder + 17 receiver findings (§2, §3) |
| Motorola Secure APEX | `service-moto-secure.jar` | 0 findings from the rules |
| MediaTek `system_ext` | 18 jars (`mediatek-*.jar`, `duraspeed`, …) | 106 Binder + 14 receiver, untriaged (§5) |
| Vendor framework | `com.fingerprints.extension.jar` | 0 findings from the rules; see note below |
| AOSP framework | `framework.jar`, `services.jar`, … | not in scope for findings (upstream), used for the `Context`/`ContextImpl` references |
| Camera HAL gate | `CameraOntimAccessUtil`, `CameraTinnoAccessUtil` | §4 |

Fingerprint note: `com.fingerprints.extension.*` contains
`FingerprintEngineering` with `startImageInjection`
(`…/engineering/FingerprintEngineering.smali:1516`) but **no**
caller/permission check anywhere in the jar (grep for
`getCallingUid|enforceCalling|checkCallingOrSelfPermission` returns 0). It is
not on the boot classpath and no APEX classpath lists it
(`etc/classpaths/*.pb` contain only the enterprise/motosecure jars), so the
rules did not flag it. If Motorola confirms an app-facing entry point exists,
this becomes the highest-value finding in the set — image injection into the
fingerprint sensor path. **Please confirm with Motorola.**

---

## 7. CVE request

This report is the technical evidence package for a CVE request to Motorola
(PSIRT) with MITRE as fallback. Per CNA rules only the vendor/MITRE assigns
IDs; the local keys are placeholders. Suggested request per finding:

| key | title | CWE | severity (CVSS 3.1, tentative) |
| --- | --- | --- | --- |
| MOTO-LAGOS-01 | Missing caller authorization in `MotoEnterpriseLicenseManagerImpl.enroll` | CWE-862 Missing Authorization | ~7.8 (AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H) |
| MOTO-LAGOS-02 | Exported license-clear/​policy-reset broadcast receivers | CWE-926 / CWE-862 | ~5.5 (AV:L/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:N) |
| MOTO-LAGOS-03 | Caller-controlled package allow-list in camera aux gate | CWE-290 Authentication Bypass by Spoofing | ~3.8 (AV:L/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:N) |

Evidence for each request: the smali paths and line numbers in §2–§4, the
reproducing command `python3 tools/security-audit.py --root moto`, and the tests
in `tests/test_security_audit.py` that assert the cited call sites still match.

CVSS scores above are **estimates** and must be confirmed once reachability
(SELinux `find` policy) is verified on hardware.

---

## 8. Limitations

- Static analysis of decompiled smali; no device execution was performed in
  this environment.
- No SELinux policy, manifest, or `packages.xml` is present in the repo, so
  cross-app reachability is inferred from binder publication + boot classpath,
  not proven.
- The 106 MediaTek Binder hits and 17 Motorola receivers are **candidates for
  triage**, not findings. Counting them as vulnerabilities would overstate the
  result.
