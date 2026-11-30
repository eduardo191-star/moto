.class public Lcom/android/bluetooth/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Lcom/android/bluetooth/flags/FeatureFlags;


# instance fields
.field private mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/bluetooth/flags/FeatureFlags;",
            ">;>;"
        }
    .end annotation
.end field

.field private mReadOnlyFlagsSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/function/BiPredicate;)V
    .registers 120
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/bluetooth/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 17
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 962
    new-instance v1, Ljava/util/HashSet;

    const-string v116, "com.android.bluetooth.flags.vcp_mute_unmute"

    const-string v117, ""

    const-string v2, "com.android.bluetooth.flags.a2dp_concurrent_source_sink"

    const-string v3, "com.android.bluetooth.flags.a2dp_offload_codec_extensibility"

    const-string v4, "com.android.bluetooth.flags.airplane_ressources_in_app"

    const-string v5, "com.android.bluetooth.flags.allow_switching_hid_and_hogp"

    const-string v6, "com.android.bluetooth.flags.api_get_connection_state_sync_on_main"

    const-string v7, "com.android.bluetooth.flags.api_get_connection_state_using_identity_address"

    const-string v8, "com.android.bluetooth.flags.asha_asrc"

    const-string v9, "com.android.bluetooth.flags.asymmetric_phy_for_unidirectional_cis"

    const-string v10, "com.android.bluetooth.flags.audio_port_binder_inherit_rt"

    const-string v11, "com.android.bluetooth.flags.audio_routing_centralization"

    const-string v12, "com.android.bluetooth.flags.auto_connect_on_hfp_when_no_a2dp_device"

    const-string v13, "com.android.bluetooth.flags.auto_connect_on_multiple_hfp_when_no_a2dp_device"

    const-string v14, "com.android.bluetooth.flags.auto_on_feature"

    const-string v15, "com.android.bluetooth.flags.ble_context_map_remove_fix"

    const-string v16, "com.android.bluetooth.flags.ble_scan_adv_metrics_redesign"

    const-string v17, "com.android.bluetooth.flags.brcm_better_le_scan_params"

    const-string v18, "com.android.bluetooth.flags.break_uhid_polling_early"

    const-string v19, "com.android.bluetooth.flags.bt_socket_api_l2cap_cid"

    const-string v20, "com.android.bluetooth.flags.bt_system_context_report"

    const-string v21, "com.android.bluetooth.flags.bta_dm_defer_device_discovery_state_change_until_rnr_complete"

    const-string v22, "com.android.bluetooth.flags.bta_dm_disc_stuck_in_cancelling_fix"

    const-string v23, "com.android.bluetooth.flags.channel_sounding"

    const-string v24, "com.android.bluetooth.flags.channel_sounding_in_stack"

    const-string v25, "com.android.bluetooth.flags.clear_collision_state_on_pairing_complete"

    const-string v26, "com.android.bluetooth.flags.close_rfcomm_instead_of_reset"

    const-string v27, "com.android.bluetooth.flags.connect_hid_after_service_discovery"

    const-string v28, "com.android.bluetooth.flags.correct_bond_type_of_loaded_devices"

    const-string v29, "com.android.bluetooth.flags.delay_bonding_when_busy"

    const-string v30, "com.android.bluetooth.flags.divide_long_single_gap_data"

    const-string v31, "com.android.bluetooth.flags.dumpsys_use_passed_in_fd"

    const-string v32, "com.android.bluetooth.flags.enable_sniff_offload"

    const-string v33, "com.android.bluetooth.flags.encrypted_advertising_data"

    const-string v34, "com.android.bluetooth.flags.enumerate_gatt_errors"

    const-string v35, "com.android.bluetooth.flags.fast_bind_to_app"

    const-string v36, "com.android.bluetooth.flags.fix_le_oob_pairing_bypass"

    const-string v37, "com.android.bluetooth.flags.fix_le_pairing_passkey_entry_bypass"

    const-string v38, "com.android.bluetooth.flags.fix_nonconnectable_scannable_advertisement"

    const-string v39, "com.android.bluetooth.flags.fix_pairing_failure_reason_from_remote"

    const-string v40, "com.android.bluetooth.flags.force_bredr_for_sdp_retry"

    const-string v41, "com.android.bluetooth.flags.gatt_cleanup_restricted_handles"

    const-string v42, "com.android.bluetooth.flags.gatt_drop_acl_on_out_of_resources_fix"

    const-string v43, "com.android.bluetooth.flags.gatt_fix_device_busy"

    const-string v44, "com.android.bluetooth.flags.gatt_reconnect_on_bt_on_fix"

    const-string v45, "com.android.bluetooth.flags.gdx_device_discovery"

    const-string v46, "com.android.bluetooth.flags.gdx_service_discovery"

    const-string v47, "com.android.bluetooth.flags.get_address_type_api"

    const-string v48, "com.android.bluetooth.flags.handle_delivery_sending_failure_events"

    const-string v49, "com.android.bluetooth.flags.hfp_codec_aptx_voice"

    const-string v50, "com.android.bluetooth.flags.higher_l2cap_flush_threshold"

    const-string v51, "com.android.bluetooth.flags.identity_address_null_if_unknown"

    const-string v52, "com.android.bluetooth.flags.ignore_bond_type_for_le"

    const-string v53, "com.android.bluetooth.flags.is_sco_managed_by_audio"

    const-string v54, "com.android.bluetooth.flags.keep_stopped_media_browser_service"

    const-string v55, "com.android.bluetooth.flags.key_missing_broadcast"

    const-string v56, "com.android.bluetooth.flags.l2cap_p_ccb_check_rewrite"

    const-string v57, "com.android.bluetooth.flags.l2cap_tx_complete_cb_info"

    const-string v58, "com.android.bluetooth.flags.le_audio_dev_type_detection_fix"

    const-string v59, "com.android.bluetooth.flags.le_audio_fast_bond_params"

    const-string v60, "com.android.bluetooth.flags.le_periodic_scanning_reassembler"

    const-string v61, "com.android.bluetooth.flags.le_scan_fix_remote_exception"

    const-string v62, "com.android.bluetooth.flags.le_scan_parameters_fix"

    const-string v63, "com.android.bluetooth.flags.leaudio_active_device_manager_group_handling_fix"

    const-string v64, "com.android.bluetooth.flags.leaudio_add_sampling_frequencies"

    const-string v65, "com.android.bluetooth.flags.leaudio_allow_leaudio_only_devices"

    const-string v66, "com.android.bluetooth.flags.leaudio_api_synchronized_block_fix"

    const-string v67, "com.android.bluetooth.flags.leaudio_broadcast_audio_handover_policies"

    const-string v68, "com.android.bluetooth.flags.leaudio_broadcast_extract_periodic_scanner_from_state_machine"

    const-string v69, "com.android.bluetooth.flags.leaudio_broadcast_feature_support"

    const-string v70, "com.android.bluetooth.flags.leaudio_broadcast_monitor_source_sync_status"

    const-string v71, "com.android.bluetooth.flags.leaudio_broadcast_volume_control_for_connected_devices"

    const-string v72, "com.android.bluetooth.flags.leaudio_callback_on_group_stream_status"

    const-string v73, "com.android.bluetooth.flags.leaudio_codec_config_callback_order_fix"

    const-string v74, "com.android.bluetooth.flags.leaudio_dynamic_spatial_audio"

    const-string v75, "com.android.bluetooth.flags.leaudio_enable_health_based_actions"

    const-string v76, "com.android.bluetooth.flags.leaudio_hal_client_asrc"

    const-string v77, "com.android.bluetooth.flags.leaudio_mcs_tbs_authorization_rebond_fix"

    const-string v78, "com.android.bluetooth.flags.leaudio_multicodec_aidl_support"

    const-string v79, "com.android.bluetooth.flags.leaudio_multiple_vocs_instances_api"

    const-string v80, "com.android.bluetooth.flags.leaudio_start_stream_race_fix"

    const-string v81, "com.android.bluetooth.flags.leaudio_unicast_inactivate_device_based_on_context"

    const-string v82, "com.android.bluetooth.flags.leaudio_volume_change_on_ringtone_fix"

    const-string v83, "com.android.bluetooth.flags.load_did_config_from_sysprops"

    const-string v84, "com.android.bluetooth.flags.map_limit_notification"

    const-string v85, "com.android.bluetooth.flags.metadata_api_inactive_audio_device_upon_connection"

    const-string v86, "com.android.bluetooth.flags.mfi_has_uuid"

    const-string v87, "com.android.bluetooth.flags.nrpa_non_connectable_adv"

    const-string v88, "com.android.bluetooth.flags.opp_fix_multiple_notifications_issues"

    const-string v89, "com.android.bluetooth.flags.opp_service_fix_index_out_of_bounds_exception_in_update_thread"

    const-string v90, "com.android.bluetooth.flags.opp_start_activity_directly_from_notification"

    const-string v91, "com.android.bluetooth.flags.phy_to_native"

    const-string v92, "com.android.bluetooth.flags.pretend_network_service"

    const-string v93, "com.android.bluetooth.flags.remove_bond_with_address_map"

    const-string v94, "com.android.bluetooth.flags.report_vsc_data_from_the_gd_controller"

    const-string v95, "com.android.bluetooth.flags.reset_pairing_only_for_related_service_discovery"

    const-string v96, "com.android.bluetooth.flags.retry_esco_with_zero_retransmission_effort"

    const-string v97, "com.android.bluetooth.flags.rfcomm_always_use_mitm"

    const-string v98, "com.android.bluetooth.flags.rnr_cancel_before_event_race"

    const-string v99, "com.android.bluetooth.flags.rnr_present_during_service_discovery"

    const-string v100, "com.android.bluetooth.flags.run_ble_audio_ticks_in_worker_thread"

    const-string v101, "com.android.bluetooth.flags.scan_manager_refactor"

    const-string v102, "com.android.bluetooth.flags.scan_timeout_reset"

    const-string v103, "com.android.bluetooth.flags.settings_can_control_hap_preset"

    const-string v104, "com.android.bluetooth.flags.skip_unknown_robust_caching"

    const-string v105, "com.android.bluetooth.flags.stack_sdp_detect_nil_property_type"

    const-string v106, "com.android.bluetooth.flags.support_exclusive_manager"

    const-string v107, "com.android.bluetooth.flags.support_metadata_device_types_apis"

    const-string v108, "com.android.bluetooth.flags.synchronous_bta_sec"

    const-string v109, "com.android.bluetooth.flags.system_server_messenger"

    const-string v110, "com.android.bluetooth.flags.unix_file_socket_creation_failure"

    const-string v111, "com.android.bluetooth.flags.use_dsp_codec_when_controller_does_not_support"

    const-string v112, "com.android.bluetooth.flags.use_entire_message_handle"

    const-string v113, "com.android.bluetooth.flags.use_le_shim_connection_map_guard"

    const-string v114, "com.android.bluetooth.flags.use_new_airplane_mode"

    const-string v115, "com.android.bluetooth.flags.use_new_satellite_mode"

    filled-new-array/range {v2 .. v117}, [Ljava/lang/String;

    move-result-object v2

    .line 963
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lcom/android/bluetooth/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    move-object/from16 v1, p1

    .line 18
    iput-object v1, v0, Lcom/android/bluetooth/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    return-void
.end method

.method private isOptimizationEnabled()Z
    .registers 1
    .annotation build Lcom/android/aconfig/annotations/AssumeTrueForR8;
    .end annotation

    .line 0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public a2dpConcurrentSourceSink()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 23
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda77;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda77;-><init>()V

    const-string v1, "com.android.bluetooth.flags.a2dp_concurrent_source_sink"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public a2dpOffloadCodecExtensibility()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 30
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "com.android.bluetooth.flags.a2dp_offload_codec_extensibility"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public airplaneRessourcesInApp()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 37
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "com.android.bluetooth.flags.airplane_ressources_in_app"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public allowSwitchingHidAndHogp()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 44
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda25;-><init>()V

    const-string v1, "com.android.bluetooth.flags.allow_switching_hid_and_hogp"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public apiGetConnectionStateSyncOnMain()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 51
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda19;-><init>()V

    const-string v1, "com.android.bluetooth.flags.api_get_connection_state_sync_on_main"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public apiGetConnectionStateUsingIdentityAddress()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 58
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "com.android.bluetooth.flags.api_get_connection_state_using_identity_address"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public ashaAsrc()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 65
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda100;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda100;-><init>()V

    const-string v1, "com.android.bluetooth.flags.asha_asrc"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public asymmetricPhyForUnidirectionalCis()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 72
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda110;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda110;-><init>()V

    const-string v1, "com.android.bluetooth.flags.asymmetric_phy_for_unidirectional_cis"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public audioPortBinderInheritRt()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 79
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda63;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda63;-><init>()V

    const-string v1, "com.android.bluetooth.flags.audio_port_binder_inherit_rt"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public audioRoutingCentralization()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 86
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda71;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda71;-><init>()V

    const-string v1, "com.android.bluetooth.flags.audio_routing_centralization"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public autoConnectOnHfpWhenNoA2dpDevice()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 93
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda37;-><init>()V

    const-string v1, "com.android.bluetooth.flags.auto_connect_on_hfp_when_no_a2dp_device"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public autoConnectOnMultipleHfpWhenNoA2dpDevice()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 100
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda93;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda93;-><init>()V

    const-string v1, "com.android.bluetooth.flags.auto_connect_on_multiple_hfp_when_no_a2dp_device"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public autoOnFeature()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 107
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda111;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda111;-><init>()V

    const-string v1, "com.android.bluetooth.flags.auto_on_feature"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public bleContextMapRemoveFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 114
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda72;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda72;-><init>()V

    const-string v1, "com.android.bluetooth.flags.ble_context_map_remove_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public bleScanAdvMetricsRedesign()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 121
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda98;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda98;-><init>()V

    const-string v1, "com.android.bluetooth.flags.ble_scan_adv_metrics_redesign"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public brcmBetterLeScanParams()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 128
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "com.android.bluetooth.flags.brcm_better_le_scan_params"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public breakUhidPollingEarly()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 135
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda97;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda97;-><init>()V

    const-string v1, "com.android.bluetooth.flags.break_uhid_polling_early"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public btSocketApiL2capCid()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 142
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "com.android.bluetooth.flags.bt_socket_api_l2cap_cid"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public btSystemContextReport()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 149
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda26;-><init>()V

    const-string v1, "com.android.bluetooth.flags.bt_system_context_report"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public btaDmDeferDeviceDiscoveryStateChangeUntilRnrComplete()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 156
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda47;-><init>()V

    const-string v1, "com.android.bluetooth.flags.bta_dm_defer_device_discovery_state_change_until_rnr_complete"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public btaDmDiscStuckInCancellingFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 163
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda105;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda105;-><init>()V

    const-string v1, "com.android.bluetooth.flags.bta_dm_disc_stuck_in_cancelling_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public channelSounding()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 170
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda36;-><init>()V

    const-string v1, "com.android.bluetooth.flags.channel_sounding"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public channelSoundingInStack()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 177
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda68;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda68;-><init>()V

    const-string v1, "com.android.bluetooth.flags.channel_sounding_in_stack"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public clearCollisionStateOnPairingComplete()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 184
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda107;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda107;-><init>()V

    const-string v1, "com.android.bluetooth.flags.clear_collision_state_on_pairing_complete"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public closeRfcommInsteadOfReset()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 191
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda27;-><init>()V

    const-string v1, "com.android.bluetooth.flags.close_rfcomm_instead_of_reset"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public connectHidAfterServiceDiscovery()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 198
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "com.android.bluetooth.flags.connect_hid_after_service_discovery"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public correctBondTypeOfLoadedDevices()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 205
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda75;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda75;-><init>()V

    const-string v1, "com.android.bluetooth.flags.correct_bond_type_of_loaded_devices"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public delayBondingWhenBusy()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 212
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda51;-><init>()V

    const-string v1, "com.android.bluetooth.flags.delay_bonding_when_busy"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public divideLongSingleGapData()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 219
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda30;-><init>()V

    const-string v1, "com.android.bluetooth.flags.divide_long_single_gap_data"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public dumpsysUsePassedInFd()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 226
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda34;-><init>()V

    const-string v1, "com.android.bluetooth.flags.dumpsys_use_passed_in_fd"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public enableSniffOffload()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 233
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda43;-><init>()V

    const-string v1, "com.android.bluetooth.flags.enable_sniff_offload"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public encryptedAdvertisingData()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 240
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda35;-><init>()V

    const-string v1, "com.android.bluetooth.flags.encrypted_advertising_data"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public enumerateGattErrors()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 247
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda94;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda94;-><init>()V

    const-string v1, "com.android.bluetooth.flags.enumerate_gatt_errors"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public fastBindToApp()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 254
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda89;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda89;-><init>()V

    const-string v1, "com.android.bluetooth.flags.fast_bind_to_app"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public fixLeOobPairingBypass()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 261
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda108;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda108;-><init>()V

    const-string v1, "com.android.bluetooth.flags.fix_le_oob_pairing_bypass"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public fixLePairingPasskeyEntryBypass()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 268
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda73;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda73;-><init>()V

    const-string v1, "com.android.bluetooth.flags.fix_le_pairing_passkey_entry_bypass"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public fixNonconnectableScannableAdvertisement()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 275
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda62;-><init>()V

    const-string v1, "com.android.bluetooth.flags.fix_nonconnectable_scannable_advertisement"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public fixPairingFailureReasonFromRemote()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 282
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda92;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda92;-><init>()V

    const-string v1, "com.android.bluetooth.flags.fix_pairing_failure_reason_from_remote"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public forceBredrForSdpRetry()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 289
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda54;-><init>()V

    const-string v1, "com.android.bluetooth.flags.force_bredr_for_sdp_retry"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public gattCleanupRestrictedHandles()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 296
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "com.android.bluetooth.flags.gatt_cleanup_restricted_handles"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public gattDropAclOnOutOfResourcesFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 303
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda18;-><init>()V

    const-string v1, "com.android.bluetooth.flags.gatt_drop_acl_on_out_of_resources_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public gattFixDeviceBusy()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 310
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda41;-><init>()V

    const-string v1, "com.android.bluetooth.flags.gatt_fix_device_busy"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public gattReconnectOnBtOnFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 317
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda31;-><init>()V

    const-string v1, "com.android.bluetooth.flags.gatt_reconnect_on_bt_on_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public gdxDeviceDiscovery()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 324
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "com.android.bluetooth.flags.gdx_device_discovery"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public gdxServiceDiscovery()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 331
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda66;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda66;-><init>()V

    const-string v1, "com.android.bluetooth.flags.gdx_service_discovery"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public getAddressTypeApi()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 338
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda86;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda86;-><init>()V

    const-string v1, "com.android.bluetooth.flags.get_address_type_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public getFlagNames()Ljava/util/List;
    .registers 116
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 843
    const-string v113, "com.android.bluetooth.flags.use_new_satellite_mode"

    const-string v114, "com.android.bluetooth.flags.vcp_mute_unmute"

    const-string v0, "com.android.bluetooth.flags.a2dp_concurrent_source_sink"

    const-string v1, "com.android.bluetooth.flags.a2dp_offload_codec_extensibility"

    const-string v2, "com.android.bluetooth.flags.airplane_ressources_in_app"

    const-string v3, "com.android.bluetooth.flags.allow_switching_hid_and_hogp"

    const-string v4, "com.android.bluetooth.flags.api_get_connection_state_sync_on_main"

    const-string v5, "com.android.bluetooth.flags.api_get_connection_state_using_identity_address"

    const-string v6, "com.android.bluetooth.flags.asha_asrc"

    const-string v7, "com.android.bluetooth.flags.asymmetric_phy_for_unidirectional_cis"

    const-string v8, "com.android.bluetooth.flags.audio_port_binder_inherit_rt"

    const-string v9, "com.android.bluetooth.flags.audio_routing_centralization"

    const-string v10, "com.android.bluetooth.flags.auto_connect_on_hfp_when_no_a2dp_device"

    const-string v11, "com.android.bluetooth.flags.auto_connect_on_multiple_hfp_when_no_a2dp_device"

    const-string v12, "com.android.bluetooth.flags.auto_on_feature"

    const-string v13, "com.android.bluetooth.flags.ble_context_map_remove_fix"

    const-string v14, "com.android.bluetooth.flags.ble_scan_adv_metrics_redesign"

    const-string v15, "com.android.bluetooth.flags.brcm_better_le_scan_params"

    const-string v16, "com.android.bluetooth.flags.break_uhid_polling_early"

    const-string v17, "com.android.bluetooth.flags.bt_socket_api_l2cap_cid"

    const-string v18, "com.android.bluetooth.flags.bt_system_context_report"

    const-string v19, "com.android.bluetooth.flags.bta_dm_defer_device_discovery_state_change_until_rnr_complete"

    const-string v20, "com.android.bluetooth.flags.bta_dm_disc_stuck_in_cancelling_fix"

    const-string v21, "com.android.bluetooth.flags.channel_sounding"

    const-string v22, "com.android.bluetooth.flags.channel_sounding_in_stack"

    const-string v23, "com.android.bluetooth.flags.clear_collision_state_on_pairing_complete"

    const-string v24, "com.android.bluetooth.flags.close_rfcomm_instead_of_reset"

    const-string v25, "com.android.bluetooth.flags.connect_hid_after_service_discovery"

    const-string v26, "com.android.bluetooth.flags.correct_bond_type_of_loaded_devices"

    const-string v27, "com.android.bluetooth.flags.delay_bonding_when_busy"

    const-string v28, "com.android.bluetooth.flags.divide_long_single_gap_data"

    const-string v29, "com.android.bluetooth.flags.dumpsys_use_passed_in_fd"

    const-string v30, "com.android.bluetooth.flags.enable_sniff_offload"

    const-string v31, "com.android.bluetooth.flags.encrypted_advertising_data"

    const-string v32, "com.android.bluetooth.flags.enumerate_gatt_errors"

    const-string v33, "com.android.bluetooth.flags.fast_bind_to_app"

    const-string v34, "com.android.bluetooth.flags.fix_le_oob_pairing_bypass"

    const-string v35, "com.android.bluetooth.flags.fix_le_pairing_passkey_entry_bypass"

    const-string v36, "com.android.bluetooth.flags.fix_nonconnectable_scannable_advertisement"

    const-string v37, "com.android.bluetooth.flags.fix_pairing_failure_reason_from_remote"

    const-string v38, "com.android.bluetooth.flags.force_bredr_for_sdp_retry"

    const-string v39, "com.android.bluetooth.flags.gatt_cleanup_restricted_handles"

    const-string v40, "com.android.bluetooth.flags.gatt_drop_acl_on_out_of_resources_fix"

    const-string v41, "com.android.bluetooth.flags.gatt_fix_device_busy"

    const-string v42, "com.android.bluetooth.flags.gatt_reconnect_on_bt_on_fix"

    const-string v43, "com.android.bluetooth.flags.gdx_device_discovery"

    const-string v44, "com.android.bluetooth.flags.gdx_service_discovery"

    const-string v45, "com.android.bluetooth.flags.get_address_type_api"

    const-string v46, "com.android.bluetooth.flags.handle_delivery_sending_failure_events"

    const-string v47, "com.android.bluetooth.flags.hfp_codec_aptx_voice"

    const-string v48, "com.android.bluetooth.flags.higher_l2cap_flush_threshold"

    const-string v49, "com.android.bluetooth.flags.identity_address_null_if_unknown"

    const-string v50, "com.android.bluetooth.flags.ignore_bond_type_for_le"

    const-string v51, "com.android.bluetooth.flags.is_sco_managed_by_audio"

    const-string v52, "com.android.bluetooth.flags.keep_stopped_media_browser_service"

    const-string v53, "com.android.bluetooth.flags.key_missing_broadcast"

    const-string v54, "com.android.bluetooth.flags.l2cap_p_ccb_check_rewrite"

    const-string v55, "com.android.bluetooth.flags.l2cap_tx_complete_cb_info"

    const-string v56, "com.android.bluetooth.flags.le_audio_dev_type_detection_fix"

    const-string v57, "com.android.bluetooth.flags.le_audio_fast_bond_params"

    const-string v58, "com.android.bluetooth.flags.le_periodic_scanning_reassembler"

    const-string v59, "com.android.bluetooth.flags.le_scan_fix_remote_exception"

    const-string v60, "com.android.bluetooth.flags.le_scan_parameters_fix"

    const-string v61, "com.android.bluetooth.flags.leaudio_active_device_manager_group_handling_fix"

    const-string v62, "com.android.bluetooth.flags.leaudio_add_sampling_frequencies"

    const-string v63, "com.android.bluetooth.flags.leaudio_allow_leaudio_only_devices"

    const-string v64, "com.android.bluetooth.flags.leaudio_api_synchronized_block_fix"

    const-string v65, "com.android.bluetooth.flags.leaudio_broadcast_audio_handover_policies"

    const-string v66, "com.android.bluetooth.flags.leaudio_broadcast_extract_periodic_scanner_from_state_machine"

    const-string v67, "com.android.bluetooth.flags.leaudio_broadcast_feature_support"

    const-string v68, "com.android.bluetooth.flags.leaudio_broadcast_monitor_source_sync_status"

    const-string v69, "com.android.bluetooth.flags.leaudio_broadcast_volume_control_for_connected_devices"

    const-string v70, "com.android.bluetooth.flags.leaudio_callback_on_group_stream_status"

    const-string v71, "com.android.bluetooth.flags.leaudio_codec_config_callback_order_fix"

    const-string v72, "com.android.bluetooth.flags.leaudio_dynamic_spatial_audio"

    const-string v73, "com.android.bluetooth.flags.leaudio_enable_health_based_actions"

    const-string v74, "com.android.bluetooth.flags.leaudio_hal_client_asrc"

    const-string v75, "com.android.bluetooth.flags.leaudio_mcs_tbs_authorization_rebond_fix"

    const-string v76, "com.android.bluetooth.flags.leaudio_multicodec_aidl_support"

    const-string v77, "com.android.bluetooth.flags.leaudio_multiple_vocs_instances_api"

    const-string v78, "com.android.bluetooth.flags.leaudio_start_stream_race_fix"

    const-string v79, "com.android.bluetooth.flags.leaudio_unicast_inactivate_device_based_on_context"

    const-string v80, "com.android.bluetooth.flags.leaudio_volume_change_on_ringtone_fix"

    const-string v81, "com.android.bluetooth.flags.load_did_config_from_sysprops"

    const-string v82, "com.android.bluetooth.flags.map_limit_notification"

    const-string v83, "com.android.bluetooth.flags.metadata_api_inactive_audio_device_upon_connection"

    const-string v84, "com.android.bluetooth.flags.mfi_has_uuid"

    const-string v85, "com.android.bluetooth.flags.nrpa_non_connectable_adv"

    const-string v86, "com.android.bluetooth.flags.opp_fix_multiple_notifications_issues"

    const-string v87, "com.android.bluetooth.flags.opp_service_fix_index_out_of_bounds_exception_in_update_thread"

    const-string v88, "com.android.bluetooth.flags.opp_start_activity_directly_from_notification"

    const-string v89, "com.android.bluetooth.flags.phy_to_native"

    const-string v90, "com.android.bluetooth.flags.pretend_network_service"

    const-string v91, "com.android.bluetooth.flags.remove_bond_with_address_map"

    const-string v92, "com.android.bluetooth.flags.report_vsc_data_from_the_gd_controller"

    const-string v93, "com.android.bluetooth.flags.reset_pairing_only_for_related_service_discovery"

    const-string v94, "com.android.bluetooth.flags.retry_esco_with_zero_retransmission_effort"

    const-string v95, "com.android.bluetooth.flags.rfcomm_always_use_mitm"

    const-string v96, "com.android.bluetooth.flags.rnr_cancel_before_event_race"

    const-string v97, "com.android.bluetooth.flags.rnr_present_during_service_discovery"

    const-string v98, "com.android.bluetooth.flags.run_ble_audio_ticks_in_worker_thread"

    const-string v99, "com.android.bluetooth.flags.scan_manager_refactor"

    const-string v100, "com.android.bluetooth.flags.scan_timeout_reset"

    const-string v101, "com.android.bluetooth.flags.settings_can_control_hap_preset"

    const-string v102, "com.android.bluetooth.flags.skip_unknown_robust_caching"

    const-string v103, "com.android.bluetooth.flags.stack_sdp_detect_nil_property_type"

    const-string v104, "com.android.bluetooth.flags.support_exclusive_manager"

    const-string v105, "com.android.bluetooth.flags.support_metadata_device_types_apis"

    const-string v106, "com.android.bluetooth.flags.synchronous_bta_sec"

    const-string v107, "com.android.bluetooth.flags.system_server_messenger"

    const-string v108, "com.android.bluetooth.flags.unix_file_socket_creation_failure"

    const-string v109, "com.android.bluetooth.flags.use_dsp_codec_when_controller_does_not_support"

    const-string v110, "com.android.bluetooth.flags.use_entire_message_handle"

    const-string v111, "com.android.bluetooth.flags.use_le_shim_connection_map_guard"

    const-string v112, "com.android.bluetooth.flags.use_new_airplane_mode"

    filled-new-array/range {v0 .. v114}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/bluetooth/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 839
    iget-object p0, p0, Lcom/android/bluetooth/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {p0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public handleDeliverySendingFailureEvents()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 345
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda29;-><init>()V

    const-string v1, "com.android.bluetooth.flags.handle_delivery_sending_failure_events"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public hfpCodecAptxVoice()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 352
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "com.android.bluetooth.flags.hfp_codec_aptx_voice"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public higherL2capFlushThreshold()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 359
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda67;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda67;-><init>()V

    const-string v1, "com.android.bluetooth.flags.higher_l2cap_flush_threshold"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public identityAddressNullIfUnknown()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 366
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda84;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda84;-><init>()V

    const-string v1, "com.android.bluetooth.flags.identity_address_null_if_unknown"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public ignoreBondTypeForLe()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 373
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda99;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda99;-><init>()V

    const-string v1, "com.android.bluetooth.flags.ignore_bond_type_for_le"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3

    .line 826
    iget-object v0, p0, Lcom/android/bluetooth/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 827
    invoke-direct {p0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->isOptimizationEnabled()Z

    const/4 p0, 0x1

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method public isScoManagedByAudio()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 380
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda88;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda88;-><init>()V

    const-string v1, "com.android.bluetooth.flags.is_sco_managed_by_audio"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public keepStoppedMediaBrowserService()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 387
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda80;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda80;-><init>()V

    const-string v1, "com.android.bluetooth.flags.keep_stopped_media_browser_service"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public keyMissingBroadcast()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 394
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda17;-><init>()V

    const-string v1, "com.android.bluetooth.flags.key_missing_broadcast"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public l2capPCcbCheckRewrite()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 401
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda96;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda96;-><init>()V

    const-string v1, "com.android.bluetooth.flags.l2cap_p_ccb_check_rewrite"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public l2capTxCompleteCbInfo()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 408
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda90;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda90;-><init>()V

    const-string v1, "com.android.bluetooth.flags.l2cap_tx_complete_cb_info"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leAudioDevTypeDetectionFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 415
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda65;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda65;-><init>()V

    const-string v1, "com.android.bluetooth.flags.le_audio_dev_type_detection_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leAudioFastBondParams()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 422
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda45;-><init>()V

    const-string v1, "com.android.bluetooth.flags.le_audio_fast_bond_params"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public lePeriodicScanningReassembler()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 429
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda56;-><init>()V

    const-string v1, "com.android.bluetooth.flags.le_periodic_scanning_reassembler"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leScanFixRemoteException()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 436
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda32;-><init>()V

    const-string v1, "com.android.bluetooth.flags.le_scan_fix_remote_exception"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leScanParametersFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 443
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda20;-><init>()V

    const-string v1, "com.android.bluetooth.flags.le_scan_parameters_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioActiveDeviceManagerGroupHandlingFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 450
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda39;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_active_device_manager_group_handling_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioAddSamplingFrequencies()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 457
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda113;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda113;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_add_sampling_frequencies"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioAllowLeaudioOnlyDevices()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 464
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda106;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda106;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_allow_leaudio_only_devices"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioApiSynchronizedBlockFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 471
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda112;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda112;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_api_synchronized_block_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioBroadcastAudioHandoverPolicies()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 478
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda102;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda102;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_broadcast_audio_handover_policies"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioBroadcastExtractPeriodicScannerFromStateMachine()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 485
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda70;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda70;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_broadcast_extract_periodic_scanner_from_state_machine"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioBroadcastFeatureSupport()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 492
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda109;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda109;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_broadcast_feature_support"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioBroadcastMonitorSourceSyncStatus()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 499
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda64;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda64;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_broadcast_monitor_source_sync_status"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioBroadcastVolumeControlForConnectedDevices()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 506
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda33;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_broadcast_volume_control_for_connected_devices"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioCallbackOnGroupStreamStatus()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 513
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda57;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_callback_on_group_stream_status"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioCodecConfigCallbackOrderFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 520
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda103;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda103;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_codec_config_callback_order_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioDynamicSpatialAudio()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 527
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda44;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_dynamic_spatial_audio"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioEnableHealthBasedActions()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 534
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda40;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_enable_health_based_actions"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioHalClientAsrc()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 541
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda13;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_hal_client_asrc"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioMcsTbsAuthorizationRebondFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 548
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda16;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_mcs_tbs_authorization_rebond_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioMulticodecAidlSupport()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 555
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda38;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_multicodec_aidl_support"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioMultipleVocsInstancesApi()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 562
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda95;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda95;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_multiple_vocs_instances_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioStartStreamRaceFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 569
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda58;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_start_stream_race_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioUnicastInactivateDeviceBasedOnContext()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 576
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda55;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_unicast_inactivate_device_based_on_context"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public leaudioVolumeChangeOnRingtoneFix()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 583
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "com.android.bluetooth.flags.leaudio_volume_change_on_ringtone_fix"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public loadDidConfigFromSysprops()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 590
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "com.android.bluetooth.flags.load_did_config_from_sysprops"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public mapLimitNotification()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 597
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda87;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda87;-><init>()V

    const-string v1, "com.android.bluetooth.flags.map_limit_notification"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public metadataApiInactiveAudioDeviceUponConnection()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 604
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda91;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda91;-><init>()V

    const-string v1, "com.android.bluetooth.flags.metadata_api_inactive_audio_device_upon_connection"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public mfiHasUuid()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 611
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda21;-><init>()V

    const-string v1, "com.android.bluetooth.flags.mfi_has_uuid"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public nrpaNonConnectableAdv()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 618
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda81;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda81;-><init>()V

    const-string v1, "com.android.bluetooth.flags.nrpa_non_connectable_adv"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public oppFixMultipleNotificationsIssues()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 625
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda50;-><init>()V

    const-string v1, "com.android.bluetooth.flags.opp_fix_multiple_notifications_issues"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public oppServiceFixIndexOutOfBoundsExceptionInUpdateThread()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 632
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda78;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda78;-><init>()V

    const-string v1, "com.android.bluetooth.flags.opp_service_fix_index_out_of_bounds_exception_in_update_thread"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public oppStartActivityDirectlyFromNotification()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 639
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda76;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda76;-><init>()V

    const-string v1, "com.android.bluetooth.flags.opp_start_activity_directly_from_notification"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public phyToNative()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 646
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda49;-><init>()V

    const-string v1, "com.android.bluetooth.flags.phy_to_native"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public pretendNetworkService()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 653
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda60;-><init>()V

    const-string v1, "com.android.bluetooth.flags.pretend_network_service"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public removeBondWithAddressMap()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 660
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda48;-><init>()V

    const-string v1, "com.android.bluetooth.flags.remove_bond_with_address_map"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public reportVscDataFromTheGdController()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 667
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda53;-><init>()V

    const-string v1, "com.android.bluetooth.flags.report_vsc_data_from_the_gd_controller"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public resetPairingOnlyForRelatedServiceDiscovery()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 674
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda46;-><init>()V

    const-string v1, "com.android.bluetooth.flags.reset_pairing_only_for_related_service_discovery"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public retryEscoWithZeroRetransmissionEffort()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 681
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda28;-><init>()V

    const-string v1, "com.android.bluetooth.flags.retry_esco_with_zero_retransmission_effort"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public rfcommAlwaysUseMitm()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 688
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda114;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda114;-><init>()V

    const-string v1, "com.android.bluetooth.flags.rfcomm_always_use_mitm"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public rnrCancelBeforeEventRace()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 695
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda52;-><init>()V

    const-string v1, "com.android.bluetooth.flags.rnr_cancel_before_event_race"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public rnrPresentDuringServiceDiscovery()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 702
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "com.android.bluetooth.flags.rnr_present_during_service_discovery"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public runBleAudioTicksInWorkerThread()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 709
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda23;-><init>()V

    const-string v1, "com.android.bluetooth.flags.run_ble_audio_ticks_in_worker_thread"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public scanManagerRefactor()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 716
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda85;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda85;-><init>()V

    const-string v1, "com.android.bluetooth.flags.scan_manager_refactor"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public scanTimeoutReset()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 723
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "com.android.bluetooth.flags.scan_timeout_reset"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public settingsCanControlHapPreset()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 730
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda74;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda74;-><init>()V

    const-string v1, "com.android.bluetooth.flags.settings_can_control_hap_preset"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public skipUnknownRobustCaching()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 737
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda24;-><init>()V

    const-string v1, "com.android.bluetooth.flags.skip_unknown_robust_caching"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public stackSdpDetectNilPropertyType()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 744
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda69;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda69;-><init>()V

    const-string v1, "com.android.bluetooth.flags.stack_sdp_detect_nil_property_type"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public supportExclusiveManager()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 751
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda14;-><init>()V

    const-string v1, "com.android.bluetooth.flags.support_exclusive_manager"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public supportMetadataDeviceTypesApis()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 758
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda22;-><init>()V

    const-string v1, "com.android.bluetooth.flags.support_metadata_device_types_apis"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public synchronousBtaSec()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 765
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda79;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda79;-><init>()V

    const-string v1, "com.android.bluetooth.flags.synchronous_bta_sec"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public systemServerMessenger()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 772
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda104;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda104;-><init>()V

    const-string v1, "com.android.bluetooth.flags.system_server_messenger"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public unixFileSocketCreationFailure()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 779
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda61;-><init>()V

    const-string v1, "com.android.bluetooth.flags.unix_file_socket_creation_failure"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public useDspCodecWhenControllerDoesNotSupport()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 786
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda82;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda82;-><init>()V

    const-string v1, "com.android.bluetooth.flags.use_dsp_codec_when_controller_does_not_support"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public useEntireMessageHandle()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 793
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda59;-><init>()V

    const-string v1, "com.android.bluetooth.flags.use_entire_message_handle"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public useLeShimConnectionMapGuard()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 800
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda83;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda83;-><init>()V

    const-string v1, "com.android.bluetooth.flags.use_le_shim_connection_map_guard"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public useNewAirplaneMode()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 807
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda15;-><init>()V

    const-string v1, "com.android.bluetooth.flags.use_new_airplane_mode"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public useNewSatelliteMode()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 814
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda42;-><init>()V

    const-string v1, "com.android.bluetooth.flags.use_new_satellite_mode"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public vcpMuteUnmute()Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .line 821
    new-instance v0, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda101;

    invoke-direct {v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags$$ExternalSyntheticLambda101;-><init>()V

    const-string v1, "com.android.bluetooth.flags.vcp_mute_unmute"

    invoke-virtual {p0, v1, v0}, Lcom/android/bluetooth/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method
