.class public Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;
.super Ljava/lang/Object;
.source "FingerprintSensorTest.java"

# interfaces
.implements Lcom/fingerprints/extension/IFpcExtServiceCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$CaptureCallback;,
        Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;
    }
.end annotation


# static fields
.field public static key:Ljava/lang/String;


# instance fields
.field private NullByte:[B

.field private errorString:Ljava/lang/StringBuilder;

.field private imageData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field

.field private log:Ljava/lang/StringBuilder;

.field private mCaptureCallback:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$CaptureCallback;

.field private mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

.field private mHandler:Landroid/os/Handler;

.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field private mSensorTestCallback:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;

.field private resultString:Ljava/lang/StringBuilder;

.field private testResult:Lcom/fingerprints/extension/sensortest/SensorTestResult;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    const-string v0, "SensorTest"

    sput-object v0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->key:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 29
    const-string v0, " "

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->NullByte:[B

    .line 174
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "FingerprintSensorTest"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 175
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mHandler:Landroid/os/Handler;

    .line 176
    invoke-static {}, Lcom/fingerprints/extension/FpcExtService;->getInstance()Lcom/fingerprints/extension/FpcExtService;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 177
    sget-object v2, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->key:Ljava/lang/String;

    invoke-virtual {v0, v2, p0}, Lcom/fingerprints/extension/FpcExtService;->setCallback(Ljava/lang/String;Lcom/fingerprints/extension/IFpcExtServiceCallback;)V

    .line 178
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 179
    return-void
.end method

.method static synthetic access$000(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    .line 24
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mSensorTestCallback:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;

    return-object v0
.end method

.method static synthetic access$100(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/util/Logger;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    .line 24
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    return-object v0
.end method

.method static synthetic access$200(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/SensorTestResult;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    .line 24
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->testResult:Lcom/fingerprints/extension/sensortest/SensorTestResult;

    return-object v0
.end method

.method static synthetic access$300(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Ljava/lang/StringBuilder;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    .line 24
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->resultString:Ljava/lang/StringBuilder;

    return-object v0
.end method

.method static synthetic access$400(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Ljava/lang/StringBuilder;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    .line 24
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->errorString:Ljava/lang/StringBuilder;

    return-object v0
.end method

.method static synthetic access$500(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Ljava/lang/StringBuilder;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    .line 24
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->log:Ljava/lang/StringBuilder;

    return-object v0
.end method

.method static synthetic access$600(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Ljava/util/ArrayList;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    .line 24
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->imageData:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$700(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$CaptureCallback;
    .registers 2
    .param p0, "x0"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;

    .line 24
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mCaptureCallback:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$CaptureCallback;

    return-object v0
.end method

.method private sensorTestResultInit([B[B)V
    .registers 6
    .param p1, "result1"    # [B
    .param p2, "result2"    # [B

    .line 151
    array-length v0, p1

    const/16 v1, 0x9

    if-ge v0, v1, :cond_1f

    .line 152
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sensorTestResultInit() failed, length = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    .line 153
    return-void

    .line 156
    :cond_1f
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 157
    .local v0, "resultCode":I
    const/4 v1, 0x4

    invoke-static {p1, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v1

    .line 158
    .local v1, "errCode":I
    const/16 v2, 0x8

    aget-byte v2, p1, v2

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->toBoolean(B)Z

    move-result v2

    .line 160
    .local v2, "imageFetched":Z
    return-void
.end method


# virtual methods
.method public cancelCapture()V
    .registers 5

    .line 255
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "cancelCapture"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 256
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_12

    .line 257
    const/16 v2, 0x132

    iget-object v3, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->NullByte:[B

    invoke-virtual {v0, v2, v3}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 259
    :cond_12
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 260
    return-void
.end method

.method public cancelSensorTest()V
    .registers 5

    .line 235
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "cancelSensorTest"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 236
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v0, :cond_12

    .line 237
    const/16 v2, 0x130

    iget-object v3, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->NullByte:[B

    invoke-virtual {v0, v2, v3}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 239
    :cond_12
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 240
    return-void
.end method

.method public capture(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$CaptureCallback;ZZ)V
    .registers 9
    .param p1, "callback"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$CaptureCallback;
    .param p2, "waitForFinger"    # Z
    .param p3, "uncalibrated"    # Z

    .line 243
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "capture"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 244
    iput-object p1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mCaptureCallback:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$CaptureCallback;

    .line 245
    const/4 v0, 0x2

    new-array v0, v0, [B

    .line 246
    .local v0, "buffer":[B
    invoke-static {p2}, Lcom/fingerprints/extension/util/BytesUtil;->boolToBytes(Z)[B

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v0, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 247
    invoke-static {p2}, Lcom/fingerprints/extension/util/BytesUtil;->boolToBytes(Z)[B

    move-result-object v2

    invoke-static {v0, v4, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 248
    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v2, :cond_25

    .line 249
    const/16 v3, 0x131

    invoke-virtual {v2, v3, v0}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 251
    :cond_25
    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v2, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 252
    return-void
.end method

.method public getSensorInfo()Lcom/fingerprints/extension/sensortest/SensorInfo;
    .registers 7

    .line 182
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "getSensorInfo"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 183
    const/4 v0, 0x0

    .line 184
    .local v0, "sensorInfo":Lcom/fingerprints/extension/sensortest/SensorInfo;
    new-instance v2, Lcom/fingerprints/extension/stream/SensorInfoStream;

    invoke-direct {v2}, Lcom/fingerprints/extension/stream/SensorInfoStream;-><init>()V

    .line 185
    .local v2, "sis":Lcom/fingerprints/extension/stream/SensorInfoStream;
    iget-object v3, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v3, :cond_1a

    .line 186
    const/16 v4, 0x12d

    invoke-virtual {v2}, Lcom/fingerprints/extension/stream/SensorInfoStream;->getStream()[B

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 188
    :cond_1a
    invoke-virtual {v2}, Lcom/fingerprints/extension/stream/SensorInfoStream;->getStream()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fingerprints/extension/stream/SensorInfoStream;->streamTo([B)I

    .line 189
    iget-object v3, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v2}, Lcom/fingerprints/extension/stream/SensorInfoStream;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 190
    new-instance v3, Lcom/fingerprints/extension/sensortest/SensorInfo;

    invoke-direct {v3, v2}, Lcom/fingerprints/extension/sensortest/SensorInfo;-><init>(Lcom/fingerprints/extension/stream/SensorInfoStream;)V

    move-object v0, v3

    .line 191
    iget-object v3, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v3, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 192
    return-object v0
.end method

.method public getSensorTests()Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/fingerprints/extension/sensortest/SensorTest;",
            ">;"
        }
    .end annotation

    .line 196
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "getSensorTests"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 197
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 198
    .local v0, "tests":Ljava/util/List;, "Ljava/util/List<Lcom/fingerprints/extension/sensortest/SensorTest;>;"
    invoke-static {}, Lcom/fingerprints/extension/sensortest/SensorTest;->getTotalLength()I

    move-result v2

    new-array v2, v2, [B

    .line 199
    .local v2, "testsBuffer":[B
    iget-object v3, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v3, :cond_1b

    .line 200
    const/16 v4, 0x12e

    invoke-virtual {v3, v4, v2}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 204
    :cond_1b
    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v4

    .line 205
    .local v4, "testNumber":I
    invoke-static {}, Lcom/fingerprints/extension/sensortest/SensorTest;->getSingleLength()I

    move-result v5

    new-array v5, v5, [B

    .line 207
    .local v5, "singleTest":[B
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_27
    if-ge v6, v4, :cond_42

    .line 208
    invoke-static {}, Lcom/fingerprints/extension/sensortest/SensorTest;->getSingleLength()I

    move-result v7

    mul-int/2addr v7, v6

    add-int/lit8 v7, v7, 0x4

    .line 209
    invoke-static {}, Lcom/fingerprints/extension/sensortest/SensorTest;->getSingleLength()I

    move-result v8

    .line 208
    invoke-static {v2, v7, v5, v3, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 210
    new-instance v7, Lcom/fingerprints/extension/sensortest/SensorTest;

    invoke-direct {v7, v5}, Lcom/fingerprints/extension/sensortest/SensorTest;-><init>([B)V

    .line 211
    .local v7, "sensorTest":Lcom/fingerprints/extension/sensortest/SensorTest;
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 207
    .end local v7    # "sensorTest":Lcom/fingerprints/extension/sensortest/SensorTest;
    add-int/lit8 v6, v6, 0x1

    goto :goto_27

    .line 214
    .end local v6    # "i":I
    :cond_42
    iget-object v3, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v3, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 215
    return-object v0
.end method

.method public onServiceCallback(I[B[B)V
    .registers 14
    .param p1, "requestId"    # I
    .param p2, "result1"    # [B
    .param p3, "result2"    # [B

    .line 40
    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_144

    :pswitch_4
    goto/16 :goto_143

    .line 126
    :pswitch_6
    invoke-static {p2, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 127
    .local v0, "error":I
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$4;

    invoke-direct {v2, p0, v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$4;-><init>(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 134
    .end local v0    # "error":I
    goto/16 :goto_143

    .line 116
    :pswitch_16
    invoke-static {p2, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 117
    .local v0, "acquiredInfo":I
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$3;

    invoke-direct {v2, p0, v0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$3;-><init>(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 124
    .end local v0    # "acquiredInfo":I
    goto/16 :goto_143

    .line 95
    :pswitch_26
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;

    invoke-direct {v1, p0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$2;-><init>(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 114
    goto/16 :goto_143

    .line 87
    :pswitch_32
    invoke-static {p2}, Lcom/fingerprints/extension/util/ArrayUtils;->toArrayList([B)Ljava/util/ArrayList;

    move-result-object v0

    .line 88
    .local v0, "input":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->imageData:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 89
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onResultTransferImg() buffer size:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 90
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onResultTransferImg() buffer total size:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->imageData:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 92
    .end local v0    # "input":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    goto/16 :goto_143

    .line 74
    :pswitch_7b
    aget-byte v0, p2, v0

    .line 75
    .local v0, "type":B
    new-instance v1, Ljava/lang/String;

    array-length v2, p2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-direct {v1, p2, v3, v2}, Ljava/lang/String;-><init>([BII)V

    .line 76
    .local v1, "input":Ljava/lang/String;
    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onResultTransfer() type: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " buffer size:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 77
    if-nez v0, :cond_bb

    .line 78
    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->resultString:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_cb

    .line 79
    :cond_bb
    if-ne v0, v3, :cond_c3

    .line 80
    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->errorString:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_cb

    .line 81
    :cond_c3
    const/4 v2, 0x2

    if-ne v0, v2, :cond_cb

    .line 82
    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .end local v0    # "type":B
    .end local v1    # "input":Ljava/lang/String;
    :cond_cb
    :goto_cb
    goto/16 :goto_143

    .line 57
    :pswitch_cd
    array-length v1, p2

    const/16 v2, 0x9

    if-ge v1, v2, :cond_ec

    .line 58
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sensorTestResultInit() failed, length = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->e(Ljava/lang/String;)V

    .line 59
    return-void

    .line 61
    :cond_ec
    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v2, "onResultInit()"

    invoke-virtual {v1, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 62
    invoke-static {p2, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v0

    .line 63
    .local v0, "resultCode":I
    const/4 v1, 0x4

    invoke-static {p2, v1}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v1

    .line 64
    .local v1, "errorCode":I
    const/16 v2, 0x8

    aget-byte v2, p2, v2

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->toBoolean(B)Z

    move-result v8

    .line 65
    .local v8, "imageFetched":Z
    new-instance v9, Lcom/fingerprints/extension/sensortest/SensorTestResult;

    invoke-static {v0}, Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;->fromInt(I)Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;

    move-result-object v3

    const-string v4, ""

    const-string v6, ""

    const-string v7, ""

    move-object v2, v9

    move v5, v1

    invoke-direct/range {v2 .. v7}, Lcom/fingerprints/extension/sensortest/SensorTestResult;-><init>(Lcom/fingerprints/extension/sensortest/SensorTestResult$ResultCode;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    iput-object v9, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->testResult:Lcom/fingerprints/extension/sensortest/SensorTestResult;

    .line 66
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->resultString:Ljava/lang/StringBuilder;

    .line 67
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->errorString:Ljava/lang/StringBuilder;

    .line 68
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->log:Ljava/lang/StringBuilder;

    .line 69
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->imageData:Ljava/util/ArrayList;

    .line 70
    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->testResult:Lcom/fingerprints/extension/sensortest/SensorTestResult;

    iput-boolean v8, v2, Lcom/fingerprints/extension/sensortest/SensorTestResult;->imageFetched:Z

    .line 72
    .end local v0    # "resultCode":I
    .end local v1    # "errorCode":I
    .end local v8    # "imageFetched":Z
    goto :goto_143

    .line 42
    :pswitch_138
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$1;

    invoke-direct {v1, p0}, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$1;-><init>(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 52
    nop

    .line 138
    :goto_143
    return-void

    :pswitch_data_144
    .packed-switch 0xc
        :pswitch_138
        :pswitch_cd
        :pswitch_7b
        :pswitch_32
        :pswitch_26
        :pswitch_4
        :pswitch_4
        :pswitch_16
        :pswitch_6
    .end packed-switch
.end method

.method public onServiceDied()V
    .registers 3

    .line 142
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "onServiceDied"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 143
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    .line 144
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 145
    return-void
.end method

.method public runSensorTest(Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;Lcom/fingerprints/extension/sensortest/SensorTest;Lcom/fingerprints/extension/sensortest/SensorTestInput;)V
    .registers 10
    .param p1, "callback"    # Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;
    .param p2, "test"    # Lcom/fingerprints/extension/sensortest/SensorTest;
    .param p3, "input"    # Lcom/fingerprints/extension/sensortest/SensorTestInput;

    .line 219
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "runSensorTest"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 220
    iput-object p1, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mSensorTestCallback:Lcom/fingerprints/extension/sensortest/FingerprintSensorTest$SensorTestCallback;

    .line 221
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p2}, Lcom/fingerprints/extension/sensortest/SensorTest;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 222
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p3}, Lcom/fingerprints/extension/sensortest/SensorTestInput;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 223
    invoke-static {}, Lcom/fingerprints/extension/sensortest/SensorTest;->getSingleLength()I

    move-result v0

    invoke-virtual {p3}, Lcom/fingerprints/extension/sensortest/SensorTestInput;->getLength()I

    move-result v2

    add-int/2addr v0, v2

    new-array v0, v0, [B

    .line 224
    .local v0, "paramsBuffer":[B
    invoke-virtual {p2}, Lcom/fingerprints/extension/sensortest/SensorTest;->toStream()[B

    move-result-object v2

    invoke-static {}, Lcom/fingerprints/extension/sensortest/SensorTest;->getSingleLength()I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v2, v4, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 225
    invoke-virtual {p3}, Lcom/fingerprints/extension/sensortest/SensorTestInput;->toStream()[B

    move-result-object v2

    invoke-static {}, Lcom/fingerprints/extension/sensortest/SensorTest;->getSingleLength()I

    move-result v3

    invoke-virtual {p3}, Lcom/fingerprints/extension/sensortest/SensorTestInput;->getLength()I

    move-result v5

    invoke-static {v2, v4, v0, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 227
    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mFpcExtService:Lcom/fingerprints/extension/FpcExtService;

    if-eqz v2, :cond_4a

    .line 228
    const/16 v3, 0x12f

    invoke-virtual {v2, v3, v0}, Lcom/fingerprints/extension/FpcExtService;->request(I[B)I

    .line 231
    :cond_4a
    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/FingerprintSensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v2, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 232
    return-void
.end method
