.class public Landroid/net/wifi/aware/PublishDiscoverySession;
.super Landroid/net/wifi/aware/DiscoverySession;
.source "PublishDiscoverySession.java"


# static fields
.field private static final greylist-max-o TAG:Ljava/lang/String; = "PublishDiscoverySession"


# direct methods
.method public constructor greylist-max-o <init>(Landroid/net/wifi/aware/WifiAwareManager;II)V
    .registers 4
    .param p1, "manager"    # Landroid/net/wifi/aware/WifiAwareManager;
    .param p2, "clientId"    # I
    .param p3, "sessionId"    # I

    .line 39
    invoke-direct {p0, p1, p2, p3}, Landroid/net/wifi/aware/DiscoverySession;-><init>(Landroid/net/wifi/aware/WifiAwareManager;II)V

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist acceptDataPathRequest(Landroid/net/wifi/aware/PeerHandle;Landroid/net/wifi/aware/AwareDataPathRequest;)Z
    .registers 11
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "request"    # Landroid/net/wifi/aware/AwareDataPathRequest;

    .line 89
    iget-boolean v0, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mTerminated:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 90
    return v1

    .line 93
    :cond_6
    iget-object v0, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/net/wifi/aware/WifiAwareManager;

    .line 94
    .local v2, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v2, :cond_12

    .line 95
    return v1

    .line 97
    :cond_12
    iget v3, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mClientId:I

    iget v4, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mSessionId:I

    const/4 v7, 0x1

    move-object v5, p1

    move-object v6, p2

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local p2    # "request":Landroid/net/wifi/aware/AwareDataPathRequest;
    .local v5, "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v6, "request":Landroid/net/wifi/aware/AwareDataPathRequest;
    invoke-virtual/range {v2 .. v7}, Landroid/net/wifi/aware/WifiAwareManager;->respondToDataPath(IILandroid/net/wifi/aware/PeerHandle;Landroid/net/wifi/aware/AwareDataPathRequest;Z)V

    .line 98
    const/4 p1, 0x1

    return p1
.end method

.method public blacklist rejectDataPathRequest(Landroid/net/wifi/aware/PeerHandle;)Z
    .registers 10
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;

    .line 111
    iget-boolean v0, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mTerminated:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 112
    return v1

    .line 114
    :cond_6
    iget-object v0, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/net/wifi/aware/WifiAwareManager;

    .line 115
    .local v2, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v2, :cond_12

    .line 116
    return v1

    .line 118
    :cond_12
    iget v3, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mClientId:I

    iget v4, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mSessionId:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, p1

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v5, "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    invoke-virtual/range {v2 .. v7}, Landroid/net/wifi/aware/WifiAwareManager;->respondToDataPath(IILandroid/net/wifi/aware/PeerHandle;Landroid/net/wifi/aware/AwareDataPathRequest;Z)V

    .line 119
    const/4 p1, 0x1

    return p1
.end method

.method public whitelist updatePublish(Landroid/net/wifi/aware/PublishConfig;)V
    .registers 5
    .param p1, "publishConfig"    # Landroid/net/wifi/aware/PublishConfig;

    .line 58
    iget-boolean v0, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mTerminated:Z

    const-string v1, "PublishDiscoverySession"

    if-eqz v0, :cond_c

    .line 59
    const-string v0, "updatePublish: called on terminated session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    return-void

    .line 62
    :cond_c
    iget-object v0, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/aware/WifiAwareManager;

    .line 63
    .local v0, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v0, :cond_1c

    .line 64
    const-string v2, "updatePublish: called post GC on WifiAwareManager"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    return-void

    .line 68
    :cond_1c
    iget v1, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mClientId:I

    iget v2, p0, Landroid/net/wifi/aware/PublishDiscoverySession;->mSessionId:I

    invoke-virtual {v0, v1, v2, p1}, Landroid/net/wifi/aware/WifiAwareManager;->updatePublish(IILandroid/net/wifi/aware/PublishConfig;)V

    .line 70
    .end local v0    # "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    return-void
.end method
