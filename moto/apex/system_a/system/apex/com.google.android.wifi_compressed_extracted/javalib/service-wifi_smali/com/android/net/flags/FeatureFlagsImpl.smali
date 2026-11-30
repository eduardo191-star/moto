.class public final Lcom/android/net/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/net/flags/FeatureFlags;


# static fields
.field private static basicBackgroundRestrictionsEnabled:Z = false

.field private static blockedReasonNetworkRestricted:Z = false

.field private static blockedReasonOemDenyChains:Z = false

.field private static carrierAwareAvoidBadWifi:Z = false

.field private static ipsecTransformState:Z = false

.field private static ipv6OverBle:Z = false

.field private static volatile isCached:Z = false

.field private static mdnsAdvertisingImprovement:Z = false

.field private static meteredNetworkFirewallChains:Z = false

.field private static netCapabilityLocalNetwork:Z = false

.field private static netCapabilityNotBandwidthConstrained:Z = false

.field private static netstatsAddEntries:Z = false

.field private static netstatsTransportType:Z = false

.field private static nsdSubtypesSupportEnabled:Z = false

.field private static qosFilterIpRangeMatching:Z = false

.field private static registerNsdOffloadEngineApi:Z = false

.field private static requestRestrictedWifi:Z = false

.field private static restrictLocalNetwork:Z = false

.field private static setDataSaverViaCm:Z = false

.field private static supportIsUidNetworkingBlocked:Z = false

.field private static supportTransportSatellite:Z = false

.field private static tetheringActiveSessionsMetrics:Z = false

.field private static tetheringRequestVirtual:Z = false

