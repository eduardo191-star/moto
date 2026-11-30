.class public Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;",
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
    .registers 70
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 15
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;>;>;"
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 496
    new-instance v1, Ljava/util/HashSet;

    const-string v66, "com.android.wifi.flags.wificond_to_nl80211_migration"

    const-string v67, ""

    const-string v2, "com.android.wifi.flags.allow_override_max_ndp_session"

    const-string v3, "com.android.wifi.flags.android_v_wifi_api"

    const-string v4, "com.android.wifi.flags.anqp_request_wait_for_response"

    const-string v5, "com.android.wifi.flags.ap_isolate"

    const-string v6, "com.android.wifi.flags.autojoin_restriction_security_types_api"

    const-string v7, "com.android.wifi.flags.aware_ingress_egress_distance"

    const-string v8, "com.android.wifi.flags.aware_pairing"

    const-string v9, "com.android.wifi.flags.aware_periodic_ranging_intervals"

    const-string v10, "com.android.wifi.flags.band_optimization_control"

    const-string v11, "com.android.wifi.flags.bssid_blocklist_for_suggestion"

    const-string v12, "com.android.wifi.flags.d2d_when_infra_sta_off"

    const-string v13, "com.android.wifi.flags.delay_save_to_store"

    const-string v14, "com.android.wifi.flags.delayed_carrier_network_selection"

    const-string v15, "com.android.wifi.flags.external_approver_support_for_wfdr2_password_based_bootstrapping"

    const-string v16, "com.android.wifi.flags.feed_internal_score_to_external_scorer"

    const-string v17, "com.android.wifi.flags.feed_more_data_to_external_scorer"

    const-string v18, "com.android.wifi.flags.filter_carrier_networks_while_in_motion"

    const-string v19, "com.android.wifi.flags.get_bssid_blocklist_api"

    const-string v20, "com.android.wifi.flags.get_channel_width_api"

    const-string v21, "com.android.wifi.flags.get_config_empty_reason"

    const-string v22, "com.android.wifi.flags.get_supported_interface_names"

    const-string v23, "com.android.wifi.flags.icm_dialog_timeout"

    const-string v24, "com.android.wifi.flags.improve_ranging_api"

    const-string v25, "com.android.wifi.flags.last_caller_26q2"

    const-string v26, "com.android.wifi.flags.local_only_connection_optimization"

    const-string v27, "com.android.wifi.flags.local_only_disconnect_reason"

    const-string v28, "com.android.wifi.flags.mainline_supplicant"

    const-string v29, "com.android.wifi.flags.ml_scorer_in_wifi_fw"

    const-string v30, "com.android.wifi.flags.mlo_link_speed_api"

    const-string v31, "com.android.wifi.flags.mlo_sap"

    const-string v32, "com.android.wifi.flags.monitor_intent_for_all_users"

    const-string v33, "com.android.wifi.flags.multi_peer_aware_datapath"

    const-string v34, "com.android.wifi.flags.multi_user_wifi_enhancement"

    const-string v35, "com.android.wifi.flags.multiple_mld_on_sap_supported"

    const-string v36, "com.android.wifi.flags.network_provider_battery_charging_status"

    const-string v37, "com.android.wifi.flags.nl80211_proxy_enabled"

    const-string v38, "com.android.wifi.flags.p2p_dialog2"

    const-string v39, "com.android.wifi.flags.proximity_ranging"

    const-string v40, "com.android.wifi.flags.proximity_ranging_impl"

    const-string v41, "com.android.wifi.flags.public_bands_for_lohs"

    const-string v42, "com.android.wifi.flags.public_ssid_bssid_passphrase_for_do_carrier_tethering"

    const-string v43, "com.android.wifi.flags.refresh_mac_randomization_api"

    const-string v44, "com.android.wifi.flags.restrict_autojoin_callback_api"

    const-string v45, "com.android.wifi.flags.rsn_overriding"

    const-string v46, "com.android.wifi.flags.rtt_busy_try_later_api"

    const-string v47, "com.android.wifi.flags.scan_optimization_with_mobility_change"

    const-string v48, "com.android.wifi.flags.secure_ranging"

    const-string v49, "com.android.wifi.flags.send_service_specific_info_in_bootstrapping_request"

    const-string v50, "com.android.wifi.flags.set_pairing_discovery_channel_frequency"

    const-string v51, "com.android.wifi.flags.shared_connectivity_broadcast_receiver_test_api"

    const-string v52, "com.android.wifi.flags.single_wifi_thread"

    const-string v53, "com.android.wifi.flags.softap_config_store_max_channel_width"

    const-string v54, "com.android.wifi.flags.softap_disconnect_reason"

    const-string v55, "com.android.wifi.flags.test_flag_function"

    const-string v56, "com.android.wifi.flags.un_deprecated_wificonfiguration"

    const-string v57, "com.android.wifi.flags.upgrade_single_6ghz_hotspot_to_dual_band"

    const-string v58, "com.android.wifi.flags.wep_disabled_in_apm"

    const-string v59, "com.android.wifi.flags.wifi_aware_supplicant_solution"

    const-string v60, "com.android.wifi.flags.wifi_direct_r2"

    const-string v61, "com.android.wifi.flags.wifi_lock_activated_by_p2p_or_aware"

    const-string v62, "com.android.wifi.flags.wifi_p2p_connection_info"

    const-string v63, "com.android.wifi.flags.wifi_pno_scan_schedule_api"

    const-string v64, "com.android.wifi.flags.wifi_scorer_new_stats_collection"

    const-string v65, "com.android.wifi.flags.wifi_state_changed_listener"

    filled-new-array/range {v2 .. v67}, [Ljava/lang/String;

    move-result-object v2

    .line 497
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 16
    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 17
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 2

    .line 419
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public blacklist allowOverrideMaxNdpSession()Z
    .registers 3

    .line 21
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;-><init>()V

    const-string v1, "com.android.wifi.flags.allow_override_max_ndp_session"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist androidVWifiApi()Z
    .registers 3

    .line 27
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;-><init>()V

    const-string v1, "com.android.wifi.flags.android_v_wifi_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist anqpRequestWaitForResponse()Z
    .registers 3

    .line 33
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "com.android.wifi.flags.anqp_request_wait_for_response"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist apIsolate()Z
    .registers 3

    .line 39
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;-><init>()V

    const-string v1, "com.android.wifi.flags.ap_isolate"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist autojoinRestrictionSecurityTypesApi()Z
    .registers 3

    .line 45
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "com.android.wifi.flags.autojoin_restriction_security_types_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist awareIngressEgressDistance()Z
    .registers 3

    .line 51
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;-><init>()V

    const-string v1, "com.android.wifi.flags.aware_ingress_egress_distance"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist awarePairing()Z
    .registers 3

    .line 57
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;-><init>()V

    const-string v1, "com.android.wifi.flags.aware_pairing"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist awarePeriodicRangingIntervals()Z
    .registers 3

    .line 63
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;-><init>()V

    const-string v1, "com.android.wifi.flags.aware_periodic_ranging_intervals"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist bandOptimizationControl()Z
    .registers 3

    .line 69
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;-><init>()V

    const-string v1, "com.android.wifi.flags.band_optimization_control"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist bssidBlocklistForSuggestion()Z
    .registers 3

    .line 75
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;-><init>()V

    const-string v1, "com.android.wifi.flags.bssid_blocklist_for_suggestion"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist d2dWhenInfraStaOff()Z
    .registers 3

    .line 81
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;-><init>()V

    const-string v1, "com.android.wifi.flags.d2d_when_infra_sta_off"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist delaySaveToStore()Z
    .registers 3

    .line 87
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "com.android.wifi.flags.delay_save_to_store"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist delayedCarrierNetworkSelection()Z
    .registers 3

    .line 93
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;-><init>()V

    const-string v1, "com.android.wifi.flags.delayed_carrier_network_selection"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist externalApproverSupportForWfdr2PasswordBasedBootstrapping()Z
    .registers 3

    .line 99
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;-><init>()V

    const-string v1, "com.android.wifi.flags.external_approver_support_for_wfdr2_password_based_bootstrapping"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist feedInternalScoreToExternalScorer()Z
    .registers 3

    .line 105
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;-><init>()V

    const-string v1, "com.android.wifi.flags.feed_internal_score_to_external_scorer"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist feedMoreDataToExternalScorer()Z
    .registers 3

    .line 111
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;-><init>()V

    const-string v1, "com.android.wifi.flags.feed_more_data_to_external_scorer"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist filterCarrierNetworksWhileInMotion()Z
    .registers 3

    .line 117
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda64;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda64;-><init>()V

    const-string v1, "com.android.wifi.flags.filter_carrier_networks_while_in_motion"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getBssidBlocklistApi()Z
    .registers 3

    .line 123
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "com.android.wifi.flags.get_bssid_blocklist_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getChannelWidthApi()Z
    .registers 3

    .line 129
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;-><init>()V

    const-string v1, "com.android.wifi.flags.get_channel_width_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getConfigEmptyReason()Z
    .registers 3

    .line 135
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "com.android.wifi.flags.get_config_empty_reason"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 67
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 427
    const-string v64, "com.android.wifi.flags.wifi_state_changed_listener"

    const-string v65, "com.android.wifi.flags.wificond_to_nl80211_migration"

    const-string v1, "com.android.wifi.flags.allow_override_max_ndp_session"

    const-string v2, "com.android.wifi.flags.android_v_wifi_api"

    const-string v3, "com.android.wifi.flags.anqp_request_wait_for_response"

    const-string v4, "com.android.wifi.flags.ap_isolate"

    const-string v5, "com.android.wifi.flags.autojoin_restriction_security_types_api"

    const-string v6, "com.android.wifi.flags.aware_ingress_egress_distance"

    const-string v7, "com.android.wifi.flags.aware_pairing"

    const-string v8, "com.android.wifi.flags.aware_periodic_ranging_intervals"

    const-string v9, "com.android.wifi.flags.band_optimization_control"

    const-string v10, "com.android.wifi.flags.bssid_blocklist_for_suggestion"

    const-string v11, "com.android.wifi.flags.d2d_when_infra_sta_off"

    const-string v12, "com.android.wifi.flags.delay_save_to_store"

    const-string v13, "com.android.wifi.flags.delayed_carrier_network_selection"

    const-string v14, "com.android.wifi.flags.external_approver_support_for_wfdr2_password_based_bootstrapping"

    const-string v15, "com.android.wifi.flags.feed_internal_score_to_external_scorer"

    const-string v16, "com.android.wifi.flags.feed_more_data_to_external_scorer"

    const-string v17, "com.android.wifi.flags.filter_carrier_networks_while_in_motion"

    const-string v18, "com.android.wifi.flags.get_bssid_blocklist_api"

    const-string v19, "com.android.wifi.flags.get_channel_width_api"

    const-string v20, "com.android.wifi.flags.get_config_empty_reason"

    const-string v21, "com.android.wifi.flags.get_supported_interface_names"

    const-string v22, "com.android.wifi.flags.icm_dialog_timeout"

    const-string v23, "com.android.wifi.flags.improve_ranging_api"

    const-string v24, "com.android.wifi.flags.last_caller_26q2"

    const-string v25, "com.android.wifi.flags.local_only_connection_optimization"

    const-string v26, "com.android.wifi.flags.local_only_disconnect_reason"

    const-string v27, "com.android.wifi.flags.mainline_supplicant"

    const-string v28, "com.android.wifi.flags.ml_scorer_in_wifi_fw"

    const-string v29, "com.android.wifi.flags.mlo_link_speed_api"

    const-string v30, "com.android.wifi.flags.mlo_sap"

    const-string v31, "com.android.wifi.flags.monitor_intent_for_all_users"

    const-string v32, "com.android.wifi.flags.multi_peer_aware_datapath"

    const-string v33, "com.android.wifi.flags.multi_user_wifi_enhancement"

    const-string v34, "com.android.wifi.flags.multiple_mld_on_sap_supported"

    const-string v35, "com.android.wifi.flags.network_provider_battery_charging_status"

    const-string v36, "com.android.wifi.flags.nl80211_proxy_enabled"

    const-string v37, "com.android.wifi.flags.p2p_dialog2"

    const-string v38, "com.android.wifi.flags.proximity_ranging"

    const-string v39, "com.android.wifi.flags.proximity_ranging_impl"

    const-string v40, "com.android.wifi.flags.public_bands_for_lohs"

    const-string v41, "com.android.wifi.flags.public_ssid_bssid_passphrase_for_do_carrier_tethering"

    const-string v42, "com.android.wifi.flags.refresh_mac_randomization_api"

    const-string v43, "com.android.wifi.flags.restrict_autojoin_callback_api"

    const-string v44, "com.android.wifi.flags.rsn_overriding"

    const-string v45, "com.android.wifi.flags.rtt_busy_try_later_api"

    const-string v46, "com.android.wifi.flags.scan_optimization_with_mobility_change"

    const-string v47, "com.android.wifi.flags.secure_ranging"

    const-string v48, "com.android.wifi.flags.send_service_specific_info_in_bootstrapping_request"

    const-string v49, "com.android.wifi.flags.set_pairing_discovery_channel_frequency"

    const-string v50, "com.android.wifi.flags.shared_connectivity_broadcast_receiver_test_api"

    const-string v51, "com.android.wifi.flags.single_wifi_thread"

    const-string v52, "com.android.wifi.flags.softap_config_store_max_channel_width"

    const-string v53, "com.android.wifi.flags.softap_disconnect_reason"

    const-string v54, "com.android.wifi.flags.test_flag_function"

    const-string v55, "com.android.wifi.flags.un_deprecated_wificonfiguration"

    const-string v56, "com.android.wifi.flags.upgrade_single_6ghz_hotspot_to_dual_band"

    const-string v57, "com.android.wifi.flags.wep_disabled_in_apm"

    const-string v58, "com.android.wifi.flags.wifi_aware_supplicant_solution"

    const-string v59, "com.android.wifi.flags.wifi_direct_r2"

    const-string v60, "com.android.wifi.flags.wifi_lock_activated_by_p2p_or_aware"

    const-string v61, "com.android.wifi.flags.wifi_p2p_connection_info"

    const-string v62, "com.android.wifi.flags.wifi_pno_scan_schedule_api"

    const-string v63, "com.android.wifi.flags.wifi_scorer_new_stats_collection"

    filled-new-array/range {v1 .. v65}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getSupportedInterfaceNames()Z
    .registers 3

    .line 141
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;-><init>()V

    const-string v1, "com.android.wifi.flags.get_supported_interface_names"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method protected blacklist getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z
    .registers 4
    .param p1, "flagName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 423
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;>;"
    iget-object v0, p0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist icmDialogTimeout()Z
    .registers 3

    .line 147
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "com.android.wifi.flags.icm_dialog_timeout"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist improveRangingApi()Z
    .registers 3

    .line 153
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;-><init>()V

    const-string v1, "com.android.wifi.flags.improve_ranging_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 410
    iget-object v0, p0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 411
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->isOptimizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 412
    const/4 v0, 0x1

    return v0

    .line 414
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist lastCaller26q2()Z
    .registers 3

    .line 159
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;-><init>()V

    const-string v1, "com.android.wifi.flags.last_caller_26q2"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist localOnlyConnectionOptimization()Z
    .registers 3

    .line 165
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;-><init>()V

    const-string v1, "com.android.wifi.flags.local_only_connection_optimization"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist localOnlyDisconnectReason()Z
    .registers 3

    .line 171
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "com.android.wifi.flags.local_only_disconnect_reason"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist mainlineSupplicant()Z
    .registers 3

    .line 177
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;-><init>()V

    const-string v1, "com.android.wifi.flags.mainline_supplicant"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist mlScorerInWifiFw()Z
    .registers 3

    .line 183
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "com.android.wifi.flags.ml_scorer_in_wifi_fw"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist mloLinkSpeedApi()Z
    .registers 3

    .line 189
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;-><init>()V

    const-string v1, "com.android.wifi.flags.mlo_link_speed_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist mloSap()Z
    .registers 3

    .line 195
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;-><init>()V

    const-string v1, "com.android.wifi.flags.mlo_sap"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist monitorIntentForAllUsers()Z
    .registers 3

    .line 201
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;-><init>()V

    const-string v1, "com.android.wifi.flags.monitor_intent_for_all_users"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist multiPeerAwareDatapath()Z
    .registers 3

    .line 207
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;-><init>()V

    const-string v1, "com.android.wifi.flags.multi_peer_aware_datapath"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist multiUserWifiEnhancement()Z
    .registers 3

    .line 213
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;-><init>()V

    const-string v1, "com.android.wifi.flags.multi_user_wifi_enhancement"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist multipleMldOnSapSupported()Z
    .registers 3

    .line 219
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;-><init>()V

    const-string v1, "com.android.wifi.flags.multiple_mld_on_sap_supported"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist networkProviderBatteryChargingStatus()Z
    .registers 3

    .line 225
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;-><init>()V

    const-string v1, "com.android.wifi.flags.network_provider_battery_charging_status"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist nl80211ProxyEnabled()Z
    .registers 3

    .line 231
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;-><init>()V

    const-string v1, "com.android.wifi.flags.nl80211_proxy_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist p2pDialog2()Z
    .registers 3

    .line 237
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "com.android.wifi.flags.p2p_dialog2"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist proximityRanging()Z
    .registers 3

    .line 243
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;-><init>()V

    const-string v1, "com.android.wifi.flags.proximity_ranging"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist proximityRangingImpl()Z
    .registers 3

    .line 249
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;-><init>()V

    const-string v1, "com.android.wifi.flags.proximity_ranging_impl"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist publicBandsForLohs()Z
    .registers 3

    .line 255
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;-><init>()V

    const-string v1, "com.android.wifi.flags.public_bands_for_lohs"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist publicSsidBssidPassphraseForDoCarrierTethering()Z
    .registers 3

    .line 261
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;-><init>()V

    const-string v1, "com.android.wifi.flags.public_ssid_bssid_passphrase_for_do_carrier_tethering"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist refreshMacRandomizationApi()Z
    .registers 3

    .line 267
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;-><init>()V

    const-string v1, "com.android.wifi.flags.refresh_mac_randomization_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist restrictAutojoinCallbackApi()Z
    .registers 3

    .line 273
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;-><init>()V

    const-string v1, "com.android.wifi.flags.restrict_autojoin_callback_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist rsnOverriding()Z
    .registers 3

    .line 279
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;-><init>()V

    const-string v1, "com.android.wifi.flags.rsn_overriding"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist rttBusyTryLaterApi()Z
    .registers 3

    .line 285
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;-><init>()V

    const-string v1, "com.android.wifi.flags.rtt_busy_try_later_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist scanOptimizationWithMobilityChange()Z
    .registers 3

    .line 291
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;-><init>()V

    const-string v1, "com.android.wifi.flags.scan_optimization_with_mobility_change"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist secureRanging()Z
    .registers 3

    .line 297
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;-><init>()V

    const-string v1, "com.android.wifi.flags.secure_ranging"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist sendServiceSpecificInfoInBootstrappingRequest()Z
    .registers 3

    .line 303
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "com.android.wifi.flags.send_service_specific_info_in_bootstrapping_request"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist setPairingDiscoveryChannelFrequency()Z
    .registers 3

    .line 309
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;-><init>()V

    const-string v1, "com.android.wifi.flags.set_pairing_discovery_channel_frequency"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist sharedConnectivityBroadcastReceiverTestApi()Z
    .registers 3

    .line 315
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda63;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda63;-><init>()V

    const-string v1, "com.android.wifi.flags.shared_connectivity_broadcast_receiver_test_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist singleWifiThread()Z
    .registers 3

    .line 321
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;-><init>()V

    const-string v1, "com.android.wifi.flags.single_wifi_thread"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist softapConfigStoreMaxChannelWidth()Z
    .registers 3

    .line 327
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;-><init>()V

    const-string v1, "com.android.wifi.flags.softap_config_store_max_channel_width"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist softapDisconnectReason()Z
    .registers 3

    .line 333
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;-><init>()V

    const-string v1, "com.android.wifi.flags.softap_disconnect_reason"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist testFlagFunction()Z
    .registers 3

    .line 339
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "com.android.wifi.flags.test_flag_function"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist unDeprecatedWificonfiguration()Z
    .registers 3

    .line 345
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;-><init>()V

    const-string v1, "com.android.wifi.flags.un_deprecated_wificonfiguration"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist upgradeSingle6ghzHotspotToDualBand()Z
    .registers 3

    .line 351
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;-><init>()V

    const-string v1, "com.android.wifi.flags.upgrade_single_6ghz_hotspot_to_dual_band"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist wepDisabledInApm()Z
    .registers 3

    .line 357
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;-><init>()V

    const-string v1, "com.android.wifi.flags.wep_disabled_in_apm"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist wifiAwareSupplicantSolution()Z
    .registers 3

    .line 363
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "com.android.wifi.flags.wifi_aware_supplicant_solution"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist wifiDirectR2()Z
    .registers 3

    .line 369
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;-><init>()V

    const-string v1, "com.android.wifi.flags.wifi_direct_r2"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist wifiLockActivatedByP2pOrAware()Z
    .registers 3

    .line 375
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "com.android.wifi.flags.wifi_lock_activated_by_p2p_or_aware"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist wifiP2pConnectionInfo()Z
    .registers 3

    .line 381
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;-><init>()V

    const-string v1, "com.android.wifi.flags.wifi_p2p_connection_info"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist wifiPnoScanScheduleApi()Z
    .registers 3

    .line 387
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;-><init>()V

    const-string v1, "com.android.wifi.flags.wifi_pno_scan_schedule_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist wifiScorerNewStatsCollection()Z
    .registers 3

    .line 393
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;-><init>()V

    const-string v1, "com.android.wifi.flags.wifi_scorer_new_stats_collection"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist wifiStateChangedListener()Z
    .registers 3

    .line 399
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;-><init>()V

    const-string v1, "com.android.wifi.flags.wifi_state_changed_listener"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist wificondToNl80211Migration()Z
    .registers 3

    .line 405
    new-instance v0, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;-><init>()V

    const-string v1, "com.android.wifi.flags.wificond_to_nl80211_migration"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/wifi/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
