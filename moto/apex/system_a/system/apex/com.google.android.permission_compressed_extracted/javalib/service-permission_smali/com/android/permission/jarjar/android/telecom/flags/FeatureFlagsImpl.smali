.class public final Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;


# static fields
.field private static callConnectedIndicatorPreference:Z = false

.field private static callDetailsGetAssociatedUserApi2:Z = false

.field private static callEndpointRequestedApi:Z = false

.field private static changeRttToAudio:Z = false

.field private static deprecateSelfManagedCs:Z = false

.field private static enableAudioProcessingUseCase:Z = false

.field private static explicitCallTransfer:Z = false

.field private static getLastKnownCellIdentity:Z = false

.field private static integratedCallLogsStage2:Z = false

.field private static volatile isCached:Z = false

.field private static isInExternalCall:Z = false

.field private static isUsingCrs:Z = false

.field private static isUsingUnidirectionalVideoService:Z = false

.field private static isUsingVideoRingback:Z = false

.field private static localVoicemail:Z = false

.field private static moveGetTtyModeToTelephonyManager:Z = false

.field private static multiPartyAnchorConf:Z = false

.field private static optOutPremiumNetwork:Z = false

.field private static phoneAccountChanged:Z = false

.field private static placeCallToAlternateNumber:Z = false

.field private static promoteExtraDoNotLogCallToSystemApi:Z = false

.field private static releaseIconAsApi:Z = false

.field private static remotelyHostedProperty:Z = false

.field private static sendOriginalNumberOnPlaceCall:Z = false

.field private static telecomMainlineApi:Z = false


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
    .registers 4

    .line 37
    const-string p0, "FeatureFlagsImplExport"

    :try_start_2
    const-string v0, "android.telecom.flags"

    invoke-static {v0}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v0

    .line 38
    const-string v1, "call_connected_indicator_preference"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->callConnectedIndicatorPreference:Z

    .line 39
    const-string v1, "call_details_get_associated_user_api2"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->callDetailsGetAssociatedUserApi2:Z

    .line 40
    const-string v1, "call_endpoint_requested_api"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->callEndpointRequestedApi:Z

    .line 41
    const-string v1, "change_rtt_to_audio"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->changeRttToAudio:Z

    .line 42
    const-string v1, "deprecate_self_managed_cs"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->deprecateSelfManagedCs:Z

    .line 43
    const-string v1, "enable_audio_processing_use_case"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->enableAudioProcessingUseCase:Z

    .line 44
    const-string v1, "explicit_call_transfer"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->explicitCallTransfer:Z

    .line 45
    const-string v1, "get_last_known_cell_identity"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->getLastKnownCellIdentity:Z

    .line 46
    const-string v1, "integrated_call_logs_stage2"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->integratedCallLogsStage2:Z

    .line 47
    const-string v1, "is_in_external_call"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isInExternalCall:Z

    .line 48
    const-string v1, "is_using_crs"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isUsingCrs:Z

    .line 49
    const-string v1, "is_using_unidirectional_video_service"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isUsingUnidirectionalVideoService:Z

    .line 50
    const-string v1, "is_using_video_ringback"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isUsingVideoRingback:Z

    .line 51
    const-string v1, "local_voicemail"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->localVoicemail:Z

    .line 52
    const-string v1, "move_get_tty_mode_to_telephony_manager"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->moveGetTtyModeToTelephonyManager:Z

    .line 53
    const-string v1, "multi_party_anchor_conf"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->multiPartyAnchorConf:Z

    .line 54
    const-string v1, "opt_out_premium_network"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->optOutPremiumNetwork:Z

    .line 55
    const-string v1, "phone_account_changed"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->phoneAccountChanged:Z

    .line 56
    const-string v1, "place_call_to_alternate_number"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->placeCallToAlternateNumber:Z

    .line 57
    const-string v1, "promote_extra_do_not_log_call_to_system_api"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->promoteExtraDoNotLogCallToSystemApi:Z

    .line 58
    const-string v1, "release_icon_as_api"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->releaseIconAsApi:Z

    .line 59
    const-string v1, "remotely_hosted_property"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->remotelyHostedProperty:Z

    .line 60
    const-string v1, "send_original_number_on_place_call"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->sendOriginalNumberOnPlaceCall:Z

    .line 61
    const-string v1, "telecom_mainline_api"

    invoke-virtual {v0, v1, v2}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->telecomMainlineApi:Z
    :try_end_c9
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_c9} :catch_cc
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_c9} :catch_ca

    goto :goto_dd

    :catch_ca
    move-exception v0

    goto :goto_ce

    :catch_cc
    move-exception v0

    goto :goto_d6

    .line 68
    :goto_ce
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_dd

    .line 64
    :goto_d6
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_dd
    const/4 p0, 0x1

    .line 70
    sput-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public callConnectedIndicatorPreference()Z
    .registers 2

    .line 75
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 76
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 78
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->callConnectedIndicatorPreference:Z

    return p0
