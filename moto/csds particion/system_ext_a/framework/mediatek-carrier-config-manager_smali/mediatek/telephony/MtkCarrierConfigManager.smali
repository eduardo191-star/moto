.class public Lmediatek/telephony/MtkCarrierConfigManager;
.super Ljava/lang/Object;
.source "MtkCarrierConfigManager.java"


# static fields
.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkCarrierConfigMgr"

.field public static final blacklist MTK_KEY_ADD_MNOAPNS_INTO_ALLAPNLIST:Ljava/lang/String; = "mtk_key_add_mnoapns_into_allapnlist"

.field public static final blacklist MTK_KEY_ALLOW_AUTO_START_TIMER_FOR_CANCEL_UPGRADE_BOOL:Ljava/lang/String; = "mtk_allow_auto_start_timer_for_cancel_upgrade_bool"

.field public static final blacklist MTK_KEY_ALLOW_CALL_WHEN_OUT_OF_SERVICE_BOOL:Ljava/lang/String; = "mtk_allow_call_when_oos_bool"

.field public static final blacklist MTK_KEY_ALLOW_CANCEL_VIDEO_UPGRADE_BOOL:Ljava/lang/String; = "mtk_allow_cancel_video_upgrade_bool"

.field public static final blacklist MTK_KEY_ALLOW_EMERGENCY_CALL_IF_OOS_BOOL:Ljava/lang/String; = "mtk_allow_emergency_call_if_oos"

.field public static final blacklist MTK_KEY_ALLOW_EMERGENCY_CALL_RETRY_EMPTY_SLOT_BOOL:Ljava/lang/String; = "mtk_allow_emergency_call_retry_empty_slot_bool"

.field public static final blacklist MTK_KEY_ALLOW_ONE_VIDEO_CALL_ONLY_BOOL:Ljava/lang/String; = "mtk_allow_one_video_call_only_bool"

.field public static final blacklist MTK_KEY_ALLOW_ONE_WAY_VIDEO_BOOL:Ljava/lang/String; = "mtk_allow_one_way_video_bool"

.field public static final blacklist MTK_KEY_CARRIER_IGNORE_CLIR_WHEN_ECC_BOOL:Ljava/lang/String; = "mtk_ignore_clir_when_ecc"

.field public static final blacklist MTK_KEY_CARRIER_INTERNATIONAL_ROAMING_EXCEPTION_LIST_STRINGS:Ljava/lang/String; = "mtk_carrier_international_roaming_exception_list_strings"

.field public static final blacklist MTK_KEY_CARRIER_NEED_SHOW_ROAMING_ICON:Ljava/lang/String; = "mtk_key_carrier_need_show_roaming_icon"

.field public static final blacklist MTK_KEY_CARRIER_SS_QUERY_DELAY_TIME:Ljava/lang/String; = "mtk_carrier_ss_query_delay_time"

.field public static final blacklist MTK_KEY_CARRIER_SWITCH_WFC_MODE_REQUIRED_BOOL:Ljava/lang/String; = "mtk_carrier_switch_wfc_mode_required_bool"

.field public static final blacklist MTK_KEY_CARRIER_USE_IMS_FIRST_FOR_CALL_BOOL:Ljava/lang/String; = "mtk_use_ims_first_for_call_bool"

.field public static final blacklist MTK_KEY_CARRIER_VOLTE_IOT_FIREWALL_BOOL:Ljava/lang/String; = "mtk_volte_iot_firewall_enable_bool"

.field public static final blacklist MTK_KEY_CARRIER_WFC_SUPPORTS_IMS_PREFER_BOOL:Ljava/lang/String; = "mtk_carrier_wfc_supports_ims_prefer_bool"

.field public static final blacklist MTK_KEY_CNAP_DISPLAY_SUPPORTED_BOOL:Ljava/lang/String; = "mtk_cnap_display_supported_bool"

.field public static final blacklist MTK_KEY_DATA_FDN_SUPPORTED_BOOL:Ljava/lang/String; = "mtk_data_fdn_supported_bool"

.field public static final blacklist MTK_KEY_DISABLE_SIGNAL_STRENGTH_THRESHOLDS_BOOL:Ljava/lang/String; = "mtk_disable_signal_strength_thresholds_bool"

.field public static final blacklist MTK_KEY_DISABLE_VT_OVER_WIFI_BOOL:Ljava/lang/String; = "mtk_disable_vt_over_wifi_bool"

