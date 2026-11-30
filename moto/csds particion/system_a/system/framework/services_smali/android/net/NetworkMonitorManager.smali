.class public Landroid/net/NetworkMonitorManager;
.super Ljava/lang/Object;
.source "NetworkMonitorManager.java"


# annotations
.annotation build Landroid/annotation/Hide;
.end annotation


# instance fields
.field private final mNetworkMonitor:Landroid/net/INetworkMonitor;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mTag:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/net/INetworkMonitor;)V
    .registers 3
    .param p1, "networkMonitorManager"    # Landroid/net/INetworkMonitor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 51
    const-class v0, Landroid/net/NetworkMonitorManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Landroid/net/NetworkMonitorManager;-><init>(Landroid/net/INetworkMonitor;Ljava/lang/String;)V

    .line 52
    return-void
.end method

.method public constructor <init>(Landroid/net/INetworkMonitor;Ljava/lang/String;)V
    .registers 3
    .param p1, "networkMonitorManager"    # Landroid/net/INetworkMonitor;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "tag"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    .line 47
    iput-object p2, p0, Landroid/net/NetworkMonitorManager;->mTag:Ljava/lang/String;

    .line 48
    return-void
.end method

.method private log(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/lang/Throwable;

    .line 55
    iget-object v0, p0, Landroid/net/NetworkMonitorManager;->mTag:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 56
    return-void
.end method


# virtual methods
.method public forceReevaluation(I)Z
    .registers 6
    .param p1, "uid"    # I

    .line 113
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 115
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2, p1}, Landroid/net/INetworkMonitor;->forceReevaluation(I)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 116
    nop

    .line 121
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 116
    const/4 v2, 0x1

    return v2

    .line 121
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 117
    :catch_11
    move-exception v2

    nop

    .line 118
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in forceReevaluation"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 119
    nop

    .line 121
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 119
    const/4 v3, 0x0

    return v3

    .line 121
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 122
    throw v2
.end method

.method public launchCaptivePortalApp()Z
    .registers 5

    .line 74
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 76
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2}, Landroid/net/INetworkMonitor;->launchCaptivePortalApp()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 77
    nop

    .line 82
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 77
    const/4 v2, 0x1

    return v2

    .line 82
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 78
    :catch_11
    move-exception v2

    nop

    .line 79
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in launchCaptivePortalApp"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 80
    nop

    .line 82
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 80
    const/4 v3, 0x0

    return v3

    .line 82
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 83
    throw v2
.end method

.method public notifyCaptivePortalAppFinished(I)Z
    .registers 6
    .param p1, "response"    # I

    .line 87
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 89
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2, p1}, Landroid/net/INetworkMonitor;->notifyCaptivePortalAppFinished(I)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 90
    nop

    .line 95
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 90
    const/4 v2, 0x1

    return v2

    .line 95
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 91
    :catch_11
    move-exception v2

    nop

    .line 92
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in notifyCaptivePortalAppFinished"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 93
    nop

    .line 95
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 93
    const/4 v3, 0x0

    return v3

    .line 95
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 96
    throw v2
.end method

.method public notifyDnsResponse(I)Z
    .registers 6
    .param p1, "returnCode"    # I

    .line 139
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 141
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2, p1}, Landroid/net/INetworkMonitor;->notifyDnsResponse(I)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 142
    nop

    .line 147
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 142
    const/4 v2, 0x1

    return v2

    .line 147
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 143
    :catch_11
    move-exception v2

    nop

    .line 144
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in notifyDnsResponse"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 145
    nop

    .line 147
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 145
    const/4 v3, 0x0

    return v3

    .line 147
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 148
    throw v2
.end method

