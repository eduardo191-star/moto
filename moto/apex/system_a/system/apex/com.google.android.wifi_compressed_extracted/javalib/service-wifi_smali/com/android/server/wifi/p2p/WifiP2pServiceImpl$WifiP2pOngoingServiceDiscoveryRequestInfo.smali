.class Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;
.super Ljava/lang/Object;
.source "WifiP2pServiceImpl.java"


# instance fields
.field private mServiceDiscoveryType:I

.field private mSessionId:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 601
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 599
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mSessionId:Ljava/lang/String;

    const/4 v0, 0x0

    .line 600
    iput v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mServiceDiscoveryType:I

    return-void
.end method


# virtual methods
.method public getServiceDiscoveryType()I
    .registers 1

    .line 609
    iget p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mServiceDiscoveryType:I

    return p0
.end method

.method public getSessionId()Ljava/lang/String;
    .registers 1

    .line 605
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mSessionId:Ljava/lang/String;

    return-object p0
.end method

.method public getSessionIdInt()I
    .registers 1

    .line 618
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mSessionId:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public invalidate()V
    .registers 2

    const/4 v0, 0x0

    .line 627
    iput v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mServiceDiscoveryType:I

    .line 628
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mSessionId:Ljava/lang/String;

    return-void
.end method

.method public isValid()Z
    .registers 2

    .line 632
    iget v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mServiceDiscoveryType:I

    if-eqz v0, :cond_e

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mSessionId:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 635
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiP2pOngoingServiceDiscoveryRequestInfo:\n serviceDiscoveryType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 636
    iget v1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mServiceDiscoveryType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 637
    const-string v1, "\n sessionId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mSessionId:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 638
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public update(II)V
    .registers 3

    .line 622
    iput p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mServiceDiscoveryType:I

    .line 623
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mSessionId:Ljava/lang/String;

    return-void
.end method

.method public update(ILjava/lang/String;)V
    .registers 3

    .line 613
    iput p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mServiceDiscoveryType:I

    .line 614
    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$WifiP2pOngoingServiceDiscoveryRequestInfo;->mSessionId:Ljava/lang/String;

    return-void
.end method
