.class public final Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Landroid/permission/jarjar/android/permission/flags/FeatureFlags;


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "FeatureFlagsImplExport"

.field private static blacklist accessLocalNetworkPermissionEnabled:Z

.field private static blacklist activeWatchFaceRoleEnabled:Z

.field private static blacklist allowHostPermissionDialogsOnVirtualDevices:Z

.field private static blacklist allowlistServiceEnabled:Z

.field private static blacklist appFunctionAccessApiEnabled:Z

.field private static blacklist appFunctionAccessUiEnabled:Z

.field private static blacklist assistSettingsPrivacyImprovementsEnabled:Z

.field private static blacklist checkOpOverloadApiEnabled:Z

.field private static blacklist contentRestrictionRoleEnabled:Z

.field private static blacklist deviceAwarePermissionApisEnabled:Z

.field private static blacklist deviceAwarePermissionsEnabled:Z

.field private static blacklist deviceIdInOpProxyInfoEnabled:Z

.field private static blacklist devicePolicyManagementRoleSplitCreateManagedProfileEnabled:Z

.field private static blacklist enableAiaiProxiedTextClassifiers:Z

.field private static blacklist enableAllSqliteAppopsAccesses:Z

.field private static blacklist enableOtpInTextClassifiers:Z

.field private static blacklist enableSqliteAppopsAccesses:Z

.field private static blacklist enableSystemSupervisionRoleBehavior:Z

.field private static blacklist enhancedConfirmationInCallApisEnabled:Z

.field private static blacklist enhancedConfirmationModeApisEnabled:Z

.field private static blacklist factoryResetPrepPermissionApis:Z

.field private static blacklist finePowerMonitorPermission:Z

.field private static blacklist getEmergencyRoleHolderApiEnabled:Z

.field private static blacklist grantReadBlockedNumbersToSystemUiIntelligence:Z

.field private static blacklist granularHealthPermissionsPhaseTwoEnabled:Z

.field private static blacklist healthConnectBackupRestorePermissionEnabled:Z

.field private static blacklist healthConnectProvideDeviceDataPermissionEnabled:Z

.field private static blacklist interactCellbroadcastPermissionEnabled:Z

.field private static volatile blacklist isCached:Z

.field private static blacklist locationButtonEnabled:Z

.field private static blacklist locationBypassPrivacyDashboardEnabled:Z

.field private static blacklist locationPermissionNewRadioButtonsEnabled:Z

.field private static blacklist manageDefaultNotesRolePackageEnabled:Z

.field private static blacklist newDefaultAppConfirmationDialogEnabled:Z

.field private static blacklist noteOpBatchingEnabled:Z

.field private static blacklist opEnableMobileDataByUser:Z

.field private static blacklist openSafetyCenterApis:Z

.field private static blacklist permissionRequestShortCircuitEnabled:Z

.field private static blacklist permissionTreeApisDeprecated:Z

.field private static blacklist ppdManifestEnabled:Z

.field private static blacklist ppdPurposeEnabled:Z

.field private static blacklist rangingPermissionEnabled:Z

.field private static blacklist rateLimitBatchedNoteOpAsyncCallbacksEnabled:Z

.field private static blacklist readMediaDocumentsPermissionEnabled:Z

.field private static blacklist replaceBodySensorPermissionEnabled:Z

.field private static blacklist restrictAssistStructureScreenContentEnabled:Z

.field private static blacklist retailDemoRoleEnabled:Z

.field private static blacklist sensitiveNotificationAppProtection:Z

.field private static blacklist setNextAttributionSource:Z

.field private static blacklist shouldRegisterAttributionSource:Z

.field private static blacklist shouldShowPermissionRationaleInContextEnabled:Z

.field private static blacklist skinTempOxygenSaturationHealthServicesPregrantEnabled:Z

.field private static blacklist supervisionRoleEnabled:Z

.field private static blacklist supervisionRolePermissionUpdateEnabled:Z

.field private static blacklist syncOnOpNotedApi:Z

.field private static blacklist systemServerRoleControllerEnabled:Z

.field private static blacklist systemVendorIntelligenceRoleEnabled:Z

.field private static blacklist textClassifierChoiceApiEnabled:Z

.field private static blacklist unknownCallPackageInstallBlockingEnabled:Z

.field private static blacklist unknownCallSettingBlockedLoggingEnabled:Z

