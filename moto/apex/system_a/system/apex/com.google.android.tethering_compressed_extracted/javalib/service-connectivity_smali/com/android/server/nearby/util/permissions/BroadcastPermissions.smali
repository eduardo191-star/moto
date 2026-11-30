.class public abstract Lcom/android/server/nearby/util/permissions/BroadcastPermissions;
.super Ljava/lang/Object;
.source "BroadcastPermissions.java"


# direct methods
.method private static checkBroadcastPermission(II)Z
    .registers 2

    .line 0
    if-lt p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public static checkCallerBroadcastPermission(Landroid/content/Context;Lcom/android/server/nearby/util/identity/CallerIdentity;)Z
    .registers 3

    .line 70
    invoke-virtual {p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;->getUid()I

    move-result v0

    .line 71
    invoke-virtual {p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;->getPid()I

    move-result p1

    .line 74
    invoke-static {p0, v0, p1}, Lcom/android/server/nearby/util/permissions/BroadcastPermissions;->getPermissionLevel(Landroid/content/Context;II)I

    move-result p0

    const/4 p1, 0x1

    .line 73
    invoke-static {p0, p1}, Lcom/android/server/nearby/util/permissions/BroadcastPermissions;->checkBroadcastPermission(II)Z

    move-result p0

    if-nez p0, :cond_15

    const/4 p0, 0x0

    return p0

    :cond_15
    return p1
.end method

.method public static enforceBroadcastPermission(Landroid/content/Context;Lcom/android/server/nearby/util/identity/CallerIdentity;)V
    .registers 4

    .line 57
    invoke-static {p0, p1}, Lcom/android/server/nearby/util/permissions/BroadcastPermissions;->checkCallerBroadcastPermission(Landroid/content/Context;Lcom/android/server/nearby/util/identity/CallerIdentity;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 58
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    invoke-virtual {p1}, Lcom/android/server/nearby/util/identity/CallerIdentity;->getUid()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "uid "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not have android.permission.BLUETOOTH_ADVERTISE."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getPermissionLevel(Landroid/content/Context;II)I
    .registers 4

    .line 86
    const-string v0, "android.permission.BLUETOOTH_ADVERTISE"

    .line 87
    invoke-virtual {p0, v0, p2, p1}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method
