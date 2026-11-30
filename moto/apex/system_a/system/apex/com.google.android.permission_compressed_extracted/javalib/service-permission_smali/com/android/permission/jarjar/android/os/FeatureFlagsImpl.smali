.class public final Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/os/FeatureFlags;


# static fields
.field private static adpfGpuReportActualWorkDuration:Z = false

.field private static adpfPreferPowerEfficiency:Z = false

.field private static allowConsentlessBugreportDelegatedConsent:Z = false

.field private static allowPrivateProfile:Z = false

.field private static allowThermalHalSkinForecast:Z = false

.field private static allowThermalHeadroomThresholds:Z = false

.field private static allowThermalThresholdsCallback:Z = false

.field private static androidOsBuildVanillaIceCream:Z = false

.field private static apiForBackportedFixes:Z = false

.field private static asyncTraceForTrack:Z = false

.field private static batteryChargingInfoApi:Z = false

.field private static batteryPartStatusApi:Z = false

.field private static batterySaverSupportedCheckApi:Z = false

.field private static binderFrozenStateChangeCallback:Z = false

.field private static bluetoothBugreportMode:Z = false

.field private static cpuGpuHeadrooms:Z = false

.field private static enableHasBinders:Z = false

.field private static getPrivateSpaceSettings:Z = false

.field private static initiateBugreportAsNonAdmin:Z = false

.field private static ipcDataCacheModuleAdservices:Z = false

.field private static ipcDataCacheTestmodeApis:Z = false

.field private static volatile isCached:Z = false

.field private static mainlineVcnPlatformApi:Z = false

.field private static materialColors102024:Z = false

.field private static materialColors202503:Z = false

.field private static materialMotionTokens:Z = false

.field private static materialShapeTokens:Z = false

.field private static messageQueueTestability:Z = false

.field private static networkTimeUsesSharedMemory:Z = false

.field private static orderedBroadcastMultiplePermissions:Z = false

.field private static parcelMarshallBytebuffer:Z = false

.field private static removeAppProfilerPssCollection:Z = false

.field private static securityStateService:Z = false

.field private static stateOfHealthPublic:Z = false

.field private static storageLifetimeApi:Z = false

.field private static strongboxPropertiesApi:Z = false

.field private static telemetryApisFrameworkInitialization:Z = false

