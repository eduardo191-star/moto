.class public final Lcom/android/permission/jarjar/android/app/admin/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags; = null

.field public static final FLAG_ALLOW_QUERYING_PROFILE_TYPE:Ljava/lang/String; = "android.app.admin.flags.allow_querying_profile_type"

.field public static final FLAG_ASSIST_CONTENT_USER_RESTRICTION_ENABLED:Ljava/lang/String; = "android.app.admin.flags.assist_content_user_restriction_enabled"

.field public static final FLAG_BACKUP_SERVICE_SECURITY_LOG_EVENT_ENABLED:Ljava/lang/String; = "android.app.admin.flags.backup_service_security_log_event_enabled"

.field public static final FLAG_COEXISTENCE_MIGRATION_FOR_SUPERVISION_ENABLED:Ljava/lang/String; = "android.app.admin.flags.coexistence_migration_for_supervision_enabled"

.field public static final FLAG_COMMON_CRITERIA_MODE_COEXISTENCE:Ljava/lang/String; = "android.app.admin.flags.common_criteria_mode_coexistence"

.field public static final FLAG_CROSS_PROFILE_WIDGET_PROVIDER_BULK_APIS:Ljava/lang/String; = "android.app.admin.flags.cross_profile_widget_provider_bulk_apis"

.field public static final FLAG_DEDICATED_DEVICE_CONTROL_API_ENABLED:Ljava/lang/String; = "android.app.admin.flags.dedicated_device_control_api_enabled"

.field public static final FLAG_DEVICE_POLICY_SIZE_TRACKING_ENABLED:Ljava/lang/String; = "android.app.admin.flags.device_policy_size_tracking_enabled"

.field public static final FLAG_DEVICE_THEFT_API_ENABLED:Ljava/lang/String; = "android.app.admin.flags.device_theft_api_enabled"

.field public static final FLAG_ENABLE_NULLABLE_ADMIN_COMPONENT:Ljava/lang/String; = "android.app.admin.flags.enable_nullable_admin_component"

.field public static final FLAG_ENABLE_SUPERVISION_SERVICE_SYNC:Ljava/lang/String; = "android.app.admin.flags.enable_supervision_service_sync"

.field public static final FLAG_ENFORCING_ADMIN_EXTRA_ENABLED:Ljava/lang/String; = "android.app.admin.flags.enforcing_admin_extra_enabled"

.field public static final FLAG_ENFORCING_ADMIN_GET_COMPONENT_NAME_ENABLED:Ljava/lang/String; = "android.app.admin.flags.enforcing_admin_get_component_name_enabled"

.field public static final FLAG_ESIM_MANAGEMENT_ENABLED:Ljava/lang/String; = "android.app.admin.flags.esim_management_enabled"

.field public static final FLAG_HEADLESS_DEVICE_OWNER_SINGLE_USER_ENABLED:Ljava/lang/String; = "android.app.admin.flags.headless_device_owner_single_user_enabled"

.field public static final FLAG_IS_MTE_POLICY_ENFORCED:Ljava/lang/String; = "android.app.admin.flags.is_mte_policy_enforced"

.field public static final FLAG_LOCKSCREEN_INFO_COEXISTENCE:Ljava/lang/String; = "android.app.admin.flags.lockscreen_info_coexistence"

.field public static final FLAG_LOCK_NOW_COEXISTENCE:Ljava/lang/String; = "android.app.admin.flags.lock_now_coexistence"

.field public static final FLAG_MULTI_USER_MANAGEMENT_DEVICE_PROVISIONING:Ljava/lang/String; = "android.app.admin.flags.multi_user_management_device_provisioning"

.field public static final FLAG_MULTI_USER_MANAGEMENT_USER_PROVISIONING:Ljava/lang/String; = "android.app.admin.flags.multi_user_management_user_provisioning"

.field public static final FLAG_ONBOARDING_BUGREPORT_V2_ENABLED:Ljava/lang/String; = "android.app.admin.flags.onboarding_bugreport_v2_enabled"

.field public static final FLAG_PERMISSION_MIGRATION_FOR_ZERO_TRUST_API_ENABLED:Ljava/lang/String; = "android.app.admin.flags.permission_migration_for_zero_trust_api_enabled"

.field public static final FLAG_POLICY_ENGINE_MIGRATION_V2_ENABLED:Ljava/lang/String; = "android.app.admin.flags.policy_engine_migration_v2_enabled"

.field public static final FLAG_POLICY_STREAMLINING:Ljava/lang/String; = "android.app.admin.flags.policy_streamlining"

