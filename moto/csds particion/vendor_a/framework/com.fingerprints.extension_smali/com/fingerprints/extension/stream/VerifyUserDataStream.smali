.class public Lcom/fingerprints/extension/stream/VerifyUserDataStream;
.super Ljava/lang/Object;
.source "VerifyUserDataStream.java"


# instance fields
.field public encapsulatedResult:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field

.field public entityId:J

.field public fingerId:I

.field public mStream:[B

.field public result:I

.field public sizeResultBlob:I

.field public userId:J


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->encapsulatedResult:Ljava/util/ArrayList;

    .line 27
    return-void
.end method


# virtual methods
.method public streamTo([B)I
    .registers 7
    .param p1, "s"    # [B

    .line 30
    const/4 v0, 0x0

    .line 31
    .local v0, "offset":I
    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->result:I

    .line 32
    add-int/lit8 v0, v0, 0x4

    invoke-static {p1, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toLong([BI)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->userId:J

    .line 33
    add-int/lit8 v0, v0, 0x8

    invoke-static {p1, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toLong([BI)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->entityId:J

    .line 34
    add-int/lit8 v0, v0, 0x8

    invoke-static {p1, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->sizeResultBlob:I

    .line 35
    add-int/lit8 v0, v0, 0x4

    invoke-static {p1, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->fingerId:I

    .line 37
    iget v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->sizeResultBlob:I

    new-array v3, v2, [B

    .line 38
    .local v3, "temp":[B
    add-int/lit8 v0, v0, 0x4

    invoke-static {p1, v0, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 40
    iget-object v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->encapsulatedResult:Ljava/util/ArrayList;

    invoke-static {v3}, Lcom/fingerprints/extension/util/ArrayUtils;->toArrayList([B)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 41
    return v1
.end method

.method public toStream()[B
    .registers 8

    .line 45
    iget v0, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->sizeResultBlob:I

    add-int/lit8 v0, v0, 0x1c

    .line 46
    .local v0, "length":I
    const/4 v1, 0x0

    .line 48
    .local v1, "offset":I
    new-array v2, v0, [B

    iput-object v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->mStream:[B

    .line 50
    iget v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->result:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->mStream:[B

    const/4 v4, 0x0

    const/4 v5, 0x4

    invoke-static {v2, v4, v3, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 51
    iget-wide v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->userId:J

    invoke-static {v2, v3}, Lcom/fingerprints/extension/util/BytesUtil;->longToBytes(J)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->mStream:[B

    add-int/2addr v1, v5

    const/16 v6, 0x8

    invoke-static {v2, v4, v3, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 52
    iget-wide v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->entityId:J

    invoke-static {v2, v3}, Lcom/fingerprints/extension/util/BytesUtil;->longToBytes(J)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->mStream:[B

    add-int/2addr v1, v6

    invoke-static {v2, v4, v3, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 53
    iget v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->sizeResultBlob:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->mStream:[B

    add-int/2addr v1, v6

    invoke-static {v2, v4, v3, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 54
    iget v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->fingerId:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->mStream:[B

    add-int/2addr v1, v5

    invoke-static {v2, v4, v3, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 55
    iget-object v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->encapsulatedResult:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->mStream:[B

    add-int/2addr v1, v5

    iget v5, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->sizeResultBlob:I

    invoke-static {v2, v4, v3, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 57
    iget-object v2, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->mStream:[B

    return-object v2
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VerifyUserDataStream{result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->result:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", userId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->userId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", entityId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->entityId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sizeResultBlob="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->sizeResultBlob:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fingerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->fingerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", encapsulatedResult="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/stream/VerifyUserDataStream;->encapsulatedResult:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
