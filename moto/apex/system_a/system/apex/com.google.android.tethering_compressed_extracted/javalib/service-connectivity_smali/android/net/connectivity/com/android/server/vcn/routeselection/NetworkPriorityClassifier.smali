.class abstract Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;
.super Ljava/lang/Object;
.source "NetworkPriorityClassifier.java"


# static fields
.field static final PRIORITY_FALLBACK:I = 0x7fffffff

.field private static final TAG:Ljava/lang/String; = "NetworkPriorityClassifier"

.field static final WIFI_ENTRY_RSSI_THRESHOLD_DEFAULT:I = -0x46

.field static final WIFI_EXIT_RSSI_THRESHOLD_DEFAULT:I = -0x4a


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public static calculatePriorityClass(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;ZLandroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)I
    .registers 17

    .line 104
    iget-boolean v0, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->isBlocked:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_19

    .line 105
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Network blocked for System Server: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->logWtf(Ljava/lang/String;)V

    return v1

    :cond_19
    if-nez p4, :cond_21

    .line 110
    const-string p0, "Got null snapshot"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->logWtf(Ljava/lang/String;)V

    return v1

    .line 115
    :cond_21
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_26
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroid/net/vcn/VcnUnderlyingNetworkTemplate;

    move-object v3, p0

    move-object v5, p1

    move-object v6, p3

    move-object v7, p4

    move v8, p5

    move-object/from16 v9, p6

    .line 116
    invoke-static/range {v3 .. v9}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->checkMatchesPriorityRule(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/vcn/VcnUnderlyingNetworkTemplate;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;ZLandroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)Z

    move-result v2

    if-eqz v2, :cond_41

    return v0

    :cond_41
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 129
    :cond_44
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/16 p2, 0xc

    .line 130
    invoke-virtual {p1, p2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p2

    if-nez p2, :cond_5d

    .line 131
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->isInTestMode()Z

    move-result p0

    if-eqz p0, :cond_5c

    const/4 p0, 0x7

    invoke-virtual {p1, p0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-eqz p0, :cond_5c

    goto :goto_5d

    :cond_5c
    return v1

    :cond_5d
    :goto_5d
    const p0, 0x7fffffff

    return p0
.end method

.method public static checkMatchesCellPriorityRule(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Z
    .registers 9

    .line 260
    iget-object p2, p2, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/4 v0, 0x0

    .line 262
    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-nez v1, :cond_a

    return v0

    .line 267
    :cond_a
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v1

    check-cast v1, Landroid/net/TelephonyNetworkSpecifier;

    if-nez v1, :cond_18

    .line 269
    const-string p0, "Got null NetworkSpecifier"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->logWtf(Ljava/lang/String;)V

    return v0

    .line 273
    :cond_18
    invoke-virtual {v1}, Landroid/net/TelephonyNetworkSpecifier;->getSubscriptionId()I

    move-result v1

    .line 276
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object p0

    const-class v2, Landroid/telephony/TelephonyManager;

    .line 277
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    .line 278
    invoke-virtual {p0, v1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p0

    .line 280
    invoke-virtual {p1}, Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;->getOperatorPlmnIds()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_45

    .line 281
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v1

    .line 282
    invoke-virtual {p1}, Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;->getOperatorPlmnIds()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_45

    return v0

    .line 287
    :cond_45
    invoke-virtual {p1}, Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;->getSimSpecificCarrierIds()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_62

    .line 288
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getSimSpecificCarrierId()I

    move-result p0

    .line 289
    invoke-virtual {p1}, Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;->getSimSpecificCarrierIds()Ljava/util/Set;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_62

    return v0

    .line 294
    :cond_62
    invoke-virtual {p1}, Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;->getRoaming()I

    move-result p0

    const/16 v1, 0x12

    .line 295
    invoke-virtual {p2, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    const/4 v2, 0x1

    if-ne p0, v2, :cond_71

    if-nez v1, :cond_76

    :cond_71
    const/4 v3, 0x2

    if-ne p0, v3, :cond_77

    if-nez v1, :cond_77

    :cond_76
    return v0

    .line 301
    :cond_77
    invoke-virtual {p1}, Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;->getOpportunistic()I

    move-result p0

    .line 302
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getSubscriptionIds()Ljava/util/Set;

    move-result-object p1

    invoke-static {p4, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->isOpportunistic(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Ljava/util/Set;)Z

    move-result p1

    if-ne p0, v2, :cond_ad

    if-nez p1, :cond_88

    return v0

    .line 318
    :cond_88
    invoke-virtual {p4, p3}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getAllSubIdsInGroup(Landroid/os/ParcelUuid;)Ljava/util/Set;

    move-result-object p0

    .line 319
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getActiveDataSubscriptionId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b2

    .line 320
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getSubscriptionIds()Ljava/util/Set;

    move-result-object p0

    .line 321
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getActiveDataSubscriptionId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b2

    return v0

    :cond_ad
    if-ne p0, v3, :cond_b2

    if-nez p1, :cond_b2

    return v0

    :cond_b2
    return v2
.end method

.method public static checkMatchesPriorityRule(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/vcn/VcnUnderlyingNetworkTemplate;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;ZLandroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)Z
    .registers 15

    .line 146
    iget-object v0, p2, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 148
    invoke-virtual {p1}, Landroid/net/vcn/VcnUnderlyingNetworkTemplate;->getMetered()I

    move-result v1

    const/16 v2, 0xb

    .line 149
    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v4, :cond_12

    if-nez v2, :cond_17

    :cond_12
    const/4 v5, 0x2

    if-ne v1, v5, :cond_18

    if-nez v2, :cond_18

    :cond_17
    return v3

    .line 157
    :cond_18
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getLinkUpstreamBandwidthKbps()I

    move-result v1

    invoke-virtual {p1}, Landroid/net/vcn/VcnUnderlyingNetworkTemplate;->getMinExitUpstreamBandwidthKbps()I

    move-result v2

    if-lt v1, v2, :cond_ba

    .line 158
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getLinkUpstreamBandwidthKbps()I

    move-result v1

    .line 159
    invoke-virtual {p1}, Landroid/net/vcn/VcnUnderlyingNetworkTemplate;->getMinEntryUpstreamBandwidthKbps()I

    move-result v2

    if-ge v1, v2, :cond_30

    if-nez p5, :cond_30

    goto/16 :goto_ba

    .line 164
    :cond_30
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getLinkDownstreamBandwidthKbps()I

    move-result v1

    .line 165
    invoke-virtual {p1}, Landroid/net/vcn/VcnUnderlyingNetworkTemplate;->getMinExitDownstreamBandwidthKbps()I

    move-result v2

    if-lt v1, v2, :cond_ba

    .line 166
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getLinkDownstreamBandwidthKbps()I

    move-result v1

    .line 167
    invoke-virtual {p1}, Landroid/net/vcn/VcnUnderlyingNetworkTemplate;->getMinEntryDownstreamBandwidthKbps()I

    move-result v2

    if-ge v1, v2, :cond_47

    if-nez p5, :cond_47

    goto :goto_ba

    .line 173
    :cond_47
    invoke-virtual {p1}, Landroid/net/vcn/VcnUnderlyingNetworkTemplate;->getCapabilitiesMatchCriteria()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_53
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_85

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 174
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 175
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v4, :cond_7c

    .line 177
    invoke-virtual {v0, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v7

    if-nez v7, :cond_7c

    return v3

    :cond_7c
    if-ne v2, v5, :cond_53

    .line 179
    invoke-virtual {v0, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-eqz v2, :cond_53

    return v3

    .line 184
    :cond_85
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->isInTestMode()Z

    move-result v1

    if-eqz v1, :cond_93

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_93

    return v4

    .line 188
    :cond_93
    instance-of v0, p1, Landroid/net/vcn/VcnWifiUnderlyingNetworkTemplate;

    if-eqz v0, :cond_9e

    .line 189
    check-cast p1, Landroid/net/vcn/VcnWifiUnderlyingNetworkTemplate;

    invoke-static {p1, p2, p5, p6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->checkMatchesWifiPriorityRule(Landroid/net/vcn/VcnWifiUnderlyingNetworkTemplate;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;ZLandroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)Z

    move-result p0

    return p0

    .line 196
    :cond_9e
    instance-of p5, p1, Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;

    if-eqz p5, :cond_a9

    .line 197
    check-cast p1, Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;

    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->checkMatchesCellPriorityRule(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/vcn/VcnCellUnderlyingNetworkTemplate;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Z

    move-result p0

    return p0

    .line 207
    :cond_a9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Got unknown VcnUnderlyingNetworkTemplate class: "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 205
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->logWtf(Ljava/lang/String;)V

    :cond_ba
    :goto_ba
    return v3
.end method

.method public static checkMatchesWifiPriorityRule(Landroid/net/vcn/VcnWifiUnderlyingNetworkTemplate;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;ZLandroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)Z
    .registers 8

    .line 217
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/4 v1, 0x1

    .line 219
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_b

    return v3

    .line 224
    :cond_b
    invoke-static {p1, p2, p3}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->isWifiRssiAcceptable(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;ZLandroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)Z

    move-result p1

    if-nez p1, :cond_12

    return v3

    .line 228
    :cond_12
    invoke-virtual {p0}, Landroid/net/vcn/VcnWifiUnderlyingNetworkTemplate;->getSsids()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2b

    .line 229
    invoke-virtual {p0}, Landroid/net/vcn/VcnWifiUnderlyingNetworkTemplate;->getSsids()Ljava/util/Set;

    move-result-object p0

    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getSsid()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2b

    return v3

    :cond_2b
    return v1
.end method

.method static getWifiEntryRssiThreshold(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)I
    .registers 3

    const/16 v0, -0x46

    if-eqz p0, :cond_b

    .line 347
    const-string v1, "android.net.vcn.key_network_selection_wifi_entry_rssi_int"

    invoke-virtual {p0, v1, v0}, Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    :cond_b
    return v0
.end method

.method static getWifiExitRssiThreshold(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)I
    .registers 3

    const/16 v0, -0x4a

    if-eqz p0, :cond_b

    .line 356
    const-string v1, "android.net.vcn.key_network_selection_wifi_exit_rssi_int"

    invoke-virtual {p0, v1, v0}, Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    :cond_b
    return v0
.end method

.method static isOpportunistic(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Ljava/util/Set;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_9

    .line 334
    const-string p0, "Got null snapshot"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->logWtf(Ljava/lang/String;)V

    return v0

    .line 337
    :cond_9
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 338
    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->isOpportunistic(I)Z

    move-result v1

    if-eqz v1, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_25
    return v0
.end method

.method private static isWifiRssiAcceptable(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;ZLandroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)Z
    .registers 5

    .line 240
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/4 v0, 0x1

    if-eqz p1, :cond_10

    .line 242
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getSignalStrength()I

    move-result p1

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->getWifiExitRssiThreshold(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)I

    move-result v1

    if-lt p1, v1, :cond_10

    return v0

    .line 246
    :cond_10
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getSignalStrength()I

    move-result p0

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->getWifiEntryRssiThreshold(Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)I

    move-result p1

    if-lt p0, p1, :cond_1b

    return v0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method private static logWtf(Ljava/lang/String;)V
    .registers 4

    .line 364
    sget-object v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkPriorityClassifier;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    sget-object v1, Landroid/net/connectivity/com/android/server/VcnManagementService;->LOCAL_LOG:Landroid/net/connectivity/android/util/LocalLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " WTF: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/net/connectivity/android/util/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method
