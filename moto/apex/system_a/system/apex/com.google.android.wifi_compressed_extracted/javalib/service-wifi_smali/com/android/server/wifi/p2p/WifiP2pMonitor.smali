.class public Lcom/android/server/wifi/p2p/WifiP2pMonitor;
.super Ljava/lang/Object;
.source "WifiP2pMonitor.java"


# instance fields
.field private final mHandlerMap:Ljava/util/Map;

.field private final mMonitoringMap:Ljava/util/Map;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 112
    iput-boolean v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mVerboseLoggingEnabled:Z

    .line 121
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mHandlerMap:Ljava/util/Map;

    .line 140
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mMonitoringMap:Ljava/util/Map;

    return-void
.end method

.method private isMonitoring(Ljava/lang/String;)Z
    .registers 2

    .line 142
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mMonitoringMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 146
    :cond_c
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private sendMessage(Landroid/os/Handler;Landroid/os/Message;)V
    .registers 3

    .line 247
    invoke-virtual {p2, p1}, Landroid/os/Message;->setTarget(Landroid/os/Handler;)V

    .line 248
    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 191
    invoke-static {v0, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;II)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 199
    invoke-static {v0, p2, p3, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;III)V
    .registers 6

    const/4 v0, 0x0

    .line 203
    invoke-static {v0, p2, p3, p4}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;IIILjava/lang/Object;)V
    .registers 7

    const/4 v0, 0x0

    .line 207
    invoke-static {v0, p2, p3, p4, p5}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;ILjava/lang/Object;)V
    .registers 5

    const/4 v0, 0x0

    .line 195
    invoke-static {v0, p2, p3}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;Landroid/os/Message;)V
    .registers 6

    .line 211
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mHandlerMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseArray;

    .line 212
    const-string v1, "WifiP2pMonitor"

    if-eqz p1, :cond_53

    if-eqz v0, :cond_53

    .line 213
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->isMonitoring(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 214
    iget p1, p2, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_a6

    .line 216
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_22
    :goto_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    if-eqz v0, :cond_22

    .line 218
    invoke-static {p2}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Landroid/os/Handler;Landroid/os/Message;)V

    goto :goto_22

    .line 223
    :cond_38
    iget-boolean p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_a6

    .line 224
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Dropping event because ("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") is stopped"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a6

    .line 228
    :cond_53
    iget-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_5c

    .line 229
    const-string p1, "Sending to all monitors because there\'s no matching iface"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    :cond_5c
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mHandlerMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_66
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 232
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->isMonitoring(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_66

    .line 233
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseArray;

    iget v1, p2, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 234
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_90
    :goto_90
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_66

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    if-eqz v1, :cond_90

    .line 236
    invoke-static {p2}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Landroid/os/Handler;Landroid/os/Message;)V

    goto :goto_90

    .line 243
    :cond_a6
    :goto_a6
    invoke-virtual {p2}, Landroid/os/Message;->recycle()V

    return-void
.end method