.field private static updateEngineApi:Z = false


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

    .line 50
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.os"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 51
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x24

    const/4 v4, 0x0

    if-lt v2, v3, :cond_12

    move v5, v0

    goto :goto_18

    :cond_12
    const-string v5, "update_engine_api"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_18
    sput-boolean v5, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->updateEngineApi:Z

    .line 52
    const-string v5, "battery_saver_supported_check_api"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->batterySaverSupportedCheckApi:Z

    const/16 v5, 0x23

    if-lt v2, v5, :cond_28

    move v6, v0

    goto :goto_2e

    .line 53
    :cond_28
    const-string v6, "remove_app_profiler_pss_collection"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_2e
    sput-boolean v6, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->removeAppProfilerPssCollection:Z

    const v6, 0x36ee81

    if-lt v2, v3, :cond_43

    .line 54
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_43

    move v7, v0

    goto :goto_49

    :catch_3d
    move-exception v1

    goto/16 :goto_1d6

    :catch_40
    move-exception v1

    goto/16 :goto_1de

    :cond_43
    const-string v7, "bluetooth_bugreport_mode"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_49
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->bluetoothBugreportMode:Z

    .line 55
    const-string v7, "ordered_broadcast_multiple_permissions"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->orderedBroadcastMultiplePermissions:Z

    .line 56
    const-string v7, "android_os_build_vanilla_ice_cream"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->androidOsBuildVanillaIceCream:Z

    if-lt v2, v3, :cond_65

    .line 57
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_65

    move v7, v0

    goto :goto_6b

    :cond_65
    const-string v7, "allow_consentless_bugreport_delegated_consent"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_6b
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->allowConsentlessBugreportDelegatedConsent:Z

    if-lt v2, v5, :cond_71

    move v7, v0

    goto :goto_77

    .line 58
    :cond_71
    const-string v7, "security_state_service"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_77
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->securityStateService:Z

    .line 59
    const-string v7, "initiate_bugreport_as_non_admin"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->initiateBugreportAsNonAdmin:Z

    if-lt v2, v5, :cond_85

    move v7, v0

    goto :goto_8b

    .line 60
    :cond_85
    const-string v7, "adpf_gpu_report_actual_work_duration"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_8b
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->adpfGpuReportActualWorkDuration:Z

    if-lt v2, v5, :cond_91

    move v7, v0

    goto :goto_97

    .line 61
    :cond_91
    const-string v7, "adpf_prefer_power_efficiency"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_97
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->adpfPreferPowerEfficiency:Z

    .line 62
    const-string v7, "allow_thermal_hal_skin_forecast"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->allowThermalHalSkinForecast:Z

    if-lt v2, v5, :cond_a5

    move v7, v0

    goto :goto_ab

    .line 63
    :cond_a5
    const-string v7, "allow_thermal_headroom_thresholds"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_ab
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->allowThermalHeadroomThresholds:Z

    if-lt v2, v3, :cond_b1

    move v7, v0

    goto :goto_b7

    .line 64
    :cond_b1
    const-string v7, "allow_thermal_thresholds_callback"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_b7
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->allowThermalThresholdsCallback:Z

    if-lt v2, v3, :cond_bd

    move v7, v0

    goto :goto_c3

    .line 65
    :cond_bd
    const-string v7, "cpu_gpu_headrooms"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_c3
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->cpuGpuHeadrooms:Z

    .line 66
    const-string v7, "strongbox_properties_api"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->strongboxPropertiesApi:Z

    if-lt v2, v3, :cond_d7

    .line 67
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_d7

    move v7, v0

    goto :goto_dd

    :cond_d7
    const-string v7, "api_for_backported_fixes"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_dd
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->apiForBackportedFixes:Z

    .line 68
    const-string v7, "async_trace_for_track"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->asyncTraceForTrack:Z

    if-lt v2, v5, :cond_eb

    move v7, v0

    goto :goto_f1

    .line 69
    :cond_eb
    const-string v7, "battery_part_status_api"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_f1
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->batteryPartStatusApi:Z

    if-lt v2, v5, :cond_f7

    move v7, v0

    goto :goto_fd

    .line 70
    :cond_f7
    const-string v7, "storage_lifetime_api"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_fd
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->storageLifetimeApi:Z

    if-lt v2, v5, :cond_103

    move v7, v0

    goto :goto_109

    .line 71
    :cond_103
    const-string v7, "allow_private_profile"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_109
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->allowPrivateProfile:Z

    if-lt v2, v3, :cond_10f

    move v7, v0

    goto :goto_115

    .line 72
    :cond_10f
    const-string v7, "get_private_space_settings"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_115
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->getPrivateSpaceSettings:Z

    if-lt v2, v3, :cond_11b

    move v7, v0

    goto :goto_121

    .line 73
    :cond_11b
    const-string v7, "binder_frozen_state_change_callback"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_121
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->binderFrozenStateChangeCallback:Z

    .line 74
    const-string v7, "enable_has_binders"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->enableHasBinders:Z

    if-lt v2, v3, :cond_135

    .line 75
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_135

    move v7, v0

    goto :goto_13b

    :cond_135
    const-string v7, "ipc_data_cache_module_adservices"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_13b
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->ipcDataCacheModuleAdservices:Z

    if-lt v2, v3, :cond_147

    .line 76
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_147

    move v7, v0

    goto :goto_14d

    :cond_147
    const-string v7, "ipc_data_cache_testmode_apis"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_14d
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->ipcDataCacheTestmodeApis:Z

    if-lt v2, v3, :cond_153

    move v7, v0

    goto :goto_159

    .line 77
    :cond_153
    const-string v7, "message_queue_testability"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_159
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->messageQueueTestability:Z

    if-lt v2, v3, :cond_15f

    move v7, v0

    goto :goto_165

    .line 78
    :cond_15f
    const-string v7, "network_time_uses_shared_memory"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_165
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->networkTimeUsesSharedMemory:Z

    if-lt v2, v3, :cond_171

    .line 79
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_171

    move v7, v0

    goto :goto_177

    :cond_171
    const-string v7, "parcel_marshall_bytebuffer"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_177
    sput-boolean v7, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->parcelMarshallBytebuffer:Z

    if-lt v2, v5, :cond_17d

    move v5, v0

    goto :goto_183

    .line 80
    :cond_17d
    const-string v5, "telemetry_apis_framework_initialization"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_183
    sput-boolean v5, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->telemetryApisFrameworkInitialization:Z

    .line 81
    const-string v5, "battery_charging_info_api"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->batteryChargingInfoApi:Z

    .line 82
    const-string v5, "state_of_health_public"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->stateOfHealthPublic:Z

    .line 83
    const-string v5, "material_colors_10_2024"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->materialColors102024:Z

    .line 84
    const-string v5, "material_colors_2025_03"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->materialColors202503:Z

    if-lt v2, v3, :cond_1af

    .line 85
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v5

    if-lt v5, v6, :cond_1af

    move v5, v0

    goto :goto_1b5

    :cond_1af
    const-string v5, "material_motion_tokens"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_1b5
    sput-boolean v5, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->materialMotionTokens:Z

    if-lt v2, v3, :cond_1c1

    .line 86
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v5

    if-lt v5, v6, :cond_1c1

    move v5, v0

    goto :goto_1c7

    :cond_1c1
    const-string v5, "material_shape_tokens"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_1c7
    sput-boolean v5, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->materialShapeTokens:Z

    if-lt v2, v3, :cond_1cd

    move v1, v0

    goto :goto_1d3

    .line 87
    :cond_1cd
    const-string v2, "mainline_vcn_platform_api"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_1d3
    sput-boolean v1, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->mainlineVcnPlatformApi:Z
    :try_end_1d5
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1d5} :catch_40
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_1d5} :catch_3d

    goto :goto_1e5

    .line 94
    :goto_1d6
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1e5

    .line 90
    :goto_1de
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    :goto_1e5
    sput-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public adpfGpuReportActualWorkDuration()Z
    .registers 2

    .line 101
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 102
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 104
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->adpfGpuReportActualWorkDuration:Z

    return p0
