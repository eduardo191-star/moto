.class public final Lcom/android/permission/jarjar/android/telecom/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags; = null

.field public static final FLAG_CALL_CONNECTED_INDICATOR_PREFERENCE:Ljava/lang/String; = "android.telecom.flags.call_connected_indicator_preference"

.field public static final FLAG_CALL_DETAILS_GET_ASSOCIATED_USER_API2:Ljava/lang/String; = "android.telecom.flags.call_details_get_associated_user_api2"

.field public static final FLAG_CALL_ENDPOINT_REQUESTED_API:Ljava/lang/String; = "android.telecom.flags.call_endpoint_requested_api"

.field public static final FLAG_CHANGE_RTT_TO_AUDIO:Ljava/lang/String; = "android.telecom.flags.change_rtt_to_audio"

.field public static final FLAG_DEPRECATE_SELF_MANAGED_CS:Ljava/lang/String; = "android.telecom.flags.deprecate_self_managed_cs"

.field public static final FLAG_ENABLE_AUDIO_PROCESSING_USE_CASE:Ljava/lang/String; = "android.telecom.flags.enable_audio_processing_use_case"

.field public static final FLAG_EXPLICIT_CALL_TRANSFER:Ljava/lang/String; = "android.telecom.flags.explicit_call_transfer"

.field public static final FLAG_GET_LAST_KNOWN_CELL_IDENTITY:Ljava/lang/String; = "android.telecom.flags.get_last_known_cell_identity"

.field public static final FLAG_INTEGRATED_CALL_LOGS_STAGE2:Ljava/lang/String; = "android.telecom.flags.integrated_call_logs_stage2"

.field public static final FLAG_IS_IN_EXTERNAL_CALL:Ljava/lang/String; = "android.telecom.flags.is_in_external_call"

.field public static final FLAG_IS_USING_CRS:Ljava/lang/String; = "android.telecom.flags.is_using_crs"

.field public static final FLAG_IS_USING_UNIDIRECTIONAL_VIDEO_SERVICE:Ljava/lang/String; = "android.telecom.flags.is_using_unidirectional_video_service"

.field public static final FLAG_IS_USING_VIDEO_RINGBACK:Ljava/lang/String; = "android.telecom.flags.is_using_video_ringback"

.field public static final FLAG_LOCAL_VOICEMAIL:Ljava/lang/String; = "android.telecom.flags.local_voicemail"

.field public static final FLAG_MOVE_GET_TTY_MODE_TO_TELEPHONY_MANAGER:Ljava/lang/String; = "android.telecom.flags.move_get_tty_mode_to_telephony_manager"

.field public static final FLAG_MULTI_PARTY_ANCHOR_CONF:Ljava/lang/String; = "android.telecom.flags.multi_party_anchor_conf"

.field public static final FLAG_OPT_OUT_PREMIUM_NETWORK:Ljava/lang/String; = "android.telecom.flags.opt_out_premium_network"

.field public static final FLAG_PHONE_ACCOUNT_CHANGED:Ljava/lang/String; = "android.telecom.flags.phone_account_changed"

.field public static final FLAG_PLACE_CALL_TO_ALTERNATE_NUMBER:Ljava/lang/String; = "android.telecom.flags.place_call_to_alternate_number"

.field public static final FLAG_PROMOTE_EXTRA_DO_NOT_LOG_CALL_TO_SYSTEM_API:Ljava/lang/String; = "android.telecom.flags.promote_extra_do_not_log_call_to_system_api"

.field public static final FLAG_RELEASE_ICON_AS_API:Ljava/lang/String; = "android.telecom.flags.release_icon_as_api"

.field public static final FLAG_REMOTELY_HOSTED_PROPERTY:Ljava/lang/String; = "android.telecom.flags.remotely_hosted_property"

.field public static final FLAG_SEND_ORIGINAL_NUMBER_ON_PLACE_CALL:Ljava/lang/String; = "android.telecom.flags.send_original_number_on_place_call"

.field public static final FLAG_TELECOM_MAINLINE_API:Ljava/lang/String; = "android.telecom.flags.telecom_mainline_api"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 152
    new-instance v0, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static callConnectedIndicatorPreference()Z
    .registers 1

    .line 57
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->callConnectedIndicatorPreference()Z

    move-result v0

    return v0
