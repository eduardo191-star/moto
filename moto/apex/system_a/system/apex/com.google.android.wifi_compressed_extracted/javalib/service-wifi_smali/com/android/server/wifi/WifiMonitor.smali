.class public Lcom/android/server/wifi/WifiMonitor;
.super Ljava/lang/Object;
.source "WifiMonitor.java"


# instance fields
.field private final mHandlerMap:Ljava/util/Map;

.field private final mMonitoringMap:Ljava/util/Map;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 177
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiMonitor;->mVerboseLoggingEnabled:Z

    .line 183
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMonitor;->mHandlerMap:Ljava/util/Map;

    .line 218
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMonitor;->mMonitoringMap:Ljava/util/Map;

    return-void
.end method

.method private isMonitoring(Ljava/lang/String;)Z
    .registers 2

    .line 220
    iget-object p0, p0, Lcom/android/server/wifi/WifiMonitor;->mMonitoringMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 224
    :cond_c
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private sendMessage(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 279
    invoke-static {v0, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;II)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 287
    invoke-static {v0, p2, p3, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;III)V
    .registers 6

    const/4 v0, 0x0

    .line 291
    invoke-static {v0, p2, p3, p4}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;IIILjava/lang/Object;)V
    .registers 7

    const/4 v0, 0x0

    .line 295
    invoke-static {v0, p2, p3, p4, p5}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;ILjava/lang/Object;)V
    .registers 5

    const/4 v0, 0x0

    .line 283
    invoke-static {v0, p2, p3}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;Landroid/os/Handler;Landroid/os/Message;)V
    .registers 4

    .line 337
    invoke-virtual {p3, p2}, Landroid/os/Message;->setTarget(Landroid/os/Handler;)V

    .line 340
    invoke-virtual {p3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    const-string p2, "com.android.server.wifi.WifiMonitor.KEY_IFACE"

    invoke-virtual {p0, p2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method private sendMessage(Ljava/lang/String;Landroid/os/Message;)V
    .registers 7

    .line 299
    iget-object v0, p0, Lcom/android/server/wifi/WifiMonitor;->mHandlerMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseArray;

    .line 300
    const-string v1, "WifiMonitor"

    if-eqz p1, :cond_53

    if-eqz v0, :cond_53

    .line 301
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiMonitor;->isMonitoring(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 302
    iget v1, p2, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_a9

    .line 304
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_22
    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    if-eqz v1, :cond_22

    .line 306
    invoke-static {p2}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v2

    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Handler;Landroid/os/Message;)V

    goto :goto_22

    .line 311
    :cond_38
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiMonitor;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_a9

    .line 312
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Dropping event because ("

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") is stopped"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a9

    .line 316
    :cond_53
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiMonitor;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_5c

    .line 317
    const-string p1, "Sending to all monitors because there\'s no matching iface"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    :cond_5c
    iget-object p1, p0, Lcom/android/server/wifi/WifiMonitor;->mHandlerMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_66
    :goto_66
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 320
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 321
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiMonitor;->isMonitoring(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_66

    .line 322
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseArray;

    iget v2, p2, Landroid/os/Message;->what:I

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_8f

    goto :goto_66

    .line 324
    :cond_8f
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_93
    :goto_93
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_66

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    if-eqz v2, :cond_93

    .line 326
    invoke-static {p2}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;Landroid/os/Handler;Landroid/os/Message;)V

    goto :goto_93

    .line 333
    :cond_a9
    :goto_a9
    invoke-virtual {p2}, Landroid/os/Message;->recycle()V

    return-void
.end method


# virtual methods
.method public broadcastAnqpDoneEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/AnqpEvent;)V
    .registers 4

    const v0, 0x2402c

    .line 416
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastAssociatedBssidEvent(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    const/4 v3, 0x0

    const/4 v4, 0x0

    const v2, 0x2402d

    move-object v0, p0

    move-object v1, p1

    move-object v5, p2

    .line 572
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;IIILjava/lang/Object;)V

    return-void
.end method

.method public broadcastAssociationRejectionEvent(Ljava/lang/String;Lcom/android/server/wifi/AssocRejectEventInfo;)V
    .registers 4

    const v0, 0x2402b

    .line 562
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V
    .registers 7

    .line 549
    new-instance v0, Lcom/android/server/wifi/AuthenticationFailureEventInfo;

    invoke-direct {v0, p4, p5, p2, p3}, Lcom/android/server/wifi/AuthenticationFailureEventInfo;-><init>(Ljava/lang/String;Landroid/net/MacAddress;II)V

    const p2, 0x24007

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastAuxiliarySupplicantEvent(Ljava/lang/String;ILandroid/net/MacAddress;Ljava/lang/String;)V
    .registers 11

    .line 703
    new-instance v5, Lcom/android/server/wifi/SupplicantEventInfo;

    invoke-direct {v5, p2, p3, p4}, Lcom/android/server/wifi/SupplicantEventInfo;-><init>(ILandroid/net/MacAddress;Ljava/lang/String;)V

    const v2, 0x2404a

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;IIILjava/lang/Object;)V

    return-void
.end method

.method public broadcastBssFrequencyChanged(Ljava/lang/String;I)V
    .registers 4

    const v0, 0x2404f

    .line 750
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;II)V

    return-void