.field private static blacklist updatableTextClassifierForOtpDetectionEnabled:Z

.field private static blacklist useLoopbackInterfacePermissionEnabled:Z

.field private static blacklist useProfileLabelsForDefaultAppSectionTitles:Z

.field private static blacklist voiceActivationPermissionApis:Z

.field private static blacklist walletRoleCrossUserEnabled:Z

.field private static blacklist walletRoleEnabled:Z

.field private static blacklist walletRoleIconPropertyEnabled:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 9
    const/4 v0, 0x0

    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    .line 11
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->accessLocalNetworkPermissionEnabled:Z

    .line 12
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->activeWatchFaceRoleEnabled:Z

    .line 13
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->allowHostPermissionDialogsOnVirtualDevices:Z

    .line 14
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->allowlistServiceEnabled:Z

    .line 15
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->appFunctionAccessApiEnabled:Z

    .line 16
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->appFunctionAccessUiEnabled:Z

    .line 17
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->assistSettingsPrivacyImprovementsEnabled:Z

    .line 18
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->checkOpOverloadApiEnabled:Z

    .line 19
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->contentRestrictionRoleEnabled:Z

    .line 20
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceAwarePermissionApisEnabled:Z

    .line 21
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceAwarePermissionsEnabled:Z

    .line 22
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceIdInOpProxyInfoEnabled:Z

    .line 23
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->devicePolicyManagementRoleSplitCreateManagedProfileEnabled:Z

    .line 24
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableAiaiProxiedTextClassifiers:Z

    .line 25
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableAllSqliteAppopsAccesses:Z

    .line 26
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableOtpInTextClassifiers:Z

    .line 27
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableSqliteAppopsAccesses:Z

    .line 28
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableSystemSupervisionRoleBehavior:Z

    .line 29
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enhancedConfirmationInCallApisEnabled:Z

    .line 30
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enhancedConfirmationModeApisEnabled:Z

    .line 31
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->factoryResetPrepPermissionApis:Z

    .line 32
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->finePowerMonitorPermission:Z

    .line 33
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->getEmergencyRoleHolderApiEnabled:Z

    .line 34
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->grantReadBlockedNumbersToSystemUiIntelligence:Z

    .line 35
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->granularHealthPermissionsPhaseTwoEnabled:Z

    .line 36
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->healthConnectBackupRestorePermissionEnabled:Z

    .line 37
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->healthConnectProvideDeviceDataPermissionEnabled:Z

    .line 38
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->interactCellbroadcastPermissionEnabled:Z

    .line 39
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationButtonEnabled:Z

    .line 40
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationBypassPrivacyDashboardEnabled:Z

    .line 41
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationPermissionNewRadioButtonsEnabled:Z

    .line 42
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->manageDefaultNotesRolePackageEnabled:Z

    .line 43
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->newDefaultAppConfirmationDialogEnabled:Z

    .line 44
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->noteOpBatchingEnabled:Z

    .line 45
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->opEnableMobileDataByUser:Z

    .line 46
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->openSafetyCenterApis:Z

    .line 47
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->permissionRequestShortCircuitEnabled:Z

    .line 48
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->permissionTreeApisDeprecated:Z

    .line 49
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->ppdManifestEnabled:Z

    .line 50
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->ppdPurposeEnabled:Z

    .line 51
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->rangingPermissionEnabled:Z

    .line 52
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->rateLimitBatchedNoteOpAsyncCallbacksEnabled:Z

    .line 53
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->readMediaDocumentsPermissionEnabled:Z

    .line 54
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->replaceBodySensorPermissionEnabled:Z

    .line 55
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->restrictAssistStructureScreenContentEnabled:Z

    .line 56
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->retailDemoRoleEnabled:Z

    .line 57
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->sensitiveNotificationAppProtection:Z

    .line 58
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->setNextAttributionSource:Z

    .line 59
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->shouldRegisterAttributionSource:Z

    .line 60
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->shouldShowPermissionRationaleInContextEnabled:Z

    .line 61
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->skinTempOxygenSaturationHealthServicesPregrantEnabled:Z

    .line 62
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->supervisionRoleEnabled:Z

    .line 63
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->supervisionRolePermissionUpdateEnabled:Z

    .line 64
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->syncOnOpNotedApi:Z

    .line 65
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->systemServerRoleControllerEnabled:Z

    .line 66
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->systemVendorIntelligenceRoleEnabled:Z

    .line 67
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->textClassifierChoiceApiEnabled:Z

    .line 68
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->unknownCallPackageInstallBlockingEnabled:Z

    .line 69
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->unknownCallSettingBlockedLoggingEnabled:Z

    .line 70
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->updatableTextClassifierForOtpDetectionEnabled:Z

    .line 71
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->useLoopbackInterfacePermissionEnabled:Z

    .line 72
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->useProfileLabelsForDefaultAppSectionTitles:Z

    .line 73
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->voiceActivationPermissionApis:Z

    .line 74
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleCrossUserEnabled:Z

    .line 75
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleEnabled:Z

    .line 76
    sput-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleIconPropertyEnabled:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist init()V
    .registers 9

    .line 79
    const-string v0, "FeatureFlagsImplExport"

    const/4 v1, 0x1

    :try_start_3
    const-string v2, "android.permission.flags"

    invoke-static {v2}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v2

    .line 80
    .local v2, "reader":Landroid/os/flagging/AconfigPackage;
    const-string v3, "access_local_network_permission_enabled"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->accessLocalNetworkPermissionEnabled:Z

    .line 81
    const-string v3, "use_loopback_interface_permission_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->useLoopbackInterfacePermissionEnabled:Z

    .line 82
    const-string v3, "granular_health_permissions_phase_two_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->granularHealthPermissionsPhaseTwoEnabled:Z

    .line 83
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x24

    if-lt v3, v5, :cond_2a

    move v3, v1

    goto :goto_30

    :cond_2a
    const-string v3, "replace_body_sensor_permission_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_30
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->replaceBodySensorPermissionEnabled:Z

    .line 84
    const-string v3, "skin_temp_oxygen_saturation_health_services_pregrant_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->skinTempOxygenSaturationHealthServicesPregrantEnabled:Z

    .line 85
    const-string v3, "content_restriction_role_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->contentRestrictionRoleEnabled:Z

    .line 86
    const-string v3, "device_policy_management_role_split_create_managed_profile_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->devicePolicyManagementRoleSplitCreateManagedProfileEnabled:Z

    .line 87
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_50

    move v3, v1

    goto :goto_56

    :cond_50
    const-string v3, "health_connect_backup_restore_permission_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_56
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->healthConnectBackupRestorePermissionEnabled:Z

    .line 88
    const-string v3, "health_connect_provide_device_data_permission_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->healthConnectProvideDeviceDataPermissionEnabled:Z

    .line 89
    const-string v3, "manage_default_notes_role_package_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->manageDefaultNotesRolePackageEnabled:Z

    .line 90
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_6e

    move v3, v1

    goto :goto_74

    :cond_6e
    const-string v3, "allow_host_permission_dialogs_on_virtual_devices"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_74
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->allowHostPermissionDialogsOnVirtualDevices:Z

    .line 91
    const-string v3, "allowlist_service_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->allowlistServiceEnabled:Z

    .line 92
    const-string v3, "app_function_access_api_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->appFunctionAccessApiEnabled:Z

    .line 93
    const-string v3, "app_function_access_ui_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->appFunctionAccessUiEnabled:Z

    .line 94
    const-string v3, "assist_settings_privacy_improvements_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->assistSettingsPrivacyImprovementsEnabled:Z

    .line 95
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_9c

    move v3, v1

    goto :goto_a2

    :cond_9c
    const-string v3, "check_op_overload_api_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_a2
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->checkOpOverloadApiEnabled:Z

    .line 96
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x23

    if-lt v3, v6, :cond_ac

    move v3, v1

    goto :goto_b2

    :cond_ac
    const-string v3, "device_aware_permission_apis_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_b2
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceAwarePermissionApisEnabled:Z

    .line 97
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_ba

    move v3, v1

    goto :goto_c0

    :cond_ba
    const-string v3, "device_aware_permissions_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_c0
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceAwarePermissionsEnabled:Z

    .line 98
    const-string v3, "device_id_in_op_proxy_info_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceIdInOpProxyInfoEnabled:Z

    .line 99
    const-string v3, "enable_aiai_proxied_text_classifiers"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableAiaiProxiedTextClassifiers:Z

    .line 100
    const-string v3, "enable_all_sqlite_appops_accesses"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableAllSqliteAppopsAccesses:Z

    .line 101
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_e0

    move v3, v1

    goto :goto_e6

    :cond_e0
    const-string v3, "enable_otp_in_text_classifiers"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_e6
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableOtpInTextClassifiers:Z

    .line 102
    const-string v3, "enable_sqlite_appops_accesses"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableSqliteAppopsAccesses:Z

    .line 103
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_f6

    move v3, v1

    goto :goto_fc

    :cond_f6
    const-string v3, "enhanced_confirmation_in_call_apis_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_fc
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enhancedConfirmationInCallApisEnabled:Z

    .line 104
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_104

    move v3, v1

    goto :goto_10a

    :cond_104
    const-string v3, "enhanced_confirmation_mode_apis_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_10a
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enhancedConfirmationModeApisEnabled:Z

    .line 105
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const v7, 0x36ee81

    if-lt v3, v5, :cond_11b

    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v7, :cond_11b

    move v3, v1

    goto :goto_121

    :cond_11b
    const-string v3, "fine_power_monitor_permission"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_121
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->finePowerMonitorPermission:Z

    .line 106
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_129

    move v3, v1

    goto :goto_12f

    :cond_129
    const-string v3, "get_emergency_role_holder_api_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_12f
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->getEmergencyRoleHolderApiEnabled:Z

    .line 107
    const-string v3, "grant_read_blocked_numbers_to_system_ui_intelligence"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->grantReadBlockedNumbersToSystemUiIntelligence:Z

    .line 108
    const-string v3, "location_button_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationButtonEnabled:Z

    .line 109
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_147

    move v3, v1

    goto :goto_14d

    :cond_147
    const-string v3, "location_bypass_privacy_dashboard_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_14d
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationBypassPrivacyDashboardEnabled:Z

    .line 110
    const-string v3, "location_permission_new_radio_buttons_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationPermissionNewRadioButtonsEnabled:Z

    .line 111
    const-string v3, "new_default_app_confirmation_dialog_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->newDefaultAppConfirmationDialogEnabled:Z

    .line 112
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_165

    move v3, v1

    goto :goto_16b

    :cond_165
    const-string v3, "note_op_batching_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_16b
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->noteOpBatchingEnabled:Z

    .line 113
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_173

    move v3, v1

    goto :goto_179

    :cond_173
    const-string v3, "op_enable_mobile_data_by_user"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_179
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->opEnableMobileDataByUser:Z

    .line 114
    const-string v3, "permission_request_short_circuit_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->permissionRequestShortCircuitEnabled:Z

    .line 115
    const-string v3, "permission_tree_apis_deprecated"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->permissionTreeApisDeprecated:Z

    .line 116
    const-string v3, "ppd_manifest_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->ppdManifestEnabled:Z

    .line 117
    const-string v3, "ppd_purpose_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->ppdPurposeEnabled:Z

    .line 118
    const-string v3, "rate_limit_batched_note_op_async_callbacks_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->rateLimitBatchedNoteOpAsyncCallbacksEnabled:Z

    .line 119
    const-string v3, "read_media_documents_permission_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->readMediaDocumentsPermissionEnabled:Z

    .line 120
    const-string v3, "restrict_assist_structure_screen_content_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->restrictAssistStructureScreenContentEnabled:Z

    .line 121
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_1b9

    move v3, v1

    goto :goto_1bf

    :cond_1b9
    const-string v3, "retail_demo_role_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_1bf
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->retailDemoRoleEnabled:Z

    .line 122
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_1c7

    move v3, v1

    goto :goto_1cd

    :cond_1c7
    const-string v3, "sensitive_notification_app_protection"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_1cd
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->sensitiveNotificationAppProtection:Z

    .line 123
    const-string v3, "set_next_attribution_source"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->setNextAttributionSource:Z

    .line 124
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_1dd

    move v3, v1

    goto :goto_1e3

    :cond_1dd
    const-string v3, "should_register_attribution_source"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_1e3
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->shouldRegisterAttributionSource:Z

    .line 125
    const-string v3, "should_show_permission_rationale_in_context_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->shouldShowPermissionRationaleInContextEnabled:Z

    .line 126
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_1f3

    move v3, v1

    goto :goto_1f9

    :cond_1f3
    const-string v3, "sync_on_op_noted_api"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_1f9
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->syncOnOpNotedApi:Z

    .line 127
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_201

    move v3, v1

    goto :goto_207

    :cond_201
    const-string v3, "system_server_role_controller_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_207
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->systemServerRoleControllerEnabled:Z

    .line 128
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_20f

    move v3, v1

    goto :goto_215

    :cond_20f
    const-string v3, "system_vendor_intelligence_role_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_215
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->systemVendorIntelligenceRoleEnabled:Z

    .line 129
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_21d

    move v3, v1

    goto :goto_223

    :cond_21d
    const-string v3, "text_classifier_choice_api_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_223
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->textClassifierChoiceApiEnabled:Z

    .line 130
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_22b

    move v3, v1

    goto :goto_231

    :cond_22b
    const-string v3, "unknown_call_package_install_blocking_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_231
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->unknownCallPackageInstallBlockingEnabled:Z

    .line 131
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_239

    move v3, v1

    goto :goto_23f

    :cond_239
    const-string v3, "unknown_call_setting_blocked_logging_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_23f
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->unknownCallSettingBlockedLoggingEnabled:Z

    .line 132
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_247

    move v3, v1

    goto :goto_24d

    :cond_247
    const-string v3, "updatable_text_classifier_for_otp_detection_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_24d
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->updatableTextClassifierForOtpDetectionEnabled:Z

    .line 133
    const-string v3, "voice_activation_permission_apis"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->voiceActivationPermissionApis:Z

    .line 134
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_25d

    move v3, v1

    goto :goto_263

    :cond_25d
    const-string v3, "use_profile_labels_for_default_app_section_titles"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_263
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->useProfileLabelsForDefaultAppSectionTitles:Z

    .line 135
    const-string v3, "open_safety_center_apis"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->openSafetyCenterApis:Z

    .line 136
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_279

    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v7, :cond_279

    move v3, v1

    goto :goto_27f

    :cond_279
    const-string v3, "enable_system_supervision_role_behavior"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_27f
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableSystemSupervisionRoleBehavior:Z

    .line 137
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_28d

    invoke-static {}, Landroid/permission/jarjar/android/permission/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v7, :cond_28d

    move v3, v1

    goto :goto_293

    :cond_28d
    const-string v3, "supervision_role_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_293
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->supervisionRoleEnabled:Z

    .line 138
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_29b

    move v3, v1

    goto :goto_2a1

    :cond_29b
    const-string v3, "supervision_role_permission_update_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_2a1
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->supervisionRolePermissionUpdateEnabled:Z

    .line 139
    const-string v3, "interact_cellbroadcast_permission_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->interactCellbroadcastPermissionEnabled:Z

    .line 140
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_2b1

    move v3, v1

    goto :goto_2b7

    :cond_2b1
    const-string v3, "ranging_permission_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_2b7
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->rangingPermissionEnabled:Z

    .line 141
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_2bf

    move v3, v1

    goto :goto_2c5

    :cond_2bf
    const-string v3, "factory_reset_prep_permission_apis"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_2c5
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->factoryResetPrepPermissionApis:Z

    .line 142
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_2cd

    move v3, v1

    goto :goto_2d3

    :cond_2cd
    const-string v3, "wallet_role_cross_user_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_2d3
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleCrossUserEnabled:Z

    .line 143
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_2db

    move v3, v1

    goto :goto_2e1

    :cond_2db
    const-string v3, "wallet_role_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_2e1
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleEnabled:Z

    .line 144
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v5, :cond_2e9

    move v3, v1

    goto :goto_2ef

    :cond_2e9
    const-string v3, "wallet_role_icon_property_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_2ef
    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleIconPropertyEnabled:Z

    .line 145
    const-string v3, "active_watch_face_role_enabled"

    invoke-virtual {v2, v3, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->activeWatchFaceRoleEnabled:Z
    :try_end_2f9
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_2f9} :catch_303
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_2f9} :catch_2fa

    .end local v2    # "reader":Landroid/os/flagging/AconfigPackage;
    goto :goto_30b

    .line 149
    :catch_2fa
    move-exception v2

    .line 152
    .local v2, "e":Ljava/lang/LinkageError;
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_30c

    .line 146
    .end local v2    # "e":Ljava/lang/LinkageError;
    :catch_303
    move-exception v2

    .line 148
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_30b
    nop

    .line 154
    :goto_30c
    sput-boolean v1, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    .line 155
    return-void