.end method

.method public adpfPreferPowerEfficiency()Z
    .registers 2

    .line 109
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 110
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 112
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->adpfPreferPowerEfficiency:Z

    return p0
.end method

.method public allowConsentlessBugreportDelegatedConsent()Z
    .registers 2

    .line 117
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 118
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 120
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->allowConsentlessBugreportDelegatedConsent:Z

    return p0
.end method

.method public allowPrivateProfile()Z
    .registers 2

    .line 125
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 126
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 128
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->allowPrivateProfile:Z

    return p0
.end method

.method public allowThermalHalSkinForecast()Z
    .registers 2

    .line 133
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 134
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 136
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->allowThermalHalSkinForecast:Z

    return p0
.end method

.method public allowThermalHeadroomThresholds()Z
    .registers 2

    .line 141
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 142
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 144
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->allowThermalHeadroomThresholds:Z

    return p0
.end method

.method public allowThermalThresholdsCallback()Z
    .registers 2

    .line 149
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 150
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 152
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->allowThermalThresholdsCallback:Z

    return p0
.end method

.method public androidOsBuildVanillaIceCream()Z
    .registers 2

    .line 157
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 158
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 160
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->androidOsBuildVanillaIceCream:Z

    return p0
.end method

.method public apiForBackportedFixes()Z
    .registers 2

    .line 165
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 166
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 168
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->apiForBackportedFixes:Z

    return p0
.end method

.method public asyncTraceForTrack()Z
    .registers 2

    .line 173
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 174
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 176
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->asyncTraceForTrack:Z

    return p0
.end method

.method public batteryChargingInfoApi()Z
    .registers 2

    .line 181
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 182
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 184
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->batteryChargingInfoApi:Z

    return p0
.end method

.method public batteryPartStatusApi()Z
    .registers 2

    .line 189
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 190
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 192
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->batteryPartStatusApi:Z

    return p0
.end method

