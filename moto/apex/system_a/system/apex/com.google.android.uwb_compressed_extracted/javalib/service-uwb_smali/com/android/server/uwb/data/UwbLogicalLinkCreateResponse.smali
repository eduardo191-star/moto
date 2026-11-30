.class public Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;
.super Ljava/lang/Object;
.source "UwbLogicalLinkCreateResponse.java"


# instance fields
.field private final mLogicalLinkConnectId:I

.field private final mStatus:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput p1, p0, Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;->mStatus:I

    .line 29
    iput p2, p0, Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;->mLogicalLinkConnectId:I

    return-void
.end method


# virtual methods
.method public getLogicalLinkConnectId()I
    .registers 1

    .line 37
    iget p0, p0, Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;->mLogicalLinkConnectId:I

    return p0
.end method

.method public getStatus()I
    .registers 1

    .line 33
    iget p0, p0, Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;->mStatus:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbLogicalLinkCreateResponse {  status = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " LogicalLinkConnectId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;->mLogicalLinkConnectId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "] }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
