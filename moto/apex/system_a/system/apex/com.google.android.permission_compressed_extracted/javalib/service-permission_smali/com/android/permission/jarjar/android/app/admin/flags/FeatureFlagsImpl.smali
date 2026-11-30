.class public final Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlags;


# static fields
.field private static allowQueryingProfileType:Z = false

.field private static assistContentUserRestrictionEnabled:Z = false

.field private static backupServiceSecurityLogEventEnabled:Z = false

.field private static coexistenceMigrationForSupervisionEnabled:Z = false

.field private static commonCriteriaModeCoexistence:Z = false

.field private static crossProfileWidgetProviderBulkApis:Z = false

.field private static dedicatedDeviceControlApiEnabled:Z = false

.field private static devicePolicySizeTrackingEnabled:Z = false

.field private static deviceTheftApiEnabled:Z = false

.field private static enableNullableAdminComponent:Z = false

.field private static enableSupervisionServiceSync:Z = false

.field private static enforcingAdminExtraEnabled:Z = false

.field private static enforcingAdminGetComponentNameEnabled:Z = false

.field private static esimManagementEnabled:Z = false

.field private static headlessDeviceOwnerSingleUserEnabled:Z = false

.field private static volatile isCached:Z = false

.field private static isMtePolicyEnforced:Z = false

.field private static lockNowCoexistence:Z = false

.field private static lockscreenInfoCoexistence:Z = false

.field private static multiUserManagementDeviceProvisioning:Z = false

.field private static multiUserManagementUserProvisioning:Z = false

.field private static onboardingBugreportV2Enabled:Z = false

.field private static permissionMigrationForZeroTrustApiEnabled:Z = false

.field private static policyEngineMigrationV2Enabled:Z = false

.field private static policyStreamlining:Z = false

.field private static removeManagedProfileEnabled:Z = false

.field private static resetPasswordWithTokenCoexistence:Z = false

.field private static secondaryLockscreenApiEnabled:Z = false

.field private static secureAdbRoleBypassing:Z = false

.field private static securityLogV2Enabled:Z = false

.field private static setApplicationRestrictionsCoexistence:Z = false

.field private static setAutoTimeEnabledCoexistence:Z = false

.field private static setAutoTimeZoneEnabledCoexistence:Z = false

.field private static setBackupServiceEnabledCoexistence:Z = false

.field private static setKeyguardDisabledFeaturesCoexistence:Z = false

.field private static setMtePolicyCoexistence:Z = false

.field private static setPermissionGrantStateCoexistence:Z = false

