.class public final Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/permission/flags/FeatureFlags;


# static fields
.field private static accessLocalNetworkPermissionEnabled:Z = false

.field private static activeWatchFaceRoleEnabled:Z = false

.field private static allowHostPermissionDialogsOnVirtualDevices:Z = false

.field private static allowlistServiceEnabled:Z = false

.field private static appFunctionAccessApiEnabled:Z = false

.field private static appFunctionAccessUiEnabled:Z = false

.field private static assistSettingsPrivacyImprovementsEnabled:Z = false

.field private static checkOpOverloadApiEnabled:Z = false

.field private static contentRestrictionRoleEnabled:Z = false

.field private static deviceAwarePermissionApisEnabled:Z = false

.field private static deviceAwarePermissionsEnabled:Z = false

.field private static deviceIdInOpProxyInfoEnabled:Z = false

.field private static devicePolicyManagementRoleSplitCreateManagedProfileEnabled:Z = false

.field private static enableAiaiProxiedTextClassifiers:Z = false

.field private static enableAllSqliteAppopsAccesses:Z = false

.field private static enableOtpInTextClassifiers:Z = false

.field private static enableSqliteAppopsAccesses:Z = false

.field private static enableSystemSupervisionRoleBehavior:Z = false

.field private static enhancedConfirmationInCallApisEnabled:Z = false

.field private static enhancedConfirmationModeApisEnabled:Z = false

.field private static factoryResetPrepPermissionApis:Z = false

.field private static finePowerMonitorPermission:Z = false

.field private static getEmergencyRoleHolderApiEnabled:Z = false

.field private static grantReadBlockedNumbersToSystemUiIntelligence:Z = false

.field private static granularHealthPermissionsPhaseTwoEnabled:Z = false

.field private static healthConnectBackupRestorePermissionEnabled:Z = false

.field private static healthConnectProvideDeviceDataPermissionEnabled:Z = false

.field private static interactCellbroadcastPermissionEnabled:Z = false

.field private static volatile isCached:Z = false

.field private static locationButtonEnabled:Z = false

.field private static locationBypassPrivacyDashboardEnabled:Z = false

.field private static locationPermissionNewRadioButtonsEnabled:Z = false

.field private static manageDefaultNotesRolePackageEnabled:Z = false

.field private static newDefaultAppConfirmationDialogEnabled:Z = false

.field private static noteOpBatchingEnabled:Z = false

.field private static opEnableMobileDataByUser:Z = false

.field private static openSafetyCenterApis:Z = false

.field private static permissionRequestShortCircuitEnabled:Z = false

.field private static permissionTreeApisDeprecated:Z = false

.field private static ppdManifestEnabled:Z = false

.field private static ppdPurposeEnabled:Z = false

.field private static rangingPermissionEnabled:Z = false

.field private static rateLimitBatchedNoteOpAsyncCallbacksEnabled:Z = false

.field private static readMediaDocumentsPermissionEnabled:Z = false

.field private static replaceBodySensorPermissionEnabled:Z = false

.field private static restrictAssistStructureScreenContentEnabled:Z = false

.field private static retailDemoRoleEnabled:Z = false

.field private static sensitiveNotificationAppProtection:Z = false

.field private static setNextAttributionSource:Z = false

.field private static shouldRegisterAttributionSource:Z = false

.field private static shouldShowPermissionRationaleInContextEnabled:Z = false

.field private static skinTempOxygenSaturationHealthServicesPregrantEnabled:Z = false

.field private static supervisionRoleEnabled:Z = false

.field private static supervisionRolePermissionUpdateEnabled:Z = false

.field private static syncOnOpNotedApi:Z = false

.field private static systemServerRoleControllerEnabled:Z = false

.field private static systemVendorIntelligenceRoleEnabled:Z = false

.field private static textClassifierChoiceApiEnabled:Z = false

.field private static unknownCallPackageInstallBlockingEnabled:Z = false

.field private static unknownCallSettingBlockedLoggingEnabled:Z = false

.field private static updatableTextClassifierForOtpDetectionEnabled:Z = false

.field private static useLoopbackInterfacePermissionEnabled:Z = false

.field private static useProfileLabelsForDefaultAppSectionTitles:Z = false

.field private static voiceActivationPermissionApis:Z = false

