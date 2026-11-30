.class public Landroid/net/connectivity/com/android/net/module/util/SdkUtil;
.super Ljava/lang/Object;
.source "SdkUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/SdkUtil$LateSdk;
    }
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist isAtLeast25Q4()Z
    .registers 2

    .line 55
    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method public static blacklist isAtLeast26Q2()Z
    .registers 4

    .line 71
    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    .line 72
    .local v0, "sdkIntFull":I
    const v1, 0x36ee81

    const/4 v2, 0x1

    if-ne v0, v1, :cond_15

    sget-object v1, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    const-string v3, "REL"

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 74
    return v2

    .line 76
    :cond_15
    const v1, 0x3b9aca00

    if-lt v0, v1, :cond_1b

    goto :goto_1c

    :cond_1b
    const/4 v2, 0x0

    :goto_1c
    return v2
.end method

.method public static blacklist isFullSdkVersionAtMost(I)Z
    .registers 4
    .param p0, "version"    # I

    .line 62
    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const/4 v1, 0x0

    if-ne p0, v0, :cond_12

    sget-object v0, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    const-string v2, "REL"

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 64
    return v1

    .line 66
    :cond_12
    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    if-gt v0, p0, :cond_19

    const/4 v1, 0x1

    :cond_19
    return v1
.end method
