.class public Lcom/android/internal/telephony/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Lcom/android/internal/telephony/flags/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/internal/telephony/flags/FeatureFlags;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mReadOnlyFlagsSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/function/BiPredicate;)V
    .registers 104
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/internal/telephony/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 17
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Lcom/android/internal/telephony/flags/FeatureFlags;>;>;"
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 834
    new-instance v1, Ljava/util/HashSet;

    const-string v100, "com.android.internal.telephony.flags.work_profile_api_split"

    const-string v101, ""

    const-string v2, "com.android.internal.telephony.flags.add_anomaly_when_notify_config_changed_with_invalid_phone"

    const-string v3, "com.android.internal.telephony.flags.add_rat_related_suggested_action_to_ims_registration"

    const-string v4, "com.android.internal.telephony.flags.allow_mmtel_in_non_vops"

    const-string v5, "com.android.internal.telephony.flags.answer_audio_only_when_answering_via_mmi_code"

    const-string v6, "com.android.internal.telephony.flags.ap_domain_selection_enabled"

    const-string v7, "com.android.internal.telephony.flags.apn_setting_field_support_flag"

    const-string v8, "com.android.internal.telephony.flags.auto_data_switch_allow_roaming"

    const-string v9, "com.android.internal.telephony.flags.auto_data_switch_uses_data_enabled"

    const-string v10, "com.android.internal.telephony.flags.backup_and_restore_for_enable_2g"

    const-string v11, "com.android.internal.telephony.flags.call_extra_for_non_hold_supported_carriers"

    const-string v12, "com.android.internal.telephony.flags.carrier_enabled_satellite_flag"

    const-string v13, "com.android.internal.telephony.flags.carrier_restriction_rules_enhancement"

    const-string v14, "com.android.internal.telephony.flags.carrier_restriction_status"

    const-string v15, "com.android.internal.telephony.flags.change_method_of_obtaining_ims_registration_radio_tech"

    const-string v16, "com.android.internal.telephony.flags.cleanup_open_logical_channel_record_on_dispose"

    const-string v17, "com.android.internal.telephony.flags.clear_cached_ims_phone_number_when_device_lost_ims_registration"

    const-string v18, "com.android.internal.telephony.flags.combine_ril_death_handle"

    const-string v19, "com.android.internal.telephony.flags.conference_hold_unhold_changed_to_send_message"

    const-string v20, "com.android.internal.telephony.flags.data_call_session_stats_captures_cross_sim_calling"

    const-string v21, "com.android.internal.telephony.flags.data_only_cellular_service"

    const-string v22, "com.android.internal.telephony.flags.data_only_service_allow_emergency_call_only"

    const-string v23, "com.android.internal.telephony.flags.data_rat_metric_enabled"

    const-string v24, "com.android.internal.telephony.flags.dismiss_network_selection_notification_on_sim_disable"

    const-string v25, "com.android.internal.telephony.flags.do_not_override_precise_label"

    const-string v26, "com.android.internal.telephony.flags.domain_selection_metrics_enabled"

    const-string v27, "com.android.internal.telephony.flags.dsrs_diagnostics_enabled"

    const-string v28, "com.android.internal.telephony.flags.emergency_registration_state"

    const-string v29, "com.android.internal.telephony.flags.enable_aead_algorithms"

    const-string v30, "com.android.internal.telephony.flags.enable_carrier_config_n1_control_attempt2"

    const-string v31, "com.android.internal.telephony.flags.enable_identifier_disclosure_transparency"

    const-string v32, "com.android.internal.telephony.flags.enable_identifier_disclosure_transparency_unsol_events"

    const-string v33, "com.android.internal.telephony.flags.enable_modem_cipher_transparency"

    const-string v34, "com.android.internal.telephony.flags.enable_modem_cipher_transparency_unsol_events"

    const-string v35, "com.android.internal.telephony.flags.enable_multiple_sa_proposals"

    const-string v36, "com.android.internal.telephony.flags.enable_sip_subscribe_retry"

    const-string v37, "com.android.internal.telephony.flags.enable_telephony_analytics"

    const-string v38, "com.android.internal.telephony.flags.enable_wps_check_api_flag"

    const-string v39, "com.android.internal.telephony.flags.enforce_subscription_user_filter"

    const-string v40, "com.android.internal.telephony.flags.enforce_telephony_feature_mapping"

    const-string v41, "com.android.internal.telephony.flags.enforce_telephony_feature_mapping_for_public_apis"

    const-string v42, "com.android.internal.telephony.flags.ensure_access_to_call_settings_is_restricted"

    const-string v43, "com.android.internal.telephony.flags.esim_available_memory"

    const-string v44, "com.android.internal.telephony.flags.esim_bootstrap_provisioning_flag"

    const-string v45, "com.android.internal.telephony.flags.fix_crash_on_getting_config_when_phone_is_gone"

    const-string v46, "com.android.internal.telephony.flags.force_iwlan_mms"

    const-string v47, "com.android.internal.telephony.flags.hide_prefer_3g_item"

    const-string v48, "com.android.internal.telephony.flags.hide_preinstalled_carrier_app_at_most_once"

    const-string v49, "com.android.internal.telephony.flags.hide_roaming_icon"

    const-string v50, "com.android.internal.telephony.flags.ignore_already_terminated_incoming_call_before_registering_listener"

    const-string v51, "com.android.internal.telephony.flags.ignore_existing_networks_for_internet_allowed_checking"

    const-string v52, "com.android.internal.telephony.flags.imsi_key_retry_download_on_phone_unlock"

    const-string v53, "com.android.internal.telephony.flags.keep_empty_requests_network"

    const-string v54, "com.android.internal.telephony.flags.log_mms_sms_database_access_info"

    const-string v55, "com.android.internal.telephony.flags.metered_embb_urlcc"

    const-string v56, "com.android.internal.telephony.flags.minimal_telephony_cdm_check"

    const-string v57, "com.android.internal.telephony.flags.minimal_telephony_managers_conditional_on_features"

    const-string v58, "com.android.internal.telephony.flags.mms_disabled_error"

    const-string v59, "com.android.internal.telephony.flags.mms_get_apn_from_pdsc"

    const-string v60, "com.android.internal.telephony.flags.network_registration_info_reject_cause"

    const-string v61, "com.android.internal.telephony.flags.network_validation"

    const-string v62, "com.android.internal.telephony.flags.notify_data_activity_changed_with_slot"

    const-string v63, "com.android.internal.telephony.flags.notify_initial_ims_provisioning_status"

    const-string v64, "com.android.internal.telephony.flags.oem_enabled_satellite_flag"

    const-string v65, "com.android.internal.telephony.flags.prevent_invocation_repeat_of_ril_call_when_device_does_not_support_voice"

    const-string v66, "com.android.internal.telephony.flags.prevent_system_server_and_phone_deadlock"

    const-string v67, "com.android.internal.telephony.flags.reconnect_qualified_network"

    const-string v68, "com.android.internal.telephony.flags.refine_preferred_data_profile_selection"

    const-string v69, "com.android.internal.telephony.flags.relax_ho_teardown"

    const-string v70, "com.android.internal.telephony.flags.remove_country_code_from_local_singapore_calls"

    const-string v71, "com.android.internal.telephony.flags.reorganize_roaming_notification"

    const-string v72, "com.android.internal.telephony.flags.reset_mobile_network_settings"

    const-string v73, "com.android.internal.telephony.flags.reset_primary_sim_default_values"

    const-string v74, "com.android.internal.telephony.flags.roaming_notification_for_single_data_network"

    const-string v75, "com.android.internal.telephony.flags.safer_get_phone_number"

    const-string v76, "com.android.internal.telephony.flags.satellite_internet"

    const-string v77, "com.android.internal.telephony.flags.satellite_persistent_logging"

    const-string v78, "com.android.internal.telephony.flags.set_carrier_restriction_status"

    const-string v79, "com.android.internal.telephony.flags.set_no_reply_timer_for_cfnry"

    const-string v80, "com.android.internal.telephony.flags.set_number_of_sim_for_ims_enable"

    const-string v81, "com.android.internal.telephony.flags.show_call_fail_notification_for_2g_toggle"

    const-string v82, "com.android.internal.telephony.flags.show_call_id_and_call_waiting_in_additional_settings_menu"

    const-string v83, "com.android.internal.telephony.flags.simultaneous_calling_indications"

    const-string v84, "com.android.internal.telephony.flags.slicing_additional_error_codes"

    const-string v85, "com.android.internal.telephony.flags.sms_domain_selection_enabled"

    const-string v86, "com.android.internal.telephony.flags.stop_spamming_emergency_notification"

    const-string v87, "com.android.internal.telephony.flags.subscription_user_association_query"

    const-string v88, "com.android.internal.telephony.flags.support_nr_sa_rrc_idle"

    const-string v89, "com.android.internal.telephony.flags.support_psim_to_esim_conversion"

    const-string v90, "com.android.internal.telephony.flags.terminate_active_video_call_when_accepting_second_video_call_as_audio_only"

    const-string v91, "com.android.internal.telephony.flags.unregister_sms_broadcast_receiver_from_cat_service"

    const-string v92, "com.android.internal.telephony.flags.unthrottle_check_transport"

    const-string v93, "com.android.internal.telephony.flags.update_ims_service_by_gathering_provisioning_changes"

    const-string v94, "com.android.internal.telephony.flags.update_roaming_state_to_set_wfc_mode"

    const-string v95, "com.android.internal.telephony.flags.use_alarm_callback"

    const-string v96, "com.android.internal.telephony.flags.use_aosp_domain_selection_service"

    const-string v97, "com.android.internal.telephony.flags.use_oem_domain_selection_service"

    const-string v98, "com.android.internal.telephony.flags.use_relaxed_id_match"

    const-string v99, "com.android.internal.telephony.flags.vonr_enabled_metric"

    filled-new-array/range {v2 .. v101}, [Ljava/lang/String;

    move-result-object v2

    .line 835
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 18
    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 19
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 2

    .line 723
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public greylist addAnomalyWhenNotifyConfigChangedWithInvalidPhone()Z
    .registers 3

    .line 23
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.add_anomaly_when_notify_config_changed_with_invalid_phone"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist addRatRelatedSuggestedActionToImsRegistration()Z
    .registers 3

    .line 30
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda81;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda81;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.add_rat_related_suggested_action_to_ims_registration"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist allowMmtelInNonVops()Z
    .registers 3

    .line 37
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda80;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda80;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.allow_mmtel_in_non_vops"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist answerAudioOnlyWhenAnsweringViaMmiCode()Z
    .registers 3

    .line 44
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.answer_audio_only_when_answering_via_mmi_code"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist apDomainSelectionEnabled()Z
    .registers 3

    .line 51
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.ap_domain_selection_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist apnSettingFieldSupportFlag()Z
    .registers 3

    .line 58
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.apn_setting_field_support_flag"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist autoDataSwitchAllowRoaming()Z
    .registers 3

    .line 65
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda96;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda96;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.auto_data_switch_allow_roaming"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist autoDataSwitchUsesDataEnabled()Z
    .registers 3

    .line 72
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda68;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda68;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.auto_data_switch_uses_data_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist backupAndRestoreForEnable2g()Z
    .registers 3

    .line 79
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.backup_and_restore_for_enable_2g"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist callExtraForNonHoldSupportedCarriers()Z
    .registers 3

    .line 86
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.call_extra_for_non_hold_supported_carriers"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist carrierEnabledSatelliteFlag()Z
    .registers 3

    .line 93
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda79;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda79;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.carrier_enabled_satellite_flag"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist carrierRestrictionRulesEnhancement()Z
    .registers 3

    .line 100
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.carrier_restriction_rules_enhancement"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist carrierRestrictionStatus()Z
    .registers 3

    .line 107
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.carrier_restriction_status"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist changeMethodOfObtainingImsRegistrationRadioTech()Z
    .registers 3

    .line 114
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda73;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda73;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.change_method_of_obtaining_ims_registration_radio_tech"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist cleanupOpenLogicalChannelRecordOnDispose()Z
    .registers 3

    .line 121
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda82;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda82;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.cleanup_open_logical_channel_record_on_dispose"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist clearCachedImsPhoneNumberWhenDeviceLostImsRegistration()Z
    .registers 3

    .line 128
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.clear_cached_ims_phone_number_when_device_lost_ims_registration"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist combineRilDeathHandle()Z
    .registers 3

    .line 135
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda90;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda90;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.combine_ril_death_handle"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist conferenceHoldUnholdChangedToSendMessage()Z
    .registers 3

    .line 142
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.conference_hold_unhold_changed_to_send_message"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist dataCallSessionStatsCapturesCrossSimCalling()Z
    .registers 3

    .line 149
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.data_call_session_stats_captures_cross_sim_calling"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist dataOnlyCellularService()Z
    .registers 3

    .line 156
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda65;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda65;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.data_only_cellular_service"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist dataOnlyServiceAllowEmergencyCallOnly()Z
    .registers 3

    .line 163
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.data_only_service_allow_emergency_call_only"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist dataRatMetricEnabled()Z
    .registers 3

    .line 170
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.data_rat_metric_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist dismissNetworkSelectionNotificationOnSimDisable()Z
    .registers 3

    .line 177
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.dismiss_network_selection_notification_on_sim_disable"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist doNotOverridePreciseLabel()Z
    .registers 3

    .line 184
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda92;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda92;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.do_not_override_precise_label"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist domainSelectionMetricsEnabled()Z
    .registers 3

    .line 191
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda88;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda88;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.domain_selection_metrics_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist dsrsDiagnosticsEnabled()Z
    .registers 3

    .line 198
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.dsrs_diagnostics_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist emergencyRegistrationState()Z
    .registers 3

    .line 205
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.emergency_registration_state"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enableAeadAlgorithms()Z
    .registers 3

    .line 212
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enable_aead_algorithms"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enableCarrierConfigN1ControlAttempt2()Z
    .registers 3

    .line 219
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enable_carrier_config_n1_control_attempt2"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enableIdentifierDisclosureTransparency()Z
    .registers 3

    .line 226
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enable_identifier_disclosure_transparency"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enableIdentifierDisclosureTransparencyUnsolEvents()Z
    .registers 3

    .line 233
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enable_identifier_disclosure_transparency_unsol_events"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enableModemCipherTransparency()Z
    .registers 3

    .line 240
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda64;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda64;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enable_modem_cipher_transparency"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enableModemCipherTransparencyUnsolEvents()Z
    .registers 3

    .line 247
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enable_modem_cipher_transparency_unsol_events"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enableMultipleSaProposals()Z
    .registers 3

    .line 254
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enable_multiple_sa_proposals"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enableSipSubscribeRetry()Z
    .registers 3

    .line 261
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda77;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda77;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enable_sip_subscribe_retry"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enableTelephonyAnalytics()Z
    .registers 3

    .line 268
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enable_telephony_analytics"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enableWpsCheckApiFlag()Z
    .registers 3

    .line 275
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enable_wps_check_api_flag"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enforceSubscriptionUserFilter()Z
    .registers 3

    .line 282
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enforce_subscription_user_filter"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enforceTelephonyFeatureMapping()Z
    .registers 3

    .line 289
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda87;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda87;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enforce_telephony_feature_mapping"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist enforceTelephonyFeatureMappingForPublicApis()Z
    .registers 3

    .line 296
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.enforce_telephony_feature_mapping_for_public_apis"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist ensureAccessToCallSettingsIsRestricted()Z
    .registers 3

    .line 303
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda78;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda78;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.ensure_access_to_call_settings_is_restricted"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist esimAvailableMemory()Z
    .registers 3

    .line 310
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.esim_available_memory"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist esimBootstrapProvisioningFlag()Z
    .registers 3

    .line 317
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda93;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda93;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.esim_bootstrap_provisioning_flag"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist fixCrashOnGettingConfigWhenPhoneIsGone()Z
    .registers 3

    .line 324
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.fix_crash_on_getting_config_when_phone_is_gone"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist forceIwlanMms()Z
    .registers 3

    .line 331
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.force_iwlan_mms"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 100
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 731
    const-string v97, "com.android.internal.telephony.flags.vonr_enabled_metric"

    const-string v98, "com.android.internal.telephony.flags.work_profile_api_split"

    const-string v0, "com.android.internal.telephony.flags.add_anomaly_when_notify_config_changed_with_invalid_phone"

    const-string v1, "com.android.internal.telephony.flags.add_rat_related_suggested_action_to_ims_registration"

    const-string v2, "com.android.internal.telephony.flags.allow_mmtel_in_non_vops"

    const-string v3, "com.android.internal.telephony.flags.answer_audio_only_when_answering_via_mmi_code"

    const-string v4, "com.android.internal.telephony.flags.ap_domain_selection_enabled"

    const-string v5, "com.android.internal.telephony.flags.apn_setting_field_support_flag"

    const-string v6, "com.android.internal.telephony.flags.auto_data_switch_allow_roaming"

    const-string v7, "com.android.internal.telephony.flags.auto_data_switch_uses_data_enabled"

    const-string v8, "com.android.internal.telephony.flags.backup_and_restore_for_enable_2g"

    const-string v9, "com.android.internal.telephony.flags.call_extra_for_non_hold_supported_carriers"

    const-string v10, "com.android.internal.telephony.flags.carrier_enabled_satellite_flag"

    const-string v11, "com.android.internal.telephony.flags.carrier_restriction_rules_enhancement"

    const-string v12, "com.android.internal.telephony.flags.carrier_restriction_status"

    const-string v13, "com.android.internal.telephony.flags.change_method_of_obtaining_ims_registration_radio_tech"

    const-string v14, "com.android.internal.telephony.flags.cleanup_open_logical_channel_record_on_dispose"

    const-string v15, "com.android.internal.telephony.flags.clear_cached_ims_phone_number_when_device_lost_ims_registration"

    const-string v16, "com.android.internal.telephony.flags.combine_ril_death_handle"

    const-string v17, "com.android.internal.telephony.flags.conference_hold_unhold_changed_to_send_message"

    const-string v18, "com.android.internal.telephony.flags.data_call_session_stats_captures_cross_sim_calling"

    const-string v19, "com.android.internal.telephony.flags.data_only_cellular_service"

    const-string v20, "com.android.internal.telephony.flags.data_only_service_allow_emergency_call_only"

    const-string v21, "com.android.internal.telephony.flags.data_rat_metric_enabled"

    const-string v22, "com.android.internal.telephony.flags.dismiss_network_selection_notification_on_sim_disable"

    const-string v23, "com.android.internal.telephony.flags.do_not_override_precise_label"

    const-string v24, "com.android.internal.telephony.flags.domain_selection_metrics_enabled"

    const-string v25, "com.android.internal.telephony.flags.dsrs_diagnostics_enabled"

    const-string v26, "com.android.internal.telephony.flags.emergency_registration_state"

    const-string v27, "com.android.internal.telephony.flags.enable_aead_algorithms"

    const-string v28, "com.android.internal.telephony.flags.enable_carrier_config_n1_control_attempt2"

    const-string v29, "com.android.internal.telephony.flags.enable_identifier_disclosure_transparency"

    const-string v30, "com.android.internal.telephony.flags.enable_identifier_disclosure_transparency_unsol_events"

    const-string v31, "com.android.internal.telephony.flags.enable_modem_cipher_transparency"

    const-string v32, "com.android.internal.telephony.flags.enable_modem_cipher_transparency_unsol_events"

    const-string v33, "com.android.internal.telephony.flags.enable_multiple_sa_proposals"

    const-string v34, "com.android.internal.telephony.flags.enable_sip_subscribe_retry"

    const-string v35, "com.android.internal.telephony.flags.enable_telephony_analytics"

    const-string v36, "com.android.internal.telephony.flags.enable_wps_check_api_flag"

    const-string v37, "com.android.internal.telephony.flags.enforce_subscription_user_filter"

    const-string v38, "com.android.internal.telephony.flags.enforce_telephony_feature_mapping"

    const-string v39, "com.android.internal.telephony.flags.enforce_telephony_feature_mapping_for_public_apis"

    const-string v40, "com.android.internal.telephony.flags.ensure_access_to_call_settings_is_restricted"

    const-string v41, "com.android.internal.telephony.flags.esim_available_memory"

    const-string v42, "com.android.internal.telephony.flags.esim_bootstrap_provisioning_flag"

    const-string v43, "com.android.internal.telephony.flags.fix_crash_on_getting_config_when_phone_is_gone"

    const-string v44, "com.android.internal.telephony.flags.force_iwlan_mms"

    const-string v45, "com.android.internal.telephony.flags.hide_prefer_3g_item"

    const-string v46, "com.android.internal.telephony.flags.hide_preinstalled_carrier_app_at_most_once"

    const-string v47, "com.android.internal.telephony.flags.hide_roaming_icon"

    const-string v48, "com.android.internal.telephony.flags.ignore_already_terminated_incoming_call_before_registering_listener"

    const-string v49, "com.android.internal.telephony.flags.ignore_existing_networks_for_internet_allowed_checking"

    const-string v50, "com.android.internal.telephony.flags.imsi_key_retry_download_on_phone_unlock"

    const-string v51, "com.android.internal.telephony.flags.keep_empty_requests_network"

    const-string v52, "com.android.internal.telephony.flags.log_mms_sms_database_access_info"

    const-string v53, "com.android.internal.telephony.flags.metered_embb_urlcc"

    const-string v54, "com.android.internal.telephony.flags.minimal_telephony_cdm_check"

    const-string v55, "com.android.internal.telephony.flags.minimal_telephony_managers_conditional_on_features"

    const-string v56, "com.android.internal.telephony.flags.mms_disabled_error"

    const-string v57, "com.android.internal.telephony.flags.mms_get_apn_from_pdsc"

    const-string v58, "com.android.internal.telephony.flags.network_registration_info_reject_cause"

    const-string v59, "com.android.internal.telephony.flags.network_validation"

    const-string v60, "com.android.internal.telephony.flags.notify_data_activity_changed_with_slot"

    const-string v61, "com.android.internal.telephony.flags.notify_initial_ims_provisioning_status"

    const-string v62, "com.android.internal.telephony.flags.oem_enabled_satellite_flag"

    const-string v63, "com.android.internal.telephony.flags.prevent_invocation_repeat_of_ril_call_when_device_does_not_support_voice"

    const-string v64, "com.android.internal.telephony.flags.prevent_system_server_and_phone_deadlock"

    const-string v65, "com.android.internal.telephony.flags.reconnect_qualified_network"

    const-string v66, "com.android.internal.telephony.flags.refine_preferred_data_profile_selection"

    const-string v67, "com.android.internal.telephony.flags.relax_ho_teardown"

    const-string v68, "com.android.internal.telephony.flags.remove_country_code_from_local_singapore_calls"

    const-string v69, "com.android.internal.telephony.flags.reorganize_roaming_notification"

    const-string v70, "com.android.internal.telephony.flags.reset_mobile_network_settings"

    const-string v71, "com.android.internal.telephony.flags.reset_primary_sim_default_values"

    const-string v72, "com.android.internal.telephony.flags.roaming_notification_for_single_data_network"

    const-string v73, "com.android.internal.telephony.flags.safer_get_phone_number"

    const-string v74, "com.android.internal.telephony.flags.satellite_internet"

    const-string v75, "com.android.internal.telephony.flags.satellite_persistent_logging"

    const-string v76, "com.android.internal.telephony.flags.set_carrier_restriction_status"

    const-string v77, "com.android.internal.telephony.flags.set_no_reply_timer_for_cfnry"

    const-string v78, "com.android.internal.telephony.flags.set_number_of_sim_for_ims_enable"

    const-string v79, "com.android.internal.telephony.flags.show_call_fail_notification_for_2g_toggle"

    const-string v80, "com.android.internal.telephony.flags.show_call_id_and_call_waiting_in_additional_settings_menu"

    const-string v81, "com.android.internal.telephony.flags.simultaneous_calling_indications"

    const-string v82, "com.android.internal.telephony.flags.slicing_additional_error_codes"

    const-string v83, "com.android.internal.telephony.flags.sms_domain_selection_enabled"

    const-string v84, "com.android.internal.telephony.flags.stop_spamming_emergency_notification"

    const-string v85, "com.android.internal.telephony.flags.subscription_user_association_query"

    const-string v86, "com.android.internal.telephony.flags.support_nr_sa_rrc_idle"

    const-string v87, "com.android.internal.telephony.flags.support_psim_to_esim_conversion"

    const-string v88, "com.android.internal.telephony.flags.terminate_active_video_call_when_accepting_second_video_call_as_audio_only"

    const-string v89, "com.android.internal.telephony.flags.unregister_sms_broadcast_receiver_from_cat_service"

    const-string v90, "com.android.internal.telephony.flags.unthrottle_check_transport"

    const-string v91, "com.android.internal.telephony.flags.update_ims_service_by_gathering_provisioning_changes"

    const-string v92, "com.android.internal.telephony.flags.update_roaming_state_to_set_wfc_mode"

    const-string v93, "com.android.internal.telephony.flags.use_alarm_callback"

    const-string v94, "com.android.internal.telephony.flags.use_aosp_domain_selection_service"

    const-string v95, "com.android.internal.telephony.flags.use_oem_domain_selection_service"

    const-string v96, "com.android.internal.telephony.flags.use_relaxed_id_match"

    filled-new-array/range {v0 .. v98}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z
    .registers 4
    .param p1, "flagName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/internal/telephony/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 727
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/internal/telephony/flags/FeatureFlags;>;"
    iget-object v0, p0, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public greylist hidePrefer3gItem()Z
    .registers 3

    .line 338
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda70;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda70;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.hide_prefer_3g_item"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist hidePreinstalledCarrierAppAtMostOnce()Z
    .registers 3

    .line 345
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda63;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda63;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.hide_preinstalled_carrier_app_at_most_once"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist hideRoamingIcon()Z
    .registers 3

    .line 352
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda67;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda67;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.hide_roaming_icon"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist ignoreAlreadyTerminatedIncomingCallBeforeRegisteringListener()Z
    .registers 3

    .line 359
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.ignore_already_terminated_incoming_call_before_registering_listener"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist ignoreExistingNetworksForInternetAllowedChecking()Z
    .registers 3

    .line 366
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.ignore_existing_networks_for_internet_allowed_checking"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist imsiKeyRetryDownloadOnPhoneUnlock()Z
    .registers 3

    .line 373
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.imsi_key_retry_download_on_phone_unlock"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 714
    iget-object v0, p0, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 715
    invoke-direct {p0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->isOptimizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 716
    const/4 v0, 0x1

    return v0

    .line 718
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public greylist keepEmptyRequestsNetwork()Z
    .registers 3

    .line 380
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda98;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda98;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.keep_empty_requests_network"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist logMmsSmsDatabaseAccessInfo()Z
    .registers 3

    .line 387
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.log_mms_sms_database_access_info"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist meteredEmbbUrlcc()Z
    .registers 3

    .line 394
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.metered_embb_urlcc"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist minimalTelephonyCdmCheck()Z
    .registers 3

    .line 401
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.minimal_telephony_cdm_check"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist minimalTelephonyManagersConditionalOnFeatures()Z
    .registers 3

    .line 408
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.minimal_telephony_managers_conditional_on_features"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist mmsDisabledError()Z
    .registers 3

    .line 415
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.mms_disabled_error"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist mmsGetApnFromPdsc()Z
    .registers 3

    .line 422
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.mms_get_apn_from_pdsc"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist networkRegistrationInfoRejectCause()Z
    .registers 3

    .line 429
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.network_registration_info_reject_cause"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist networkValidation()Z
    .registers 3

    .line 436
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda72;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda72;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.network_validation"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist notifyDataActivityChangedWithSlot()Z
    .registers 3

    .line 443
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.notify_data_activity_changed_with_slot"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist notifyInitialImsProvisioningStatus()Z
    .registers 3

    .line 450
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda86;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda86;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.notify_initial_ims_provisioning_status"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist oemEnabledSatelliteFlag()Z
    .registers 3

    .line 457
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda71;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda71;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.oem_enabled_satellite_flag"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist preventInvocationRepeatOfRilCallWhenDeviceDoesNotSupportVoice()Z
    .registers 3

    .line 464
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.prevent_invocation_repeat_of_ril_call_when_device_does_not_support_voice"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist preventSystemServerAndPhoneDeadlock()Z
    .registers 3

    .line 471
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.prevent_system_server_and_phone_deadlock"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist reconnectQualifiedNetwork()Z
    .registers 3

    .line 478
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.reconnect_qualified_network"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist refinePreferredDataProfileSelection()Z
    .registers 3

    .line 485
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda97;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda97;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.refine_preferred_data_profile_selection"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist relaxHoTeardown()Z
    .registers 3

    .line 492
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda74;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda74;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.relax_ho_teardown"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist removeCountryCodeFromLocalSingaporeCalls()Z
    .registers 3

    .line 499
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.remove_country_code_from_local_singapore_calls"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist reorganizeRoamingNotification()Z
    .registers 3

    .line 506
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.reorganize_roaming_notification"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist resetMobileNetworkSettings()Z
    .registers 3

    .line 513
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.reset_mobile_network_settings"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist resetPrimarySimDefaultValues()Z
    .registers 3

    .line 520
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda83;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda83;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.reset_primary_sim_default_values"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist roamingNotificationForSingleDataNetwork()Z
    .registers 3

    .line 527
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.roaming_notification_for_single_data_network"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist saferGetPhoneNumber()Z
    .registers 3

    .line 534
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda85;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda85;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.safer_get_phone_number"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist satelliteInternet()Z
    .registers 3

    .line 541
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.satellite_internet"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist satellitePersistentLogging()Z
    .registers 3

    .line 548
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.satellite_persistent_logging"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist setCarrierRestrictionStatus()Z
    .registers 3

    .line 555
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.set_carrier_restriction_status"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist setNoReplyTimerForCfnry()Z
    .registers 3

    .line 562
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.set_no_reply_timer_for_cfnry"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist setNumberOfSimForImsEnable()Z
    .registers 3

    .line 569
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda66;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda66;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.set_number_of_sim_for_ims_enable"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist showCallFailNotificationFor2gToggle()Z
    .registers 3

    .line 576
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda84;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda84;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.show_call_fail_notification_for_2g_toggle"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist showCallIdAndCallWaitingInAdditionalSettingsMenu()Z
    .registers 3

    .line 583
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.show_call_id_and_call_waiting_in_additional_settings_menu"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist simultaneousCallingIndications()Z
    .registers 3

    .line 590
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda76;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda76;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.simultaneous_calling_indications"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist slicingAdditionalErrorCodes()Z
    .registers 3

    .line 597
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.slicing_additional_error_codes"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist smsDomainSelectionEnabled()Z
    .registers 3

    .line 604
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.sms_domain_selection_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist stopSpammingEmergencyNotification()Z
    .registers 3

    .line 611
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda75;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda75;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.stop_spamming_emergency_notification"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist subscriptionUserAssociationQuery()Z
    .registers 3

    .line 618
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.subscription_user_association_query"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist supportNrSaRrcIdle()Z
    .registers 3

    .line 625
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.support_nr_sa_rrc_idle"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist supportPsimToEsimConversion()Z
    .registers 3

    .line 632
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.support_psim_to_esim_conversion"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist terminateActiveVideoCallWhenAcceptingSecondVideoCallAsAudioOnly()Z
    .registers 3

    .line 639
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.terminate_active_video_call_when_accepting_second_video_call_as_audio_only"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist unregisterSmsBroadcastReceiverFromCatService()Z
    .registers 3

    .line 646
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.unregister_sms_broadcast_receiver_from_cat_service"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist unthrottleCheckTransport()Z
    .registers 3

    .line 653
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.unthrottle_check_transport"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist updateImsServiceByGatheringProvisioningChanges()Z
    .registers 3

    .line 660
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda91;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda91;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.update_ims_service_by_gathering_provisioning_changes"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist updateRoamingStateToSetWfcMode()Z
    .registers 3

    .line 667
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda94;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda94;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.update_roaming_state_to_set_wfc_mode"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist useAlarmCallback()Z
    .registers 3

    .line 674
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.use_alarm_callback"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist useAospDomainSelectionService()Z
    .registers 3

    .line 681
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.use_aosp_domain_selection_service"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist useOemDomainSelectionService()Z
    .registers 3

    .line 688
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda69;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda69;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.use_oem_domain_selection_service"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist useRelaxedIdMatch()Z
    .registers 3

    .line 695
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.use_relaxed_id_match"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist vonrEnabledMetric()Z
    .registers 3

    .line 702
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda95;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda95;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.vonr_enabled_metric"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist workProfileApiSplit()Z
    .registers 3

    .line 709
    new-instance v0, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda89;

    invoke-direct {v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags$$ExternalSyntheticLambda89;-><init>()V

    const-string v1, "com.android.internal.telephony.flags.work_profile_api_split"

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
