.class public final Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/media/audio/FeatureFlags;


# static fields
.field private static amscoAvailableApi:Z = false

.field private static assistantVolumeControl:Z = false

.field private static bleHearingAidDevice:Z = false

.field private static blePeripheralDevices:Z = false

.field private static btAudioDisconnectApi:Z = false

.field private static codecProvenanceApi:Z = false

.field private static concurrentAudioRecordBypassPermission:Z = false

.field private static dapInjectionStarveManagement:Z = false

.field private static deprecateStreamBtSco:Z = false

.field private static deviceVolumeApis:Z = false

.field private static dolbyAc4Level4EncodingApi:Z = false

.field private static enableMultichannelGroupDevice:Z = false

.field private static featureSpatialAudioHeadtrackingLowLatency:Z = false

.field private static focusExclusiveWithRecording:Z = false

.field private static focusFreezeTestApi:Z = false

.field private static foregroundAudioControl:Z = false

.field private static hardeningPermissionApi:Z = false

.field private static hardeningPermissionSpa:Z = false

.field private static iamfDefinitionsApi:Z = false

.field private static volatile isCached:Z = false

.field private static loudnessConfiguratorApi:Z = false

.field private static manageAssistantAudioPermission:Z = false

.field private static mutedByPortVolumeApi:Z = false

.field private static partialFlushForPcmOffload:Z = false

.field private static registerVolumeCallbackApiHardening:Z = false

.field private static ringtoneUserUriCheck:Z = false

.field private static ringtoneVibrationUtilsApi:Z = false

.field private static roForegroundAudioControl:Z = false

.field private static routedDeviceIds:Z = false

.field private static scoManagedByAudio:Z = false

.field private static sony360raMpegh3dFormat:Z = false

.field private static spatializerCapabilities:Z = false

.field private static speakerCleanupUsage:Z = false

.field private static speakerLayoutApi:Z = false

.field private static streamAssistantPublic:Z = false

.field private static supportPerPhoneAccountRingtone:Z = false

.field private static supportedDeviceTypesApi:Z = false

.field private static unifyAbsoluteVolumeManagement:Z = false