.field private static walletRoleCrossUserEnabled:Z = false

.field private static walletRoleEnabled:Z = false

.field private static walletRoleIconPropertyEnabled:Z = false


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
    .registers 9

    .line 79
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.permission.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 80
    const-string v2, "access_local_network_permission_enabled"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->accessLocalNetworkPermissionEnabled:Z

    .line 81
    const-string v2, "use_loopback_interface_permission_enabled"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->useLoopbackInterfacePermissionEnabled:Z

    .line 82
    const-string v2, "granular_health_permissions_phase_two_enabled"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->granularHealthPermissionsPhaseTwoEnabled:Z

    .line 83
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x24

    if-lt v2, v4, :cond_2a

    move v5, v0

    goto :goto_30

    :cond_2a
    const-string v5, "replace_body_sensor_permission_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_30
    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->replaceBodySensorPermissionEnabled:Z

    .line 84
    const-string v5, "skin_temp_oxygen_saturation_health_services_pregrant_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->skinTempOxygenSaturationHealthServicesPregrantEnabled:Z

    .line 85
    const-string v5, "content_restriction_role_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->contentRestrictionRoleEnabled:Z

    .line 86
    const-string v5, "device_policy_management_role_split_create_managed_profile_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->devicePolicyManagementRoleSplitCreateManagedProfileEnabled:Z

    if-lt v2, v4, :cond_4e

    move v5, v0

    goto :goto_54

    .line 87
    :cond_4e
    const-string v5, "health_connect_backup_restore_permission_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_54
    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->healthConnectBackupRestorePermissionEnabled:Z

    .line 88
    const-string v5, "health_connect_provide_device_data_permission_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->healthConnectProvideDeviceDataPermissionEnabled:Z

    .line 89
    const-string v5, "manage_default_notes_role_package_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->manageDefaultNotesRolePackageEnabled:Z

    if-lt v2, v4, :cond_6a

    move v5, v0

    goto :goto_70

    .line 90
    :cond_6a
    const-string v5, "allow_host_permission_dialogs_on_virtual_devices"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_70
    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->allowHostPermissionDialogsOnVirtualDevices:Z

    .line 91
    const-string v5, "allowlist_service_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->allowlistServiceEnabled:Z

    .line 92
    const-string v5, "app_function_access_api_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->appFunctionAccessApiEnabled:Z

    .line 93
    const-string v5, "app_function_access_ui_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->appFunctionAccessUiEnabled:Z

    .line 94
    const-string v5, "assist_settings_privacy_improvements_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->assistSettingsPrivacyImprovementsEnabled:Z

    if-lt v2, v4, :cond_96

    move v5, v0

    goto :goto_9c

    .line 95
    :cond_96
    const-string v5, "check_op_overload_api_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_9c
    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->checkOpOverloadApiEnabled:Z

    const/16 v5, 0x23

    if-lt v2, v5, :cond_a4

    move v6, v0

    goto :goto_aa

    .line 96
    :cond_a4
    const-string v6, "device_aware_permission_apis_enabled"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_aa
    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceAwarePermissionApisEnabled:Z

    if-lt v2, v5, :cond_b0

    move v6, v0

    goto :goto_b6

    .line 97
    :cond_b0
    const-string v6, "device_aware_permissions_enabled"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_b6
    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceAwarePermissionsEnabled:Z

    .line 98
    const-string v6, "device_id_in_op_proxy_info_enabled"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceIdInOpProxyInfoEnabled:Z

    .line 99
    const-string v6, "enable_aiai_proxied_text_classifiers"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableAiaiProxiedTextClassifiers:Z

    .line 100
    const-string v6, "enable_all_sqlite_appops_accesses"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableAllSqliteAppopsAccesses:Z

    if-lt v2, v4, :cond_d4

    move v6, v0

    goto :goto_da

    .line 101
    :cond_d4
    const-string v6, "enable_otp_in_text_classifiers"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_da
    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableOtpInTextClassifiers:Z

    .line 102
    const-string v6, "enable_sqlite_appops_accesses"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableSqliteAppopsAccesses:Z

    if-lt v2, v4, :cond_e8

    move v6, v0

    goto :goto_ee

    .line 103
    :cond_e8
    const-string v6, "enhanced_confirmation_in_call_apis_enabled"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_ee
    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enhancedConfirmationInCallApisEnabled:Z

    if-lt v2, v5, :cond_f4

    move v6, v0

    goto :goto_fa

    .line 104
    :cond_f4
    const-string v6, "enhanced_confirmation_mode_apis_enabled"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_fa
    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enhancedConfirmationModeApisEnabled:Z

    const v6, 0x36ee81

    if-lt v2, v4, :cond_10f

    .line 105
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_10f

    move v7, v0

    goto :goto_115

    :catch_109
    move-exception v1

    goto/16 :goto_2c0

    :catch_10c
    move-exception v1

    goto/16 :goto_2c8

    :cond_10f
    const-string v7, "fine_power_monitor_permission"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_115
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->finePowerMonitorPermission:Z

    if-lt v2, v5, :cond_11b

    move v7, v0

    goto :goto_121

    .line 106
    :cond_11b
    const-string v7, "get_emergency_role_holder_api_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_121
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->getEmergencyRoleHolderApiEnabled:Z

    .line 107
    const-string v7, "grant_read_blocked_numbers_to_system_ui_intelligence"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->grantReadBlockedNumbersToSystemUiIntelligence:Z

    .line 108
    const-string v7, "location_button_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationButtonEnabled:Z

    if-lt v2, v4, :cond_137

    move v7, v0

    goto :goto_13d

    .line 109
    :cond_137
    const-string v7, "location_bypass_privacy_dashboard_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_13d
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationBypassPrivacyDashboardEnabled:Z

    .line 110
    const-string v7, "location_permission_new_radio_buttons_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationPermissionNewRadioButtonsEnabled:Z

    .line 111
    const-string v7, "new_default_app_confirmation_dialog_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->newDefaultAppConfirmationDialogEnabled:Z

    if-lt v2, v4, :cond_153

    move v7, v0

    goto :goto_159

    .line 112
    :cond_153
    const-string v7, "note_op_batching_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_159
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->noteOpBatchingEnabled:Z

    if-lt v2, v5, :cond_15f

    move v7, v0

    goto :goto_165

    .line 113
    :cond_15f
    const-string v7, "op_enable_mobile_data_by_user"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_165
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->opEnableMobileDataByUser:Z

    .line 114
    const-string v7, "permission_request_short_circuit_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->permissionRequestShortCircuitEnabled:Z

    .line 115
    const-string v7, "permission_tree_apis_deprecated"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->permissionTreeApisDeprecated:Z

    .line 116
    const-string v7, "ppd_manifest_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->ppdManifestEnabled:Z

    .line 117
    const-string v7, "ppd_purpose_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->ppdPurposeEnabled:Z

    .line 118
    const-string v7, "rate_limit_batched_note_op_async_callbacks_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->rateLimitBatchedNoteOpAsyncCallbacksEnabled:Z

    .line 119
    const-string v7, "read_media_documents_permission_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->readMediaDocumentsPermissionEnabled:Z

    .line 120
    const-string v7, "restrict_assist_structure_screen_content_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->restrictAssistStructureScreenContentEnabled:Z

    if-lt v2, v5, :cond_1a3

    move v7, v0

    goto :goto_1a9

    .line 121
    :cond_1a3
    const-string v7, "retail_demo_role_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1a9
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->retailDemoRoleEnabled:Z

    if-lt v2, v5, :cond_1af

    move v7, v0

    goto :goto_1b5

    .line 122
    :cond_1af
    const-string v7, "sensitive_notification_app_protection"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1b5
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->sensitiveNotificationAppProtection:Z

    .line 123
    const-string v7, "set_next_attribution_source"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->setNextAttributionSource:Z

    if-lt v2, v5, :cond_1c3

    move v7, v0

    goto :goto_1c9

    .line 124
    :cond_1c3
    const-string v7, "should_register_attribution_source"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1c9
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->shouldRegisterAttributionSource:Z

    .line 125
    const-string v7, "should_show_permission_rationale_in_context_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->shouldShowPermissionRationaleInContextEnabled:Z

    if-lt v2, v4, :cond_1d7

    move v7, v0

    goto :goto_1dd

    .line 126
    :cond_1d7
    const-string v7, "sync_on_op_noted_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1dd
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->syncOnOpNotedApi:Z

    if-lt v2, v5, :cond_1e3

    move v7, v0

    goto :goto_1e9

    .line 127
    :cond_1e3
    const-string v7, "system_server_role_controller_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1e9
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->systemServerRoleControllerEnabled:Z

    if-lt v2, v4, :cond_1ef

    move v7, v0

    goto :goto_1f5

    .line 128
    :cond_1ef
    const-string v7, "system_vendor_intelligence_role_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1f5
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->systemVendorIntelligenceRoleEnabled:Z

    if-lt v2, v4, :cond_1fb

    move v7, v0

    goto :goto_201

    .line 129
    :cond_1fb
    const-string v7, "text_classifier_choice_api_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_201
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->textClassifierChoiceApiEnabled:Z

    if-lt v2, v4, :cond_207

    move v7, v0

    goto :goto_20d

    .line 130
    :cond_207
    const-string v7, "unknown_call_package_install_blocking_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_20d
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->unknownCallPackageInstallBlockingEnabled:Z

    if-lt v2, v4, :cond_213

    move v7, v0

    goto :goto_219

    .line 131
    :cond_213
    const-string v7, "unknown_call_setting_blocked_logging_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_219
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->unknownCallSettingBlockedLoggingEnabled:Z

    if-lt v2, v4, :cond_21f

    move v7, v0

    goto :goto_225

    .line 132
    :cond_21f
    const-string v7, "updatable_text_classifier_for_otp_detection_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_225
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->updatableTextClassifierForOtpDetectionEnabled:Z

    .line 133
    const-string v7, "voice_activation_permission_apis"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->voiceActivationPermissionApis:Z

    if-lt v2, v4, :cond_233

    move v7, v0

    goto :goto_239

    .line 134
    :cond_233
    const-string v7, "use_profile_labels_for_default_app_section_titles"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_239
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->useProfileLabelsForDefaultAppSectionTitles:Z

    .line 135
    const-string v7, "open_safety_center_apis"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->openSafetyCenterApis:Z

    if-lt v2, v4, :cond_24d

    .line 136
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_24d

    move v7, v0

    goto :goto_253

    :cond_24d
    const-string v7, "enable_system_supervision_role_behavior"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_253
    sput-boolean v7, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableSystemSupervisionRoleBehavior:Z

    if-lt v2, v4, :cond_25f

    .line 137
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_25f

    move v6, v0

    goto :goto_265

    :cond_25f
    const-string v6, "supervision_role_enabled"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_265
    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->supervisionRoleEnabled:Z

    if-lt v2, v4, :cond_26b

    move v6, v0

    goto :goto_271

    .line 138
    :cond_26b
    const-string v6, "supervision_role_permission_update_enabled"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_271
    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->supervisionRolePermissionUpdateEnabled:Z

    .line 139
    const-string v6, "interact_cellbroadcast_permission_enabled"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->interactCellbroadcastPermissionEnabled:Z

    if-lt v2, v4, :cond_27f

    move v6, v0

    goto :goto_285

    .line 140
    :cond_27f
    const-string v6, "ranging_permission_enabled"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_285
    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->rangingPermissionEnabled:Z

    if-lt v2, v5, :cond_28b

    move v6, v0

    goto :goto_291

    .line 141
    :cond_28b
    const-string v6, "factory_reset_prep_permission_apis"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_291
    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->factoryResetPrepPermissionApis:Z

    if-lt v2, v4, :cond_297

    move v6, v0

    goto :goto_29d

    .line 142
    :cond_297
    const-string v6, "wallet_role_cross_user_enabled"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_29d
    sput-boolean v6, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleCrossUserEnabled:Z

    if-lt v2, v5, :cond_2a3

    move v5, v0

    goto :goto_2a9

    .line 143
    :cond_2a3
    const-string v5, "wallet_role_enabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_2a9
    sput-boolean v5, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleEnabled:Z

    if-lt v2, v4, :cond_2af

    move v2, v0

    goto :goto_2b5

    .line 144
    :cond_2af
    const-string v2, "wallet_role_icon_property_enabled"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    :goto_2b5
    sput-boolean v2, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleIconPropertyEnabled:Z

    .line 145
    const-string v2, "active_watch_face_role_enabled"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->activeWatchFaceRoleEnabled:Z
    :try_end_2bf
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_2bf} :catch_10c
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_2bf} :catch_109

    goto :goto_2cf

    .line 152
    :goto_2c0
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2cf

    .line 148
    :goto_2c8
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    :goto_2cf
    sput-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public accessLocalNetworkPermissionEnabled()Z
    .registers 2

    .line 159
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 160
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 162
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->accessLocalNetworkPermissionEnabled:Z

    return p0
