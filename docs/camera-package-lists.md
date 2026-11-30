# Package lists that control camera access

Every list the framework consults, where it lives, and what it unlocks.

## 1. `ro.camera.aux.packagelist` — the aux-camera gate

Read at runtime by `android.hardware.CameraOntimAccessUtil.isAuxCameraExposed()`,
which `CameraManager$CameraManagerGlobal` calls from six places (list building,
device info, availability callbacks, torch).

Verbatim from `getprop`, ten entries in this order:

| # | entry |
| --- | --- |
| 1 | `com.android.camera2` |
| 2 | `com.ape.factory` |
| 3 | `com.motorola.motocit` |
| 4 | `com.ape.camfaccalibration` |
| 5 | `com.mediatek.camera` |
| 6 | `com.android.settings` |
| 7 | `com.bv.LCTestTool` |
| 8 | `com.ape.mtbf` |
| 9 | `android.virtualdevice.cts.camera` |
| 10 | `net.sourceforge.opencamera` |

Matching is `pkg.startsWith(entry)`, so these are **prefixes**, not exact names.
`com.android.camera2` therefore also matches `com.android.camera2anything`.

Related properties on this unit:

```
ro.camera.expose_aux    = 1
ro.camera.physical_num  = 3
camera.disable_zsl_mode = 1
```

## 2. Packages hardcoded in the camera framework

Not configurable, compiled into `CameraManagerGlobal`:

| package | where | meaning |
| --- | --- | --- |
| `android.camera.cts` | `extractCameraIdListLocked` | test builds see every id |
| `com.android.settings` | `extractCameraIdListLocked` | settings sees hidden ids |
| `com.motorola.motocit` | `CameraManagerGlobal` | Motorola's camera test tool |

In the same method, `com.android.camera2` and `com.android.settings` are compared
with `equals` for the CTS/settings bypass, and `shouldHideCamera` decides per
device id whether an entry survives.

## 3. Camera Extensions service

```
ro.vendor.camera.extensions.package   (unset)
ro.vendor.camera.extensions.service   (unset)
```

Empty here, so the OEM extension service falls back to the default component:

- `com.android.cameraextensions/.CameraExtensionsProxyService`

That component reference also appears in `android/hardware/camera2/extension/`
as the binder target for `ICameraExtensionsProxyService`, and
`com.android.cameraextensions` is the only package besides `com.android.settings`
and `com.motorola.motocit` that the camera2 code names explicitly.

## 4. Lens routing properties

```
ro.com.google.lens.oem_camera_package = com.android.camera2
ro.com.google.lens.oem_image_package  = com.android.camera2
```

Both point at the AOSP camera app, which is why Google Lens integrates with it
and not with a ported GCam.

## 5. Other package-bearing property

```
oem_trusted_authority = com.ontim.camera.photos.SpecialTypesProvider
```

A content provider authority the ROM trusts for camera photo metadata
(`com.ontim.*` is the same vendor family as `CameraOntimAccessUtil`).

## 6. How the gate is evaluated, and why an APK patch can bypass it

`isAuxCameraExposed()` calls `ActivityThread.currentOpPackageName()`, which for a
running app returns `Application.getOpPackageName()`. In this framework that
method is **not final**:

- `android.content.Context.getOpPackageName()` — base declaration, overridable
- `android.content.ContextWrapper.getOpPackageName()` — `public`, delegates to
  `mBase`
- `android.app.ActivityThread.currentOpPackageName()` — calls
  `getApplication().getOpPackageName()`

So an app can return a name that matches one of the prefixes above and the
framework will treat it as an allowed camera package. That is the only
app-side lever on this gate: the list itself is a `ro.` property, fixed at boot.

Worth stating plainly because it bounds the gain: the provider registers two
devices, so clearing the gate exposes nothing extra on this unit. It matters
only for making id checks consistent, not for reaching a third sensor.