.field public static final blacklist MTK_KEY_DISABLE_WFC_AFTER_AUTH_FAIL:Ljava/lang/String; = "mtk_carrier_disable_wfc_after_auth_fail_bool"

.field public static final blacklist MTK_KEY_DISALLOW_OUTGOING_CALLS_DURING_CONFERENCE_BOOL:Ljava/lang/String; = "mtk_disallow_outgoing_calls_during_conference_bool"

.field public static final blacklist MTK_KEY_DISALLOW_OUTGOING_CALLS_DURING_VIDEO_OR_VOICE_CALL_BOOL:Ljava/lang/String; = "mtk_disallow_outgoing_calls_during_video_or_voice_call_bool"

.field public static final blacklist MTK_KEY_DOMESTIC_ROAMING_ENABLED_ONLY_BY_MOBILE_DATA_SETTING:Ljava/lang/String; = "mtk_domestic_roaming_enabled_only_by_mobile_data_setting"

.field public static final blacklist MTK_KEY_DOMESTIC_ROAMING_ENABLED_ONLY_BY_MOBILE_DATA_SETTING_CHECK_NW_PLMN:Ljava/lang/String; = "mtk_domestic_roaming_enabled_only_by_mobile_data_setting_check_nw_plmn"

.field public static final blacklist MTK_KEY_EARLY_VIDEO_CONFIG_STRING_ARRAY:Ljava/lang/String; = "mtk_key_early_video_config_string_array"

.field public static final blacklist MTK_KEY_EMC_RTT_GUARD_TIMER_BOOL:Ljava/lang/String; = "mtk_emc_rtt_guard_timer_bool"

.field public static final blacklist MTK_KEY_HANDLE_DIALING_DATA_DURING_CALL_BOOL:Ljava/lang/String; = "mtk_handle_dialing_data_during_call_bool"

.field public static final blacklist MTK_KEY_IGNORE_DATA_ROAMING_FOR_VIDEO_CALLS:Ljava/lang/String; = "mtk_ignore_data_roaming_for_video_calls"

.field public static final blacklist MTK_KEY_IMS_NO_CONF_REQ_AFTER_MAX_CONNECTION_BOOL:Ljava/lang/String; = "mtk_no_merge_req_after_max_connection"

.field public static final blacklist MTK_KEY_IMS_NO_SIP_MESSAGE_ON_PAUSE_VIDEO_BOOL:Ljava/lang/String; = "mtk_no_sip_message_on_pause_video_bool"

.field public static final blacklist MTK_KEY_IMS_SUPPORT_AUTO_DECLINE_UPGRADE_REQUEST_BOOL:Ljava/lang/String; = "mtk_support_auto_decline_upgrade_request_bool"

.field public static final blacklist MTK_KEY_IMS_VIDEO_CONFERENCE_SIZE_LIMIT_INT:Ljava/lang/String; = "mtk_ims_video_conference_size_limit_int"

.field public static final blacklist MTK_KEY_INTL_ROAMING_ENABLED_ONLY_BY_ROAMING_DATA_SETTING:Ljava/lang/String; = "mtk_intl_roaming_enabled_only_by_roaming_data_setting"

.field public static final blacklist MTK_KEY_MT_RTT_WITHOUT_PRECONDITION_BOOL:Ljava/lang/String; = "mtk_mt_rtt_without_precondition_bool"

.field public static final blacklist MTK_KEY_MULTI_RTT_CALLS_SUPPORTED_BOOL:Ljava/lang/String; = "mtk_multi_rtt_calls_supported_bool"

.field public static final blacklist MTK_KEY_NR_ADVANCED_PHYSICAL_CHANNEL_CONFIG_ITEMS_COUNT_INT:Ljava/lang/String; = "mtk_nr_advanced_physical_channel_config_items_count_int"

.field public static final blacklist MTK_KEY_OTASP_CALL_NUMBER_STRING:Ljava/lang/String; = "mtk_key_otasp_call_number_string"

.field public static final blacklist MTK_KEY_RATCHET_NR_BANDWIDTH_BOOL:Ljava/lang/String; = "mtk_key_ratchet_nr_bandwidth_bool"

.field public static final blacklist MTK_KEY_RESUME_HOLD_CALL_AFTER_ACTIVE_CALL_END_BY_REMOTE:Ljava/lang/String; = "mtk_resume_hold_call_after_active_call_end_by_remote"

.field public static final blacklist MTK_KEY_ROAMING_BAR_GUARD_BOOL:Ljava/lang/String; = "mtk_key_roaming_bar_guard_bool"