.end method

.method public activeWatchFaceRoleEnabled()Z
    .registers 2

    .line 167
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 168
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 170
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->activeWatchFaceRoleEnabled:Z

    return p0
.end method

.method public allowHostPermissionDialogsOnVirtualDevices()Z
    .registers 2

    .line 175
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 176
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 178
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->allowHostPermissionDialogsOnVirtualDevices:Z

    return p0
.end method

.method public allowlistServiceEnabled()Z
    .registers 2

    .line 183
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 184
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 186
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->allowlistServiceEnabled:Z

    return p0
.end method

.method public appFunctionAccessApiEnabled()Z
    .registers 2

    .line 191
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 192
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 194
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->appFunctionAccessApiEnabled:Z

    return p0
.end method

.method public appFunctionAccessUiEnabled()Z
    .registers 2

    .line 199
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 200
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 202
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->appFunctionAccessUiEnabled:Z

    return p0
.end method

.method public assistSettingsPrivacyImprovementsEnabled()Z
    .registers 2

    .line 207
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 208
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 210
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->assistSettingsPrivacyImprovementsEnabled:Z

    return p0
.end method

.method public checkOpOverloadApiEnabled()Z
    .registers 2

    .line 215
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 216
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 218
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->checkOpOverloadApiEnabled:Z

    return p0
