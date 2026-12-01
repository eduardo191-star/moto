# Report: camera2 "full", the aux gate, MediaTek and Motorola camera hooks

This answers the questions in the issue — *"informe de las API y smali … cómo
habilitar camera2 API full, vulnerabilidades … como funciona la api privada de
mediatek y Motorola … cómo hacer que una app de cámara use todas las cámaras"* —
against the code in this repository. Every claim names the file it comes from;
whatever the repository does not contain is marked **unknown** instead of
guessed.

The numbers below can be regenerated with:

```bash
python3 tools/camera_access.py          # human report
python3 tools/camera_access.py --json   # same data, machine-readable
python3 -m unittest discover -s tools -p 'test_*.py'
```

## 1. "Camera2 API full" is a HAL capability, not a framework switch

`CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL` is a `Key` declared in
`android/hardware/camera2/CameraCharacteristics.smali` (`whitelist`). The int
values live in `android/hardware/camera2/CameraMetadata.smali`:

| constant | value |
| --- | --- |
| `INFO_SUPPORTED_HARDWARE_LEVEL_LIMITED` | 0 |
| `INFO_SUPPORTED_HARDWARE_LEVEL_FULL` | 1 |
| `INFO_SUPPORTED_HARDWARE_LEVEL_LEGACY` | 2 |
| `INFO_SUPPORTED_HARDWARE_LEVEL_3` | 3 |
| `INFO_SUPPORTED_HARDWARE_LEVEL_EXTERNAL` | 4 |

The value for this unit is **not recorded anywhere in this repository** (the
`dumpsys` excerpts in `docs/` do not include that line), so it is unknown here.
What the excerpts do show is the capability list the HAL advertises on the back
camera:

```
BACKWARD_COMPATIBLE MANUAL_SENSOR MANUAL_POST_PROCESSING
READ_SENSOR_SETTINGS BURST_CAPTURE CONSTRAINED_HIGH_SPEED_VIDEO
```

There is no `LOGICAL_MULTI_CAMERA`, and the stream configurations are
`33, 34, 35, 842094169` (YUV, PRIVATE, YUV_420_888, DEPTH16) — no RAW.

**Consequence:** the level is reported by the camera provider to the framework
(`CameraMetadataNative` carries the key). An APK cannot raise it. Replacing the
value an app reads would change what the app believes, not what the session
accepts, so every "full"-only feature would still fail against the HAL. Nothing
in the framework jars computes this value; it is a HAL field.

## 2. The aux gate: what it does, and why clearing it changes nothing here

`android/hardware/CameraOntimAccessUtil.smali` (provider `framework`) decides
what an app may see. Verbatim behaviour:

- `isAuxCameraSupported()` → `SystemProperties.get("ro.camera.expose_aux")`
  equals `"1"`.
- `isAuxCameraExposed()` → `ActivityThread.currentOpPackageName()`, then
  `String.startsWith` against each comma-separated entry of
  `ro.camera.aux.packagelist`. It is **private** and **blacklist**.
- `isCameraHiddenFromApp(id)` → hidden when `expose_aux == 1`,
  `id >= 2`, the package is not exposed, and `id < 100`
  (`EXTERNAL_CAMERA_HAL_STARTING_ID = 0x64`). Public, but `blacklist`.
- `getNumberOfExposedCameras(n)` → caps the legacy `Camera.getNumberOfCameras()`
  at 2 for unlisted packages.

Call sites found by scanning `framework_smali` with
`tools/camera_access.py`:

| method (all in `CameraManager$CameraManagerGlobal.smali` unless noted) | uses |
| --- | --- |
| `extractCameraIdListLocked` | `getNumberofPhysicalCamera()` twice (id skip) |
| `onStatusChangedLocked` | `isCameraHiddenFromApp` |
| `onPhysicalCameraStatusChangedLocked` | `isCameraHiddenFromApp` ×2 (device + physical id) |
| `onTorchStatusChangedLocked` | `isCameraHiddenFromApp` |
| `setTorchMode` | `isCameraHiddenFromApp` |
| `Camera.getNumberOfCameras()` | `getNumberOfExposedCameras` |

Documented properties (from `docs/camera-package-lists.md`):

