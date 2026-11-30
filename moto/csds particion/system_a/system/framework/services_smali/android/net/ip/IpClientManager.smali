.class public Landroid/net/ip/IpClientManager;
.super Ljava/lang/Object;
.source "IpClientManager.java"


# annotations
.annotation build Landroid/annotation/Hide;
.end annotation


# instance fields
.field private final mIpClient:Landroid/net/ip/IIpClient;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mTag:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/net/ip/IIpClient;)V
    .registers 3
    .param p1, "ipClient"    # Landroid/net/ip/IIpClient;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 56
    const-class v0, Landroid/net/ip/IpClientManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Landroid/net/ip/IpClientManager;-><init>(Landroid/net/ip/IIpClient;Ljava/lang/String;)V

    .line 57
    return-void
.end method

.method public constructor <init>(Landroid/net/ip/IIpClient;Ljava/lang/String;)V
    .registers 3
    .param p1, "ipClient"    # Landroid/net/ip/IIpClient;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "tag"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    .line 52
    iput-object p2, p0, Landroid/net/ip/IpClientManager;->mTag:Ljava/lang/String;

    .line 53
    return-void
.end method

.method private log(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/lang/Throwable;

    .line 60
    iget-object v0, p0, Landroid/net/ip/IpClientManager;->mTag:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 61
    return-void
.end method


# virtual methods
.method public addKeepalivePacketFilter(ILandroid/net/NattKeepalivePacketData;)Z
    .registers 7
    .param p1, "slot"    # I
    .param p2, "pkt"    # Landroid/net/NattKeepalivePacketData;

    .line 249
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 251
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    .line 252
    invoke-static {p2}, Landroid/net/util/KeepalivePacketDataUtil;->toStableParcelable(Landroid/net/NattKeepalivePacketData;)Landroid/net/NattKeepalivePacketDataParcelable;

    move-result-object v3

    .line 251
    invoke-interface {v2, p1, v3}, Landroid/net/ip/IIpClient;->addNattKeepalivePacketFilter(ILandroid/net/NattKeepalivePacketDataParcelable;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_d} :catch_15
    .catchall {:try_start_4 .. :try_end_d} :catchall_13

    .line 253
    nop

    .line 258
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 253
    const/4 v2, 0x1

    return v2

    .line 258
    :catchall_13
    move-exception v2

    goto :goto_22

    .line 254
    :catch_15
    move-exception v2

    nop

    .line 255
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_17
    const-string v3, "Error adding NAT-T Keepalive Packet Filter "

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1c
    .catchall {:try_start_17 .. :try_end_1c} :catchall_13

    .line 256
    nop

    .line 258
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 256
    const/4 v3, 0x0

    return v3

    .line 258
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_22
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 259
    throw v2
.end method

.method public addKeepalivePacketFilter(ILandroid/net/TcpKeepalivePacketData;)Z
    .registers 4
    .param p1, "slot"    # I
    .param p2, "pkt"    # Landroid/net/TcpKeepalivePacketData;

    .line 222
    invoke-static {p2}, Landroid/net/util/KeepalivePacketDataUtil;->toStableParcelable(Landroid/net/TcpKeepalivePacketData;)Landroid/net/TcpKeepalivePacketDataParcelable;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/net/ip/IpClientManager;->addKeepalivePacketFilter(ILandroid/net/TcpKeepalivePacketDataParcelable;)Z

    move-result v0

    return v0
.end method

.method public addKeepalivePacketFilter(ILandroid/net/TcpKeepalivePacketDataParcelable;)Z
    .registers 7
    .param p1, "slot"    # I
    .param p2, "pkt"    # Landroid/net/TcpKeepalivePacketDataParcelable;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 233
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 235
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2, p1, p2}, Landroid/net/ip/IIpClient;->addKeepalivePacketFilter(ILandroid/net/TcpKeepalivePacketDataParcelable;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 236
    nop

    .line 241
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 236
    const/4 v2, 0x1

    return v2

    .line 241
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 237
    :catch_11
    move-exception v2

    nop

    .line 238
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error adding Keepalive Packet Filter "

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 239
    nop

    .line 241
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 239
    const/4 v3, 0x0

    return v3

    .line 241
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 242
    throw v2
.end method

.method public completedPreDhcpAction()Z
    .registers 5

    .line 69
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 71
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2}, Landroid/net/ip/IIpClient;->completedPreDhcpAction()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 72
    nop

    .line 77
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 72
    const/4 v2, 0x1

    return v2

    .line 77
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 73
    :catch_11
    move-exception v2

    nop

    .line 74
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error completing PreDhcpAction"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 75
    nop

    .line 77
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 75
    const/4 v3, 0x0

    return v3

    .line 77
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 78
    throw v2