.end method

.method public contentRestrictionRoleEnabled()Z
    .registers 2

    .line 223
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 224
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 226
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->contentRestrictionRoleEnabled:Z

    return p0
.end method

.method public deviceAwarePermissionApisEnabled()Z
    .registers 2

    .line 231
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 232
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 234
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceAwarePermissionApisEnabled:Z

    return p0
.end method

.method public deviceAwarePermissionsEnabled()Z
    .registers 2

    .line 239
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 240
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 242
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceAwarePermissionsEnabled:Z

    return p0
.end method

.method public deviceIdInOpProxyInfoEnabled()Z
    .registers 2

    .line 247
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 248
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 250
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceIdInOpProxyInfoEnabled:Z

    return p0
.end method

.method public devicePolicyManagementRoleSplitCreateManagedProfileEnabled()Z
    .registers 2

    .line 255
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 256
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 258
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->devicePolicyManagementRoleSplitCreateManagedProfileEnabled:Z

    return p0
.end method

.method public enableAiaiProxiedTextClassifiers()Z
    .registers 2

    .line 263
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 264
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 266
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableAiaiProxiedTextClassifiers:Z

    return p0
.end method

.method public enableAllSqliteAppopsAccesses()Z
    .registers 2

    .line 271
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 272
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 274
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableAllSqliteAppopsAccesses:Z

    return p0
