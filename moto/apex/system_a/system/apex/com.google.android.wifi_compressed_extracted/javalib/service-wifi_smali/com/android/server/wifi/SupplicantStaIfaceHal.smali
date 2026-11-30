.class public Lcom/android/server/wifi/SupplicantStaIfaceHal;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHal.java"


# instance fields
.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private final mEventHandler:Landroid/os/Handler;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mLock:Ljava/lang/Object;

.field private final mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/FrameworkFacade;Landroid/os/Handler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/WifiInjector;)V
    .registers 11

    .line 836
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    .line 837
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mContext:Landroid/content/Context;

    .line 838
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 839
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 840
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mEventHandler:Landroid/os/Handler;

    .line 841
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mClock:Lcom/android/server/wifi/Clock;

    .line 842
    iput-object p6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 843
    iput-object p7, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 844
    iput-object p8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 845
    iput-object p9, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 846
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->createStaIfaceHalMockable()Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez p1, :cond_2b

    .line 848
    const-string p0, "SupplicantStaIfaceHal"

    const-string p1, "Failed to get internal ISupplicantStaIfaceHal instance."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2b
    return-void
.end method

.method private handleNullHal(Ljava/lang/String;)Z
    .registers 3

    .line 2443
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Cannot call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because HAL object is null."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantStaIfaceHal"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method protected static supplicantEventCodeToString(I)Ljava/lang/String;
    .registers 3

    packed-switch p0, :pswitch_data_2a

    .line 664
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid SupplicantEventCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 662
    :pswitch_12
    const-string p0, "OPEN_SSL_FAILURE"

    return-object p0

    .line 660
    :pswitch_15
    const-string p0, "SSID_TEMP_DISABLED"

    return-object p0

    .line 658
    :pswitch_18
    const-string p0, "EAP_FAILURE"

    return-object p0

    .line 656
    :pswitch_1b
    const-string p0, "EAP_METHOD_SELECTED"

    return-object p0

    .line 654
    :pswitch_1e
    const-string p0, "ASSOCIATED"

    return-object p0

    .line 652
    :pswitch_21
    const-string p0, "ASSOCIATING"

    return-object p0

    .line 650
    :pswitch_24
    const-string p0, "DISCONNECTED"

    return-object p0

    .line 648
    :pswitch_27
    const-string p0, "CONNECTED"

    return-object p0

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
    .end packed-switch
.end method


