.class public final Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/server/art/jarjar/android/os/FeatureFlags;


# static fields
.field private static adpfGpuReportActualWorkDuration:Z = false

.field private static adpfGraphicsPipeline:Z = false

.field private static adpfPreferPowerEfficiency:Z = false

.field private static allowConsentlessBugreportDelegatedConsent:Z = false

.field private static allowPrivateProfile:Z = false

.field private static allowThermalHalSkinForecast:Z = false

.field private static allowThermalHeadroomThresholds:Z = false

.field private static allowThermalThresholdsCallback:Z = false

.field private static androidOsBuildVanillaIceCream:Z = false

.field private static apiForBackportedFixes:Z = false

.field private static asyncTraceForTrack:Z = false

.field private static batteryPartStatusApi:Z = false

.field private static batterySaverSupportedCheckApi:Z = false

.field private static binderFrozenStateChangeCallback:Z = false

.field private static bluetoothBugreportMode:Z = false

.field private static cpuGpuHeadrooms:Z = false

.field private static enableHasBinders:Z = false

.field private static getPrivateSpaceSettings:Z = false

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

    .line 48
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.os"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 49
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
    sput-boolean v5, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->updateEngineApi:Z

    .line 50
    const-string v5, "battery_saver_supported_check_api"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->batterySaverSupportedCheckApi:Z

    const/16 v5, 0x23

    if-lt v2, v5, :cond_28

    move v6, v0

    goto :goto_2e

    .line 51
    :cond_28
    const-string v6, "remove_app_profiler_pss_collection"

    invoke-virtual {v1, v6, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_2e
    sput-boolean v6, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->removeAppProfilerPssCollection:Z

    const v6, 0x36ee81

    if-lt v2, v3, :cond_43

    .line 52
    invoke-static {}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_43

    move v7, v0

    goto :goto_49

    :catch_3d
    move-exception v1

    goto/16 :goto_1c6

    :catch_40
    move-exception v1

    goto/16 :goto_1ce

    :cond_43
    const-string v7, "bluetooth_bugreport_mode"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_49
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->bluetoothBugreportMode:Z

    .line 53
    const-string v7, "ordered_broadcast_multiple_permissions"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->orderedBroadcastMultiplePermissions:Z

    .line 54
    const-string v7, "android_os_build_vanilla_ice_cream"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->androidOsBuildVanillaIceCream:Z

    if-lt v2, v3, :cond_65

    .line 55
    invoke-static {}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_65

    move v7, v0

    goto :goto_6b

    :cond_65
    const-string v7, "allow_consentless_bugreport_delegated_consent"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_6b
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->allowConsentlessBugreportDelegatedConsent:Z

    if-lt v2, v5, :cond_71

    move v7, v0

    goto :goto_77

    .line 56
    :cond_71
    const-string v7, "security_state_service"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_77
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->securityStateService:Z

    if-lt v2, v5, :cond_7d

    move v7, v0

    goto :goto_83

    .line 57
    :cond_7d
    const-string v7, "adpf_gpu_report_actual_work_duration"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_83
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->adpfGpuReportActualWorkDuration:Z

    .line 58
    const-string v7, "adpf_graphics_pipeline"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->adpfGraphicsPipeline:Z

    if-lt v2, v5, :cond_91

    move v7, v0

    goto :goto_97

    .line 59
    :cond_91
    const-string v7, "adpf_prefer_power_efficiency"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_97
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->adpfPreferPowerEfficiency:Z

    .line 60
    const-string v7, "allow_thermal_hal_skin_forecast"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->allowThermalHalSkinForecast:Z

    if-lt v2, v5, :cond_a5

    move v7, v0

    goto :goto_ab

    .line 61
    :cond_a5
    const-string v7, "allow_thermal_headroom_thresholds"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_ab
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->allowThermalHeadroomThresholds:Z

    if-lt v2, v3, :cond_b1

    move v7, v0

    goto :goto_b7

    .line 62
    :cond_b1
    const-string v7, "allow_thermal_thresholds_callback"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_b7
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->allowThermalThresholdsCallback:Z

    if-lt v2, v3, :cond_bd

    move v7, v0

    goto :goto_c3

    .line 63
    :cond_bd
    const-string v7, "cpu_gpu_headrooms"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_c3
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->cpuGpuHeadrooms:Z

    if-lt v2, v3, :cond_cf

    .line 64
    invoke-static {}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_cf

    move v7, v0

    goto :goto_d5

    :cond_cf
    const-string v7, "api_for_backported_fixes"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_d5
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->apiForBackportedFixes:Z

    .line 65
    const-string v7, "async_trace_for_track"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->asyncTraceForTrack:Z

    if-lt v2, v5, :cond_e3

    move v7, v0

    goto :goto_e9

    .line 66
    :cond_e3
    const-string v7, "battery_part_status_api"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_e9
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->batteryPartStatusApi:Z

    if-lt v2, v5, :cond_ef

    move v7, v0

    goto :goto_f5

    .line 67
    :cond_ef
    const-string v7, "storage_lifetime_api"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_f5
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->storageLifetimeApi:Z

    if-lt v2, v5, :cond_fb

    move v7, v0

    goto :goto_101

    .line 68
    :cond_fb
    const-string v7, "allow_private_profile"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_101
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->allowPrivateProfile:Z

    if-lt v2, v3, :cond_107

    move v7, v0

    goto :goto_10d

    .line 69
    :cond_107
    const-string v7, "get_private_space_settings"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_10d
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->getPrivateSpaceSettings:Z

    if-lt v2, v3, :cond_113

    move v7, v0

    goto :goto_119

    .line 70
    :cond_113
    const-string v7, "binder_frozen_state_change_callback"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_119
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->binderFrozenStateChangeCallback:Z

    .line 71
    const-string v7, "enable_has_binders"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->enableHasBinders:Z

    if-lt v2, v3, :cond_12d

    .line 72
    invoke-static {}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_12d

    move v7, v0

    goto :goto_133

    :cond_12d
    const-string v7, "ipc_data_cache_module_adservices"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_133
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->ipcDataCacheModuleAdservices:Z

    if-lt v2, v3, :cond_13f

    .line 73
    invoke-static {}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_13f

    move v7, v0

    goto :goto_145

    :cond_13f
    const-string v7, "ipc_data_cache_testmode_apis"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_145
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->ipcDataCacheTestmodeApis:Z

    if-lt v2, v3, :cond_14b

    move v7, v0

    goto :goto_151

    .line 74
    :cond_14b
    const-string v7, "message_queue_testability"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_151
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->messageQueueTestability:Z

    if-lt v2, v3, :cond_157

    move v7, v0

    goto :goto_15d

    .line 75
    :cond_157
    const-string v7, "network_time_uses_shared_memory"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_15d
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->networkTimeUsesSharedMemory:Z

    if-lt v2, v3, :cond_169

    .line 76
    invoke-static {}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_169

    move v7, v0

    goto :goto_16f

    :cond_169
    const-string v7, "parcel_marshall_bytebuffer"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_16f
    sput-boolean v7, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->parcelMarshallBytebuffer:Z

    if-lt v2, v5, :cond_175

    move v5, v0

    goto :goto_17b

    .line 77
    :cond_175
    const-string v5, "telemetry_apis_framework_initialization"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_17b
    sput-boolean v5, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->telemetryApisFrameworkInitialization:Z

    .line 78
    const-string v5, "state_of_health_public"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->stateOfHealthPublic:Z

    .line 79
    const-string v5, "material_colors_10_2024"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->materialColors102024:Z

    .line 80
    const-string v5, "material_colors_2025_03"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->materialColors202503:Z

    if-lt v2, v3, :cond_19f

    .line 81
    invoke-static {}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v5

    if-lt v5, v6, :cond_19f

    move v5, v0

    goto :goto_1a5

    :cond_19f
    const-string v5, "material_motion_tokens"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_1a5
    sput-boolean v5, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->materialMotionTokens:Z

    if-lt v2, v3, :cond_1b1

    .line 82
    invoke-static {}, Lcom/android/server/art/ArtShellCommand$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v5

    if-lt v5, v6, :cond_1b1

    move v5, v0

    goto :goto_1b7

    :cond_1b1
    const-string v5, "material_shape_tokens"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_1b7
    sput-boolean v5, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->materialShapeTokens:Z

    if-lt v2, v3, :cond_1bd

    move v1, v0

    goto :goto_1c3

    .line 83
    :cond_1bd
    const-string v2, "mainline_vcn_platform_api"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_1c3
    sput-boolean v1, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->mainlineVcnPlatformApi:Z
    :try_end_1c5
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1c5} :catch_40
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_1c5} :catch_3d

    goto :goto_1d5

    .line 90
    :goto_1c6
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d5

    .line 86
    :goto_1ce
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    :goto_1d5
    sput-boolean v0, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public updateEngineApi()Z
    .registers 2

    .line 368
    sget-boolean v0, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 369
    invoke-direct {p0}, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->init()V

    .line 371
    :cond_7
    sget-boolean p0, Lcom/android/server/art/jarjar/android/os/FeatureFlagsImpl;->updateEngineApi:Z

    return p0
.end method
