# Stock camera: how it reaches the sensors

`/system/app/OntimCamera2/OntimCamera2.apk` (`com.android.camera2`,
version 1.0.2601.15S) is the ROM's camera and the one whose package is on
`ro.camera.aux.packagelist`. Decompiled with the same APKEditor the patcher
uses (`frameworkVersion=35`): 6,621 smali classes.

## It has no special access

```
pkgFlags   SYSTEM HAS_CODE ALLOW_CLEAR_USER_DATA ALLOW_BACKUP LARGE_HEAP
path       /system/app/OntimCamera2     (not priv-app)
permissions only android.permission.CAMERA, FOREGROUND_SERVICE_CAMERA
sharedUserId  none
```

No `CAMERA_INJECT_EXTERNAL_CAMERA`, no privileged app directory, no shared uid
with the platform. Being on the aux list buys it nothing extra on this unit,
because there is no auxiliary device to reveal.

## It enumerates cameras exactly like any other app

The only entry point in the decompiled code:

```smali
# com/android/ex/camera2/portability/AndroidCamera2AgentImpl.smali:318
invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;
```

No `CameraOntimAccessUtil` reference, no `getPhysicalCameraIds`, no
`isHiddenPhysicalCamera`, no `LOGICAL_MULTI_CAMERA`. It is a port of the AOSP
SnapdragonCamera lineage (`com.android.camera.one.v2`, `com.cdv.io`,
`com.meicam`), and it predates the MediaTek aux-camera scheme.

The two string hits that look promising are unrelated: `"aux"` is an XMP schema
namespace in `com.adobe.xmp.impl`, and `"macro"` is a focus scene mode in
`AndroidCameraCapabilities`.

## What the device shows while it runs

```
11-29 20:23:39.698  TnGestureLauncherServiceEx: onCameraUnavailable
                    cameraId :0 cameraStatusMap:{0=1, 1=0}
11-29 20:23:39.979  CAM2PORT_CamAgnt: onCameraOpened,
                    CameraProxy = SprdAndroidCamera2AgentImpl$SprdAndroidCamera2ProxyImpl
11-29 20:23:50.892  CAM2PORT_CamAgntImp: CaptureReader.close / RELEASE
```

`cameraStatusMap:{0=1, 1=0}` is the whole list it can see: two entries. It opens
device 0, works, and closes. Every `sensorDev(...)` line in the log is
`sensorDev(1)`, so it drives one sensor at a time through the same HAL.

Service history confirms the id space is two:

```
ADD device 0, reason: (Device added)
ADD device 1, reason: (Device added)
CONNECT device 0 client for package com.android.camera2
```

## Conclusion

The stock camera reaches the sensors through the ordinary public API, with the
same two ids any app gets. It is not a privileged client and does not use a
private door.

So there is no "stock camera privilege" to copy into the GCam port: no extra
sensor is being kept from third-party apps, because no extra sensor is
registered. The vendor config names three rear lenses
(`REAR_MAIN 1`, `REAR_UW 4`, `REAR_TELE 6`) but those are ISP pipeline ids; the
provider exposes one back device and one front device, and the stock app uses
exactly those.

Practical consequence for the port: any patch aimed at "unlock what the stock
camera sees" has nothing to unlock. The useful work remains compatibility
(Android 16 APIs, missing classes), not camera enumeration.
