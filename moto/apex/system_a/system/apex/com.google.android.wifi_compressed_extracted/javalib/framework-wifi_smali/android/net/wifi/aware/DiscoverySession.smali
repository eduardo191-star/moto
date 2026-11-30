.class public Landroid/net/wifi/aware/DiscoverySession;
.super Ljava/lang/Object;
.source "DiscoverySession.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field private static final greylist-max-o DBG:Z = false

.field private static final greylist-max-o MAX_SEND_RETRY_COUNT:I = 0x5

.field private static final greylist-max-o TAG:Ljava/lang/String; = "DiscoverySession"

.field private static final greylist-max-o VDBG:Z = false


# instance fields
.field protected final greylist-max-o mClientId:I

.field private final blacklist mCloseGuard:Landroid/util/CloseGuard;

.field protected greylist-max-o mMgr:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/net/wifi/aware/WifiAwareManager;",
            ">;"
        }
    .end annotation
.end field

.field protected final greylist-max-o mSessionId:I

.field protected greylist-max-o mTerminated:Z


# direct methods
.method public constructor greylist-max-o <init>(Landroid/net/wifi/aware/WifiAwareManager;II)V
    .registers 6
    .param p1, "manager"    # Landroid/net/wifi/aware/WifiAwareManager;
    .param p2, "clientId"    # I
    .param p3, "sessionId"    # I

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    .line 74
    new-instance v0, Landroid/util/CloseGuard;

    invoke-direct {v0}, Landroid/util/CloseGuard;-><init>()V

    iput-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mCloseGuard:Landroid/util/CloseGuard;

    .line 95
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    .line 96
    iput p2, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    .line 97
    iput p3, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    .line 99
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mCloseGuard:Landroid/util/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Landroid/util/CloseGuard;->open(Ljava/lang/String;)V

    .line 100
    return-void
.end method

.method public static greylist-max-o getMaxSendRetryCount()I
    .registers 1

    .line 85
    const/4 v0, 0x5

    return v0
.end method


# virtual methods
.method public whitelist acceptPairingRequest(ILandroid/net/wifi/aware/PeerHandle;Ljava/lang/String;ILjava/lang/String;)V
    .registers 16
    .param p1, "requestId"    # I
    .param p2, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p3, "peerDeviceAlias"    # Ljava/lang/String;
    .param p4, "cipherSuite"    # I
    .param p5, "password"    # Ljava/lang/String;

    .line 336
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 339
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/net/wifi/aware/WifiAwareManager;

    .line 340
    .local v1, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v1, :cond_19

    .line 341
    const-string v0, "DiscoverySession"

    const-string v2, "initiatePairingRequest: called post GC on WifiAwareManager"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    return-void

    .line 344
    :cond_19
    iget v2, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v3, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    const/4 v8, 0x1

    move v5, p1

    move-object v4, p2

    move-object v7, p3

    move v9, p4

    move-object v6, p5

    .end local p1    # "requestId":I
    .end local p2    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local p3    # "peerDeviceAlias":Ljava/lang/String;
    .end local p4    # "cipherSuite":I
    .end local p5    # "password":Ljava/lang/String;
    .local v4, "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v5, "requestId":I
    .local v6, "password":Ljava/lang/String;
    .local v7, "peerDeviceAlias":Ljava/lang/String;
    .local v9, "cipherSuite":I
    invoke-virtual/range {v1 .. v9}, Landroid/net/wifi/aware/WifiAwareManager;->responseNanPairingSetupRequest(IILandroid/net/wifi/aware/PeerHandle;ILjava/lang/String;Ljava/lang/String;ZI)V

    .line 346
    return-void

    .line 337
    .end local v1    # "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    .end local v4    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local v5    # "requestId":I
    .end local v6    # "password":Ljava/lang/String;
    .end local v7    # "peerDeviceAlias":Ljava/lang/String;
    .end local v9    # "cipherSuite":I
    .restart local p1    # "requestId":I
    .restart local p2    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .restart local p3    # "peerDeviceAlias":Ljava/lang/String;
    .restart local p4    # "cipherSuite":I
    .restart local p5    # "password":Ljava/lang/String;
    :cond_27
    move v5, p1

    .end local p1    # "requestId":I
    .restart local v5    # "requestId":I
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public whitelist test-api close()V
    .registers 4

    .line 115
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/aware/WifiAwareManager;

    .line 116
    .local v0, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v0, :cond_12

    .line 117
    const-string v1, "DiscoverySession"

    const-string v2, "destroy: called post GC on WifiAwareManager"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    return-void

    .line 120
    :cond_12
    iget v1, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v2, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/aware/WifiAwareManager;->terminateSession(II)V

    .line 121
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    .line 122
    iget-object v1, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->clear()V

    .line 123
    iget-object v1, p0, Landroid/net/wifi/aware/DiscoverySession;->mCloseGuard:Landroid/util/CloseGuard;

    invoke-virtual {v1}, Landroid/util/CloseGuard;->close()V

    .line 124
    invoke-static {p0}, Ljava/lang/ref/Reference;->reachabilityFence(Ljava/lang/Object;)V

    .line 125
    return-void
