.class public abstract Lcom/android/server/thread/FeatureFlags;
.super Ljava/lang/Object;
.source "FeatureFlags.java"


# direct methods
.method private static isFeatureEnabled(Ljava/lang/String;Z)Z
    .registers 3

    .line 30
    const-string v0, "thread_network"

    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigPropertyBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isTrelEnabled()Z
    .registers 2

    .line 35
    const-string v0, "TrelFeature__enabled"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/thread/FeatureFlags;->isFeatureEnabled(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method