.end method


# virtual methods
.method public blacklist accessLocalNetworkPermissionEnabled()Z
    .registers 2

    .line 159
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 160
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 162
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->accessLocalNetworkPermissionEnabled:Z

    return v0
.end method

.method public blacklist activeWatchFaceRoleEnabled()Z
    .registers 2

    .line 167
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 168
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 170
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->activeWatchFaceRoleEnabled:Z

    return v0
.end method

.method public blacklist allowHostPermissionDialogsOnVirtualDevices()Z
    .registers 2

    .line 175
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 176
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 178
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->allowHostPermissionDialogsOnVirtualDevices:Z

    return v0
.end method

.method public blacklist allowlistServiceEnabled()Z
    .registers 2

    .line 183
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 184
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 186
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->allowlistServiceEnabled:Z

    return v0
.end method

.method public blacklist appFunctionAccessApiEnabled()Z
    .registers 2

    .line 191
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 192
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 194
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->appFunctionAccessApiEnabled:Z

    return v0
.end method

.method public blacklist appFunctionAccessUiEnabled()Z
    .registers 2

    .line 199
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 200
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 202
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->appFunctionAccessUiEnabled:Z

    return v0
.end method

.method public blacklist assistSettingsPrivacyImprovementsEnabled()Z
    .registers 2

    .line 207
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 208
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 210
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->assistSettingsPrivacyImprovementsEnabled:Z

    return v0
