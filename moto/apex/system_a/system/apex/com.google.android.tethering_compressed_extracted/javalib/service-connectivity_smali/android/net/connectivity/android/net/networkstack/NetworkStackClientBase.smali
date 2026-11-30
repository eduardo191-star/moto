.class public abstract Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;
.super Ljava/lang/Object;
.source "NetworkStackClientBase.java"


# instance fields
.field private mConnector:Landroid/net/connectivity/android/net/INetworkStackConnector;

.field private final mPendingNetStackRequests:Ljava/util/ArrayList;


# direct methods
.method public static synthetic $r8$lambda$dyF8dwDVyvquKLxenqfxnZPsI8c(Landroid/net/Network;Ljava/lang/String;Landroid/net/connectivity/android/net/INetworkMonitorCallbacks;Landroid/net/connectivity/android/net/INetworkStackConnector;)V
    .registers 4

    .line 88
    :try_start_0
    invoke-interface {p3, p0, p1, p2}, Landroid/net/connectivity/android/net/INetworkStackConnector;->makeNetworkMonitor(Landroid/net/Network;Ljava/lang/String;Landroid/net/connectivity/android/net/INetworkMonitorCallbacks;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 90
    const-string p1, "Could not create NetworkMonitor"

    invoke-static {p1, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e_x7nnsNdZO087TS4TsCwr1RbgQ(Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;Landroid/net/connectivity/android/net/INetworkStackConnector;)V
    .registers 3

    .line 72
    :try_start_0
    invoke-interface {p2, p0, p1}, Landroid/net/connectivity/android/net/INetworkStackConnector;->makeIpClient(Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 74
    const-string p1, "Could not create IpClient"

    invoke-static {p1, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nHdL14KW2KZCRZNEaBGKldH9RUg(Landroid/net/connectivity/android/net/IIpMemoryStoreCallbacks;Landroid/net/connectivity/android/net/INetworkStackConnector;)V
    .registers 2

    .line 103
    :try_start_0
    invoke-interface {p1, p0}, Landroid/net/connectivity/android/net/INetworkStackConnector;->fetchIpMemoryStore(Landroid/net/connectivity/android/net/IIpMemoryStoreCallbacks;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 105
    const-string p1, "Could not fetch IpMemoryStore"

    invoke-static {p1, p0}, Lcom/android/server/thread/TunInterfaceController$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->mPendingNetStackRequests:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public fetchIpMemoryStore(Landroid/net/connectivity/android/net/IIpMemoryStoreCallbacks;)V
    .registers 3

    .line 101
    new-instance v0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/android/net/IIpMemoryStoreCallbacks;)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->requestConnector(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public makeIpClient(Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;)V
    .registers 4

    .line 70
    new-instance v0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1, p2}, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->requestConnector(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public makeNetworkMonitor(Landroid/net/Network;Ljava/lang/String;Landroid/net/connectivity/android/net/INetworkMonitorCallbacks;)V
    .registers 5

    .line 86
    new-instance v0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p2, p3}, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda1;-><init>(Landroid/net/Network;Ljava/lang/String;Landroid/net/connectivity/android/net/INetworkMonitorCallbacks;)V

    invoke-virtual {p0, v0}, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->requestConnector(Ljava/util/function/Consumer;)V

    return-void
.end method

.method protected onNetworkStackConnected(Landroid/net/connectivity/android/net/INetworkStackConnector;)V
    .registers 6

    .line 134
    :goto_0
    iget-object v0, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->mPendingNetStackRequests:Ljava/util/ArrayList;

    monitor-enter v0

    .line 135
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->mPendingNetStackRequests:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 136
    iget-object v2, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->mPendingNetStackRequests:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 137
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_38

    .line 139
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_15
    if-ge v2, v0, :cond_23

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ljava/util/function/Consumer;

    .line 140
    invoke-interface {v3, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_15

    .line 143
    :cond_23
    iget-object v1, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->mPendingNetStackRequests:Ljava/util/ArrayList;

    monitor-enter v1

    .line 144
    :try_start_26
    iget-object v0, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->mPendingNetStackRequests:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_34

    .line 146
    iput-object p1, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->mConnector:Landroid/net/connectivity/android/net/INetworkStackConnector;

    .line 147
    monitor-exit v1

    return-void

    :catchall_32
    move-exception p0

    goto :goto_36

    .line 149
    :cond_34
    monitor-exit v1

    goto :goto_0

    :goto_36
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_26 .. :try_end_37} :catchall_32

    throw p0

    :catchall_38
    move-exception p0

    .line 137
    :try_start_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_38

    throw p0
.end method

.method protected requestConnector(Ljava/util/function/Consumer;)V
    .registers 4

    .line 112
    iget-object v0, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->mPendingNetStackRequests:Ljava/util/ArrayList;

    monitor-enter v0

    .line 113
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->mConnector:Landroid/net/connectivity/android/net/INetworkStackConnector;

    if-nez v1, :cond_10

    .line 115
    iget-object p0, p0, Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;->mPendingNetStackRequests:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 118
    :cond_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_e

    .line 120
    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 118
    :goto_15
    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_e

    throw p0
.end method
