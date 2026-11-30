.class public final Lcom/android/permission/jarjar/android/os/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags; = null

.field public static final FLAG_ADPF_GPU_REPORT_ACTUAL_WORK_DURATION:Ljava/lang/String; = "android.os.adpf_gpu_report_actual_work_duration"

.field public static final FLAG_ADPF_PREFER_POWER_EFFICIENCY:Ljava/lang/String; = "android.os.adpf_prefer_power_efficiency"

.field public static final FLAG_ALLOW_CONSENTLESS_BUGREPORT_DELEGATED_CONSENT:Ljava/lang/String; = "android.os.allow_consentless_bugreport_delegated_consent"

.field public static final FLAG_ALLOW_PRIVATE_PROFILE:Ljava/lang/String; = "android.os.allow_private_profile"

.field public static final FLAG_ALLOW_THERMAL_HAL_SKIN_FORECAST:Ljava/lang/String; = "android.os.allow_thermal_hal_skin_forecast"

.field public static final FLAG_ALLOW_THERMAL_HEADROOM_THRESHOLDS:Ljava/lang/String; = "android.os.allow_thermal_headroom_thresholds"

.field public static final FLAG_ALLOW_THERMAL_THRESHOLDS_CALLBACK:Ljava/lang/String; = "android.os.allow_thermal_thresholds_callback"

.field public static final FLAG_ANDROID_OS_BUILD_VANILLA_ICE_CREAM:Ljava/lang/String; = "android.os.android_os_build_vanilla_ice_cream"

.field public static final FLAG_API_FOR_BACKPORTED_FIXES:Ljava/lang/String; = "android.os.api_for_backported_fixes"

.field public static final FLAG_ASYNC_TRACE_FOR_TRACK:Ljava/lang/String; = "android.os.async_trace_for_track"

.field public static final FLAG_BATTERY_CHARGING_INFO_API:Ljava/lang/String; = "android.os.battery_charging_info_api"

.field public static final FLAG_BATTERY_PART_STATUS_API:Ljava/lang/String; = "android.os.battery_part_status_api"

.field public static final FLAG_BATTERY_SAVER_SUPPORTED_CHECK_API:Ljava/lang/String; = "android.os.battery_saver_supported_check_api"

.field public static final FLAG_BINDER_FROZEN_STATE_CHANGE_CALLBACK:Ljava/lang/String; = "android.os.binder_frozen_state_change_callback"

.field public static final FLAG_BLUETOOTH_BUGREPORT_MODE:Ljava/lang/String; = "android.os.bluetooth_bugreport_mode"

.field public static final FLAG_CPU_GPU_HEADROOMS:Ljava/lang/String; = "android.os.cpu_gpu_headrooms"

.field public static final FLAG_ENABLE_HAS_BINDERS:Ljava/lang/String; = "android.os.enable_has_binders"

.field public static final FLAG_GET_PRIVATE_SPACE_SETTINGS:Ljava/lang/String; = "android.os.get_private_space_settings"

.field public static final FLAG_INITIATE_BUGREPORT_AS_NON_ADMIN:Ljava/lang/String; = "android.os.initiate_bugreport_as_non_admin"

.field public static final FLAG_IPC_DATA_CACHE_MODULE_ADSERVICES:Ljava/lang/String; = "android.os.ipc_data_cache_module_adservices"

.field public static final FLAG_IPC_DATA_CACHE_TESTMODE_APIS:Ljava/lang/String; = "android.os.ipc_data_cache_testmode_apis"

.field public static final FLAG_MAINLINE_VCN_PLATFORM_API:Ljava/lang/String; = "android.os.mainline_vcn_platform_api"

.field public static final FLAG_MATERIAL_COLORS_10_2024:Ljava/lang/String; = "android.os.material_colors_10_2024"

.field public static final FLAG_MATERIAL_COLORS_2025_03:Ljava/lang/String; = "android.os.material_colors_2025_03"

.field public static final FLAG_MATERIAL_MOTION_TOKENS:Ljava/lang/String; = "android.os.material_motion_tokens"

