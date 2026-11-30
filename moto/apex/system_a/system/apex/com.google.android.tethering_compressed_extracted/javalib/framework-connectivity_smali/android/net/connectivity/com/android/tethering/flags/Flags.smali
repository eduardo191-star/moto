.class public final Landroid/net/connectivity/com/android/tethering/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Landroid/net/connectivity/com/android/tethering/flags/FeatureFlags; = null

.field public static final blacklist FLAG_COLLECT_BETA_METRICS:Ljava/lang/String; = "com.android.tethering.flags.collect_beta_metrics"

.field public static final blacklist FLAG_ENABLE_INCALL_SERVICE_API:Ljava/lang/String; = "com.android.tethering.flags.enable_incall_service_api"

.field public static final blacklist FLAG_ENCRYPTED_CLIENT_HELLO_DNS:Ljava/lang/String; = "com.android.tethering.flags.encrypted_client_hello_dns"

.field public static final blacklist FLAG_L4S_DEVELOPER_OPTION:Ljava/lang/String; = "com.android.tethering.flags.l4s_developer_option"

.field public static final blacklist FLAG_LOOPBACK_ACCESS_METRICS:Ljava/lang/String; = "com.android.tethering.flags.loopback_access_metrics"

.field public static final blacklist FLAG_NETSTATS_PER_QUERY_FLAGS:Ljava/lang/String; = "com.android.tethering.flags.netstats_per_query_flags"

.field public static final blacklist FLAG_NET_CAPABILITY_PRIORITIZE_UNIFIED_COMMUNICATIONS:Ljava/lang/String; = "com.android.tethering.flags.net_capability_prioritize_unified_communications"

.field public static final blacklist FLAG_NSD_MDNS_SCAN_OFFLOAD:Ljava/lang/String; = "com.android.tethering.flags.nsd_mdns_scan_offload"

.field public static final blacklist FLAG_NSD_QUERY_WITH_KNOWN_ANSWER:Ljava/lang/String; = "com.android.tethering.flags.nsd_query_with_known_answer"

.field public static final blacklist FLAG_NSD_SERVICE_PICKER:Ljava/lang/String; = "com.android.tethering.flags.nsd_service_picker"

.field public static final blacklist FLAG_NSD_USE_NETWORK_CALLBACK_FOR_LOCAL_NETWORKS:Ljava/lang/String; = "com.android.tethering.flags.nsd_use_network_callback_for_local_networks"

.field public static final blacklist FLAG_PERMISSION_MAP_UID_MIGRATION:Ljava/lang/String; = "com.android.tethering.flags.permission_map_uid_migration"

.field public static final blacklist FLAG_SHOW_ENTITLEMENT_UI_TO_REQUESTERS:Ljava/lang/String; = "com.android.tethering.flags.show_entitlement_ui_to_requesters"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 112
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/tethering/flags/Flags;->FEATURE_FLAGS:Landroid/net/connectivity/com/android/tethering/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist collectBetaMetrics()Z
    .registers 1

    .line 37
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist enableIncallServiceApi()Z
    .registers 1

    .line 43
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist encryptedClientHelloDns()Z
    .registers 1

    .line 49
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist l4sDeveloperOption()Z
    .registers 1

    .line 55
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist loopbackAccessMetrics()Z
    .registers 1

    .line 61
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist netCapabilityPrioritizeUnifiedCommunications()Z
    .registers 1

    .line 67
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist netstatsPerQueryFlags()Z
    .registers 1

    .line 73
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist nsdMdnsScanOffload()Z
    .registers 1

    .line 79
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist nsdQueryWithKnownAnswer()Z
    .registers 1

    .line 85
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist nsdServicePicker()Z
    .registers 1

    .line 91
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist nsdUseNetworkCallbackForLocalNetworks()Z
    .registers 1

    .line 97
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist permissionMapUidMigration()Z
    .registers 1

    .line 103
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist showEntitlementUiToRequesters()Z
    .registers 1

    .line 109
    const/4 v0, 0x0

    return v0
.end method
