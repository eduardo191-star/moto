.class public Landroid/net/wifi/aware/DiscoverySessionCallback;
.super Ljava/lang/Object;
.source "DiscoverySessionCallback.java"


# direct methods
.method public constructor whitelist <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onBootstrappingFailed(Landroid/net/wifi/aware/PeerHandle;)V
    .registers 2
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;

    .line 414
    return-void
.end method

.method public whitelist onBootstrappingSucceeded(Landroid/net/wifi/aware/PeerHandle;I)V
    .registers 3
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "method"    # I

    .line 383
    return-void
.end method

.method public blacklist onBootstrappingSucceeded(Landroid/net/wifi/aware/PeerHandle;I[B)V
    .registers 4
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "method"    # I
    .param p3, "message"    # [B

    .line 404
    invoke-virtual {p0, p1, p2}, Landroid/net/wifi/aware/DiscoverySessionCallback;->onBootstrappingSucceeded(Landroid/net/wifi/aware/PeerHandle;I)V

    .line 405
    return-void
.end method

.method public blacklist onDataPathConnected(Landroid/net/wifi/aware/PeerHandle;Landroid/net/wifi/aware/WifiAwareNetworkInfo;)V
    .registers 3
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "info"    # Landroid/net/wifi/aware/WifiAwareNetworkInfo;

    .line 438
    return-void
.end method

.method public blacklist onDataPathDisconnected(Landroid/net/wifi/aware/PeerHandle;)V
    .registers 2
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;

    .line 461
    return-void
.end method

.method public blacklist onDataPathRequestFailed(Landroid/net/wifi/aware/PeerHandle;I)V
    .registers 3
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "reason"    # I

    .line 450
    return-void
.end method

.method public blacklist onDataPathRequestReceived(Landroid/net/wifi/aware/PeerHandle;)V
    .registers 2
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;

    .line 476
    return-void
.end method

.method public whitelist onMessageReceived(Landroid/net/wifi/aware/PeerHandle;[B)V
    .registers 3
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "message"    # [B

    .line 298
    return-void
.end method

.method public whitelist onMessageSendFailed(I)V
    .registers 2
    .param p1, "messageId"    # I

    .line 287
    return-void
.end method

.method public whitelist onMessageSendSucceeded(I)V
    .registers 2
    .param p1, "messageId"    # I

    .line 272
    return-void
.end method

.method public whitelist onPairingSetupFailed(Landroid/net/wifi/aware/PeerHandle;)V
    .registers 2
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;

    .line 347
    return-void
.end method

.method public whitelist onPairingSetupRequestReceived(Landroid/net/wifi/aware/PeerHandle;I)V
    .registers 3
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "requestId"    # I

    .line 324
    return-void
.end method

.method public whitelist onPairingSetupSucceeded(Landroid/net/wifi/aware/PeerHandle;Ljava/lang/String;)V
    .registers 3
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "alias"    # Ljava/lang/String;

    .line 338
    return-void
.end method

.method public whitelist onPairingVerificationFailed(Landroid/net/wifi/aware/PeerHandle;)V
    .registers 2
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;

    .line 370
    return-void
.end method

.method public whitelist onPairingVerificationSucceed(Landroid/net/wifi/aware/PeerHandle;Ljava/lang/String;)V
    .registers 3
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "alias"    # Ljava/lang/String;

    .line 361
    return-void
.end method

.method public whitelist onPublishStarted(Landroid/net/wifi/aware/PublishDiscoverySession;)V
    .registers 2
    .param p1, "session"    # Landroid/net/wifi/aware/PublishDiscoverySession;

    .line 53
    return-void
.end method

.method public whitelist onRangingResultsReceived(Ljava/util/List;)V
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/rtt/RangingResult;",
            ">;)V"
        }
    .end annotation

    .line 426
    .local p1, "rangingResults":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/rtt/RangingResult;>;"
    return-void
.end method

.method public whitelist onServiceDiscovered(Landroid/net/wifi/aware/PeerHandle;[BLjava/util/List;)V
    .registers 4
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "serviceSpecificInfo"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/wifi/aware/PeerHandle;",
            "[B",
            "Ljava/util/List<",
            "[B>;)V"
        }
    .end annotation

    .line 181
    .local p3, "matchFilter":Ljava/util/List;, "Ljava/util/List<[B>;"
    return-void
.end method

.method public whitelist onServiceDiscovered(Landroid/net/wifi/aware/ServiceDiscoveryInfo;)V
    .registers 2
    .param p1, "info"    # Landroid/net/wifi/aware/ServiceDiscoveryInfo;

    .line 195
    return-void
.end method

.method public whitelist onServiceDiscoveredWithinRange(Landroid/net/wifi/aware/PeerHandle;[BLjava/util/List;I)V
    .registers 5
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "serviceSpecificInfo"    # [B
    .param p4, "distanceMm"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/wifi/aware/PeerHandle;",
            "[B",
            "Ljava/util/List<",
            "[B>;I)V"
        }
    .end annotation

    .line 231
    .local p3, "matchFilter":Ljava/util/List;, "Ljava/util/List<[B>;"
    return-void
.end method

.method public whitelist onServiceDiscoveredWithinRange(Landroid/net/wifi/aware/ServiceDiscoveryInfo;I)V
    .registers 3
    .param p1, "info"    # Landroid/net/wifi/aware/ServiceDiscoveryInfo;
    .param p2, "distanceMm"    # I

    .line 256
    return-void
.end method

.method public whitelist onServiceLost(Landroid/net/wifi/aware/PeerHandle;I)V
    .registers 3
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;
    .param p2, "reason"    # I

    .line 314
    return-void
.end method

.method public whitelist onSessionConfigFailed()V
    .registers 1

    .line 91
    return-void
.end method

.method public whitelist onSessionConfigUpdated()V
    .registers 1

    .line 75
    return-void
.end method

.method public whitelist onSessionResumeFailed(I)V
    .registers 2
    .param p1, "reason"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 154
    return-void
.end method

.method public whitelist onSessionResumeSucceeded()V
    .registers 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 138
    return-void
.end method

.method public whitelist onSessionSuspendFailed(I)V
    .registers 2
    .param p1, "reason"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 128
    return-void
.end method

.method public whitelist onSessionSuspendSucceeded()V
    .registers 1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 111
    return-void
.end method

.method public whitelist onSessionTerminated()V
    .registers 1

    .line 101
    return-void
.end method

.method public whitelist onSubscribeStarted(Landroid/net/wifi/aware/SubscribeDiscoverySession;)V
    .registers 2
    .param p1, "session"    # Landroid/net/wifi/aware/SubscribeDiscoverySession;

    .line 65
    return-void
.end method
