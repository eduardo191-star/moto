.class public final Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "FeatureFlagsImplExport"

.field private static blacklist autonomousRepairingInitiation:Z

.field private static blacklist avoidBadWifiFromCarrierConfig:Z

.field private static blacklist bluetoothPairingHardening:Z

.field private static blacklist connectivityServiceDestroySocket:Z

.field private static blacklist connectivityServiceModifyQdiscClsact:Z

.field private static blacklist deprecateNetworkPolicyCallback:Z

.field private static volatile blacklist isCached:Z

.field private static blacklist mdnsImprovementFor25q2:Z

.field private static blacklist registerNsdOffloadEngine:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 9
    const/4 v0, 0x0

    sput-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    .line 11
    sput-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->autonomousRepairingInitiation:Z

    .line 12
    sput-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->avoidBadWifiFromCarrierConfig:Z

    .line 13
    sput-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->bluetoothPairingHardening:Z

    .line 14
    sput-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->connectivityServiceDestroySocket:Z

    .line 15
    sput-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->connectivityServiceModifyQdiscClsact:Z

    .line 16
    sput-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->deprecateNetworkPolicyCallback:Z

    .line 17
    sput-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->mdnsImprovementFor25q2:Z

    .line 18
    sput-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->registerNsdOffloadEngine:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist init()V
    .registers 8

    .line 21
    const-string v0, "FeatureFlagsImplExport"

    const/4 v1, 0x1

    :try_start_3
    const-string v2, "android.net.platform.flags"

    invoke-static {v2}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v2

    .line 22
    .local v2, "reader":Landroid/os/flagging/AconfigPackage;
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x24

    const/4 v5, 0x0

    if-lt v3, v4, :cond_1b

    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    const v6, 0x36ee81

    if-lt v3, v6, :cond_1b

    move v3, v1

    goto :goto_21

    :cond_1b
    const-string v3, "avoid_bad_wifi_from_carrier_config"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_21
    sput-boolean v3, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->avoidBadWifiFromCarrierConfig:Z

    .line 23
    const-string v3, "connectivity_service_destroy_socket"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->connectivityServiceDestroySocket:Z

    .line 24
    const-string v3, "connectivity_service_modify_qdisc_clsact"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->connectivityServiceModifyQdiscClsact:Z

    .line 25
    const-string v3, "mdns_improvement_for_25q2"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->mdnsImprovementFor25q2:Z

    .line 26
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v4, :cond_41

    move v3, v1

    goto :goto_47

    :cond_41
    const-string v3, "register_nsd_offload_engine"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_47
    sput-boolean v3, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->registerNsdOffloadEngine:Z

    .line 27
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v4, :cond_4f

    move v3, v1

    goto :goto_55

    :cond_4f
    const-string v3, "deprecate_network_policy_callback"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    :goto_55
    sput-boolean v3, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->deprecateNetworkPolicyCallback:Z

    .line 28
    const-string v3, "autonomous_repairing_initiation"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->autonomousRepairingInitiation:Z

    .line 29
    const-string v3, "bluetooth_pairing_hardening"

    invoke-virtual {v2, v3, v5}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->bluetoothPairingHardening:Z
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_67} :catch_71
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_67} :catch_68

    .end local v2    # "reader":Landroid/os/flagging/AconfigPackage;
    goto :goto_79

    .line 33
    :catch_68
    move-exception v2

    .line 36
    .local v2, "e":Ljava/lang/LinkageError;
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7a

    .line 30
    .end local v2    # "e":Ljava/lang/LinkageError;
    :catch_71
    move-exception v2

    .line 32
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_79
    nop

    .line 38
    :goto_7a
    sput-boolean v1, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    .line 39
    return-void
.end method


# virtual methods
.method public blacklist autonomousRepairingInitiation()Z
    .registers 2

    .line 43
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 44
    invoke-direct {p0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->init()V

    .line 46
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->autonomousRepairingInitiation:Z

    return v0
.end method

.method public blacklist avoidBadWifiFromCarrierConfig()Z
    .registers 2

    .line 51
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 52
    invoke-direct {p0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->init()V

    .line 54
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->avoidBadWifiFromCarrierConfig:Z

    return v0
.end method

.method public blacklist bluetoothPairingHardening()Z
    .registers 2

    .line 59
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 60
    invoke-direct {p0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->init()V

    .line 62
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->bluetoothPairingHardening:Z

    return v0
.end method

.method public blacklist connectivityServiceDestroySocket()Z
    .registers 2

    .line 67
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 68
    invoke-direct {p0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->init()V

    .line 70
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->connectivityServiceDestroySocket:Z

    return v0
.end method

.method public blacklist connectivityServiceModifyQdiscClsact()Z
    .registers 2

    .line 75
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 76
    invoke-direct {p0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->init()V

    .line 78
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->connectivityServiceModifyQdiscClsact:Z

    return v0
.end method

.method public blacklist deprecateNetworkPolicyCallback()Z
    .registers 2

    .line 83
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 84
    invoke-direct {p0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->init()V

    .line 86
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->deprecateNetworkPolicyCallback:Z

    return v0
.end method

.method public blacklist mdnsImprovementFor25q2()Z
    .registers 2

    .line 91
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 92
    invoke-direct {p0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->init()V

    .line 94
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->mdnsImprovementFor25q2:Z

    return v0
.end method

.method public blacklist registerNsdOffloadEngine()Z
    .registers 2

    .line 99
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 100
    invoke-direct {p0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->init()V

    .line 102
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->registerNsdOffloadEngine:Z

    return v0
.end method
