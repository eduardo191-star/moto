.class public Landroid/net/wifi/aware/SubscribeDiscoverySession;
.super Landroid/net/wifi/aware/DiscoverySession;
.source "SubscribeDiscoverySession.java"


# static fields
.field private static final greylist-max-o TAG:Ljava/lang/String; = "SubscribeDiscSession"


# direct methods
.method public constructor greylist-max-o <init>(Landroid/net/wifi/aware/WifiAwareManager;II)V
    .registers 4
    .param p1, "manager"    # Landroid/net/wifi/aware/WifiAwareManager;
    .param p2, "clientId"    # I
    .param p3, "sessionId"    # I

    .line 43
    invoke-direct {p0, p1, p2, p3}, Landroid/net/wifi/aware/DiscoverySession;-><init>(Landroid/net/wifi/aware/WifiAwareManager;II)V

    .line 44
    return-void
.end method


# virtual methods
.method public blacklist initiateDataPathRequest(Landroid/net/wifi/aware/PeerHandle;Landroid/net/wifi/aware/AwareDataPathRequest;)Z
    .registers 6
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "request"    # Landroid/net/wifi/aware/AwareDataPathRequest;

    .line 93
    iget-boolean v0, p0, Landroid/net/wifi/aware/SubscribeDiscoverySession;->mTerminated:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 94
    return v1

    .line 97
    :cond_6
    iget-object v0, p0, Landroid/net/wifi/aware/SubscribeDiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/aware/WifiAwareManager;

    .line 98
    .local v0, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v0, :cond_11

    .line 99
    return v1

    .line 101
    :cond_11
    iget v1, p0, Landroid/net/wifi/aware/SubscribeDiscoverySession;->mClientId:I

    iget v2, p0, Landroid/net/wifi/aware/SubscribeDiscoverySession;->mSessionId:I

    invoke-virtual {v0, v1, v2, p1, p2}, Landroid/net/wifi/aware/WifiAwareManager;->requestDataPath(IILandroid/net/wifi/aware/PeerHandle;Landroid/net/wifi/aware/AwareDataPathRequest;)V

    .line 102
    const/4 v1, 0x1

    return v1
.end method

.method public whitelist updateSubscribe(Landroid/net/wifi/aware/SubscribeConfig;)V
    .registers 5
    .param p1, "subscribeConfig"    # Landroid/net/wifi/aware/SubscribeConfig;

    .line 63
    iget-boolean v0, p0, Landroid/net/wifi/aware/SubscribeDiscoverySession;->mTerminated:Z

    const-string v1, "SubscribeDiscSession"

    if-eqz v0, :cond_c

    .line 64
    const-string v0, "updateSubscribe: called on terminated session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    return-void

    .line 67
    :cond_c
    iget-object v0, p0, Landroid/net/wifi/aware/SubscribeDiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/aware/WifiAwareManager;

    .line 68
    .local v0, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v0, :cond_1c

    .line 69
    const-string v2, "updateSubscribe: called post GC on WifiAwareManager"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    return-void

    .line 73
    :cond_1c
    iget v1, p0, Landroid/net/wifi/aware/SubscribeDiscoverySession;->mClientId:I

    iget v2, p0, Landroid/net/wifi/aware/SubscribeDiscoverySession;->mSessionId:I

    invoke-virtual {v0, v1, v2, p1}, Landroid/net/wifi/aware/WifiAwareManager;->updateSubscribe(IILandroid/net/wifi/aware/SubscribeConfig;)V

    .line 75
    .end local v0    # "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    return-void
.end method
