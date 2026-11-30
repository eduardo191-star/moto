.class public final Lcom/android/ipsec/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Lcom/android/ipsec/flags/FeatureFlags; = null

.field public static final blacklist FLAG_DPD_DISABLE_API:Ljava/lang/String; = "com.android.ipsec.flags.dpd_disable_api"

.field public static final blacklist FLAG_DUMPSYS_API:Ljava/lang/String; = "com.android.ipsec.flags.dumpsys_api"

.field public static final blacklist FLAG_ENABLED_IKE_OPTIONS_API:Ljava/lang/String; = "com.android.ipsec.flags.enabled_ike_options_api"

.field public static final blacklist FLAG_LIVENESS_CHECK_API:Ljava/lang/String; = "com.android.ipsec.flags.liveness_check_api"

.field public static final blacklist FLAG_USE_CACHED_ADDRESSES:Ljava/lang/String; = "com.android.ipsec.flags.use_cached_addresses"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 47
    new-instance v0, Lcom/android/ipsec/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/ipsec/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/ipsec/flags/Flags;->FEATURE_FLAGS:Lcom/android/ipsec/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist dpdDisableApi()Z
    .registers 1

    .line 20
    sget-object v0, Lcom/android/ipsec/flags/Flags;->FEATURE_FLAGS:Lcom/android/ipsec/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/ipsec/flags/FeatureFlags;->dpdDisableApi()Z

    move-result v0

    return v0
.end method

.method public static blacklist dumpsysApi()Z
    .registers 1

    .line 26
    sget-object v0, Lcom/android/ipsec/flags/Flags;->FEATURE_FLAGS:Lcom/android/ipsec/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/ipsec/flags/FeatureFlags;->dumpsysApi()Z

    move-result v0

    return v0
.end method

.method public static blacklist enabledIkeOptionsApi()Z
    .registers 1

    .line 32
    sget-object v0, Lcom/android/ipsec/flags/Flags;->FEATURE_FLAGS:Lcom/android/ipsec/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/ipsec/flags/FeatureFlags;->enabledIkeOptionsApi()Z

    move-result v0

    return v0
.end method

.method public static blacklist livenessCheckApi()Z
    .registers 1

    .line 38
    sget-object v0, Lcom/android/ipsec/flags/Flags;->FEATURE_FLAGS:Lcom/android/ipsec/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/ipsec/flags/FeatureFlags;->livenessCheckApi()Z

    move-result v0

    return v0
.end method

.method public static blacklist useCachedAddresses()Z
    .registers 1

    .line 44
    sget-object v0, Lcom/android/ipsec/flags/Flags;->FEATURE_FLAGS:Lcom/android/ipsec/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/ipsec/flags/FeatureFlags;->useCachedAddresses()Z

    move-result v0

    return v0
.end method