# virtual methods
.method public broadcastP2pApStaConnected(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .registers 4

    const v0, 0x2402a

    .line 543
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastP2pApStaDisconnected(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .registers 4

    const v0, 0x24029

    .line 552
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastP2pDeviceFound(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x24015

    .line 279
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pDeviceLost(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x24016

    .line 291
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pFindStopped(Ljava/lang/String;)V
    .registers 3

    const v0, 0x24025

    .line 301
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;I)V

    return-void
.end method

.method public broadcastP2pFrequencyChanged(Ljava/lang/String;I)V
    .registers 4

    const v0, 0x24028

    .line 562
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;II)V

    return-void
.end method

.method public broadcastP2pGoNegotiationFailure(Ljava/lang/String;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;)V
    .registers 4

    const v0, 0x2401a

    .line 332
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastP2pGoNegotiationRequest(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pConfig;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x24017

    .line 312
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pGoNegotiationSuccess(Ljava/lang/String;)V
    .registers 3

    const v0, 0x24019

    .line 322
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;I)V

    return-void
.end method

.method public broadcastP2pGroupFormationFailure(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 351
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->UNKNOWN:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    .line 352
    const-string v1, "FREQ_CONFLICT"

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_c

    .line 353
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->NO_COMMON_CHANNEL:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    :cond_c
    const p2, 0x2401c

    .line 355
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastP2pGroupFormationSuccess(Ljava/lang/String;)V
    .registers 3

    const v0, 0x2401b

    .line 341
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;I)V

    return-void
.end method

.method public broadcastP2pGroupRemoved(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x2401e

    .line 378
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pGroupStarted(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x2401d

    .line 366
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pInvitationReceived(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x2401f

    .line 390
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pInvitationResult(Ljava/lang/String;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;)V
    .registers 4

    const v0, 0x24020

    .line 401
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastP2pProvisionDiscoveryEnterPairingBootstrappingPinOrPassphrase(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x2402f

    .line 494
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pProvisionDiscoveryEnterPin(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x24023

    .line 437
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pProvisionDiscoveryFailure(Ljava/lang/String;ILandroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V
    .registers 10

    const v2, 0x24027

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move-object v5, p3

    .line 523
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;IIILjava/lang/Object;)V

    return-void
.end method

.method public broadcastP2pProvisionDiscoveryPairingBootstrappingOpportunisticRequest(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x2402d

    .line 463
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pProvisionDiscoveryPairingBootstrappingOpportunisticResponse(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x2402e

    .line 478
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pProvisionDiscoveryPbcRequest(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x24021

    .line 412
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pProvisionDiscoveryPbcResponse(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x24022

    .line 425
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pProvisionDiscoveryShowPairingBootstrappingPinOrPassphrase(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x24030

    .line 509
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pProvisionDiscoveryShowPin(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V
    .registers 4

    if-eqz p2, :cond_8

    const v0, 0x24024

    .line 449
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    :cond_8
    return-void
.end method

.method public broadcastP2pServiceDiscoveryResponse(Ljava/lang/String;Ljava/util/List;)V
    .registers 4

    const v0, 0x24026

    .line 534
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastSupplicantConnectionEvent(Ljava/lang/String;)V
    .registers 3

    const v0, 0x24001

    .line 258
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;I)V

    return-void
.end method

.method public broadcastSupplicantDisconnectionEvent(Ljava/lang/String;)V
    .registers 3

    const v0, 0x24002

    .line 268
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;I)V

    return-void
.end method

.method public broadcastUsdBasedServiceAdvertisementTerminated(Ljava/lang/String;II)V
    .registers 5

    const v0, 0x2402c

    .line 586
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;III)V

    return-void
.end method

.method public broadcastUsdBasedServiceDiscoveryTerminated(Ljava/lang/String;II)V
    .registers 5

    const v0, 0x2402b

    .line 574
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->sendMessage(Ljava/lang/String;III)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 118
    iput-boolean p1, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public declared-synchronized registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V
    .registers 6

    monitor-enter p0

    .line 127
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mHandlerMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseArray;

    if-nez v0, :cond_18

    .line 129
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 130
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mHandlerMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    :catchall_16
    move-exception p1

    goto :goto_2d

    .line 132
    :cond_18
    :goto_18
    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_28

    .line 134
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    .line 135
    invoke-virtual {v0, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 137
    :cond_28
    invoke-interface {p1, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_16

    .line 138
    monitor-exit p0

    return-void

    :goto_2d
    :try_start_2d
    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_16

    throw p1
.end method

.method public setMonitoring(Ljava/lang/String;Z)V
    .registers 3

    .line 158
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mMonitoringMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public declared-synchronized startMonitoring(Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    const/4 v0, 0x1

    .line 168
    :try_start_2
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->setMonitoring(Ljava/lang/String;Z)V

    .line 169
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastSupplicantConnectionEvent(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_a

    .line 170
    monitor-exit p0

    return-void

    :catchall_a
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw p1
.end method

.method public declared-synchronized stopMonitoring(Ljava/lang/String;)V
    .registers 5

    const-string v0, "stopMonitoring("

    monitor-enter p0

    .line 179
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_20

    const-string v1, "WifiP2pMonitor"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_20

    :catchall_1e
    move-exception p1

    goto :goto_2d

    :cond_20
    :goto_20
    const/4 v0, 0x1

    .line 180
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->setMonitoring(Ljava/lang/String;Z)V

    .line 181
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastSupplicantDisconnectionEvent(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 182
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->setMonitoring(Ljava/lang/String;Z)V
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_1e

    .line 183
    monitor-exit p0

    return-void

    :goto_2d
    :try_start_2d
    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_1e

    throw p1
.end method
