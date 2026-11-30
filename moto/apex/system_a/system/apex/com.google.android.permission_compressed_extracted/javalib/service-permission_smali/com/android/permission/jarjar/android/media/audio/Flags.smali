.class public final Lcom/android/permission/jarjar/android/media/audio/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags; = null

.field public static final FLAG_AMSCO_AVAILABLE_API:Ljava/lang/String; = "android.media.audio.amsco_available_api"

.field public static final FLAG_ASSISTANT_VOLUME_CONTROL:Ljava/lang/String; = "android.media.audio.assistant_volume_control"

.field public static final FLAG_BLE_HEARING_AID_DEVICE:Ljava/lang/String; = "android.media.audio.ble_hearing_aid_device"

.field public static final FLAG_BLE_PERIPHERAL_DEVICES:Ljava/lang/String; = "android.media.audio.ble_peripheral_devices"

.field public static final FLAG_BT_AUDIO_DISCONNECT_API:Ljava/lang/String; = "android.media.audio.bt_audio_disconnect_api"

.field public static final FLAG_CODEC_PROVENANCE_API:Ljava/lang/String; = "android.media.audio.codec_provenance_api"

.field public static final FLAG_CONCURRENT_AUDIO_RECORD_BYPASS_PERMISSION:Ljava/lang/String; = "android.media.audio.concurrent_audio_record_bypass_permission"

.field public static final FLAG_DAP_INJECTION_STARVE_MANAGEMENT:Ljava/lang/String; = "android.media.audio.dap_injection_starve_management"

.field public static final FLAG_DEPRECATE_STREAM_BT_SCO:Ljava/lang/String; = "android.media.audio.deprecate_stream_bt_sco"

.field public static final FLAG_DEVICE_VOLUME_APIS:Ljava/lang/String; = "android.media.audio.device_volume_apis"

.field public static final FLAG_DOLBY_AC4_LEVEL4_ENCODING_API:Ljava/lang/String; = "android.media.audio.dolby_ac4_level4_encoding_api"

.field public static final FLAG_ENABLE_MULTICHANNEL_GROUP_DEVICE:Ljava/lang/String; = "android.media.audio.enable_multichannel_group_device"

.field public static final FLAG_FEATURE_SPATIAL_AUDIO_HEADTRACKING_LOW_LATENCY:Ljava/lang/String; = "android.media.audio.feature_spatial_audio_headtracking_low_latency"

.field public static final FLAG_FOCUS_EXCLUSIVE_WITH_RECORDING:Ljava/lang/String; = "android.media.audio.focus_exclusive_with_recording"

.field public static final FLAG_FOCUS_FREEZE_TEST_API:Ljava/lang/String; = "android.media.audio.focus_freeze_test_api"

.field public static final FLAG_FOREGROUND_AUDIO_CONTROL:Ljava/lang/String; = "android.media.audio.foreground_audio_control"

.field public static final FLAG_HARDENING_PERMISSION_API:Ljava/lang/String; = "android.media.audio.hardening_permission_api"

.field public static final FLAG_HARDENING_PERMISSION_SPA:Ljava/lang/String; = "android.media.audio.hardening_permission_spa"

.field public static final FLAG_IAMF_DEFINITIONS_API:Ljava/lang/String; = "android.media.audio.iamf_definitions_api"

.field public static final FLAG_LOUDNESS_CONFIGURATOR_API:Ljava/lang/String; = "android.media.audio.loudness_configurator_api"

.field public static final FLAG_MANAGE_ASSISTANT_AUDIO_PERMISSION:Ljava/lang/String; = "android.media.audio.manage_assistant_audio_permission"

.field public static final FLAG_MUTED_BY_PORT_VOLUME_API:Ljava/lang/String; = "android.media.audio.muted_by_port_volume_api"

.field public static final FLAG_PARTIAL_FLUSH_FOR_PCM_OFFLOAD:Ljava/lang/String; = "android.media.audio.partial_flush_for_pcm_offload"

.field public static final FLAG_REGISTER_VOLUME_CALLBACK_API_HARDENING:Ljava/lang/String; = "android.media.audio.register_volume_callback_api_hardening"

.field public static final FLAG_RINGTONE_USER_URI_CHECK:Ljava/lang/String; = "android.media.audio.ringtone_user_uri_check"

