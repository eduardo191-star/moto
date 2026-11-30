.class public final synthetic Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m()I
    .registers 2

    .line 0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-ge v0, v1, :cond_d

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const v1, 0x186a0

    mul-int/2addr v0, v1

    return v0

    :cond_d
    sget v0, Landroid/os/Build$VERSION;->SDK_INT_FULL:I

    return v0
.end method