.field private static splitCreateManagedProfileEnabled:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private init()V
    .registers 8

    .line 50
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.app.admin.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 51
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x23

    const/4 v4, 0x0

    if-lt v2, v3, :cond_12

    move v5, v0

    goto :goto_18

    :cond_12
    const-string v5, "allow_querying_profile_type"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_18
    sput-boolean v5, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->allowQueryingProfileType:Z

    if-lt v2, v3, :cond_1e

    move v5, v0

    goto :goto_24

    .line 52
    :cond_1e
    const-string v5, "assist_content_user_restriction_enabled"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_24
    sput-boolean v5, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->assistContentUserRestrictionEnabled:Z

    if-lt v2, v3, :cond_2a

    move v5, v0

    goto :goto_30

    .line 53
    :cond_2a
    const-string v5, "backup_service_security_log_event_enabled"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_30
    sput-boolean v5, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->backupServiceSecurityLogEventEnabled:Z

    .line 54
    const-string v5, "coexistence_migration_for_supervision_enabled"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->coexistenceMigrationForSupervisionEnabled:Z

    .line 55
    const-string v5, "common_criteria_mode_coexistence"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->commonCriteriaModeCoexistence:Z

    .line 56
    const-string v5, "cross_profile_widget_provider_bulk_apis"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->crossProfileWidgetProviderBulkApis:Z

    if-lt v2, v3, :cond_4e

    move v5, v0

    goto :goto_54

    .line 57
    :cond_4e
    const-string v5, "dedicated_device_control_api_enabled"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_54
    sput-boolean v5, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->dedicatedDeviceControlApiEnabled:Z

    if-lt v2, v3, :cond_5a

    move v5, v0

    goto :goto_60

    .line 58
    :cond_5a
    const-string v5, "device_policy_size_tracking_enabled"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_60
    sput-boolean v5, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->devicePolicySizeTrackingEnabled:Z

    const/16 v5, 0x24

    if-lt v2, v5, :cond_68

    move v6, v0

    goto :goto_6e

    .line 59
    :cond_68
    const-string v6, "device_theft_api_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_6e
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->deviceTheftApiEnabled:Z

    .line 60
    const-string v6, "enable_nullable_admin_component"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->enableNullableAdminComponent:Z

    .line 61
    const-string v6, "enable_supervision_service_sync"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->enableSupervisionServiceSync:Z

    .line 62
    const-string v6, "enforcing_admin_extra_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->enforcingAdminExtraEnabled:Z

    .line 63
    const-string v6, "enforcing_admin_get_component_name_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->enforcingAdminGetComponentNameEnabled:Z

    if-lt v2, v3, :cond_94

    move v6, v0

    goto :goto_9a

    .line 64
    :cond_94
    const-string v6, "esim_management_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_9a
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->esimManagementEnabled:Z

    if-lt v2, v3, :cond_a0

    move v6, v0

    goto :goto_a6

    .line 65
    :cond_a0
    const-string v6, "headless_device_owner_single_user_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_a6
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->headlessDeviceOwnerSingleUserEnabled:Z

    if-lt v2, v3, :cond_ac

    move v6, v0

    goto :goto_b2

    .line 66
    :cond_ac
    const-string v6, "is_mte_policy_enforced"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_b2
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isMtePolicyEnforced:Z

    .line 67
    const-string v6, "lock_now_coexistence"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->lockNowCoexistence:Z

    .line 68
    const-string v6, "lockscreen_info_coexistence"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->lockscreenInfoCoexistence:Z

    .line 69
    const-string v6, "multi_user_management_device_provisioning"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->multiUserManagementDeviceProvisioning:Z

    .line 70
    const-string v6, "multi_user_management_user_provisioning"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->multiUserManagementUserProvisioning:Z

    if-lt v2, v3, :cond_d8

    move v6, v0

    goto :goto_de

    .line 71
    :cond_d8
    const-string v6, "onboarding_bugreport_v2_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_de
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->onboardingBugreportV2Enabled:Z

    if-lt v2, v3, :cond_e4

    move v6, v0

    goto :goto_ea

    .line 72
    :cond_e4
    const-string v6, "permission_migration_for_zero_trust_api_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_ea
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->permissionMigrationForZeroTrustApiEnabled:Z

    if-lt v2, v3, :cond_f0

    move v6, v0

    goto :goto_f6

    .line 73
    :cond_f0
    const-string v6, "policy_engine_migration_v2_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_f6
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->policyEngineMigrationV2Enabled:Z

    .line 74
    const-string v6, "policy_streamlining"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->policyStreamlining:Z

    if-lt v2, v5, :cond_104

    move v6, v0

    goto :goto_10a

    .line 75
    :cond_104
    const-string v6, "remove_managed_profile_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_10a
    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->removeManagedProfileEnabled:Z

    .line 76
    const-string v6, "reset_password_with_token_coexistence"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->resetPasswordWithTokenCoexistence:Z

    .line 77
    const-string v6, "secondary_lockscreen_api_enabled"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->secondaryLockscreenApiEnabled:Z

    .line 78
    const-string v6, "secure_adb_role_bypassing"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->secureAdbRoleBypassing:Z

    if-lt v2, v3, :cond_128

    move v3, v0

    goto :goto_12e

    .line 79
    :cond_128
    const-string v3, "security_log_v2_enabled"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_12e
    sput-boolean v3, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->securityLogV2Enabled:Z

    .line 80
    const-string v3, "set_application_restrictions_coexistence"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setApplicationRestrictionsCoexistence:Z

    if-lt v2, v5, :cond_13c

    move v3, v0

    goto :goto_142

    .line 81
    :cond_13c
    const-string v3, "set_auto_time_enabled_coexistence"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_142
    sput-boolean v3, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setAutoTimeEnabledCoexistence:Z

    if-lt v2, v5, :cond_148

    move v3, v0

    goto :goto_14e

    .line 82
    :cond_148
    const-string v3, "set_auto_time_zone_enabled_coexistence"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_14e
    sput-boolean v3, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setAutoTimeZoneEnabledCoexistence:Z

    .line 83
    const-string v3, "set_backup_service_enabled_coexistence"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setBackupServiceEnabledCoexistence:Z

    .line 84
    const-string v3, "set_keyguard_disabled_features_coexistence"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setKeyguardDisabledFeaturesCoexistence:Z

    if-lt v2, v5, :cond_171

    .line 85
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    const v6, 0x36ee81

    if-lt v3, v6, :cond_171

    move v3, v0

    goto :goto_177

    :catch_16d
    move-exception v1

    goto :goto_18e

    :catch_16f
    move-exception v1

    goto :goto_196

    :cond_171
    const-string v3, "set_mte_policy_coexistence"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_177
    sput-boolean v3, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setMtePolicyCoexistence:Z

    .line 86
    const-string v3, "set_permission_grant_state_coexistence"

    invoke-virtual {v1, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setPermissionGrantStateCoexistence:Z

    if-lt v2, v5, :cond_185

    move v1, v0

    goto :goto_18b

    .line 87
    :cond_185
    const-string v2, "split_create_managed_profile_enabled"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_18b
    sput-boolean v1, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->splitCreateManagedProfileEnabled:Z
    :try_end_18d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_18d} :catch_16f
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_18d} :catch_16d

    goto :goto_19d

    .line 94
    :goto_18e
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_19d

    .line 90
    :goto_196
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    :goto_19d
    sput-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public allowQueryingProfileType()Z
    .registers 2

    .line 101
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 102
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 104
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->allowQueryingProfileType:Z

    return p0
