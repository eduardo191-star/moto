.class public final Lcom/android/libcore/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/libcore/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist appinfo()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 9
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist hpkePublicApi()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 16
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist hpkeVApis()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 23
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist madviseApi()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 30
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist nativeMetrics()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 37
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist networkSecurityPolicyEchApi()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 44
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist networkSecurityPolicyReasonCtEnabledApi()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 51
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist nicenessApis()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 58
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist openjdk21Stringconcat()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 65
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist openjdk21V1Apis()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 72
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist openjdk21V2Apis()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 79
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist openjdk25V1Apis()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 86
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist postCleanupApis()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 93
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist readOnlyDynamicCodeLoad()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 100
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist scheduleAtFixedRateNewBehavior()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 107
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist vApis()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 114
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist virtualThreadApiV1()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 121
    const/4 v0, 0x0

    return v0
.end method
