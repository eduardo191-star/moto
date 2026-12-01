# moto

Decompiled framework of the Motorola moto g06 (`lagos`, MT6768, Android 15 / API 35),
kept as smali so APIs can be diffed against an APK ported from another device.

This repository answers one question: **can this phone resolve this class?**

## Layout

```
moto/
  csds particion/            # what was pulled from the device partitions
    system_a/system/framework/
      framework.jar          # the real framework.jar (43 MB, 5 dex)
      framework_smali/       # its 32,875 classes
      services_smali/        # 16,849
      telephony-common_smali/# 3,032
      ...
    system_ext_a/system/framework/
      mediatek-*-smali/      # MediaTek additions (vendor APIs)
    product_a/, vendor_a/
  apex/
    system_a/system/apex/
      com.google.android.tethering_compressed.apex
      com.google.android.tethering_compressed_extracted/
        javalib/framework-connectivity_smali/   # ConnectivityManager lives here
      ...                   # all 36 APEXes of the device, decompiled
```

Totals: **93,296 smali classes**, 2.7 GB.

Several classes that look like they belong to `framework.jar` actually ship in an
APEX on Android 14+, and missing them is a common source of false positives:

| class | provided by |
| --- | --- |
| `android.net.ConnectivityManager` | APEX `com.google.android.tethering` |
| `android.provider.MediaStore` | APEX `com.google.android.mediaprovider` |
| `android.util.StatsEvent` | APEX `com.google.android.os.statsd` |

## Usage

```bash
# rebuild the class index (~92k entries, a few seconds)
python3 tools/index-and-audit.py --index

# check a decompiled APK against the device
python3 tools/index-and-audit.py --audit /path/to/apktool-output --out report.md

# what the camera framework exposes here, rebuilt from the smali
python3 tools/camera_access.py
python3 -m unittest discover -s tools -p 'test_*.py'
```

`docs/camera-access-report.md` is the camera-access report: which ids an app
gets, why the aux gate reveals nothing on this unit, what MediaTek's
`blacklist`-only camera API adds, and what remains HAL-side.

The audit lists every `android/*` type the APK mentions that neither the device
nor the APK itself provides, tagged by how it is used:

- `HEREDA` — appears in `.super`/`.implements`: the class cannot load at all
- `CAMPO` — appears in a `.field` declaration: verification fails on load
- `cuerpo` — only inside method bodies: fails only if that path executes

Only the first two block startup. That distinction is what turned "15 missing
classes" into one real blocker when porting Pixel Camera 11.1 to this device.

## Regenerating

`.github/workflows/decompile.yml` rebuilds everything from a fresh pull: it
extracts each APEX (erofs or ext4 payload), decompiles every JAR with a
`baksmali` built from `google/smali`, and skips work already marked with
`.decompiled_ok` / `.extracted_ok`.

The `_smali` suffix identifies decompiled output; the sibling `.jar`/`.apex` is
the original artifact and is what the workflow re-checks.
