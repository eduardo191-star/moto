.class public final Lcom/android/adservices/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/adservices/flags/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist adIdCacheEnabled()Z
    .registers 2

    .line 9
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist adextDataServiceApisEnabled()Z
    .registers 2

    .line 16
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist adidEnableSynchronousAdIdApi()Z
    .registers 2

    .line 23
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist adservicesEnableConsentDataMigrationApi()Z
    .registers 2

    .line 30
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist adservicesEnablePerModuleOverridesApi()Z
    .registers 2

    .line 37
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist adservicesEnablementCheckEnabled()Z
    .registers 2

    .line 44
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist adservicesOutcomereceiverRApiDeprecated()Z
    .registers 2

    .line 51
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist adservicesOutcomereceiverRApiEnabled()Z
    .registers 2

    .line 58
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist enableAdservicesApiEnabled()Z
    .registers 2

    .line 65
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist fledgeAdSelectionFilteringEnabled()Z
    .registers 2

    .line 72
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist fledgeAuctionServerGetAdSelectionDataIdEnabled()Z
    .registers 2

    .line 79
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist fledgeCustomAudienceAuctionServerRequestFlagsEnabled()Z
    .registers 2

    .line 86
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist fledgeEnableCustomAudienceComponentAds()Z
    .registers 2

    .line 93
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist fledgeEnableReportEventForComponentSeller()Z
    .registers 2

    .line 100
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist fledgeEnableScheduleCustomAudienceDefaultPartialCustomAudiencesConstructor()Z
    .registers 2

    .line 107
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist fledgeEnableWinningSellerIdInAdSelectionOutcome()Z
    .registers 2

    .line 114
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist fledgeGetAdSelectionDataSellerConfigurationEnabled()Z
    .registers 2

    .line 121
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist fledgeScheduleCustomAudienceUpdateEnabled()Z
    .registers 2

    .line 128
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist fledgeServerAuctionMultiCloudEnabled()Z
    .registers 2

    .line 135
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist getAdservicesCommonStatesApiEnabled()Z
    .registers 2

    .line 142
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist protectedSignalsEnabled()Z
    .registers 2

    .line 149
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist sdksandboxInvalidateEffectiveTargetSdkVersionCache()Z
    .registers 2

    .line 156
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist sdksandboxUseEffectiveTargetSdkVersionForRestrictions()Z
    .registers 2

    .line 163
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist topicsEncryptionEnabled()Z
    .registers 2

    .line 170
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist uiEnableSetAdsPersonalizationStatus()Z
    .registers 2

    .line 177
    const/4 v0, 0x0

    return v0
.end method
