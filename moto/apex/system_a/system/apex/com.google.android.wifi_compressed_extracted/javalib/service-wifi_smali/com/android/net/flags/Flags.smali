.class public abstract Lcom/android/net/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/net/flags/FeatureFlags;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 197
    new-instance v0, Lcom/android/net/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/net/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/net/flags/Flags;->FEATURE_FLAGS:Lcom/android/net/flags/FeatureFlags;

    return-void
.end method

.method public static tetheringWithSoftApConfig()Z
    .registers 2

    .line 191
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 194
    :cond_8
    sget-object v0, Lcom/android/net/flags/Flags;->FEATURE_FLAGS:Lcom/android/net/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/net/flags/FeatureFlags;->tetheringWithSoftApConfig()Z

    move-result v0

    return v0
.end method
