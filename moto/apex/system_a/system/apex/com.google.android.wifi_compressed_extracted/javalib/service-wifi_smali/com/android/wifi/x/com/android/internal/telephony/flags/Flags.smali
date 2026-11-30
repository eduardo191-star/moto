.class public abstract Lcom/android/wifi/x/com/android/internal/telephony/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlags;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 551
    new-instance v0, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/wifi/x/com/android/internal/telephony/flags/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlags;

    return-void
.end method

.method public static passCopiedCallStateList()Z
    .registers 2

    .line 352
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 355
    :cond_8
    sget-object v0, Lcom/android/wifi/x/com/android/internal/telephony/flags/Flags;->FEATURE_FLAGS:Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlags;->passCopiedCallStateList()Z

    move-result v0

    return v0
.end method