.field public static final blacklist MTK_KEY_RTT_AUDIO_INDICATION_SUPPORTED_BOOL:Ljava/lang/String; = "mtk_rtt_audio_indication_supported_bool"

.field public static final blacklist MTK_KEY_RTT_AUTO_ACCEPT_REQUEST_BOOL:Ljava/lang/String; = "mtk_rtt_auto_accept_request_bool"

.field public static final blacklist MTK_KEY_RTT_VIDEO_SWITCH_SUPPORTED_BOOL:Ljava/lang/String; = "mtk_rtt_video_switch_supported_bool"

.field public static final blacklist MTK_KEY_SA_NR_ADVANCED_SPECIAL_BANDS_COMBINATION_ARRAY:Ljava/lang/String; = "mtk_sa_nr_advanced_special_bands_combinations_array"

.field public static final blacklist MTK_KEY_SEND_NETWORK_COVERAGE_LOST:Ljava/lang/String; = "mtk_send_network_coverage_lost"

.field public static final blacklist MTK_KEY_SHOW_45G_OPTIONS:Ljava/lang/String; = "mtk_key_show_45g_options"

.field public static final blacklist MTK_KEY_SHOW_MERGE_ON_PARTICIPANT:Ljava/lang/String; = "mtk_show_merge_button_on_conference_participant"

.field public static final blacklist MTK_KEY_SHOW_TOAST_WHEN_CONFERENCE_FULL_BOOL:Ljava/lang/String; = "mtk_show_toast_when_conference_full"

.field public static final blacklist MTK_KEY_SINGLE_CALL_AFTER_CONFERENCE_SRVCC:Ljava/lang/String; = "mtk_single_call_after_conference_srvcc"

.field public static final blacklist MTK_KEY_SKIP_DATA_STALL_APN_LIST_STRINGS:Ljava/lang/String; = "mtk_skip_data_stall_apn_list_strings"

.field public static final blacklist MTK_KEY_SKIP_ROAMING_DATA_ON_IWLAN_APN_TYPES_INT_ARRAY:Ljava/lang/String; = "mtk_skip_roaming_data_on_iwlan_apn_types_int_array"

.field public static final blacklist MTK_KEY_SMS_SUPPORTS_T911_LOCATION_BOOL:Ljava/lang/String; = "mtk_carrier_sms_supports_t911_location_bool"

.field public static final blacklist MTK_KEY_SMS_TEST_EMERGENCY_NUMBER_STRING:Ljava/lang/String; = "mtk_carrier_sms_test_emergency_number_string"

.field public static final blacklist MTK_KEY_SPECIAL_CONSTRAINT_FOR_IMS_VIDEO_CONFERENCE:Ljava/lang/String; = "mtk_special_constraint_for_ims_video_conference"

.field public static final blacklist MTK_KEY_SUPPORT_ENHANCED_CALL_BLOCKING_BOOL:Ljava/lang/String; = "mtk_support_enhanced_call_blocking_bool"

.field public static final blacklist MTK_KEY_SUPPORT_VT_SS_BOOL:Ljava/lang/String; = "mtk_support_vt_ss_bool"

.field public static final blacklist MTK_KEY_TEST_SIM_MTU_VALUE_INT:Ljava/lang/String; = "mtk_test_sim_mtu_value_int"

.field public static final blacklist MTK_KEY_TIMER_FOR_CANCEL_UPGRADE_INT:Ljava/lang/String; = "mtk_timer_for_cancel_upgrade_int"

.field public static final blacklist MTK_KEY_TIMER_FOR_DECLINE_UPGRADE_INT:Ljava/lang/String; = "mtk_timer_for_decline_upgrade_int"

.field public static final blacklist MTK_KEY_VIDEO_CALL_BACKGROUND_TRANSMISSION:Ljava/lang/String; = "mtk_video_call_background_transmission"

.field public static final blacklist MTK_KEY_VOLTE_CONFERENCE_ENHANCED_ENABLE_BOOL:Ljava/lang/String; = "mtk_volte_conference_enhanced_enable_bool"

.field public static final blacklist MTK_KEY_VT_DIALPAD_SUPPORT_BOOL:Ljava/lang/String; = "mtk_vt_dialpad_support_bool"

.field public static final blacklist MTK_KEY_VT_DISPLAY_HOLD_VIDEO_CALL_BOOL:Ljava/lang/String; = "mtk_vt_display_hold_video_call_bool"