.end method

.method public broadcastBssTmHandlingDoneEvent(Ljava/lang/String;Lcom/android/server/wifi/MboOceController$BtmFrameData;)V
    .registers 4

    const v0, 0x24047

    .line 652
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastCertificationEvent(Ljava/lang/String;ILjava/lang/String;ILcom/android/server/wifi/CertificateEventInfo;)V
    .registers 6

    move p3, p2

    const p2, 0x24049

    .line 676
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;IIILjava/lang/Object;)V

    return-void
.end method

.method public broadcastIconDoneEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/IconEvent;)V
    .registers 4

    const v0, 0x24035

    .line 426
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastMloLinksInfoChanged(Ljava/lang/String;Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;)V
    .registers 4

    const v0, 0x2404d

    .line 738
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastNetworkConnectionEvent(Ljava/lang/String;IZLandroid/net/wifi/WifiSsid;Ljava/lang/String;)V
    .registers 13

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 595
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkConnectionEvent(Ljava/lang/String;IZLandroid/net/wifi/WifiSsid;Ljava/lang/String;Ljava/util/BitSet;)V

    return-void
.end method

.method public broadcastNetworkConnectionEvent(Ljava/lang/String;IZLandroid/net/wifi/WifiSsid;Ljava/lang/String;Ljava/util/BitSet;)V
    .registers 13

    .line 609
    new-instance v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;

    move v1, p2

    move v4, p3

    move-object v2, p4

    move-object v3, p5

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/NetworkConnectionEventInfo;-><init>(ILandroid/net/wifi/WifiSsid;Ljava/lang/String;ZLjava/util/BitSet;)V

    const p2, 0x24003

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastNetworkDisconnectionEvent(Ljava/lang/String;ZILjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 624
    new-instance v0, Lcom/android/server/wifi/DisconnectEventInfo;

    invoke-direct {v0, p4, p5, p3, p2}, Lcom/android/server/wifi/DisconnectEventInfo;-><init>(Ljava/lang/String;Ljava/lang/String;IZ)V

    const p2, 0x24004

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastNetworkGsmAuthRequestEvent(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .registers 7

    .line 492
    new-instance v0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;

    const/4 v1, 0x4

    invoke-direct {v0, p2, v1, p3, p4}, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;-><init>(IILjava/lang/String;[Ljava/lang/String;)V

    const p2, 0x24010

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastNetworkIdentityRequestEvent(Ljava/lang/String;ILjava/lang/String;)V
    .registers 10

    const v2, 0x2400f

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move-object v5, p3

    .line 465
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;IIILjava/lang/Object;)V

    return-void
.end method

.method public broadcastNetworkNotFoundEvent(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const v0, 0x2402f

    .line 662
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastNetworkUmtsAuthRequestEvent(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .registers 7

    .line 507
    new-instance v0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;

    const/4 v1, 0x5

    invoke-direct {v0, p2, v1, p3, p4}, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;-><init>(IILjava/lang/String;[Ljava/lang/String;)V

    const p2, 0x24010

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastPermanentIdReqDenied(Ljava/lang/String;ILjava/lang/String;)V
    .registers 10

    const v2, 0x2404e

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move-object v5, p3

    .line 689
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;IIILjava/lang/Object;)V

    return-void
.end method

.method public broadcastPnoScanResultEvent(Ljava/lang/String;)V
    .registers 3

    const v0, 0x24012

    .line 524
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;I)V

    return-void
.end method

.method public broadcastQosPolicyRequestEvent(Ljava/lang/String;ILjava/util/List;)V
    .registers 10

    const v2, 0x2404c

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move-object v5, p3

    .line 727
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;IIILjava/lang/Object;)V

    return-void
.end method

.method public broadcastQosPolicyResetEvent(Ljava/lang/String;)V
    .registers 3

    const v0, 0x2404b

    .line 714
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;I)V

    return-void
.end method

.method public broadcastScanFailedEvent(Ljava/lang/String;I)V
    .registers 4

    const v0, 0x24011

    .line 532
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;II)V

    return-void