.end method

.method public whitelist createNetworkSpecifierOpen(Landroid/net/wifi/aware/PeerHandle;)Landroid/net/NetworkSpecifier;
    .registers 12
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 576
    iget-boolean v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    const/4 v1, 0x0

    const-string v2, "DiscoverySession"

    if-eqz v0, :cond_d

    .line 577
    const-string v0, "createNetworkSpecifierOpen: called on terminated session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    return-object v1

    .line 581
    :cond_d
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/net/wifi/aware/WifiAwareManager;

    .line 582
    .local v3, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v3, :cond_1e

    .line 583
    const-string v0, "createNetworkSpecifierOpen: called post GC on WifiAwareManager"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 584
    return-object v1

    .line 587
    :cond_1e
    instance-of v0, p0, Landroid/net/wifi/aware/SubscribeDiscoverySession;

    if-eqz v0, :cond_25

    .line 588
    const/4 v0, 0x0

    move v5, v0

    goto :goto_27

    .line 589
    :cond_25
    const/4 v0, 0x1

    move v5, v0

    :goto_27
    nop

    .line 591
    .local v5, "role":I
    iget v4, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v6, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v7, p1

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v7, "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    invoke-virtual/range {v3 .. v9}, Landroid/net/wifi/aware/WifiAwareManager;->createNetworkSpecifier(IIILandroid/net/wifi/aware/PeerHandle;[BLjava/lang/String;)Landroid/net/NetworkSpecifier;

    move-result-object p1

    return-object p1
.end method