.field public static final FLAG_RINGTONE_VIBRATION_UTILS_API:Ljava/lang/String; = "android.media.audio.ringtone_vibration_utils_api"

.field public static final FLAG_ROUTED_DEVICE_IDS:Ljava/lang/String; = "android.media.audio.routed_device_ids"

.field public static final FLAG_RO_FOREGROUND_AUDIO_CONTROL:Ljava/lang/String; = "android.media.audio.ro_foreground_audio_control"

.field public static final FLAG_SCO_MANAGED_BY_AUDIO:Ljava/lang/String; = "android.media.audio.sco_managed_by_audio"

.field public static final FLAG_SONY_360RA_MPEGH_3D_FORMAT:Ljava/lang/String; = "android.media.audio.sony_360ra_mpegh_3d_format"

.field public static final FLAG_SPATIALIZER_CAPABILITIES:Ljava/lang/String; = "android.media.audio.spatializer_capabilities"

.field public static final FLAG_SPEAKER_CLEANUP_USAGE:Ljava/lang/String; = "android.media.audio.speaker_cleanup_usage"

.field public static final FLAG_SPEAKER_LAYOUT_API:Ljava/lang/String; = "android.media.audio.speaker_layout_api"

.field public static final FLAG_STREAM_ASSISTANT_PUBLIC:Ljava/lang/String; = "android.media.audio.stream_assistant_public"

.field public static final FLAG_SUPPORTED_DEVICE_TYPES_API:Ljava/lang/String; = "android.media.audio.supported_device_types_api"

.field public static final FLAG_SUPPORT_PER_PHONE_ACCOUNT_RINGTONE:Ljava/lang/String; = "android.media.audio.support_per_phone_account_ringtone"

.field public static final FLAG_UNIFY_ABSOLUTE_VOLUME_MANAGEMENT:Ljava/lang/String; = "android.media.audio.unify_absolute_volume_management"

.field public static final FLAG_VIBRATION_SOUND_USAGE:Ljava/lang/String; = "android.media.audio.vibration_sound_usage"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 290
    new-instance v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static amscoAvailableApi()Z
    .registers 1

    .line 85
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->amscoAvailableApi()Z

    move-result v0

    return v0
.end method

.method public static assistantVolumeControl()Z
    .registers 2

    .line 89
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 92
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->assistantVolumeControl()Z

    move-result v0

    return v0
.end method

.method public static bleHearingAidDevice()Z
    .registers 1

    .line 96
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->bleHearingAidDevice()Z

    move-result v0

    return v0
.end method

.method public static blePeripheralDevices()Z
    .registers 1

    .line 100
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->blePeripheralDevices()Z

    move-result v0

    return v0
.end method

.method public static btAudioDisconnectApi()Z
    .registers 1

    .line 104
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->btAudioDisconnectApi()Z

    move-result v0

    return v0
.end method

.method public static codecProvenanceApi()Z
    .registers 1

    .line 108
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->codecProvenanceApi()Z

    move-result v0

    return v0
.end method

.method public static concurrentAudioRecordBypassPermission()Z
    .registers 2

    .line 112
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 115
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->concurrentAudioRecordBypassPermission()Z

    move-result v0

    return v0
.end method

.method public static dapInjectionStarveManagement()Z
    .registers 1

    .line 119
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->dapInjectionStarveManagement()Z

    move-result v0

    return v0
.end method

.method public static deprecateStreamBtSco()Z
    .registers 2

    .line 123
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 126
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->deprecateStreamBtSco()Z

    move-result v0

    return v0
.end method

.method public static deviceVolumeApis()Z
    .registers 2

    .line 130
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 133
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->deviceVolumeApis()Z

    move-result v0

    return v0
.end method

.method public static dolbyAc4Level4EncodingApi()Z
    .registers 1

    .line 137
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->dolbyAc4Level4EncodingApi()Z

    move-result v0

    return v0
.end method

.method public static enableMultichannelGroupDevice()Z
    .registers 2

    .line 141
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 144
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->enableMultichannelGroupDevice()Z

    move-result v0

    return v0
.end method

.method public static featureSpatialAudioHeadtrackingLowLatency()Z
    .registers 2

    .line 148
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 151
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->featureSpatialAudioHeadtrackingLowLatency()Z

    move-result v0

    return v0
.end method

