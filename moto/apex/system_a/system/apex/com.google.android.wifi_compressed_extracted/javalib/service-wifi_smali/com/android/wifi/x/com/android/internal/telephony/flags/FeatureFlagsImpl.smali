.class public final Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlags;


# static fields
.field private static addImsRedialCodesForEmergencyCalls:Z = false

.field private static addRatRelatedSuggestedActionToImsRegistration:Z = false

.field private static carrierEnabledSatelliteFlag:Z = false

.field private static carrierIdFromCarrierIdentifier:Z = false

.field private static carrierRestrictionStatus:Z = false

.field private static carrierRoamingNbIotNtn:Z = false

.field private static cellIdentityForBarringInfo:Z = false

.field private static cleanupCarrierAppUpdateEnabledStateLogic:Z = false

.field private static dataOnlyCellularService:Z = false

.field private static dataServiceNotifyImsDataNetwork:Z = false

.field private static dataServiceUserDataToggleNotify:Z = false

.field private static drbSecurityTransparency:Z = false

.field private static emergencyCallbackModeNotification:Z = false

.field private static emergencyRegistrationState:Z = false

.field private static enableAeadAlgorithms:Z = false

.field private static enableCarrierConfigApnStringRestriction:Z = false

.field private static enableIsPrivateNetworkApi:Z = false

.field private static enableMultipleSaProposals:Z = false

.field private static enablePhoneNumberParsingApi:Z = false

.field private static enableRttHoldCarrierConfig:Z = false

.field private static enableTrafficDescriptorConnectionCapability:Z = false

.field private static enableWpsCheckApiFlag:Z = false

.field private static enforceSubscriptionUserFilter:Z = false

.field private static esimAvailableMemory:Z = false

.field private static exposeOpptAutoDataSwitchPolicies:Z = false

.field private static getPhoneNumberTs43Api:Z = false

.field private static getServiceStateForSlot:Z = false

.field private static hidePrefer3gItem:Z = false

.field private static volatile isCached:Z = false

.field private static logCallsAnsweredElsewhere:Z = false

.field private static macroBasedOpportunisticNetworks:Z = false

.field private static mmsDisabledError:Z = false

.field private static networkRegistrationInfoRejectCause:Z = false

.field private static networkSecurityEventIndications:Z = false

.field private static networkValidation:Z = false

.field private static oemEnabledSatelliteFlag:Z = false

.field private static oemEnabledSatellitePhase2:Z = false

.field private static passCopiedCallStateList:Z = false

.field private static pcscfAddress:Z = false

.field private static redactOtpSmsApi:Z = false

.field private static remapDisconnectCauseSipRequestCancelled:Z = false

.field private static resetMobileNetworkSettings:Z = false

.field private static robustNumberVerification:Z = false

.field private static satellite25q4Apis:Z = false

.field private static satellite26q2Apis:Z = false

.field private static satelliteExitP2pSessionOutsideGeofence:Z = false

.field private static satelliteStateChangeListener:Z = false

.field private static satelliteSystemApis:Z = false

.field private static secureAccessToRestrictedRcsMessages:Z = false

.field private static securityAlgorithmsUpdateIndications:Z = false

.field private static setCarrierRestrictionStatus:Z = false

.field private static simultaneousCallingIndications:Z = false

.field private static slicingAdditionalErrorCodes:Z = false

.field private static starlinkDataBugfix:Z = false

.field private static subscriptionPlanAllowStatusAndEndDate:Z = false

.field private static subscriptionPlanEnhancement:Z = false

.field private static subscriptionUserAssociationQuery:Z = false

.field private static supportAutoUnhold:Z = false

.field private static supportImsMmtelInterface:Z = false

.field private static supportImsRegistrationEventDownload:Z = false

.field private static supportImsSmsSmma:Z = false

.field private static supportIsimRecord:Z = false

.field private static supportLowBatteryAlert:Z = false

.field private static supportPsimToEsimConversion:Z = false

.field private static supportSlotSwitching2psim1esimConfig:Z = false

.field private static supportSmsOverImsApis:Z = false

.field private static supportThrottleTimeForDeregistration:Z = false

.field private static telephonySatelliteApis:Z = false

.field private static temporaryFailuresInCarrierMessagingService:Z = false

.field private static useOemDomainSelectionService:Z = false

.field private static vendorSpecificCellularIdentifierDisclosureIndications:Z = false

