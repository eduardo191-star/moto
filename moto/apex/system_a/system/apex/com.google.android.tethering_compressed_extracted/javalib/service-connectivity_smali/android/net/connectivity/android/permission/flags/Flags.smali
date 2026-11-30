.class public abstract Landroid/net/connectivity/android/permission/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Landroid/net/connectivity/android/permission/flags/FeatureFlags;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 503
    new-instance v0, Landroid/net/connectivity/android/permission/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Landroid/net/connectivity/android/permission/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/permission/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/permission/flags/FeatureFlags;

    return-void
.end method

.method public static accessLocalNetworkPermissionEnabled()Z
    .registers 1

    .line 141
    sget-object v0, Landroid/net/connectivity/android/permission/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/permission/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/permission/flags/FeatureFlags;->accessLocalNetworkPermissionEnabled()Z

    move-result v0

    return v0
.end method