.field private static vibrationSoundUsage:Z = false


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

    .line 51
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.media.audio"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 52
    const-string v2, "amsco_available_api"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->amscoAvailableApi:Z

    .line 53
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const v4, 0x36ee81

    const/16 v5, 0x24

    if-lt v2, v5, :cond_29

    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v4, :cond_29

    move v6, v0

    goto :goto_2f

    :catch_23
    move-exception v1

    goto/16 :goto_1b0

    :catch_26
    move-exception v1

    goto/16 :goto_1b8

    :cond_29
    const-string v6, "assistant_volume_control"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_2f
    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->assistantVolumeControl:Z

    .line 54
    const-string v6, "ble_hearing_aid_device"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->bleHearingAidDevice:Z

    .line 55
    const-string v6, "ble_peripheral_devices"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->blePeripheralDevices:Z

    .line 56
    const-string v6, "bt_audio_disconnect_api"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->btAudioDisconnectApi:Z

    .line 57
    const-string v6, "codec_provenance_api"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->codecProvenanceApi:Z

    if-lt v2, v5, :cond_5b

    .line 58
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v4, :cond_5b

    move v6, v0

    goto :goto_61

    :cond_5b
    const-string v6, "concurrent_audio_record_bypass_permission"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_61
    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->concurrentAudioRecordBypassPermission:Z

    .line 59
    const-string v6, "dap_injection_starve_management"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->dapInjectionStarveManagement:Z

    if-lt v2, v5, :cond_6f

    move v6, v0

    goto :goto_75

    .line 60
    :cond_6f
    const-string v6, "deprecate_stream_bt_sco"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_75
    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->deprecateStreamBtSco:Z

    if-lt v2, v5, :cond_81

    .line 61
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v4, :cond_81

    move v6, v0

    goto :goto_87

    :cond_81
    const-string v6, "device_volume_apis"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_87
    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->deviceVolumeApis:Z

    .line 62
    const-string v6, "dolby_ac4_level4_encoding_api"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->dolbyAc4Level4EncodingApi:Z

    if-lt v2, v5, :cond_95

    move v6, v0

    goto :goto_9b

    .line 63
    :cond_95
    const-string v6, "enable_multichannel_group_device"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_9b
    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->enableMultichannelGroupDevice:Z

    if-lt v2, v5, :cond_a1

    move v6, v0

    goto :goto_a7

    .line 64
    :cond_a1
    const-string v6, "feature_spatial_audio_headtracking_low_latency"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_a7
    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->featureSpatialAudioHeadtrackingLowLatency:Z

    const/16 v6, 0x23

    if-lt v2, v6, :cond_af

    move v7, v0

    goto :goto_b5

    .line 65
    :cond_af
    const-string v7, "focus_exclusive_with_recording"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_b5
    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->focusExclusiveWithRecording:Z

    if-lt v2, v6, :cond_bb

    move v7, v0

    goto :goto_c1

    .line 66
    :cond_bb
    const-string v7, "focus_freeze_test_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_c1
    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->focusFreezeTestApi:Z

    .line 67
    const-string v7, "foreground_audio_control"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->foregroundAudioControl:Z

    .line 68
    const-string v7, "hardening_permission_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->hardeningPermissionApi:Z

    .line 69
    const-string v7, "hardening_permission_spa"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->hardeningPermissionSpa:Z

    if-lt v2, v5, :cond_df

    move v7, v0

    goto :goto_e5

    .line 70
    :cond_df
    const-string v7, "iamf_definitions_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_e5
    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->iamfDefinitionsApi:Z

    if-lt v2, v6, :cond_eb

    move v7, v0

    goto :goto_f1

    .line 71
    :cond_eb
    const-string v7, "loudness_configurator_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_f1
    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->loudnessConfiguratorApi:Z

    .line 72
    const-string v7, "manage_assistant_audio_permission"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->manageAssistantAudioPermission:Z

    if-lt v2, v5, :cond_105

    .line 73
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v4, :cond_105

    move v7, v0

    goto :goto_10b

    :cond_105
    const-string v7, "muted_by_port_volume_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_10b
    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->mutedByPortVolumeApi:Z

    .line 74
    const-string v7, "partial_flush_for_pcm_offload"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->partialFlushForPcmOffload:Z

    .line 75
    const-string v7, "register_volume_callback_api_hardening"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->registerVolumeCallbackApiHardening:Z

    .line 76
    const-string v7, "ringtone_user_uri_check"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->ringtoneUserUriCheck:Z

    .line 77
    const-string v7, "ringtone_vibration_utils_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->ringtoneVibrationUtilsApi:Z

    if-lt v2, v6, :cond_131

    move v7, v0

    goto :goto_137

    .line 78
    :cond_131
    const-string v7, "ro_foreground_audio_control"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_137
    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->roForegroundAudioControl:Z

    if-lt v2, v5, :cond_13d

    move v7, v0

    goto :goto_143

    .line 79
    :cond_13d
    const-string v7, "routed_device_ids"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_143
    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->routedDeviceIds:Z

    .line 80
    const-string v7, "sco_managed_by_audio"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->scoManagedByAudio:Z

    .line 81
    const-string v7, "sony_360ra_mpegh_3d_format"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->sony360raMpegh3dFormat:Z

    if-lt v2, v5, :cond_159

    move v7, v0

    goto :goto_15f

    .line 82
    :cond_159
    const-string v7, "spatializer_capabilities"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_15f
    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->spatializerCapabilities:Z

    if-lt v2, v5, :cond_165

    move v7, v0

    goto :goto_16b

    .line 83
    :cond_165
    const-string v7, "speaker_cleanup_usage"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_16b
    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->speakerCleanupUsage:Z

    if-lt v2, v5, :cond_171

    move v7, v0

    goto :goto_177

    .line 84
    :cond_171
    const-string v7, "speaker_layout_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_177
    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->speakerLayoutApi:Z

    .line 85
    const-string v7, "stream_assistant_public"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->streamAssistantPublic:Z

    if-lt v2, v6, :cond_185

    move v6, v0

    goto :goto_18b

    .line 86
    :cond_185
    const-string v6, "supported_device_types_api"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_18b
    sput-boolean v6, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->supportedDeviceTypesApi:Z

    if-lt v2, v5, :cond_197

    .line 87
    invoke-static {}, Lcom/android/permission/jarjar/android/app/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v2

    if-lt v2, v4, :cond_197

    move v2, v0

    goto :goto_19d

    :cond_197
    const-string v2, "unify_absolute_volume_management"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    :goto_19d
    sput-boolean v2, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->unifyAbsoluteVolumeManagement:Z

    .line 88
    const-string v2, "vibration_sound_usage"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->vibrationSoundUsage:Z

    .line 89
    const-string v2, "support_per_phone_account_ringtone"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->supportPerPhoneAccountRingtone:Z
    :try_end_1af
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1af} :catch_26
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_1af} :catch_23

    goto :goto_1bf

    .line 96
    :goto_1b0
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1bf

    .line 92
    :goto_1b8
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    :goto_1bf
    sput-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public amscoAvailableApi()Z
    .registers 2

    .line 103
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 104
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 106
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->amscoAvailableApi:Z

    return p0