.end method

.method public enableOtpInTextClassifiers()Z
    .registers 2

    .line 279
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 280
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 282
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableOtpInTextClassifiers:Z

    return p0
.end method

.method public enableSqliteAppopsAccesses()Z
    .registers 2

    .line 287
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 288
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 290
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableSqliteAppopsAccesses:Z

    return p0
.end method

.method public enableSystemSupervisionRoleBehavior()Z
    .registers 2

    .line 295
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 296
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 298
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableSystemSupervisionRoleBehavior:Z

    return p0
.end method

.method public enhancedConfirmationInCallApisEnabled()Z
    .registers 2

    .line 303
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 304
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 306
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enhancedConfirmationInCallApisEnabled:Z

    return p0
.end method

.method public enhancedConfirmationModeApisEnabled()Z
    .registers 2

    .line 311
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 312
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 314
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enhancedConfirmationModeApisEnabled:Z

    return p0
.end method

.method public factoryResetPrepPermissionApis()Z
    .registers 2

    .line 319
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 320
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 322
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->factoryResetPrepPermissionApis:Z

    return p0
.end method

.method public finePowerMonitorPermission()Z
    .registers 2

    .line 327
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 328
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 330
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->finePowerMonitorPermission:Z

    return p0
.end method

.method public getEmergencyRoleHolderApiEnabled()Z
    .registers 2

    .line 335
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 336
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 338
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->getEmergencyRoleHolderApiEnabled:Z

    return p0