.field public static final blacklist MTK_KEY_VT_DOWNGRADE_IN_BAD_BITRATE:Ljava/lang/String; = "mtk_key_vt_downgrade_in_bad_bitrate"

.field public static final blacklist MTK_KEY_VT_MT_RINGTONE_SUPPORT_BOOL:Ljava/lang/String; = "mtk_vt_mt_ringtone_support_bool"

.field public static final blacklist MTK_KEY_VT_NOTIFICATION_RINGTONE_SUPPORT_BOOL:Ljava/lang/String; = "mtk_vt_notification_ringtone_support_bool"

.field public static final blacklist MTK_KEY_VT_OVER_WIFI_CHECK_DATA_ENABLE_BOOL:Ljava/lang/String; = "mtk_vt_over_wifi_check_data_enable_bool"

.field public static final blacklist MTK_KEY_VT_OVER_WIFI_CHECK_VOLTE_ENABLE_BOOL:Ljava/lang/String; = "mtk_vt_over_wifi_check_volte_enable_bool"

.field public static final blacklist MTK_KEY_VT_OVER_WIFI_CHECK_WFC_ENABLE_BOOL:Ljava/lang/String; = "mtk_vt_over_wifi_check_wfc_enable_bool"

.field public static final blacklist MTK_KEY_WFC_GET_CONFIDENCE_LEVEL:Ljava/lang/String; = "mtk_carrier_wfc_get_confidence_level"

.field public static final blacklist MTK_KEY_WFC_GET_LOCATION_ALWAYS:Ljava/lang/String; = "mtk_carrier_wfc_get_location_always"

.field public static final blacklist MTK_KEY_WFC_LOCAL_ECC_NUMBERS:Ljava/lang/String; = "mtk_carrier_wfc_local_ecc_numbers"

.field public static final blacklist MTK_KEY_WFC_LOCATION_RESPONSE_TIMEOUT:Ljava/lang/String; = "mtk_carrier_wfc_location_response_timeout"

.field public static final blacklist MTK_KEY_WFC_MODE_DOMESTIC_ROMAING_TO_HOME:Ljava/lang/String; = "mtk_carrier_wfc_mode_domestic_roaming_to_home"

.field public static final blacklist MTK_KEY_WFC_REMOVE_PREFERENCE_MODE_BOOL:Ljava/lang/String; = "mtk_wfc_remove_preference_mode_bool"

.field public static final blacklist MTK_KEY_WOS_SUPPORT_WFC_IN_FLIGHTMODE:Ljava/lang/String; = "mtk_wos_flight_mode_support_bool"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 639
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 640
    return-void
.end method

