.class public Lcom/android/adservices/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Lcom/android/adservices/flags/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/adservices/flags/FeatureFlags;",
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
    .registers 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/adservices/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 15
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Lcom/android/adservices/flags/FeatureFlags;>;>;"
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 240
    new-instance v1, Ljava/util/HashSet;

    const-string v26, "com.android.adservices.flags.ui_enable_set_ads_personalization_status"

    const-string v27, ""

    const-string v2, "com.android.adservices.flags.ad_id_cache_enabled"

    const-string v3, "com.android.adservices.flags.adext_data_service_apis_enabled"

    const-string v4, "com.android.adservices.flags.adid_enable_synchronous_ad_id_api"

    const-string v5, "com.android.adservices.flags.adservices_enable_consent_data_migration_api"

    const-string v6, "com.android.adservices.flags.adservices_enable_per_module_overrides_api"

    const-string v7, "com.android.adservices.flags.adservices_enablement_check_enabled"

    const-string v8, "com.android.adservices.flags.adservices_outcomereceiver_r_api_deprecated"

    const-string v9, "com.android.adservices.flags.adservices_outcomereceiver_r_api_enabled"

    const-string v10, "com.android.adservices.flags.enable_adservices_api_enabled"

    const-string v11, "com.android.adservices.flags.fledge_ad_selection_filtering_enabled"

    const-string v12, "com.android.adservices.flags.fledge_auction_server_get_ad_selection_data_id_enabled"

    const-string v13, "com.android.adservices.flags.fledge_custom_audience_auction_server_request_flags_enabled"

    const-string v14, "com.android.adservices.flags.fledge_enable_custom_audience_component_ads"

    const-string v15, "com.android.adservices.flags.fledge_enable_report_event_for_component_seller"

    const-string v16, "com.android.adservices.flags.fledge_enable_schedule_custom_audience_default_partial_custom_audiences_constructor"

    const-string v17, "com.android.adservices.flags.fledge_enable_winning_seller_id_in_ad_selection_outcome"

    const-string v18, "com.android.adservices.flags.fledge_get_ad_selection_data_seller_configuration_enabled"

    const-string v19, "com.android.adservices.flags.fledge_schedule_custom_audience_update_enabled"

    const-string v20, "com.android.adservices.flags.fledge_server_auction_multi_cloud_enabled"

    const-string v21, "com.android.adservices.flags.get_adservices_common_states_api_enabled"

    const-string v22, "com.android.adservices.flags.protected_signals_enabled"

    const-string v23, "com.android.adservices.flags.sdksandbox_invalidate_effective_target_sdk_version_cache"

    const-string v24, "com.android.adservices.flags.sdksandbox_use_effective_target_sdk_version_for_restrictions"

    const-string v25, "com.android.adservices.flags.topics_encryption_enabled"

    filled-new-array/range {v2 .. v27}, [Ljava/lang/String;

    move-result-object v2

    .line 241
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lcom/android/adservices/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 16
    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/android/adservices/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 17
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 2

    .line 203
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public blacklist adIdCacheEnabled()Z
    .registers 3

    .line 21
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;-><init>()V

    const-string v1, "com.android.adservices.flags.ad_id_cache_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist adextDataServiceApisEnabled()Z
    .registers 3

    .line 28
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "com.android.adservices.flags.adext_data_service_apis_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist adidEnableSynchronousAdIdApi()Z
    .registers 3

    .line 35
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;-><init>()V

    const-string v1, "com.android.adservices.flags.adid_enable_synchronous_ad_id_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist adservicesEnableConsentDataMigrationApi()Z
    .registers 3

    .line 42
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;-><init>()V

    const-string v1, "com.android.adservices.flags.adservices_enable_consent_data_migration_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist adservicesEnablePerModuleOverridesApi()Z
    .registers 3

    .line 49
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;-><init>()V

    const-string v1, "com.android.adservices.flags.adservices_enable_per_module_overrides_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist adservicesEnablementCheckEnabled()Z
    .registers 3

    .line 56
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;-><init>()V

    const-string v1, "com.android.adservices.flags.adservices_enablement_check_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist adservicesOutcomereceiverRApiDeprecated()Z
    .registers 3

    .line 63
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "com.android.adservices.flags.adservices_outcomereceiver_r_api_deprecated"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist adservicesOutcomereceiverRApiEnabled()Z
    .registers 3

    .line 70
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "com.android.adservices.flags.adservices_outcomereceiver_r_api_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableAdservicesApiEnabled()Z
    .registers 3

    .line 77
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;-><init>()V

    const-string v1, "com.android.adservices.flags.enable_adservices_api_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fledgeAdSelectionFilteringEnabled()Z
    .registers 3

    .line 84
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;-><init>()V

    const-string v1, "com.android.adservices.flags.fledge_ad_selection_filtering_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fledgeAuctionServerGetAdSelectionDataIdEnabled()Z
    .registers 3

    .line 91
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "com.android.adservices.flags.fledge_auction_server_get_ad_selection_data_id_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fledgeCustomAudienceAuctionServerRequestFlagsEnabled()Z
    .registers 3

    .line 98
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "com.android.adservices.flags.fledge_custom_audience_auction_server_request_flags_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fledgeEnableCustomAudienceComponentAds()Z
    .registers 3

    .line 105
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;-><init>()V

    const-string v1, "com.android.adservices.flags.fledge_enable_custom_audience_component_ads"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fledgeEnableReportEventForComponentSeller()Z
    .registers 3

    .line 112
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "com.android.adservices.flags.fledge_enable_report_event_for_component_seller"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fledgeEnableScheduleCustomAudienceDefaultPartialCustomAudiencesConstructor()Z
    .registers 3

    .line 119
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "com.android.adservices.flags.fledge_enable_schedule_custom_audience_default_partial_custom_audiences_constructor"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fledgeEnableWinningSellerIdInAdSelectionOutcome()Z
    .registers 3

    .line 126
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "com.android.adservices.flags.fledge_enable_winning_seller_id_in_ad_selection_outcome"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fledgeGetAdSelectionDataSellerConfigurationEnabled()Z
    .registers 3

    .line 133
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;-><init>()V

    const-string v1, "com.android.adservices.flags.fledge_get_ad_selection_data_seller_configuration_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fledgeScheduleCustomAudienceUpdateEnabled()Z
    .registers 3

    .line 140
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "com.android.adservices.flags.fledge_schedule_custom_audience_update_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fledgeServerAuctionMultiCloudEnabled()Z
    .registers 3

    .line 147
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;-><init>()V

    const-string v1, "com.android.adservices.flags.fledge_server_auction_multi_cloud_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getAdservicesCommonStatesApiEnabled()Z
    .registers 3

    .line 154
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "com.android.adservices.flags.get_adservices_common_states_api_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 211
    const-string v24, "com.android.adservices.flags.topics_encryption_enabled"

    const-string v25, "com.android.adservices.flags.ui_enable_set_ads_personalization_status"

    const-string v1, "com.android.adservices.flags.ad_id_cache_enabled"

    const-string v2, "com.android.adservices.flags.adext_data_service_apis_enabled"

    const-string v3, "com.android.adservices.flags.adid_enable_synchronous_ad_id_api"

    const-string v4, "com.android.adservices.flags.adservices_enable_consent_data_migration_api"

    const-string v5, "com.android.adservices.flags.adservices_enable_per_module_overrides_api"

    const-string v6, "com.android.adservices.flags.adservices_enablement_check_enabled"

    const-string v7, "com.android.adservices.flags.adservices_outcomereceiver_r_api_deprecated"

    const-string v8, "com.android.adservices.flags.adservices_outcomereceiver_r_api_enabled"

    const-string v9, "com.android.adservices.flags.enable_adservices_api_enabled"

    const-string v10, "com.android.adservices.flags.fledge_ad_selection_filtering_enabled"

    const-string v11, "com.android.adservices.flags.fledge_auction_server_get_ad_selection_data_id_enabled"

    const-string v12, "com.android.adservices.flags.fledge_custom_audience_auction_server_request_flags_enabled"

    const-string v13, "com.android.adservices.flags.fledge_enable_custom_audience_component_ads"

    const-string v14, "com.android.adservices.flags.fledge_enable_report_event_for_component_seller"

    const-string v15, "com.android.adservices.flags.fledge_enable_schedule_custom_audience_default_partial_custom_audiences_constructor"

    const-string v16, "com.android.adservices.flags.fledge_enable_winning_seller_id_in_ad_selection_outcome"

    const-string v17, "com.android.adservices.flags.fledge_get_ad_selection_data_seller_configuration_enabled"

    const-string v18, "com.android.adservices.flags.fledge_schedule_custom_audience_update_enabled"

    const-string v19, "com.android.adservices.flags.fledge_server_auction_multi_cloud_enabled"

    const-string v20, "com.android.adservices.flags.get_adservices_common_states_api_enabled"

    const-string v21, "com.android.adservices.flags.protected_signals_enabled"

    const-string v22, "com.android.adservices.flags.sdksandbox_invalidate_effective_target_sdk_version_cache"

    const-string v23, "com.android.adservices.flags.sdksandbox_use_effective_target_sdk_version_for_restrictions"

    filled-new-array/range {v1 .. v25}, [Ljava/lang/String;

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
            "Lcom/android/adservices/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 207
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/adservices/flags/FeatureFlags;>;"
    iget-object v0, p0, Lcom/android/adservices/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 194
    iget-object v0, p0, Lcom/android/adservices/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 195
    invoke-direct {p0}, Lcom/android/adservices/flags/CustomFeatureFlags;->isOptimizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 196
    const/4 v0, 0x1

    return v0

    .line 198
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist protectedSignalsEnabled()Z
    .registers 3

    .line 161
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "com.android.adservices.flags.protected_signals_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist sdksandboxInvalidateEffectiveTargetSdkVersionCache()Z
    .registers 3

    .line 168
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "com.android.adservices.flags.sdksandbox_invalidate_effective_target_sdk_version_cache"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist sdksandboxUseEffectiveTargetSdkVersionForRestrictions()Z
    .registers 3

    .line 175
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;-><init>()V

    const-string v1, "com.android.adservices.flags.sdksandbox_use_effective_target_sdk_version_for_restrictions"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist topicsEncryptionEnabled()Z
    .registers 3

    .line 182
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "com.android.adservices.flags.topics_encryption_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist uiEnableSetAdsPersonalizationStatus()Z
    .registers 3

    .line 189
    new-instance v0, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;

    invoke-direct {v0}, Lcom/android/adservices/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;-><init>()V

    const-string v1, "com.android.adservices.flags.ui_enable_set_ads_personalization_status"

    invoke-virtual {p0, v1, v0}, Lcom/android/adservices/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