```
ro.camera.expose_aux    = 1
ro.camera.physical_num  = 3
ro.camera.aux.packagelist = com.android.camera2,…,net.sourceforge.opencamera  (10 prefixes)
```

`getNumberofPhysicalCamera()` parses `ro.camera.physical_num` and returns it as
the number of ids that every package is allowed to see regardless of the gate.
With `physical_num = 3`, only ids `0` and `1` are unrestricted; the gate's job is
id `2`.

And the decisive fact, from `docs/camera-access-paths.md` and
`docs/camera-framework-deep.md`:

```
Camera Provider HAL ... static info: 2 devices
Number of camera devices: 2
```

The aux gate hides ids that start at 2, but the provider registers nothing above
id 1. `REAR_UW`/`REAR_TELE` in `/vendor/etc/camera/config_lagos.json` are
MediaTek ISP pipeline ids (4 and 6), not API camera ids, and the back camera
reaches 6× zoom by cropping the single sensor
(`SCALER_AVAILABLE_MAX_DIGITAL_ZOOM = 6.0`).

**Consequence:** no app — stock included — gets a third camera by passing the
gate, because there is no third device to reveal. Renaming a package to match a
listed prefix does pass the gate (the comparison is `startsWith`, not `equals`),
but it only affects ids the service does not have. `OntimCamera2.apk` itself
never calls the gate and enumerates exactly the two ids any app gets.

The gate is not the only filter in `extractCameraIdListLocked`. The same method
contains two equality (`equals`) shortcuts — not prefix matches, so a renamed
package does not reach them:

| shortcut | package | effect |
| --- | --- | --- |
| CTS exception | `android.camera.cts` | ids at or above `ro.camera.physical_num` are skipped from the list |
| settings / MotoCit | `com.android.settings`, `com.motorola.motocit` | those packages may see the physical ids |

The device also uses the extras `shouldHideCamera()` uses for Android's virtual
devices (`android.companion.virtualdevice.flags.Flags.cameraDeviceAwareness()`),
but with no virtual device registered that branch returns false for every id.

### Turning the gate off from outside the APK

Every input to the gate is a `ro.*` property read with `SystemProperties.get`,
so none can be changed at runtime from an app; each needs a modified
`system`/`vendor` image (root) or a framework jar patch:

| input | set to | result |
| --- | --- | --- |
| `ro.camera.expose_aux` | `0` (or unset) | the gate stops hiding anything (`isAuxCameraSupported()` is false) |
| `ro.camera.physical_num` | a value above the registered ids | the gate's "free" window grows; only ids the HAL registered appear, so nothing new |
| `ro.camera.aux.packagelist` | your package | the gate passes, but only ids ≥ 2, which the provider does not register |

Which of these is *useful* depends on the device, not the APK: on this unit the
third property is decorative because there are two devices, while on a device
where the HAL does register an aux camera, `expose_aux=0` (or adding the app to
the package list) is enough. The caveat is always the same — the sensor has to
be registered by the camera provider first.

## 3. MediaTek's private camera surface

Both classes come from `mediatek-framework` and none of their camera members is
`whitelist`:

| class | what it is | reachable? |
| --- | --- | --- |
| `com.mediatek.camcorder.CamcorderProfileEx` | video profiles with MTK-only quality values (`QUALITY_FINE_4K2K = 0x7b`, slow motion `0x8b7..0x8cb`) | `getProfile` is `blacklist`; the bounds are resolved at class init by reflecting over `android.media.CamcorderProfile` |
| `com.mediatek.advcam.IAdvCamService` | binder with one method, `int setConfigureParam(int, CaptureRequest)` | no implementer and no binder in the framework jars; the service lives on the vendor side |

`android.media.CamcorderProfile.get(id, quality)` (framework) only accepts
`0..0xd`, `0x3e8..0x3f5`, `0x7d0..0x7d8`, so an app using the public API cannot
ask for the MTK ranges. `CamcorderProfileEx` forwards to the same
`native_get_camcorder_profile`, so it reaches the same HAL profiles with wider
values.

