.class abstract Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;
.super Ljava/lang/Object;
.source "SupplicantP2pIfaceHalHidlImpl.java"


# instance fields
.field private mMethodName:Ljava/lang/String;

.field private mStatus:Ljava/lang/Object;

.field private mValue:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 2795
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2796
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mMethodName:Ljava/lang/String;

    const/4 p1, 0x0

    .line 2797
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mStatus:Ljava/lang/Object;

    .line 2798
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mValue:Ljava/lang/Object;

    .line 2799
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "entering "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mMethodName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected getCode(Ljava/lang/Object;)I
    .registers 2

    .line 2834
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    .line 2835
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    return p0
.end method

.method protected getDebugMessage(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    .line 2839
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    .line 2840
    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->debugMessage:Ljava/lang/String;

    return-object p0
.end method

.method public getResult()Ljava/lang/Object;
    .registers 2

    .line 2830
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mValue:Ljava/lang/Object;

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method

.method public isSuccess()Z
    .registers 2

    .line 2824
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mStatus:Ljava/lang/Object;

    if-eqz v0, :cond_15

    .line 2825
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getCode(Ljava/lang/Object;)I

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mStatus:Ljava/lang/Object;

    .line 2826
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getCode(Ljava/lang/Object;)I

    move-result p0

    const/4 v0, 0x5

    if-ne p0, v0, :cond_15

    :cond_13
    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public setResult(Ljava/lang/Object;)V
    .registers 5

    .line 2817
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mMethodName:Ljava/lang/String;

    if-nez p1, :cond_19

    .line 2815
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " failed: no status code returned."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->logw(Ljava/lang/String;)V

    goto :goto_24

    .line 2817
    :cond_19
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getDebugMessage(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->logCompletion(Ljava/lang/String;ILjava/lang/String;)V

    .line 2819
    :goto_24
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "leaving "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mMethodName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    .line 2820
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mStatus:Ljava/lang/Object;

    return-void
.end method

.method public setResult(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    .line 2806
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mMethodName:Ljava/lang/String;

    if-nez p1, :cond_19

    .line 2804
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " failed: no status code returned."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->logw(Ljava/lang/String;)V

    goto :goto_24

    .line 2806
    :cond_19
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->getDebugMessage(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->logCompletion(Ljava/lang/String;ILjava/lang/String;)V

    .line 2808
    :goto_24
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "leaving "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mMethodName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " with result = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    .line 2809
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mStatus:Ljava/lang/Object;

    .line 2810
    iput-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl$SupplicantResultBase;->mValue:Ljava/lang/Object;

    return-void
.end method