.end method

.method public grantReadBlockedNumbersToSystemUiIntelligence()Z
    .registers 2

    .line 343
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 344
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 346
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->grantReadBlockedNumbersToSystemUiIntelligence:Z

    return p0
.end method

.method public granularHealthPermissionsPhaseTwoEnabled()Z
    .registers 2

    .line 351
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 352
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 354
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->granularHealthPermissionsPhaseTwoEnabled:Z

    return p0
.end method

.method public healthConnectBackupRestorePermissionEnabled()Z
    .registers 2

    .line 359
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 360
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 362
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->healthConnectBackupRestorePermissionEnabled:Z

    return p0
.end method

.method public healthConnectProvideDeviceDataPermissionEnabled()Z
    .registers 2

    .line 367
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 368
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 370
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->healthConnectProvideDeviceDataPermissionEnabled:Z

    return p0
.end method

.method public interactCellbroadcastPermissionEnabled()Z
    .registers 2

    .line 375
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 376
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 378
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->interactCellbroadcastPermissionEnabled:Z

    return p0
.end method

.method public locationButtonEnabled()Z
    .registers 2

    .line 383
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 384
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 386
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationButtonEnabled:Z

    return p0
.end method

.method public locationBypassPrivacyDashboardEnabled()Z
    .registers 2

    .line 391
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 392
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 394
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationBypassPrivacyDashboardEnabled:Z

    return p0
.end method

.method public locationPermissionNewRadioButtonsEnabled()Z
    .registers 2

    .line 399
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 400
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 402
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationPermissionNewRadioButtonsEnabled:Z

    return p0
.end method

.method public manageDefaultNotesRolePackageEnabled()Z
    .registers 2

    .line 407
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 408
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 410
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->manageDefaultNotesRolePackageEnabled:Z

    return p0
.end method

.method public newDefaultAppConfirmationDialogEnabled()Z
    .registers 2

    .line 415
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 416
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 418
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->newDefaultAppConfirmationDialogEnabled:Z

    return p0
.end method

.method public noteOpBatchingEnabled()Z
    .registers 2

    .line 423
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 424
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 426
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->noteOpBatchingEnabled:Z

    return p0
.end method

.method public opEnableMobileDataByUser()Z
    .registers 2

    .line 431
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 432
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 434
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->opEnableMobileDataByUser:Z

    return p0
.end method

.method public openSafetyCenterApis()Z
    .registers 2

    .line 439
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 440
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 442
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->openSafetyCenterApis:Z

    return p0
.end method

.method public permissionRequestShortCircuitEnabled()Z
    .registers 2

    .line 447
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 448
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 450
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->permissionRequestShortCircuitEnabled:Z

    return p0
.end method

.method public permissionTreeApisDeprecated()Z
    .registers 2

    .line 455
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 456
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 458
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->permissionTreeApisDeprecated:Z

    return p0
.end method

.method public ppdManifestEnabled()Z
    .registers 2

    .line 463
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 464
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 466
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->ppdManifestEnabled:Z

    return p0
.end method

.method public ppdPurposeEnabled()Z
    .registers 2

    .line 471
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 472
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 474
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->ppdPurposeEnabled:Z

    return p0
.end method

.method public rangingPermissionEnabled()Z
    .registers 2

    .line 479
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 480
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 482
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->rangingPermissionEnabled:Z

    return p0
.end method

.method public rateLimitBatchedNoteOpAsyncCallbacksEnabled()Z
    .registers 2

    .line 487
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 488
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 490
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->rateLimitBatchedNoteOpAsyncCallbacksEnabled:Z

    return p0
.end method

.method public readMediaDocumentsPermissionEnabled()Z
    .registers 2

    .line 495
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 496
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 498
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->readMediaDocumentsPermissionEnabled:Z

    return p0
.end method