.end method

.method public blacklist checkOpOverloadApiEnabled()Z
    .registers 2

    .line 215
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 216
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 218
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->checkOpOverloadApiEnabled:Z

    return v0
.end method

.method public blacklist contentRestrictionRoleEnabled()Z
    .registers 2

    .line 223
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 224
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 226
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->contentRestrictionRoleEnabled:Z

    return v0
.end method

.method public blacklist deviceAwarePermissionApisEnabled()Z
    .registers 2

    .line 231
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 232
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 234
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceAwarePermissionApisEnabled:Z

    return v0
.end method

.method public blacklist deviceAwarePermissionsEnabled()Z
    .registers 2

    .line 239
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 240
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 242
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceAwarePermissionsEnabled:Z

    return v0
.end method

.method public blacklist deviceIdInOpProxyInfoEnabled()Z
    .registers 2

    .line 247
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 248
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 250
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->deviceIdInOpProxyInfoEnabled:Z

    return v0
.end method

.method public blacklist devicePolicyManagementRoleSplitCreateManagedProfileEnabled()Z
    .registers 2

    .line 255
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 256
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 258
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->devicePolicyManagementRoleSplitCreateManagedProfileEnabled:Z

    return v0
.end method

.method public blacklist enableAiaiProxiedTextClassifiers()Z
    .registers 2

    .line 263
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 264
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 266
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableAiaiProxiedTextClassifiers:Z

    return v0