.end method

.method public callDetailsGetAssociatedUserApi2()Z
    .registers 2

    .line 83
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 84
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 86
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->callDetailsGetAssociatedUserApi2:Z

    return p0
.end method

.method public callEndpointRequestedApi()Z
    .registers 2

    .line 91
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 92
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 94
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->callEndpointRequestedApi:Z

    return p0
.end method

.method public changeRttToAudio()Z
    .registers 2

    .line 99
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 100
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 102
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->changeRttToAudio:Z

    return p0
.end method

.method public deprecateSelfManagedCs()Z
    .registers 2

    .line 107
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 108
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 110
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->deprecateSelfManagedCs:Z

    return p0
.end method

.method public enableAudioProcessingUseCase()Z
    .registers 2

    .line 115
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 116
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 118
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->enableAudioProcessingUseCase:Z

    return p0
.end method

.method public explicitCallTransfer()Z
    .registers 2

    .line 123
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 124
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 126
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->explicitCallTransfer:Z

    return p0
.end method

.method public getLastKnownCellIdentity()Z
    .registers 2

    .line 131
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 132
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 134
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->getLastKnownCellIdentity:Z

    return p0
.end method

.method public integratedCallLogsStage2()Z
    .registers 2

    .line 139
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 140
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 142
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->integratedCallLogsStage2:Z

    return p0
.end method

.method public isInExternalCall()Z
    .registers 2

    .line 147
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 148
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 150
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isInExternalCall:Z

    return p0
.end method

.method public isUsingCrs()Z
    .registers 2

    .line 155
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 156
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 158
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isUsingCrs:Z

    return p0
.end method

.method public isUsingUnidirectionalVideoService()Z
    .registers 2

    .line 163
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 164
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 166
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isUsingUnidirectionalVideoService:Z

    return p0
.end method

.method public isUsingVideoRingback()Z
    .registers 2

    .line 171
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 172
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 174
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isUsingVideoRingback:Z

    return p0
.end method

.method public localVoicemail()Z
    .registers 2

    .line 179
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 180
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 182
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->localVoicemail:Z

    return p0
.end method

.method public moveGetTtyModeToTelephonyManager()Z
    .registers 2

    .line 187
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 188
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 190
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->moveGetTtyModeToTelephonyManager:Z

    return p0
.end method

.method public multiPartyAnchorConf()Z
    .registers 2

    .line 195
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 196
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 198
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->multiPartyAnchorConf:Z

    return p0
.end method

.method public optOutPremiumNetwork()Z
    .registers 2

    .line 203
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 204
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 206
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->optOutPremiumNetwork:Z

    return p0
.end method

.method public phoneAccountChanged()Z
    .registers 2

    .line 211
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 212
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 214
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->phoneAccountChanged:Z

    return p0
.end method

.method public placeCallToAlternateNumber()Z
    .registers 2

    .line 219
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 220
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 222
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->placeCallToAlternateNumber:Z

    return p0
.end method

.method public promoteExtraDoNotLogCallToSystemApi()Z
    .registers 2

    .line 227
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 228
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 230
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->promoteExtraDoNotLogCallToSystemApi:Z

    return p0
.end method

.method public releaseIconAsApi()Z
    .registers 2

    .line 235
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 236
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 238
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->releaseIconAsApi:Z

    return p0
.end method

.method public remotelyHostedProperty()Z
    .registers 2

    .line 243
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 244
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 246
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->remotelyHostedProperty:Z

    return p0
.end method

.method public sendOriginalNumberOnPlaceCall()Z
    .registers 2

    .line 251
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 252
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 254
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->sendOriginalNumberOnPlaceCall:Z

    return p0
.end method

.method public telecomMainlineApi()Z
    .registers 2

    .line 259
    sget-boolean v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 260
    invoke-direct {p0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->init()V

    .line 262
    :cond_7
    sget-boolean p0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;->telecomMainlineApi:Z

    return p0
.end method
