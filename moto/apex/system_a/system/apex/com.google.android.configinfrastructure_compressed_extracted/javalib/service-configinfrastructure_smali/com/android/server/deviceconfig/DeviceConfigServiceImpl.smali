.class public Lcom/android/server/deviceconfig/DeviceConfigServiceImpl;
.super Landroid/provider/aidl/IDeviceConfigManager$Stub;
.source "DeviceConfigServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/DeviceConfigServiceImpl$MyShellCommand;
    }
.end annotation


# instance fields
.field private final mDbAdapter:Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Landroid/provider/aidl/IDeviceConfigManager$Stub;-><init>()V

    .line 44
    new-instance v0, Lcom/android/server/deviceconfig/db/DeviceConfigDbHelper;

    invoke-direct {v0, p1}, Lcom/android/server/deviceconfig/db/DeviceConfigDbHelper;-><init>(Landroid/content/Context;)V

    .line 45
    new-instance p1, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    iput-object p1, p0, Lcom/android/server/deviceconfig/DeviceConfigServiceImpl;->mDbAdapter:Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;

    .line 47
    invoke-static {}, Landroid/provider/DeviceConfigInitializer;->getDeviceConfigServiceManager()Landroid/provider/DeviceConfigServiceManager;

    move-result-object p1

    .line 48
    invoke-virtual {p1}, Landroid/provider/DeviceConfigServiceManager;->getDeviceConfigUpdatableServiceRegisterer()Landroid/provider/DeviceConfigServiceManager$ServiceRegisterer;

    move-result-object p1

    .line 49
    invoke-virtual {p1, p0}, Landroid/provider/DeviceConfigServiceManager$ServiceRegisterer;->register(Landroid/os/IBinder;)V

    return-void
.end method


# virtual methods
.method public deleteProperty(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 69
    iget-object p0, p0, Lcom/android/server/deviceconfig/DeviceConfigServiceImpl;->mDbAdapter:Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->deleteValue(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public getProperties(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/Map;
    .registers 3

    .line 54
    iget-object p0, p0, Lcom/android/server/deviceconfig/DeviceConfigServiceImpl;->mDbAdapter:Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->getValuesForNamespace(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 11

    .line 76
    new-instance v0, Lcom/android/server/deviceconfig/DeviceConfigServiceImpl$MyShellCommand;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/DeviceConfigServiceImpl$MyShellCommand;-><init>()V

    .line 77
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v1, p0

    move-object v5, p4

    .line 76
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public setProperties(Ljava/lang/String;Ljava/util/Map;)Z
    .registers 3

    .line 59
    iget-object p0, p0, Lcom/android/server/deviceconfig/DeviceConfigServiceImpl;->mDbAdapter:Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->setValues(Ljava/lang/String;Ljava/util/Map;)Z

    move-result p0

    return p0
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    .line 64
    iget-object p0, p0, Lcom/android/server/deviceconfig/DeviceConfigServiceImpl;->mDbAdapter:Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/deviceconfig/db/DeviceConfigDbAdapter;->setValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method