.end method

.method public blacklist enableAllSqliteAppopsAccesses()Z
    .registers 2

    .line 271
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 272
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 274
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableAllSqliteAppopsAccesses:Z

    return v0
.end method

.method public blacklist enableOtpInTextClassifiers()Z
    .registers 2

    .line 279
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 280
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 282
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableOtpInTextClassifiers:Z

    return v0
.end method

.method public blacklist enableSqliteAppopsAccesses()Z
    .registers 2

    .line 287
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 288
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 290
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableSqliteAppopsAccesses:Z

    return v0
.end method

.method public blacklist enableSystemSupervisionRoleBehavior()Z
    .registers 2

    .line 295
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 296
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 298
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enableSystemSupervisionRoleBehavior:Z

    return v0
.end method

.method public blacklist enhancedConfirmationInCallApisEnabled()Z
    .registers 2

    .line 303
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 304
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 306
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enhancedConfirmationInCallApisEnabled:Z

    return v0
.end method

.method public blacklist enhancedConfirmationModeApisEnabled()Z
    .registers 2

    .line 311
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 312
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 314
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->enhancedConfirmationModeApisEnabled:Z

    return v0
.end method

.method public blacklist factoryResetPrepPermissionApis()Z
    .registers 2

    .line 319
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 320
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 322
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->factoryResetPrepPermissionApis:Z

    return v0
