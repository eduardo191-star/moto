.class public final Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlags;


# static fields
.field private static a2dpCreateCodecTypeFromIdApi:Z = false

.field private static a2dpDisconnectReasonApi:Z = false

.field private static a2dpLdacApi:Z = false

.field private static a2dpLhdcApi:Z = false

.field private static addNewLocalDisconnectReason:Z = false

.field private static addProfileAsIntentExtra:Z = false

.field private static aicsApi:Z = false

.field private static allowSwitchingHidAndHogp:Z = false

.field private static apairing26q2PermissionImprovements:Z = false

.field private static autonomousRepairingInitiation:Z = false

.field private static bluetoothQualityReportV8:Z = false

.field private static channelSounding:Z = false

.field private static channelSounding25q2Apis:Z = false

.field private static deprecateConnectAudio:Z = false

.field private static directedAdvertisingApi:Z = false

.field private static enableGetBondStatus:Z = false

.field private static encryptionChangeBroadcast:Z = false

.field private static explicitUuidTransportApi:Z = false

.field private static gattConnSettings:Z = false

.field private static gattOffloadApi:Z = false

.field private static getSvcUuidsFromBleAdvData:Z = false

.field private static hciVendorSpecificExtension:Z = false

.field private static identityAddressTypeApi:Z = false

.field private static includePowerAndRssiInDistanceMeasurementResult:Z = false

.field private static volatile isCached:Z = false

.field private static keyMissingCountApi:Z = false

.field private static keyMissingPublic:Z = false

.field private static leSubrateApi:Z = false

.field private static leaudioAddOpusCodecType:Z = false

.field private static leaudioAddOpusHiResCodecTypeApi:Z = false

.field private static leaudioBroadcastApiGetLocalMetadata:Z = false

.field private static leaudioBroadcastApiManagePrimaryGroup:Z = false

.field private static leaudioBroadcastMonitorSourceSyncStatus:Z = false

.field private static leaudioBroadcastVolumeControlForConnectedDevices:Z = false

.field private static leaudioCodecIdSupport:Z = false

.field private static leaudioMonoLocationErrataApi:Z = false

.field private static leaudioMultipleVocsInstancesApi:Z = false

.field private static leaudioOverHdtPhyApi:Z = false

.field private static leaudioPeripheralFeature:Z = false

.field private static linkStatusApi:Z = false

.field private static maxAdvertisingPower:Z = false

.field private static metadataApiInactiveAudioDeviceUponConnection:Z = false

.field private static metadataApiMicrophoneForCallEnabled:Z = false

.field private static oppDevicePickerExtraIntentApis:Z = false

.field private static prioritizedInEarRouting:Z = false

.field private static providePairingAlgo:Z = false

.field private static reportVendorEventsFromAcl:Z = false

.field private static rssiScanFilter:Z = false

.field private static settingsCanControlHapPreset:Z = false

.field private static socketSettingsApi:Z = false

.field private static supportBluetoothQualityReportV6:Z = false

.field private static supportMetadataDeviceTypesApis:Z = false

.field private static supportPassiveScanning:Z = false

.field private static supportZoomedInIconMetadata:Z = false