.end method

.method public static callDetailsGetAssociatedUserApi2()Z
    .registers 1

    .line 61
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->callDetailsGetAssociatedUserApi2()Z

    move-result v0

    return v0
.end method

.method public static callEndpointRequestedApi()Z
    .registers 1

    .line 65
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->callEndpointRequestedApi()Z

    move-result v0

    return v0
.end method

.method public static changeRttToAudio()Z
    .registers 1

    .line 69
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->changeRttToAudio()Z

    move-result v0

    return v0
.end method

.method public static deprecateSelfManagedCs()Z
    .registers 1

    .line 73
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->deprecateSelfManagedCs()Z

    move-result v0

    return v0
.end method

.method public static enableAudioProcessingUseCase()Z
    .registers 1

    .line 77
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->enableAudioProcessingUseCase()Z

    move-result v0

    return v0
.end method

.method public static explicitCallTransfer()Z
    .registers 1

    .line 81
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->explicitCallTransfer()Z

    move-result v0

    return v0
.end method

.method public static getLastKnownCellIdentity()Z
    .registers 1

    .line 85
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->getLastKnownCellIdentity()Z

    move-result v0

    return v0
.end method

.method public static integratedCallLogsStage2()Z
    .registers 1

    .line 89
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->integratedCallLogsStage2()Z

    move-result v0

    return v0
.end method

.method public static isInExternalCall()Z
    .registers 1

    .line 93
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->isInExternalCall()Z

    move-result v0

    return v0
.end method

.method public static isUsingCrs()Z
    .registers 1

    .line 97
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->isUsingCrs()Z

    move-result v0

    return v0
.end method

.method public static isUsingUnidirectionalVideoService()Z
    .registers 1

    .line 101
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->isUsingUnidirectionalVideoService()Z

    move-result v0

    return v0
.end method

.method public static isUsingVideoRingback()Z
    .registers 1

    .line 105
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->isUsingVideoRingback()Z

    move-result v0

    return v0
.end method

.method public static localVoicemail()Z
    .registers 1

    .line 109
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->localVoicemail()Z

    move-result v0

    return v0
.end method

.method public static moveGetTtyModeToTelephonyManager()Z
    .registers 1

    .line 113
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->moveGetTtyModeToTelephonyManager()Z

    move-result v0

    return v0
.end method

.method public static multiPartyAnchorConf()Z
    .registers 1

    .line 117
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->multiPartyAnchorConf()Z

    move-result v0

    return v0
.end method

.method public static optOutPremiumNetwork()Z
    .registers 1

    .line 121
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->optOutPremiumNetwork()Z

    move-result v0

    return v0
.end method

.method public static phoneAccountChanged()Z
    .registers 1

    .line 125
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->phoneAccountChanged()Z

    move-result v0

    return v0
.end method

.method public static placeCallToAlternateNumber()Z
    .registers 1

    .line 129
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->placeCallToAlternateNumber()Z

    move-result v0

    return v0
.end method

.method public static promoteExtraDoNotLogCallToSystemApi()Z
    .registers 1

    .line 133
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->promoteExtraDoNotLogCallToSystemApi()Z

    move-result v0

    return v0
.end method

.method public static releaseIconAsApi()Z
    .registers 1

    .line 137
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->releaseIconAsApi()Z

    move-result v0

    return v0
.end method

.method public static remotelyHostedProperty()Z
    .registers 1

    .line 141
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->remotelyHostedProperty()Z

    move-result v0

    return v0
.end method

.method public static sendOriginalNumberOnPlaceCall()Z
    .registers 1

    .line 145
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->sendOriginalNumberOnPlaceCall()Z

    move-result v0

    return v0
.end method

.method public static telecomMainlineApi()Z
    .registers 1

    .line 149
    sget-object v0, Lcom/android/permission/jarjar/android/telecom/flags/Flags;->FEATURE_FLAGS:Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/permission/jarjar/android/telecom/flags/FeatureFlags;->telecomMainlineApi()Z

    move-result v0

    return v0
.end method
