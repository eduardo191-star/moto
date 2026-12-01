# How this device exposes camera APIs (MediaTek + Motorola)

Findings from the smali in this repo, useful when an APK ported from another phone
has to behave on `lagos` (moto g06, MT6768, Android 15 / API 35).

## 1. Camera exposure is package-gated, not capability-gated

Two cameras are visible to apps, but the device declares three physical ones:

```
ro.camera.physical_num  = 3
ro.camera.expose_aux    = 1
ro.camera.aux.packagelist = com.android.camera2,com.ape.factory,
    com.motorola.motocit,com.ape.camfaccalibration,com.mediatek.camera,
    com.android.settings,com.bv.LCTestTool,com.ape.mtbf,
    android.virtualdevice.cts.camera,net.sourceforge.opencamera
```

The gate lives in `android.hardware.CameraOntimAccessUtil` (framework.jar), which
`CameraManager` consults before listing ids:

```java
isCameraHiddenFromApp(String id):
    cameraId >= 2            // everything past the primary pair
    && isAuxCameraSupported()
    && !isAuxCameraExposed()
    && cameraId < 100         // external HALs start at 0x64
        -> hidden

isAuxCameraExposed():
    pkg = ActivityThread.currentOpPackageName()
    for (entry : ro.camera.aux.packagelist.split(","))
        if (pkg.startsWith(entry)) return true
    return false
```

Note the comparison is `startsWith` on the **prefix**, not equality. Consequences:

- An app outside that list never sees ids `2+`, so `getCameraIdList()` returns two
  entries and any aux/ultrawide request has to fall back.
- Because it is `startsWith`, listing a prefix exposes every package that begins
  with it.
- `CameraTinnoAccessUtil` carries the same logic (the OEM ships both trees).

The property is `ro.`, so it is fixed at boot and cannot be changed per app from
the APK side. A port that needs the aux camera must either work with the two
exposed ids or the device has to be prepared before boot.

## 2. Video profiles: MediaTek adds a parallel API

`com.mediatek.camcorder.CamcorderProfileEx` (in `mediatek-framework.jar`;
the class carries no list annotation, but both `getProfile` overloads are
`blacklist`) mirrors `android.media.CamcorderProfile` but accepts MediaTek's
wider quality range:

| constant | value |
| --- | --- |
| `QUALITY_FINE` / `QUALITY_HIGH` / `QUALITY_MEDIUM` / `QUALITY_LOW` | `0x6f` / `0x6e` / `0x6d` / `0x6c` |
| `QUALITY_NIGHT_LOW` … `QUALITY_NIGHT_FINE` | `0x70` … `0x73` |
| `QUALITY_LIVE_EFFECT` | `0x74` |
| `QUALITY_H264_HIGH` | `0x75` |
| `QUALITY_FINE_4K2K` (list end) | `0x7b` |
| `SLOW_MOTION_VGA_120FPS` … `SLOW_MOTION_FHD_120FPS` | `0x8b7` … `0x8cb` |

`getProfile(cameraId, quality)` validates against those ranges and calls
`native_get_camcorder_profile`, which reaches the same MediaTek HAL the stock
camera uses:

```java
if (quality in [QUALITY_LIST_START.. QUALITY_LIST_END]
    || quality in [QUALITY_TIME_LAPSE_LIST_START .. QUALITY_TIME_LAPSE_LIST_END]
    || quality in [0x8b7 .. 0x8cb])
        return native_get_camcorder_profile(cameraId, quality);
throw new IllegalArgumentException("Unsupported quality level: " + quality);
```

The list bounds are resolved at class init by reflection over
`android.media.CamcorderProfile` (`getQualityNum`), so they track whatever the
platform declares instead of hardcoding it. If reflection fails the bounds stay
`0`, and `getProfile` rejects everything — the errors are logged as
`CamcorderProfileEx: getQualityNum error`.

Meanwhile `android.media.CamcorderProfile.get(cameraId, quality)` (framework)
only accepts:

```
0..0xd          (LOW .. QUALITY_8KUHD)
0x3e8..0x3f5    (time lapse)
0x7d0..0x7d8    (high speed)
```

and throws `IllegalArgumentException` for anything else. So the stock MTK camera
gets 4K/HFR profiles through `CamcorderProfileEx` while a GMS camera app is
limited to the AOSP set. GCam 11.1 only uses the standard path
(`hasProfile`, `get`, and the `videoFrameWidth/Height/Rate`, `videoBitRate`,
`videoCodec` fields), so it works, but cannot reach `QUALITY_FINE_4K2K` or the
`0x8b7+` slow-motion profiles.

## 3. Advanced video profiles flag

`android.media.CamcorderProfile` in this build carries an OEM flag no AOSP
release has:

```smali
.field public static final blacklist RETURN_ADVANCED_VIDEO_PROFILES:J = 0xc47d0acL
```

Nothing in the decompiled framework reads it, so it is a build-time trace of
the vendor branch (the value looks like an issue/tracking id) rather than a
runtime switch.

## 4. Camera-controlling service

`com.mediatek.advcam.IAdvCamService` (binder, `mediatek-framework.jar`) exposes a
single call:

```java
int setConfigureParam(int param, CaptureRequest request) throws RemoteException;
```

It is the vendor hook for pushing capture settings into the HAL before a
session. Nothing implements or binds it inside the framework jars; the service
lives on the vendor side.

## 5. Metadata constants

- `CameraMetadata` in the real framework declares **309** fields, including the
  vendor ranges `CONTROL_EXTENDED_SCENE_MODE_VENDOR_START = 0x40` and
  `CONTROL_SETTINGS_OVERRIDE_VENDOR_START = 0x4000`, plus the Dolby Vision
  dynamic-range profiles.
- GCam 11.1 queries 128 `android.hardware.camera2.*` constants; **none** of them
  is `blacklist` on this device. The metadata surface it relies on is public and
  present, which is why capture does not need patching there.

## 6. Other camera-adjacent bits

| class | what it adds |
| --- | --- |
| `com.mediatek.media.MtkMediaStore$ImageColumns` | `CAMERA_REFOCUS` column |
| `android.media.CamcorderProfile` | `RETURN_ADVANCED_VIDEO_PROFILES` |
| `android.hardware.Camera(Tinno/Ontim)AccessUtil` | aux-camera gate (section 1) |

No Motorola class under `com.motorola.*` or `motorola.*` is camera specific: the
1608 classes there cover enterprise, biometrics, RPMB/FDR hardware and settings
wrappers.