.method public whitelist createNetworkSpecifierPassphrase(Landroid/net/wifi/aware/PeerHandle;Ljava/lang/String;)Landroid/net/NetworkSpecifier;
    .registers 13
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "passphrase"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 631
    invoke-static {p2}, Landroid/net/wifi/aware/WifiAwareUtils;->validatePassphrase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 635
    iget-boolean v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    const/4 v1, 0x0

    const-string v2, "DiscoverySession"

    if-eqz v0, :cond_13

    .line 636
    const-string v0, "createNetworkSpecifierPassphrase: called on terminated session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    return-object v1

    .line 640
    :cond_13
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/net/wifi/aware/WifiAwareManager;

    .line 641
    .local v3, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v3, :cond_24

    .line 642
    const-string v0, "createNetworkSpecifierPassphrase: called post GC on WifiAwareManager"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    return-object v1

    .line 646
    :cond_24
    instance-of v0, p0, Landroid/net/wifi/aware/SubscribeDiscoverySession;

    if-eqz v0, :cond_2b

    .line 647
    const/4 v0, 0x0

    move v5, v0

    goto :goto_2d

    .line 648
    :cond_2b
    const/4 v0, 0x1

    move v5, v0

    :goto_2d
    nop

    .line 650
    .local v5, "role":I
    iget v4, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v6, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    const/4 v8, 0x0

    move-object v7, p1

    move-object v9, p2

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local p2    # "passphrase":Ljava/lang/String;
    .local v7, "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v9, "passphrase":Ljava/lang/String;
    invoke-virtual/range {v3 .. v9}, Landroid/net/wifi/aware/WifiAwareManager;->createNetworkSpecifier(IIILandroid/net/wifi/aware/PeerHandle;[BLjava/lang/String;)Landroid/net/NetworkSpecifier;

    move-result-object p1

    return-object p1

    .line 632
    .end local v3    # "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    .end local v5    # "role":I
    .end local v7    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local v9    # "passphrase":Ljava/lang/String;
    .restart local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .restart local p2    # "passphrase":Ljava/lang/String;
    :cond_3a
    move-object v7, p1

    move-object v9, p2

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local p2    # "passphrase":Ljava/lang/String;
    .restart local v7    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .restart local v9    # "passphrase":Ljava/lang/String;
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Passphrase must meet length requirements"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public whitelist createNetworkSpecifierPmk(Landroid/net/wifi/aware/PeerHandle;[B)Landroid/net/NetworkSpecifier;
    .registers 13
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "pmk"    # [B
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 695
    invoke-static {p2}, Landroid/net/wifi/aware/WifiAwareUtils;->validatePmk([B)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 699
    iget-boolean v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    const/4 v1, 0x0

    const-string v2, "DiscoverySession"

    if-eqz v0, :cond_13

    .line 700
    const-string v0, "createNetworkSpecifierPmk: called on terminated session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 701
    return-object v1

    .line 704
    :cond_13
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/net/wifi/aware/WifiAwareManager;

    .line 705
    .local v3, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v3, :cond_24

    .line 706
    const-string v0, "createNetworkSpecifierPmk: called post GC on WifiAwareManager"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 707
    return-object v1

    .line 710
    :cond_24
    instance-of v0, p0, Landroid/net/wifi/aware/SubscribeDiscoverySession;

    if-eqz v0, :cond_2b

    .line 711
    const/4 v0, 0x0

    move v5, v0

    goto :goto_2d

    .line 712
    :cond_2b
    const/4 v0, 0x1

    move v5, v0

    :goto_2d
    nop

    .line 714
    .local v5, "role":I
    iget v4, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v6, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    const/4 v9, 0x0

    move-object v7, p1

    move-object v8, p2

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local p2    # "pmk":[B
    .local v7, "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v8, "pmk":[B
    invoke-virtual/range {v3 .. v9}, Landroid/net/wifi/aware/WifiAwareManager;->createNetworkSpecifier(IIILandroid/net/wifi/aware/PeerHandle;[BLjava/lang/String;)Landroid/net/NetworkSpecifier;

    move-result-object p1

    return-object p1

    .line 696
    .end local v3    # "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    .end local v5    # "role":I
    .end local v7    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local v8    # "pmk":[B
    .restart local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .restart local p2    # "pmk":[B
    :cond_3a
    move-object v7, p1

    move-object v8, p2

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local p2    # "pmk":[B
    .restart local v7    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .restart local v8    # "pmk":[B
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "PMK must 32 bytes"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected whitelist test-api finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 148
    :try_start_0
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mCloseGuard:Landroid/util/CloseGuard;

    if-eqz v0, :cond_9

    .line 149
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mCloseGuard:Landroid/util/CloseGuard;

    invoke-virtual {v0}, Landroid/util/CloseGuard;->warnIfOpen()V

    .line 152
    :cond_9
    iget-boolean v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    if-nez v0, :cond_10

    .line 153
    invoke-virtual {p0}, Landroid/net/wifi/aware/DiscoverySession;->close()V
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_15

    .line 156
    :cond_10
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 157
    nop

    .line 158
    return-void

    .line 156
    :catchall_15
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 157
    throw v0
.end method

.method public greylist-max-o getClientId()I
    .registers 2

    .line 171
    iget v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    return v0
.end method

.method public greylist-max-o getSessionId()I
    .registers 2

    .line 185
    iget v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    return v0
.end method

.method public whitelist initiateBootstrappingRequest(Landroid/net/wifi/aware/PeerHandle;I)V
    .registers 10
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "method"    # I

    .line 398
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 401
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/net/wifi/aware/WifiAwareManager;

    .line 402
    .local v1, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v1, :cond_19

    .line 403
    const-string v0, "DiscoverySession"

    const-string v2, "initiateBootstrappingRequest: called post GC on WifiAwareManager"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    return-void

    .line 406
    :cond_19
    iget v2, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v3, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    const/4 v6, 0x0

    move-object v4, p1

    move v5, p2

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local p2    # "method":I
    .local v4, "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v5, "method":I
    invoke-virtual/range {v1 .. v6}, Landroid/net/wifi/aware/WifiAwareManager;->initiateBootStrappingSetupRequest(IILandroid/net/wifi/aware/PeerHandle;I[B)V

    .line 408
    return-void

    .line 399
    .end local v1    # "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    .end local v4    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local v5    # "method":I
    .restart local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .restart local p2    # "method":I
    :cond_24
    move-object v4, p1

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .restart local v4    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public blacklist initiateBootstrappingRequest(Landroid/net/wifi/aware/PeerHandle;I[B)V
    .registers 11
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "method"    # I
    .param p3, "message"    # [B

    .line 441
    if-eqz p3, :cond_20

    .line 444
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/net/wifi/aware/WifiAwareManager;

    .line 445
    .local v1, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v1, :cond_15

    .line 446
    const-string v0, "DiscoverySession"

    const-string v2, "initiateBootstrappingRequest: called post GC on WifiAwareManager"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    return-void

    .line 449
    :cond_15
    iget v2, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v3, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local p2    # "method":I
    .end local p3    # "message":[B
    .local v4, "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v5, "method":I
    .local v6, "message":[B
    invoke-virtual/range {v1 .. v6}, Landroid/net/wifi/aware/WifiAwareManager;->initiateBootStrappingSetupRequest(IILandroid/net/wifi/aware/PeerHandle;I[B)V

    .line 450
    return-void

    .line 442
    .end local v1    # "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    .end local v4    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local v5    # "method":I
    .end local v6    # "message":[B
    .restart local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .restart local p2    # "method":I
    .restart local p3    # "message":[B
    :cond_20
    move-object v4, p1

    move v5, p2

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local p2    # "method":I
    .restart local v4    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .restart local v5    # "method":I
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "message must not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public whitelist initiatePairingRequest(Landroid/net/wifi/aware/PeerHandle;Ljava/lang/String;ILjava/lang/String;)V
    .registers 13
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "peerDeviceAlias"    # Ljava/lang/String;
    .param p3, "cipherSuite"    # I
    .param p4, "password"    # Ljava/lang/String;

    .line 296
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 299
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/net/wifi/aware/WifiAwareManager;

    .line 300
    .local v1, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v1, :cond_19

    .line 301
    const-string v0, "DiscoverySession"

    const-string v2, "initiatePairingRequest: called post GC on WifiAwareManager"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    return-void

    .line 304
    :cond_19
    iget v2, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v3, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    move-object v4, p1

    move-object v6, p2

    move v7, p3

    move-object v5, p4

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local p2    # "peerDeviceAlias":Ljava/lang/String;
    .end local p3    # "cipherSuite":I
    .end local p4    # "password":Ljava/lang/String;
    .local v4, "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v5, "password":Ljava/lang/String;
    .local v6, "peerDeviceAlias":Ljava/lang/String;
    .local v7, "cipherSuite":I
    invoke-virtual/range {v1 .. v7}, Landroid/net/wifi/aware/WifiAwareManager;->initiateNanPairingSetupRequest(IILandroid/net/wifi/aware/PeerHandle;Ljava/lang/String;Ljava/lang/String;I)V

    .line 306
    return-void

    .line 297
    .end local v1    # "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    .end local v4    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local v5    # "password":Ljava/lang/String;
    .end local v6    # "peerDeviceAlias":Ljava/lang/String;
    .end local v7    # "cipherSuite":I
    .restart local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .restart local p2    # "peerDeviceAlias":Ljava/lang/String;
    .restart local p3    # "cipherSuite":I
    .restart local p4    # "password":Ljava/lang/String;
    :cond_25
    move-object v4, p1

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .restart local v4    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public whitelist rejectPairingRequest(ILandroid/net/wifi/aware/PeerHandle;)V
    .registers 13
    .param p1, "requestId"    # I
    .param p2, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;

    .line 366
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 369
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/net/wifi/aware/WifiAwareManager;

    .line 370
    .local v1, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v1, :cond_19

    .line 371
    const-string v0, "DiscoverySession"

    const-string v2, "initiatePairingRequest: called post GC on WifiAwareManager"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    return-void

    .line 374
    :cond_19
    iget v2, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v3, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    const/4 v8, 0x0

    const/16 v9, 0x10

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v5, p1

    move-object v4, p2

    .end local p1    # "requestId":I
    .end local p2    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v4, "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v5, "requestId":I
    invoke-virtual/range {v1 .. v9}, Landroid/net/wifi/aware/WifiAwareManager;->responseNanPairingSetupRequest(IILandroid/net/wifi/aware/PeerHandle;ILjava/lang/String;Ljava/lang/String;ZI)V

    .line 376
    return-void

    .line 367
    .end local v1    # "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    .end local v4    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local v5    # "requestId":I
    .restart local p1    # "requestId":I
    .restart local p2    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    :cond_28
    move v5, p1

    .end local p1    # "requestId":I
    .restart local v5    # "requestId":I
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public blacklist releaseDataPath(Landroid/net/wifi/aware/PeerHandle;)Z
    .registers 5
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;

    .line 529
    iget-boolean v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 530
    return v1

    .line 533
    :cond_6
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/aware/WifiAwareManager;

    .line 534
    .local v0, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v0, :cond_11

    .line 535
    return v1

    .line 537
    :cond_11
    iget v1, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v2, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    invoke-virtual {v0, v1, v2, p1}, Landroid/net/wifi/aware/WifiAwareManager;->releaseDataPath(IILandroid/net/wifi/aware/PeerHandle;)V

    .line 538
    const/4 v1, 0x1

    return v1
.end method

.method public whitelist resume()V
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 500
    iget-boolean v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    if-nez v0, :cond_2a

    .line 504
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/aware/WifiAwareManager;

    .line 505
    .local v0, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-eqz v0, :cond_22

    .line 509
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 513
    iget v1, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v2, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/aware/WifiAwareManager;->resume(II)V

    .line 514
    return-void

    .line 510
    :cond_1c
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v1

    .line 506
    :cond_22
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Failed to get WifiAwareManager."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 501
    .end local v0    # "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    :cond_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Resume called on a terminated session."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist sendMessage(Landroid/net/wifi/aware/PeerHandle;I[B)V
    .registers 5
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "messageId"    # I
    .param p3, "message"    # [B

    .line 266
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/net/wifi/aware/DiscoverySession;->sendMessage(Landroid/net/wifi/aware/PeerHandle;I[BI)V

    .line 267
    return-void
.end method

.method public greylist-max-o sendMessage(Landroid/net/wifi/aware/PeerHandle;I[BI)V
    .registers 14
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "messageId"    # I
    .param p3, "message"    # [B
    .param p4, "retryCount"    # I

    .line 223
    iget-boolean v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    const-string v1, "DiscoverySession"

    if-eqz v0, :cond_c

    .line 224
    const-string v0, "sendMessage: called on terminated session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    return-void

    .line 228
    :cond_c
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/net/wifi/aware/WifiAwareManager;

    .line 229
    .local v2, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-nez v2, :cond_1d

    .line 230
    const-string v0, "sendMessage: called post GC on WifiAwareManager"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    return-void

    .line 234
    :cond_1d
    iget v3, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v4, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    move-object v5, p1

    move v7, p2

    move-object v6, p3

    move v8, p4

    .end local p1    # "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .end local p2    # "messageId":I
    .end local p3    # "message":[B
    .end local p4    # "retryCount":I
    .local v5, "peerHandle":Landroid/net/wifi/aware/PeerHandle;
    .local v6, "message":[B
    .local v7, "messageId":I
    .local v8, "retryCount":I
    invoke-virtual/range {v2 .. v8}, Landroid/net/wifi/aware/WifiAwareManager;->sendMessage(IILandroid/net/wifi/aware/PeerHandle;[BII)V

    .line 235
    return-void
.end method

.method public greylist-max-o setTerminated()V
    .registers 3

    .line 134
    iget-boolean v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    if-eqz v0, :cond_c

    .line 135
    const-string v0, "DiscoverySession"

    const-string v1, "terminate: already terminated."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    return-void

    .line 139
    :cond_c
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    .line 140
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 141
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mCloseGuard:Landroid/util/CloseGuard;

    invoke-virtual {v0}, Landroid/util/CloseGuard;->close()V

    .line 142
    return-void
.end method

.method public whitelist suspend()V
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 467
    iget-boolean v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mTerminated:Z

    if-nez v0, :cond_2a

    .line 471
    iget-object v0, p0, Landroid/net/wifi/aware/DiscoverySession;->mMgr:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/aware/WifiAwareManager;

    .line 472
    .local v0, "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    if-eqz v0, :cond_22

    .line 476
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 480
    iget v1, p0, Landroid/net/wifi/aware/DiscoverySession;->mClientId:I

    iget v2, p0, Landroid/net/wifi/aware/DiscoverySession;->mSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/aware/WifiAwareManager;->suspend(II)V

    .line 481
    return-void

    .line 477
    :cond_1c
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v1

    .line 473
    :cond_22
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Failed to get WifiAwareManager."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 468
    .end local v0    # "mgr":Landroid/net/wifi/aware/WifiAwareManager;
    :cond_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Suspend called on a terminated session."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
