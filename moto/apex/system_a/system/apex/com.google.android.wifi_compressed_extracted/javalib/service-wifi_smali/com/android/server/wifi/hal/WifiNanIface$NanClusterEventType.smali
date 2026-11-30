.class public abstract Lcom/android/server/wifi/hal/WifiNanIface$NanClusterEventType;
.super Ljava/lang/Object;
.source "WifiNanIface.java"


# direct methods
.method public static fromAidl(I)I
    .registers 3

    if-eqz p0, :cond_1e

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1d

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown NanClusterEventType received from HIDL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiNanIface"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_1d
    return v0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method public static fromHidl(I)I
    .registers 3

    if-eqz p0, :cond_1e

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1d

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown NanClusterEventType received from HIDL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiNanIface"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_1d
    return v0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method
