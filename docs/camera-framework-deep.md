# Camera: what the framework and HAL actually provide

Everything below comes from this repository (framework + APEX smali) and from
`dumpsys media.camera` on `lagos`. It is what a GCam port can rely on, what it
cannot, and where the hooks are.

## 1. Aux cameras are gated per package, in the framework

`android.hardware.CameraOntimAccessUtil` (framework.jar) decides what an app is
allowed to see. It is called from six places in
`CameraManager$CameraManagerGlobal`, including the list builder and the torch
path.

```java
isAuxCameraSupported()   -> SystemProperties.get("ro.camera.expose_aux").equals("1")
isAuxCameraExposed()     -> pkg = ActivityThread.currentOpPackageName();
                            for (e : ro.camera.aux.packagelist.split(","))
                                if (pkg.startsWith(e)) return true
isCameraHiddenFromApp(id)-> id >= 2 && isAuxCameraSupported()
                            && !isAuxCameraExposed() && id < 100
getNumberOfExposedCameras(n) -> isAuxCameraSupported() && !isAuxCameraExposed()
                                && n > 2 ? 2 : n
```

Device values:

```
ro.camera.physical_num   = 3
ro.camera.expose_aux     = 1
ro.camera.aux.packagelist = com.android.camera2,…,com.mediatek.camera,…
```

Two things matter for patching:

- The comparison is `startsWith` on the prefix, so an entry is a prefix, not a
  package name.
- The gate runs inside the **framework**, before the app ever sees an id. Not
  listing the package means `getCameraIdList()` returns two entries and ids `2+`
  are filtered out of availability callbacks too. A patch inside GCam cannot add
  ids the framework refuses to hand over.

**Caveat that changes the conclusion:** `dumpsys media.camera` reports

```
Camera Provider HAL ... static info: 2 devices
Number of camera devices: 2
Number of normal camera devices: 2
   Device 0 maps to "0"
   Device 1 maps to "1"
```

Only two devices exist in the camera service. `/vendor/etc/camera/config_lagos.json`
does list four *engine* configurations

```
FRONT_MAIN   camera_id 2
REAR_MAIN    camera_id 1
REAR_UW      camera_id 4
REAR_TELE    camera_id 6
```

but those are MediaTek pipeline ids for the ISP, not API camera ids: they never
appear in the provider's static info. So `physical_num=3` is a property the util
compares against, while only ids 0 and 1 are registered.

Consequence: un-hiding does nothing on this unit. There is no third id for the
gate to reveal, and no uw/tele device behind ids 4 and 6. `REAR_UW`/`REAR_TELE`
describe lenses the ISP can crop into, which is why the back camera advertises
`SCALER_AVAILABLE_MAX_DIGITAL_ZOOM = 6.0` — zoom is done by cropping the single
sensor, not by switching devices.

The gate still matters for correctness: if a patch ever makes the app request
id `2+` it will fail, because the framework filters it while the service would
reject the open anyway.

## 2. MediaTek vendor tags: 53 keys, and GCam uses none of them

The HAL publishes the full MTK extension surface through
`CameraCharacteristics.get(VENDOR_TAG)`. IDs follow the vendor range
(`VENDOR_START = 0x80000000`); the ones worth knowing:

| key | id | type |
| --- | --- | --- |
| `com.mediatek.hdrfeature.hdrMode` | `0x80030000` | int32 |
| `com.mediatek.hdrfeature.SessionParamhdrMode` | `0x80030001` | int32 |
| `com.mediatek.hdrfeature.availableHdrModesPhoto` | `0x80030003` | int32[] |
| `com.mediatek.hdrfeature.availableHdrModesVideo` | `0x80030004` | int32[] |
| `com.mediatek.hdrfeature.availableStaggerHdrModes` | `0x80030008` | int32[] |
| `com.mediatek.mfnrfeature.mfbmode` | `0x80040000` | int32 |
| `com.mediatek.mfnrfeature.aismode` | `0x80040003` | int32 |
| `com.mediatek.mfnrfeature.availablemfbmodes` | `0x80040002` | int32[] |
| `com.mediatek.control.capture.zsl.mode` | `0x800b000a` | byte |
| `com.mediatek.control.capture.default.zsl.mode` | `0x800b0009` | byte |
| `com.mediatek.control.capture.raw.bpp` | `0x800b001b` | int32 |
| `com.mediatek.control.capture.processRaw.enable` | `0x800b001a` | int32 |
| `com.mediatek.control.capture.packedRaw.enable` | `0x800b0019` | int32 |
| `com.mediatek.control.capture.remosaicenable` | `0x800b0006` | int32 |
| `com.mediatek.control.capture.seamless.remosaicenable` | `0x800b0007` | int32 |
| `com.mediatek.control.capture.singleYuvNr` | `0x800b000b` | int32 |
| `com.mediatek.control.capture.highQualityYuv` | `0x800b000c` | int32 |
| `com.mediatek.multicamfeature.multiCamFeatureMode` | `0x800a0000` | int32 |
| `com.mediatek.multicamfeature.availableMultiCamFeatureMode` | `0x800a0001` | int32[] |
| `com.mediatek.multicamfeature.multiCamZoomValue` | `0x800a000a` | float |
| `com.mediatek.multicamfeature.multiCamZoomRange` | `0x800a0009` | float[] |
| `com.mediatek.abffeature.abf` | `0x80110001` | int32 |
| `com.mediatek.3afeature.aeroi` / `afroi` / `awbroi` | `0x80060000`–`02` | int32[] |

Observed values on the back camera:

```
availableHdrModesPhoto            [0 1]        HDR available (0=off, 1=on)
availableHdrModesVideo            [0]          no HDR video at all
availableVhdrModes                [0]          no VHDR
availableStaggerHdrModes          [0]          no staggered HDR
availableMStreamHdrModes          [0]          no MFNR-style HDR stream
availablemfbmodes                 [0 1 2 255]  MFNR supported (255 = auto)
availableaismodes                 [0 1]        AI/NR mode supported
availableabfmode                  [0 1]        ABF supported
availablepostviewmodes            [0 1]
availableCShotModes [back]        [0 1]
availableCShotModes [front]       [0]
availableRecordStates             [0 1]
default.zsl.mode / available.zsl.modes  [0] / [0 1]
```

and `camera.disable_zsl_mode = 1` on the device.

So: HDR photo, MFNR, AI NR and ABF exist at the HAL level, while HDR video,
staggered HDR and VHDR do not. A patch that turns on "10-bit HDR video" would
enable nothing real, which matches the decision to keep amethyst hidden.

## 3. What the public API exposes here

Back camera (`Format` values from `dumpsys`):

```
max digital zoom            6.0
jpeg sizes                  800x600 … 4640x3472
stream formats              33 (YUV), 34 (PRIVATE), 35 (YUV_420_888),
                            842094169 (DEPTH16)
RAW (32)                    absent from stream configurations
availableCapabilities       BACKWARD_COMPATIBLE MANUAL_SENSOR
                            MANUAL_POST_PROCESSING READ_SENSOR_SETTINGS
                            BURST_CAPTURE CONSTRAINED_HIGH_SPEED_VIDEO
```

No `RAW` capability and no raw stream, so RAW capture is impossible on this HAL
regardless of app-side toggles. That is why hiding RAW/RAW+ in the UI is the
correct outcome rather than a limitation of the port.

Framework keys that do exist and are usable:

| key | class | visibility |
| --- | --- | --- |
| `CONTROL_ZOOM_RATIO`, `SCALER_CROP_REGION` | `CaptureRequest` | public |
| `CONTROL_ZOOM_RATIO_RANGE` | `CameraCharacteristics` | public |
| `SCALER_AVAILABLE_MAX_DIGITAL_ZOOM` | `CameraCharacteristics` | public |
| `REQUEST_AVAILABLE_DYNAMIC_RANGE_PROFILES` | `CameraCharacteristics` | public |
| `REQUEST_RECOMMENDED_TEN_BIT_DYNAMIC_RANGE_PROFILE` | `CameraCharacteristics` | public |
| `HEIC_AVAILABLE_*` | `CameraCharacteristics` | blacklist (present) |
| `REQUEST_AVAILABLE_DYNAMIC_RANGE_PROFILES_MAP` | `CameraCharacteristics` | blacklist (present) |