.end method

.method public blacklist finePowerMonitorPermission()Z
    .registers 2

    .line 327
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 328
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 330
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->finePowerMonitorPermission:Z

    return v0
.end method

.method public blacklist getEmergencyRoleHolderApiEnabled()Z
    .registers 2

    .line 335
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 336
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 338
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->getEmergencyRoleHolderApiEnabled:Z

    return v0
.end method

.method public blacklist grantReadBlockedNumbersToSystemUiIntelligence()Z
    .registers 2

    .line 343
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 344
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 346
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->grantReadBlockedNumbersToSystemUiIntelligence:Z

    return v0
.end method

.method public blacklist granularHealthPermissionsPhaseTwoEnabled()Z
    .registers 2

    .line 351
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 352
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 354
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->granularHealthPermissionsPhaseTwoEnabled:Z

    return v0
.end method

.method public blacklist healthConnectBackupRestorePermissionEnabled()Z
    .registers 2

    .line 359
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 360
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 362
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->healthConnectBackupRestorePermissionEnabled:Z

    return v0
.end method

.method public blacklist healthConnectProvideDeviceDataPermissionEnabled()Z
    .registers 2

    .line 367
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 368
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 370
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->healthConnectProvideDeviceDataPermissionEnabled:Z

    return v0
.end method

