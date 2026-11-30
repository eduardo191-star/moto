.class Lcom/android/server/bluetooth/BluetoothServiceBinder;
.super Landroid/bluetooth/IBluetoothManager$Stub;
.source "BluetoothServiceBinder.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mAppOpsManager:Landroid/app/AppOpsManager;

.field private final mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

.field private final mContext:Landroid/content/Context;

.field private final mPermissionManager:Landroid/permission/PermissionManager;

.field private final mPermissionUtils:Lcom/android/server/bluetooth/BtPermissionUtils;

.field private final mUserManager:Landroid/os/UserManager;

.field private final unusedmLooper:Landroid/os/Looper;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 51
    const-class v0, Lcom/android/server/bluetooth/BluetoothServiceBinder;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Looper;Landroid/content/Context;Landroid/os/UserManager;)V
    .registers 5

    .line 62
    invoke-direct {p0}, Landroid/bluetooth/IBluetoothManager$Stub;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    .line 64
    iput-object p2, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->unusedmLooper:Landroid/os/Looper;

    .line 65
    iput-object p3, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    .line 66
    iput-object p4, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mUserManager:Landroid/os/UserManager;

    .line 67
    const-class p1, Landroid/app/AppOpsManager;

    .line 69
    invoke-virtual {p3, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AppOpsManager;

    const-string p2, "AppOpsManager system service cannot be null"

    .line 68
    invoke-static {p1, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p2, p1

    check-cast p2, Landroid/app/AppOpsManager;

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 71
    const-class p1, Landroid/permission/PermissionManager;

    .line 73
    invoke-virtual {p3, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/permission/PermissionManager;

    const-string p2, "PermissionManager system service cannot be null"

    .line 72
    invoke-static {p1, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p2, p1

    check-cast p2, Landroid/permission/PermissionManager;

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 75
    new-instance p1, Lcom/android/server/bluetooth/BtPermissionUtils;

    invoke-direct {p1, p3}, Lcom/android/server/bluetooth/BtPermissionUtils;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionUtils:Lcom/android/server/bluetooth/BtPermissionUtils;

    return-void
.end method


# virtual methods
.method public disable(Landroid/content/AttributionSource;Z)Z
    .registers 12

    .line 139
    const-string v0, "AttributionSource cannot be null in disable"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    if-nez p2, :cond_c

    .line 142
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->enforcePrivileged(Landroid/content/Context;)V

    .line 145
    :cond_c
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionUtils:Lcom/android/server/bluetooth/BtPermissionUtils;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mUserManager:Landroid/os/UserManager;

    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v7, "disable"

    const/4 v8, 0x1

    move-object v3, p1

    .line 146
    invoke-virtual/range {v1 .. v8}, Lcom/android/server/bluetooth/BtPermissionUtils;->callerCanToggle(Landroid/content/Context;Landroid/content/AttributionSource;Landroid/os/UserManager;Landroid/app/AppOpsManager;Landroid/permission/PermissionManager;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3c

    .line 155
    sget-object p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "disable(): FAILED: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 159
    :cond_3c
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->disable(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public disableBle(Landroid/content/AttributionSource;Landroid/os/IBinder;)Z
    .registers 12
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_CONNECT"
    .end annotation

    .line 263
    const-string v0, "AttributionSource cannot be null in disableBle"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 264
    const-string v0, "IBinder cannot be null in disableBle"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 266
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionUtils:Lcom/android/server/bluetooth/BtPermissionUtils;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mUserManager:Landroid/os/UserManager;

    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v7, "disableBle"

    const/4 v8, 0x0

    move-object v3, p1

    .line 267
    invoke-virtual/range {v1 .. v8}, Lcom/android/server/bluetooth/BtPermissionUtils;->callerCanToggle(Landroid/content/Context;Landroid/content/AttributionSource;Landroid/os/UserManager;Landroid/app/AppOpsManager;Landroid/permission/PermissionManager;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 275
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3a

    .line 276
    sget-object p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "disableBle(): FAILED: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 280
    :cond_3a
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->disableBle(Ljava/lang/String;Landroid/os/IBinder;)Z

    move-result p0

    return p0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.DUMP"
    .end annotation

    .line 348
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.DUMP"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_12

    .line 350
    sget-object p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->TAG:Ljava/lang/String;

    const-string p1, "dump(): Client does not have DUMP permission"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 354
    :cond_12
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/bluetooth/BluetoothManagerService;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enable(Landroid/content/AttributionSource;)Z
    .registers 11
    .param p1    # Landroid/content/AttributionSource;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 93
    const-string v0, "AttributionSource cannot be null in enable"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 95
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionUtils:Lcom/android/server/bluetooth/BtPermissionUtils;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mUserManager:Landroid/os/UserManager;

    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v7, "enable"

    const/4 v8, 0x1

    move-object v3, p1

    .line 96
    invoke-virtual/range {v1 .. v8}, Lcom/android/server/bluetooth/BtPermissionUtils;->callerCanToggle(Landroid/content/Context;Landroid/content/AttributionSource;Landroid/os/UserManager;Landroid/app/AppOpsManager;Landroid/permission/PermissionManager;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_35

    .line 105
    sget-object p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enable(): FAILED: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 109
    :cond_35
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->enable(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public enableBle(Landroid/content/AttributionSource;Landroid/os/IBinder;)Z
    .registers 12
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_CONNECT"
    .end annotation

    .line 240
    const-string v0, "AttributionSource cannot be null in enableBle"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 241
    const-string v0, "IBinder cannot be null in enableBle"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 243
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionUtils:Lcom/android/server/bluetooth/BtPermissionUtils;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mUserManager:Landroid/os/UserManager;

    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v7, "enableBle"

    const/4 v8, 0x0

    move-object v3, p1

    .line 244
    invoke-virtual/range {v1 .. v8}, Lcom/android/server/bluetooth/BtPermissionUtils;->callerCanToggle(Landroid/content/Context;Landroid/content/AttributionSource;Landroid/os/UserManager;Landroid/app/AppOpsManager;Landroid/permission/PermissionManager;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 252
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3a

    .line 253
    sget-object p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "enableBle(): FAILED: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 257
    :cond_3a
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/bluetooth/BluetoothManagerService;->enableBle(Ljava/lang/String;Landroid/os/IBinder;)Z

    move-result p0

    return p0
.end method

.method public enableNoAutoConnect(Landroid/content/AttributionSource;)Z
    .registers 11

    .line 114
    const-string v0, "AttributionSource cannot be null in enableNoAutoConnect"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 116
    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionUtils:Lcom/android/server/bluetooth/BtPermissionUtils;

    iget-object v2, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mUserManager:Landroid/os/UserManager;

    iget-object v5, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mAppOpsManager:Landroid/app/AppOpsManager;

    iget-object v6, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v7, "enableNoAutoConnect"

    const/4 v8, 0x0

    move-object v3, p1

    .line 117
    invoke-virtual/range {v1 .. v8}, Lcom/android/server/bluetooth/BtPermissionUtils;->callerCanToggle(Landroid/content/Context;Landroid/content/AttributionSource;Landroid/os/UserManager;Landroid/app/AppOpsManager;Landroid/permission/PermissionManager;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_35

    .line 126
    sget-object p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enableNoAutoConnect(): FAILED: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 130
    :cond_35
    invoke-static {}, Lcom/android/server/bluetooth/BtPermissionUtils;->getCallingAppId()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isCallerNfc(I)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 134
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->enableNoAutoConnect(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 131
    :cond_4a
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "No permission to enable Bluetooth quietly"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getAddress(Landroid/content/AttributionSource;)Ljava/lang/String;
    .registers 5
    .annotation build Landroid/annotation/RequiresPermission;
        allOf = {
            "android.permission.BLUETOOTH_CONNECT",
            "android.permission.LOCAL_MAC_ADDRESS"
        }
    .end annotation

    .line 176
    const-string v0, "AttributionSource cannot be null in getAddress"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 178
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v2, "getAddress"

    invoke-static {v0, v1, p1, v2}, Lcom/android/server/bluetooth/BtPermissionUtils;->checkConnectPermissionForDataDelivery(Landroid/content/Context;Landroid/permission/PermissionManager;Landroid/content/AttributionSource;Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_13

    return-object v0

    .line 183
    :cond_13
    invoke-static {}, Lcom/android/server/bluetooth/BtPermissionUtils;->getCallingAppId()I

    move-result p1

    invoke-static {p1}, Lcom/android/server/bluetooth/BtPermissionUtils;->isCallerSystem(I)Z

    move-result p1

    if-nez p1, :cond_2f

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionUtils:Lcom/android/server/bluetooth/BtPermissionUtils;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mUserManager:Landroid/os/UserManager;

    .line 184
    invoke-virtual {p1, v1}, Lcom/android/server/bluetooth/BtPermissionUtils;->checkIfCallerIsForegroundUser(Landroid/os/UserManager;)Z

    move-result p1

    if-nez p1, :cond_2f

    .line 185
    sget-object p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->TAG:Ljava/lang/String;

    const-string p1, "getAddress(): Not allowed for non-active and non system user"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 189
    :cond_2f
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.LOCAL_MAC_ADDRESS"

    invoke-virtual {p1, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_43

    .line 191
    sget-object p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->TAG:Ljava/lang/String;

    const-string p1, "getAddress(): Client does not have LOCAL_MAC_ADDRESS permission"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    const-string p0, "02:00:00:00:00:00"

    return-object p0

    .line 195
    :cond_43
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getAddress()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getBtHciSnoopLogMode()I
    .registers 2
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .line 304
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->enforcePrivileged(Landroid/content/Context;)V

    .line 306
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getBtHciSnoopLogMode()I

    move-result p0

    return p0
.end method

.method public getName(Landroid/content/AttributionSource;)Ljava/lang/String;
    .registers 5
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_CONNECT"
    .end annotation

    .line 201
    const-string v0, "AttributionSource cannot be null in getName"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 203
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v2, "getName"

    invoke-static {v0, v1, p1, v2}, Lcom/android/server/bluetooth/BtPermissionUtils;->checkConnectPermissionForDataDelivery(Landroid/content/Context;Landroid/permission/PermissionManager;Landroid/content/AttributionSource;Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_13

    return-object v0

    .line 208
    :cond_13
    invoke-static {}, Lcom/android/server/bluetooth/BtPermissionUtils;->getCallingAppId()I

    move-result p1

    invoke-static {p1}, Lcom/android/server/bluetooth/BtPermissionUtils;->isCallerSystem(I)Z

    move-result p1

    if-nez p1, :cond_2f

    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionUtils:Lcom/android/server/bluetooth/BtPermissionUtils;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mUserManager:Landroid/os/UserManager;

    .line 209
    invoke-virtual {p1, v1}, Lcom/android/server/bluetooth/BtPermissionUtils;->checkIfCallerIsForegroundUser(Landroid/os/UserManager;)Z

    move-result p1

    if-nez p1, :cond_2f

    .line 210
    sget-object p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->TAG:Ljava/lang/String;

    const-string p1, "getName(): not allowed for non-active and non system user"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 214
    :cond_2f
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getState()I
    .registers 3

    .line 164
    invoke-static {}, Lcom/android/server/bluetooth/BtPermissionUtils;->getCallingAppId()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isCallerSystem(I)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionUtils:Lcom/android/server/bluetooth/BtPermissionUtils;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mUserManager:Landroid/os/UserManager;

    .line 165
    invoke-virtual {v0, v1}, Lcom/android/server/bluetooth/BtPermissionUtils;->checkIfCallerIsForegroundUser(Landroid/os/UserManager;)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 166
    sget-object p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->TAG:Ljava/lang/String;

    const-string v0, "getState(): UNAUTHORIZED. Report OFF for non-active and non system user"

    invoke-static {p0, v0}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0xa

    return p0

    .line 170
    :cond_1e
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->getState()I

    move-result p0

    return p0
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 11
    .param p1    # Landroid/os/ParcelFileDescriptor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/ParcelFileDescriptor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/os/ParcelFileDescriptor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 315
    new-instance v0, Lcom/android/server/bluetooth/BluetoothShellCommand;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-direct {v0, v1}, Lcom/android/server/bluetooth/BluetoothShellCommand;-><init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V

    .line 318
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    .line 319
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    .line 320
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v1, p0

    move-object v5, p4

    .line 316
    invoke-virtual/range {v0 .. v5}, Lcom/android/bluetooth/x/com/android/modules/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public isAutoOnEnabled()Z
    .registers 2
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .line 334
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->enforcePrivileged(Landroid/content/Context;)V

    .line 335
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isAutoOnEnabled()Z

    move-result p0

    return p0
.end method

.method public isAutoOnSupported()Z
    .registers 2
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .line 327
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->enforcePrivileged(Landroid/content/Context;)V

    .line 328
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isAutoOnSupported()Z

    move-result p0

    return p0
.end method

.method public isBleAppPresent()Z
    .registers 1

    .line 285
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleAppPresent()Z

    move-result p0

    return p0
.end method

.method public isBleScanAlwaysAvailable()Z
    .registers 1

    .line 234
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isBleScanAlwaysAvailable()Z

    move-result p0

    return p0
.end method

.method public isHearingAidProfileSupported()Z
    .registers 1

    .line 290
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->isHearingAidProfileSupported()Z

    move-result p0

    return p0
.end method

.method public onFactoryReset(Landroid/content/AttributionSource;)Z
    .registers 5
    .annotation build Landroid/annotation/RequiresPermission;
        allOf = {
            "android.permission.BLUETOOTH_CONNECT",
            "android.permission.BLUETOOTH_PRIVILEGED"
        }
    .end annotation

    .line 220
    const-string v0, "AttributionSource cannot be null in onFactoryReset"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 222
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->enforcePrivileged(Landroid/content/Context;)V

    .line 224
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v2, "onFactoryReset"

    invoke-static {v0, v1, p1, v2}, Lcom/android/server/bluetooth/BtPermissionUtils;->checkConnectPermissionForDataDelivery(Landroid/content/Context;Landroid/permission/PermissionManager;Landroid/content/AttributionSource;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_18

    const/4 p0, 0x0

    return p0

    .line 229
    :cond_18
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onFactoryReset()Z

    move-result p0

    return p0
.end method

.method public registerAdapter(Landroid/bluetooth/IBluetoothManagerCallback;)Landroid/bluetooth/IBluetooth;
    .registers 3
    .param p1    # Landroid/bluetooth/IBluetoothManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 81
    const-string v0, "Callback cannot be null in registerAdapter"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 82
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->registerAdapter(Landroid/bluetooth/IBluetoothManagerCallback;)Landroid/bluetooth/IBluetooth;

    move-result-object p0

    return-object p0
.end method

.method public setAutoOnEnabled(Z)V
    .registers 3
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .line 341
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->enforcePrivileged(Landroid/content/Context;)V

    .line 342
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->setAutoOnEnabled(Z)V

    return-void
.end method

.method public setBtHciSnoopLogMode(I)I
    .registers 3
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_PRIVILEGED"
    .end annotation

    .line 296
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->enforcePrivileged(Landroid/content/Context;)V

    .line 298
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->setBtHciSnoopLogMode(I)I

    move-result p0

    return p0
.end method

.method public unregisterAdapter(Landroid/bluetooth/IBluetoothManagerCallback;)V
    .registers 3
    .param p1    # Landroid/bluetooth/IBluetoothManagerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 87
    const-string v0, "Callback cannot be null in unregisterAdapter"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 88
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothServiceBinder;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->unregisterAdapter(Landroid/bluetooth/IBluetoothManagerCallback;)V

    return-void
.end method
