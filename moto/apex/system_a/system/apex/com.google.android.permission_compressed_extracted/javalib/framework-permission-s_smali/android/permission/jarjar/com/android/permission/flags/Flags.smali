.class public final Landroid/permission/jarjar/com/android/permission/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Landroid/permission/jarjar/com/android/permission/flags/FeatureFlags; = null

.field public static final blacklist FLAG_ADD_BANNERS_TO_PRIVACY_SENSITIVE_APPS_FOR_AAOS:Ljava/lang/String; = "com.android.permission.flags.add_banners_to_privacy_sensitive_apps_for_aaos"

.field public static final blacklist FLAG_APP_FUNCTION_SERVICE_ENABLED:Ljava/lang/String; = "com.android.permission.flags.app_function_service_enabled"

.field public static final blacklist FLAG_APP_PERMISSION_FRAGMENT_USES_PREFERENCES:Ljava/lang/String; = "com.android.permission.flags.app_permission_fragment_uses_preferences"

.field public static final blacklist FLAG_ARCHIVING_READ_ONLY:Ljava/lang/String; = "com.android.permission.flags.archiving_read_only"

.field public static final blacklist FLAG_CROSS_USER_ROLE_ENABLED:Ljava/lang/String; = "com.android.permission.flags.cross_user_role_enabled"

.field public static final blacklist FLAG_CROSS_USER_ROLE_UX_BUGFIX_ENABLED:Ljava/lang/String; = "com.android.permission.flags.cross_user_role_ux_bugfix_enabled"

.field public static final blacklist FLAG_DEFAULT_APPS_RECOMMENDATION_ENABLED:Ljava/lang/String; = "com.android.permission.flags.default_apps_recommendation_enabled"

.field public static final blacklist FLAG_ENABLE_COARSE_FINE_LOCATION_PROMPT_FOR_AAOS:Ljava/lang/String; = "com.android.permission.flags.enable_coarse_fine_location_prompt_for_aaos"

.field public static final blacklist FLAG_ENHANCED_CONFIRMATION_BACKPORT_ENABLED:Ljava/lang/String; = "com.android.permission.flags.enhanced_confirmation_backport_enabled"

.field public static final blacklist FLAG_EXPRESSIVE_DESIGN_ENABLED:Ljava/lang/String; = "com.android.permission.flags.expressive_design_enabled"

.field public static final blacklist FLAG_FIX_SAFETY_CENTER_TOUCH_TARGET:Ljava/lang/String; = "com.android.permission.flags.fix_safety_center_touch_target"

.field public static final blacklist FLAG_MIGRATE_TO_NEW_SAFETY_CENTER_UI_FEATURES:Ljava/lang/String; = "com.android.permission.flags.migrate_to_new_safety_center_ui_features"

.field public static final blacklist FLAG_ODAD_NOTIFICATIONS_SUPPORTED:Ljava/lang/String; = "com.android.permission.flags.odad_notifications_supported"

.field public static final blacklist FLAG_PERMISSION_TIMELINE_ATTRIBUTION_LABEL_FIX:Ljava/lang/String; = "com.android.permission.flags.permission_timeline_attribution_label_fix"

.field public static final blacklist FLAG_PRIVATE_PROFILE_SUPPORTED:Ljava/lang/String; = "com.android.permission.flags.private_profile_supported"

.field public static final blacklist FLAG_PRIVATE_PROFILE_TITLE_API:Ljava/lang/String; = "com.android.permission.flags.private_profile_title_api"

.field public static final blacklist FLAG_SAFETY_CENTER_ENABLED_NO_DEVICE_CONFIG:Ljava/lang/String; = "com.android.permission.flags.safety_center_enabled_no_device_config"

.field public static final blacklist FLAG_SAFETY_CENTER_ISSUE_ONLY_AFFECTS_GROUP_STATUS:Ljava/lang/String; = "com.android.permission.flags.safety_center_issue_only_affects_group_status"

.field public static final blacklist FLAG_SAFETY_CENTER_NOTIFICATION_STYLE:Ljava/lang/String; = "com.android.permission.flags.safety_center_notification_style"

.field public static final blacklist FLAG_SYSTEM_FINANCED_DEVICE_CONTROLLER:Ljava/lang/String; = "com.android.permission.flags.system_financed_device_controller"

.field public static final blacklist FLAG_WEAR_COMPOSE_MATERIAL3:Ljava/lang/String; = "com.android.permission.flags.wear_compose_material3"

.field public static final blacklist FLAG_WEAR_PRIVACY_DASHBOARD_ENABLED_READ_ONLY:Ljava/lang/String; = "com.android.permission.flags.wear_privacy_dashboard_enabled_read_only"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 184
    new-instance v0, Landroid/permission/jarjar/com/android/permission/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Landroid/permission/jarjar/com/android/permission/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Landroid/permission/jarjar/com/android/permission/flags/Flags;->FEATURE_FLAGS:Landroid/permission/jarjar/com/android/permission/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist addBannersToPrivacySensitiveAppsForAaos()Z
    .registers 1

    .line 55
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist appFunctionServiceEnabled()Z
    .registers 1

    .line 61
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist appPermissionFragmentUsesPreferences()Z
    .registers 1

    .line 67
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist archivingReadOnly()Z
    .registers 1

    .line 73
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist crossUserRoleEnabled()Z
    .registers 1

    .line 79
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist crossUserRoleUxBugfixEnabled()Z
    .registers 1

    .line 85
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist defaultAppsRecommendationEnabled()Z
    .registers 1

    .line 91
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist enableCoarseFineLocationPromptForAaos()Z
    .registers 1

    .line 97
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist enhancedConfirmationBackportEnabled()Z
    .registers 1

    .line 103
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist expressiveDesignEnabled()Z
    .registers 1

    .line 109
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist fixSafetyCenterTouchTarget()Z
    .registers 1

    .line 115
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist migrateToNewSafetyCenterUiFeatures()Z
    .registers 1

    .line 121
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist odadNotificationsSupported()Z
    .registers 1

    .line 127
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist permissionTimelineAttributionLabelFix()Z
    .registers 1

    .line 133
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist privateProfileSupported()Z
    .registers 1

    .line 139
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist privateProfileTitleApi()Z
    .registers 1

    .line 145
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist safetyCenterEnabledNoDeviceConfig()Z
    .registers 1

    .line 151
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist safetyCenterIssueOnlyAffectsGroupStatus()Z
    .registers 1

    .line 157
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist safetyCenterNotificationStyle()Z
    .registers 1

    .line 163
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist systemFinancedDeviceController()Z
    .registers 1

    .line 169
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist wearComposeMaterial3()Z
    .registers 1

    .line 175
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist wearPrivacyDashboardEnabledReadOnly()Z
    .registers 1

    .line 181
    const/4 v0, 0x1

    return v0
.end method
