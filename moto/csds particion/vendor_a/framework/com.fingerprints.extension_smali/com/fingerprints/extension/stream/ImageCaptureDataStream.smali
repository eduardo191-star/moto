.class public Lcom/fingerprints/extension/stream/ImageCaptureDataStream;
.super Ljava/lang/Object;
.source "ImageCaptureDataStream.java"


# instance fields
.field public cacResult:I

.field public captureResult:I

.field public coverage:I

.field public enhancedImage:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field

.field public enrollResult:I

.field public identifyResult:I

.field public identifyState:I

.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field private mStream:[B

.field public mode:I

.field public quality:I

.field public rawImage:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field

.field public remainingSamples:I

.field public templateUpdateResult:I

.field public userId:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 31
    const/16 v0, 0x2c

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->rawImage:Ljava/util/ArrayList;

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->enhancedImage:Ljava/util/ArrayList;

    .line 36
    return-void
.end method


# virtual methods
.method public getStream()[B
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    return-object v0
.end method

.method public print()V
    .registers 4

    .line 75
    iget-object v0, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " captureResult:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->captureResult:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " identifyResult:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->identifyResult:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " identifyState:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->identifyState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " templateUpdateResult:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->templateUpdateResult:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " enrollResult:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->enrollResult:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cacResult:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->cacResult:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " userId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->userId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " remainingSamples:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->remainingSamples:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " coverage:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->coverage:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " quality:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->quality:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 88
    return-void
.end method

.method public streamTo([B)I
    .registers 5
    .param p1, "bytes"    # [B

    .line 43
    const/4 v0, 0x0

    .local v0, "i":I
    const/4 v1, 0x4

    .line 44
    .local v1, "gap":I
    invoke-static {p1, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mode:I

    .line 45
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->captureResult:I

    .line 46
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->identifyResult:I

    .line 47
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->identifyState:I

    .line 48
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->templateUpdateResult:I

    .line 49
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->enrollResult:I

    .line 50
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->cacResult:I

    .line 51
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->userId:I

    .line 52
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->remainingSamples:I

    .line 53
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->coverage:I

    .line 54
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->quality:I

    .line 55
    const/4 v2, 0x0

    return v2
.end method

.method public toStream()[B
    .registers 7

    .line 59
    const/4 v0, 0x0

    .local v0, "i":I
    const/4 v1, 0x4

    .line 60
    .local v1, "gap":I
    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mode:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    const/4 v4, 0x0

    invoke-static {v2, v4, v3, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 61
    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->captureResult:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    add-int v5, v0, v1

    move v0, v5

    invoke-static {v2, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 62
    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->identifyResult:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    add-int v5, v0, v1

    move v0, v5

    invoke-static {v2, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 63
    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->identifyState:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    add-int v5, v0, v1

    move v0, v5

    invoke-static {v2, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 64
    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->templateUpdateResult:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    add-int v5, v0, v1

    move v0, v5

    invoke-static {v2, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 65
    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->enrollResult:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    add-int v5, v0, v1

    move v0, v5

    invoke-static {v2, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 66
    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->cacResult:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    add-int v5, v0, v1

    move v0, v5

    invoke-static {v2, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 67
    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->userId:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    add-int v5, v0, v1

    move v0, v5

    invoke-static {v2, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 68
    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->remainingSamples:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    add-int v5, v0, v1

    move v0, v5

    invoke-static {v2, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 69
    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->coverage:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    add-int v5, v0, v1

    move v0, v5

    invoke-static {v2, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 70
    iget v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->quality:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    add-int v5, v0, v1

    move v0, v5

    invoke-static {v2, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 71
    iget-object v2, p0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mStream:[B

    return-object v2
.end method