.method public static focusExclusiveWithRecording()Z
    .registers 2

    .line 155
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 158
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->focusExclusiveWithRecording()Z

    move-result v0

    return v0
.end method

.method public static focusFreezeTestApi()Z
    .registers 2

    .line 162
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 165
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->focusFreezeTestApi()Z

    move-result v0

    return v0
.end method

.method public static foregroundAudioControl()Z
    .registers 1

    .line 169
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->foregroundAudioControl()Z

    move-result v0

    return v0
.end method

.method public static hardeningPermissionApi()Z
    .registers 1

    .line 173
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->hardeningPermissionApi()Z

    move-result v0

    return v0
.end method

.method public static hardeningPermissionSpa()Z
    .registers 1

    .line 177
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->hardeningPermissionSpa()Z

    move-result v0

    return v0
.end method

.method public static iamfDefinitionsApi()Z
    .registers 2

    .line 181
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 184
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->iamfDefinitionsApi()Z

    move-result v0

    return v0
.end method

.method public static loudnessConfiguratorApi()Z
    .registers 2

    .line 188
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 191
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->loudnessConfiguratorApi()Z

    move-result v0

    return v0
.end method

.method public static manageAssistantAudioPermission()Z
    .registers 1

    .line 195
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->manageAssistantAudioPermission()Z

    move-result v0

    return v0
.end method

.method public static mutedByPortVolumeApi()Z
    .registers 2

    .line 199
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 202
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->mutedByPortVolumeApi()Z

    move-result v0

    return v0
.end method

.method public static partialFlushForPcmOffload()Z
    .registers 1

    .line 206
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->partialFlushForPcmOffload()Z

    move-result v0

    return v0
.end method

.method public static registerVolumeCallbackApiHardening()Z
    .registers 1

    .line 210
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->registerVolumeCallbackApiHardening()Z

    move-result v0

    return v0
.end method

.method public static ringtoneUserUriCheck()Z
    .registers 1

    .line 214
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->ringtoneUserUriCheck()Z

    move-result v0

    return v0
.end method

.method public static ringtoneVibrationUtilsApi()Z
    .registers 1

    .line 218
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->ringtoneVibrationUtilsApi()Z

    move-result v0

    return v0
.end method

.method public static roForegroundAudioControl()Z
    .registers 2

    .line 222
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 225
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->roForegroundAudioControl()Z

    move-result v0

    return v0
.end method

.method public static routedDeviceIds()Z
    .registers 2

    .line 229
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 232
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->routedDeviceIds()Z

    move-result v0

    return v0
.end method

.method public static scoManagedByAudio()Z
    .registers 1

    .line 236
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->scoManagedByAudio()Z

    move-result v0

    return v0
.end method

.method public static sony360raMpegh3dFormat()Z
    .registers 1

    .line 240
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->sony360raMpegh3dFormat()Z

    move-result v0

    return v0
.end method

.method public static spatializerCapabilities()Z
    .registers 2

    .line 244
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 247
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->spatializerCapabilities()Z

    move-result v0

    return v0
.end method

.method public static speakerCleanupUsage()Z
    .registers 2

    .line 251
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 254
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->speakerCleanupUsage()Z

    move-result v0

    return v0
.end method

.method public static speakerLayoutApi()Z
    .registers 2

    .line 258
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 261
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->speakerLayoutApi()Z

    move-result v0

    return v0
.end method

.method public static streamAssistantPublic()Z
    .registers 1

    .line 265
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->streamAssistantPublic()Z

    move-result v0

    return v0
.end method

.method public static supportPerPhoneAccountRingtone()Z
    .registers 1

    .line 269
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->supportPerPhoneAccountRingtone()Z

    move-result v0

    return v0
.end method

.method public static supportedDeviceTypesApi()Z
    .registers 2

    .line 273
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    .line 276
    :cond_8
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->supportedDeviceTypesApi()Z

    move-result v0

    return v0
.end method

.method public static unifyAbsoluteVolumeManagement()Z
    .registers 2

    .line 280
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    .line 283
    :cond_11
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->unifyAbsoluteVolumeManagement()Z

    move-result v0

    return v0
.end method

.method public static vibrationSoundUsage()Z
    .registers 1

    .line 287
    sget-object v0, Lcom/android/permission/jarjar/android/media/audio/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;->vibrationSoundUsage()Z

    move-result v0

    return v0
.end method