.method public notifyLinkPropertiesChanged(Landroid/net/LinkProperties;)Z
    .registers 6
    .param p1, "lp"    # Landroid/net/LinkProperties;

    .line 193
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 195
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2, p1}, Landroid/net/INetworkMonitor;->notifyLinkPropertiesChanged(Landroid/net/LinkProperties;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 196
    nop

    .line 201
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 196
    const/4 v2, 0x1

    return v2

    .line 201
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 197
    :catch_11
    move-exception v2

    nop

    .line 198
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in notifyLinkPropertiesChanged"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 199
    nop

    .line 201
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 199
    const/4 v3, 0x0

    return v3

    .line 201
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 202
    throw v2
.end method

.method public notifyNetworkCapabilitiesChanged(Landroid/net/NetworkCapabilities;)Z
    .registers 6
    .param p1, "nc"    # Landroid/net/NetworkCapabilities;

    .line 206
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 208
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2, p1}, Landroid/net/INetworkMonitor;->notifyNetworkCapabilitiesChanged(Landroid/net/NetworkCapabilities;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 209
    nop

    .line 214
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 209
    const/4 v2, 0x1

    return v2

    .line 214
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 210
    :catch_11
    move-exception v2

    nop

    .line 211
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in notifyNetworkCapabilitiesChanged"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 212
    nop

    .line 214
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 212
    const/4 v3, 0x0

    return v3

    .line 214
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 215
    throw v2
.end method

.method public notifyNetworkConnected(Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;)Z
    .registers 7
    .param p1, "lp"    # Landroid/net/LinkProperties;
    .param p2, "nc"    # Landroid/net/NetworkCapabilities;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 154
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 156
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2, p1, p2}, Landroid/net/INetworkMonitor;->notifyNetworkConnected(Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 157
    nop

    .line 162
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 157
    const/4 v2, 0x1

    return v2

    .line 162
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 158
    :catch_11
    move-exception v2

    nop

    .line 159
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in notifyNetworkConnected"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 160
    nop

    .line 162
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 160
    const/4 v3, 0x0

    return v3

    .line 162
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 163
    throw v2
.end method

.method public notifyNetworkConnected(Landroid/net/networkstack/aidl/NetworkMonitorParameters;)Z
    .registers 6
    .param p1, "params"    # Landroid/net/networkstack/aidl/NetworkMonitorParameters;

    .line 167
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 169
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2, p1}, Landroid/net/INetworkMonitor;->notifyNetworkConnectedParcel(Landroid/net/networkstack/aidl/NetworkMonitorParameters;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 170
    nop

    .line 175
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 170
    const/4 v2, 0x1

    return v2

    .line 175
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 171
    :catch_11
    move-exception v2

    nop

    .line 172
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in notifyNetworkConnected"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 173
    nop

    .line 175
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 173
    const/4 v3, 0x0

    return v3

    .line 175
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 176
    throw v2
.end method

.method public notifyNetworkDisconnected()Z
    .registers 5

    .line 180
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 182
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2}, Landroid/net/INetworkMonitor;->notifyNetworkDisconnected()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 183
    nop

    .line 188
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 183
    const/4 v2, 0x1

    return v2

    .line 188
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 184
    :catch_11
    move-exception v2

    nop

    .line 185
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in notifyNetworkDisconnected"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 186
    nop

    .line 188
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 186
    const/4 v3, 0x0

    return v3

    .line 188
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 189
    throw v2
.end method

.method public notifyPrivateDnsChanged(Landroid/net/PrivateDnsConfigParcel;)Z
    .registers 6
    .param p1, "config"    # Landroid/net/PrivateDnsConfigParcel;

    .line 126
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 128
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2, p1}, Landroid/net/INetworkMonitor;->notifyPrivateDnsChanged(Landroid/net/PrivateDnsConfigParcel;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 129
    nop

    .line 134
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 129
    const/4 v2, 0x1

    return v2

    .line 134
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 130
    :catch_11
    move-exception v2

    nop

    .line 131
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in notifyPrivateDnsChanged"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 132
    nop

    .line 134
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 132
    const/4 v3, 0x0

    return v3

    .line 134
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 135
    throw v2
.end method

.method public setAcceptPartialConnectivity()Z
    .registers 5

    .line 100
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 102
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2}, Landroid/net/INetworkMonitor;->setAcceptPartialConnectivity()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 103
    nop

    .line 108
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 103
    const/4 v2, 0x1

    return v2

    .line 108
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 104
    :catch_11
    move-exception v2

    nop

    .line 105
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in setAcceptPartialConnectivity"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 106
    nop

    .line 108
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 106
    const/4 v3, 0x0

    return v3

    .line 108
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 109
    throw v2
.end method

.method public start()Z
    .registers 5

    .line 61
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 63
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/NetworkMonitorManager;->mNetworkMonitor:Landroid/net/INetworkMonitor;

    invoke-interface {v2}, Landroid/net/INetworkMonitor;->start()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 64
    nop

    .line 69
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 64
    const/4 v2, 0x1

    return v2

    .line 69
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 65
    :catch_11
    move-exception v2

    nop

    .line 66
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error in start"

    invoke-direct {p0, v3, v2}, Landroid/net/NetworkMonitorManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 67
    nop

    .line 69
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 67
    const/4 v3, 0x0

    return v3

    .line 69
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 70
    throw v2
.end method
