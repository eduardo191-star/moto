.class public Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;


# instance fields
.field private blacklist mFinalizedFlags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;",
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
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 18
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    new-instance v0, Ljava/util/HashSet;

    const-string v1, ""

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    .line 89
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 94
    new-instance v0, Ljava/util/HashMap;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/util/Map$Entry;

    .line 96
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x24

    if-lt v3, v6, :cond_2c

    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    const v7, 0x36ee81

    if-lt v3, v7, :cond_2c

    move v3, v4

    goto :goto_2d

    :cond_2c
    move v3, v5

    :goto_2d
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v7, "android.net.platform.flags.avoid_bad_wifi_from_carrier_config"

    invoke-static {v7, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v2, v5

    .line 97
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_3f

    move v3, v4

    goto :goto_40

    :cond_3f
    move v3, v5

    :goto_40
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v7, "android.net.platform.flags.deprecate_network_policy_callback"

    invoke-static {v7, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v2, v4

    .line 98
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_51

    goto :goto_52

    :cond_51
    move v4, v5

    :goto_52
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "android.net.platform.flags.register_nsd_offload_engine"

    invoke-static {v4, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    .line 99
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v1

    const/4 v3, 0x3

    aput-object v1, v2, v3

    .line 95
    invoke-static {v2}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    .line 19
    iput-object p1, p0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 20
    return-void
.end method


# virtual methods
.method public blacklist autonomousRepairingInitiation()Z
    .registers 3

    .line 24
    new-instance v0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "android.net.platform.flags.autonomous_repairing_initiation"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist avoidBadWifiFromCarrierConfig()Z
    .registers 3

    .line 30
    new-instance v0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "android.net.platform.flags.avoid_bad_wifi_from_carrier_config"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist bluetoothPairingHardening()Z
    .registers 3

    .line 36
    new-instance v0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "android.net.platform.flags.bluetooth_pairing_hardening"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist connectivityServiceDestroySocket()Z
    .registers 3

    .line 42
    new-instance v0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "android.net.platform.flags.connectivity_service_destroy_socket"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist connectivityServiceModifyQdiscClsact()Z
    .registers 3

    .line 48
    new-instance v0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "android.net.platform.flags.connectivity_service_modify_qdisc_clsact"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist deprecateNetworkPolicyCallback()Z
    .registers 3

    .line 54
    new-instance v0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "android.net.platform.flags.deprecate_network_policy_callback"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 76
    const-string v6, "android.net.platform.flags.mdns_improvement_for_25q2"

    const-string v7, "android.net.platform.flags.register_nsd_offload_engine"

    const-string v0, "android.net.platform.flags.autonomous_repairing_initiation"

    const-string v1, "android.net.platform.flags.avoid_bad_wifi_from_carrier_config"

    const-string v2, "android.net.platform.flags.bluetooth_pairing_hardening"

    const-string v3, "android.net.platform.flags.connectivity_service_destroy_socket"

    const-string v4, "android.net.platform.flags.connectivity_service_modify_qdisc_clsact"

    const-string v5, "android.net.platform.flags.deprecate_network_policy_callback"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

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
            "Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 72
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/net/connectivity/android/net/platform/flags/FeatureFlags;>;"
    iget-object v0, p0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagFinalized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 104
    iget-object v0, p0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 105
    const/4 v0, 0x0

    return v0

    .line 107
    :cond_a
    iget-object v0, p0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public blacklist mdnsImprovementFor25q2()Z
    .registers 3

    .line 60
    new-instance v0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "android.net.platform.flags.mdns_improvement_for_25q2"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist registerNsdOffloadEngine()Z
    .registers 3

    .line 66
    new-instance v0, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "android.net.platform.flags.register_nsd_offload_engine"

    invoke-virtual {p0, v1, v0}, Landroid/net/connectivity/android/net/platform/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