.field public static final FLAG_REMOVE_MANAGED_PROFILE_ENABLED:Ljava/lang/String; = "android.app.admin.flags.remove_managed_profile_enabled"

.field public static final FLAG_RESET_PASSWORD_WITH_TOKEN_COEXISTENCE:Ljava/lang/String; = "android.app.admin.flags.reset_password_with_token_coexistence"

.field public static final FLAG_SECONDARY_LOCKSCREEN_API_ENABLED:Ljava/lang/String; = "android.app.admin.flags.secondary_lockscreen_api_enabled"

.field public static final FLAG_SECURE_ADB_ROLE_BYPASSING:Ljava/lang/String; = "android.app.admin.flags.secure_adb_role_bypassing"

.field public static final FLAG_SECURITY_LOG_V2_ENABLED:Ljava/lang/String; = "android.app.admin.flags.security_log_v2_enabled"

.field public static final FLAG_SET_APPLICATION_RESTRICTIONS_COEXISTENCE:Ljava/lang/String; = "android.app.admin.flags.set_application_restrictions_coexistence"

.field public static final FLAG_SET_AUTO_TIME_ENABLED_COEXISTENCE:Ljava/lang/String; = "android.app.admin.flags.set_auto_time_enabled_coexistence"

.field public static final FLAG_SET_AUTO_TIME_ZONE_ENABLED_COEXISTENCE:Ljava/lang/String; = "android.app.admin.flags.set_auto_time_zone_enabled_coexistence"

.field public static final FLAG_SET_BACKUP_SERVICE_ENABLED_COEXISTENCE:Ljava/lang/String; = "android.app.admin.flags.set_backup_service_enabled_coexistence"

.field public static final FLAG_SET_KEYGUARD_DISABLED_FEATURES_COEXISTENCE:Ljava/lang/String; = "android.app.admin.flags.set_keyguard_disabled_features_coexistence"

.field public static final FLAG_SET_MTE_POLICY_COEXISTENCE:Ljava/lang/String; = "android.app.admin.flags.set_mte_policy_coexistence"

.field public static final FLAG_SET_PERMISSION_GRANT_STATE_COEXISTENCE:Ljava/lang/String; = "android.app.admin.flags.set_permission_grant_state_coexistence"

.field public static final FLAG_SPLIT_CREATE_MANAGED_PROFILE_ENABLED:Ljava/lang/String; = "android.app.admin.flags.split_create_managed_profile_enabled"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 284
    new-instance v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowQueryingProfileType()Z
    .registers 2

    .line 83
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 86
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->allowQueryingProfileType()Z

    move-result v0

    return v0
.end method

.method public static assistContentUserRestrictionEnabled()Z
    .registers 2

    .line 90
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 93
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->assistContentUserRestrictionEnabled()Z

    move-result v0

    return v0
.end method

.method public static backupServiceSecurityLogEventEnabled()Z
    .registers 2

    .line 97
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 100
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->backupServiceSecurityLogEventEnabled()Z

    move-result v0

    return v0
.end method

.method public static coexistenceMigrationForSupervisionEnabled()Z
    .registers 1

    .line 104
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->coexistenceMigrationForSupervisionEnabled()Z

    move-result v0

    return v0
.end method

.method public static commonCriteriaModeCoexistence()Z
    .registers 1

    .line 108
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->commonCriteriaModeCoexistence()Z

    move-result v0

    return v0
.end method

.method public static crossProfileWidgetProviderBulkApis()Z
    .registers 1

    .line 112
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->crossProfileWidgetProviderBulkApis()Z

    move-result v0

    return v0
.end method

.method public static dedicatedDeviceControlApiEnabled()Z
    .registers 2

    .line 116
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 119
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->dedicatedDeviceControlApiEnabled()Z

    move-result v0

    return v0
.end method

.method public static devicePolicySizeTrackingEnabled()Z
    .registers 2

    .line 123
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 126
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->devicePolicySizeTrackingEnabled()Z

    move-result v0

    return v0
.end method

.method public static deviceTheftApiEnabled()Z
    .registers 2

    .line 130
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 133
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->deviceTheftApiEnabled()Z

    move-result v0

    return v0
.end method

.method public static enableNullableAdminComponent()Z
    .registers 1

    .line 137
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->enableNullableAdminComponent()Z

    move-result v0

    return v0
.end method

.method public static enableSupervisionServiceSync()Z
    .registers 1

    .line 141
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->enableSupervisionServiceSync()Z

    move-result v0

    return v0
.end method

.method public static enforcingAdminExtraEnabled()Z
    .registers 1

    .line 145
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->enforcingAdminExtraEnabled()Z

    move-result v0

    return v0
.end method

