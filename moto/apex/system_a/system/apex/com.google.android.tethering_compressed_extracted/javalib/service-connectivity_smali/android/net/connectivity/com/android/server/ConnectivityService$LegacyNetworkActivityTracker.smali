.class public final Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LegacyNetworkActivityTracker"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;
    }
.end annotation


# instance fields
.field private final mActiveCellularNetworks:Ljava/util/Set;

.field private final mActiveIdleTimers:Landroid/util/SparseArray;

.field private final mActiveWifiNetworks:Ljava/util/Set;

.field private final mContext:Landroid/content/Context;

.field private final mDefaultCellularDataInactivityTimeout:I

.field private mDefaultNetwork:Landroid/net/Network;

.field private final mDefaultWifiDataInactivityTimeout:I

.field private final mHandler:Landroid/os/Handler;

.field private volatile mIsDefaultNetworkActive:Z

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;

.field private final mNetworkActivityListeners:Landroid/os/RemoteCallbackList;

.field private final mTrackMultiNetworkActivities:Z


# direct methods
.method static bridge synthetic -$$Nest$msetupDataActivityTracking(Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->setupDataActivityTracking(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/content/Context;Landroid/net/connectivity/android/net/INetd;Landroid/os/Handler;ZII)V
    .registers 8

    .line 14746
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14716
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mNetworkActivityListeners:Landroid/os/RemoteCallbackList;

    const/4 v0, 0x1

    .line 14722
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mIsDefaultNetworkActive:Z

    .line 14725
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveIdleTimers:Landroid/util/SparseArray;

    .line 14730
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveWifiNetworks:Ljava/util/Set;

    .line 14732
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveCellularNetworks:Ljava/util/Set;

    .line 14747
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mContext:Landroid/content/Context;

    .line 14748
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 14749
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mHandler:Landroid/os/Handler;

    .line 14750
    iput-boolean p4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mTrackMultiNetworkActivities:Z

    .line 14751
    iput p5, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mDefaultCellularDataInactivityTimeout:I

    .line 14752
    iput p6, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mDefaultWifiDataInactivityTimeout:I

    return-void
.end method

.method private ensureRunningOnConnectivityServiceThread()V
    .registers 1

    .line 14756
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mHandler:Landroid/os/Handler;

    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    return-void
.end method

.method public static getIdleTimerLabel(ZII)I
    .registers 3

    .line 0
    if-eqz p0, :cond_3

    return p1

    :cond_3
    return p2
.end method

.method private handleDefaultNetworkActivity(IZJ)V
    .registers 5

    .line 14795
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mIsDefaultNetworkActive:Z

    .line 14796
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->transportTypeToLegacyType(I)I

    move-result p1

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->sendDataActivityBroadcast(IZJ)V

    if-eqz p2, :cond_e

    .line 14799
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->reportNetworkActive()V

    :cond_e
    return-void
.end method

.method private handleReportNetworkActivityWithNetIdLabel(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;)V
    .registers 6

    .line 14805
    iget v0, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->label:I

    .line 14806
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveIdleTimers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;

    if-nez v1, :cond_d

    goto :goto_26

    .line 14816
    :cond_d
    iget v1, v1, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;->transportType:I

    .line 14817
    iget-boolean v2, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->isActive:Z

    iget v3, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->uid:I

    invoke-direct {p0, v0, v1, v2, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->maybeUpdateRadioPowerState(IIZI)V

    .line 14820
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mDefaultNetwork:Landroid/net/Network;

    if-eqz v2, :cond_26

    iget v2, v2, Landroid/net/Network;->netId:I

    if-eq v2, v0, :cond_1f

    goto :goto_26

    .line 14825
    :cond_1f
    iget-boolean v0, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->isActive:Z

    iget-wide v2, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->timestampNs:J

    invoke-direct {p0, v1, v0, v2, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->handleDefaultNetworkActivity(IZJ)V

    :cond_26
    :goto_26
    return-void
.end method

.method private handleReportNetworkActivityWithTransportTypeLabel(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;)V
    .registers 6

    .line 14831
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveIdleTimers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 14837
    :cond_9
    iget v0, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->label:I

    iget-boolean v1, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->isActive:Z

    iget-wide v2, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->timestampNs:J

    invoke-direct {p0, v0, v1, v2, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->handleDefaultNetworkActivity(IZJ)V

    return-void
.end method

.method private maybeCreateIdleTimer(Ljava/lang/String;III)Z
    .registers 8

    const/4 v0, 0x0

    if-lez p3, :cond_27

    if-nez p1, :cond_6

    goto :goto_27

    .line 14918
    :cond_6
    :try_start_6
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mTrackMultiNetworkActivities:Z

    invoke-static {v1, p2, p4}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->getIdleTimerLabel(ZII)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 14920
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {v2, p1, p3, v1}, Landroid/net/connectivity/android/net/INetd;->idletimerAddInterface(Ljava/lang/String;ILjava/lang/String;)V

    .line 14921
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveIdleTimers:Landroid/util/SparseArray;

    new-instance p1, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;

    invoke-direct {p1, p3, p4}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;-><init>(II)V

    invoke-virtual {p0, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1f} :catch_21

    const/4 p0, 0x1

    return p0

    :catch_21
    move-exception p0

    .line 14924
    const-string p1, "Exception in createIdleTimer"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smloge(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_27
    :goto_27
    return v0
.end method

.method private maybeUpdateRadioPowerState(IIZI)V
    .registers 7

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1b

    if-eqz p2, :cond_1b

    .line 14774
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Unexpected transportType in maybeUpdateRadioPowerState: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1b
    if-ne p2, v0, :cond_20

    .line 14779
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveWifiNetworks:Ljava/util/Set;

    goto :goto_22

    :cond_20
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveCellularNetworks:Ljava/util/Set;

    .line 14781
    :goto_22
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz p3, :cond_30

    .line 14783
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_37

    .line 14785
    :cond_30
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 14788
    :goto_37
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eq v1, p1, :cond_40

    .line 14789
    invoke-direct {p0, p3, p2, p4}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->updateRadioPowerState(ZII)V

    :cond_40
    return-void
.end method

.method private reportNetworkActive()V
    .registers 6

    .line 14854
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mNetworkActivityListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 14855
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetDDBG()Z

    move-result v1

    if-eqz v1, :cond_22

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "reportNetworkActive, notify "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " listeners"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    :cond_22
    const/4 v1, 0x0

    .line 14865
    :goto_23
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mNetworkActivityListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_51

    .line 14859
    :try_start_27
    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/android/net/INetworkActivityListener;

    invoke-interface {v2}, Landroid/net/connectivity/android/net/INetworkActivityListener;->onNetworkActive()V
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_30} :catch_33
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_30} :catch_33
    .catchall {:try_start_27 .. :try_end_30} :catchall_31

    goto :goto_48

    :catchall_31
    move-exception v0

    goto :goto_4b

    :catch_33
    move-exception v2

    .line 14861
    :try_start_34
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Fail to send network activity to listener "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smloge(Ljava/lang/String;)V
    :try_end_48
    .catchall {:try_start_34 .. :try_end_48} :catchall_31

    :goto_48
    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    .line 14865
    :goto_4b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mNetworkActivityListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 14866
    throw v0

    .line 14865
    :cond_51
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private setupDataActivityTracking(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z
    .registers 8

    .line 14938
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->ensureRunningOnConnectivityServiceThread()V

    .line 14939
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 14940
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network()Landroid/net/Network;

    move-result-object v1

    iget v1, v1, Landroid/net/Network;->netId:I

    .line 14945
    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/16 v3, 0xf

    invoke-virtual {v2, v3}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1b

    return v3

    .line 14948
    :cond_1b
    iget-object v2, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v2, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_33

    .line 14950
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v2, "data_activity_timeout_mobile"

    iget v5, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mDefaultCellularDataInactivityTimeout:I

    invoke-static {p1, v2, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    goto :goto_4a

    .line 14954
    :cond_33
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {p1, v4}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p1

    if-eqz p1, :cond_5b

    .line 14956
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v2, "data_activity_timeout_wifi"

    iget v3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mDefaultWifiDataInactivityTimeout:I

    invoke-static {p1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    move v3, v4

    .line 14964
    :goto_4a
    invoke-direct {p0, v0, v1, p1, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->maybeCreateIdleTimer(Ljava/lang/String;III)Z

    move-result p1

    if-nez p1, :cond_56

    .line 14965
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mTrackMultiNetworkActivities:Z

    if-nez v0, :cond_55

    goto :goto_56

    :cond_55
    return p1

    :cond_56
    :goto_56
    const/4 v0, -0x1

    .line 14969
    invoke-direct {p0, v1, v3, v4, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->maybeUpdateRadioPowerState(IIZI)V

    return p1

    :cond_5b
    return v3
.end method

.method private transportTypeToLegacyType(I)I
    .registers 3

    if-eqz p1, :cond_23

    const/4 p0, 0x1

    if-eq p1, p0, :cond_22

    const/4 p0, 0x2

    if-eq p1, p0, :cond_21

    const/4 p0, 0x3

    if-eq p1, p0, :cond_1e

    .line 14881
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected transport in transportTypeToLegacyType: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smloge(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0

    :cond_1e
    const/16 p0, 0x9

    return p0

    :cond_21
    const/4 p0, 0x7

    :cond_22
    return p0

    :cond_23
    const/4 p0, 0x0

    return p0
.end method

.method private updateDefaultNetworkActivity(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Z)V
    .registers 4

    const/4 v0, 0x1

    if-eqz p1, :cond_17

    .line 15018
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network()Landroid/net/Network;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mDefaultNetwork:Landroid/net/Network;

    .line 15019
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mIsDefaultNetworkActive:Z

    .line 15022
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mTrackMultiNetworkActivities:Z

    if-nez p1, :cond_13

    if-eqz p2, :cond_12

    goto :goto_13

    :cond_12
    return-void

    .line 15023
    :cond_13
    :goto_13
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->reportNetworkActive()V

    return-void

    :cond_17
    const/4 p1, 0x0

    .line 15026
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mDefaultNetwork:Landroid/net/Network;

    .line 15029
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mIsDefaultNetworkActive:Z

    return-void
.end method

.method private updateRadioPowerState(ZII)V
    .registers 5

    .line 15055
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mContext:Landroid/content/Context;

    const-class v0, Landroid/os/BatteryStatsManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/BatteryStatsManager;

    if-eqz p2, :cond_25

    const/4 v0, 0x1

    if-eq p2, v0, :cond_21

    .line 15064
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Untracked transport type:"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlogw(Ljava/lang/String;)V

    return-void

    .line 15061
    :cond_21
    invoke-virtual {p0, p1, p3}, Landroid/os/BatteryStatsManager;->reportWifiRadioPowerState(ZI)V

    return-void

    .line 15058
    :cond_25
    invoke-virtual {p0, p1, p3}, Landroid/os/BatteryStatsManager;->reportMobileRadioPowerState(ZI)V

    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 5

    .line 15081
    const-string v0, "mTrackMultiNetworkActivities="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mTrackMultiNetworkActivities:Z

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 15083
    const-string v0, "mDefaultCellularDataInactivityTimeout="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 15084
    iget v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mDefaultCellularDataInactivityTimeout:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 15085
    const-string v0, "mDefaultWifiDataInactivityTimeout="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 15086
    iget v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mDefaultWifiDataInactivityTimeout:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 15088
    const-string v0, "mIsDefaultNetworkActive="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mIsDefaultNetworkActive:Z

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 15089
    const-string v0, "mDefaultNetwork="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mDefaultNetwork:Landroid/net/Network;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 15090
    const-string v0, "Idle timers:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 15092
    :goto_38
    :try_start_38
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveIdleTimers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_74

    .line 15093
    const-string v1, "  "

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveIdleTimers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(I)V

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 15094
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveIdleTimers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;

    .line 15095
    const-string v2, "    timeout="

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v2, v1, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;->timeout:I

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(I)V

    .line 15096
    const-string v2, " type="

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v1, v1, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;->transportType:I

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_38

    :catch_72
    move-exception p0

    goto :goto_a1

    .line 15098
    :cond_74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WiFi active networks: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveWifiNetworks:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 15099
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cellular active networks: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveCellularNetworks:Ljava/util/Set;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_a0} :catch_72

    return-void

    .line 15106
    :goto_a1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to dump NetworkActivityTracker: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public handleReportNetworkActivity(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;)V
    .registers 3

    .line 14845
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->ensureRunningOnConnectivityServiceThread()V

    .line 14846
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mTrackMultiNetworkActivities:Z

    if-eqz v0, :cond_b

    .line 14847
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->handleReportNetworkActivityWithNetIdLabel(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;)V

    return-void

    .line 14849
    :cond_b
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->handleReportNetworkActivityWithTransportTypeLabel(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;)V

    return-void
.end method

.method public isDefaultNetworkActive()Z
    .registers 1

    .line 15069
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mIsDefaultNetworkActive:Z

    return p0
.end method

.method public registerNetworkActivityListener(Landroid/net/connectivity/android/net/INetworkActivityListener;)V
    .registers 2

    .line 15073
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mNetworkActivityListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    return-void
.end method

.method public removeDataActivityTracking(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 6

    .line 14978
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->ensureRunningOnConnectivityServiceThread()V

    .line 14979
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->linkProperties:Landroid/net/LinkProperties;

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 14980
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network()Landroid/net/Network;

    move-result-object v1

    iget v1, v1, Landroid/net/Network;->netId:I

    .line 14981
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    if-nez v0, :cond_14

    goto :goto_67

    :cond_14
    const/16 v2, 0xf

    .line 14986
    invoke-virtual {p1, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-nez v2, :cond_1d

    goto :goto_67

    :cond_1d
    const/4 v2, 0x0

    .line 14989
    invoke-virtual {p1, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v3

    if-eqz v3, :cond_26

    move v3, v2

    goto :goto_2d

    :cond_26
    const/4 v3, 0x1

    .line 14991
    invoke-virtual {p1, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p1

    if-eqz p1, :cond_67

    :goto_2d
    const/4 p1, -0x1

    .line 14998
    :try_start_2e
    invoke-direct {p0, v1, v3, v2, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->maybeUpdateRadioPowerState(IIZI)V

    .line 14999
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveIdleTimers:Landroid/util/SparseArray;

    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;

    if-nez p1, :cond_3c

    goto :goto_67

    .line 15004
    :cond_3c
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mActiveIdleTimers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 15005
    iget-boolean v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mTrackMultiNetworkActivities:Z

    iget v3, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;->transportType:I

    invoke-static {v2, v1, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->getIdleTimerLabel(ZII)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 15008
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mNetd:Landroid/net/connectivity/android/net/INetd;

    iget p1, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;->timeout:I

    invoke-interface {p0, v0, p1, v1}, Landroid/net/connectivity/android/net/INetd;->idletimerRemoveInterface(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_54} :catch_55

    return-void

    :catch_55
    move-exception p0

    .line 15011
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Exception in removeDataActivityTracking "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smloge(Ljava/lang/String;)V

    :cond_67
    :goto_67
    return-void
.end method

.method public sendDataActivityBroadcast(IZJ)V
    .registers 14

    .line 14887
    new-instance v1, Landroid/content/Intent;

    const-string v0, "android.net.conn.DATA_ACTIVITY_CHANGE"

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 14888
    const-string v0, "deviceType"

    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 14889
    const-string p1, "isActive"

    invoke-virtual {v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 14890
    const-string p1, "tsNanos"

    invoke-virtual {v1, p1, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 14891
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p1

    .line 14893
    :try_start_1a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const-string v3, "android.permission.RECEIVE_DATA_ACTIVITY_CHANGE"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v8}, Landroid/content/Context;->sendOrderedBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V
    :try_end_28
    .catchall {:try_start_1a .. :try_end_28} :catchall_2c

    .line 14901
    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_2c
    move-exception v0

    move-object p0, v0

    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 14902
    throw p0
.end method

.method public unregisterNetworkActivityListener(Landroid/net/connectivity/android/net/INetworkActivityListener;)V
    .registers 2

    .line 15077
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mNetworkActivityListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method

.method public updateDefaultNetwork(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 4

    .line 15038
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->ensureRunningOnConnectivityServiceThread()V

    .line 15045
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mTrackMultiNetworkActivities:Z

    if-nez v0, :cond_e

    if-eqz p1, :cond_e

    .line 15046
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->setupDataActivityTracking(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v0

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 15048
    :goto_f
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->updateDefaultNetworkActivity(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Z)V

    .line 15049
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->mTrackMultiNetworkActivities:Z

    if-nez p1, :cond_1b

    if-eqz p2, :cond_1b

    .line 15050
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;->removeDataActivityTracking(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    :cond_1b
    return-void
.end method
