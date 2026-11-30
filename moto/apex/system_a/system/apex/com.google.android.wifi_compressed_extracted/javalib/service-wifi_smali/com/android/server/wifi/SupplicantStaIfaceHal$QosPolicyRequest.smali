.class public Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHal.java"


# instance fields
.field public final classifierParams:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;

.field public final dscp:B

.field public final policyId:B

.field public final requestType:I


# direct methods
.method public constructor <init>(BIBLcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;)V
    .registers 5

    .line 685
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 686
    iput-byte p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->policyId:B

    .line 687
    iput-byte p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->dscp:B

    .line 688
    iput p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->requestType:I

    .line 689
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->classifierParams:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;

    return-void
.end method


# virtual methods
.method public isAddRequest()Z
    .registers 1

    .line 693
    iget p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->requestType:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public isRemoveRequest()Z
    .registers 2

    .line 697
    iget p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->requestType:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    return v0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 702
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "policyId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->policyId:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isAddRequest: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->isAddRequest()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isRemoveRequest: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 703
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->isRemoveRequest()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", dscp: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->dscp:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", classifierParams: {"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->classifierParams:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
