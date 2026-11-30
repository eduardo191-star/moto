.class public Lcom/android/art/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Lcom/android/art/flags/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/art/flags/FeatureFlags;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mReadOnlyFlagsSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/function/BiPredicate;)V
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/art/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 15
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Lcom/android/art/flags/FeatureFlags;>;>;"
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 200
    new-instance v1, Ljava/util/HashSet;

    const-string v21, "com.android.art.flags.weak_const_string"

    const-string v22, ""

    const-string v2, "com.android.art.flags.always_enable_profile_code"

    const-string v3, "com.android.art.flags.art_managed_install_files_validation_api"

    const-string v4, "com.android.art.flags.art_service_v3"

    const-string v5, "com.android.art.flags.dexopt_secondary_isa_only_when_needed"

    const-string v6, "com.android.art.flags.enforce_permitted_subclasses_checks"

    const-string v7, "com.android.art.flags.executable_method_file_offsets"

    const-string v8, "com.android.art.flags.executable_method_file_offsets_deprecation"

    const-string v9, "com.android.art.flags.executable_method_file_offsets_v2"

    const-string v10, "com.android.art.flags.fast_baseline_compiler"

    const-string v11, "com.android.art.flags.hiddenapi_jni_api_callers"

    const-string v12, "com.android.art.flags.hiddenapi_platform_enforcement"

    const-string v13, "com.android.art.flags.ignore_boot_image_extension_class_resolution"

    const-string v14, "com.android.art.flags.package_last_used_api"

    const-string v15, "com.android.art.flags.reg_alloc_no_output_overlap"

    const-string v16, "com.android.art.flags.reg_alloc_spill_slot_reuse"

    const-string v17, "com.android.art.flags.test"

    const-string v18, "com.android.art.flags.updatable_filter_and_reason"

    const-string v19, "com.android.art.flags.use_generational_cmc"

    const-string v20, "com.android.art.flags.virtual_thread_impl_v1"

    filled-new-array/range {v2 .. v22}, [Ljava/lang/String;

    move-result-object v2

    .line 201
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lcom/android/art/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 16
    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/android/art/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 17
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 2
    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 168
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public blacklist alwaysEnableProfileCode()Z
    .registers 3

    .line 21
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "com.android.art.flags.always_enable_profile_code"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist artManagedInstallFilesValidationApi()Z
    .registers 3

    .line 28
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;-><init>()V

    const-string v1, "com.android.art.flags.art_managed_install_files_validation_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist artServiceV3()Z
    .registers 3

    .line 35
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "com.android.art.flags.art_service_v3"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist dexoptSecondaryIsaOnlyWhenNeeded()Z
    .registers 3

    .line 42
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "com.android.art.flags.dexopt_secondary_isa_only_when_needed"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enforcePermittedSubclassesChecks()Z
    .registers 3

    .line 49
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "com.android.art.flags.enforce_permitted_subclasses_checks"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist executableMethodFileOffsets()Z
    .registers 3

    .line 56
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;-><init>()V

    const-string v1, "com.android.art.flags.executable_method_file_offsets"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist executableMethodFileOffsetsDeprecation()Z
    .registers 3

    .line 63
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "com.android.art.flags.executable_method_file_offsets_deprecation"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist executableMethodFileOffsetsV2()Z
    .registers 3

    .line 70
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;-><init>()V

    const-string v1, "com.android.art.flags.executable_method_file_offsets_v2"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fastBaselineCompiler()Z
    .registers 3

    .line 77
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;-><init>()V

    const-string v1, "com.android.art.flags.fast_baseline_compiler"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 176
    const-string v19, "com.android.art.flags.virtual_thread_impl_v1"

    const-string v20, "com.android.art.flags.weak_const_string"

    const-string v1, "com.android.art.flags.always_enable_profile_code"

    const-string v2, "com.android.art.flags.art_managed_install_files_validation_api"

    const-string v3, "com.android.art.flags.art_service_v3"

    const-string v4, "com.android.art.flags.dexopt_secondary_isa_only_when_needed"

    const-string v5, "com.android.art.flags.enforce_permitted_subclasses_checks"

    const-string v6, "com.android.art.flags.executable_method_file_offsets"

    const-string v7, "com.android.art.flags.executable_method_file_offsets_deprecation"

    const-string v8, "com.android.art.flags.executable_method_file_offsets_v2"

    const-string v9, "com.android.art.flags.fast_baseline_compiler"

    const-string v10, "com.android.art.flags.hiddenapi_jni_api_callers"

    const-string v11, "com.android.art.flags.hiddenapi_platform_enforcement"

    const-string v12, "com.android.art.flags.ignore_boot_image_extension_class_resolution"

    const-string v13, "com.android.art.flags.package_last_used_api"

    const-string v14, "com.android.art.flags.reg_alloc_no_output_overlap"

    const-string v15, "com.android.art.flags.reg_alloc_spill_slot_reuse"

    const-string v16, "com.android.art.flags.test"

    const-string v17, "com.android.art.flags.updatable_filter_and_reason"

    const-string v18, "com.android.art.flags.use_generational_cmc"

    filled-new-array/range {v1 .. v20}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z
    .registers 4
    .param p1, "flagName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/art/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 172
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/art/flags/FeatureFlags;>;"
    iget-object v0, p0, Lcom/android/art/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist hiddenapiJniApiCallers()Z
    .registers 3

    .line 84
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "com.android.art.flags.hiddenapi_jni_api_callers"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist hiddenapiPlatformEnforcement()Z
    .registers 3

    .line 91
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;-><init>()V

    const-string v1, "com.android.art.flags.hiddenapi_platform_enforcement"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist ignoreBootImageExtensionClassResolution()Z
    .registers 3

    .line 98
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "com.android.art.flags.ignore_boot_image_extension_class_resolution"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 159
    iget-object v0, p0, Lcom/android/art/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 160
    nop

    .line 161
    const/4 v0, 0x1

    return v0

    .line 163
    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist packageLastUsedApi()Z
    .registers 3

    .line 105
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;-><init>()V

    const-string v1, "com.android.art.flags.package_last_used_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist regAllocNoOutputOverlap()Z
    .registers 3

    .line 112
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "com.android.art.flags.reg_alloc_no_output_overlap"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist regAllocSpillSlotReuse()Z
    .registers 3

    .line 119
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;-><init>()V

    const-string v1, "com.android.art.flags.reg_alloc_spill_slot_reuse"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist test()Z
    .registers 3

    .line 126
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "com.android.art.flags.test"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist updatableFilterAndReason()Z
    .registers 3

    .line 133
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "com.android.art.flags.updatable_filter_and_reason"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist useGenerationalCmc()Z
    .registers 3

    .line 140
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "com.android.art.flags.use_generational_cmc"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist virtualThreadImplV1()Z
    .registers 3

    .line 147
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "com.android.art.flags.virtual_thread_impl_v1"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist weakConstString()Z
    .registers 3

    .line 154
    new-instance v0, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/art/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "com.android.art.flags.weak_const_string"

    invoke-virtual {p0, v1, v0}, Lcom/android/art/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
