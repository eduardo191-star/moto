.class public abstract Landroid/net/connectivity/android/net/platform/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 65
    new-instance v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    return-void
.end method

.method public static avoidBadWifiFromCarrierConfig()Z
    .registers 2

    .line 29
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 32
    :cond_11
    sget-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;->avoidBadWifiFromCarrierConfig()Z

    move-result v0

    return v0
.end method

.method public static connectivityServiceDestroySocket()Z
    .registers 1

    .line 40
    sget-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;->connectivityServiceDestroySocket()Z

    move-result v0

    return v0
.end method

.method public static connectivityServiceModifyQdiscClsact()Z
    .registers 1

    .line 44
    sget-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;->connectivityServiceModifyQdiscClsact()Z

    move-result v0

    return v0
.end method
