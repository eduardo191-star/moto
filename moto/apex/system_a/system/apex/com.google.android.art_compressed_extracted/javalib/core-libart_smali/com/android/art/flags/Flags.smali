.class public final Lcom/android/art/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Lcom/android/art/flags/FeatureFlags; = null

.field public static final blacklist FLAG_ALWAYS_ENABLE_PROFILE_CODE:Ljava/lang/String; = "com.android.art.flags.always_enable_profile_code"

.field public static final blacklist FLAG_ART_MANAGED_INSTALL_FILES_VALIDATION_API:Ljava/lang/String; = "com.android.art.flags.art_managed_install_files_validation_api"

.field public static final blacklist FLAG_ART_SERVICE_V3:Ljava/lang/String; = "com.android.art.flags.art_service_v3"

.field public static final blacklist FLAG_DEXOPT_SECONDARY_ISA_ONLY_WHEN_NEEDED:Ljava/lang/String; = "com.android.art.flags.dexopt_secondary_isa_only_when_needed"

.field public static final blacklist FLAG_ENFORCE_PERMITTED_SUBCLASSES_CHECKS:Ljava/lang/String; = "com.android.art.flags.enforce_permitted_subclasses_checks"

.field public static final blacklist FLAG_EXECUTABLE_METHOD_FILE_OFFSETS:Ljava/lang/String; = "com.android.art.flags.executable_method_file_offsets"

.field public static final blacklist FLAG_EXECUTABLE_METHOD_FILE_OFFSETS_DEPRECATION:Ljava/lang/String; = "com.android.art.flags.executable_method_file_offsets_deprecation"

.field public static final blacklist FLAG_EXECUTABLE_METHOD_FILE_OFFSETS_V2:Ljava/lang/String; = "com.android.art.flags.executable_method_file_offsets_v2"

.field public static final blacklist FLAG_FAST_BASELINE_COMPILER:Ljava/lang/String; = "com.android.art.flags.fast_baseline_compiler"

.field public static final blacklist FLAG_HIDDENAPI_JNI_API_CALLERS:Ljava/lang/String; = "com.android.art.flags.hiddenapi_jni_api_callers"

.field public static final blacklist FLAG_HIDDENAPI_PLATFORM_ENFORCEMENT:Ljava/lang/String; = "com.android.art.flags.hiddenapi_platform_enforcement"

.field public static final blacklist FLAG_IGNORE_BOOT_IMAGE_EXTENSION_CLASS_RESOLUTION:Ljava/lang/String; = "com.android.art.flags.ignore_boot_image_extension_class_resolution"

.field public static final blacklist FLAG_PACKAGE_LAST_USED_API:Ljava/lang/String; = "com.android.art.flags.package_last_used_api"

.field public static final blacklist FLAG_REG_ALLOC_NO_OUTPUT_OVERLAP:Ljava/lang/String; = "com.android.art.flags.reg_alloc_no_output_overlap"

.field public static final blacklist FLAG_REG_ALLOC_SPILL_SLOT_REUSE:Ljava/lang/String; = "com.android.art.flags.reg_alloc_spill_slot_reuse"

.field public static final blacklist FLAG_TEST:Ljava/lang/String; = "com.android.art.flags.test"

.field public static final blacklist FLAG_UPDATABLE_FILTER_AND_REASON:Ljava/lang/String; = "com.android.art.flags.updatable_filter_and_reason"

.field public static final blacklist FLAG_USE_GENERATIONAL_CMC:Ljava/lang/String; = "com.android.art.flags.use_generational_cmc"

.field public static final blacklist FLAG_VIRTUAL_THREAD_IMPL_V1:Ljava/lang/String; = "com.android.art.flags.virtual_thread_impl_v1"

.field public static final blacklist FLAG_WEAK_CONST_STRING:Ljava/lang/String; = "com.android.art.flags.weak_const_string"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 167
    new-instance v0, Lcom/android/art/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/art/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/art/flags/Flags;->FEATURE_FLAGS:Lcom/android/art/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist alwaysEnableProfileCode()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 50
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist artManagedInstallFilesValidationApi()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 56
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist artServiceV3()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 62
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist dexoptSecondaryIsaOnlyWhenNeeded()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 68
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist enforcePermittedSubclassesChecks()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 74
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist executableMethodFileOffsets()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 80
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist executableMethodFileOffsetsDeprecation()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 86
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist executableMethodFileOffsetsV2()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 92
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist fastBaselineCompiler()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 98
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist hiddenapiJniApiCallers()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 104
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist hiddenapiPlatformEnforcement()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 110
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist ignoreBootImageExtensionClassResolution()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 116
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist packageLastUsedApi()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 122
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist regAllocNoOutputOverlap()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 128
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist regAllocSpillSlotReuse()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 134
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist test()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 140
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist updatableFilterAndReason()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 146
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist useGenerationalCmc()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 152
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist virtualThreadImplV1()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 158
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist weakConstString()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AssumeFalseForR8;
    .end annotation

    .line 164
    const/4 v0, 0x0

    return v0
.end method