.method public replaceBodySensorPermissionEnabled()Z
    .registers 2

    .line 503
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 504
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 506
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->replaceBodySensorPermissionEnabled:Z

    return p0
.end method

.method public restrictAssistStructureScreenContentEnabled()Z
    .registers 2

    .line 511
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 512
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 514
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->restrictAssistStructureScreenContentEnabled:Z

    return p0
.end method

.method public retailDemoRoleEnabled()Z
    .registers 2

    .line 519
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 520
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 522
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->retailDemoRoleEnabled:Z

    return p0
.end method

.method public sensitiveNotificationAppProtection()Z
    .registers 2

    .line 527
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 528
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 530
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->sensitiveNotificationAppProtection:Z

    return p0
.end method

.method public setNextAttributionSource()Z
    .registers 2

    .line 535
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 536
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 538
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->setNextAttributionSource:Z

    return p0
.end method

.method public shouldRegisterAttributionSource()Z
    .registers 2

    .line 543
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 544
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 546
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->shouldRegisterAttributionSource:Z

    return p0
.end method

.method public shouldShowPermissionRationaleInContextEnabled()Z
    .registers 2

    .line 551
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 552
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 554
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->shouldShowPermissionRationaleInContextEnabled:Z

    return p0
.end method

.method public skinTempOxygenSaturationHealthServicesPregrantEnabled()Z
    .registers 2

    .line 559
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 560
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 562
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->skinTempOxygenSaturationHealthServicesPregrantEnabled:Z

    return p0
.end method

.method public supervisionRoleEnabled()Z
    .registers 2

    .line 567
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 568
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 570
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->supervisionRoleEnabled:Z

    return p0
.end method

.method public supervisionRolePermissionUpdateEnabled()Z
    .registers 2

    .line 575
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 576
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 578
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->supervisionRolePermissionUpdateEnabled:Z

    return p0
.end method

.method public syncOnOpNotedApi()Z
    .registers 2

    .line 583
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 584
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 586
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->syncOnOpNotedApi:Z

    return p0
.end method

.method public systemServerRoleControllerEnabled()Z
    .registers 2

    .line 591
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 592
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 594
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->systemServerRoleControllerEnabled:Z

    return p0
.end method

.method public systemVendorIntelligenceRoleEnabled()Z
    .registers 2

    .line 599
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 600
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 602
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->systemVendorIntelligenceRoleEnabled:Z

    return p0
.end method

.method public textClassifierChoiceApiEnabled()Z
    .registers 2

    .line 607
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 608
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 610
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->textClassifierChoiceApiEnabled:Z

    return p0
.end method

.method public unknownCallPackageInstallBlockingEnabled()Z
    .registers 2

    .line 615
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 616
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 618
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->unknownCallPackageInstallBlockingEnabled:Z

    return p0
.end method

.method public unknownCallSettingBlockedLoggingEnabled()Z
    .registers 2

    .line 623
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 624
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 626
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->unknownCallSettingBlockedLoggingEnabled:Z

    return p0
.end method

.method public updatableTextClassifierForOtpDetectionEnabled()Z
    .registers 2

    .line 631
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 632
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 634
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->updatableTextClassifierForOtpDetectionEnabled:Z

    return p0
.end method

.method public useLoopbackInterfacePermissionEnabled()Z
    .registers 2

    .line 639
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 640
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 642
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->useLoopbackInterfacePermissionEnabled:Z

    return p0
.end method

.method public useProfileLabelsForDefaultAppSectionTitles()Z
    .registers 2

    .line 647
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 648
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 650
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->useProfileLabelsForDefaultAppSectionTitles:Z

    return p0
.end method

.method public voiceActivationPermissionApis()Z
    .registers 2

    .line 655
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 656
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 658
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->voiceActivationPermissionApis:Z

    return p0
.end method

.method public walletRoleCrossUserEnabled()Z
    .registers 2

    .line 663
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 664
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 666
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleCrossUserEnabled:Z

    return p0
.end method

.method public walletRoleEnabled()Z
    .registers 2

    .line 671
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 672
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 674
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleEnabled:Z

    return p0
.end method

.method public walletRoleIconPropertyEnabled()Z
    .registers 2

    .line 679
    sget-boolean v0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 680
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 682
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleIconPropertyEnabled:Z

    return p0
.end method