.field public static final FLAG_MATERIAL_SHAPE_TOKENS:Ljava/lang/String; = "android.os.material_shape_tokens"

.field public static final FLAG_MESSAGE_QUEUE_TESTABILITY:Ljava/lang/String; = "android.os.message_queue_testability"

.field public static final FLAG_NETWORK_TIME_USES_SHARED_MEMORY:Ljava/lang/String; = "android.os.network_time_uses_shared_memory"

.field public static final FLAG_ORDERED_BROADCAST_MULTIPLE_PERMISSIONS:Ljava/lang/String; = "android.os.ordered_broadcast_multiple_permissions"

.field public static final FLAG_PARCEL_MARSHALL_BYTEBUFFER:Ljava/lang/String; = "android.os.parcel_marshall_bytebuffer"

.field public static final FLAG_REMOVE_APP_PROFILER_PSS_COLLECTION:Ljava/lang/String; = "android.os.remove_app_profiler_pss_collection"

.field public static final FLAG_SECURITY_STATE_SERVICE:Ljava/lang/String; = "android.os.security_state_service"

.field public static final FLAG_STATE_OF_HEALTH_PUBLIC:Ljava/lang/String; = "android.os.state_of_health_public"

.field public static final FLAG_STORAGE_LIFETIME_API:Ljava/lang/String; = "android.os.storage_lifetime_api"

.field public static final FLAG_STRONGBOX_PROPERTIES_API:Ljava/lang/String; = "android.os.strongbox_properties_api"

.field public static final FLAG_TELEMETRY_APIS_FRAMEWORK_INITIALIZATION:Ljava/lang/String; = "android.os.telemetry_apis_framework_initialization"

.field public static final FLAG_UPDATE_ENGINE_API:Ljava/lang/String; = "android.os.update_engine_api"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 305
    new-instance v0, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adpfGpuReportActualWorkDuration()Z
    .registers 2

    .line 83
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 86
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->adpfGpuReportActualWorkDuration()Z

    move-result v0

    return v0
.end method

.method public static adpfPreferPowerEfficiency()Z
    .registers 2

    .line 90
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 93
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->adpfPreferPowerEfficiency()Z

    move-result v0

    return v0
.end method

.method public static allowConsentlessBugreportDelegatedConsent()Z
    .registers 2

    .line 97
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 100
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->allowConsentlessBugreportDelegatedConsent()Z

    move-result v0

    return v0
.end method

.method public static allowPrivateProfile()Z
    .registers 2

    .line 104
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 107
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->allowPrivateProfile()Z

    move-result v0

    return v0
.end method

.method public static allowThermalHalSkinForecast()Z
    .registers 1

    .line 111
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->allowThermalHalSkinForecast()Z

    move-result v0

    return v0
.end method

.method public static allowThermalHeadroomThresholds()Z
    .registers 2

    .line 115
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 118
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->allowThermalHeadroomThresholds()Z

    move-result v0

    return v0
.end method

.method public static allowThermalThresholdsCallback()Z
    .registers 2

    .line 122
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 125
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->allowThermalThresholdsCallback()Z

    move-result v0

    return v0
.end method

.method public static androidOsBuildVanillaIceCream()Z
    .registers 1

    .line 129
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->androidOsBuildVanillaIceCream()Z

    move-result v0

    return v0
.end method

.method public static apiForBackportedFixes()Z
    .registers 2

    .line 133
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 136
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->apiForBackportedFixes()Z

    move-result v0

    return v0
.end method

.method public static asyncTraceForTrack()Z
    .registers 1

    .line 140
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->asyncTraceForTrack()Z

    move-result v0

    return v0
.end method

.method public static batteryChargingInfoApi()Z
    .registers 1

    .line 144
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->batteryChargingInfoApi()Z

    move-result v0

    return v0
.end method

.method public static batteryPartStatusApi()Z
    .registers 2

    .line 148
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 151
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->batteryPartStatusApi()Z

    move-result v0

    return v0
.end method

.method public static batterySaverSupportedCheckApi()Z
    .registers 1

    .line 155
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->batterySaverSupportedCheckApi()Z

    move-result v0

    return v0
.end method

