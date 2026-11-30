.class public final Landroid/permission/jarjar/com/android/permission/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Landroid/permission/jarjar/com/android/permission/flags/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist addBannersToPrivacySensitiveAppsForAaos()Z
    .registers 2

    .line 9
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist appFunctionServiceEnabled()Z
    .registers 2

    .line 15
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist appPermissionFragmentUsesPreferences()Z
    .registers 2

    .line 21
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist archivingReadOnly()Z
    .registers 2

    .line 27
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist crossUserRoleEnabled()Z
    .registers 2

    .line 33
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist crossUserRoleUxBugfixEnabled()Z
    .registers 2

    .line 39
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist defaultAppsRecommendationEnabled()Z
    .registers 2

    .line 45
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist enableCoarseFineLocationPromptForAaos()Z
    .registers 2

    .line 51
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist enhancedConfirmationBackportEnabled()Z
    .registers 2

    .line 57
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist expressiveDesignEnabled()Z
    .registers 2

    .line 63
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist fixSafetyCenterTouchTarget()Z
    .registers 2

    .line 69
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist migrateToNewSafetyCenterUiFeatures()Z
    .registers 2

    .line 75
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist odadNotificationsSupported()Z
    .registers 2

    .line 81
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist permissionTimelineAttributionLabelFix()Z
    .registers 2

    .line 87
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist privateProfileSupported()Z
    .registers 2

    .line 93
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist privateProfileTitleApi()Z
    .registers 2

    .line 99
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist safetyCenterEnabledNoDeviceConfig()Z
    .registers 2

    .line 105
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist safetyCenterIssueOnlyAffectsGroupStatus()Z
    .registers 2

    .line 111
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist safetyCenterNotificationStyle()Z
    .registers 2

    .line 117
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist systemFinancedDeviceController()Z
    .registers 2

    .line 123
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist wearComposeMaterial3()Z
    .registers 2

    .line 129
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist wearPrivacyDashboardEnabledReadOnly()Z
    .registers 2

    .line 135
    const/4 v0, 0x1

    return v0
.end method