.end method

.method public assistContentUserRestrictionEnabled()Z
    .registers 2

    .line 109
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 110
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 112
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->assistContentUserRestrictionEnabled:Z

    return p0
.end method

.method public backupServiceSecurityLogEventEnabled()Z
    .registers 2

    .line 117
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 118
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 120
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->backupServiceSecurityLogEventEnabled:Z

    return p0
.end method

.method public coexistenceMigrationForSupervisionEnabled()Z
    .registers 2

    .line 125
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 126
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 128
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->coexistenceMigrationForSupervisionEnabled:Z

    return p0
.end method

.method public commonCriteriaModeCoexistence()Z
    .registers 2

    .line 133
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 134
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 136
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->commonCriteriaModeCoexistence:Z

    return p0
.end method

.method public crossProfileWidgetProviderBulkApis()Z
    .registers 2

    .line 141
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 142
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 144
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->crossProfileWidgetProviderBulkApis:Z

    return p0
.end method

.method public dedicatedDeviceControlApiEnabled()Z
    .registers 2

    .line 149
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 150
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 152
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->dedicatedDeviceControlApiEnabled:Z

    return p0
.end method

.method public devicePolicySizeTrackingEnabled()Z
    .registers 2

    .line 157
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 158
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 160
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->devicePolicySizeTrackingEnabled:Z

    return p0
.end method

.method public deviceTheftApiEnabled()Z
    .registers 2

    .line 165
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 166
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 168
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->deviceTheftApiEnabled:Z

    return p0
.end method

.method public enableNullableAdminComponent()Z
    .registers 2

    .line 173
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 174
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 176
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->enableNullableAdminComponent:Z

    return p0
.end method

.method public enableSupervisionServiceSync()Z
    .registers 2

    .line 181
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 182
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 184
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->enableSupervisionServiceSync:Z

    return p0
.end method

.method public enforcingAdminExtraEnabled()Z
    .registers 2

    .line 189
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 190
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 192
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->enforcingAdminExtraEnabled:Z

    return p0
.end method

.method public enforcingAdminGetComponentNameEnabled()Z
    .registers 2

    .line 197
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 198
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 200
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->enforcingAdminGetComponentNameEnabled:Z

    return p0
.end method

.method public esimManagementEnabled()Z
    .registers 2

    .line 205
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 206
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 208
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->esimManagementEnabled:Z

    return p0
.end method