.method public static binderFrozenStateChangeCallback()Z
    .registers 2

    .line 159
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 162
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->binderFrozenStateChangeCallback()Z

    move-result v0

    return v0
.end method

.method public static bluetoothBugreportMode()Z
    .registers 2

    .line 166
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 169
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->bluetoothBugreportMode()Z

    move-result v0

    return v0
.end method

.method public static cpuGpuHeadrooms()Z
    .registers 2

    .line 173
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 176
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->cpuGpuHeadrooms()Z

    move-result v0

    return v0
.end method

.method public static enableHasBinders()Z
    .registers 1

    .line 180
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->enableHasBinders()Z

    move-result v0

    return v0
.end method

.method public static getPrivateSpaceSettings()Z
    .registers 2

    .line 184
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 187
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->getPrivateSpaceSettings()Z

    move-result v0

    return v0
.end method

.method public static initiateBugreportAsNonAdmin()Z
    .registers 1

    .line 191
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->initiateBugreportAsNonAdmin()Z

    move-result v0

    return v0
.end method

.method public static ipcDataCacheModuleAdservices()Z
    .registers 2

    .line 195
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 198
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->ipcDataCacheModuleAdservices()Z

    move-result v0

    return v0
.end method

.method public static ipcDataCacheTestmodeApis()Z
    .registers 2

    .line 202
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 205
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->ipcDataCacheTestmodeApis()Z

    move-result v0

    return v0
.end method

.method public static mainlineVcnPlatformApi()Z
    .registers 2

    .line 209
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 212
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->mainlineVcnPlatformApi()Z

    move-result v0

    return v0
.end method

.method public static materialColors102024()Z
    .registers 1

    .line 216
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->materialColors102024()Z

    move-result v0

    return v0
.end method

.method public static materialColors202503()Z
    .registers 1

    .line 220
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->materialColors202503()Z

    move-result v0

    return v0
.end method

.method public static materialMotionTokens()Z
    .registers 2

    .line 224
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 227
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->materialMotionTokens()Z

    move-result v0

    return v0
.end method

.method public static materialShapeTokens()Z
    .registers 2

    .line 231
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 234
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->materialShapeTokens()Z

    move-result v0

    return v0
.end method

.method public static messageQueueTestability()Z
    .registers 2

    .line 238
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 241
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->messageQueueTestability()Z

    move-result v0

    return v0
.end method

.method public static networkTimeUsesSharedMemory()Z
    .registers 2

    .line 245
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 248
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->networkTimeUsesSharedMemory()Z

    move-result v0

    return v0
.end method

.method public static orderedBroadcastMultiplePermissions()Z
    .registers 1

    .line 252
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->orderedBroadcastMultiplePermissions()Z

    move-result v0

    return v0
.end method

.method public static parcelMarshallBytebuffer()Z
    .registers 2

    .line 256
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 259
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->parcelMarshallBytebuffer()Z

    move-result v0

    return v0
.end method

.method public static removeAppProfilerPssCollection()Z
    .registers 2

    .line 263
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 266
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->removeAppProfilerPssCollection()Z

    move-result v0

    return v0
.end method

.method public static securityStateService()Z
    .registers 2

    .line 270
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 273
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->securityStateService()Z

    move-result v0

    return v0
.end method

.method public static stateOfHealthPublic()Z
    .registers 1

    .line 277
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->stateOfHealthPublic()Z

    move-result v0

    return v0
.end method

.method public static storageLifetimeApi()Z
    .registers 2

    .line 281
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 284
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->storageLifetimeApi()Z

    move-result v0

    return v0
.end method

.method public static strongboxPropertiesApi()Z
    .registers 1

    .line 288
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->strongboxPropertiesApi()Z

    move-result v0

    return v0
.end method

.method public static telemetryApisFrameworkInitialization()Z
    .registers 2

    .line 292
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 295
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->telemetryApisFrameworkInitialization()Z

    move-result v0

    return v0
.end method

.method public static updateEngineApi()Z
    .registers 2

    .line 299
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 302
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/os/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/os/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/os/FeatureFlags;->updateEngineApi()Z

    move-result v0

    return v0
.end method
