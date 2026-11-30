# Access to every camera: what the framework allows

Exhaustive check of every way a camera can be reached on `lagos`. Each path is
marked with what it requires, so the dead ends are as useful as the working one.

## Where the camera ids come from

```
Camera Provider HAL ... static info: 2 devices
Number of camera devices: 2
   Device 0 maps to "0"   Back,  orientation 90
   Device 1 maps to "1"   Front, orientation 270
```

The HAL registers exactly two devices. `camera_id 2/4/6` in
`/vendor/etc/camera/config_lagos.json` are MediaTek **pipeline** ids for the ISP
(`FRONT_MAIN`, `REAR_UW`, `REAR_TELE`), not API camera ids: they never appear in
the provider's static info and `isHiddenPhysicalCamera` has nothing to return
for them.

The physical sensors behind the two devices:

| device | driver name (from vendor tag `com.lenovo.moto.sensor.info.name`) |
| --- | --- |
| 0 | `SENSOR_DRVNAME_GC50F6_MIPI_RAW` (GalaxyCore GC50F6, 50 MP) |
| 1 | `SENSOR_DRVNAME_SC820CS_MIPI_RAW` |

## Path 1 — `CameraManager.getCameraIdList()` → 2 ids

Filtering happens in `CameraManager$CameraManagerGlobal.extractCameraIdListLocked`,
which calls `CameraOntimAccessUtil.isCameraHiddenFromApp(id)` and
`shouldHideCamera(...)`. Bypass names compared with `equals` there:

```
android.camera.cts      -> sees every id
com.android.settings    -> sees hidden ids
com.motorola.motocit    -> Motorola test tool
```

With two devices and no hidden physical cameras, this path returns both ids for
every app. No patch needed, and no patch possible to add more.

## Path 2 — `isHiddenPhysicalCamera` / `getPhysicalCameraIds()`

`ICameraService.isHiddenPhysicalCamera` exists and is public in
`CameraManager`. It returns true only for physical ids behind a
`LOGICAL_MULTI_CAMERA` device. Device 0 does **not** advertise that capability:

```
availableCapabilities: BACKWARD_COMPATIBLE MANUAL_SENSOR MANUAL_POST_PROCESSING
                       READ_SENSOR_SETTINGS BURST_CAPTURE CONSTRAINED_HIGH_SPEED_VIDEO
```

so there are no hidden physical ids to ask for.

## Path 3 — camera injection (external camera)

`ICameraService.injectCamera(...)` lets an app provide frames as a virtual
camera. It requires `android.permission.CAMERA_INJECT_EXTERNAL_CAMERA`, which is
declared by the framework as

```
Permission [android.permission.CAMERA_INJECT_EXTERNAL_CAMERA]:
    sourcePackage=android   prot=signature
```

`signature` means only apps signed with the platform key can hold it. No package
on this device is granted it. Dead end without root.

## Path 4 — the `android.camera.cts` shortcut

`extractCameraIdListLocked` skips filtering when the op package equals
`android.camera.cts`. An app cannot rely on that name: it is matched with
`equals`, and the package would also need to be installed under that exact id,
which the system image owns.

## Path 5 — the aux gate (`ro.camera.aux.packagelist`)

Covered in `camera-package-lists.md`. Renaming the package to a listed prefix
does pass the gate — verified by installing as
`com.mediatek.camera.gcammodapps` without root — but the gate guards ids `>= 2`,
and no such id exists. It changes nothing here.

## Path 6 — RAW

The sensor driver is named `..._RAW` and the ISP can produce raw frames, but the
HAL exposes only

```
33 (FLEX_RGBA_8888), 34 (PRIVATE), 35 (YUV_420_888), 842094169 (DEPTH16)
```

There is no `RAW_SENSOR`/`RAW10`/`RAW12` stream and no `RAW` capability. An app
cannot request what the session configuration does not list, so RAW stays out of
reach regardless of APK-side toggles. This is a HAL decision, not a port defect.

## Path 7 — vendor tags

53 `com.mediatek.*` keys plus 8 `com.ontim.*`/`com.lenovo.moto.*` keys are
published and readable by any app that has CAMERA. They describe what the ISP
does (`hdrMode`, `zsl.mode`, `raw.bpp`, `remosaicenable`, `multiCamZoomValue`)
but reading a tag does not add a camera or a format. Values observed:
photo HDR `[0 1]`, MFNR `[0 1 2 255]`, AI NR `[0 1]`, video HDR `[0]`,
staggered HDR `[0]`.

## Conclusion

Two cameras are reachable, both already visible, and every extra path is either
absent (no hidden physical ids, no third device) or signature-protected
(injection). Anything that would expose more has to change the device, not the
APK:

| want | requires |
| --- | --- |
| a third camera | a device registered by the HAL |
| RAW capture | the HAL to advertise a raw stream |
| external/virtual camera | `CAMERA_INJECT_EXTERNAL_CAMERA` (platform signature) |

The one non-obvious finding worth keeping: the sensor is capable of raw, and the
ISP tuning files (`/vendor/etc/camera/config_lagos.json`, `SwadCalib*.bin`) carry
the HDR/MFNR thresholds the HAL applies on its own. The camera already does more
processing than the app asks for; it simply does not expose the intermediate
formats.
