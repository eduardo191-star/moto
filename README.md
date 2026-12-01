# moto

Decompiled framework of the Motorola moto g06 (`lagos`, MT6768, Android 15 / API 35),

## Security review

`docs/security-report.md` is a static security review of this dump: what the
repository actually contains, the overlapping AIDL/Binder surface of the
MediaTek framework, the candidate findings with `file:line` evidence, and what
the dump cannot prove (it has no manifests, SELinux policy, or `system_server`).
A CVE is requested from Motorola in the report; this repository never assigns one.

```bash
python3 tools/security-audit.py --repo .                          # inventory + text rules
python3 tools/binder_surface.py --repo . --md docs/binder-surface.md  # Binder services
python3 -m unittest discover -s tools -p 'test_*.py'
```