.end method

.method public assistantVolumeControl()Z
    .registers 2

    .line 111
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 112
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 114
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->assistantVolumeControl:Z

    return p0
.end method

.method public bleHearingAidDevice()Z
    .registers 2

    .line 119
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 120
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 122
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->bleHearingAidDevice:Z

    return p0
.end method

.method public blePeripheralDevices()Z
    .registers 2

    .line 127
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 128
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 130
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->blePeripheralDevices:Z

    return p0
.end method

.method public btAudioDisconnectApi()Z
    .registers 2

    .line 135
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 136
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 138
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->btAudioDisconnectApi:Z

    return p0
.end method

.method public codecProvenanceApi()Z
    .registers 2

    .line 143
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 144
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 146
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->codecProvenanceApi:Z

    return p0
.end method

.method public concurrentAudioRecordBypassPermission()Z
    .registers 2

    .line 151
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 152
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 154
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->concurrentAudioRecordBypassPermission:Z

    return p0
.end method

.method public dapInjectionStarveManagement()Z
    .registers 2

    .line 159
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 160
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 162
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->dapInjectionStarveManagement:Z

    return p0
.end method

.method public deprecateStreamBtSco()Z
    .registers 2

    .line 167
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 168
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 170
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->deprecateStreamBtSco:Z

    return p0
.end method

.method public deviceVolumeApis()Z
    .registers 2

    .line 175
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 176
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 178
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->deviceVolumeApis:Z

    return p0
.end method

.method public dolbyAc4Level4EncodingApi()Z
    .registers 2

    .line 183
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 184
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 186
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->dolbyAc4Level4EncodingApi:Z

    return p0
.end method

.method public enableMultichannelGroupDevice()Z
    .registers 2

    .line 191
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 192
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 194
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->enableMultichannelGroupDevice:Z

    return p0
.end method

.method public featureSpatialAudioHeadtrackingLowLatency()Z
    .registers 2

    .line 199
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 200
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 202
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->featureSpatialAudioHeadtrackingLowLatency:Z

    return p0
.end method

.method public focusExclusiveWithRecording()Z
    .registers 2

    .line 207
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 208
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 210
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->focusExclusiveWithRecording:Z

    return p0
.end method

.method public focusFreezeTestApi()Z
    .registers 2

    .line 215
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 216
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 218
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->focusFreezeTestApi:Z

    return p0
