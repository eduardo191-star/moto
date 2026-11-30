.class public final Lcom/android/art/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/art/flags/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist alwaysEnableProfileCode()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 9
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist artManagedInstallFilesValidationApi()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 16
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist artServiceV3()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 23
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist dexoptSecondaryIsaOnlyWhenNeeded()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 30
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist enforcePermittedSubclassesChecks()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 37
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist executableMethodFileOffsets()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 44
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist executableMethodFileOffsetsDeprecation()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 51
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist executableMethodFileOffsetsV2()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 58
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist fastBaselineCompiler()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 65
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist hiddenapiJniApiCallers()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 72
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist hiddenapiPlatformEnforcement()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 79
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist ignoreBootImageExtensionClassResolution()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 86
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist packageLastUsedApi()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 93
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist regAllocNoOutputOverlap()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 100
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist regAllocSpillSlotReuse()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 107
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist test()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 114
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist updatableFilterAndReason()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 121
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist useGenerationalCmc()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 128
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist virtualThreadImplV1()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 135
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist weakConstString()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 142
    const/4 v0, 0x0

    return v0
.end method
