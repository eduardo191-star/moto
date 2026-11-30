.class public Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHal.java"


# instance fields
.field public final policyId:I

.field public final statusCode:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 763
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 764
    iput p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->policyId:I

    .line 765
    iput p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->statusCode:I

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 770
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{policyId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->policyId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", statusCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->statusCode:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
