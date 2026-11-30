# Stock camera smali: the private request surface

Deep read of `SprdCaptureRequest`, `SprdAndroidCamera2Settings` and
`SprdAndroidCamera2AgentImpl` in `OntimCamera2.apk`. These are the knobs the ROM
camera turns, and the form they take matters: **all of them are plain
`CaptureRequest$Key` objects built from a string.**

## How a vendor key is built

```smali
# SprdCaptureRequest.smali:199
new-instance v0, Landroid/hardware/camera2/CaptureRequest$Key;
const-string v1, "com.mediatek.mfnrfeature.mfbmode"
invoke-direct {v0, v1, v3}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V
sput-object v0, Lcom/android/ex/camera2/portability/SprdCaptureRequest;->ANDROID_MTK_MFNR_MODE:Landroid/hardware/camera2/CaptureRequest$Key;
```

And in the framework:

```smali
# CaptureRequest$Key.smali
.method public constructor whitelist <init>(Ljava/lang/String;Ljava/lang/Class;)V
```

The constructor is **whitelist (public)**, the builder's `set()` does no
permission check, and `CaptureRequest.Builder` accepts any `Key`. The stock app
never calls `getCameraVendorTagDescriptor()` — it does not need to: the key is
just a name plus a type, and the HAL matches by name.

That is the opening: a ported app can construct the same keys and set them on
its own requests, with no platform signature and no vendor tag registration.

## The keys that matter for capture

`com.addParameters.*` (SPRD layer):

| key | what it does |
| --- | --- |
| `sprdZslEnabled` | zero-shutter-lag capture |
| `sprdHdrPlusEnabled` | HDR **plus** (multi-frame merge), named `NORMAL_HDR` in code |
| `sprdAutoHdrEnabled` | let the HAL decide HDR |
| `sprdIsNight` | tells the ISP the scene is night |
| `sprdAISceneEnabled` | AI scene detection |
| `sprd3dnrEnabled`, `sprd3auto3dnrEnabled` | 3D noise reduction |
| `sprdEisEnabled`, `sprdVideoHdrEnable` | video stabilisation, video HDR |
| `sprdSetHighSize` | request the full sensor resolution |
| `supermacrophoto` | macro mode |
| `sprdZoomRatio` | zoom factor pushed to the ISP |
| `sprdBokehMode`, `sprdlightPortraitType`, `sprdportraitbackgroundreplacementtype` | portrait |
| `sprdUltraDistortionCorrectEnable` | UW distortion correction |
| `sprdMotionPhoto`, `sprdLogoWatermarkEnabled`, `sprdTimeWatermarkEnabled` | file metadata |
| `capMode`, `iso`, `contrast`, `saturation`, `meteringMode`, `flashSnapshot` | manual controls |
| `slowMotion`, `videomotioncheck` | high-speed video |

`com.mediatek.*` (MTK layer):

| key | what it does |
| --- | --- |
| `com.mediatek.mfnrfeature.mfbmode` | MFNR mode, set to `AUTO` for HDR+ |
| `com.mediatek.control.capture.zsl.mode` | ZSL mode |
| `com.mediatek.configure.setting.initrequest` | initial request template |
| `com.mediatek.streamingfeature.demofb` | demo/fallback frame buffer |
| `com.mediatek.control.capture.flipmode` | mirror |
| `com.mediatek.3afeature.aeLuxIndex` | exposure index for scene decisions |

`com.ontim.*` / `com.ontim.imageeffect.*` (vendor branch):

| key | what it does |
| --- | --- |
| `com.ontim.imageeffect.supernight.capture.enable` | Super Night capture |
| `com.ontim.imageeffect.supernight.preview.enable` | Super Night preview |
| `com.ontim.imageeffect.effect.mode` | filter/effect id |
| `com.ontim.debug.bst.pdf.level`, `.pOrientation`, `.is_capture` | bokeh depth-of-field |

## The MFNR recipe, verbatim

`SprdAndroidCamera2Settings.smali` around line 1400 shows how the stock camera
gets HDR+ quality:

```smali
sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_ENABLE_ZSL:...
sget-object v5, Ljava/lang/Boolean;->FALSE:...
invoke-virtual {v2, v4, v5}, .../Camera2RequestSettingsSet;->set(...)Z

const-string v5, "set com.mediatek.mfnrfeature.mfbmode AUTO  and zsl true mMTKMfnr"

sget-object v4, Lcom/android/ex/camera2/portability/SprdCaptureRequest;->ANDROID_MTK_MFNR_MODE:...
iget v5, p0, Lcom/android/ex/camera2/portability/CameraSettings;->mMTKMfnr:I
filled-new-array {v5}, [I
invoke-virtual {v2, v4, v5}, .../Camera2RequestSettingsSet;->set(...)Z
```

So MFNR is `mfbmode = AUTO` while ZSL on the public request goes **false** —
the MTK multi-frame path replaces it. The `com.addParameters.sprdHdrPlusEnabled`
key is the separate "HDR+" switch.

## What the HAL already accepts in a session

`availableSessionKeys` (33 entries) declares these vendor names, which is what
makes setting them safe rather than silently dropped:

```
aovMode, demofb, eismode, hdr10, hdrMode, imagereaderid, initrequest,
ispMetaEnable, pipDevices, pipelineConfig, postviewsize, prerelease,
previeweis, proprietaryRequest, raw10.convertfmt, singleYuvNr.mode, zsl.mode
```

Note `hdr10` and `raw10.convertfmt`: the session contract has slots for a
10-bit HDR path and raw conversion, even though
`availableHdrModesVideo = [0]` and no raw stream is advertised.

## Dual-camera callbacks exist but are inert

The app ships `SprdCameraAgent$CameraDualcamCoveredCallback`,
`SprdAndroidCamera2AgentImpl$DualcamCoveredCallbackForward` and
`com.spreadtrum.satdeamonservice.IDreamCamera` (a binder interface for the SAT
daemon). They are plumbing for a dual-camera sensor that this device does not
register, so nothing in the app actually switches lenses through them.

## Practical consequence for the port

Two options become real, both APK-side and both needing no extra permission:

1. **Push the vendor keys on GCam's own requests.** Build
   `CaptureRequest$Key("com.addParameters.sprdHdrPlusEnabled", Integer.class)` and
   set it. The framework will not object and the HAL understands the name.
   Unknown keys are ignored, so a wrong guess is harmless.

2. **Set the MTK MFNR mode the way stock does.** `mfbmode = AUTO` plus ZSL
   false is the exact combination that yields multi-frame noise reduction.

Neither adds a camera or a format — it steers processing that the HAL already
offers. Anything beyond that (a third sensor, RAW) remains out of reach, as
recorded in `camera-access-paths.md`.
