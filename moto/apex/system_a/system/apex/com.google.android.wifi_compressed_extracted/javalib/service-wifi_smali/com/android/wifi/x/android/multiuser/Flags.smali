.class public abstract Lcom/android/wifi/x/android/multiuser/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/wifi/x/android/multiuser/FeatureFlags;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 77
    new-instance v0, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/wifi/x/android/multiuser/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/multiuser/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/android/multiuser/FeatureFlags;

    return-void
.end method

.method public static userRestrictionConfigWifiSharedPrivate()Z
    .registers 1

    .line 74
    sget-object v0, Lcom/android/wifi/x/android/multiuser/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/android/multiuser/FeatureFlags;

    invoke-interface {v0}, Lcom/android/wifi/x/android/multiuser/FeatureFlags;->userRestrictionConfigWifiSharedPrivate()Z

    move-result v0

    return v0
.end method