.end method

.method public broadcastScanResultEvent(Ljava/lang/String;)V
    .registers 3

    const v0, 0x24005

    .line 516
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;I)V

    return-void
.end method

.method public broadcastSupplicantStateChangeEvent(Ljava/lang/String;ILandroid/net/wifi/WifiSsid;Ljava/lang/String;ILandroid/net/wifi/SupplicantState;)V
    .registers 13

    .line 640
    new-instance v0, Lcom/android/server/wifi/StateChangeResult;

    move v1, p2

    move-object v2, p3

    move-object v3, p4

    move v4, p5

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/StateChangeResult;-><init>(ILandroid/net/wifi/WifiSsid;Ljava/lang/String;ILandroid/net/wifi/SupplicantState;)V

    move-object p5, v0

    const p2, 0x24006

    const/4 p3, 0x0

    const/4 p4, 0x0

    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;IIILjava/lang/Object;)V

    return-void
.end method

.method public broadcastTargetBssidEvent(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    const/4 v3, 0x0

    const/4 v4, 0x0

    const v2, 0x2402e

    move-object v0, p0

    move-object v1, p1

    move-object v5, p2

    .line 582
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;IIILjava/lang/Object;)V

    return-void
.end method

.method public broadcastTransitionDisableEvent(Ljava/lang/String;II)V
    .registers 5

    const v0, 0x24048

    .line 478
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;III)V

    return-void
.end method

.method public broadcastWnmEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/WnmData;)V
    .registers 6

    .line 436
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiMonitor;->mVerboseLoggingEnabled:Z

    const-string v1, "WifiMonitor"

    if-eqz v0, :cond_1b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "WNM-Notification "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/WnmData;->getEventType()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    :cond_1b
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/WnmData;->getEventType()I

    move-result v0

    if-eqz v0, :cond_4b

    const/4 v2, 0x1

    if-eq v0, v2, :cond_44

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3d

    .line 451
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Broadcast request for an unknown WNM-notification "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 452
    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/WnmData;->getEventType()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 451
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_3d
    const v0, 0x2403f

    .line 447
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    :cond_44
    const v0, 0x2403e

    .line 443
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    :cond_4b
    const v0, 0x2403d

    .line 439
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public broadcastWpsFailEvent(Ljava/lang/String;II)V
    .registers 6

    const/4 v0, 0x1

    const v1, 0x24009

    if-eq p3, v0, :cond_29

    const/4 v0, 0x2

    if-eq p3, v0, :cond_24

    const/16 v0, 0xc

    if-eq p2, v0, :cond_1f

    const/16 v0, 0x12

    if-eq p2, v0, :cond_1a

    if-nez p3, :cond_14

    goto :goto_15

    :cond_14
    move p2, p3

    :goto_15
    const/4 p3, 0x0

    .line 378
    invoke-direct {p0, p1, v1, p3, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;III)V

    return-void

    :cond_1a
    const/4 p2, 0x6

    .line 366
    invoke-direct {p0, p1, v1, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;II)V

    return-void

    :cond_1f
    const/4 p2, 0x3

    .line 369
    invoke-direct {p0, p1, v1, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;II)V

    return-void

    :cond_24
    const/4 p2, 0x4

    .line 358
    invoke-direct {p0, p1, v1, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;II)V

    return-void

    :cond_29
    const/4 p2, 0x5

    .line 355
    invoke-direct {p0, p1, v1, p2}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;II)V

    return-void
