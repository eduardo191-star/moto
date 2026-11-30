.class public abstract Lcom/android/x/ranging/com/android/bluetooth/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlags;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 434
    new-instance v0, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/x/ranging/com/android/bluetooth/flags/Flags;->FEATURE_FLAGS:Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlags;

    return-void
.end method

.method public static includePowerAndRssiInDistanceMeasurementResult()Z
    .registers 1

    .line 242
    sget-object v0, Lcom/android/x/ranging/com/android/bluetooth/flags/Flags;->FEATURE_FLAGS:Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlags;->includePowerAndRssiInDistanceMeasurementResult()Z

    move-result v0

    return v0
.end method