# virtual methods
.method public addDppPeerUri(Ljava/lang/String;Ljava/lang/String;)I
    .registers 6

    .line 2043
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2044
    :try_start_3
    const-string v1, "addDppPeerUri"

    .line 2045
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2046
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, -0x1

    .line 2047
    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2049
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->addDppPeerUri(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    monitor-exit v0

    return p0

    .line 2050
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public addHlpReq(Ljava/lang/String;[B[B)Z
    .registers 7

    .line 1779
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1780
    :try_start_3
    const-string v1, "addHlpReq"

    .line 1781
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1782
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1784
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->addHlpReq(Ljava/lang/String;[B[B)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1785
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public addQosPolicyRequestForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 4

    .line 2323
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v0, :cond_b

    .line 2324
    const-string p1, "addQosPolicyRequestForScs"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    return-object p0

    .line 2327
    :cond_b
    invoke-interface {v0, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->addQosPolicyRequestForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public addRxFilter(Ljava/lang/String;I)Z
    .registers 6

    .line 1658
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1659
    :try_start_3
    const-string v1, "addRxFilter"

    .line 1660
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1661
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1663
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->addRxFilter(Ljava/lang/String;I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1664
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public cancelUsdPublish(Ljava/lang/String;I)V
    .registers 6

    .line 2571
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2572
    :try_start_3
    const-string v1, "cancelUsdPublish"

    .line 2573
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_10

    .line 2574
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 2575
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 2577
    :cond_10
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->cancelUsdPublish(Ljava/lang/String;I)V

    .line 2578
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method

.method public cancelUsdSubscribe(Ljava/lang/String;I)V
    .registers 6

    .line 2585
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2586
    :try_start_3
    const-string v1, "cancelUsdSubscribe"

    .line 2587
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_10

    .line 2588
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 2589
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 2591
    :cond_10
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->cancelUsdSubscribe(Ljava/lang/String;I)V

    .line 2592
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method

.method public connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    .line 1062
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1063
    :try_start_3
    const-string v1, "connectToNetwork"

    .line 1064
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1065
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1067
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1068
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method protected createStaIfaceHalMockable()Lcom/android/server/wifi/ISupplicantStaIfaceHal;
    .registers 13

    .line 909
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 911
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->isServiceAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 912
    const-string v0, "SupplicantStaIfaceHal"

    const-string v2, "Initializing SupplicantStaIfaceHal using AIDL Mainline implementation"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 913
    new-instance v3, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mEventHandler:Landroid/os/Handler;

    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v9, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    iget-object v10, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    iget-object v11, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-direct/range {v3 .. v11}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Landroid/os/Handler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/WifiInjector;)V

    monitor-exit v1

    return-object v3

    :catchall_29
    move-exception v0

    move-object p0, v0

    goto :goto_7e

    .line 917
    :cond_2c
    invoke-static {}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->serviceDeclared()Z

    move-result v0

    if-eqz v0, :cond_50

    .line 919
    const-string v0, "SupplicantStaIfaceHal"

    const-string v2, "Initializing SupplicantStaIfaceHal using AIDL Vendor implementation."

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 920
    new-instance v3, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mEventHandler:Landroid/os/Handler;

    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v9, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    iget-object v10, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    iget-object v11, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-direct/range {v3 .. v11}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Landroid/os/Handler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/WifiInjector;)V

    monitor-exit v1

    return-object v3

    .line 924
    :cond_50
    invoke-static {}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->serviceDeclared()Z

    move-result v0

    if-eqz v0, :cond_74

    .line 926
    const-string v0, "SupplicantStaIfaceHal"

    const-string v2, "Initializing SupplicantStaIfaceHal using HIDL implementation."

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 927
    new-instance v3, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mEventHandler:Landroid/os/Handler;

    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mClock:Lcom/android/server/wifi/Clock;

    iget-object v9, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v10, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    iget-object v11, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-direct/range {v3 .. v11}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/FrameworkFacade;Landroid/os/Handler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;)V

    monitor-exit v1

    return-object v3

    .line 930
    :cond_74
    const-string p0, "SupplicantStaIfaceHal"

    const-string v0, "No HIDL or AIDL service available for SupplicantStaIfaceHal."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 931
    monitor-exit v1

    return-object p0

    .line 932
    :goto_7e
    monitor-exit v1
    :try_end_7f
    .catchall {:try_start_3 .. :try_end_7f} :catchall_29

    throw p0
.end method

.method public deregisterDeathHandler()Z
    .registers 4

    .line 986
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 987
    :try_start_3
    const-string v1, "deregisterDeathHandler"

    .line 988
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 989
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 991
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->deregisterDeathHandler()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 992
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public disableCurrentNetwork(Ljava/lang/String;)Z
    .registers 5

    .line 1144
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1145
    :try_start_3
    const-string v1, "disableCurrentNetwork"

    .line 1146
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1147
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1149
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->disableCurrentNetwork(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1150
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public disableMscs(Ljava/lang/String;)V
    .registers 3

    .line 2422
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v0, :cond_a

    .line 2423
    const-string p1, "disableMscs"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    return-void

    .line 2426
    :cond_a
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->disableMscs(Ljava/lang/String;)V

    return-void
.end method

.method public disconnect(Ljava/lang/String;)Z
    .registers 5

    .line 1468
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1469
    :try_start_3
    const-string v1, "disconnect"

    .line 1470
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1471
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1473
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->disconnect(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1474
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method protected dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 2617
    const-string v0, "Dump of SupplicantStaIfaceHal"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2618
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Implemented: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-eqz v1, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2619
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-eqz p0, :cond_24

    .line 2620
    invoke-interface {p0, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->dump(Ljava/io/PrintWriter;)V

    :cond_24
    return-void
.end method

.method public enableAutoReconnect(Ljava/lang/String;Z)Z
    .registers 6

    .line 1900
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1901
    :try_start_3
    const-string v1, "enableAutoReconnect"

    .line 1902
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1903
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1905
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->enableAutoReconnect(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1906
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public enableMscs(Landroid/net/wifi/MscsParams;Ljava/lang/String;)V
    .registers 4

    .line 2398
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v0, :cond_a

    .line 2399
    const-string p1, "enableMscs"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    return-void

    .line 2402
    :cond_a
    invoke-interface {v0, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->enableMscs(Landroid/net/wifi/MscsParams;Ljava/lang/String;)V

    return-void
.end method

.method enableVerboseLogging(ZZ)V
    .registers 4

    .line 876
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 877
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-eqz p0, :cond_d

    .line 878
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->enableVerboseLogging(ZZ)V

    goto :goto_d

    :catchall_b
    move-exception p0

    goto :goto_f

    .line 880
    :cond_d
    :goto_d
    monitor-exit v0

    return-void

    :goto_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_b

    throw p0
.end method

.method public flushAllHlp(Ljava/lang/String;)Z
    .registers 5

    .line 1761
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1762
    :try_start_3
    const-string v1, "flushAllHlp"

    .line 1763
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1764
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1766
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->flushAllHlp(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1767
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public generateDppBootstrapInfoForResponder(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;
    .registers 8

    .line 2130
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2131
    :try_start_3
    const-string v1, "generateDppBootstrapInfoForResponder"

    .line 2132
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_15

    .line 2133
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 2134
    new-instance p0, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;-><init>()V

    monitor-exit v0

    return-object p0

    :catchall_13
    move-exception p0

    goto :goto_1b

    .line 2136
    :cond_15
    invoke-interface {v2, p1, p2, p3, p4}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->generateDppBootstrapInfoForResponder(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2138
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_13

    throw p0
.end method

.method public generateSelfDppConfiguration(Ljava/lang/String;Ljava/lang/String;[B)Z
    .registers 7

    .line 2366
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2367
    :try_start_3
    const-string v1, "generateSelfDppConfiguration"

    .line 2368
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2369
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2371
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->generateSelfDppConfiguration(Ljava/lang/String;Ljava/lang/String;[B)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2372
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getAdvancedCapabilities(Ljava/lang/String;)Ljava/util/BitSet;
    .registers 5

    .line 1947
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1948
    :try_start_3
    const-string v1, "getAdvancedCapabilities"

    .line 1949
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_15

    .line 1950
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 1951
    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    monitor-exit v0

    return-object p0

    :catchall_13
    move-exception p0

    goto :goto_1b

    .line 1953
    :cond_15
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->getAdvancedCapabilities(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1954
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_13

    throw p0
.end method

.method public getConnectionCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;
    .registers 5

    .line 1992
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1993
    :try_start_3
    const-string v1, "getConnectionCapabilities"

    .line 1994
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_15

    .line 1995
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 1996
    new-instance p0, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;-><init>()V

    monitor-exit v0

    return-object p0

    :catchall_13
    move-exception p0

    goto :goto_1b

    .line 1998
    :cond_15
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->getConnectionCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1999
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_13

    throw p0
.end method

.method public getConnectionMloLinksInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;
    .registers 5

    .line 2026
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2027
    :try_start_3
    const-string v1, "getConnectionMloLinksInfo"

    .line 2028
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2029
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 2030
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2032
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->getConnectionMloLinksInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2033
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getCurrentNetworkEapAnonymousIdentity(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1194
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1195
    :try_start_3
    const-string v1, "getCurrentNetworkEapAnonymousIdentity"

    .line 1196
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1197
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 1198
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1200
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->getCurrentNetworkEapAnonymousIdentity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1201
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getCurrentNetworkSecurityParams(Ljava/lang/String;)Landroid/net/wifi/SecurityParams;
    .registers 5

    .line 2274
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2275
    :try_start_3
    const-string v1, "getCurrentNetworkSecurityParams"

    .line 2276
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2277
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 2278
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2280
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->getCurrentNetworkSecurityParams(Ljava/lang/String;)Landroid/net/wifi/SecurityParams;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2281
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getMacAddress(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1607
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1608
    :try_start_3
    const-string v1, "getMacAddress"

    .line 1609
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1610
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 1611
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1613
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1614
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getSignalPollResults(Ljava/lang/String;)Lcom/android/server/wifi/WifiSignalPollResults;
    .registers 5

    .line 2009
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2010
    :try_start_3
    const-string v1, "getSignalPollResults"

    .line 2011
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2012
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 2013
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2015
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->getSignalPollResults(Ljava/lang/String;)Lcom/android/server/wifi/WifiSignalPollResults;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2016
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getUsdCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;
    .registers 5

    .line 2497
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2498
    :try_start_3
    const-string v1, "getUsdCapabilities"

    .line 2499
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2500
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 2501
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2503
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->getUsdCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2504
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getWpaDriverFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;
    .registers 5

    .line 1961
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1962
    :try_start_3
    const-string v1, "getWpaDriverFeatureSet"

    .line 1963
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_15

    .line 1964
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 1965
    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    monitor-exit v0

    return-object p0

    :catchall_13
    move-exception p0

    goto :goto_1b

    .line 1967
    :cond_15
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->getWpaDriverFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1968
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_13

    throw p0
.end method

.method public initialize()Z
    .registers 4

    .line 890
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 891
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    const/4 v1, 0x0

    if-nez p0, :cond_13

    .line 892
    const-string p0, "SupplicantStaIfaceHal"

    const-string v2, "Internal ISupplicantStaIfaceHal instance does not exist."

    invoke-static {p0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 893
    monitor-exit v0

    return v1

    :catchall_11
    move-exception p0

    goto :goto_25

    .line 895
    :cond_13
    invoke-interface {p0}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->initialize()Z

    move-result p0

    if-nez p0, :cond_22

    .line 896
    const-string p0, "SupplicantStaIfaceHal"

    const-string v2, "Failed to init ISupplicantStaIfaceHal, stopping startup."

    invoke-static {p0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 897
    monitor-exit v0

    return v1

    :cond_22
    const/4 p0, 0x1

    .line 899
    monitor-exit v0

    return p0

    .line 900
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_11

    throw p0
.end method

.method public initiateAnqpQuery(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .registers 8

    .line 1556
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1557
    :try_start_3
    const-string v1, "initiateAnqpQuery"

    .line 1558
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1559
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1561
    :cond_11
    invoke-interface {v2, p1, p2, p3, p4}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->initiateAnqpQuery(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1562
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public initiateHs20IconQuery(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 1591
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1592
    :try_start_3
    const-string v1, "initiateHs20IconQuery"

    .line 1593
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1594
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1596
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->initiateHs20IconQuery(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1597
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public initiateTdlsDiscover(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1502
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1503
    :try_start_3
    const-string v1, "initiateTdlsDiscover"

    .line 1504
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1505
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1507
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->initiateTdlsDiscover(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1508
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public initiateTdlsSetup(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1519
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1520
    :try_start_3
    const-string v1, "initiateTdlsSetup"

    .line 1521
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1522
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1524
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->initiateTdlsSetup(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1525
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public initiateTdlsTeardown(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1535
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1536
    :try_start_3
    const-string v1, "initiateTdlsTeardown"

    .line 1537
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1538
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1540
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->initiateTdlsTeardown(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1541
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public initiateVenueUrlAnqpQuery(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1573
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1574
    :try_start_3
    const-string v1, "initiateVenueUrlAnqpQuery"

    .line 1575
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1576
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1578
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->initiateVenueUrlAnqpQuery(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1579
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public isAidlService()Z
    .registers 1

    .line 858
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-eqz p0, :cond_a

    instance-of p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public isAidlServiceVersionAtLeast(I)Z
    .registers 3

    .line 868
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->isAidlService()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    check-cast p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;

    .line 869
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public isInitializationComplete()Z
    .registers 4

    .line 1012
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1013
    :try_start_3
    const-string v1, "isInitializationComplete"

    .line 1014
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1015
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1017
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->isInitializationComplete()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1018
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public isInitializationStarted()Z
    .registers 4

    .line 999
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1000
    :try_start_3
    const-string v1, "isInitializationStarted"

    .line 1001
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1002
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1004
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->isInitializationStarted()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1005
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public isRsnOverridingSupported(Ljava/lang/String;)Z
    .registers 5

    .line 1975
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1976
    :try_start_3
    const-string v1, "isRsnOverridingSupported"

    .line 1977
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1978
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 1979
    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1981
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->isRsnOverridingSupported(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1982
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public reassociate(Ljava/lang/String;)Z
    .registers 5

    .line 1436
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1437
    :try_start_3
    const-string v1, "reassociate"

    .line 1438
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1439
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1441
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->reassociate(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1442
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public reconnect(Ljava/lang/String;)Z
    .registers 5

    .line 1452
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1453
    :try_start_3
    const-string v1, "reconnect"

    .line 1454
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1455
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1457
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->reconnect(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1458
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public registerDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)Z
    .registers 5

    .line 972
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 973
    :try_start_3
    const-string v1, "registerDeathHandler"

    .line 974
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 975
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 977
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->registerDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 978
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public registerDppCallback(Lcom/android/server/wifi/WifiNative$DppEventCallback;)V
    .registers 5

    .line 2179
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2180
    :try_start_3
    const-string v1, "registerDppCallback"

    .line 2181
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_10

    .line 2182
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 2183
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 2185
    :cond_10
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->registerDppCallback(Lcom/android/server/wifi/WifiNative$DppEventCallback;)V

    .line 2186
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method

.method public registerQosScsResponseCallback(Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;)V
    .registers 3

    .line 2349
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v0, :cond_a

    .line 2350
    const-string p1, "registerQosScsResponseCallback"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    return-void

    .line 2353
    :cond_a
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->registerQosScsResponseCallback(Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;)V

    return-void
.end method

.method public registerUsdEventsCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;)V
    .registers 5

    .line 2527
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2528
    :try_start_3
    const-string v1, "registerUsdEventsCallback"

    .line 2529
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_10

    .line 2530
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 2531
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 2533
    :cond_10
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->registerUsdEventsCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;)V

    .line 2534
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method

.method public removeAllNetworks(Ljava/lang/String;)Z
    .registers 5

    .line 1129
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1130
    :try_start_3
    const-string v1, "removeAllNetworks"

    .line 1131
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1132
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1134
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->removeAllNetworks(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1135
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public removeAllQosPolicies(Ljava/lang/String;)Z
    .registers 3

    .line 2311
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v0, :cond_b

    .line 2312
    const-string p1, "removeAllQosPolicies"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2314
    :cond_b
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->removeAllQosPolicies(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public removeDppUri(Ljava/lang/String;I)Z
    .registers 6

    .line 2060
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2061
    :try_start_3
    const-string v1, "removeDppUri"

    .line 2062
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2063
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2065
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->removeDppUri(Ljava/lang/String;I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2066
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public removeNetworkCachedData(I)V
    .registers 5

    .line 1096
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1097
    :try_start_3
    const-string v1, "removeNetworkCachedData"

    .line 1098
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_10

    .line 1099
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 1100
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 1102
    :cond_10
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->removeNetworkCachedData(I)V

    .line 1103
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method

.method public removeNetworkCachedDataIfNeeded(ILandroid/net/MacAddress;)V
    .registers 6

    .line 1113
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1114
    :try_start_3
    const-string v1, "removeNetworkCachedDataIfNeeded"

    .line 1115
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_10

    .line 1116
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 1117
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 1119
    :cond_10
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->removeNetworkCachedDataIfNeeded(ILandroid/net/MacAddress;)V

    .line 1120
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method

.method public removeQosPolicyForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 4

    .line 2336
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v0, :cond_b

    .line 2337
    const-string p1, "removeQosPolicyForScs"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    return-object p0

    .line 2340
    :cond_b
    invoke-interface {v0, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->removeQosPolicyForScs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public removeRxFilter(Ljava/lang/String;I)Z
    .registers 6

    .line 1676
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1677
    :try_start_3
    const-string v1, "removeRxFilter"

    .line 1678
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1679
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1681
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->removeRxFilter(Ljava/lang/String;I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1682
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public resendMscs(Ljava/lang/String;)V
    .registers 3

    .line 2410
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v0, :cond_a

    .line 2411
    const-string p1, "resendMscs"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    return-void

    .line 2414
    :cond_a
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->resendMscs(Ljava/lang/String;)V

    return-void
.end method

.method public roamToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 6

    .line 1081
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1082
    :try_start_3
    const-string v1, "roamToNetwork"

    .line 1083
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1084
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1086
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->roamToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1087
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public sendCurrentNetworkEapIdentityResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 1214
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1215
    :try_start_3
    const-string v1, "sendCurrentNetworkEapIdentityResponse"

    .line 1216
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1217
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1219
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->sendCurrentNetworkEapIdentityResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1221
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public sendCurrentNetworkEapSimGsmAuthFailure(Ljava/lang/String;)Z
    .registers 5

    .line 1249
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1250
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimGsmAuthFailure"

    .line 1251
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1252
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1254
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->sendCurrentNetworkEapSimGsmAuthFailure(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1255
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public sendCurrentNetworkEapSimGsmAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1233
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1234
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimGsmAuthResponse"

    .line 1235
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1236
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1238
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->sendCurrentNetworkEapSimGsmAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1239
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public sendCurrentNetworkEapSimUmtsAuthFailure(Ljava/lang/String;)Z
    .registers 5

    .line 1301
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1302
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimUmtsAuthFailure"

    .line 1303
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1304
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1306
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->sendCurrentNetworkEapSimUmtsAuthFailure(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1307
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public sendCurrentNetworkEapSimUmtsAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1267
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1268
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimUmtsAuthResponse"

    .line 1269
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1270
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1272
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->sendCurrentNetworkEapSimUmtsAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1273
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public sendCurrentNetworkEapSimUmtsAutsResponse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1285
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1286
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimUmtsAutsResponse"

    .line 1287
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1288
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1290
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->sendCurrentNetworkEapSimUmtsAutsResponse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1291
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public sendQosPolicyResponse(Ljava/lang/String;IZLjava/util/List;)Z
    .registers 6

    .line 2296
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v0, :cond_b

    .line 2297
    const-string p1, "sendQosPolicyResponse"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    return p0

    .line 2300
    :cond_b
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->sendQosPolicyResponse(Ljava/lang/String;IZLjava/util/List;)Z

    move-result p0

    return p0
.end method

.method public sendUsdMessage(Ljava/lang/String;IILandroid/net/MacAddress;[B)Z
    .registers 9

    .line 2600
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2601
    :try_start_3
    const-string v0, "sendMessage"

    move-object v2, p0

    .line 2602
    iget-object p0, v2, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez p0, :cond_13

    .line 2603
    invoke-direct {v2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 2604
    monitor-exit v1

    return p0

    :catchall_10
    move-exception v0

    move-object p0, v0

    goto :goto_19

    .line 2606
    :cond_13
    invoke-interface/range {p0 .. p5}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->sendUsdMessage(Ljava/lang/String;IILandroid/net/MacAddress;[B)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 2608
    :goto_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_10

    throw p0
.end method

.method public setBtCoexistenceMode(Ljava/lang/String;I)Z
    .registers 6

    .line 1695
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1696
    :try_start_3
    const-string v1, "setBtCoexistenceMode"

    .line 1697
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1698
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1700
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setBtCoexistenceMode(Ljava/lang/String;I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1701
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setBtCoexistenceScanModeEnabled(Ljava/lang/String;Z)Z
    .registers 6

    .line 1711
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1712
    :try_start_3
    const-string v1, "setBtCoexistenceScanModeEnabled"

    .line 1713
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1714
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1716
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setBtCoexistenceScanModeEnabled(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1717
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setConcurrencyPriority(Z)Z
    .registers 5

    .line 1933
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1934
    :try_start_3
    const-string v1, "setConcurrencyPriority"

    .line 1935
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1936
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1938
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setConcurrencyPriority(Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1939
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setCountryCode(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1745
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1746
    :try_start_3
    const-string v1, "setCountryCode"

    .line 1747
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1748
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1750
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setCountryCode(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1751
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setCurrentNetworkBssid(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1161
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1162
    :try_start_3
    const-string v1, "setCurrentNetworkBssid"

    .line 1163
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1164
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1166
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setCurrentNetworkBssid(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1167
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setEapAnonymousIdentity(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 5

    .line 2386
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v0, :cond_b

    .line 2387
    const-string p1, "setEapAnonymousIdentity"

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 2389
    :cond_b
    invoke-interface {v0, p1, p2, p3}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setEapAnonymousIdentity(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public setExternalSim(Ljava/lang/String;Z)Z
    .registers 6

    .line 1882
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1883
    :try_start_3
    const-string v1, "setExternalSim"

    .line 1884
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1885
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1887
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setExternalSim(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1888
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setLogLevel(Z)Z
    .registers 5

    .line 1916
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1917
    :try_start_3
    const-string v1, "setLogLevel"

    .line 1918
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1919
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1921
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setLogLevel(Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1922
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setMboCellularDataStatus(Ljava/lang/String;Z)Z
    .registers 6

    .line 2197
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2198
    :try_start_3
    const-string v1, "setMboCellularDataStatus"

    .line 2199
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2200
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2202
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setMboCellularDataStatus(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2203
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setNetworkCentricQosPolicyFeatureEnabled(Ljava/lang/String;Z)Z
    .registers 6

    .line 2215
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2216
    :try_start_3
    const-string v1, "setNetworkCentricQosPolicyFeatureEnabled"

    .line 2217
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2218
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2220
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setNetworkCentricQosPolicyFeatureEnabled(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2221
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setPowerSave(Ljava/lang/String;Z)Z
    .registers 6

    .line 1485
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1486
    :try_start_3
    const-string v1, "setPowerSave"

    .line 1487
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1488
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1490
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setPowerSave(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1491
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setSuspendModeEnabled(Ljava/lang/String;Z)Z
    .registers 6

    .line 1728
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1729
    :try_start_3
    const-string v1, "setSuspendModeEnabled"

    .line 1730
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1731
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1733
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setSuspendModeEnabled(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1734
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setupIface(Ljava/lang/String;)Z
    .registers 5

    .line 942
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 943
    :try_start_3
    const-string v1, "setupIface"

    .line 944
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 945
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 947
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->setupIface(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 948
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public startDaemon()Z
    .registers 4

    .line 1027
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1028
    :try_start_3
    const-string v1, "startDaemon"

    .line 1029
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1030
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1032
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->startDaemon()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1033
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public startDppConfiguratorInitiator(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[B)Z
    .registers 13

    .line 2094
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2095
    :try_start_3
    const-string v0, "startDppConfiguratorInitiator"

    move-object v2, p0

    .line 2096
    iget-object p0, v2, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez p0, :cond_13

    .line 2097
    invoke-direct {v2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v1

    return p0

    :catchall_10
    move-exception v0

    move-object p0, v0

    goto :goto_19

    .line 2099
    :cond_13
    invoke-interface/range {p0 .. p9}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->startDppConfiguratorInitiator(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[B)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 2101
    :goto_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_10

    throw p0
.end method

.method public startDppEnrolleeInitiator(Ljava/lang/String;II)Z
    .registers 7

    .line 2112
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2113
    :try_start_3
    const-string v1, "startDppEnrolleeInitiator"

    .line 2114
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2115
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2117
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->startDppEnrolleeInitiator(Ljava/lang/String;II)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2119
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public startDppEnrolleeResponder(Ljava/lang/String;I)Z
    .registers 6

    .line 2148
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2149
    :try_start_3
    const-string v1, "startDppEnrolleeResponder"

    .line 2150
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2151
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2153
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->startDppEnrolleeResponder(Ljava/lang/String;I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2154
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public startRxFilter(Ljava/lang/String;)Z
    .registers 5

    .line 1624
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1625
    :try_start_3
    const-string v1, "startRxFilter"

    .line 1626
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1627
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1629
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->startRxFilter(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1630
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public startUsdPublish(Ljava/lang/String;ILandroid/net/wifi/usd/PublishConfig;)Z
    .registers 7

    .line 2511
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2512
    :try_start_3
    const-string v1, "startUsdPublish"

    .line 2513
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2514
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 2515
    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2517
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->startUsdPublish(Ljava/lang/String;ILandroid/net/wifi/usd/PublishConfig;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2518
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public startUsdSubscribe(Ljava/lang/String;ILandroid/net/wifi/usd/SubscribeConfig;)Z
    .registers 7

    .line 2543
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2544
    :try_start_3
    const-string v1, "startUsdSubscribe"

    .line 2545
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2546
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 2547
    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2549
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->startUsdSubscribe(Ljava/lang/String;ILandroid/net/wifi/usd/SubscribeConfig;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2550
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public stopDppInitiator(Ljava/lang/String;)Z
    .registers 5

    .line 2076
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2077
    :try_start_3
    const-string v1, "stopDppInitiator"

    .line 2078
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2079
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2081
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->stopDppInitiator(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2082
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public stopDppResponder(Ljava/lang/String;I)Z
    .registers 6

    .line 2164
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2165
    :try_start_3
    const-string v1, "stopDppResponder"

    .line 2166
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2167
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2169
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->stopDppResponder(Ljava/lang/String;I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2170
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public stopRxFilter(Ljava/lang/String;)Z
    .registers 5

    .line 1640
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1641
    :try_start_3
    const-string v1, "stopRxFilter"

    .line 1642
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 1643
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1645
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->stopRxFilter(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1646
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public teardownIface(Ljava/lang/String;)Z
    .registers 5

    .line 958
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 959
    :try_start_3
    const-string v1, "teardownIface"

    .line 960
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 961
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 963
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->teardownIface(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 964
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public terminate()V
    .registers 4

    .line 1040
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1041
    :try_start_3
    const-string v1, "terminate"

    .line 1042
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_10

    .line 1043
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 1044
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 1046
    :cond_10
    invoke-interface {v2}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->terminate()V

    .line 1047
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method

.method public updateLinkedNetworks(Ljava/lang/String;ILjava/util/Map;)Z
    .registers 7

    .line 2258
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2259
    :try_start_3
    const-string v1, "updateLinkedNetworks"

    .line 2260
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_11

    .line 2261
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 2263
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->updateLinkedNetworks(Ljava/lang/String;ILjava/util/Map;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2264
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public updateUsdPublish(Ljava/lang/String;I[B)V
    .registers 7

    .line 2557
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2558
    :try_start_3
    const-string v1, "updateUsdPublish"

    .line 2559
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal;->mStaIfaceHal:Lcom/android/server/wifi/ISupplicantStaIfaceHal;

    if-nez v2, :cond_10

    .line 2560
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 2561
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 2563
    :cond_10
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/ISupplicantStaIfaceHal;->updateUsdPublish(Ljava/lang/String;I[B)V

    .line 2564
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method