.method public static blacklist putDefault(Landroid/os/PersistableBundle;)V
    .registers 20
    .param p0, "sDefaults"    # Landroid/os/PersistableBundle;

    .line 646
    move-object/from16 v0, p0

    const-string v1, "vonr_enabled_bool"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 648
    const-string v1, "carrier_volte_available_bool"

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 650
    const-string v1, "carrier_vt_available_bool"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 652
    const-string v1, "carrier_wfc_ims_available_bool"

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 653
    const-string v1, "mtk_volte_conference_enhanced_enable_bool"

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 654
    const-string v1, "mtk_allow_one_video_call_only_bool"

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 655
    const-string v1, ""

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "mtk_carrier_international_roaming_exception_list_strings"

    invoke-virtual {v0, v5, v4}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 658
    const-string v4, "mtk_wfc_remove_preference_mode_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 659
    const-string v4, "mtk_carrier_wfc_supports_ims_prefer_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 661
    const-string v4, "mtk_support_vt_ss_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 663
    const-string v4, "mtk_allow_one_way_video_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 666
    const-string v4, "mtk_allow_cancel_video_upgrade_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 668
    const-string v4, "mtk_allow_auto_start_timer_for_cancel_upgrade_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 670
    const-string v4, "mtk_timer_for_cancel_upgrade_int"

    const/16 v5, 0x14

    invoke-virtual {v0, v4, v5}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 672
    const-string v4, "mtk_timer_for_decline_upgrade_int"

    invoke-virtual {v0, v4, v5}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 675
    const-string v4, "support_pause_ims_video_calls_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 677
    const-string v4, "ignore_data_enabled_changed_for_video_calls"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 679
    const-string v4, "mtk_domestic_roaming_enabled_only_by_mobile_data_setting"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 680
    const-string v4, "mtk_domestic_roaming_enabled_only_by_mobile_data_setting_check_nw_plmn"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 682
    const-string v4, "mtk_intl_roaming_enabled_only_by_roaming_data_setting"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 684
    const-string v4, "mtk_carrier_ss_query_delay_time"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 686
    const-string v4, "mtk_key_roaming_bar_guard_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 688
    const-string v4, "mtk_video_call_background_transmission"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 689
    const-string v4, "mtk_carrier_switch_wfc_mode_required_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 690
    const-string v4, "mtk_single_call_after_conference_srvcc"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 691
    const-string v4, "mtk_ignore_clir_when_ecc"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 692
    const-string v4, "mtk_use_ims_first_for_call_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 695
    const-string v4, "mtk_key_add_mnoapns_into_allapnlist"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 697
    const-string v4, "mtk_wos_flight_mode_support_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 700
    const-string v4, "mtk_carrier_wfc_mode_domestic_roaming_to_home"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 703
    const-string v4, "mtk_carrier_wfc_get_location_always"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 706
    const-string v4, "mtk_carrier_wfc_local_ecc_numbers"

    invoke-virtual {v0, v4, v5}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 709
    const-string v4, "mtk_carrier_wfc_get_confidence_level"

    const/16 v5, 0x44

    invoke-virtual {v0, v4, v5}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 712
    const-string v4, "mtk_carrier_wfc_location_response_timeout"

    const v5, 0xd6d8

    invoke-virtual {v0, v4, v5}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 715
    const-string v4, "mtk_carrier_disable_wfc_after_auth_fail_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 718
    const-string v4, "mtk_show_toast_when_conference_full"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 721
    const-string v4, "mtk_no_merge_req_after_max_connection"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 724
    const-string v4, "mtk_key_carrier_need_show_roaming_icon"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 727
    const-string v4, "mtk_disable_vt_over_wifi_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 731
    const-string v4, "allow_hold_call_during_emergency_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 734
    const-string v4, "gsm_cdma_calls_can_be_hd_audio"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 737
    const-string v4, "config_show_orig_dial_string_for_cdma"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 741
    const-string v4, "mtk_allow_emergency_call_retry_empty_slot_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 745
    const-string v4, "mtk_carrier_sms_supports_t911_location_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 747
    const-string v4, "mtk_carrier_sms_test_emergency_number_string"

    invoke-virtual {v0, v4, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 750
    const-string v4, "call_barring_visibility_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 753
    const-string v4, "mtk_no_sip_message_on_pause_video_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 756
    const-string v4, "mtk_vt_dialpad_support_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 759
    const-string v4, "mtk_resume_hold_call_after_active_call_end_by_remote"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 762
    const-string v4, "mtk_support_auto_decline_upgrade_request_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 765
    const-string v4, "mtk_ignore_data_roaming_for_video_calls"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 767
    const-string v4, "mtk_ims_video_conference_size_limit_int"

    const/4 v5, 0x5

    invoke-virtual {v0, v4, v5}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 768
    const-string v4, "mtk_special_constraint_for_ims_video_conference"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 771
    const-string v4, "mtk_key_show_45g_options"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 773
    const-string v4, "rtt_supported_for_vt_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 774
    const-string v4, "rtt_upgrade_supported_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 775
    const-string v4, "rtt_downgrade_supported_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 777
    const-string v4, "mtk_rtt_video_switch_supported_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 779
    const-string v4, "mtk_rtt_auto_accept_request_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 781
    const-string v4, "mtk_multi_rtt_calls_supported_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 783
    const-string v4, "mtk_emc_rtt_guard_timer_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 785
    const-string v4, "mtk_mt_rtt_without_precondition_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 787
    const-string v4, "mtk_rtt_audio_indication_supported_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 790
    const-string v4, "mtk_vt_over_wifi_check_data_enable_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 792
    const-string v4, "mtk_vt_over_wifi_check_wfc_enable_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 794
    const-string v4, "mtk_vt_over_wifi_check_volte_enable_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 797
    const-string v4, "mtk_support_enhanced_call_blocking_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 800
    const-string v4, "show_4g_for_lte_data_icon_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 803
    const-string v4, "mtk_disallow_outgoing_calls_during_video_or_voice_call_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 806
    const-string v4, "mtk_disallow_outgoing_calls_during_conference_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 809
    const-string v4, "mtk_key_otasp_call_number_string"

    invoke-virtual {v0, v4, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 812
    const-string v4, "gps.nfw_proxy_apps"

    const-string v5, "com.mediatek.gnss.nonframeworklbs"

    invoke-virtual {v0, v4, v5}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 816
    const-string v4, "com.android.carrierdefaultapp/.CarrierDefaultBroadcastReceiver:com.android.internal.telephony.CARRIER_SIGNAL_RESET"

    const-string v5, "com.mediatek.ims.pco/.PCOBootCompletedReceiver:com.android.internal.telephony.CARRIER_SIGNAL_PCO_VALUE"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "carrier_app_wake_signal_config"

    invoke-virtual {v0, v5, v4}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 824
    const-string v4, "mtk_show_merge_button_on_conference_participant"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 827
    const-string v4, "mtk_key_vt_downgrade_in_bad_bitrate"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 830
    const-string v4, "mtk_key_early_video_config_string_array"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 833
    const-string v4, "mtk_vt_mt_ringtone_support_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 836
    const-string v4, "mtk_vt_notification_ringtone_support_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 839
    const-string v4, "mtk_cnap_display_supported_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 842
    const-string v4, "mtk_vt_display_hold_video_call_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 845
    const-string v4, "mtk_send_network_coverage_lost"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 848
    const-string v4, "mtk_handle_dialing_data_during_call_bool"

    invoke-virtual {v0, v4, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 851
    const-string v4, "mtk_data_fdn_supported_bool"

    invoke-virtual {v0, v4, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 853
    const-string v4, "mtk_skip_data_stall_apn_list_strings"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 857
    const-string v17, "bip:80"

    const-string v18, "vsim:80"

    const-string v5, "eims:90"

    const-string v6, "supl:80"

    const-string v7, "mms:70"

    const-string v8, "xcap:70"

    const-string v9, "cbs:50"

    const-string v10, "mcx:50"

    const-string v11, "fota:50"

    const-string v12, "ims:40"

    const-string v13, "dun:30"

    const-string v14, "enterprise:20"

    const-string v15, "internet:20"

    const-string v16, "rcs:80"

    filled-new-array/range {v5 .. v18}, [Ljava/lang/String;

    move-result-object v1

    const-string v4, "telephony_network_capability_priorities_string_array"

    invoke-virtual {v0, v4, v1}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 865
    const-string v1, "mtk_volte_iot_firewall_enable_bool"

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 868
    const-string v1, "mtk_skip_roaming_data_on_iwlan_apn_types_int_array"

    new-array v4, v3, [I

    invoke-virtual {v0, v1, v4}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 871
    const-string v1, "capabilities=internet|enterprise|dun|fota, retry_interval=2500|3000|5000|10000|15000|20000|40000|60000|120000|240000|600000|1200000|1800000, maximum_retries=20"

    const-string v4, "capabilities=ims|eims, retry_interval=0, maximum_retries=0"

    const-string v5, "capabilities=vsim, retry_interval=1000, maximum_retries=20"

    const-string v6, "permanent_fail_causes=8|27|28|29|30|32|33|35|50|51|111|-5|-6|65537|65538|-3|65543|65547|2252|2253|2254, retry_interval=2500"

    const-string v7, "capabilities=mms|supl|cbs, retry_interval=2000"

    filled-new-array {v5, v6, v7, v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const-string v4, "telephony_data_setup_retry_rules_string_array"

    invoke-virtual {v0, v4, v1}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 889
    const-string v1, "mtk_test_sim_mtu_value_int"

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 890
    const-string v1, "data_switch_validation_timeout_long"

    const-wide/16 v4, 0x1b58

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 893
    const-string v1, "config_ims_mmtel_package_override_string"

    const-string v4, "com.mediatek.ims"

    invoke-virtual {v0, v1, v4}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 894
    const-string v1, "config_ims_rcs_package_override_string"

    invoke-virtual {v0, v1, v4}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 896
    const-string v1, "mtk_allow_call_when_oos_bool"

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 897
    const-string v1, "mtk_key_ratchet_nr_bandwidth_bool"

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 898
    const-string v1, "mtk_allow_emergency_call_if_oos"

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 900
    const-string v1, "mtk_disable_signal_strength_thresholds_bool"

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 901
    const-string v1, "mtk_nr_advanced_physical_channel_config_items_count_int"

    invoke-virtual {v0, v1, v3}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 902
    const-string v1, "mtk_sa_nr_advanced_special_bands_combinations_array"

    new-array v2, v3, [Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 904
    const-string v1, "gps.supl_port"

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 905
    return-void
.end method
