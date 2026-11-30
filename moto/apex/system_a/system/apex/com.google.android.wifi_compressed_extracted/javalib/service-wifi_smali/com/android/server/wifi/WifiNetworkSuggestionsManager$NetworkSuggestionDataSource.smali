.class Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;
.super Ljava/lang/Object;
.source "WifiNetworkSuggestionsManager.java"

# interfaces
.implements Lcom/android/server/wifi/NetworkSuggestionStoreData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V
    .registers 2

    .line 530
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;-><init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    return-void
.end method


# virtual methods
.method public fromDeserialized(Ljava/util/Map;)V
    .registers 6

    .line 552
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmActiveNetworkSuggestionsPerApp(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 553
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmActiveNetworkSuggestionsPerApp(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 555
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_82

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 556
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 558
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v2, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    .line 560
    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget v0, v0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->uid:I

    invoke-static {v3, v1, v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$mstartTrackingAppOpsChange(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Ljava/lang/String;I)V

    .line 561
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_49
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 562
    iget-object v2, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v2, v2, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-eqz v2, :cond_61

    .line 563
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v2, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$maddToPasspointInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    goto :goto_49

    .line 565
    :cond_61
    iget-object v2, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v2, v2, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-boolean v2, v2, Landroid/net/wifi/WifiConfiguration;->isMostRecentlyConnected:Z

    if-eqz v2, :cond_7c

    .line 566
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v2}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmLruConnectionTracker(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/util/LruConnectionTracker;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v3

    .line 567
    invoke-virtual {v1, v3}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/util/LruConnectionTracker;->addNetwork(Landroid/net/wifi/WifiConfiguration;)V

    .line 570
    :cond_7c
    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v2, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$maddToScanResultMatchInfoMap(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;)V

    goto :goto_49

    .line 574
    :cond_82
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fputmUserDataLoaded(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Z)V

    return-void
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 588
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmHasNewDataToSerialize(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 3

    .line 579
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fputmUserDataLoaded(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Z)V

    .line 580
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmActiveNetworkSuggestionsPerApp(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 581
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmActiveScanResultMatchInfoWithBssid(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 582
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmActiveScanResultMatchInfoWithNoBssid(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 583
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmPasspointInfo(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public toSerialize()Ljava/util/Map;
    .registers 7

    .line 533
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmActiveNetworkSuggestionsPerApp(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_58

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 534
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;

    iget-object v1, v1, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$PerAppInfo;->extNetworkSuggestions:Ljava/util/Map;

    .line 535
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    .line 534
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;

    .line 536
    iget-object v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v3, v3, Landroid/net/wifi/WifiNetworkSuggestion;->passpointConfiguration:Landroid/net/wifi/hotspot2/PasspointConfiguration;

    if-eqz v3, :cond_3d

    goto :goto_2a

    .line 539
    :cond_3d
    iget-object v3, v2, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->wns:Landroid/net/wifi/WifiNetworkSuggestion;

    iget-object v3, v3, Landroid/net/wifi/WifiNetworkSuggestion;->wifiConfiguration:Landroid/net/wifi/WifiConfiguration;

    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v4}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmLruConnectionTracker(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/util/LruConnectionTracker;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v5

    .line 540
    invoke-virtual {v2, v5}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$ExtendedWifiNetworkSuggestion;->createInternalWifiConfiguration(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/android/server/wifi/util/LruConnectionTracker;->isMostRecentlyConnected(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    iput-boolean v2, v3, Landroid/net/wifi/WifiConfiguration;->isMostRecentlyConnected:Z

    goto :goto_2a

    .line 546
    :cond_58
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fputmHasNewDataToSerialize(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;Z)V

    .line 547
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$NetworkSuggestionDataSource;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmActiveNetworkSuggestionsPerApp(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method
