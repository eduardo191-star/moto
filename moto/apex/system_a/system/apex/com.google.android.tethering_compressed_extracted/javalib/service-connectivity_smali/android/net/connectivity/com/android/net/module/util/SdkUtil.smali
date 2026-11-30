.class public abstract Landroid/net/connectivity/com/android/net/module/util/SdkUtil;
.super Ljava/lang/Object;
.source "SdkUtil.java"


# direct methods
.method public static isAtLeast25Q4()Z
    .registers 2

    .line 55
    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_b

    const/4 v0, 0x1

    return v0

    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method public static isAtLeast26Q2()Z
    .registers 4

    .line 71
    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    const/4 v2, 0x1

    if-ne v0, v1, :cond_15

    .line 72
    sget-object v1, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    const-string v3, "REL"

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    return v2

    :cond_15
    const v1, 0x3b9aca00

    if-lt v0, v1, :cond_1b

    return v2

    :cond_1b
    const/4 v0, 0x0

    return v0
.end method