.end method

.method public confirmConfiguration()Z
    .registers 5

    .line 85
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 87
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2}, Landroid/net/ip/IIpClient;->confirmConfiguration()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 88
    nop

    .line 93
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 88
    const/4 v2, 0x1

    return v2

    .line 93
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 89
    :catch_11
    move-exception v2

    nop

    .line 90
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error confirming IpClient configuration"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 91
    nop

    .line 93
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 91
    const/4 v3, 0x0

    return v3

    .line 93
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 94
    throw v2
.end method

.method public notifyPreconnectionComplete(Z)Z
    .registers 6
    .param p1, "success"    # Z

    .line 300
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 302
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2, p1}, Landroid/net/ip/IIpClient;->notifyPreconnectionComplete(Z)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 303
    nop

    .line 308
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 303
    const/4 v2, 0x1

    return v2

    .line 308
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 304
    :catch_11
    move-exception v2

    nop

    .line 305
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error notifying IpClient Preconnection completed"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 306
    nop

    .line 308
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 306
    const/4 v3, 0x0

    return v3

    .line 308
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 309
    throw v2
.end method

.method public readPacketFilterComplete([B)Z
    .registers 6
    .param p1, "data"    # [B

    .line 101
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 103
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2, p1}, Landroid/net/ip/IIpClient;->readPacketFilterComplete([B)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 104
    nop

    .line 109
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 104
    const/4 v2, 0x1

    return v2

    .line 109
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 105
    :catch_11
    move-exception v2

    nop

    .line 106
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error notifying IpClient of packet filter read"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 107
    nop

    .line 109
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 107
    const/4 v3, 0x0

    return v3

    .line 109
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 110
    throw v2
.end method

.method public removeKeepalivePacketFilter(I)Z
    .registers 6
    .param p1, "slot"    # I

    .line 266
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 268
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2, p1}, Landroid/net/ip/IIpClient;->removeKeepalivePacketFilter(I)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 269
    nop

    .line 274
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 269
    const/4 v2, 0x1

    return v2

    .line 274
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 270
    :catch_11
    move-exception v2

    nop

    .line 271
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error removing Keepalive Packet Filter "

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 272
    nop

    .line 274
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 272
    const/4 v3, 0x0

    return v3

    .line 274
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 275
    throw v2
.end method

.method public setHttpProxy(Landroid/net/ProxyInfo;)Z
    .registers 6
    .param p1, "proxyInfo"    # Landroid/net/ProxyInfo;

    .line 189
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 191
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2, p1}, Landroid/net/ip/IIpClient;->setHttpProxy(Landroid/net/ProxyInfo;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 192
    nop

    .line 197
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 192
    const/4 v2, 0x1

    return v2

    .line 197
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 193
    :catch_11
    move-exception v2

    nop

    .line 194
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error setting IpClient proxy"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 195
    nop

    .line 197
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 195
    const/4 v3, 0x0

    return v3

    .line 197
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 198
    throw v2
.end method

.method public setL2KeyAndGroupHint(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7
    .param p1, "l2Key"    # Ljava/lang/String;
    .param p2, "groupHint"    # Ljava/lang/String;

    .line 282
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 284
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2, p1, p2}, Landroid/net/ip/IIpClient;->setL2KeyAndGroupHint(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 285
    nop

    .line 290
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 285
    const/4 v2, 0x1

    return v2

    .line 290
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 286
    :catch_11
    move-exception v2

    nop

    .line 287
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Failed setL2KeyAndGroupHint"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 288
    nop

    .line 290
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 288
    const/4 v3, 0x0

    return v3

    .line 290
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 291
    throw v2
.end method

.method public setMulticastFilter(Z)Z
    .registers 6
    .param p1, "enabled"    # Z

    .line 206
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 208
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2, p1}, Landroid/net/ip/IIpClient;->setMulticastFilter(Z)V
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
    const-string v3, "Error setting multicast filter"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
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

.method public setTcpBufferSizes(Ljava/lang/String;)Z
    .registers 6
    .param p1, "tcpBufferSizes"    # Ljava/lang/String;

    .line 170
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 172
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2, p1}, Landroid/net/ip/IIpClient;->setTcpBufferSizes(Ljava/lang/String;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 173
    nop

    .line 178
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 173
    const/4 v2, 0x1

    return v2

    .line 178
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 174
    :catch_11
    move-exception v2

    nop

    .line 175
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error setting IpClient TCP buffer sizes"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 176
    nop

    .line 178
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 176
    const/4 v3, 0x0

    return v3

    .line 178
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 179
    throw v2
.end method

.method public shutdown()Z
    .registers 5

    .line 117
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 119
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2}, Landroid/net/ip/IIpClient;->shutdown()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 120
    nop

    .line 125
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 120
    const/4 v2, 0x1

    return v2

    .line 125
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 121
    :catch_11
    move-exception v2

    nop

    .line 122
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error shutting down IpClient"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 123
    nop

    .line 125
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 123
    const/4 v3, 0x0

    return v3

    .line 125
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 126
    throw v2