.field private static workProfileApiSplit:Z = false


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

    .line 84
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "com.android.internal.telephony.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 85
    const-string v2, "add_ims_redial_codes_for_emergency_calls"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->addImsRedialCodesForEmergencyCalls:Z

    .line 86
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x24

    if-lt v2, v4, :cond_1a

    move v5, v0

    goto :goto_20

    :cond_1a
    const-string v5, "add_rat_related_suggested_action_to_ims_registration"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_20
    sput-boolean v5, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->addRatRelatedSuggestedActionToImsRegistration:Z

    const/16 v5, 0x23

    if-lt v2, v5, :cond_28

    move v6, v0

    goto :goto_2e

    .line 87
    :cond_28
    const-string v6, "carrier_enabled_satellite_flag"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_2e
    sput-boolean v6, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->carrierEnabledSatelliteFlag:Z

    if-lt v2, v4, :cond_34

    move v6, v0

    goto :goto_3a

    .line 88
    :cond_34
    const-string v6, "carrier_id_from_carrier_identifier"

    invoke-virtual {v1, v6, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v6

    :goto_3a
    sput-boolean v6, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->carrierIdFromCarrierIdentifier:Z

    const v6, 0x36ee81

    if-lt v2, v4, :cond_4f

    .line 89
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_4f

    move v7, v0

    goto :goto_55

    :catch_49
    move-exception v1

    goto/16 :goto_324

    :catch_4c
    move-exception v1

    goto/16 :goto_32c

    :cond_4f
    const-string v7, "carrier_restriction_status"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_55
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->carrierRestrictionStatus:Z

    if-lt v2, v4, :cond_5b

    move v7, v0

    goto :goto_61

    .line 90
    :cond_5b
    const-string v7, "carrier_roaming_nb_iot_ntn"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_61
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->carrierRoamingNbIotNtn:Z

    .line 91
    const-string v7, "cell_identity_for_barring_info"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->cellIdentityForBarringInfo:Z

    .line 92
    const-string v7, "cleanup_carrier_app_update_enabled_state_logic"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->cleanupCarrierAppUpdateEnabledStateLogic:Z

    if-lt v2, v5, :cond_77

    move v7, v0

    goto :goto_7d

    .line 93
    :cond_77
    const-string v7, "data_only_cellular_service"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_7d
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->dataOnlyCellularService:Z

    .line 94
    const-string v7, "data_service_notify_ims_data_network"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->dataServiceNotifyImsDataNetwork:Z

    .line 95
    const-string v7, "data_service_user_data_toggle_notify"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->dataServiceUserDataToggleNotify:Z

    .line 96
    const-string v7, "drb_security_transparency"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->drbSecurityTransparency:Z

    if-lt v2, v4, :cond_9b

    move v7, v0

    goto :goto_a1

    .line 97
    :cond_9b
    const-string v7, "emergency_callback_mode_notification"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_a1
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->emergencyCallbackModeNotification:Z

    if-lt v2, v4, :cond_ad

    .line 98
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_ad

    move v7, v0

    goto :goto_b3

    :cond_ad
    const-string v7, "emergency_registration_state"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_b3
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->emergencyRegistrationState:Z

    if-lt v2, v5, :cond_b9

    move v7, v0

    goto :goto_bf

    .line 99
    :cond_b9
    const-string v7, "enable_aead_algorithms"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_bf
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->enableAeadAlgorithms:Z

    .line 100
    const-string v7, "enable_carrier_config_apn_string_restriction"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->enableCarrierConfigApnStringRestriction:Z

    .line 101
    const-string v7, "enable_is_private_network_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->enableIsPrivateNetworkApi:Z

    if-lt v2, v5, :cond_d5

    move v7, v0

    goto :goto_db

    .line 102
    :cond_d5
    const-string v7, "enable_multiple_sa_proposals"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_db
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->enableMultipleSaProposals:Z

    if-lt v2, v4, :cond_e7

    .line 103
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_e7

    move v7, v0

    goto :goto_ed

    :cond_e7
    const-string v7, "enable_phone_number_parsing_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_ed
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->enablePhoneNumberParsingApi:Z

    .line 104
    const-string v7, "enable_rtt_hold_carrier_config"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->enableRttHoldCarrierConfig:Z

    .line 105
    const-string v7, "enable_traffic_descriptor_connection_capability"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->enableTrafficDescriptorConnectionCapability:Z

    if-lt v2, v5, :cond_103

    move v7, v0

    goto :goto_109

    .line 106
    :cond_103
    const-string v7, "enable_wps_check_api_flag"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_109
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->enableWpsCheckApiFlag:Z

    .line 107
    const-string v7, "enforce_subscription_user_filter"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->enforceSubscriptionUserFilter:Z

    if-lt v2, v5, :cond_117

    move v7, v0

    goto :goto_11d

    .line 108
    :cond_117
    const-string v7, "esim_available_memory"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_11d
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->esimAvailableMemory:Z

    .line 109
    const-string v7, "expose_oppt_auto_data_switch_policies"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->exposeOpptAutoDataSwitchPolicies:Z

    .line 110
    const-string v7, "get_phone_number_ts43_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->getPhoneNumberTs43Api:Z

    .line 111
    const-string v7, "get_service_state_for_slot"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->getServiceStateForSlot:Z

    if-lt v2, v5, :cond_13b

    move v7, v0

    goto :goto_141

    .line 112
    :cond_13b
    const-string v7, "hide_prefer_3g_item"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_141
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->hidePrefer3gItem:Z

    .line 113
    const-string v7, "log_calls_answered_elsewhere"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->logCallsAnsweredElsewhere:Z

    if-lt v2, v4, :cond_155

    .line 114
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_155

    move v7, v0

    goto :goto_15b

    :cond_155
    const-string v7, "macro_based_opportunistic_networks"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_15b
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->macroBasedOpportunisticNetworks:Z

    if-lt v2, v5, :cond_161

    move v7, v0

    goto :goto_167

    .line 115
    :cond_161
    const-string v7, "mms_disabled_error"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_167
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->mmsDisabledError:Z

    if-lt v2, v5, :cond_16d

    move v7, v0

    goto :goto_173

    .line 116
    :cond_16d
    const-string v7, "network_registration_info_reject_cause"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_173
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->networkRegistrationInfoRejectCause:Z

    .line 117
    const-string v7, "network_security_event_indications"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->networkSecurityEventIndications:Z

    if-lt v2, v5, :cond_181

    move v7, v0

    goto :goto_187

    .line 118
    :cond_181
    const-string v7, "network_validation"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_187
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->networkValidation:Z

    if-lt v2, v5, :cond_18d

    move v7, v0

    goto :goto_193

    .line 119
    :cond_18d
    const-string v7, "oem_enabled_satellite_flag"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_193
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->oemEnabledSatelliteFlag:Z

    .line 120
    const-string v7, "oem_enabled_satellite_phase_2"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->oemEnabledSatellitePhase2:Z

    if-lt v2, v4, :cond_1a1

    move v7, v0

    goto :goto_1a7

    .line 121
    :cond_1a1
    const-string v7, "pass_copied_call_state_list"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1a7
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->passCopiedCallStateList:Z

    .line 122
    const-string v7, "pcscf_address"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->pcscfAddress:Z

    if-lt v2, v4, :cond_1bb

    .line 123
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_1bb

    move v7, v0

    goto :goto_1c1

    :cond_1bb
    const-string v7, "redact_otp_sms_api"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1c1
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->redactOtpSmsApi:Z

    if-lt v2, v4, :cond_1c7

    move v7, v0

    goto :goto_1cd

    .line 124
    :cond_1c7
    const-string v7, "remap_disconnect_cause_sip_request_cancelled"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1cd
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->remapDisconnectCauseSipRequestCancelled:Z

    if-lt v2, v5, :cond_1d3

    move v7, v0

    goto :goto_1d9

    .line 125
    :cond_1d3
    const-string v7, "reset_mobile_network_settings"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1d9
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->resetMobileNetworkSettings:Z

    .line 126
    const-string v7, "robust_number_verification"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->robustNumberVerification:Z

    if-lt v2, v4, :cond_1ed

    .line 127
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_1ed

    move v7, v0

    goto :goto_1f3

    :cond_1ed
    const-string v7, "satellite_25q4_apis"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_1f3
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->satellite25q4Apis:Z

    .line 128
    const-string v7, "satellite_26q2_apis"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->satellite26q2Apis:Z

    .line 129
    const-string v7, "satellite_exit_p2p_session_outside_geofence"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->satelliteExitP2pSessionOutsideGeofence:Z

    if-lt v2, v4, :cond_209

    move v7, v0

    goto :goto_20f

    .line 130
    :cond_209
    const-string v7, "satellite_state_change_listener"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_20f
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->satelliteStateChangeListener:Z

    if-lt v2, v4, :cond_21b

    .line 131
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_21b

    move v7, v0

    goto :goto_221

    :cond_21b
    const-string v7, "satellite_system_apis"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_221
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->satelliteSystemApis:Z

    .line 132
    const-string v7, "secure_access_to_restricted_rcs_messages"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->secureAccessToRestrictedRcsMessages:Z

    if-lt v2, v4, :cond_22f

    move v7, v0

    goto :goto_235

    .line 133
    :cond_22f
    const-string v7, "security_algorithms_update_indications"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_235
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->securityAlgorithmsUpdateIndications:Z

    if-lt v2, v4, :cond_241

    .line 134
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v6, :cond_241

    move v7, v0

    goto :goto_247

    :cond_241
    const-string v7, "set_carrier_restriction_status"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_247
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->setCarrierRestrictionStatus:Z

    if-lt v2, v5, :cond_24d

    move v7, v0

    goto :goto_253

    .line 135
    :cond_24d
    const-string v7, "simultaneous_calling_indications"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_253
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->simultaneousCallingIndications:Z

    if-lt v2, v5, :cond_259

    move v7, v0

    goto :goto_25f

    .line 136
    :cond_259
    const-string v7, "slicing_additional_error_codes"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_25f
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->slicingAdditionalErrorCodes:Z

    if-lt v2, v4, :cond_265

    move v7, v0

    goto :goto_26b

    .line 137
    :cond_265
    const-string v7, "starlink_data_bugfix"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_26b
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->starlinkDataBugfix:Z

    if-lt v2, v4, :cond_271

    move v7, v0

    goto :goto_277

    .line 138
    :cond_271
    const-string v7, "subscription_plan_allow_status_and_end_date"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_277
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->subscriptionPlanAllowStatusAndEndDate:Z

    .line 139
    const-string v7, "subscription_plan_enhancement"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->subscriptionPlanEnhancement:Z

    .line 140
    const-string v7, "subscription_user_association_query"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->subscriptionUserAssociationQuery:Z

    .line 141
    const-string v7, "support_auto_unhold"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->supportAutoUnhold:Z

    if-lt v2, v4, :cond_295

    move v7, v0

    goto :goto_29b

    .line 142
    :cond_295
    const-string v7, "support_ims_mmtel_interface"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_29b
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->supportImsMmtelInterface:Z

    .line 143
    const-string v7, "support_ims_registration_event_download"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->supportImsRegistrationEventDownload:Z

    .line 144
    const-string v7, "support_ims_sms_smma"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->supportImsSmsSmma:Z

    if-lt v2, v4, :cond_2b1

    move v7, v0

    goto :goto_2b7

    .line 145
    :cond_2b1
    const-string v7, "support_isim_record"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_2b7
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->supportIsimRecord:Z

    .line 146
    const-string v7, "support_low_battery_alert"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->supportLowBatteryAlert:Z

    if-lt v2, v5, :cond_2c5

    move v7, v0

    goto :goto_2cb

    .line 147
    :cond_2c5
    const-string v7, "support_psim_to_esim_conversion"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_2cb
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->supportPsimToEsimConversion:Z

    .line 148
    const-string v7, "support_slot_switching_2psim_1esim_config"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->supportSlotSwitching2psim1esimConfig:Z

    if-lt v2, v4, :cond_2d9

    move v7, v0

    goto :goto_2df

    .line 149
    :cond_2d9
    const-string v7, "support_sms_over_ims_apis"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_2df
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->supportSmsOverImsApis:Z

    .line 150
    const-string v7, "support_throttle_time_for_deregistration"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->supportThrottleTimeForDeregistration:Z

    .line 151
    const-string v7, "telephony_satellite_apis"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->telephonySatelliteApis:Z

    if-lt v2, v4, :cond_2f5

    move v7, v0

    goto :goto_2fb

    .line 152
    :cond_2f5
    const-string v7, "temporary_failures_in_carrier_messaging_service"

    invoke-virtual {v1, v7, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_2fb
    sput-boolean v7, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->temporaryFailuresInCarrierMessagingService:Z

    if-lt v2, v5, :cond_301

    move v5, v0

    goto :goto_307

    .line 153
    :cond_301
    const-string v5, "use_oem_domain_selection_service"

    invoke-virtual {v1, v5, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_307
    sput-boolean v5, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->useOemDomainSelectionService:Z

    if-lt v2, v4, :cond_313

    .line 154
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v2

    if-lt v2, v6, :cond_313

    move v2, v0

    goto :goto_319

    :cond_313
    const-string v2, "vendor_specific_cellular_identifier_disclosure_indications"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    :goto_319
    sput-boolean v2, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->vendorSpecificCellularIdentifierDisclosureIndications:Z

    .line 155
    const-string v2, "work_profile_api_split"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->workProfileApiSplit:Z
    :try_end_323
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_323} :catch_4c
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_323} :catch_49

    goto :goto_333

    .line 162
    :goto_324
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_333

    .line 158
    :goto_32c
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    :goto_333
    sput-boolean v0, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public passCopiedCallStateList()Z
    .registers 2

    .line 457
    sget-boolean v0, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 458
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->init()V

    .line 460
    :cond_7
    sget-boolean p0, Lcom/android/wifi/x/com/android/internal/telephony/flags/FeatureFlagsImpl;->passCopiedCallStateList:Z

    return p0
.end method
