.class public Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;
.super Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "VerifyData"
.end annotation


# static fields
.field public static final IDENTIFY_STATE_ATTEMPTED:I = 0x2

.field public static final IDENTIFY_STATE_END:I = 0xff

.field public static final IDENTIFY_STATE_RETRY:I = 0x1

.field public static final IDENTIFY_STATE_START:I

.field public static final USER_ID_MATCH_FAILED:I


# instance fields
.field private final mCoverage:I

.field private final mIdentifyResult:Lcom/fingerprints/extension/util/FpcError;

.field private final mIdentifyState:I

.field private final mQuality:I

.field private final mUserId:I

.field final synthetic this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;


# direct methods
.method private constructor <init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;)V
    .registers 5
    .param p1, "this$0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .param p2, "imageCaptureDataStream"    # Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    .line 259
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    .line 260
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V

    .line 261
    new-instance v0, Lcom/fingerprints/extension/util/FpcError;

    iget v1, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->identifyResult:I

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/FpcError;-><init>(I)V

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mIdentifyResult:Lcom/fingerprints/extension/util/FpcError;

    .line 262
    iget v0, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->identifyState:I

    iput v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mIdentifyState:I

    .line 263
    iget v0, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->userId:I

    iput v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mUserId:I

    .line 264
    iget v0, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->coverage:I

    iput v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mCoverage:I

    .line 265
    iget v0, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->quality:I

    iput v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mQuality:I

    .line 266
    return-void
.end method

.method synthetic constructor <init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V
    .registers 4
    .param p1, "x0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .param p2, "x1"    # Lcom/fingerprints/extension/stream/ImageCaptureDataStream;
    .param p3, "x2"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;

    .line 247
    invoke-direct {p0, p1, p2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;)V

    return-void
.end method


# virtual methods
.method public getCoverage()I
    .registers 2

    .line 277
    iget v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mCoverage:I

    return v0
.end method

.method public getError()Lcom/fingerprints/extension/util/FpcError;
    .registers 3

    .line 303
    invoke-super {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->getError()Lcom/fingerprints/extension/util/FpcError;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fingerprints/extension/util/FpcError;->getExternalEnum()Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v0

    sget-object v1, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_ERROR_NONE:Lcom/fingerprints/extension/util/FpcError$Error;

    if-eq v0, v1, :cond_11

    .line 304
    invoke-super {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->getError()Lcom/fingerprints/extension/util/FpcError;

    move-result-object v0

    return-object v0

    .line 306
    :cond_11
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mIdentifyResult:Lcom/fingerprints/extension/util/FpcError;

    return-object v0
.end method

.method public getIdentifyResult()Lcom/fingerprints/extension/util/FpcError;
    .registers 2

    .line 269
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mIdentifyResult:Lcom/fingerprints/extension/util/FpcError;

    return-object v0
.end method

.method public getIdentifyState()I
    .registers 2

    .line 288
    iget v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mIdentifyState:I

    return v0
.end method

.method public getQuality()I
    .registers 2

    .line 273
    iget v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mQuality:I

    return v0
.end method

.method public getUserId()I
    .registers 2

    .line 281
    iget v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mUserId:I

    return v0
.end method

.method public isIdentified()Z
    .registers 2

    .line 295
    invoke-virtual {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->isImageCaptured()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;->mIdentifyResult:Lcom/fingerprints/extension/util/FpcError;

    invoke-virtual {v0}, Lcom/fingerprints/extension/util/FpcError;->isError()Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method