.end method

.method public startProvisioning(Landroid/net/shared/ProvisioningConfiguration;)Z
    .registers 6
    .param p1, "prov"    # Landroid/net/shared/ProvisioningConfiguration;

    .line 133
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 135
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-virtual {p1}, Landroid/net/shared/ProvisioningConfiguration;->toStableParcelable()Landroid/net/ProvisioningConfigurationParcelable;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/net/ip/IIpClient;->startProvisioning(Landroid/net/ProvisioningConfigurationParcelable;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_d} :catch_15
    .catchall {:try_start_4 .. :try_end_d} :catchall_13

    .line 136
    nop

    .line 141
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 136
    const/4 v2, 0x1

    return v2

    .line 141
    :catchall_13
    move-exception v2

    goto :goto_22

    .line 137
    :catch_15
    move-exception v2

    nop

    .line 138
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_17
    const-string v3, "Error starting IpClient provisioning"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1c
    .catchall {:try_start_17 .. :try_end_1c} :catchall_13

    .line 139
    nop

    .line 141
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 139
    const/4 v3, 0x0

    return v3

    .line 141
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_22
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 142
    throw v2
.end method

.method public stop()Z
    .registers 5

    .line 151
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 153
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2}, Landroid/net/ip/IIpClient;->stop()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 154
    nop

    .line 159
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 154
    const/4 v2, 0x1

    return v2

    .line 159
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 155
    :catch_11
    move-exception v2

    nop

    .line 156
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error stopping IpClient"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 157
    nop

    .line 159
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 157
    const/4 v3, 0x0

    return v3

    .line 159
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 160
    throw v2
.end method

.method public updateApfCapabilities(Landroid/net/apf/ApfCapabilities;)Z
    .registers 6
    .param p1, "apfCapabilities"    # Landroid/net/apf/ApfCapabilities;

    .line 338
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 340
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-interface {v2, p1}, Landroid/net/ip/IIpClient;->updateApfCapabilities(Landroid/net/apf/ApfCapabilities;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_11
    .catchall {:try_start_4 .. :try_end_9} :catchall_f

    .line 341
    nop

    .line 346
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 341
    const/4 v2, 0x1

    return v2

    .line 346
    :catchall_f
    move-exception v2

    goto :goto_1e

    .line 342
    :catch_11
    move-exception v2

    nop

    .line 343
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_13
    const-string v3, "Error updating APF capabilities"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_f

    .line 344
    nop

    .line 346
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 344
    const/4 v3, 0x0

    return v3

    .line 346
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 347
    throw v2
.end method

.method public updateLayer2Information(Landroid/net/shared/Layer2Information;)Z
    .registers 6
    .param p1, "info"    # Landroid/net/shared/Layer2Information;

    .line 316
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 318
    .local v0, "token":J
    :try_start_4
    iget-object v2, p0, Landroid/net/ip/IpClientManager;->mIpClient:Landroid/net/ip/IIpClient;

    invoke-virtual {p1}, Landroid/net/shared/Layer2Information;->toStableParcelable()Landroid/net/Layer2InformationParcelable;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/net/ip/IIpClient;->updateLayer2Information(Landroid/net/Layer2InformationParcelable;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_d} :catch_15
    .catchall {:try_start_4 .. :try_end_d} :catchall_13

    .line 319
    nop

    .line 324
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 319
    const/4 v2, 0x1

    return v2

    .line 324
    :catchall_13
    move-exception v2

    goto :goto_22

    .line 320
    :catch_15
    move-exception v2

    nop

    .line 321
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_17
    const-string v3, "Error updating layer2 information"

    invoke-direct {p0, v3, v2}, Landroid/net/ip/IpClientManager;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1c
    .catchall {:try_start_17 .. :try_end_1c} :catchall_13

    .line 322
    nop

    .line 324
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 322
    const/4 v3, 0x0

    return v3

    .line 324
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_22
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 325
    throw v2
.end method