.method public blacklist interactCellbroadcastPermissionEnabled()Z
    .registers 2

    .line 375
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 376
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 378
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->interactCellbroadcastPermissionEnabled:Z

    return v0
.end method

.method public blacklist locationButtonEnabled()Z
    .registers 2

    .line 383
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 384
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 386
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationButtonEnabled:Z

    return v0
.end method

.method public blacklist locationBypassPrivacyDashboardEnabled()Z
    .registers 2

    .line 391
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 392
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 394
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationBypassPrivacyDashboardEnabled:Z

    return v0
.end method

.method public blacklist locationPermissionNewRadioButtonsEnabled()Z
    .registers 2

    .line 399
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 400
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 402
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->locationPermissionNewRadioButtonsEnabled:Z

    return v0
.end method

.method public blacklist manageDefaultNotesRolePackageEnabled()Z
    .registers 2

    .line 407
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 408
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 410
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->manageDefaultNotesRolePackageEnabled:Z

    return v0
.end method

.method public blacklist newDefaultAppConfirmationDialogEnabled()Z
    .registers 2

    .line 415
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 416
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 418
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->newDefaultAppConfirmationDialogEnabled:Z

    return v0
.end method

.method public blacklist noteOpBatchingEnabled()Z
    .registers 2

    .line 423
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 424
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 426
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->noteOpBatchingEnabled:Z

    return v0
.end method

.method public blacklist opEnableMobileDataByUser()Z
    .registers 2

    .line 431
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 432
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 434
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->opEnableMobileDataByUser:Z

    return v0
.end method

.method public blacklist openSafetyCenterApis()Z
    .registers 2

    .line 439
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 440
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 442
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->openSafetyCenterApis:Z

    return v0
.end method

.method public blacklist permissionRequestShortCircuitEnabled()Z
    .registers 2

    .line 447
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 448
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 450
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->permissionRequestShortCircuitEnabled:Z

    return v0
.end method

.method public blacklist permissionTreeApisDeprecated()Z
    .registers 2

    .line 455
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 456
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 458
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->permissionTreeApisDeprecated:Z

    return v0
.end method

.method public blacklist ppdManifestEnabled()Z
    .registers 2

    .line 463
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 464
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 466
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->ppdManifestEnabled:Z

    return v0
.end method

.method public blacklist ppdPurposeEnabled()Z
    .registers 2

    .line 471
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 472
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 474
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->ppdPurposeEnabled:Z

    return v0
.end method

.method public blacklist rangingPermissionEnabled()Z
    .registers 2

    .line 479
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 480
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 482
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->rangingPermissionEnabled:Z

    return v0
.end method

.method public blacklist rateLimitBatchedNoteOpAsyncCallbacksEnabled()Z
    .registers 2

    .line 487
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 488
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 490
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->rateLimitBatchedNoteOpAsyncCallbacksEnabled:Z

    return v0
.end method

.method public blacklist readMediaDocumentsPermissionEnabled()Z
    .registers 2

    .line 495
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 496
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 498
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->readMediaDocumentsPermissionEnabled:Z

    return v0
.end method

.method public blacklist replaceBodySensorPermissionEnabled()Z
    .registers 2

    .line 503
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 504
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 506
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->replaceBodySensorPermissionEnabled:Z

    return v0
.end method

.method public blacklist restrictAssistStructureScreenContentEnabled()Z
    .registers 2

    .line 511
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 512
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 514
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->restrictAssistStructureScreenContentEnabled:Z

    return v0
