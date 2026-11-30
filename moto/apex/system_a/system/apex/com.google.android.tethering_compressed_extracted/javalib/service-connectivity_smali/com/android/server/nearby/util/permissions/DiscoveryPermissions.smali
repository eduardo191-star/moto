.class public abstract Lcom/android/server/nearby/util/permissions/DiscoveryPermissions;
.super Ljava/lang/Object;
.source "DiscoveryPermissions.java"


# static fields
.field public static final OPSTR_BLUETOOTH_SCAN:Ljava/lang/String; = "android:bluetooth_scan"


# direct methods
.method private static asAppOp(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    .line 117
    const-string p0, "android:bluetooth_scan"

    return-object p0

    .line 119
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public static checkCallerDiscoveryPermission(Landroid/content/Context;Lcom/android/server/nearby/util/identity/CallerIdentity;)Z
    .registers 3

    .line 74
    invoke-virtual {p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;->getUid()I

    move-result v0

    .line 75
    invoke-virtual {p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;->getPid()I

    move-result p1

    .line 78
    invoke-static {p0, v0, p1}, Lcom/android/server/nearby/util/permissions/DiscoveryPermissions;->getPermissionLevel(Landroid/content/Context;II)I

    move-result p0

    const/4 p1, 0x1

    .line 77
    invoke-static {p0, p1}, Lcom/android/server/nearby/util/permissions/DiscoveryPermissions;->checkDiscoveryPermission(II)Z

    move-result p0

    return p0
.end method

.method private static checkDiscoveryPermission(II)Z
    .registers 2

    .line 0
    if-lt p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public static enforceDiscoveryPermission(Landroid/content/Context;Lcom/android/server/nearby/util/identity/CallerIdentity;)V
    .registers 4

    .line 63
    invoke-static {p0, p1}, Lcom/android/server/nearby/util/permissions/DiscoveryPermissions;->checkCallerDiscoveryPermission(Landroid/content/Context;Lcom/android/server/nearby/util/identity/CallerIdentity;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 64
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    invoke-virtual {p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;->getUid()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "uid "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not have android.permission.BLUETOOTH_SCAN."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getPermissionLevel(Landroid/content/Context;II)I
    .registers 4

    .line 99
    const-string v0, "android.permission.BLUETOOTH_SCAN"

    .line 100
    invoke-virtual {p0, v0, p2, p1}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private static noteAppOpAllowed(Landroid/app/AppOpsManager;Lcom/android/server/nearby/util/identity/CallerIdentity;Ljava/lang/String;)Z
    .registers 10

    const/4 v0, 0x1

    .line 91
    invoke-static {v0}, Lcom/android/server/nearby/util/permissions/DiscoveryPermissions;->asAppOp(I)Ljava/lang/String;

    move-result-object v2

    .line 92
    invoke-virtual {p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;->getUid()I

    move-result v3

    invoke-virtual {p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;->getAttributionTag()Ljava/lang/String;

    move-result-object v5

    move-object v1, p0

    move-object v6, p2

    .line 91
    invoke-virtual/range {v1 .. v6}, Landroid/app/AppOpsManager;->noteOp(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_1a

    return v0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public static noteDiscoveryResultDelivery(Landroid/app/AppOpsManager;Lcom/android/server/nearby/util/identity/CallerIdentity;)Z
    .registers 3

    const/4 v0, 0x0

    .line 86
    invoke-static {p0, p1, v0}, Lcom/android/server/nearby/util/permissions/DiscoveryPermissions;->noteAppOpAllowed(Landroid/app/AppOpsManager;Lcom/android/server/nearby/util/identity/CallerIdentity;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