.method public batterySaverSupportedCheckApi()Z
    .registers 2

    .line 197
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 198
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 200
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->batterySaverSupportedCheckApi:Z

    return p0
.end method

.method public binderFrozenStateChangeCallback()Z
    .registers 2

    .line 205
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 206
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 208
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->binderFrozenStateChangeCallback:Z

    return p0
.end method

.method public bluetoothBugreportMode()Z
    .registers 2

    .line 213
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 214
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 216
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->bluetoothBugreportMode:Z

    return p0
.end method

.method public cpuGpuHeadrooms()Z
    .registers 2

    .line 221
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 222
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 224
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->cpuGpuHeadrooms:Z

    return p0
.end method

.method public enableHasBinders()Z
    .registers 2

    .line 229
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 230
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 232
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->enableHasBinders:Z

    return p0
.end method

.method public getPrivateSpaceSettings()Z
    .registers 2

    .line 237
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 238
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 240
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->getPrivateSpaceSettings:Z

    return p0
.end method

.method public initiateBugreportAsNonAdmin()Z
    .registers 2

    .line 245
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 246
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 248
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->initiateBugreportAsNonAdmin:Z

    return p0
.end method

.method public ipcDataCacheModuleAdservices()Z
    .registers 2

    .line 253
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 254
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 256
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->ipcDataCacheModuleAdservices:Z

    return p0
.end method

.method public ipcDataCacheTestmodeApis()Z
    .registers 2

    .line 261
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 262
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 264
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->ipcDataCacheTestmodeApis:Z

    return p0
.end method

.method public mainlineVcnPlatformApi()Z
    .registers 2

    .line 269
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 270
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 272
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->mainlineVcnPlatformApi:Z

    return p0
.end method

.method public materialColors102024()Z
    .registers 2

    .line 277
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 278
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 280
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->materialColors102024:Z

    return p0
.end method

.method public materialColors202503()Z
    .registers 2

    .line 285
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 286
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 288
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->materialColors202503:Z

    return p0
.end method

.method public materialMotionTokens()Z
    .registers 2

    .line 293
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 294
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 296
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->materialMotionTokens:Z

    return p0
.end method

.method public materialShapeTokens()Z
    .registers 2

    .line 301
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 302
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 304
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->materialShapeTokens:Z

    return p0
.end method

.method public messageQueueTestability()Z
    .registers 2

    .line 309
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 310
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 312
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->messageQueueTestability:Z

    return p0
.end method

.method public networkTimeUsesSharedMemory()Z
    .registers 2

    .line 317
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 318
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 320
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->networkTimeUsesSharedMemory:Z

    return p0
.end method

.method public orderedBroadcastMultiplePermissions()Z
    .registers 2

    .line 325
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 326
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 328
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->orderedBroadcastMultiplePermissions:Z

    return p0
.end method

.method public parcelMarshallBytebuffer()Z
    .registers 2

    .line 333
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 334
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 336
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->parcelMarshallBytebuffer:Z

    return p0
.end method

.method public removeAppProfilerPssCollection()Z
    .registers 2

    .line 341
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 342
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 344
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->removeAppProfilerPssCollection:Z

    return p0
.end method

.method public securityStateService()Z
    .registers 2

    .line 349
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 350
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 352
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->securityStateService:Z

    return p0
.end method

.method public stateOfHealthPublic()Z
    .registers 2

    .line 357
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 358
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 360
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->stateOfHealthPublic:Z

    return p0
.end method

.method public storageLifetimeApi()Z
    .registers 2

    .line 365
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 366
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 368
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->storageLifetimeApi:Z

    return p0
.end method

.method public strongboxPropertiesApi()Z
    .registers 2

    .line 373
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 374
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 376
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->strongboxPropertiesApi:Z

    return p0
.end method

.method public telemetryApisFrameworkInitialization()Z
    .registers 2

    .line 381
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 382
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 384
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->telemetryApisFrameworkInitialization:Z

    return p0
.end method

.method public updateEngineApi()Z
    .registers 2

    .line 389
    sget-boolean v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 390
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 392
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;->updateEngineApi:Z

    return p0
.end method