.method public static enforcingAdminGetComponentNameEnabled()Z
    .registers 1

    .line 149
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->enforcingAdminGetComponentNameEnabled()Z

    move-result v0

    return v0
.end method

.method public static esimManagementEnabled()Z
    .registers 2

    .line 153
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 156
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->esimManagementEnabled()Z

    move-result v0

    return v0
.end method

.method public static headlessDeviceOwnerSingleUserEnabled()Z
    .registers 2

    .line 160
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 163
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->headlessDeviceOwnerSingleUserEnabled()Z

    move-result v0

    return v0
.end method

.method public static isMtePolicyEnforced()Z
    .registers 2

    .line 167
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 170
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->isMtePolicyEnforced()Z

    move-result v0

    return v0
.end method

.method public static lockNowCoexistence()Z
    .registers 1

    .line 174
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->lockNowCoexistence()Z

    move-result v0

    return v0
.end method

.method public static lockscreenInfoCoexistence()Z
    .registers 1

    .line 178
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->lockscreenInfoCoexistence()Z

    move-result v0

    return v0
.end method

.method public static multiUserManagementDeviceProvisioning()Z
    .registers 1

    .line 182
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->multiUserManagementDeviceProvisioning()Z

    move-result v0

    return v0
.end method

.method public static multiUserManagementUserProvisioning()Z
    .registers 1

    .line 186
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->multiUserManagementUserProvisioning()Z

    move-result v0

    return v0
.end method

.method public static onboardingBugreportV2Enabled()Z
    .registers 2

    .line 190
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 193
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->onboardingBugreportV2Enabled()Z

    move-result v0

    return v0
.end method

.method public static permissionMigrationForZeroTrustApiEnabled()Z
    .registers 2

    .line 197
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 200
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->permissionMigrationForZeroTrustApiEnabled()Z

    move-result v0

    return v0
.end method

.method public static policyEngineMigrationV2Enabled()Z
    .registers 2

    .line 204
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 207
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->policyEngineMigrationV2Enabled()Z

    move-result v0

    return v0
.end method

.method public static policyStreamlining()Z
    .registers 1

    .line 211
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->policyStreamlining()Z

    move-result v0

    return v0
.end method

.method public static removeManagedProfileEnabled()Z
    .registers 2

    .line 215
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 218
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->removeManagedProfileEnabled()Z

    move-result v0

    return v0
.end method

.method public static resetPasswordWithTokenCoexistence()Z
    .registers 1

    .line 222
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->resetPasswordWithTokenCoexistence()Z

    move-result v0

    return v0
.end method

.method public static secondaryLockscreenApiEnabled()Z
    .registers 1

    .line 226
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->secondaryLockscreenApiEnabled()Z

    move-result v0

    return v0
.end method

.method public static secureAdbRoleBypassing()Z
    .registers 1

    .line 230
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->secureAdbRoleBypassing()Z

    move-result v0

    return v0
.end method

.method public static securityLogV2Enabled()Z
    .registers 2

    .line 234
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 237
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->securityLogV2Enabled()Z

    move-result v0

    return v0
.end method

.method public static setApplicationRestrictionsCoexistence()Z
    .registers 1

    .line 241
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->setApplicationRestrictionsCoexistence()Z

    move-result v0

    return v0
.end method

.method public static setAutoTimeEnabledCoexistence()Z
    .registers 2

    .line 245
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 248
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->setAutoTimeEnabledCoexistence()Z

    move-result v0

    return v0
.end method

.method public static setAutoTimeZoneEnabledCoexistence()Z
    .registers 2

    .line 252
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 255
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->setAutoTimeZoneEnabledCoexistence()Z

    move-result v0

    return v0
.end method

.method public static setBackupServiceEnabledCoexistence()Z
    .registers 1

    .line 259
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->setBackupServiceEnabledCoexistence()Z

    move-result v0

    return v0
.end method

.method public static setKeyguardDisabledFeaturesCoexistence()Z
    .registers 1

    .line 263
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->setKeyguardDisabledFeaturesCoexistence()Z

    move-result v0

    return v0
.end method

.method public static setMtePolicyCoexistence()Z
    .registers 2

    .line 267
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 270
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->setMtePolicyCoexistence()Z

    move-result v0

    return v0
.end method

.method public static setPermissionGrantStateCoexistence()Z
    .registers 1

    .line 274
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->setPermissionGrantStateCoexistence()Z

    move-result v0

    return v0
.end method

.method public static splitCreateManagedProfileEnabled()Z
    .registers 2

    .line 278
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 281
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/app/admin/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;->splitCreateManagedProfileEnabled()Z

    move-result v0

    return v0
.end method
