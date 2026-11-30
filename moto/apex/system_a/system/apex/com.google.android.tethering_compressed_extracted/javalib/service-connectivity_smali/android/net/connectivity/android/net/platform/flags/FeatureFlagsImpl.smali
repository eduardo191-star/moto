.class public final Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;


# static fields
.field private static autonomousRepairingInitiation:Z = false

.field private static avoidBadWifiFromCarrierConfig:Z = false

.field private static bluetoothPairingHardening:Z = false

.field private static connectivityServiceDestroySocket:Z = false

.field private static connectivityServiceModifyQdiscClsact:Z = false

.field private static deprecateNetworkPolicyCallback:Z = false

.field private static volatile isCached:Z = false

.field private static mdnsImprovementFor25q2:Z = false

.field private static registerNsdOffloadEngine:Z = false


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
    .registers 8

    .line 21
    const-string p0, "FeatureFlagsImplExport"

    const/4 v0, 0x1

    :try_start_3
    const-string v1, "android.net.platform.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 22
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x24

    const/4 v4, 0x0

    if-lt v2, v3, :cond_1f

    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v5

    const v6, 0x36ee81

    if-lt v5, v6, :cond_1f

    move v5, v0

    goto :goto_25

    :catch_1b
    move-exception v1

    goto :goto_68

    :catch_1d
    move-exception v1

    goto :goto_70

    :cond_1f
    const-string v5, "avoid_bad_wifi_from_carrier_config"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_25
    sput-boolean v5, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->avoidBadWifiFromCarrierConfig:Z

    .line 23
    const-string v5, "connectivity_service_destroy_socket"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->connectivityServiceDestroySocket:Z

    .line 24
    const-string v5, "connectivity_service_modify_qdisc_clsact"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->connectivityServiceModifyQdiscClsact:Z

    .line 25
    const-string v5, "mdns_improvement_for_25q2"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->mdnsImprovementFor25q2:Z

    if-lt v2, v3, :cond_43

    move v5, v0

    goto :goto_49

    .line 26
    :cond_43
    const-string v5, "register_nsd_offload_engine"

    invoke-virtual {v1, v5, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v5

    :goto_49
    sput-boolean v5, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->registerNsdOffloadEngine:Z

    if-lt v2, v3, :cond_4f

    move v2, v0

    goto :goto_55

    .line 27
    :cond_4f
    const-string v2, "deprecate_network_policy_callback"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    :goto_55
    sput-boolean v2, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->deprecateNetworkPolicyCallback:Z

    .line 28
    const-string v2, "autonomous_repairing_initiation"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->autonomousRepairingInitiation:Z

    .line 29
    const-string v2, "bluetooth_pairing_hardening"

    invoke-virtual {v1, v2, v4}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->bluetoothPairingHardening:Z
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_67} :catch_1d
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_67} :catch_1b

    goto :goto_77

    .line 36
    :goto_68
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_77

    .line 32
    :goto_70
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    :goto_77
    sput-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    return-void
.end method


# virtual methods
.method public avoidBadWifiFromCarrierConfig()Z
    .registers 2

    .line 51
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 52
    invoke-direct {p0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->init()V

    .line 54
    :cond_7
    sget-boolean p0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->avoidBadWifiFromCarrierConfig:Z

    return p0
.end method

.method public connectivityServiceDestroySocket()Z
    .registers 2

    .line 67
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 68
    invoke-direct {p0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->init()V

    .line 70
    :cond_7
    sget-boolean p0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->connectivityServiceDestroySocket:Z

    return p0
.end method

.method public connectivityServiceModifyQdiscClsact()Z
    .registers 2

    .line 75
    sget-boolean v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 76
    invoke-direct {p0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->init()V

    .line 78
    :cond_7
    sget-boolean p0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;->connectivityServiceModifyQdiscClsact:Z

    return p0
.end method
