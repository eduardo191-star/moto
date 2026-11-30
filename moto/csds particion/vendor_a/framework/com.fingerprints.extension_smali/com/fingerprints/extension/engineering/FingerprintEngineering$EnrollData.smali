.class public Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;
.super Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EnrollData"
.end annotation


# instance fields
.field private final mEnrollResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;

.field private final mRemaining:I

.field private final mUserId:I

.field final synthetic this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;


# direct methods
.method private constructor <init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;)V
    .registers 5
    .param p1, "this$0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .param p2, "imageCaptureDataStream"    # Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    .line 201
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    .line 202
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V

    .line 203
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;

    iget v1, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->enrollResult:I

    invoke-direct {v0, p1, v1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;I)V

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->mEnrollResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;

    .line 204
    iget v0, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->userId:I

    iput v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->mUserId:I

    .line 205
    iget v0, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->remainingSamples:I

    iput v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->mRemaining:I

    .line 206
    return-void
.end method

.method synthetic constructor <init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V
    .registers 4
    .param p1, "x0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .param p2, "x1"    # Lcom/fingerprints/extension/stream/ImageCaptureDataStream;
    .param p3, "x2"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;

    .line 196
    invoke-direct {p0, p1, p2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;)V

    return-void
.end method


# virtual methods
.method public getEnrollResult()Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;
    .registers 2

    .line 217
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->mEnrollResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;

    return-object v0
.end method

.method public getError()Lcom/fingerprints/extension/util/FpcError;
    .registers 2

    .line 239
    invoke-virtual {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->isImageCaptured()Z

    move-result v0

    if-nez v0, :cond_b

    .line 240
    invoke-super {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->getError()Lcom/fingerprints/extension/util/FpcError;

    move-result-object v0

    return-object v0

    .line 242
    :cond_b
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->mEnrollResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;

    return-object v0
.end method

.method public getRemaining()I
    .registers 2

    .line 209
    iget v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->mRemaining:I

    return v0
.end method

.method public getUserId()I
    .registers 2

    .line 213
    iget v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->mUserId:I

    return v0
.end method

.method public isAccepted()Z
    .registers 2

    .line 224
    invoke-virtual {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->getCaptureResult()Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;->isImageCaptured()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->mEnrollResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;

    invoke-virtual {v0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;->isAccepted()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method public isError()Z
    .registers 2

    .line 231
    invoke-virtual {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;->getError()Lcom/fingerprints/extension/util/FpcError;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fingerprints/extension/util/FpcError;->isError()Z

    move-result v0

    return v0
.end method
