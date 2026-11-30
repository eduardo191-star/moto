.class public Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;
.super Ljava/lang/Object;
.source "UwbLogicalLinkGetParamsResponse.java"


# instance fields
.field private final mControlField:I

.field private final mLogicalLinkParams:[B

.field private final mStatus:I


# direct methods
.method public constructor <init>(II[B)V
    .registers 4

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p1, p0, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->mStatus:I

    .line 28
    iput-object p3, p0, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->mLogicalLinkParams:[B

    .line 29
    iput p2, p0, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->mControlField:I

    return-void
.end method


# virtual methods
.method public getControlField()I
    .registers 1

    .line 41
    iget p0, p0, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->mControlField:I

    return p0
.end method

.method public getLogicalLinkCreationParams()[B
    .registers 1

    .line 37
    iget-object p0, p0, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->mLogicalLinkParams:[B

    return-object p0
.end method

.method public getStatus()I
    .registers 1

    .line 33
    iget p0, p0, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->mStatus:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbLogicalLinkGetParamsResponse { Status = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "ControlField = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->mControlField:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", LogicalLinkParams = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;->mLogicalLinkParams:[B

    .line 49
    invoke-static {p0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
