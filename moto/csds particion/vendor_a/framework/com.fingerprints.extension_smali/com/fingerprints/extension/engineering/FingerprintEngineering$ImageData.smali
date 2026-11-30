.class public abstract Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;
.super Ljava/lang/Object;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "ImageData"
.end annotation


# instance fields
.field private final mCaptureResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;

.field private final mEnhancedImage:Lcom/fingerprints/extension/engineering/SensorImage;

.field private final mRawImage:Lcom/fingerprints/extension/engineering/SensorImage;

.field final synthetic this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;


# direct methods
.method public constructor <init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;II[B[B)V
    .registers 10
    .param p1, "this$0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .param p2, "captureResult"    # I
    .param p3, "cacResult"    # I
    .param p4, "rawImage"    # [B
    .param p5, "enhancedImage"    # [B

    .line 155
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;

    invoke-direct {v0, p1, p2, p3}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;II)V

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->mCaptureResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;

    .line 157
    new-instance v0, Lcom/fingerprints/extension/engineering/SensorImage;

    # getter for: Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mBitsPerPixel:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;
    invoke-static {p1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->access$000(Lcom/fingerprints/extension/engineering/FingerprintEngineering;)Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    move-result-object v1

    # getter for: Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mSensorSize:Lcom/fingerprints/extension/engineering/SensorSize;
    invoke-static {p1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->access$100(Lcom/fingerprints/extension/engineering/FingerprintEngineering;)Lcom/fingerprints/extension/engineering/SensorSize;

    move-result-object v2

    iget v2, v2, Lcom/fingerprints/extension/engineering/SensorSize;->mWidth:I

    # getter for: Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mSensorSize:Lcom/fingerprints/extension/engineering/SensorSize;
    invoke-static {p1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->access$100(Lcom/fingerprints/extension/engineering/FingerprintEngineering;)Lcom/fingerprints/extension/engineering/SensorSize;

    move-result-object v3

    iget v3, v3, Lcom/fingerprints/extension/engineering/SensorSize;->mHeight:I

    invoke-direct {v0, v1, v2, v3, p4}, Lcom/fingerprints/extension/engineering/SensorImage;-><init>(Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;II[B)V

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->mRawImage:Lcom/fingerprints/extension/engineering/SensorImage;

    .line 158
    new-instance v0, Lcom/fingerprints/extension/engineering/SensorImage;

    # getter for: Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mBitsPerPixel:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;
    invoke-static {p1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->access$000(Lcom/fingerprints/extension/engineering/FingerprintEngineering;)Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    move-result-object v1

    # getter for: Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mSensorSize:Lcom/fingerprints/extension/engineering/SensorSize;
    invoke-static {p1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->access$100(Lcom/fingerprints/extension/engineering/FingerprintEngineering;)Lcom/fingerprints/extension/engineering/SensorSize;

    move-result-object v2

    iget v2, v2, Lcom/fingerprints/extension/engineering/SensorSize;->mWidth:I

    # getter for: Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mSensorSize:Lcom/fingerprints/extension/engineering/SensorSize;
    invoke-static {p1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->access$100(Lcom/fingerprints/extension/engineering/FingerprintEngineering;)Lcom/fingerprints/extension/engineering/SensorSize;

    move-result-object v3

    iget v3, v3, Lcom/fingerprints/extension/engineering/SensorSize;->mHeight:I

    invoke-direct {v0, v1, v2, v3, p5}, Lcom/fingerprints/extension/engineering/SensorImage;-><init>(Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;II[B)V

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->mEnhancedImage:Lcom/fingerprints/extension/engineering/SensorImage;

    .line 159
    return-void
.end method

.method private constructor <init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;)V
    .registers 9
    .param p1, "this$0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .param p2, "imageCaptureDataStream"    # Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    .line 162
    iget v2, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->captureResult:I

    iget v3, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->cacResult:I

    iget-object v0, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->rawImage:Ljava/util/ArrayList;

    .line 163
    invoke-static {v0}, Lcom/fingerprints/extension/util/ArrayUtils;->toByteArray(Ljava/util/ArrayList;)[B

    move-result-object v4

    iget-object v0, p2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->enhancedImage:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/fingerprints/extension/util/ArrayUtils;->toByteArray(Ljava/util/ArrayList;)[B

    move-result-object v5

    .line 162
    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;II[B[B)V

    .line 164
    return-void
.end method

.method synthetic constructor <init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V
    .registers 4
    .param p1, "x0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .param p2, "x1"    # Lcom/fingerprints/extension/stream/ImageCaptureDataStream;
    .param p3, "x2"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;

    .line 149
    invoke-direct {p0, p1, p2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;)V

    return-void
.end method


# virtual methods
.method public getCaptureResult()Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;
    .registers 2

    .line 175
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->mCaptureResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;

    return-object v0
.end method

.method public getEnhancedImage()Lcom/fingerprints/extension/engineering/SensorImage;
    .registers 2

    .line 171
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->mEnhancedImage:Lcom/fingerprints/extension/engineering/SensorImage;

    return-object v0
.end method

.method public getError()Lcom/fingerprints/extension/util/FpcError;
    .registers 2

    .line 186
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->mCaptureResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;

    return-object v0
.end method

.method public getRawImage()Lcom/fingerprints/extension/engineering/SensorImage;
    .registers 2

    .line 167
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->mRawImage:Lcom/fingerprints/extension/engineering/SensorImage;

    return-object v0
.end method

.method public isImageCaptured()Z
    .registers 3

    .line 182
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;->mCaptureResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;

    invoke-virtual {v0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;->getExternalEnum()Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v0

    sget-object v1, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_ERROR_NONE:Lcom/fingerprints/extension/util/FpcError$Error;

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method
