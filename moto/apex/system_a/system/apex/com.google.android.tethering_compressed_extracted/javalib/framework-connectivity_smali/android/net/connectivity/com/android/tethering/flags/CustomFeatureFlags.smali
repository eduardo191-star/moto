.class public Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Landroid/net/connectivity/com/android/tethering/flags/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/net/connectivity/com/android/tethering/flags/FeatureFlags;",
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
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/net/connectivity/com/android/tethering/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 15
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Landroid/net/connectivity/com/android/tethering/flags/FeatureFlags;>;>;"
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 132
    new-instance v1, Ljava/util/HashSet;

    const-string v14, "com.android.tethering.flags.show_entitlement_ui_to_requesters"

    const-string v15, ""

    const-string v2, "com.android.tethering.flags.collect_beta_metrics"

    const-string v3, "com.android.tethering.flags.enable_incall_service_api"

    const-string v4, "com.android.tethering.flags.encrypted_client_hello_dns"

    const-string v5, "com.android.tethering.flags.l4s_developer_option"

    const-string v6, "com.android.tethering.flags.loopback_access_metrics"

    const-string v7, "com.android.tethering.flags.net_capability_prioritize_unified_communications"

    const-string v8, "com.android.tethering.flags.netstats_per_query_flags"

    const-string v9, "com.android.tethering.flags.nsd_mdns_scan_offload"

    const-string v10, "com.android.tethering.flags.nsd_query_with_known_answer"

    const-string v11, "com.android.tethering.flags.nsd_service_picker"

    const-string v12, "com.android.tethering.flags.nsd_use_network_callback_for_local_networks"

    const-string v13, "com.android.tethering.flags.permission_map_uid_migration"

    filled-new-array/range {v2 .. v15}, [Ljava/lang/String;

    move-result-object v2

    .line 133
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 16
    move-object/from16 v1, p1

    iput-object v1, v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 17
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 2

    .line 107
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public blacklist collectBetaMetrics()Z
    .registers 3

    .line 21
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "com.android.tethering.flags.collect_beta_metrics"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableIncallServiceApi()Z
    .registers 3

    .line 27
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "com.android.tethering.flags.enable_incall_service_api"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist encryptedClientHelloDns()Z
    .registers 3

    .line 33
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "com.android.tethering.flags.encrypted_client_hello_dns"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 115
    const-string v11, "com.android.tethering.flags.permission_map_uid_migration"

    const-string v12, "com.android.tethering.flags.show_entitlement_ui_to_requesters"

    const-string v0, "com.android.tethering.flags.collect_beta_metrics"

    const-string v1, "com.android.tethering.flags.enable_incall_service_api"

    const-string v2, "com.android.tethering.flags.encrypted_client_hello_dns"

    const-string v3, "com.android.tethering.flags.l4s_developer_option"

    const-string v4, "com.android.tethering.flags.loopback_access_metrics"

    const-string v5, "com.android.tethering.flags.net_capability_prioritize_unified_communications"

    const-string v6, "com.android.tethering.flags.netstats_per_query_flags"

    const-string v7, "com.android.tethering.flags.nsd_mdns_scan_offload"

    const-string v8, "com.android.tethering.flags.nsd_query_with_known_answer"

    const-string v9, "com.android.tethering.flags.nsd_service_picker"

    const-string v10, "com.android.tethering.flags.nsd_use_network_callback_for_local_networks"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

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
            "Landroid/net/connectivity/com/android/tethering/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 111
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/net/connectivity/com/android/tethering/flags/FeatureFlags;>;"
    iget-object v0, p0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 98
    iget-object v0, p0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 99
    invoke-direct {p0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->isOptimizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 100
    const/4 v0, 0x1

    return v0

    .line 102
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist l4sDeveloperOption()Z
    .registers 3

    .line 39
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "com.android.tethering.flags.l4s_developer_option"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist loopbackAccessMetrics()Z
    .registers 3

    .line 45
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "com.android.tethering.flags.loopback_access_metrics"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist netCapabilityPrioritizeUnifiedCommunications()Z
    .registers 3

    .line 51
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "com.android.tethering.flags.net_capability_prioritize_unified_communications"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist netstatsPerQueryFlags()Z
    .registers 3

    .line 57
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "com.android.tethering.flags.netstats_per_query_flags"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist nsdMdnsScanOffload()Z
    .registers 3

    .line 63
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "com.android.tethering.flags.nsd_mdns_scan_offload"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist nsdQueryWithKnownAnswer()Z
    .registers 3

    .line 69
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "com.android.tethering.flags.nsd_query_with_known_answer"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist nsdServicePicker()Z
    .registers 3

    .line 75
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "com.android.tethering.flags.nsd_service_picker"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist nsdUseNetworkCallbackForLocalNetworks()Z
    .registers 3

    .line 81
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "com.android.tethering.flags.nsd_use_network_callback_for_local_networks"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist permissionMapUidMigration()Z
    .registers 3

    .line 87
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "com.android.tethering.flags.permission_map_uid_migration"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist showEntitlementUiToRequesters()Z
    .registers 3

    .line 93
    new-instance v0, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "com.android.tethering.flags.show_entitlement_ui_to_requesters"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/com/android/tethering/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