.field private static tetheringWithSoftApConfig:Z = false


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

    .line 36
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "com.android.net.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 37
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x23

    const/4 v4, 0x0

    if-lt v2, v3, :cond_12

    move v5, v0

    goto :goto_18

    :cond_12
    const-string v5, "basic_background_restrictions_enabled"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_18
    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->basicBackgroundRestrictionsEnabled:Z

    .line 38
    const-string v5, "blocked_reason_network_restricted"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->blockedReasonNetworkRestricted:Z

    .line 39
    const-string v5, "blocked_reason_oem_deny_chains"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->blockedReasonOemDenyChains:Z

    const v5, 0x36ee81

    const/16 v6, 0x24

    if-lt v2, v6, :cond_3f

    .line 40
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v5, :cond_3f

    move v7, v0

    goto :goto_45

    :catch_39
    move-exception v1

    goto/16 :goto_12e

    :catch_3c
    move-exception v1

    goto/16 :goto_136

    :cond_3f
    const-string v7, "carrier_aware_avoid_bad_wifi"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_45
    sput-boolean v7, Lcom/android/net/flags/FeatureFlagsImpl;->carrierAwareAvoidBadWifi:Z

    if-lt v2, v6, :cond_4b

    move v7, v0

    goto :goto_51

    .line 41
    :cond_4b
    const-string v7, "ipv6_over_ble"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_51
    sput-boolean v7, Lcom/android/net/flags/FeatureFlagsImpl;->ipv6OverBle:Z

    if-lt v2, v6, :cond_5d

    .line 42
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v5, :cond_5d

    move v7, v0

    goto :goto_63

    :cond_5d
    const-string v7, "mdns_advertising_improvement"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_63
    sput-boolean v7, Lcom/android/net/flags/FeatureFlagsImpl;->mdnsAdvertisingImprovement:Z

    .line 43
    const-string v7, "metered_network_firewall_chains"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    sput-boolean v7, Lcom/android/net/flags/FeatureFlagsImpl;->meteredNetworkFirewallChains:Z

    if-lt v2, v3, :cond_71

    move v7, v0

    goto :goto_77

    .line 44
    :cond_71
    const-string v7, "net_capability_local_network"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_77
    sput-boolean v7, Lcom/android/net/flags/FeatureFlagsImpl;->netCapabilityLocalNetwork:Z

    if-lt v2, v6, :cond_7d

    move v7, v0

    goto :goto_83

    .line 45
    :cond_7d
    const-string v7, "net_capability_not_bandwidth_constrained"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_83
    sput-boolean v7, Lcom/android/net/flags/FeatureFlagsImpl;->netCapabilityNotBandwidthConstrained:Z

    if-lt v2, v6, :cond_89

    move v7, v0

    goto :goto_8f

    .line 46
    :cond_89
    const-string v7, "netstats_add_entries"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_8f
    sput-boolean v7, Lcom/android/net/flags/FeatureFlagsImpl;->netstatsAddEntries:Z

    if-lt v2, v6, :cond_9b

    .line 47
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v5, :cond_9b

    move v7, v0

    goto :goto_a1

    :cond_9b
    const-string v7, "netstats_transport_type"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_a1
    sput-boolean v7, Lcom/android/net/flags/FeatureFlagsImpl;->netstatsTransportType:Z

    if-lt v2, v3, :cond_a7

    move v7, v0

    goto :goto_ad

    .line 48
    :cond_a7
    const-string v7, "nsd_subtypes_support_enabled"

    invoke-virtual {v1, v7, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v7

    :goto_ad
    sput-boolean v7, Lcom/android/net/flags/FeatureFlagsImpl;->nsdSubtypesSupportEnabled:Z

    if-lt v2, v6, :cond_b9

    .line 49
    invoke-static {}, Lcom/android/net/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v7

    if-lt v7, v5, :cond_b9

    move v5, v0

    goto :goto_bf

    :cond_b9
    const-string v5, "qos_filter_ip_range_matching"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_bf
    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->qosFilterIpRangeMatching:Z

    if-lt v2, v3, :cond_c5

    move v5, v0

    goto :goto_cb

    .line 50
    :cond_c5
    const-string v5, "register_nsd_offload_engine_api"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_cb
    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->registerNsdOffloadEngineApi:Z

    if-lt v2, v3, :cond_d1

    move v5, v0

    goto :goto_d7

    .line 51
    :cond_d1
    const-string v5, "request_restricted_wifi"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_d7
    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->requestRestrictedWifi:Z

    .line 52
    const-string v5, "restrict_local_network"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->restrictLocalNetwork:Z

    if-lt v2, v3, :cond_e5

    move v5, v0

    goto :goto_eb

    .line 53
    :cond_e5
    const-string v5, "set_data_saver_via_cm"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_eb
    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->setDataSaverViaCm:Z

    if-lt v2, v3, :cond_f1

    move v5, v0

    goto :goto_f7

    .line 54
    :cond_f1
    const-string v5, "support_is_uid_networking_blocked"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_f7
    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->supportIsUidNetworkingBlocked:Z

    if-lt v2, v3, :cond_fd

    move v5, v0

    goto :goto_103

    .line 55
    :cond_fd
    const-string v5, "support_transport_satellite"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_103
    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->supportTransportSatellite:Z

    .line 56
    const-string v5, "tethering_active_sessions_metrics"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->tetheringActiveSessionsMetrics:Z

    .line 57
    const-string v5, "tethering_request_virtual"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->tetheringRequestVirtual:Z

    if-lt v2, v6, :cond_119

    move v5, v0

    goto :goto_11f

    .line 58
    :cond_119
    const-string v5, "tethering_with_soft_ap_config"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_11f
    sput-boolean v5, Lcom/android/net/flags/FeatureFlagsImpl;->tetheringWithSoftApConfig:Z

    if-lt v2, v3, :cond_125

    move v1, v0

    goto :goto_12b

    .line 59
    :cond_125
    const-string v2, "ipsec_transform_state"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    :goto_12b
    sput-boolean v1, Lcom/android/net/flags/FeatureFlagsImpl;->ipsecTransformState:Z
    :try_end_12d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_12d} :catch_3c
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_12d} :catch_39

    goto :goto_13d

    .line 66
    :goto_12e
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_13d

    .line 62
    :goto_136
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    :goto_13d
    sput-boolean v0, Lcom/android/net/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public tetheringWithSoftApConfig()Z
    .registers 2

    .line 249
    sget-boolean v0, Lcom/android/net/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 250
    invoke-direct {p0}, Lcom/android/net/flags/FeatureFlagsImpl;->init()V

    .line 252
    :cond_7
    sget-boolean p0, Lcom/android/net/flags/FeatureFlagsImpl;->tetheringWithSoftApConfig:Z

    return p0
.end method
