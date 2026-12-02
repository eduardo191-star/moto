# moto

Decompiled framework of the Motorola moto g06 (`lagos`, MT6768, Android 15 / API 35),

## Analysis documents

- [`docs/adb-shell-and-shizuku-client.md`](docs/adb-shell-and-shizuku-client.md) — how adb, shell,
  root and developer options work on this device (with smali file:line evidence), and the design
  for a Shizuku-like client built on the MediaTek and Motorola frameworks. Re-derive the findings
  with `python3 tools/adb-surface.py --format md`; pin them with
  `python3 -m unittest discover -s tests`.
