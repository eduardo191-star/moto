.class public Lcom/android/server/wifi/MultiInternetManager;
.super Ljava/lang/Object;
.source "MultiInternetManager.java"


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

.field private mConnectionStatusListener:Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;

.field private final mContext:Landroid/content/Context;

.field private final mEventHandler:Landroid/os/Handler;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mMultiInternetConnectionState:I

.field private mNetworkConnectionStates:Landroid/util/SparseArray;

.field private final mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

.field private mStaConcurrencyMultiInternetMode:I

.field private mVerboseLoggingEnabled:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MultiInternetManager;)Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectionStatusListener(Lcom/android/server/wifi/MultiInternetManager;)Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mConnectionStatusListener:Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/MultiInternetManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetRequestorWorkSource(Lcom/android/server/wifi/MultiInternetManager;I)Landroid/os/WorkSource;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MultiInternetManager;->getRequestorWorkSource(I)Landroid/os/WorkSource;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartConnectivityScan(Lcom/android/server/wifi/MultiInternetManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/MultiInternetManager;->startConnectivityScan()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/MultiInternetManager;->updateNetworkConnectionStates()V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/FrameworkFacade;Landroid/content/Context;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/WifiSettingsStore;Landroid/os/Handler;Lcom/android/server/wifi/Clock;)V
    .registers 10

    .line 318
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mStaConcurrencyMultiInternetMode:I

    .line 59
    iput v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mMultiInternetConnectionState:I

    .line 63
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    .line 64
    iput-boolean v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mVerboseLoggingEnabled:Z

    .line 319
    iput-object p1, p0, Lcom/android/server/wifi/MultiInternetManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 320
    iput-object p2, p0, Lcom/android/server/wifi/MultiInternetManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 321
    iput-object p3, p0, Lcom/android/server/wifi/MultiInternetManager;->mContext:Landroid/content/Context;

    .line 322
    iput-object p4, p0, Lcom/android/server/wifi/MultiInternetManager;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    .line 323
    iput-object p5, p0, Lcom/android/server/wifi/MultiInternetManager;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    .line 324
    iput-object p6, p0, Lcom/android/server/wifi/MultiInternetManager;->mEventHandler:Landroid/os/Handler;

    .line 325
    iput-object p7, p0, Lcom/android/server/wifi/MultiInternetManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 326
    new-instance p2, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;-><init>(Lcom/android/server/wifi/MultiInternetManager;Lcom/android/server/wifi/MultiInternetManager-IA;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->registerModeChangeCallback(Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;)V

    .line 327
    new-instance p1, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;

    invoke-direct {p1, p0, p3}, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;-><init>(Lcom/android/server/wifi/MultiInternetManager;Lcom/android/server/wifi/MultiInternetManager-IA;)V

    invoke-virtual {p4, p1}, Lcom/android/server/wifi/ClientModeImplMonitor;->registerListener(Lcom/android/server/wifi/ClientModeImplListener;)V

    .line 328
    invoke-virtual {p5}, Lcom/android/server/wifi/WifiSettingsStore;->getWifiMultiInternetMode()I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/MultiInternetManager;->mStaConcurrencyMultiInternetMode:I

    return-void
.end method

.method private disconnectSecondaryIfNeeded(ILjava/lang/String;)V
    .registers 7

    if-nez p2, :cond_3

    goto :goto_5c

    .line 596
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagersInRoles([Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 598
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result v2

    if-eqz v2, :cond_15

    .line 599
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v2

    .line 600
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v2

    invoke-static {v2}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result v2

    if-eq p1, v2, :cond_36

    goto :goto_15

    .line 603
    :cond_36
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getConnectingBssid()Ljava/lang/String;

    move-result-object v2

    .line 604
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getConnectedBssid()Ljava/lang/String;

    move-result-object v3

    if-eqz v2, :cond_46

    .line 605
    invoke-virtual {v2, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4e

    :cond_46
    if-eqz v3, :cond_15

    .line 606
    invoke-virtual {v3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15

    .line 607
    :cond_4e
    iget-boolean p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_59

    .line 608
    const-string p0, "WifiMultiInternet"

    const-string p1, "Disconnect secondary client mode manager due to specified BSSID in the same band"

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    :cond_59
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->disconnect()V

    :cond_5c
    :goto_5c
    return-void
.end method

.method private getRequestorWorkSource(I)Landroid/os/WorkSource;
    .registers 3

    .line 143
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 146
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->requestorWorkSource:Landroid/os/WorkSource;

    return-object p0
.end method

.method private getSecondaryConnectedNetworkBand()I
    .registers 4

    .line 620
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    .line 621
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object p0

    const/4 v0, -0x1

    if-nez p0, :cond_c

    return v0

    .line 625
    :cond_c
    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    if-eqz v1, :cond_28

    .line 627
    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result p0

    if-nez p0, :cond_1f

    goto :goto_28

    .line 630
    :cond_1f
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p0

    invoke-static {p0}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result p0

    return p0

    :cond_28
    :goto_28
    return v0
.end method

.method private handleConnectionStateChange(ILandroid/os/WorkSource;)V
    .registers 4

    .line 642
    iget v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mMultiInternetConnectionState:I

    if-ne v0, p1, :cond_5

    return-void

    .line 645
    :cond_5
    iput p1, p0, Lcom/android/server/wifi/MultiInternetManager;->mMultiInternetConnectionState:I

    .line 646
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mConnectionStatusListener:Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;->onStatusChange(ILandroid/os/WorkSource;)V

    return-void
.end method

.method private startConnectivityScan()V
    .registers 6

    .line 654
    invoke-virtual {p0}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_11

    .line 657
    :cond_7
    invoke-direct {p0}, Lcom/android/server/wifi/MultiInternetManager;->updateNetworkConnectionStates()V

    .line 659
    invoke-virtual {p0}, Lcom/android/server/wifi/MultiInternetManager;->findUnconnectedRequestBand()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_12

    :goto_11
    return-void

    .line 661
    :cond_12
    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    .line 662
    iget-boolean v2, p0, Lcom/android/server/wifi/MultiInternetManager;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_49

    .line 663
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Schedule connectivity scan for network request with band "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " start time "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v1, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->connectionStartTimeMillis:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " now "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 665
    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 663
    const-string v2, "WifiMultiInternet"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    :cond_49
    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetManager;->mConnectionStatusListener:Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/MultiInternetManager;->getRequestorWorkSource(I)Landroid/os/WorkSource;

    move-result-object p0

    invoke-interface {v1, p0}, Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;->onStartScan(Landroid/os/WorkSource;)V

    return-void
.end method

.method private updateNetworkConnectionStates()V
    .registers 8

    const/4 v0, 0x0

    move v1, v0

    .line 492
    :goto_2
    iget-object v2, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_18

    .line 493
    iget-object v2, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->setConnected(Z)Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 497
    :cond_18
    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v1}, Lcom/android/server/wifi/ActiveModeWarden;->getInternetConnectivityClientModeManagers()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_22
    :goto_22
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_bf

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/ClientModeManager;

    .line 499
    instance-of v4, v2, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-eqz v4, :cond_22

    .line 500
    invoke-interface {v2}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v4

    sget-object v5, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eq v4, v5, :cond_43

    .line 501
    invoke-interface {v2}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v4

    sget-object v5, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v4, v5, :cond_22

    .line 502
    :cond_43
    move-object v4, v2

    check-cast v4, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 504
    invoke-virtual {v4}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v5

    sget-object v6, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v5, v6, :cond_55

    .line 505
    invoke-virtual {v4}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result v4

    if-nez v4, :cond_55

    goto :goto_22

    .line 508
    :cond_55
    invoke-interface {v2}, Lcom/android/server/wifi/ClientMode;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v4

    if-eqz v4, :cond_22

    .line 510
    invoke-interface {v2}, Lcom/android/server/wifi/ClientMode;->isConnected()Z

    move-result v5

    if-eqz v5, :cond_22

    .line 511
    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->isRestricted()Z

    move-result v5

    if-eqz v5, :cond_68

    goto :goto_22

    .line 513
    :cond_68
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v5

    if-eqz v5, :cond_7b

    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->isOemPaid()Z

    move-result v5

    if-nez v5, :cond_22

    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->isOemPrivate()Z

    move-result v5

    if-eqz v5, :cond_7b

    goto :goto_22

    .line 514
    :cond_7b
    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v4

    invoke-static {v4}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result v4

    .line 515
    iget-object v5, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->contains(I)Z

    move-result v5

    if-eqz v5, :cond_96

    .line 517
    iget-object v5, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    invoke-virtual {v5, v3}, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->setConnected(Z)Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    .line 519
    :cond_96
    iget-boolean v3, p0, Lcom/android/server/wifi/MultiInternetManager;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_22

    .line 520
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "network band "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " role "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 521
    invoke-interface {v2}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 520
    const-string v3, "WifiMultiInternet"

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_22

    .line 526
    :cond_bf
    invoke-virtual {p0}, Lcom/android/server/wifi/MultiInternetManager;->hasPendingConnectionRequests()Z

    move-result v1

    if-nez v1, :cond_e3

    .line 527
    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-nez v1, :cond_d2

    const/4 v1, 0x0

    .line 528
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/MultiInternetManager;->handleConnectionStateChange(ILandroid/os/WorkSource;)V

    return-void

    .line 530
    :cond_d2
    invoke-direct {p0}, Lcom/android/server/wifi/MultiInternetManager;->getSecondaryConnectedNetworkBand()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_da

    return-void

    :cond_da
    const/4 v1, 0x2

    .line 533
    invoke-direct {p0, v0}, Lcom/android/server/wifi/MultiInternetManager;->getRequestorWorkSource(I)Landroid/os/WorkSource;

    move-result-object v0

    .line 532
    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/MultiInternetManager;->handleConnectionStateChange(ILandroid/os/WorkSource;)V

    return-void

    .line 536
    :cond_e3
    invoke-virtual {p0}, Lcom/android/server/wifi/MultiInternetManager;->findUnconnectedRequestBand()I

    move-result v0

    .line 538
    invoke-direct {p0, v0}, Lcom/android/server/wifi/MultiInternetManager;->getRequestorWorkSource(I)Landroid/os/WorkSource;

    move-result-object v0

    .line 537
    invoke-direct {p0, v3, v0}, Lcom/android/server/wifi/MultiInternetManager;->handleConnectionStateChange(ILandroid/os/WorkSource;)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 673
    const-string p1, "Dump of MultiInternetManager"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 674
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "WifiMultiInternet: mStaConcurrencyMultiInternetMode "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/MultiInternetManager;->mStaConcurrencyMultiInternetMode:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 676
    :goto_19
    iget-object p3, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {p3}, Landroid/util/SparseArray;->size()I

    move-result p3

    if-ge p1, p3, :cond_75

    .line 677
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "band "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " bssid "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    .line 678
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    iget-object v0, v0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->bssid:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " connected "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    .line 679
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    invoke-virtual {v0}, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->isConnected()Z

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " validated "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    .line 680
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    invoke-virtual {v0}, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->isValidated()Z

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 677
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_19

    :cond_75
    return-void
.end method

.method public findUnconnectedRequestBand()I
    .registers 4

    .line 461
    iget v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mStaConcurrencyMultiInternetMode:I

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    .line 464
    :goto_7
    iget-object v2, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_27

    .line 465
    iget-object v2, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    invoke-virtual {v2}, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->isConnected()Z

    move-result v2

    if-nez v2, :cond_24

    .line 466
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p0

    return p0

    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_27
    return v1
.end method

.method getNetworkConnectionState()Landroid/util/SparseArray;
    .registers 1

    .line 128
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    return-object p0
.end method

.method public getSpecifiedBssids()Ljava/util/Map;
    .registers 5

    .line 477
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    const/4 v1, 0x0

    .line 478
    :goto_6
    iget-object v2, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_2a

    .line 479
    iget-object v2, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 480
    iget-object v3, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    iget-object v3, v3, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->bssid:Ljava/lang/String;

    if-eqz v3, :cond_27

    .line 482
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2a
    return-object v0
.end method

.method public getStaConcurrencyForMultiInternetMode()I
    .registers 2

    .line 357
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMultiInternet()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 358
    iget p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mStaConcurrencyMultiInternetMode:I

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method public hasPendingConnectionRequests()Z
    .registers 2

    .line 453
    invoke-virtual {p0}, Lcom/android/server/wifi/MultiInternetManager;->findUnconnectedRequestBand()I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public isStaConcurrencyForMultiInternetEnabled()Z
    .registers 1

    .line 337
    iget p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mStaConcurrencyMultiInternetMode:I

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public isStaConcurrencyForMultiInternetMultiApAllowed()Z
    .registers 2

    .line 347
    iget p0, p0, Lcom/android/server/wifi/MultiInternetManager;->mStaConcurrencyMultiInternetMode:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public notifyBssidAssociatedEvent(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 4

    .line 422
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_67

    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 423
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMultiInternet()Z

    move-result v0

    if-eqz v0, :cond_67

    .line 424
    invoke-virtual {p0}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_67

    .line 429
    :cond_17
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p1

    .line 430
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    .line 431
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-nez v0, :cond_26

    goto :goto_67

    .line 435
    :cond_26
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_67

    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result v1

    if-nez v1, :cond_33

    goto :goto_67

    .line 436
    :cond_33
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 438
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p1

    invoke-static {p1}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result p1

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v1

    invoke-static {v1}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result v1

    if-ne p1, v1, :cond_67

    .line 440
    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->disconnect()V

    const/4 p1, 0x0

    move v0, p1

    .line 442
    :goto_4e
    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_64

    .line 443
    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->setConnected(Z)Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    add-int/lit8 v0, v0, 0x1

    goto :goto_4e

    .line 445
    :cond_64
    invoke-direct {p0}, Lcom/android/server/wifi/MultiInternetManager;->updateNetworkConnectionStates()V

    :cond_67
    :goto_67
    return-void
.end method

.method public setConnectionStatusListener(Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;)V
    .registers 2

    .line 414
    iput-object p1, p0, Lcom/android/server/wifi/MultiInternetManager;->mConnectionStatusListener:Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;

    return-void
.end method

.method public setMultiInternetConnectionWorksource(ILjava/lang/String;Landroid/os/WorkSource;)V
    .registers 7

    .line 552
    invoke-virtual {p0}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v0

    const-string v1, "WifiMultiInternet"

    if-nez v0, :cond_e

    .line 553
    const-string p0, "MultInternet is not enabled."

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 556
    :cond_e
    iget-boolean v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_33

    .line 557
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "setMultiInternetConnectionWorksource: band="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", bssid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", requestorWs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_33
    if-nez p3, :cond_6c

    .line 562
    invoke-direct {p0}, Lcom/android/server/wifi/MultiInternetManager;->getSecondaryConnectedNetworkBand()I

    move-result p2

    if-ne p1, p2, :cond_63

    .line 563
    iget-object p2, p0, Lcom/android/server/wifi/MultiInternetManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    const/4 p3, 0x1

    new-array p3, p3, [Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    const/4 v1, 0x0

    aput-object v0, p3, v1

    invoke-virtual {p2, p3}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagersInRoles([Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4d
    :goto_4d
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_63

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 565
    invoke-virtual {p3}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 566
    invoke-virtual {p3}, Lcom/android/server/wifi/ConcreteClientModeManager;->disconnect()V

    goto :goto_4d

    .line 570
    :cond_63
    iget-object p2, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 571
    invoke-direct {p0}, Lcom/android/server/wifi/MultiInternetManager;->updateNetworkConnectionStates()V

    return-void

    .line 574
    :cond_6c
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 575
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "band "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " already requested."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    iget-object v0, v0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->bssid:Ljava/lang/String;

    invoke-static {v0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9b

    return-void

    .line 580
    :cond_9b
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/MultiInternetManager;->disconnectSecondaryIfNeeded(ILjava/lang/String;)V

    .line 582
    :cond_9e
    new-instance v0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 583
    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-direct {v0, p0, p3, v1, v2}, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;-><init>(Lcom/android/server/wifi/MultiInternetManager;Landroid/os/WorkSource;J)V

    .line 584
    iput-object p2, v0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->bssid:Ljava/lang/String;

    .line 585
    iget-object p2, p0, Lcom/android/server/wifi/MultiInternetManager;->mNetworkConnectionStates:Landroid/util/SparseArray;

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 586
    invoke-direct {p0}, Lcom/android/server/wifi/MultiInternetManager;->startConnectivityScan()V

    return-void
.end method

.method public setStaConcurrencyForMultiInternetMode(I)Z
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_6

    move v2, v1

    goto :goto_7

    :cond_6
    move v2, v0

    .line 370
    :goto_7
    iget-object v3, p0, Lcom/android/server/wifi/MultiInternetManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v3}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMultiInternet()Z

    move-result v3

    if-nez v3, :cond_10

    return v0

    .line 374
    :cond_10
    iget v3, p0, Lcom/android/server/wifi/MultiInternetManager;->mStaConcurrencyMultiInternetMode:I

    if-ne p1, v3, :cond_15

    return v1

    .line 377
    :cond_15
    iput p1, p0, Lcom/android/server/wifi/MultiInternetManager;->mStaConcurrencyMultiInternetMode:I

    if-nez v2, :cond_44

    .line 381
    iget-object v2, p0, Lcom/android/server/wifi/MultiInternetManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    new-array v3, v1, [Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v4, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    aput-object v4, v3, v0

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagersInRoles([Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_29
    :goto_29
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 383
    invoke-virtual {v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result v4

    if-eqz v4, :cond_29

    .line 384
    invoke-virtual {v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->disconnect()V

    goto :goto_29

    :cond_3f
    const/4 v2, 0x0

    .line 387
    invoke-direct {p0, v0, v2}, Lcom/android/server/wifi/MultiInternetManager;->handleConnectionStateChange(ILandroid/os/WorkSource;)V

    goto :goto_55

    .line 389
    :cond_44
    invoke-direct {p0}, Lcom/android/server/wifi/MultiInternetManager;->updateNetworkConnectionStates()V

    .line 390
    invoke-virtual {p0}, Lcom/android/server/wifi/MultiInternetManager;->findUnconnectedRequestBand()I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_55

    .line 393
    invoke-direct {p0, v0}, Lcom/android/server/wifi/MultiInternetManager;->getRequestorWorkSource(I)Landroid/os/WorkSource;

    move-result-object v0

    .line 392
    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/MultiInternetManager;->handleConnectionStateChange(ILandroid/os/WorkSource;)V

    .line 397
    :cond_55
    :goto_55
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager;->mSettingsStore:Lcom/android/server/wifi/WifiSettingsStore;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiSettingsStore;->handleWifiMultiInternetMode(I)V

    .line 399
    invoke-virtual {p0}, Lcom/android/server/wifi/MultiInternetManager;->hasPendingConnectionRequests()Z

    move-result p1

    if-eqz p1, :cond_63

    .line 400
    invoke-direct {p0}, Lcom/android/server/wifi/MultiInternetManager;->startConnectivityScan()V

    :cond_63
    return v1
.end method

.method public setVerboseLoggingEnabled(Z)V
    .registers 2

    .line 406
    iput-boolean p1, p0, Lcom/android/server/wifi/MultiInternetManager;->mVerboseLoggingEnabled:Z

    return-void
.end method
