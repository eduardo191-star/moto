.class Lcom/android/server/bluetooth/BtPermissionUtils;
.super Ljava/lang/Object;
.source "BtPermissionUtils.java"


# static fields
.field private static final FLAGS_SYSTEM_APP:I = 0x81

.field private static final TAG:Ljava/lang/String; = "BtPermissionUtils"


# instance fields
.field private final mSystemUiUid:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 59
    :try_start_4
    sget-object v1, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    const/4 v2, 0x0

    .line 60
    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p1

    .line 61
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v1, "com.android.systemui"

    const-wide/32 v2, 0x100000

    .line 64
    invoke-static {v2, v3}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v2

    .line 62
    invoke-virtual {p1, v1, v2}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)I

    move-result v0

    .line 66
    sget-object p1, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Detected SystemUiUid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_32} :catch_33

    goto :goto_3a

    .line 68
    :catch_33
    sget-object p1, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    const-string v1, "Unable to resolve SystemUI\'s UID."

    invoke-static {p1, v1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    :goto_3a
    iput v0, p0, Lcom/android/server/bluetooth/BtPermissionUtils;->mSystemUiUid:I

    return-void
.end method

.method private checkBluetoothPermissions(Landroid/content/Context;Landroid/content/AttributionSource;Landroid/os/UserManager;Landroid/app/AppOpsManager;Landroid/permission/PermissionManager;Ljava/lang/String;Z)Z
    .registers 11
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_CONNECT"
    .end annotation

    .line 324
    invoke-static {}, Lcom/android/server/bluetooth/BtPermissionUtils;->getCallingAppId()I

    move-result v0

    .line 325
    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isCallerSystem(I)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_c

    return v2

    .line 326
    :cond_c
    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isCallerShell(I)Z

    move-result v1

    if-eqz v1, :cond_13

    return v2

    .line 327
    :cond_13
    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isCallerRoot(I)Z

    move-result v0

    if-eqz v0, :cond_1a

    return v2

    .line 328
    :cond_1a
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p4, v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->checkPackage(Landroid/app/AppOpsManager;Ljava/lang/String;)V

    const/4 p4, 0x0

    if-eqz p7, :cond_32

    .line 330
    invoke-virtual {p0, p3}, Lcom/android/server/bluetooth/BtPermissionUtils;->checkIfCallerIsForegroundUser(Landroid/os/UserManager;)Z

    move-result p0

    if-nez p0, :cond_32

    .line 331
    sget-object p0, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    const-string p1, "Not allowed for non-active and non system user"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return p4

    .line 335
    :cond_32
    invoke-static {p1, p5, p2, p6}, Lcom/android/server/bluetooth/BtPermissionUtils;->checkConnectPermissionForDataDelivery(Landroid/content/Context;Landroid/permission/PermissionManager;Landroid/content/AttributionSource;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_39

    return p4

    :cond_39
    return v2
.end method

.method private static checkCompatChangeRestriction(Landroid/content/AttributionSource;Landroid/content/Context;)Z
    .registers 6

    .line 343
    invoke-virtual {p0}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 345
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 346
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    const-wide/32 v2, 0xd05f169

    .line 347
    invoke-static {v2, v3, v0}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JI)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 348
    invoke-static {p1, v1, v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isPrivileged(Landroid/content/Context;II)Z

    move-result v1

    if-nez v1, :cond_36

    .line 349
    invoke-static {p1, p0, v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isSystem(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_36

    .line 350
    invoke-static {p1, v0, p0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isDeviceOwner(Landroid/content/Context;ILjava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 351
    invoke-static {p1, v0, p0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isProfileOwner(Landroid/content/Context;ILjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_36

    .line 352
    sget-object p0, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    const-string p1, "Caller is not one of: privileged | system | deviceOwner | profileOwner"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_36
    const/4 p0, 0x1

    return p0
.end method

.method static checkConnectPermissionForDataDelivery(Landroid/content/Context;Landroid/permission/PermissionManager;Landroid/content/AttributionSource;Ljava/lang/String;)Z
    .registers 5
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.BLUETOOTH_CONNECT"
    .end annotation

    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "AndroidFrameworkRequiresPermission"
        }
    .end annotation

    .line 88
    new-instance v0, Landroid/content/AttributionSource$Builder;

    .line 89
    invoke-virtual {p0}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/content/AttributionSource$Builder;-><init>(Landroid/content/AttributionSource;)V

    invoke-virtual {v0, p2}, Landroid/content/AttributionSource$Builder;->setNext(Landroid/content/AttributionSource;)Landroid/content/AttributionSource$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    move-result-object p0

    .line 90
    const-string v0, "android.permission.BLUETOOTH_CONNECT"

    .line 91
    invoke-virtual {p1, v0, p0, p3}, Landroid/permission/PermissionManager;->checkPermissionForDataDeliveryFromDataSource(Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_1b

    const/4 p0, 0x1

    return p0

    .line 97
    :cond_1b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Need android.permission.BLUETOOTH_CONNECT permission for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    if-eq p0, p2, :cond_3e

    .line 101
    sget-object p0, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 99
    :cond_3e
    new-instance p0, Ljava/lang/SecurityException;

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static checkPackage(Landroid/app/AppOpsManager;Ljava/lang/String;)V
    .registers 6

    .line 258
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    if-nez p1, :cond_1d

    .line 260
    sget-object p0, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkPackage(): called with null packageName from "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 265
    :cond_1d
    :try_start_1d
    invoke-virtual {p0, v0, p1}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V
    :try_end_20
    .catch Ljava/lang/SecurityException; {:try_start_1d .. :try_end_20} :catch_21

    return-void

    :catch_21
    move-exception p0

    .line 267
    sget-object v1, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkPackage(): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " does not belong to uid "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    new-instance p1, Ljava/lang/SecurityException;

    invoke-virtual {p0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static enforcePrivileged(Landroid/content/Context;)V
    .registers 3

    .line 141
    const-string v0, "android.permission.BLUETOOTH_PRIVILEGED"

    const-string v1, "Need BLUETOOTH_PRIVILEGED permission"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static getCallingAppId()I
    .registers 1

    .line 146
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    return v0
.end method

.method private static isBluetoothDisallowed(Landroid/os/UserManager;)Z
    .registers 5

    .line 243
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 245
    :try_start_4
    const-string v2, "no_bluetooth"

    sget-object v3, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {p0, v2, v3}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 248
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_10
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 249
    throw p0
.end method

.method static isCallerNfc(I)Z
    .registers 2

    .line 0
    const/16 v0, 0x403

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method private static isCallerRoot(I)Z
    .registers 1

    .line 0
    if-nez p0, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method

.method private static isCallerShell(I)Z
    .registers 2

    .line 0
    const/16 v0, 0x7d0

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method static isCallerSystem(I)Z
    .registers 2

    .line 0
    const/16 v0, 0x3e8

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method private isCallerSystemUi(I)Z
    .registers 2

    .line 166
    iget p0, p0, Lcom/android/server/bluetooth/BtPermissionUtils;->mSystemUiUid:I

    if-ne p1, p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method private static isDeviceOwner(Landroid/content/Context;ILjava/lang/String;)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p2, :cond_b

    .line 199
    sget-object p0, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    const-string p1, "isDeviceOwner: packageName is null, returning false"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 203
    :cond_b
    const-class v1, Landroid/app/admin/DevicePolicyManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/admin/DevicePolicyManager;

    if-nez p0, :cond_1d

    .line 205
    sget-object p0, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    const-string p1, "isDeviceOwner: Error retrieving DevicePolicyManager service"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 210
    :cond_1d
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 212
    :try_start_21
    invoke-virtual {p0}, Landroid/app/admin/DevicePolicyManager;->getDeviceOwnerUser()Landroid/os/UserHandle;

    move-result-object v3

    .line 213
    invoke-virtual {p0}, Landroid/app/admin/DevicePolicyManager;->getDeviceOwnerComponentOnAnyUser()Landroid/content/ComponentName;

    move-result-object p0
    :try_end_29
    .catchall {:try_start_21 .. :try_end_29} :catchall_4d

    .line 215
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-eqz v3, :cond_4c

    if-eqz p0, :cond_4c

    .line 219
    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_37

    goto :goto_4c

    .line 223
    :cond_37
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4c

    .line 224
    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4c

    const/4 v0, 0x1

    :cond_4c
    :goto_4c
    return v0

    :catchall_4d
    move-exception p0

    .line 215
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 216
    throw p0
.end method

.method private static isPrivileged(Landroid/content/Context;II)Z
    .registers 4

    .line 170
    const-string v0, "android.permission.BLUETOOTH_PRIVILEGED"

    invoke-virtual {p0, v0, p1, p2}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p1

    if-eqz p1, :cond_17

    .line 171
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 p1, 0x3e8

    invoke-virtual {p0, p2, p1}, Landroid/content/pm/PackageManager;->checkSignatures(II)I

    move-result p0

    if-nez p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 p0, 0x1

    :goto_18
    return p0
.end method

.method private static isProfileOwner(Landroid/content/Context;ILjava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    .line 179
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 178
    invoke-virtual {p0, v1, v0, v2}, Landroid/content/Context;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_d} :catch_3d

    if-nez p0, :cond_26

    .line 185
    sget-object p0, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unable to retrieve user context for "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 188
    :cond_26
    const-class p1, Landroid/app/admin/DevicePolicyManager;

    .line 189
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/admin/DevicePolicyManager;

    if-nez p0, :cond_38

    .line 191
    sget-object p0, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    const-string p1, "isProfileOwner: Error retrieving DevicePolicyManager service"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 194
    :cond_38
    invoke-virtual {p0, p2}, Landroid/app/admin/DevicePolicyManager;->isProfileOwnerApp(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 181
    :catch_3d
    sget-object p0, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    const-string p1, "Unknown package name"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private static isSystem(Landroid/content/Context;Ljava/lang/String;I)Z
    .registers 6

    .line 228
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 231
    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 233
    invoke-static {p2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p2

    .line 232
    invoke-virtual {p0, p1, v2, p2}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 234
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_13
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_13} :catch_21
    .catchall {:try_start_5 .. :try_end_13} :catchall_1c

    and-int/lit16 p0, p0, 0x81

    if-eqz p0, :cond_18

    const/4 v2, 0x1

    .line 238
    :cond_18
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2

    :catchall_1c
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 239
    throw p0

    .line 238
    :catch_21
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2
.end method


# virtual methods
.method callerCanToggle(Landroid/content/Context;Landroid/content/AttributionSource;Landroid/os/UserManager;Landroid/app/AppOpsManager;Landroid/permission/PermissionManager;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 9

    .line 118
    invoke-static {p3}, Lcom/android/server/bluetooth/BtPermissionUtils;->isBluetoothDisallowed(Landroid/os/UserManager;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 119
    const-string p0, "Bluetooth is not allowed"

    return-object p0

    .line 122
    :cond_9
    invoke-direct/range {p0 .. p7}, Lcom/android/server/bluetooth/BtPermissionUtils;->checkBluetoothPermissions(Landroid/content/Context;Landroid/content/AttributionSource;Landroid/os/UserManager;Landroid/app/AppOpsManager;Landroid/permission/PermissionManager;Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_12

    .line 130
    const-string p0, "Missing Bluetooth permission"

    return-object p0

    :cond_12
    if-eqz p7, :cond_1d

    .line 133
    invoke-static {p2, p1}, Lcom/android/server/bluetooth/BtPermissionUtils;->checkCompatChangeRestriction(Landroid/content/AttributionSource;Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_1d

    .line 134
    const-string p0, "Caller does not match restriction criteria"

    return-object p0

    .line 137
    :cond_1d
    const-string p0, ""

    return-object p0
.end method

.method checkIfCallerIsForegroundUser(Landroid/os/UserManager;)Z
    .registers 8

    .line 273
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 274
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 277
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 281
    :try_start_c
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v4

    invoke-static {v4}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v4

    .line 284
    invoke-virtual {p1, v1}, Landroid/os/UserManager;->getProfileParent(Landroid/os/UserHandle;)Landroid/os/UserHandle;

    move-result-object p1
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_72

    .line 286
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 288
    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    .line 293
    invoke-static {v1, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_40

    .line 294
    invoke-static {p1, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_40

    .line 295
    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isCallerNfc(I)Z

    move-result v2

    if-nez v2, :cond_40

    .line 296
    invoke-direct {p0, v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isCallerSystemUi(I)Z

    move-result p0

    if-nez p0, :cond_40

    .line 297
    invoke-static {v0}, Lcom/android/server/bluetooth/BtPermissionUtils;->isCallerShell(I)Z

    move-result p0

    if-eqz p0, :cond_3e

    goto :goto_40

    :cond_3e
    const/4 p0, 0x0

    goto :goto_41

    :cond_40
    :goto_40
    const/4 p0, 0x1

    :goto_41
    if-nez p0, :cond_71

    .line 300
    sget-object v2, Lcom/android/server/bluetooth/BtPermissionUtils;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "checkIfCallerIsForegroundUser: REJECTED: callingUser="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " parentUser="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " foregroundUser="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " callingAppId="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_71
    return p0

    :catchall_72
    move-exception p0

    .line 286
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 287
    throw p0
.end method