.end method

.method public blacklist retailDemoRoleEnabled()Z
    .registers 2

    .line 519
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 520
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 522
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->retailDemoRoleEnabled:Z

    return v0
.end method

.method public blacklist sensitiveNotificationAppProtection()Z
    .registers 2

    .line 527
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 528
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 530
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->sensitiveNotificationAppProtection:Z

    return v0
.end method

.method public blacklist setNextAttributionSource()Z
    .registers 2

    .line 535
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 536
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 538
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->setNextAttributionSource:Z

    return v0
.end method

.method public blacklist shouldRegisterAttributionSource()Z
    .registers 2

    .line 543
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 544
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 546
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->shouldRegisterAttributionSource:Z

    return v0
.end method

.method public blacklist shouldShowPermissionRationaleInContextEnabled()Z
    .registers 2

    .line 551
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 552
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 554
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->shouldShowPermissionRationaleInContextEnabled:Z

    return v0
.end method

.method public blacklist skinTempOxygenSaturationHealthServicesPregrantEnabled()Z
    .registers 2

    .line 559
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 560
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 562
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->skinTempOxygenSaturationHealthServicesPregrantEnabled:Z

    return v0
.end method

.method public blacklist supervisionRoleEnabled()Z
    .registers 2

    .line 567
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 568
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 570
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->supervisionRoleEnabled:Z

    return v0
.end method

.method public blacklist supervisionRolePermissionUpdateEnabled()Z
    .registers 2

    .line 575
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 576
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 578
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->supervisionRolePermissionUpdateEnabled:Z

    return v0
.end method

.method public blacklist syncOnOpNotedApi()Z
    .registers 2

    .line 583
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 584
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 586
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->syncOnOpNotedApi:Z

    return v0
.end method

.method public blacklist systemServerRoleControllerEnabled()Z
    .registers 2

    .line 591
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 592
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 594
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->systemServerRoleControllerEnabled:Z

    return v0
.end method

.method public blacklist systemVendorIntelligenceRoleEnabled()Z
    .registers 2

    .line 599
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 600
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 602
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->systemVendorIntelligenceRoleEnabled:Z

    return v0
.end method

.method public blacklist textClassifierChoiceApiEnabled()Z
    .registers 2

    .line 607
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 608
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 610
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->textClassifierChoiceApiEnabled:Z

    return v0
.end method

.method public blacklist unknownCallPackageInstallBlockingEnabled()Z
    .registers 2

    .line 615
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 616
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 618
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->unknownCallPackageInstallBlockingEnabled:Z

    return v0
.end method

.method public blacklist unknownCallSettingBlockedLoggingEnabled()Z
    .registers 2

    .line 623
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 624
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 626
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->unknownCallSettingBlockedLoggingEnabled:Z

    return v0
.end method

.method public blacklist updatableTextClassifierForOtpDetectionEnabled()Z
    .registers 2

    .line 631
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 632
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 634
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->updatableTextClassifierForOtpDetectionEnabled:Z

    return v0
.end method

.method public blacklist useLoopbackInterfacePermissionEnabled()Z
    .registers 2

    .line 639
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 640
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 642
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->useLoopbackInterfacePermissionEnabled:Z

    return v0
.end method

.method public blacklist useProfileLabelsForDefaultAppSectionTitles()Z
    .registers 2

    .line 647
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 648
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 650
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->useProfileLabelsForDefaultAppSectionTitles:Z

    return v0
.end method

.method public blacklist voiceActivationPermissionApis()Z
    .registers 2

    .line 655
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 656
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 658
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->voiceActivationPermissionApis:Z

    return v0
.end method

.method public blacklist walletRoleCrossUserEnabled()Z
    .registers 2

    .line 663
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 664
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 666
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleCrossUserEnabled:Z

    return v0
.end method

.method public blacklist walletRoleEnabled()Z
    .registers 2

    .line 671
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 672
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 674
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleEnabled:Z

    return v0
.end method

.method public blacklist walletRoleIconPropertyEnabled()Z
    .registers 2

    .line 679
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 680
    invoke-direct {p0}, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->init()V

    .line 682
    :cond_7
    sget-boolean v0, Landroid/permission/jarjar/android/permission/flags/FeatureFlagsImpl;->walletRoleIconPropertyEnabled:Z

    return v0
.end method
