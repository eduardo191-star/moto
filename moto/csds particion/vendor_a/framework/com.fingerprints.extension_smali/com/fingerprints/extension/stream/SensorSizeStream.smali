.class public Lcom/fingerprints/extension/stream/SensorSizeStream;
.super Ljava/lang/Object;
.source "SensorSizeStream.java"


# instance fields
.field private height:I

.field private mStream:[B

.field private width:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/16 v0, 0x8

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->mStream:[B

    .line 20
    const/4 v0, 0x0

    iput v0, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->width:I

    .line 21
    iput v0, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->height:I

    .line 22
    return-void
.end method

.method public constructor <init>(II)V
    .registers 4
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/16 v0, 0x8

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->mStream:[B

    .line 25
    iput p1, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->width:I

    .line 26
    iput p2, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->height:I

    .line 27
    return-void
.end method


# virtual methods
.method public getStream()[B
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->mStream:[B

    return-object v0
.end method

.method public streamTo([B)I
    .registers 4
    .param p1, "s"    # [B

    .line 36
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v1

    iput v1, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->width:I

    .line 37
    const/4 v1, 0x4

    invoke-static {p1, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v1

    iput v1, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->height:I

    .line 38
    return v0
.end method

.method public toSensorSize([B)Lcom/fingerprints/extension/engineering/SensorSize;
    .registers 5
    .param p1, "s"    # [B

    .line 46
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 47
    .local v0, "w":I
    const/4 v1, 0x4

    invoke-static {p1, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v1

    .line 49
    .local v1, "h":I
    new-instance v2, Lcom/fingerprints/extension/engineering/SensorSize;

    invoke-direct {v2, v0, v1}, Lcom/fingerprints/extension/engineering/SensorSize;-><init>(II)V

    .line 50
    .local v2, "ss":Lcom/fingerprints/extension/engineering/SensorSize;
    return-object v2
.end method

.method public toStream()[B
    .registers 5

    .line 30
    iget v0, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->width:I

    invoke-static {v0}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->mStream:[B

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 31
    iget v0, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->height:I

    invoke-static {v0}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->mStream:[B

    invoke-static {v0, v2, v1, v3, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 32
    iget-object v0, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->mStream:[B

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SensorSizeStream{width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/stream/SensorSizeStream;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