The part that *is* open from an app is the vendor key surface, documented in
`docs/stock-camera-vendor-keys.md`: `CaptureRequest$Key(String, Class)` is
`whitelist` (`CaptureRequest$Key.smali`), the builder performs no permission
check, and the HAL matches by name. The stock camera builds keys such as
`com.mediatek.mfnrfeature.mfbmode` and `com.addParameters.sprdHdrPlusEnabled`
this way.

The HAL advertises 53 `com.mediatek.*` vendor tags and 8
`com.ontim.*`/`com.lenovo.moto.*` tags (
`docs/camera-access-paths.md`, path 7), including the MFNR/HDR/ZSL keys in
`docs/camera-framework-deep.md`. Its `availableSessionKeys` (33 entries,
`docs/stock-camera-vendor-keys.md`) include `hdrMode`, `zsl.mode`,
`initrequest`, `hdr10` and `raw10.convertfmt` — slots exist even where the HAL
declares the feature off (`availableHdrModesVideo = [0]`,
`availableStaggerHdrModes = [0]`, `availableVhdrModes = [0]`).

## 4. Motorola

No camera API is added by Motorola's own code. Scanning the decompiled tree for
classes under `com/motorola/` or `motorola/` returns 1608 classes, none with
"camera" in the class path, and no class in them references a camera type
(`docs/camera-apis.md`, section 6). Motorola's camera-related contribution is
configuration, not code:

- the `com.motorola.motocit` entry in `ro.camera.aux.packagelist` (a test tool),
- the `com.motorola.motocit` bypass in `CameraManagerGlobal`,
- the `com.lenovo.moto.*` vendor tags the HAL publishes (sensor names such as
  `SENSOR_DRVNAME_GC50F6_MIPI_RAW`),
- the ISP tuning files under `/vendor/etc/camera/`.

The `com.ontim.*` family (`CameraOntimAccessUtil`, the super-night/effect keys)
comes from the same OEM lineage as the stock `OntimCamera2` app, not from
Motorola's enterprise APEX.

## 5. What an app can and cannot do about it

| goal | possible from the APK? | why |
| --- | --- | --- |
| raise `INFO_SUPPORTED_HARDWARE_LEVEL` | no | HAL value, not a framework computation |
| see ids ≥ 2 | no | the provider registers two devices |
| use the aux gate to reach another sensor | no | the gate covers ids that do not exist |
| inject a virtual camera | no | `CAMERA_INJECT_EXTERNAL_CAMERA` is `signature` (`Manifest$permission.smali`); no package holds it |
| RAW capture | no | no RAW capability and no raw stream in the session configurations |
| MTK video profiles | only via the vendor class | `CamcorderProfileEx.getProfile` is `blacklist` |
| MFNR / HDR+ via vendor keys | yes, already | `Key(String, Class)` is public and the HAL accepts the names |
| drive two cameras at once | unknown | no `LOGICAL_MULTI_CAMERA`, and the `ICameraService` in this repo is only the client stub |

**Boundary worth stating plainly:** reaching a sensor genuinely not exposed, or a
format the HAL does not advertise, requires the vendor side — a different camera
provider configuration, a kernel/ISP change or a signature permission. An APK
patch can steer processing the HAL already performs (MFNR, ZSL, HDR mode, scene
hints) by setting vendor keys, which is what the stock camera does and what
`docs/stock-camera-vendor-keys.md` spells out key by key.

## 6. How to check a claim here

`tools/camera_access.py` rebuilds this report from the smali and the documents.
`tools/test_camera_access.py` pins the facts that used to be easy to state
wrongly:

- the gate starts at id 2 and stops at 0x64,
- the prefix comparison is `startsWith`, so a suffix passes,
- only ids 0 and 1 exist, so the gated ids and the registered ids do not
  intersect,
- `CamcorderProfileEx` members are `blacklist` even though the class line
  carries no list annotation,
- the injection permission is `signature`,
- the gate's call sites are the five methods above (the gate class is not its
  own caller, and the `android.camera.cts` shortcut is an `equals` match),
- the properties that would move the gate are all `ro.*`.

`docs/camera-apis.md` used to call `CamcorderProfileEx` "package-private
`blacklist`"; the class line has no list annotation and the members are
`blacklist`, which is what the report and the test now say.