.field private static unixFileSocketCreationFailure:Z = false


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

    .line 67
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "com.android.bluetooth.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 68
    const-string v2, "a2dp_create_codec_type_from_id_api"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->a2dpCreateCodecTypeFromIdApi:Z

    .line 69
    const-string v2, "a2dp_disconnect_reason_api"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->a2dpDisconnectReasonApi:Z

    .line 70
    const-string v2, "a2dp_ldac_api"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->a2dpLdacApi:Z

    .line 71
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const v4, 0x36ee81

    const/16 v5, 0x24

    if-lt v2, v5, :cond_39

    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v4, :cond_39

    move v6, v0

    goto :goto_3f

    :catch_33
    move-exception v1

    goto/16 :goto_294

    :catch_36
    move-exception v1

    goto/16 :goto_29c

    :cond_39
    const-string v6, "a2dp_lhdc_api"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_3f
    sput-boolean v6, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->a2dpLhdcApi:Z

    .line 72
    const-string v6, "add_new_local_disconnect_reason"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    sput-boolean v6, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->addNewLocalDisconnectReason:Z

    if-lt v2, v5, :cond_53

    .line 73
    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v6

    if-lt v6, v4, :cond_53

    move v6, v0

    goto :goto_59

    :cond_53
    const-string v6, "add_profile_as_intent_extra"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_59
    sput-boolean v6, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->addProfileAsIntentExtra:Z

    if-lt v2, v5, :cond_5f

    move v6, v0

    goto :goto_65

    .line 74
    :cond_5f
    const-string v6, "aics_api"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_65
    sput-boolean v6, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->aicsApi:Z

    const/16 v6, 0x23

    if-lt v2, v6, :cond_6d

    move v7, v0

    goto :goto_73

    .line 75
    :cond_6d
    const-string v7, "allow_switching_hid_and_hogp"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_73
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->allowSwitchingHidAndHogp:Z

    .line 76
    const-string v7, "apairing_26q2_permission_improvements"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->apairing26q2PermissionImprovements:Z

    .line 77
    const-string v7, "autonomous_repairing_initiation"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->autonomousRepairingInitiation:Z

    .line 78
    const-string v7, "bluetooth_quality_report_v8"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->bluetoothQualityReportV8:Z

    if-lt v2, v6, :cond_91

    move v7, v0

    goto :goto_97

    .line 79
    :cond_91
    const-string v7, "channel_sounding"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_97
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->channelSounding:Z

    if-lt v2, v5, :cond_9d

    move v7, v0

    goto :goto_a3

    .line 80
    :cond_9d
    const-string v7, "channel_sounding_25q2_apis"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_a3
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->channelSounding25q2Apis:Z

    .line 81
    const-string v7, "deprecate_connect_audio"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->deprecateConnectAudio:Z

    if-lt v2, v5, :cond_b1

    move v7, v0

    goto :goto_b7

    .line 82
    :cond_b1
    const-string v7, "directed_advertising_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_b7
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->directedAdvertisingApi:Z

    .line 83
    const-string v7, "enable_get_bond_status"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->enableGetBondStatus:Z

    if-lt v2, v5, :cond_c5

    move v7, v0

    goto :goto_cb

    .line 84
    :cond_c5
    const-string v7, "encryption_change_broadcast"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_cb
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->encryptionChangeBroadcast:Z

    .line 85
    const-string v7, "explicit_uuid_transport_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->explicitUuidTransportApi:Z

    .line 86
    const-string v7, "gatt_conn_settings"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->gattConnSettings:Z

    .line 87
    const-string v7, "gatt_offload_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->gattOffloadApi:Z

    if-lt v2, v5, :cond_ef

    .line 88
    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v4, :cond_ef

    move v7, v0

    goto :goto_f5

    :cond_ef
    const-string v7, "get_svc_uuids_from_ble_adv_data"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_f5
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->getSvcUuidsFromBleAdvData:Z

    if-lt v2, v5, :cond_fb

    move v7, v0

    goto :goto_101

    .line 89
    :cond_fb
    const-string v7, "hci_vendor_specific_extension"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_101
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->hciVendorSpecificExtension:Z

    if-lt v2, v5, :cond_107

    move v7, v0

    goto :goto_10d

    .line 90
    :cond_107
    const-string v7, "identity_address_type_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_10d
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->identityAddressTypeApi:Z

    .line 91
    const-string v7, "include_power_and_rssi_in_distance_measurement_result"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->includePowerAndRssiInDistanceMeasurementResult:Z

    if-lt v2, v5, :cond_121

    .line 92
    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v4, :cond_121

    move v7, v0

    goto :goto_127

    :cond_121
    const-string v7, "key_missing_count_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_127
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->keyMissingCountApi:Z

    if-lt v2, v5, :cond_12d

    move v7, v0

    goto :goto_133

    .line 93
    :cond_12d
    const-string v7, "key_missing_public"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_133
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->keyMissingPublic:Z

    if-lt v2, v5, :cond_13f

    .line 94
    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v4, :cond_13f

    move v7, v0

    goto :goto_145

    :cond_13f
    const-string v7, "le_subrate_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_145
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leSubrateApi:Z

    if-lt v2, v5, :cond_14b

    move v7, v0

    goto :goto_151

    .line 95
    :cond_14b
    const-string v7, "leaudio_add_opus_codec_type"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_151
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leaudioAddOpusCodecType:Z

    if-lt v2, v5, :cond_15d

    .line 96
    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v4, :cond_15d

    move v7, v0

    goto :goto_163

    :cond_15d
    const-string v7, "leaudio_add_opus_hi_res_codec_type_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_163
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leaudioAddOpusHiResCodecTypeApi:Z

    if-lt v2, v5, :cond_169

    move v7, v0

    goto :goto_16f

    .line 97
    :cond_169
    const-string v7, "leaudio_broadcast_api_get_local_metadata"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_16f
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leaudioBroadcastApiGetLocalMetadata:Z

    if-lt v2, v5, :cond_175

    move v7, v0

    goto :goto_17b

    .line 98
    :cond_175
    const-string v7, "leaudio_broadcast_api_manage_primary_group"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_17b
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leaudioBroadcastApiManagePrimaryGroup:Z

    if-lt v2, v6, :cond_181

    move v7, v0

    goto :goto_187

    .line 99
    :cond_181
    const-string v7, "leaudio_broadcast_monitor_source_sync_status"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_187
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leaudioBroadcastMonitorSourceSyncStatus:Z

    if-lt v2, v6, :cond_18d

    move v7, v0

    goto :goto_193

    .line 100
    :cond_18d
    const-string v7, "leaudio_broadcast_volume_control_for_connected_devices"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_193
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leaudioBroadcastVolumeControlForConnectedDevices:Z

    .line 101
    const-string v7, "leaudio_codec_id_support"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leaudioCodecIdSupport:Z

    if-lt v2, v5, :cond_1a1

    move v7, v0

    goto :goto_1a7

    .line 102
    :cond_1a1
    const-string v7, "leaudio_mono_location_errata_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1a7
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leaudioMonoLocationErrataApi:Z

    if-lt v2, v6, :cond_1ad

    move v7, v0

    goto :goto_1b3

    .line 103
    :cond_1ad
    const-string v7, "leaudio_multiple_vocs_instances_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1b3
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leaudioMultipleVocsInstancesApi:Z

    .line 104
    const-string v7, "leaudio_over_hdt_phy_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leaudioOverHdtPhyApi:Z

    .line 105
    const-string v7, "leaudio_peripheral_feature"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->leaudioPeripheralFeature:Z

    if-lt v2, v5, :cond_1cf

    .line 106
    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v4, :cond_1cf

    move v7, v0

    goto :goto_1d5

    :cond_1cf
    const-string v7, "link_status_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1d5
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->linkStatusApi:Z

    .line 107
    const-string v7, "max_advertising_power"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->maxAdvertisingPower:Z

    if-lt v2, v6, :cond_1e3

    move v7, v0

    goto :goto_1e9

    .line 108
    :cond_1e3
    const-string v7, "metadata_api_inactive_audio_device_upon_connection"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1e9
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->metadataApiInactiveAudioDeviceUponConnection:Z

    if-lt v2, v5, :cond_1ef

    move v7, v0

    goto :goto_1f5

    .line 109
    :cond_1ef
    const-string v7, "metadata_api_microphone_for_call_enabled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1f5
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->metadataApiMicrophoneForCallEnabled:Z

    .line 110
    const-string v7, "opp_device_picker_extra_intent_apis"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->oppDevicePickerExtraIntentApis:Z

    if-lt v2, v5, :cond_209

    .line 111
    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v4, :cond_209

    move v7, v0

    goto :goto_20f

    :cond_209
    const-string v7, "prioritized_in_ear_routing"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_20f
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->prioritizedInEarRouting:Z

    .line 112
    const-string v7, "provide_pairing_algo"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->providePairingAlgo:Z

    .line 113
    const-string v7, "report_vendor_events_from_acl"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->reportVendorEventsFromAcl:Z

    if-lt v2, v5, :cond_22b

    .line 114
    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v4, :cond_22b

    move v7, v0

    goto :goto_231

    :cond_22b
    const-string v7, "rssi_scan_filter"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_231
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->rssiScanFilter:Z

    if-lt v2, v6, :cond_237

    move v7, v0

    goto :goto_23d

    .line 115
    :cond_237
    const-string v7, "settings_can_control_hap_preset"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_23d
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->settingsCanControlHapPreset:Z

    if-lt v2, v5, :cond_243

    move v7, v0

    goto :goto_249

    .line 116
    :cond_243
    const-string v7, "socket_settings_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_249
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->socketSettingsApi:Z

    if-lt v2, v5, :cond_24f

    move v7, v0

    goto :goto_255

    .line 117
    :cond_24f
    const-string v7, "support_bluetooth_quality_report_v6"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_255
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->supportBluetoothQualityReportV6:Z

    if-lt v2, v5, :cond_25b

    move v7, v0

    goto :goto_261

    .line 118
    :cond_25b
    const-string v7, "support_metadata_device_types_apis"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_261
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->supportMetadataDeviceTypesApis:Z

    if-lt v2, v5, :cond_26d

    .line 119
    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v4, :cond_26d

    move v7, v0

    goto :goto_273

    :cond_26d
    const-string v7, "support_passive_scanning"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_273
    sput-boolean v7, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->supportPassiveScanning:Z

    if-lt v2, v5, :cond_27f

    .line 120
    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v5

    if-lt v5, v4, :cond_27f

    move v4, v0

    goto :goto_285

    :cond_27f
    const-string v4, "support_zoomed_in_icon_metadata"

    invoke-virtual {v1, v4, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v4

    :goto_285
    sput-boolean v4, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->supportZoomedInIconMetadata:Z

    if-lt v2, v6, :cond_28b

    move v1, v0

    goto :goto_291

    .line 121
    :cond_28b
    const-string v2, "unix_file_socket_creation_failure"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_291
    sput-boolean v1, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->unixFileSocketCreationFailure:Z
    :try_end_293
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_293} :catch_36
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_293} :catch_33

    goto :goto_2a3

    .line 128
    :goto_294
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a3

    .line 124
    :goto_29c
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    :goto_2a3
    sput-boolean v0, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public includePowerAndRssiInDistanceMeasurementResult()Z
    .registers 2

    .line 319
    sget-boolean v0, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 320
    invoke-direct {p0}, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->init()V

    .line 322
    :cond_7
    sget-boolean p0, Lcom/android/x/ranging/com/android/bluetooth/flags/FeatureFlagsImpl;->includePowerAndRssiInDistanceMeasurementResult:Z

    return p0
.end method
