.class public final Lcom/android/libcore/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Lcom/android/libcore/FeatureFlags; = null

.field public static final blacklist FLAG_APPINFO:Ljava/lang/String; = "com.android.libcore.appinfo"

.field public static final blacklist FLAG_HPKE_PUBLIC_API:Ljava/lang/String; = "com.android.libcore.hpke_public_api"

.field public static final blacklist FLAG_HPKE_V_APIS:Ljava/lang/String; = "com.android.libcore.hpke_v_apis"

.field public static final blacklist FLAG_MADVISE_API:Ljava/lang/String; = "com.android.libcore.madvise_api"

.field public static final blacklist FLAG_NATIVE_METRICS:Ljava/lang/String; = "com.android.libcore.native_metrics"

.field public static final blacklist FLAG_NETWORK_SECURITY_POLICY_ECH_API:Ljava/lang/String; = "com.android.libcore.network_security_policy_ech_api"

.field public static final blacklist FLAG_NETWORK_SECURITY_POLICY_REASON_CT_ENABLED_API:Ljava/lang/String; = "com.android.libcore.network_security_policy_reason_ct_enabled_api"

.field public static final blacklist FLAG_NICENESS_APIS:Ljava/lang/String; = "com.android.libcore.niceness_apis"

.field public static final blacklist FLAG_OPENJDK21_STRINGCONCAT:Ljava/lang/String; = "com.android.libcore.openjdk21_stringconcat"

.field public static final blacklist FLAG_OPENJDK_21_V1_APIS:Ljava/lang/String; = "com.android.libcore.openjdk_21_v1_apis"

.field public static final blacklist FLAG_OPENJDK_21_V2_APIS:Ljava/lang/String; = "com.android.libcore.openjdk_21_v2_apis"

.field public static final blacklist FLAG_OPENJDK_25_V1_APIS:Ljava/lang/String; = "com.android.libcore.openjdk_25_v1_apis"

.field public static final blacklist FLAG_POST_CLEANUP_APIS:Ljava/lang/String; = "com.android.libcore.post_cleanup_apis"

.field public static final blacklist FLAG_READ_ONLY_DYNAMIC_CODE_LOAD:Ljava/lang/String; = "com.android.libcore.read_only_dynamic_code_load"

.field public static final blacklist FLAG_SCHEDULE_AT_FIXED_RATE_NEW_BEHAVIOR:Ljava/lang/String; = "com.android.libcore.schedule_at_fixed_rate_new_behavior"

.field public static final blacklist FLAG_VIRTUAL_THREAD_API_V1:Ljava/lang/String; = "com.android.libcore.virtual_thread_api_v1"

.field public static final blacklist FLAG_V_APIS:Ljava/lang/String; = "com.android.libcore.v_apis"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 143
    new-instance v0, Lcom/android/libcore/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/libcore/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/libcore/Flags;->FEATURE_FLAGS:Lcom/android/libcore/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist appinfo()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 44
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist hpkePublicApi()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 50
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist hpkeVApis()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 56
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist madviseApi()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 62
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist nativeMetrics()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 68
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist networkSecurityPolicyEchApi()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 74
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist networkSecurityPolicyReasonCtEnabledApi()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 80
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist nicenessApis()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 86
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist openjdk21Stringconcat()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 92
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist openjdk21V1Apis()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 98
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist openjdk21V2Apis()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 104
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist openjdk25V1Apis()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 110
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist postCleanupApis()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 116
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist readOnlyDynamicCodeLoad()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 122
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist scheduleAtFixedRateNewBehavior()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 128
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist vApis()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 134
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist virtualThreadApiV1()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 140
    const/4 v0, 0x0

    return v0
.end method