.end method

.method public foregroundAudioControl()Z
    .registers 2

    .line 223
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 224
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 226
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->foregroundAudioControl:Z

    return p0
.end method

.method public hardeningPermissionApi()Z
    .registers 2

    .line 231
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 232
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 234
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->hardeningPermissionApi:Z

    return p0
.end method

.method public hardeningPermissionSpa()Z
    .registers 2

    .line 239
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 240
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 242
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->hardeningPermissionSpa:Z

    return p0
.end method

.method public iamfDefinitionsApi()Z
    .registers 2

    .line 247
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 248
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 250
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->iamfDefinitionsApi:Z

    return p0
.end method

.method public loudnessConfiguratorApi()Z
    .registers 2

    .line 255
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 256
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 258
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->loudnessConfiguratorApi:Z

    return p0
.end method

.method public manageAssistantAudioPermission()Z
    .registers 2

    .line 263
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 264
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 266
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->manageAssistantAudioPermission:Z

    return p0
.end method

.method public mutedByPortVolumeApi()Z
    .registers 2

    .line 271
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 272
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 274
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->mutedByPortVolumeApi:Z

    return p0
.end method

.method public partialFlushForPcmOffload()Z
    .registers 2

    .line 279
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 280
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 282
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->partialFlushForPcmOffload:Z

    return p0
.end method

.method public registerVolumeCallbackApiHardening()Z
    .registers 2

    .line 287
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 288
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 290
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->registerVolumeCallbackApiHardening:Z

    return p0
.end method

.method public ringtoneUserUriCheck()Z
    .registers 2

    .line 295
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 296
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 298
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->ringtoneUserUriCheck:Z

    return p0
.end method

.method public ringtoneVibrationUtilsApi()Z
    .registers 2

    .line 303
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 304
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 306
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->ringtoneVibrationUtilsApi:Z

    return p0
.end method

.method public roForegroundAudioControl()Z
    .registers 2

    .line 311
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 312
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 314
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->roForegroundAudioControl:Z

    return p0
.end method

.method public routedDeviceIds()Z
    .registers 2

    .line 319
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 320
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 322
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->routedDeviceIds:Z

    return p0
.end method

.method public scoManagedByAudio()Z
    .registers 2

    .line 327
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 328
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 330
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->scoManagedByAudio:Z

    return p0
.end method

.method public sony360raMpegh3dFormat()Z
    .registers 2

    .line 335
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 336
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 338
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->sony360raMpegh3dFormat:Z

    return p0
.end method

.method public spatializerCapabilities()Z
    .registers 2

    .line 343
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 344
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 346
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->spatializerCapabilities:Z

    return p0
.end method

.method public speakerCleanupUsage()Z
    .registers 2

    .line 351
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 352
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 354
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->speakerCleanupUsage:Z

    return p0
.end method

.method public speakerLayoutApi()Z
    .registers 2

    .line 359
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 360
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 362
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->speakerLayoutApi:Z

    return p0
.end method

.method public streamAssistantPublic()Z
    .registers 2

    .line 367
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 368
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 370
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->streamAssistantPublic:Z

    return p0
.end method

.method public supportPerPhoneAccountRingtone()Z
    .registers 2

    .line 375
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 376
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 378
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->supportPerPhoneAccountRingtone:Z

    return p0
.end method

.method public supportedDeviceTypesApi()Z
    .registers 2

    .line 383
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 384
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 386
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->supportedDeviceTypesApi:Z

    return p0
.end method

.method public unifyAbsoluteVolumeManagement()Z
    .registers 2

    .line 391
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 392
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 394
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->unifyAbsoluteVolumeManagement:Z

    return p0
.end method

.method public vibrationSoundUsage()Z
    .registers 2

    .line 399
    sget-boolean v0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 400
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->init()V

    .line 402
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/media/audio/FeatureFlagsImpl;->vibrationSoundUsage:Z

    return p0
.end method
