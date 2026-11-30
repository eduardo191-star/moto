.class public Lcom/fingerprints/extension/stream/AuthInputDataStream;
.super Ljava/lang/Object;
.source "AuthInputDataStream.java"


# instance fields
.field private input1:[B

.field private input1Size:I

.field private input2:[B

.field private input2Size:I

.field private mStream:[B

.field private nameApp:Ljava/lang/String;

.field private nameAppSize:I


# direct methods
.method public constructor <init>([B[BLjava/lang/String;)V
    .registers 10
    .param p1, "input1"    # [B
    .param p2, "input2"    # [B
    .param p3, "nameApp"    # Ljava/lang/String;

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/4 v0, 0x0

    .line 26
    .local v0, "offset":I
    array-length v1, p1

    iput v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input1Size:I

    .line 27
    array-length v1, p2

    iput v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2Size:I

    .line 28
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    iput v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->nameAppSize:I

    .line 29
    iput-object p1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input1:[B

    .line 30
    iput-object p2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2:[B

    .line 31
    iput-object p3, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->nameApp:Ljava/lang/String;

    .line 33
    iget v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input1Size:I

    add-int/lit8 v3, v2, 0xc

    iget v4, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2Size:I

    add-int/2addr v3, v4

    add-int/2addr v3, v1

    new-array v1, v3, [B

    iput-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    .line 34
    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v1

    iget-object v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-static {v1, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 35
    iget v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2Size:I

    invoke-static {v1}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v1

    iget-object v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    add-int/2addr v0, v4

    invoke-static {v1, v3, v2, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 36
    iget v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->nameAppSize:I

    invoke-static {v1}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v1

    iget-object v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    add-int/2addr v0, v4

    invoke-static {v1, v3, v2, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 38
    iget-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    add-int/2addr v0, v4

    iget v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input1Size:I

    invoke-static {p1, v3, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 39
    iget-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    iget v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input1Size:I

    add-int/2addr v2, v0

    move v0, v2

    iget v4, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2Size:I

    invoke-static {p2, v3, v1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 40
    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    iget-object v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    iget v4, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2Size:I

    add-int/2addr v4, v0

    move v0, v4

    iget v5, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->nameAppSize:I

    invoke-static {v1, v3, v2, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 41
    return-void
.end method


# virtual methods
.method public streamTo([B)I
    .registers 8
    .param p1, "s"    # [B

    .line 48
    const/4 v0, 0x0

    .line 49
    .local v0, "offset":I
    iget-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    iget v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input1Size:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-static {v1, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 50
    iget-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    add-int/2addr v0, v4

    iget v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2Size:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    invoke-static {v1, v0, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 51
    iget-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    add-int/2addr v0, v4

    iget v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->nameAppSize:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    invoke-static {v1, v0, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 52
    iget-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    add-int/2addr v0, v4

    iget-object v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input1:[B

    iget v4, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input1Size:I

    invoke-static {v1, v0, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 53
    iget-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    iget v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input1Size:I

    add-int/2addr v2, v0

    move v0, v2

    iget-object v4, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2:[B

    iget v5, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2Size:I

    invoke-static {v1, v2, v4, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 54
    iget-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    iget v2, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2Size:I

    add-int/2addr v2, v0

    move v0, v2

    iget-object v4, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->nameApp:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    iget v5, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->nameAppSize:I

    invoke-static {v1, v2, v4, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 55
    return v3
.end method

.method public toStream()[B
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->mStream:[B

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AuthInputDataStream{input1Size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input1Size:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", input2Size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2Size:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", nameAppSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->nameAppSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", input1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input1:[B

    .line 64
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", input2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->input2:[B

    .line 65
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", nameApp=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/stream/AuthInputDataStream;->nameApp:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 60
    return-object v0
.end method