.method public headlessDeviceOwnerSingleUserEnabled()Z
    .registers 2

    .line 213
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 214
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 216
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->headlessDeviceOwnerSingleUserEnabled:Z

    return p0
.end method

.method public isMtePolicyEnforced()Z
    .registers 2

    .line 221
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 222
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 224
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isMtePolicyEnforced:Z

    return p0
.end method

.method public lockNowCoexistence()Z
    .registers 2

    .line 229
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 230
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 232
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->lockNowCoexistence:Z

    return p0
.end method

.method public lockscreenInfoCoexistence()Z
    .registers 2

    .line 237
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 238
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 240
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->lockscreenInfoCoexistence:Z

    return p0
.end method

.method public multiUserManagementDeviceProvisioning()Z
    .registers 2

    .line 245
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 246
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 248
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->multiUserManagementDeviceProvisioning:Z

    return p0
.end method

.method public multiUserManagementUserProvisioning()Z
    .registers 2

    .line 253
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 254
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 256
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->multiUserManagementUserProvisioning:Z

    return p0
.end method

.method public onboardingBugreportV2Enabled()Z
    .registers 2

    .line 261
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 262
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 264
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->onboardingBugreportV2Enabled:Z

    return p0
.end method

.method public permissionMigrationForZeroTrustApiEnabled()Z
    .registers 2

    .line 269
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 270
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 272
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->permissionMigrationForZeroTrustApiEnabled:Z

    return p0
.end method

.method public policyEngineMigrationV2Enabled()Z
    .registers 2

    .line 277
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 278
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 280
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->policyEngineMigrationV2Enabled:Z

    return p0
.end method

.method public policyStreamlining()Z
    .registers 2

    .line 285
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 286
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 288
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->policyStreamlining:Z

    return p0
.end method

.method public removeManagedProfileEnabled()Z
    .registers 2

    .line 293
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 294
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 296
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->removeManagedProfileEnabled:Z

    return p0
.end method

.method public resetPasswordWithTokenCoexistence()Z
    .registers 2

    .line 301
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 302
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 304
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->resetPasswordWithTokenCoexistence:Z

    return p0
.end method

.method public secondaryLockscreenApiEnabled()Z
    .registers 2

    .line 309
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 310
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 312
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->secondaryLockscreenApiEnabled:Z

    return p0
.end method

.method public secureAdbRoleBypassing()Z
    .registers 2

    .line 317
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 318
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 320
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->secureAdbRoleBypassing:Z

    return p0
.end method

.method public securityLogV2Enabled()Z
    .registers 2

    .line 325
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 326
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 328
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->securityLogV2Enabled:Z

    return p0
.end method

.method public setApplicationRestrictionsCoexistence()Z
    .registers 2

    .line 333
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 334
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 336
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setApplicationRestrictionsCoexistence:Z

    return p0
.end method

.method public setAutoTimeEnabledCoexistence()Z
    .registers 2

    .line 341
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 342
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 344
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setAutoTimeEnabledCoexistence:Z

    return p0
.end method

.method public setAutoTimeZoneEnabledCoexistence()Z
    .registers 2

    .line 349
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 350
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 352
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setAutoTimeZoneEnabledCoexistence:Z

    return p0
.end method

.method public setBackupServiceEnabledCoexistence()Z
    .registers 2

    .line 357
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 358
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 360
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setBackupServiceEnabledCoexistence:Z

    return p0
.end method

.method public setKeyguardDisabledFeaturesCoexistence()Z
    .registers 2

    .line 365
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 366
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 368
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setKeyguardDisabledFeaturesCoexistence:Z

    return p0
.end method

.method public setMtePolicyCoexistence()Z
    .registers 2

    .line 373
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 374
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 376
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setMtePolicyCoexistence:Z

    return p0
.end method

.method public setPermissionGrantStateCoexistence()Z
    .registers 2

    .line 381
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 382
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 384
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->setPermissionGrantStateCoexistence:Z

    return p0
.end method

.method public splitCreateManagedProfileEnabled()Z
    .registers 2

    .line 389
    sget-boolean v0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 390
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->init()V

    .line 392
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/app/admin/flags/FeatureFlagsImpl;->splitCreateManagedProfileEnabled:Z

    return p0
.end method
