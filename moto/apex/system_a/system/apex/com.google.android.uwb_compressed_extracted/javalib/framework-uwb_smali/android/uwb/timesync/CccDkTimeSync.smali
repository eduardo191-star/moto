.class public final Landroid/uwb/timesync/CccDkTimeSync;
.super Ljava/lang/Object;
.source "CccDkTimeSync.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;,
        Landroid/uwb/timesync/CccDkTimeSync$VersionListenerWrapper;,
        Landroid/uwb/timesync/CccDkTimeSync$VersionListener;,
        Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;,
        Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;,
        Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;,
        Landroid/uwb/timesync/CccDkTimeSync$EventCallback;,
        Landroid/uwb/timesync/CccDkTimeSync$BleLmpEvent;,
        Landroid/uwb/timesync/CccDkTimeSync$Direction;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "CccDkTimeSync"

.field public static final blacklist VERSION:Landroid/uwb/timesync/Version;

.field public static final blacklist VERSION_UNSUPPORTED:Landroid/uwb/timesync/Version;


# instance fields
.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mPermissionManager:Landroid/permission/PermissionManager;

.field private blacklist mService:Landroid/uwb/timesync/ICccDkTimeSync;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fputmService(Landroid/uwb/timesync/CccDkTimeSync;Landroid/uwb/timesync/ICccDkTimeSync;)V
    .registers 2

    iput-object p1, p0, Landroid/uwb/timesync/CccDkTimeSync;->mService:Landroid/uwb/timesync/ICccDkTimeSync;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Landroid/uwb/timesync/CccDkTimeSync;->enforceUwbPrivilegedPermission(Landroid/content/Context;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 58
    new-instance v0, Landroid/uwb/timesync/Version;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Landroid/uwb/timesync/Version;-><init>(II)V

    sput-object v0, Landroid/uwb/timesync/CccDkTimeSync;->VERSION:Landroid/uwb/timesync/Version;

    .line 60
    new-instance v0, Landroid/uwb/timesync/Version;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/uwb/timesync/Version;-><init>(II)V

    sput-object v0, Landroid/uwb/timesync/CccDkTimeSync;->VERSION_UNSUPPORTED:Landroid/uwb/timesync/Version;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/uwb/timesync/ICccDkTimeSync;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/uwb/timesync/ICccDkTimeSync;

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    iput-object p1, p0, Landroid/uwb/timesync/CccDkTimeSync;->mContext:Landroid/content/Context;

    .line 126
    iput-object p2, p0, Landroid/uwb/timesync/CccDkTimeSync;->mService:Landroid/uwb/timesync/ICccDkTimeSync;

    .line 127
    const-class v0, Landroid/permission/PermissionManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/permission/PermissionManager;

    iput-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 128
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Ljava/util/concurrent/Executor;Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;)V
    .registers 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "callback"    # Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    if-eqz p2, :cond_50

    if-eqz p3, :cond_50

    .line 80
    const-class v0, Landroid/permission/PermissionManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/permission/PermissionManager;

    iput-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 81
    iput-object p1, p0, Landroid/uwb/timesync/CccDkTimeSync;->mContext:Landroid/content/Context;

    .line 82
    const-string v0, "Constructor CccDkTimeSync"

    const-string v1, "CccDkTimeSync"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    new-instance v0, Landroid/uwb/timesync/CccDkTimeSync$1;

    invoke-direct {v0, p0, p2, p3}, Landroid/uwb/timesync/CccDkTimeSync$1;-><init>(Landroid/uwb/timesync/CccDkTimeSync;Ljava/util/concurrent/Executor;Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;)V

    .line 110
    .local v0, "connection":Landroid/content/ServiceConnection;
    new-instance v2, Landroid/content/Intent;

    const-class v3, Landroid/uwb/timesync/ICccDkTimeSync;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 111
    .local v2, "intent":Landroid/content/Intent;
    nop

    .line 112
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 113
    const/high16 v4, 0x100000

    invoke-virtual {v3, v2, v4}, Landroid/content/pm/PackageManager;->resolveService(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v3

    .line 114
    .local v3, "resolveInfo":Landroid/content/pm/ResolveInfo;
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v4, v4, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 115
    nop

    .line 116
    const/4 v4, 0x1

    invoke-virtual {p1, v2, v0, v4}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v4

    .line 117
    .local v4, "bindingSuccessful":Z
    if-eqz v4, :cond_4a

    .line 118
    const-string v5, "bindService successful"

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4f

    .line 120
    :cond_4a
    const-string v5, "bindService failed"

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    :goto_4f
    return-void

    .line 78
    .end local v0    # "connection":Landroid/content/ServiceConnection;
    .end local v2    # "intent":Landroid/content/Intent;
    .end local v3    # "resolveInfo":Landroid/content/pm/ResolveInfo;
    .end local v4    # "bindingSuccessful":Z
    :cond_50
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Arguments must not be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist checkBluetoothConnectPermissionForPreFlight()V
    .registers 5

    .line 309
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v0

    .line 311
    .local v0, "attributionSource":Landroid/content/AttributionSource;
    invoke-virtual {v0}, Landroid/content/AttributionSource;->checkCallingUid()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 315
    iget-object v1, p0, Landroid/uwb/timesync/CccDkTimeSync;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v2, "android.permission.BLUETOOTH_CONNECT"

    invoke-virtual {v1, v2, v0}, Landroid/permission/PermissionManager;->checkPermissionForPreflight(Ljava/lang/String;Landroid/content/AttributionSource;)I

    move-result v1

    .line 317
    .local v1, "permissionCheckResult":I
    if-nez v1, :cond_17

    .line 320
    return-void

    .line 318
    :cond_17
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "Caller does not hold BLUETOOTH_CONNECT permission"

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 312
    .end local v1    # "permissionCheckResult":I
    :cond_1f
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid attribution source "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static blacklist enforceUwbPrivilegedPermission(Landroid/content/Context;)V
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 131
    const-string v0, "android.permission.UWB_PRIVILEGED"

    const-string v1, "UwbService"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    return-void
.end method


# virtual methods
.method public blacklist getApiVersion(Landroid/uwb/timesync/Version;Landroid/uwb/timesync/Version;Landroid/uwb/timesync/CccDkTimeSync$VersionListener;)V
    .registers 7
    .param p1, "versionMin"    # Landroid/uwb/timesync/Version;
    .param p2, "versionMax"    # Landroid/uwb/timesync/Version;
    .param p3, "listener"    # Landroid/uwb/timesync/CccDkTimeSync$VersionListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 180
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync;->mService:Landroid/uwb/timesync/ICccDkTimeSync;

    if-eqz v0, :cond_18

    .line 184
    :try_start_4
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync;->mService:Landroid/uwb/timesync/ICccDkTimeSync;

    new-instance v1, Landroid/uwb/timesync/CccDkTimeSync$VersionListenerWrapper;

    iget-object v2, p0, Landroid/uwb/timesync/CccDkTimeSync;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, p3}, Landroid/uwb/timesync/CccDkTimeSync$VersionListenerWrapper;-><init>(Landroid/content/Context;Landroid/uwb/timesync/CccDkTimeSync$VersionListener;)V

    invoke-interface {v0, p1, p2, v1}, Landroid/uwb/timesync/ICccDkTimeSync;->getApiVersion(Landroid/uwb/timesync/Version;Landroid/uwb/timesync/Version;Landroid/uwb/timesync/IVersionListener;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_10} :catch_12

    .line 189
    nop

    .line 190
    return-void

    .line 187
    :catch_12
    move-exception v0

    .line 188
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 181
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "service not connected to system"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist registerBleLmpEventListener([BLandroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;)V
    .registers 6
    .param p1, "address"    # [B
    .param p2, "listener"    # Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 333
    invoke-direct {p0}, Landroid/uwb/timesync/CccDkTimeSync;->checkBluetoothConnectPermissionForPreFlight()V

    .line 335
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync;->mService:Landroid/uwb/timesync/ICccDkTimeSync;

    if-eqz v0, :cond_14

    .line 338
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync;->mService:Landroid/uwb/timesync/ICccDkTimeSync;

    new-instance v1, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;

    iget-object v2, p0, Landroid/uwb/timesync/CccDkTimeSync;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, p2}, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;-><init>(Landroid/content/Context;Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;)V

    invoke-interface {v0, p1, v1}, Landroid/uwb/timesync/ICccDkTimeSync;->registerBleLmpEventListener([BLandroid/uwb/timesync/IBleLmpEventListener;)V

    .line 340
    return-void

    .line 336
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "service not connected to system"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist registerEventCallback([BLandroid/uwb/timesync/CccDkTimeSync$EventCallback;)V
    .registers 6
    .param p1, "address"    # [B
    .param p2, "callback"    # Landroid/uwb/timesync/CccDkTimeSync$EventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 354
    invoke-direct {p0}, Landroid/uwb/timesync/CccDkTimeSync;->checkBluetoothConnectPermissionForPreFlight()V

    .line 356
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync;->mService:Landroid/uwb/timesync/ICccDkTimeSync;

    if-eqz v0, :cond_14

    .line 359
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync;->mService:Landroid/uwb/timesync/ICccDkTimeSync;

    new-instance v1, Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;

    iget-object v2, p0, Landroid/uwb/timesync/CccDkTimeSync;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, p2}, Landroid/uwb/timesync/CccDkTimeSync$EventCallbackWrapper;-><init>(Landroid/content/Context;Landroid/uwb/timesync/CccDkTimeSync$EventCallback;)V

    invoke-interface {v0, p1, v1}, Landroid/uwb/timesync/ICccDkTimeSync;->registerEventCallback([BLandroid/uwb/timesync/IEventCallback;)V

    .line 360
    return-void

    .line 357
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "service not connected to system"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist unregisterBleLmpEventListener([B)V
    .registers 2
    .param p1, "address"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 369
    invoke-virtual {p0, p1}, Landroid/uwb/timesync/CccDkTimeSync;->unregisterEventCallback([B)V

    .line 370
    return-void
.end method

.method public blacklist unregisterEventCallback([B)V
    .registers 4
    .param p1, "address"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 381
    invoke-direct {p0}, Landroid/uwb/timesync/CccDkTimeSync;->checkBluetoothConnectPermissionForPreFlight()V

    .line 383
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync;->mService:Landroid/uwb/timesync/ICccDkTimeSync;

    if-eqz v0, :cond_d

    .line 386
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync;->mService:Landroid/uwb/timesync/ICccDkTimeSync;

    invoke-interface {v0, p1}, Landroid/uwb/timesync/ICccDkTimeSync;->unregisterEventCallback([B)V

    .line 387
    return-void

    .line 384
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "service not connected to system"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
