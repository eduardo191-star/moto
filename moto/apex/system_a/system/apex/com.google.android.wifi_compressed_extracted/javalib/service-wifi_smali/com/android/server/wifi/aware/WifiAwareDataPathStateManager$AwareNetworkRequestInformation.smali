.class public Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;
.super Ljava/lang/Object;
.source "WifiAwareDataPathStateManager.java"


# instance fields
.field public equivalentRequests:Ljava/util/Set;

.field public interfaceName:Ljava/lang/String;

.field public ndpInfos:Landroid/util/SparseArray;

.field public networkAgent:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;

.field public networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

.field public packageName:Ljava/lang/String;

.field public pubSubId:I

.field public specifiedPeerDiscoveryMac:[B

.field public specifiedPeerInstanceId:I

.field public startValidationTimestamp:J

.field public state:I

.field public uid:I


# direct methods
.method public static synthetic $r8$lambda$NoXx6Ac1X4yKJwiUPwPH2qZykF4(I)[Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;
    .registers 1

    .line 1502
    new-array p0, p0, [Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    return-object p0
.end method

.method public constructor <init>()V
    .registers 3

    .line 1447
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1460
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->pubSubId:I

    .line 1461
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerInstanceId:I

    const/4 v0, 0x0

    .line 1462
    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    const-wide/16 v0, 0x0

    .line 1464
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->startValidationTimestamp:J

    .line 1465
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    .line 1473
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->equivalentRequests:Ljava/util/Set;

    return-void
.end method

.method private getNetworkCapabilities()Landroid/net/NetworkCapabilities;
    .registers 6

    .line 1497
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$sfgetsNetworkCapabilitiesFilter()Landroid/net/NetworkCapabilities;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    .line 1499
    new-instance v1, Landroid/net/wifi/aware/WifiAwareAgentNetworkSpecifier;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->equivalentRequests:Ljava/util/Set;

    .line 1500
    invoke-interface {v2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation$$ExternalSyntheticLambda0;-><init>()V

    .line 1501
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation$$ExternalSyntheticLambda1;-><init>()V

    .line 1502
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    invoke-direct {v1, v2}, Landroid/net/wifi/aware/WifiAwareAgentNetworkSpecifier;-><init>([Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;)V

    .line 1499
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    .line 1504
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-nez v1, :cond_54

    .line 1505
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Number of NDPs is 0 when Network agent is created?! AwareNetworkRequestInformation"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "WifiAwareDataPathStMgr"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1507
    new-instance p0, Landroid/net/wifi/aware/WifiAwareNetworkInfo;

    invoke-direct {p0}, Landroid/net/wifi/aware/WifiAwareNetworkInfo;-><init>()V

    invoke-virtual {v0, p0}, Landroid/net/NetworkCapabilities$Builder;->setTransportInfo(Landroid/net/TransportInfo;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0

    .line 1509
    :cond_54
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    iget-object v1, v1, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6:Ljava/net/Inet6Address;

    if-eqz v1, :cond_79

    .line 1510
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {p0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;

    .line 1511
    new-instance v1, Landroid/net/wifi/aware/WifiAwareNetworkInfo;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerIpv6:Ljava/net/Inet6Address;

    iget v3, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerPort:I

    iget v4, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->peerTransportProtocol:I

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NdpInfo;->channelInfos:Ljava/util/List;

    invoke-direct {v1, v2, v3, v4, p0}, Landroid/net/wifi/aware/WifiAwareNetworkInfo;-><init>(Ljava/net/Inet6Address;IILjava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setTransportInfo(Landroid/net/TransportInfo;)Landroid/net/NetworkCapabilities$Builder;

    .line 1515
    :cond_79
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0
.end method

.method static processNetworkSpecifier(Landroid/net/NetworkRequest;Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Z)Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;
    .registers 15

    .line 1534
    iget-object p4, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->peerMac:[B

    .line 1536
    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$sfgetsVdbg()Z

    move-result v0

    const-string v1, "WifiAwareDataPathStMgr"

    const-string v2, "processNetworkSpecifier: networkSpecifier="

    if-eqz v0, :cond_1b

    .line 1537
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1541
    :cond_1b
    iget v0, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->type:I

    const/4 v3, 0x0

    if-ltz v0, :cond_26f

    iget v0, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->type:I

    const/4 v4, 0x3

    if-le v0, v4, :cond_27

    goto/16 :goto_26f

    .line 1549
    :cond_27
    iget v0, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    const/4 v4, 0x1

    if-eqz v0, :cond_45

    iget v0, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    if-eq v0, v4, :cond_45

    .line 1551
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " -- invalid \'role\' value"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1556
    :cond_45
    iget v0, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    const/4 v5, 0x2

    if-nez v0, :cond_67

    iget v0, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->type:I

    if-eqz v0, :cond_67

    iget v0, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->type:I

    if-eq v0, v5, :cond_67

    .line 1559
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " -- invalid \'type\' value for INITIATOR (only IB and OOB are permitted)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1566
    :cond_67
    iget v0, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->clientId:I

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getClient(I)Lcom/android/server/wifi/aware/WifiAwareClientState;

    move-result-object v0

    if-nez v0, :cond_89

    .line 1568
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " -- not client with this id -- clientId="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->clientId:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1572
    :cond_89
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v6

    .line 1573
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object v7

    .line 1577
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v8

    if-nez v8, :cond_c2

    if-nez p5, :cond_c2

    .line 1579
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getCallingPackage()Ljava/lang/String;

    move-result-object p5

    const/16 v8, 0x1c

    .line 1578
    invoke-virtual {p3, p5, v8, v6}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isTargetSdkLessThan(Ljava/lang/String;II)Z

    move-result p3

    if-nez p3, :cond_c2

    .line 1580
    iget p3, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->type:I

    if-eqz p3, :cond_c2

    iget p3, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->type:I

    if-eq p3, v5, :cond_c2

    .line 1582
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " -- no ANY specifications allowed for this API level"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1589
    :cond_c2
    iget p3, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->port:I

    if-ltz p3, :cond_25a

    iget p3, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->transportProtocol:I

    const/4 p5, -0x1

    if-ge p3, p5, :cond_cd

    goto/16 :goto_25a

    .line 1594
    :cond_cd
    iget p3, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->port:I

    if-nez p3, :cond_d5

    iget p3, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->transportProtocol:I

    if-eq p3, p5, :cond_100

    .line 1595
    :cond_d5
    iget p3, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    if-eq p3, v4, :cond_ee

    .line 1596
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " -- port/transportProtocol can only be specified on responder"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1600
    :cond_ee
    invoke-virtual {p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->getWifiAwareDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object p3

    if-eqz p3, :cond_245

    .line 1601
    invoke-virtual {p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->getWifiAwareDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->isValid()Z

    move-result p3

    if-nez p3, :cond_100

    goto/16 :goto_245

    .line 1609
    :cond_100
    iget p3, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->type:I

    if-eqz p3, :cond_108

    iget p3, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->type:I

    if-ne p3, v4, :cond_1b7

    .line 1611
    :cond_108
    iget p3, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->sessionId:I

    invoke-virtual {v0, p3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    move-result-object p3

    if-nez p3, :cond_12a

    .line 1613
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " -- no session with this id -- sessionId="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->sessionId:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1619
    :cond_12a
    invoke-virtual {p3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isPublishSession()Z

    move-result p5

    if-eqz p5, :cond_134

    iget p5, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    if-ne p5, v4, :cond_13e

    .line 1621
    :cond_134
    invoke-virtual {p3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isPublishSession()Z

    move-result p5

    if-nez p5, :cond_153

    iget p5, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->role:I

    if-eqz p5, :cond_153

    .line 1623
    :cond_13e
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " -- invalid role for session type"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1628
    :cond_153
    iget p5, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->type:I

    if-nez p5, :cond_1b7

    .line 1629
    invoke-virtual {p3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPubSubId()I

    move-result p4

    .line 1630
    iget p5, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->peerId:I

    invoke-virtual {p3, p5}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerInfo(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    move-result-object p3

    if-nez p3, :cond_17d

    .line 1633
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " -- no peer info associated with this peer id -- peerId="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->peerId:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1638
    :cond_17d
    iget p5, p3, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mInstanceId:I

    .line 1640
    :try_start_17f
    iget-object p3, p3, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    if-eqz p3, :cond_18a

    .line 1641
    array-length v0, p3

    const/4 v4, 0x6

    if-eq v0, v4, :cond_1bb

    goto :goto_18a

    :catch_188
    move-exception p0

    goto :goto_19f

    .line 1642
    :cond_18a
    :goto_18a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " -- invalid peer MAC address"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_17f .. :try_end_19e} :catch_188

    return-object v3

    .line 1647
    :goto_19f
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " -- invalid peer MAC address -- e="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    :cond_1b7
    const/4 p3, 0x0

    move p5, p3

    move-object p3, p4

    move p4, p5

    .line 1655
    :cond_1bb
    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getRequestorUid()I

    move-result v0

    if-ne v0, v6, :cond_221

    .line 1656
    invoke-virtual {p0}, Landroid/net/NetworkRequest;->getRequestorPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1cc

    goto :goto_221

    .line 1664
    :cond_1cc
    invoke-virtual {p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->getWifiAwareDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object v0

    if-eqz v0, :cond_206

    .line 1665
    invoke-virtual {p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->getWifiAwareDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1ed

    .line 1666
    invoke-virtual {p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCapabilities()Lcom/android/server/wifi/aware/Capabilities;

    move-result-object p2

    iget p2, p2, Lcom/android/server/wifi/aware/Capabilities;->supportedDataPathCipherSuites:I

    .line 1667
    invoke-virtual {p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->getWifiAwareDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->getCipherSuite()I

    move-result v0

    and-int/2addr p2, v0

    if-nez p2, :cond_206

    .line 1668
    :cond_1ed
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -- invalid security config: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1674
    :cond_206
    new-instance p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    invoke-direct {p2}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;-><init>()V

    const/16 v0, 0x64

    .line 1675
    iput v0, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    .line 1676
    iput v6, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->uid:I

    .line 1677
    iput-object v7, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->packageName:Ljava/lang/String;

    .line 1678
    iput p4, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->pubSubId:I

    .line 1679
    iput p5, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerInstanceId:I

    .line 1680
    iput-object p3, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    .line 1681
    iput-object p1, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 1682
    iget-object p1, p2, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->equivalentRequests:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p2

    .line 1657
    :cond_221
    :goto_221
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -- UID or package name mismatch to clientId\'s uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", packageName="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1602
    :cond_245
    :goto_245
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " -- port/transportProtocol can only be specified on secure ndp"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1590
    :cond_25a
    :goto_25a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " -- invalid port/transportProtocol"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1543
    :cond_26f
    :goto_26f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", invalid \'type\' value"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3
.end method


# virtual methods
.method getCanonicalDescriptor()Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;
    .registers 4

    .line 1522
    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    iget v2, v2, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->sessionId:I

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    .line 1524
    invoke-virtual {p0}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->getWifiAwareDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$CanonicalConnectionInfo;-><init>([BILandroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)V

    return-object v0
.end method

.method removeSupportForRequest(Landroid/net/NetworkRequest;)V
    .registers 4

    .line 1488
    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$sfgetsVdbg()Z

    move-result v0

    if-eqz v0, :cond_19

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeSupportForRequest: ns="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareDataPathStMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1489
    :cond_19
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->equivalentRequests:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1689
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AwareNetworkRequestInformation: state="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1690
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ns="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", uid="

    .line 1691
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->uid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", packageName="

    .line 1692
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", interfaceName="

    .line 1693
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", pubSubId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->pubSubId:I

    .line 1694
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", specifiedPeerInstanceId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerInstanceId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", specifiedPeerDiscoveryMac="

    .line 1695
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1696
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->specifiedPeerDiscoveryMac:[B

    if-nez v1, :cond_54

    const-string v1, ""

    goto :goto_5c

    .line 1697
    :cond_54
    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v1

    .line 1695
    :goto_5c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", equivalentSpecifiers=["

    .line 1698
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1699
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->equivalentRequests:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_83

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkRequest;

    .line 1700
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6a

    .line 1702
    :cond_83
    const-string v1, "], NdpInfos["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 1704
    :goto_89
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_aa

    .line 1705
    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->ndpInfos:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_89

    .line 1707
    :cond_aa
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1708
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method updateToSupportNewRequest(Landroid/net/NetworkRequest;)V
    .registers 5

    .line 1476
    invoke-static {}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->-$$Nest$sfgetsVdbg()Z

    move-result v0

    const-string v1, "WifiAwareDataPathStMgr"

    if-eqz v0, :cond_19

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "updateToSupportNewRequest: ns="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1477
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->equivalentRequests:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_38

    iget p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 v0, 0x65

    if-ne p1, v0, :cond_38

    .line 1478
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkAgent:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$WifiAwareNetworkAgent;

    if-nez p1, :cond_31

    .line 1479
    const-string p0, "updateToSupportNewRequest: null agent in CONFIRMED state!?"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1483
    :cond_31
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/NetworkAgent;->sendNetworkCapabilities(Landroid/net/NetworkCapabilities;)V

    :cond_38
    return-void
.end method
