.class abstract Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;
.super Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;
.source "WifiServiceImpl.java"


# instance fields
.field private mIsBridgedMode:Z

.field private final mLock:Ljava/lang/Object;

.field protected final mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

.field protected mRequestCallback:Landroid/net/wifi/ISoftApCallback;

.field protected mSoftApCapability:Landroid/net/wifi/SoftApCapability;

.field private mSoftApConnectedClientsMap:Ljava/util/Map;

.field private mSoftApInfoMap:Ljava/util/Map;

.field private mSoftApState:Landroid/net/wifi/SoftApState;

.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 5

    .line 2572
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;-><init>(Lcom/android/server/wifi/WifiServiceImpl;)V

    .line 2581
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mLock:Ljava/lang/Object;

    .line 2582
    new-instance p1, Landroid/net/wifi/SoftApState;

    const/16 v0, 0xb

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p1, v0, v1, v2, v2}, Landroid/net/wifi/SoftApState;-><init>(IILandroid/net/TetheringManager$TetheringRequest;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApState:Landroid/net/wifi/SoftApState;

    .line 2585
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApConnectedClientsMap:Ljava/util/Map;

    .line 2586
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApInfoMap:Ljava/util/Map;

    .line 2587
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mIsBridgedMode:Z

    .line 2589
    iput-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    .line 2590
    new-instance p1, Landroid/os/RemoteCallbackList;

    invoke-direct {p1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

    .line 2593
    iput-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRequestCallback:Landroid/net/wifi/ISoftApCallback;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/server/wifi/WifiServiceImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;-><init>(Lcom/android/server/wifi/WifiServiceImpl;)V

    return-void
.end method

.method private updateSoftApCapabilityWithAvailableChannelList(Landroid/net/wifi/SoftApCapability;Ljava/lang/String;Landroid/util/SparseArray;)Landroid/net/wifi/SoftApCapability;
    .registers 5

    .line 2718
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmIsBootComplete(Lcom/android/server/wifi/WifiServiceImpl;)Z

    move-result v0

    if-nez v0, :cond_9

    return-object p1

    .line 2723
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmCountryCode(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiCountryCode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiCountryCode;->getCurrentDriverCountryCode()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 2724
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    invoke-virtual {v0, p2}, Landroid/net/wifi/SoftApCapability;->setCountryCode(Ljava/lang/String;)V

    .line 2726
    :cond_1a
    iget-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/net/wifi/WifiContext;

    move-result-object p2

    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object p0

    invoke-static {p1, p2, p0, p3}, Lcom/android/server/wifi/util/ApConfigUtil;->updateSoftApCapabilityWithAvailableChannelList(Landroid/net/wifi/SoftApCapability;Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;Landroid/util/SparseArray;)Landroid/net/wifi/SoftApCapability;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getConnectedClients()Ljava/util/Map;
    .registers 2

    .line 2631
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2632
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApConnectedClientsMap:Ljava/util/Map;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 2633
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getIsBridgedMode()Z
    .registers 2

    .line 2643
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2644
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mIsBridgedMode:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 2645
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getSoftApCapability()Landroid/net/wifi/SoftApCapability;
    .registers 6

    .line 2698
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2699
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    if-nez v1, :cond_4b

    .line 2700
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/util/ApConfigUtil;->updateCapabilityFromResource(Landroid/content/Context;)Landroid/net/wifi/SoftApCapability;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    .line 2701
    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v2

    .line 2702
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v2

    .line 2701
    invoke-static {v1, v2}, Lcom/android/server/wifi/util/ApConfigUtil;->updateCapabilityFromConfigStore(Landroid/net/wifi/SoftApCapability;Lcom/android/server/wifi/WifiSettingsConfigStore;)Landroid/net/wifi/SoftApCapability;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    .line 2704
    iget-object v2, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmCountryCode(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiCountryCode;

    move-result-object v2

    .line 2705
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiCountryCode;->getCountryCode()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 2704
    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->updateSoftApCapabilityWithAvailableChannelList(Landroid/net/wifi/SoftApCapability;Ljava/lang/String;Landroid/util/SparseArray;)Landroid/net/wifi/SoftApCapability;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    .line 2706
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiNative;->isMLDApSupportMLO()Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 2707
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    const/4 v2, 0x1

    const-wide/16 v3, 0x1000

    invoke-virtual {v1, v2, v3, v4}, Landroid/net/wifi/SoftApCapability;->setSupportedFeatures(ZJ)V

    goto :goto_4b

    :catchall_49
    move-exception p0

    goto :goto_4f

    .line 2711
    :cond_4b
    :goto_4b
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    monitor-exit v0

    return-object p0

    .line 2712
    :goto_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_3 .. :try_end_50} :catchall_49

    throw p0
.end method

.method public getSoftApInfos()Ljava/util/Map;
    .registers 2

    .line 2637
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2638
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApInfoMap:Ljava/util/Map;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 2639
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getState()Landroid/net/wifi/SoftApState;
    .registers 2

    .line 2596
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2597
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApState:Landroid/net/wifi/SoftApState;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 2598
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public notifyNewCountryCodeChangePending(Ljava/lang/String;)V
    .registers 12

    .line 2649
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    if-nez v0, :cond_5

    return-void

    .line 2651
    :cond_5
    new-instance v0, Landroid/net/wifi/SoftApCapability;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    invoke-direct {v0, v1}, Landroid/net/wifi/SoftApCapability;-><init>(Landroid/net/wifi/SoftApCapability;)V

    .line 2656
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmSettingsConfigStore(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v1

    sget-object v2, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_SOFT_AP_COUNTRY_CODE:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 2657
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 2656
    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "WifiService"

    const/4 v3, 0x0

    if-eqz v1, :cond_ab

    .line 2659
    const-string p1, "BaseSoftApTracker: Using stored SoftAP channels for SoftApCapability since pending country code matches."

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2661
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    .line 2662
    sget-object v1, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v2, v1

    move v4, v3

    :goto_31
    if-ge v4, v2, :cond_40

    aget v5, v1, v4

    .line 2663
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1, v5, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_31

    .line 2666
    :cond_40
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$mgetStoredSoftApAvailableFreqs(Lcom/android/server/wifi/WifiServiceImpl;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 2667
    invoke-static {v2}, Lcom/android/server/wifi/util/ApConfigUtil;->convertFrequencyToBand(I)I

    move-result v4

    .line 2668
    invoke-virtual {p1, v4}, Landroid/util/SparseArray;->contains(I)Z

    move-result v5

    if-nez v5, :cond_65

    goto :goto_4a

    .line 2670
    :cond_65
    invoke-static {v2}, Landroid/net/wifi/ScanResult;->convertFrequencyMhzToChannelIfSupported(I)I

    move-result v2

    const/4 v5, -0x1

    if-ne v2, v5, :cond_6d

    goto :goto_4a

    .line 2673
    :cond_6d
    invoke-virtual {p1, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    .line 2676
    :cond_7b
    sget-object v1, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v2, v1

    move v4, v3

    :goto_7f
    if-ge v4, v2, :cond_cc

    aget v5, v1, v4

    .line 2677
    invoke-virtual {p1, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 2678
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    new-array v7, v7, [I

    move v8, v3

    .line 2679
    :goto_90
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    if-ge v8, v9, :cond_a5

    .line 2680
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    aput v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_90

    .line 2682
    :cond_a5
    invoke-virtual {v0, v5, v7}, Landroid/net/wifi/SoftApCapability;->setSupportedChannelList(I[I)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_7f

    .line 2684
    :cond_ab
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    invoke-virtual {v1}, Landroid/net/wifi/SoftApCapability;->getCountryCode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_cc

    .line 2685
    const-string p1, "BaseSoftApTracker: Invalidating SoftApCapability channels due to pending country code change."

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2688
    sget-object p1, Landroid/net/wifi/SoftApConfiguration;->BAND_TYPES:[I

    array-length v1, p1

    move v2, v3

    :goto_c0
    if-ge v2, v1, :cond_cc

    aget v4, p1, v2

    .line 2689
    new-array v5, v3, [I

    invoke-virtual {v0, v4, v5}, Landroid/net/wifi/SoftApCapability;->setSupportedChannelList(I[I)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_c0

    .line 2694
    :cond_cc
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->onCapabilityChanged(Landroid/net/wifi/SoftApCapability;)V

    return-void
.end method

.method public onBlockedClientConnecting(Landroid/net/wifi/WifiClient;I)V
    .registers 4

    .line 2827
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->notifyRegisterOnBlockedClientConnecting(Landroid/os/RemoteCallbackList;Landroid/net/wifi/WifiClient;I)V

    return-void
.end method

.method public onCapabilityChanged(Landroid/net/wifi/SoftApCapability;)V
    .registers 4

    .line 2808
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2809
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 2810
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_1d

    .line 2812
    :cond_f
    new-instance v1, Landroid/net/wifi/SoftApCapability;

    invoke-direct {v1, p1}, Landroid/net/wifi/SoftApCapability;-><init>(Landroid/net/wifi/SoftApCapability;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApCapability:Landroid/net/wifi/SoftApCapability;

    .line 2813
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_d

    .line 2814
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->notifyRegisterOnCapabilityChanged(Landroid/os/RemoteCallbackList;Landroid/net/wifi/SoftApCapability;)V

    return-void

    .line 2813
    :goto_1d
    :try_start_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_d

    throw p0
.end method

.method public onClientsDisconnected(Landroid/net/wifi/SoftApInfo;Ljava/util/List;)V
    .registers 4

    .line 2841
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->notifyRegisterOnClientsDisconnected(Landroid/os/RemoteCallbackList;Landroid/net/wifi/SoftApInfo;Ljava/util/List;)V

    return-void
.end method

.method public onConnectedClientsOrInfoChanged(Ljava/util/Map;Ljava/util/Map;Z)V
    .registers 7

    .line 2787
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2788
    :try_start_3
    iput-boolean p3, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mIsBridgedMode:Z

    .line 2789
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    if-nez v1, :cond_1a

    if-eqz p3, :cond_1a

    .line 2790
    const-string v1, "WifiService"

    const-string v2, "ShutDown bridged mode, clear isBridged cache in Service"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 2791
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mIsBridgedMode:Z

    goto :goto_1a

    :catchall_18
    move-exception p0

    goto :goto_2d

    .line 2794
    :cond_1a
    :goto_1a
    invoke-static {p2}, Lcom/android/server/wifi/util/ApConfigUtil;->deepCopyForWifiClientListMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApConnectedClientsMap:Ljava/util/Map;

    .line 2795
    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->deepCopyForSoftApInfoMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApInfoMap:Ljava/util/Map;

    .line 2796
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_18

    .line 2797
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->notifyRegisterOnConnectedClientsOrInfoChanged(Landroid/os/RemoteCallbackList;Ljava/util/Map;Ljava/util/Map;Z)V

    return-void

    .line 2796
    :goto_2d
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_18

    throw p0
.end method

.method public onStateChanged(Landroid/net/wifi/SoftApState;)V
    .registers 3

    .line 2775
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->setState(Landroid/net/wifi/SoftApState;)V

    .line 2776
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$SoftApCallbackInternal;->notifyRegisterOnStateChanged(Landroid/os/RemoteCallbackList;Landroid/net/wifi/SoftApState;)V

    return-void
.end method

.method public registerSoftApCallback(Landroid/net/wifi/ISoftApCallback;Ljava/lang/Object;)Z
    .registers 6

    .line 2737
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1, p2}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    const/4 p2, 0x1

    .line 2743
    :try_start_b
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getState()Landroid/net/wifi/SoftApState;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/net/wifi/ISoftApCallback;->onStateChanged(Landroid/net/wifi/SoftApState;)V

    .line 2744
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getSoftApInfos()Ljava/util/Map;

    move-result-object v0

    .line 2745
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getConnectedClients()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getIsBridgedMode()Z

    move-result v2

    .line 2744
    invoke-interface {p1, v0, v1, v2, p2}, Landroid/net/wifi/ISoftApCallback;->onConnectedClientsOrInfoChanged(Ljava/util/Map;Ljava/util/Map;ZZ)V

    .line 2746
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getSoftApCapability()Landroid/net/wifi/SoftApCapability;

    move-result-object p0

    invoke-interface {p1, p0}, Landroid/net/wifi/ISoftApCallback;->onCapabilityChanged(Landroid/net/wifi/SoftApCapability;)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_28} :catch_29

    goto :goto_3d

    :catch_29
    move-exception p0

    .line 2748
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "registerSoftApCallback: remote exception -- "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiService"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3d
    return p2
.end method

.method public setEnablingIfAllowed()Z
    .registers 6

    .line 2608
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2609
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApState:Landroid/net/wifi/SoftApState;

    invoke-virtual {v1}, Landroid/net/wifi/SoftApState;->getState()I

    move-result v1

    const/16 v2, 0xb

    const/4 v3, 0x0

    if-eq v1, v2, :cond_16

    const/16 v2, 0xe

    if-eq v1, v2, :cond_16

    .line 2612
    monitor-exit v0

    return v3

    :catchall_14
    move-exception p0

    goto :goto_23

    .line 2614
    :cond_16
    new-instance v1, Landroid/net/wifi/SoftApState;

    const/16 v2, 0xc

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4, v4}, Landroid/net/wifi/SoftApState;-><init>(IILandroid/net/TetheringManager$TetheringRequest;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApState:Landroid/net/wifi/SoftApState;

    const/4 p0, 0x1

    .line 2616
    monitor-exit v0

    return p0

    .line 2617
    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_14

    throw p0
.end method

.method public setFailedWhileEnabling()V
    .registers 6

    .line 2621
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2622
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApState:Landroid/net/wifi/SoftApState;

    invoke-virtual {v1}, Landroid/net/wifi/SoftApState;->getState()I

    move-result v1

    const/16 v2, 0xc

    if-ne v1, v2, :cond_1b

    .line 2624
    new-instance v1, Landroid/net/wifi/SoftApState;

    const/16 v2, 0xe

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4, v4}, Landroid/net/wifi/SoftApState;-><init>(IILandroid/net/TetheringManager$TetheringRequest;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApState:Landroid/net/wifi/SoftApState;

    goto :goto_1b

    :catchall_19
    move-exception p0

    goto :goto_1d

    .line 2627
    :cond_1b
    :goto_1b
    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw p0
.end method

.method public setRequestCallback(Landroid/net/wifi/ISoftApCallback;)V
    .registers 4

    .line 2761
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRequestCallback:Landroid/net/wifi/ISoftApCallback;

    if-eqz v0, :cond_9

    .line 2762
    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, v0}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 2764
    :cond_9
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRequestCallback:Landroid/net/wifi/ISoftApCallback;

    if-eqz p1, :cond_12

    .line 2766
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    :cond_12
    return-void
.end method

.method public setState(Landroid/net/wifi/SoftApState;)V
    .registers 3

    .line 2602
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2603
    :try_start_3
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mSoftApState:Landroid/net/wifi/SoftApState;

    .line 2604
    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public unregisterSoftApCallback(Landroid/net/wifi/ISoftApCallback;)V
    .registers 2

    .line 2754
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->mRegisteredSoftApCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method

.method public updateAvailChannelListInSoftApCapability(Ljava/lang/String;Landroid/util/SparseArray;)V
    .registers 4

    .line 2733
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->getSoftApCapability()Landroid/net/wifi/SoftApCapability;

    move-result-object v0

    .line 2732
    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->updateSoftApCapabilityWithAvailableChannelList(Landroid/net/wifi/SoftApCapability;Ljava/lang/String;Landroid/util/SparseArray;)Landroid/net/wifi/SoftApCapability;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$BaseSoftApTracker;->onCapabilityChanged(Landroid/net/wifi/SoftApCapability;)V

    return-void
.end method
