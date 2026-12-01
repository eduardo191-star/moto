"""Tests for tools/binder_surface.py.

The repository only ships framework/vendor JARs and their smali, so the tool is
tested on synthetic trees that mirror the layout the decompile workflow produces:

    moto/<partition>_a/<artifact>_smali/<pkg>/<Class>.smali

Run with:  python3 -m unittest discover -s tools -p 'test_*.py'
"""

import importlib.util
import json
import os
import sys
import tempfile
import textwrap
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
SCRIPT = os.path.join(HERE, "binder_surface.py")


def load_module():
    spec = importlib.util.spec_from_file_location("binder_surface", SCRIPT)
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    return module


bs = load_module()


def write(root, relative, content):
    path = os.path.join(root, relative)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as handle:
        handle.write(textwrap.dedent(content))
    return path


INTERFACE = """\
.class public interface abstract Lvendor/IVendor;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;

.method public abstract getSecret(I)Ljava/lang/String;
.end method

.method public abstract getVersion()I
.end method
"""

STUB = """\
.class public abstract Lvendor/IVendor$Stub;
.super Landroid/os/Binder;
.source "IVendor.java"

# interfaces
.implements Lvendor/IVendor;

.method public static asInterface(Landroid/os/IBinder;)Lvendor/IVendor;
    .registers 1
    const/4 v0, 0x0
    return-object v0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 5
    const/4 v0, 0x1
    return v0
.end method
"""

IMPLEMENTATION = """\
.class public Lvendor/VendorService;
.super Lvendor/IVendor$Stub;
.source "VendorService.java"

.method public constructor <init>()V
    .registers 3
    invoke-direct {p0}, Lvendor/IVendor$Stub;-><init>()V
    const-string v0, "vendor"
    invoke-static {v0, p0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    return-void
.end method

.method public getSecret(I)Ljava/lang/String;
    .registers 3
    iget-object v0, p0, Lvendor/VendorService;->mContext:Landroid/content/Context;
    const-string v1, "android.permission.READ_SECRET"
    invoke-virtual {v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;)V
    const/4 v0, 0x0
    return-object v0
.end method

.method public getVersion()I
    .registers 1
    const/4 v0, 0x1
    return v0
.end method
"""

# Same server, registered somewhere else (the shape `addService(name, field)` needs).
SERVICE_CLASS = IMPLEMENTATION.replace(
    '    const-string v0, "vendor"\n'
    '    invoke-static {v0, p0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V\n',
    "",
)


class BinderSurfaceTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.repo = self.tmp.name
        self.pkg = os.path.join(
            self.repo, "moto", "csds particion", "system_ext_a", "framework",
            "vendor_smali", "vendor",
        )

    def tearDown(self):
        self.tmp.cleanup()

    def _write_service(self):
        write(self.pkg, "IVendor.smali", INTERFACE)
        write(self.pkg, "IVendor$Stub.smali", STUB)
        write(self.pkg, "VendorService.smali", IMPLEMENTATION)

    def test_parse_reads_class_and_methods(self):
        path = write(self.pkg, "Thing.smali", """\
            .class public Lvendor/Thing;
            .super Ljava/lang/Object;
            .method public run()V
                nop
            .end method
            """)
        header, methods = bs.parse(path)
        self.assertEqual(header["class"], "vendor/Thing")
        self.assertEqual(header["super"], "java/lang/Object")
        self.assertIn("run", methods)

    def test_analyse_finds_service_interface_and_surface(self):
        self._write_service()
        rows = bs.analyse(self.repo)
        self.assertEqual(len(rows), 1)
        row = rows[0]
        self.assertEqual(row["service"], "vendor")
        self.assertEqual(row["interface"], "vendor/IVendor")
        self.assertEqual(row["registrar"], "vendor/VendorService")
        self.assertEqual(row["transactions"], ["getSecret", "getVersion"])
        self.assertIn("VendorService.smali", row["implementation"])

    def test_analyse_marks_guarded_and_unguarded_transactions(self):
        self._write_service()
        row = bs.analyse(self.repo)[0]
        self.assertEqual(row["guarded_transactions"], 1)
        self.assertEqual(row["unguarded_transactions"], ["getVersion"])
        self.assertEqual(row["interface"], "vendor/IVendor")

    def test_service_name_follows_move_object(self):
        write(self.pkg, "Manual.smali", """\
            .class public Lvendor/Manual;
            .super Ljava/lang/Object;
            .method public publish(Landroid/os/IBinder;)V
                const-string v0, "manual"
                move-object v1, v0
                invoke-static {v1, p1}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
                return-void
            .end method
            """)
        rows = bs.analyse(self.repo)
        self.assertEqual([row["service"] for row in rows], ["manual"])
        self.assertIsNone(rows[0]["interface"])
        self.assertEqual(rows[0]["transactions"], [])

    def test_register_reused_later_is_not_a_service_name(self):
        write(self.pkg, "Reuse.smali", """\
            .class public Lvendor/Reuse;
            .super Ljava/lang/Object;
            .method public publish(Landroid/os/IBinder;Ljava/lang/String;)V
                invoke-static {p2, p1}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
                const-string v0, "not a service"
                return-void
            .end method
            """)
        self.assertEqual(bs.analyse(self.repo), [])

    def test_report_is_a_lead_not_a_confirmed_vulnerability(self):
        self._write_service()
        report = bs.build_markdown(bs.analyse(self.repo))
        self.assertIn("A missing check is a *lead*", report)
        self.assertIn("## Services with operations that contain no caller check", report)
        self.assertIn("getVersion", report)
        self.assertNotIn("CVE-", report)

    def test_aidl_server_reached_through_a_field(self):
        """`addService(name, mService)` where mService is the AIDL server.

        This is the shape used by MediaTek (`AnrManagerImpl.AddAnrManagerService`)
        and by `AmsExtImpl.addDuraSpeedService`: the binder is a field, not `this`.
        """
        write(self.pkg, "Holder.smali", """\
            .class public Lvendor/Holder;
            .super Ljava/lang/Object;
            .field private mService:Lvendor/VendorService;
            .method public publish()V
                iget-object v0, p0, Lvendor/Holder;->mService:Lvendor/VendorService;
                const-string v1, "vendor"
                invoke-static {v1, v0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
                return-void
            .end method
            """)
        write(self.pkg, "IVendor.smali", INTERFACE)
        write(self.pkg, "IVendor$Stub.smali", STUB)
        write(self.pkg, "VendorService.smali", SERVICE_CLASS)
        rows = bs.analyse(self.repo)
        self.assertEqual(len(rows), 1)
        self.assertEqual(rows[0]["interface"], "vendor/IVendor")
        self.assertIn("VendorService.smali", rows[0]["implementation"])

    def test_plain_binder_field_has_no_guessed_interface(self):
        write(self.pkg, "Holder.smali", """\
            .class public Lvendor/Holder;
            .super Ljava/lang/Object;
            .field private mService:Ljava/lang/Object;
            .method public publish()V
                iget-object v0, p0, Lvendor/Holder;->mService:Ljava/lang/Object;
                const-string v1, "helper"
                invoke-static {v1, v0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
                return-void
            .end method
            """)
        rows = bs.analyse(self.repo)
        self.assertEqual(len(rows), 1)
        self.assertIsNone(rows[0]["interface"])
        self.assertEqual(rows[0]["transactions"], [])

    def test_vendor_package_is_flagged(self):
        write(self.pkg, "MtkThing.smali", """\
            .class public Lcom/mediatek/MtkThing;
            .super Ljava/lang/Object;
            .method public publish()V
                const-string v0, "mtk"
                invoke-static {v0, p0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
                return-void
            .end method
            """)
        rows = bs.analyse(self.repo)
        self.assertEqual([row["vendor"] for row in rows], [True])

    def test_cli_json_is_machine_readable(self):
        self._write_service()
        import contextlib
        import io
        buffer = io.StringIO()
        with contextlib.redirect_stdout(buffer):
            self.assertEqual(bs.main(["--repo", self.repo, "--json"]), 0)
        rows = json.loads(buffer.getvalue())
        self.assertEqual(rows[0]["service"], "vendor")

    def test_cli_writes_markdown(self):
        self._write_service()
        out = os.path.join(self.repo, "docs", "binder.md")
        self.assertEqual(bs.main(["--repo", self.repo, "--md", out]), 0)
        with open(out, encoding="utf-8") as handle:
            self.assertIn("`vendor`", handle.read())


if __name__ == "__main__":
    unittest.main()
