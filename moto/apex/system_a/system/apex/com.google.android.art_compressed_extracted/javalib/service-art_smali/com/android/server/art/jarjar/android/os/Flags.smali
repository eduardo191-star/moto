.class public abstract Lcom/android/server/art/jarjar/android/os/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/server/art/jarjar/android/os/FeatureFlags;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 292
    new-instance v0, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/server/art/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/server/art/jarjar/android/os/FeatureFlags;

    return-void
.end method

.method public static updateEngineApi()Z
    .registers 2

    .line 286
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 289
    :cond_8
    sget-object v0, Lcom/android/server/art/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/server/art/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/server/art/jarjar/android/os/FeatureFlags;->updateEngineApi()Z

    move-result v0

    return v0
.end method
