.class public abstract Lcom/android/wifi/x/android/security/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/wifi/x/android/security/FeatureFlags;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 191
    new-instance v0, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/security/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/android/security/FeatureFlags;

    return-void
.end method

.method public static aapmApi()Z
    .registers 2

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 58
    :cond_8
    sget-object v0, Lcom/android/wifi/x/android/security/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/wifi/x/android/security/FeatureFlags;->aapmApi()Z

    move-result v0

    return v0
.end method

.method public static aapmFeatureDisableInsecureWifiAutojoin()Z
    .registers 1

    .line 66
    sget-object v0, Lcom/android/wifi/x/android/security/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/android/security/FeatureFlags;

    invoke-interface {v0}, Lcom/android/wifi/x/android/security/FeatureFlags;->aapmFeatureDisableInsecureWifiAutojoin()Z

    move-result v0

    return v0
.end method
