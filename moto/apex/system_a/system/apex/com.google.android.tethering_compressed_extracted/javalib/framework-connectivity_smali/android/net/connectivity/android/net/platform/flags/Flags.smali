.class public final Landroid/net/connectivity/android/net/platform/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags; = null

.field public static final blacklist FLAG_AUTONOMOUS_REPAIRING_INITIATION:Ljava/lang/String; = "android.net.platform.flags.autonomous_repairing_initiation"

.field public static final blacklist FLAG_AVOID_BAD_WIFI_FROM_CARRIER_CONFIG:Ljava/lang/String; = "android.net.platform.flags.avoid_bad_wifi_from_carrier_config"

.field public static final blacklist FLAG_BLUETOOTH_PAIRING_HARDENING:Ljava/lang/String; = "android.net.platform.flags.bluetooth_pairing_hardening"

.field public static final blacklist FLAG_CONNECTIVITY_SERVICE_DESTROY_SOCKET:Ljava/lang/String; = "android.net.platform.flags.connectivity_service_destroy_socket"

.field public static final blacklist FLAG_CONNECTIVITY_SERVICE_MODIFY_QDISC_CLSACT:Ljava/lang/String; = "android.net.platform.flags.connectivity_service_modify_qdisc_clsact"

.field public static final blacklist FLAG_DEPRECATE_NETWORK_POLICY_CALLBACK:Ljava/lang/String; = "android.net.platform.flags.deprecate_network_policy_callback"

.field public static final blacklist FLAG_MDNS_IMPROVEMENT_FOR_25Q2:Ljava/lang/String; = "android.net.platform.flags.mdns_improvement_for_25q2"

.field public static final blacklist FLAG_REGISTER_NSD_OFFLOAD_ENGINE:Ljava/lang/String; = "android.net.platform.flags.register_nsd_offload_engine"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 65
    new-instance v0, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist autonomousRepairingInitiation()Z
    .registers 1

    .line 25
    sget-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;->autonomousRepairingInitiation()Z

    move-result v0

    return v0
.end method

.method public static blacklist avoidBadWifiFromCarrierConfig()Z
    .registers 2

    .line 29
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_11

    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v0

    const v1, 0x36ee81

    if-lt v0, v1, :cond_11

    .line 30
    const/4 v0, 0x1

    return v0

    .line 32
    :cond_11
    sget-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;->avoidBadWifiFromCarrierConfig()Z

    move-result v0

    return v0
.end method

.method public static blacklist bluetoothPairingHardening()Z
    .registers 1

    .line 36
    sget-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;->bluetoothPairingHardening()Z

    move-result v0

    return v0
.end method

.method public static blacklist connectivityServiceDestroySocket()Z
    .registers 1

    .line 40
    sget-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;->connectivityServiceDestroySocket()Z

    move-result v0

    return v0
.end method

.method public static blacklist connectivityServiceModifyQdiscClsact()Z
    .registers 1

    .line 44
    sget-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;->connectivityServiceModifyQdiscClsact()Z

    move-result v0

    return v0
.end method

.method public static blacklist deprecateNetworkPolicyCallback()Z
    .registers 2

    .line 48
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    .line 49
    const/4 v0, 0x1

    return v0

    .line 51
    :cond_8
    sget-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;->deprecateNetworkPolicyCallback()Z

    move-result v0

    return v0
.end method

.method public static blacklist mdnsImprovementFor25q2()Z
    .registers 1

    .line 55
    sget-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;->mdnsImprovementFor25q2()Z

    move-result v0

    return v0
.end method

.method public static blacklist registerNsdOffloadEngine()Z
    .registers 2

    .line 59
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-lt v0, v1, :cond_8

    .line 60
    const/4 v0, 0x1

    return v0

    .line 62
    :cond_8
    sget-object v0, Landroid/net/connectivity/android/net/platform/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;->registerNsdOffloadEngine()Z

    move-result v0

    return v0
.end method
