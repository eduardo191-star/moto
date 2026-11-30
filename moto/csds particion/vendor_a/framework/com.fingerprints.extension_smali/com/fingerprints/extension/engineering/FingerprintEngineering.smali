.class public Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.super Ljava/lang/Object;
.source "FingerprintEngineering.java"

# interfaces
.implements Lcom/fingerprints/extension/IFpcExtServiceCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;,
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageSubscriptionCallback;,
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;,
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureData;,
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;,
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;,
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;,
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;,
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;,
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollResult;,
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;,
        Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageType;
    }
.end annotation


# static fields
.field public static key:Ljava/lang/String;

.field private static mInstance:Lcom/fingerprints/extension/engineering/FingerprintEngineering;


# instance fields
.field private MAX_BUILDINFO_SIZE:I

.field private NullByte:[B

.field private mBitsPerPixel:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

.field private mCaptureCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback<",
            "*>;"
        }
    .end annotation
.end field

.field private mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

.field private mHandler:Landroid/os/Handler;

.field private mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

.field private mImageInjectionCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;

.field private mImageSubscriptionCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageSubscriptionCallback;

.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field private mSensorSize:Lcom/fingerprints/extension/engineering/SensorSize;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    const-string v0, "Engineering"

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->key:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 4

    .line 490
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 27
    const-string v0, " "

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->NullByte:[B

    .line 34
    sget-object v0, Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;->BPP_8:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mBitsPerPixel:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    .line 36
    const/16 v0, 0x400

    iput v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->MAX_BUILDINFO_SIZE:I

    .line 491
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "FingerprintEngineering"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 492
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mHandler:Landroid/os/Handler;

    .line 493
    invoke-static {}, Lcom/fingerprints/extension/FpcExtService;->getInstance()Lcom/fingerprints/extension/FpcExtService;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 494
    invoke-virtual {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->getSensorSize()Lcom/fingerprints/extension/engineering/SensorSize;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mSensorSize:Lcom/fingerprints/extension/engineering/SensorSize;

    .line 495
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->key:Ljava/lang/String;

    invoke-virtual {v0, v2, p0}, Lcom/fingerprints/extension/FpcExtService;->setCallback(Ljava/lang/String;Lcom/fingerprints/extension/IFpcExtServiceCallback;)V

    .line 496
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 497
    return-void
.end method

.method static synthetic access$000(Lcom/fingerprints/extension/engineering/FingerprintEngineering;)Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    .line 23
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mBitsPerPixel:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    return-object v0
.end method

.method static synthetic access$100(Lcom/fingerprints/extension/engineering/FingerprintEngineering;)Lcom/fingerprints/extension/engineering/SensorSize;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    .line 23
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mSensorSize:Lcom/fingerprints/extension/engineering/SensorSize;

    return-object v0
.end method

.method static synthetic access$300(Lcom/fingerprints/extension/engineering/FingerprintEngineering;)Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    .line 23
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageInjectionCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;

    return-object v0
.end method

.method public static getInstance()Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .registers 1

    .line 500
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mInstance:Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    if-nez v0, :cond_b

    .line 501
    new-instance v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    invoke-direct {v0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering;-><init>()V

    sput-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mInstance:Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    .line 503
    :cond_b
    sget-object v0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mInstance:Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    return-object v0
.end method

.method private imageCaptureCBImageFinish()V
    .registers 6

    .line 438
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onImageFinish() called, captureResult = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    iget v2, v2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->captureResult:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 439
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageSubscriptionCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageSubscriptionCallback;

    const/4 v1, 0x0

    if-eqz v0, :cond_5e

    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    iget v0, v0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->captureResult:I

    if-nez v0, :cond_5e

    .line 440
    const/4 v0, 0x0

    .line 441
    .local v0, "data":Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;
    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$engineering$FingerprintEngineering$CaptureMode:[I

    invoke-static {}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    move-result-object v3

    iget-object v4, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    iget v4, v4, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mode:I

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_fc

    goto :goto_59

    .line 451
    :pswitch_3e
    new-instance v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;

    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    invoke-direct {v2, p0, v3, v1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V

    move-object v0, v2

    goto :goto_59

    .line 447
    :pswitch_47
    new-instance v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;

    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    invoke-direct {v2, p0, v3, v1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V

    move-object v0, v2

    .line 448
    goto :goto_59

    .line 443
    :pswitch_50
    new-instance v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureData;

    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    invoke-direct {v2, p0, v3, v1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V

    move-object v0, v2

    .line 444
    nop

    .line 455
    :goto_59
    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageSubscriptionCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageSubscriptionCallback;

    invoke-interface {v2, v0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageSubscriptionCallback;->onImage(Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;)V

    .line 458
    .end local v0    # "data":Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;
    :cond_5e
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mCaptureCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;

    if-eqz v0, :cond_f4

    .line 459
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mCaptureCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;

    .line 460
    .local v0, "callback":Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;
    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    iget v2, v2, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->remainingSamples:I

    if-nez v2, :cond_73

    .line 461
    iput-object v1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mCaptureCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;

    .line 462
    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v3, "capture callback cleared"

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 465
    :cond_73
    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onImageTransferData() rawImage size: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    iget-object v4, v4, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->rawImage:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 466
    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onImageTransferData() enhancedImage size: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    iget-object v4, v4, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->enhancedImage:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 468
    if-eqz v0, :cond_ed

    .line 469
    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$2;->$SwitchMap$com$fingerprints$extension$engineering$FingerprintEngineering$CaptureMode:[I

    invoke-static {}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->values()[Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    move-result-object v3

    iget-object v4, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    iget v4, v4, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->mode:I

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_106

    goto :goto_ec

    .line 479
    :pswitch_cb
    new-instance v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;

    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    invoke-direct {v2, p0, v3, v1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V

    invoke-interface {v0, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;->onResult(Ljava/lang/Object;)V

    goto :goto_ec

    .line 475
    :pswitch_d6
    new-instance v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;

    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    invoke-direct {v2, p0, v3, v1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V

    invoke-interface {v0, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;->onResult(Ljava/lang/Object;)V

    .line 476
    goto :goto_ec

    .line 471
    :pswitch_e1
    new-instance v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureData;

    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    invoke-direct {v2, p0, v3, v1}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V

    invoke-interface {v0, v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;->onResult(Ljava/lang/Object;)V

    .line 472
    nop

    .line 480
    :goto_ec
    goto :goto_f4

    .line 484
    :cond_ed
    iget-object v1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v2, "onImage, callback is null"

    invoke-virtual {v1, v2}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    .line 487
    .end local v0    # "callback":Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;
    :cond_f4
    :goto_f4
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "onImageFinish() end"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 488
    return-void

    :pswitch_data_fc
    .packed-switch 0x1
        :pswitch_50
        :pswitch_47
        :pswitch_3e
    .end packed-switch

    :pswitch_data_106
    .packed-switch 0x1
        :pswitch_e1
        :pswitch_d6
        :pswitch_cb
    .end packed-switch
.end method


# virtual methods
.method public cancelCapture()V
    .registers 5

    .line 588
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "cancelCapture"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 589
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_12

    .line 590
    const/16 v2, 0x6b

    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->NullByte:[B

    invoke-virtual {v0, v2, v3}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 592
    :cond_12
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 593
    return-void
.end method

.method public getBuildInfo()Ljava/lang/String;
    .registers 8

    .line 542
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "getBuildInfo"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 543
    iget v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->MAX_BUILDINFO_SIZE:I

    new-array v0, v0, [B

    .line 544
    .local v0, "buildInfo":[B
    iget v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->MAX_BUILDINFO_SIZE:I

    .line 546
    .local v2, "info_size":I
    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v3, :cond_17

    .line 547
    const/16 v4, 0x6e

    invoke-virtual {v3, v4, v0}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    move-result v2

    .line 550
    :cond_17
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_1d

    move v5, v3

    goto :goto_1e

    :cond_1d
    move v5, v4

    :goto_1e
    iget v6, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->MAX_BUILDINFO_SIZE:I

    if-ge v2, v6, :cond_23

    goto :goto_24

    :cond_23
    move v3, v4

    :goto_24
    and-int/2addr v3, v5

    if-eqz v3, :cond_4a

    .line 551
    new-array v1, v2, [B

    .line 552
    .local v1, "valid_info":[B
    invoke-static {v0, v4, v1, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 553
    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getBuildInfo, valid_info size = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 554
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([B)V

    return-object v3

    .line 556
    .end local v1    # "valid_info":[B
    :cond_4a
    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v3, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 557
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public getEnrollChallenge()J
    .registers 5

    .line 532
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "getEnrollChallenge"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 533
    const/16 v0, 0x8

    new-array v0, v0, [B

    .line 534
    .local v0, "challengeBytes":[B
    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v2, :cond_14

    .line 535
    const/16 v3, 0x6d

    invoke-virtual {v2, v3, v0}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 537
    :cond_14
    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v2, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 538
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toLong([BI)J

    move-result-wide v1

    return-wide v1
.end method

.method public getSensorSize()Lcom/fingerprints/extension/engineering/SensorSize;
    .registers 7

    .line 507
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "getSensorSize"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 508
    const/4 v0, 0x0

    .line 509
    .local v0, "sensorSize":Lcom/fingerprints/extension/engineering/SensorSize;
    new-instance v2, Lcom/fingerprints/extension/stream/SensorSizeStream;

    invoke-direct {v2}, Lcom/fingerprints/extension/stream/SensorSizeStream;-><init>()V

    .line 511
    .local v2, "sss":Lcom/fingerprints/extension/stream/SensorSizeStream;
    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v3, :cond_32

    .line 512
    const/16 v4, 0x65

    invoke-virtual {v2}, Lcom/fingerprints/extension/stream/SensorSizeStream;->getStream()[B

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 513
    invoke-virtual {v2}, Lcom/fingerprints/extension/stream/SensorSizeStream;->getStream()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/stream/SensorSizeStream;->streamTo([B)I

    .line 514
    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v2}, Lcom/fingerprints/extension/stream/SensorSizeStream;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 515
    invoke-virtual {v2}, Lcom/fingerprints/extension/stream/SensorSizeStream;->getStream()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/stream/SensorSizeStream;->toSensorSize([B)Lcom/fingerprints/extension/engineering/SensorSize;

    move-result-object v0

    .line 517
    :cond_32
    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "width ="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/fingerprints/extension/engineering/SensorSize;->mWidth:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",height = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/fingerprints/extension/engineering/SensorSize;->mHeight:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 518
    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v3, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 519
    return-object v0
.end method

.method public onServiceCallback(I[B[B)V
    .registers 12
    .param p1, "requestId"    # I
    .param p2, "result1"    # [B
    .param p3, "result2"    # [B

    .line 352
    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_1b6

    goto/16 :goto_1b5

    .line 416
    :pswitch_6
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;

    invoke-direct {v1, p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 424
    goto/16 :goto_1b5

    .line 378
    :pswitch_12
    iget-object v1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v2, "IMAGE_INJECTION_CB_INJECT"

    invoke-virtual {v1, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 379
    new-array v1, v0, [B

    .line 380
    .local v1, "imageData":[B
    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageInjectionCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;

    if-eqz v2, :cond_1b5

    .line 381
    const/4 v3, 0x0

    .line 383
    .local v3, "error":Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;
    const/4 v4, 0x0

    .line 384
    .local v4, "image":Lcom/fingerprints/extension/engineering/SensorImage;
    :try_start_21
    iget-object v5, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mBitsPerPixel:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    iget-object v6, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mSensorSize:Lcom/fingerprints/extension/engineering/SensorSize;

    iget v6, v6, Lcom/fingerprints/extension/engineering/SensorSize;->mWidth:I

    iget-object v7, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mSensorSize:Lcom/fingerprints/extension/engineering/SensorSize;

    iget v7, v7, Lcom/fingerprints/extension/engineering/SensorSize;->mHeight:I

    invoke-interface {v2, v5, v6, v7}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;->onInject(Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;II)Lcom/fingerprints/extension/engineering/SensorImage;

    move-result-object v2

    .line 386
    .end local v4    # "image":Lcom/fingerprints/extension/engineering/SensorImage;
    .local v2, "image":Lcom/fingerprints/extension/engineering/SensorImage;
    if-eqz v2, :cond_5e

    invoke-virtual {v2}, Lcom/fingerprints/extension/engineering/SensorImage;->getPixels()[B

    move-result-object v4

    if-eqz v4, :cond_5e

    .line 387
    invoke-virtual {v2}, Lcom/fingerprints/extension/engineering/SensorImage;->getBitsPerPixel()Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    move-result-object v4

    iget-object v5, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mBitsPerPixel:Lcom/fingerprints/extension/engineering/SensorImage$BitsPerPixel;

    if-ne v4, v5, :cond_5a

    .line 388
    invoke-virtual {v2}, Lcom/fingerprints/extension/engineering/SensorImage;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mSensorSize:Lcom/fingerprints/extension/engineering/SensorSize;

    iget v5, v5, Lcom/fingerprints/extension/engineering/SensorSize;->mWidth:I

    if-ne v4, v5, :cond_5a

    .line 389
    invoke-virtual {v2}, Lcom/fingerprints/extension/engineering/SensorImage;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mSensorSize:Lcom/fingerprints/extension/engineering/SensorSize;

    iget v5, v5, Lcom/fingerprints/extension/engineering/SensorSize;->mHeight:I

    if-eq v4, v5, :cond_54

    goto :goto_5a

    .line 392
    :cond_54
    invoke-virtual {v2}, Lcom/fingerprints/extension/engineering/SensorImage;->getPixels()[B

    move-result-object v4

    move-object v1, v4

    goto :goto_67

    .line 390
    :cond_5a
    :goto_5a
    sget-object v4, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->IMAGE_FORMAT_INCONSISTENT:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    move-object v3, v4

    goto :goto_67

    .line 394
    :cond_5e
    if-nez v2, :cond_64

    .line 395
    sget-object v4, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->INJECTION_FILES_NOT_READY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    move-object v3, v4

    goto :goto_67

    .line 397
    :cond_64
    sget-object v4, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->UNSPECIFIED_INJECTION_ERROR:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;
    :try_end_66
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_66} :catch_68

    move-object v3, v4

    .line 402
    .end local v2    # "image":Lcom/fingerprints/extension/engineering/SensorImage;
    :goto_67
    goto :goto_83

    .line 399
    :catch_68
    move-exception v2

    .line 400
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->UNSPECIFIED_INJECTION_ERROR:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    .line 401
    iget-object v4, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Exception: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    .line 403
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_83
    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "imageData length = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    array-length v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 404
    if-eqz v3, :cond_c0

    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;->INJECTION_FILES_NOT_READY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;

    if-eq v3, v2, :cond_c0

    .line 405
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Image injection error occured, code: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    .line 406
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageInjectionCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;

    invoke-interface {v0, v3}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;->onError(Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;)V

    goto :goto_d6

    .line 407
    :cond_c0
    if-nez v3, :cond_d6

    .line 408
    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v4, "imageData transfer"

    invoke-virtual {v2, v4}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 410
    array-length v2, v1

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    const/4 v4, 0x4

    invoke-static {v2, v0, p3, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 411
    array-length v2, v1

    invoke-static {v1, v0, p3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 413
    .end local v3    # "error":Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback$InjectionError;
    :cond_d6
    :goto_d6
    goto/16 :goto_1b5

    .line 375
    .end local v1    # "imageData":[B
    :pswitch_d8
    invoke-direct {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->imageCaptureCBImageFinish()V

    .line 376
    goto/16 :goto_1b5

    .line 362
    :pswitch_dd
    aget-byte v1, p2, v0

    .line 363
    .local v1, "type":I
    iget-object v2, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onImageTransferData() type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " buffer size:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    array-length v4, p2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 364
    array-length v2, p2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    new-array v2, v2, [B

    .line 365
    .local v2, "buffers":[B
    array-length v4, p2

    sub-int/2addr v4, v3

    invoke-static {p2, v3, v2, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 366
    if-nez v1, :cond_13b

    .line 367
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    iget-object v0, v0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->rawImage:Ljava/util/ArrayList;

    invoke-static {v2}, Lcom/fingerprints/extension/util/ArrayUtils;->toArrayList([B)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 368
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onImageTransferData() rawImage size: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    iget-object v4, v4, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->rawImage:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    goto/16 :goto_1b5

    .line 369
    :cond_13b
    if-ne v1, v3, :cond_1b5

    .line 370
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    iget-object v0, v0, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->enhancedImage:Ljava/util/ArrayList;

    invoke-static {v2}, Lcom/fingerprints/extension/util/ArrayUtils;->toArrayList([B)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 371
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onImageTransferData() enhancedImage size: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    iget-object v4, v4, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->enhancedImage:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_1b5

    .line 354
    .end local v1    # "type":I
    .end local v2    # "buffers":[B
    :pswitch_169
    iget-object v1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IMAGE_CAPTURE_CB_IMAGE result1 size = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mode:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p2, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 355
    new-instance v1, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    invoke-direct {v1}, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;-><init>()V

    iput-object v1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    .line 356
    invoke-virtual {v1}, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->getStream()[B

    move-result-object v1

    array-length v2, p2

    invoke-static {p2, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 357
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    invoke-virtual {v0}, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->getStream()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->streamTo([B)I

    .line 358
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageCaptureDataStream:Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    invoke-virtual {v0}, Lcom/fingerprints/extension/stream/ImageCaptureDataStream;->print()V

    .line 359
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "onImage() called"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 360
    nop

    .line 428
    :cond_1b5
    :goto_1b5
    return-void

    :pswitch_data_1b6
    .packed-switch 0x5
        :pswitch_169
        :pswitch_dd
        :pswitch_d8
        :pswitch_12
        :pswitch_6
    .end packed-switch
.end method

.method public onServiceDied()V
    .registers 3

    .line 432
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "onServiceDied"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 433
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 434
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 435
    return-void
.end method

.method public setEnrollToken([B)V
    .registers 5
    .param p1, "token"    # [B

    .line 562
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "setEnrollToken"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 563
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_10

    .line 564
    const/16 v2, 0x6c

    invoke-virtual {v0, v2, p1}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 566
    :cond_10
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 567
    return-void
.end method

.method public startCapture(Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback<",
            "Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureData;",
            ">;)V"
        }
    .end annotation

    .line 523
    .local p1, "callback":Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;, "Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback<Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureData;>;"
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "startCapture"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 524
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mCaptureCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;

    .line 525
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_1c

    .line 526
    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->CAPTURE:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    invoke-virtual {v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ordinal()I

    move-result v2

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    const/16 v3, 0x6a

    invoke-virtual {v0, v3, v2}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 528
    :cond_1c
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 529
    return-void
.end method

.method public startEnroll(Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback<",
            "Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;",
            ">;)V"
        }
    .end annotation

    .line 579
    .local p1, "callback":Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;, "Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback<Lcom/fingerprints/extension/engineering/FingerprintEngineering$EnrollData;>;"
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "startEnroll"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 580
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mCaptureCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;

    .line 581
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_1c

    .line 582
    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ENROLL:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    invoke-virtual {v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ordinal()I

    move-result v2

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    const/16 v3, 0x6a

    invoke-virtual {v0, v3, v2}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 584
    :cond_1c
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 585
    return-void
.end method

.method public startImageInjection(Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;)V
    .registers 6
    .param p1, "callback"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;

    .line 614
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "startImageInjection"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 615
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageInjectionCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageInjectionCallback;

    .line 616
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_14

    .line 617
    const/16 v2, 0x68

    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->NullByte:[B

    invoke-virtual {v0, v2, v3}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 619
    :cond_14
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 620
    return-void
.end method

.method public startImageSubscription(Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageSubscriptionCallback;)V
    .registers 6
    .param p1, "callback"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageSubscriptionCallback;

    .line 596
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "startImageSubscription"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 597
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mImageSubscriptionCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageSubscriptionCallback;

    .line 598
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_14

    .line 599
    const/16 v2, 0x66

    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->NullByte:[B

    invoke-virtual {v0, v2, v3}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 601
    :cond_14
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 602
    return-void
.end method

.method public startVerify(Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback<",
            "Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;",
            ">;)V"
        }
    .end annotation

    .line 570
    .local p1, "callback":Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;, "Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback<Lcom/fingerprints/extension/engineering/FingerprintEngineering$VerifyData;>;"
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "startVerify"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 571
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mCaptureCallback:Lcom/fingerprints/extension/engineering/FingerprintEngineering$Callback;

    .line 572
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_1c

    .line 573
    sget-object v2, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->VERIFY:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;

    invoke-virtual {v2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureMode;->ordinal()I

    move-result v2

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    const/16 v3, 0x6a

    invoke-virtual {v0, v3, v2}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 575
    :cond_1c
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 576
    return-void
.end method

.method public stopImageInjection()V
    .registers 5

    .line 623
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "stopImageInjection"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 624
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_12

    .line 625
    const/16 v2, 0x69

    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->NullByte:[B

    invoke-virtual {v0, v2, v3}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 627
    :cond_12
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 628
    return-void
.end method

.method public stopImageSubscription()V
    .registers 5

    .line 605
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "stopImageSubscription"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 606
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_12

    .line 607
    const/16 v2, 0x67

    iget-object v3, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->NullByte:[B

    invoke-virtual {v0, v2, v3}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 610
    :cond_12
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 611
    return-void
.end method