`CameraMetadata` declares **309** fields in this build, including the vendor
ranges `CONTROL_EXTENDED_SCENE_MODE_VENDOR_START = 0x40` and
`CONTROL_SETTINGS_OVERRIDE_VENDOR_START = 0x4000`. GCam 11.1 queries 128
`android.hardware.camera2.*` constants and **none** is `blacklist`, so it needs
no un-hiding patch for metadata.

## 4. Video profiles

`android.media.CamcorderProfile.get(id, quality)` accepts only:

```
0x0..0xd        LOW..8KUHD
0x3e8..0x3f5    time lapse
0x7d0..0x7d8    high speed
```

`com.mediatek.camcorder.CamcorderProfileEx` (mediatek-framework.jar) accepts the
wider MTK set and forwards to the same native profile:

```
0x6c..0x7b      LOW/HIGH/MEDIUM/FINE/NIGHT_*/LIVE_EFFECT/H264_HIGH/FINE_4K2K
0x8b7..0x8cb    SLOW_MOTION_VGA_120 … FHD_120
```

Its bounds are resolved by reflection over `CamcorderProfile` at class init, so
they track the platform. GCam uses only the AOSP call and the
`videoFrame*`/`videoBitRate`/`videoCodec` fields, so it is limited to the AOSP
list. Nothing here is broken; it simply cannot reach MTK-only profiles without
using the vendor class.

## 5. Capture pipeline hook

`com.mediatek.advcam.IAdvCamService` (mediatek-framework.jar) has one binder
method:

```java
int setConfigureParam(int param, CaptureRequest request) throws RemoteException;
```

It is the vendor entry point for pushing a request into the HAL outside a normal
session. Nothing in the framework jars implements or binds it.

## 6. What this means for the port

| goal | feasible from the APK? | why |
| --- | --- | --- |
| HDR+ / MFNR photos | yes, already works | HAL advertises `availablemfbmodes` and HDR photo |
| 10-bit HDR video | no | `availableHdrModesVideo = [0]` |
| staggered / VHDR | no | both `[0]` |
| RAW capture | no | no RAW capability, no raw stream |
| aux cameras | no | only ids 0 and 1 registered in the provider |
| zoom past 6× | no | `SCALER_AVAILABLE_MAX_DIGITAL_ZOOM = 6.0` |
| slow motion / 4K via MTK profiles | needs the vendor class | `CamcorderProfileEx`, blacklist |

The last row is the only place where an APK-side patch could add capability the
stock path cannot use: calling `CamcorderProfileEx.getProfile(id, QUALITY_FINE_4K2K)`
reaches profiles `CamcorderProfile` rejects. It is a blacklist class, so the
call has to be injected rather than referenced through a public API.

## 7. Calibration and per-mode files on the device

`/vendor/etc/camera/` holds the ISP tuning the HAL loads:

```
config_lagos.json         per-pipeline capture tuning
SwadCalib.bin             calibration, plus _1 and _2
effect_param_rear_main.json, effect_param_front_main.json
cache_rear_main/, cache_front_main/   compiled caches
```

`config_lagos.json` exposes the HDR/MFNR decision thresholds the HAL applies
before it picks a mode, for example:

```
HDRCheckImpl            HDRCHECK_IMPL_NAIVE_SN
check_ratio             0.00005     over-exposure share that triggers HDR
light_ratio             0.96        over-exposed pixel threshold
dark_check_ratio        0.03
light_nv_lux_throld     230.0       day/night split
light_hdr_nr_throld     0.00003     HDR vs MFNR in daylight
nv_hdr_nr_throld        0.00005     HDR vs MFNR at night
light_n6_expo_ratio     0.45        EV-6 frame ratio
light_n5_expo_ratio     0.30        EV-5 frame ratio
```

These are vendor-side values. They explain why HDR/MFNR works on this device
without the app asking for it: the HAL decides per scene. Nothing in the APK can
change them; a patch would have to replace the file, which is outside the APK.