.end method

.method public broadcastWpsOverlapEvent(Ljava/lang/String;)V
    .registers 3

    const v0, 0x2400a

    .line 397
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;I)V

    return-void
.end method

.method public broadcastWpsSuccessEvent(Ljava/lang/String;)V
    .registers 3

    const v0, 0x24008

    .line 388
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;I)V

    return-void
.end method

.method public broadcastWpsTimeoutEvent(Ljava/lang/String;)V
    .registers 3

    const v0, 0x2400b

    .line 406
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiMonitor;->sendMessage(Ljava/lang/String;I)V

    return-void
.end method

.method public declared-synchronized deregisterHandler(Ljava/lang/String;ILandroid/os/Handler;)V
    .registers 5

    monitor-enter p0

    .line 207
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/WifiMonitor;->mHandlerMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/SparseArray;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1c

    if-nez p1, :cond_d

    .line 209
    monitor-exit p0

    return-void

    .line 211
    :cond_d
    :try_start_d
    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_1c

    if-nez p1, :cond_17

    .line 213
    monitor-exit p0

    return-void

    .line 215
    :cond_17
    :try_start_17
    invoke-interface {p1, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1c

    .line 216
    monitor-exit p0

    return-void

    :catchall_1c
    move-exception p1

    :try_start_1d
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    throw p1
.end method

.method enableVerboseLogging(Z)V
    .registers 2

    .line 180
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMonitor;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getMonitoredIfaceNames()Ljava/util/List;
    .registers 5

    .line 264
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 265
    iget-object v1, p0, Lcom/android/server/wifi/WifiMonitor;->mMonitoringMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 266
    iget-object v3, p0, Lcom/android/server/wifi/WifiMonitor;->mMonitoringMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_f

    .line 267
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_2d
    return-object v0
.end method

.method public declared-synchronized registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V
    .registers 6

    monitor-enter p0

    .line 186
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/WifiMonitor;->mHandlerMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseArray;

    if-nez v0, :cond_18

    .line 188
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 189
    iget-object v1, p0, Lcom/android/server/wifi/WifiMonitor;->mHandlerMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    :catchall_16
    move-exception p1

    goto :goto_2d

    .line 191
    :cond_18
    :goto_18
    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_28

    .line 193
    new-instance p1, Landroid/util/ArraySet;

    invoke-direct {p1}, Landroid/util/ArraySet;-><init>()V

    .line 194
    invoke-virtual {v0, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 196
    :cond_28
    invoke-interface {p1, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_16

    .line 197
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

    .line 236
    iget-object p0, p0, Lcom/android/server/wifi/WifiMonitor;->mMonitoringMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public declared-synchronized startMonitoring(Ljava/lang/String;)V
    .registers 5

    const-string v0, "startMonitoring("

    monitor-enter p0

    .line 245
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiMonitor;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_20

    const-string v1, "WifiMonitor"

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

    goto :goto_26

    :cond_20
    :goto_20
    const/4 v0, 0x1

    .line 246
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiMonitor;->setMonitoring(Ljava/lang/String;Z)V
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_1e

    .line 247
    monitor-exit p0

    return-void

    :goto_26
    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_1e

    throw p1
.end method

.method public declared-synchronized stopMonitoring(Ljava/lang/String;)V
    .registers 5

    const-string v0, "stopMonitoring("

    monitor-enter p0

    .line 255
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiMonitor;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_20

    const-string v1, "WifiMonitor"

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

    goto :goto_2a

    :cond_20
    :goto_20
    const/4 v0, 0x1

    .line 256
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiMonitor;->setMonitoring(Ljava/lang/String;Z)V

    const/4 v0, 0x0

    .line 257
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiMonitor;->setMonitoring(Ljava/lang/String;Z)V
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_1e

    .line 258
    monitor-exit p0

    return-void

    :goto_2a
    :try_start_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_1e

    throw p1
.end method
