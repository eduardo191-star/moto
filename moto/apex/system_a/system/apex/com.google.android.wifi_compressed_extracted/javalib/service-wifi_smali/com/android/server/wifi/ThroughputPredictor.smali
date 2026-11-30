.class public Lcom/android/server/wifi/ThroughputPredictor;
.super Ljava/lang/Object;
.source "ThroughputPredictor.java"


# static fields
.field private static final MAX_BITS_PER_TONE_11AC:I

.field private static final MAX_BITS_PER_TONE_11AX:I

.field private static final MAX_BITS_PER_TONE_11BE:I

.field private static final MAX_BITS_PER_TONE_11N:I

.field private static final MAX_BITS_PER_TONE_LEGACY:I

.field private static final SNR_DB_TO_BIT_PER_TONE_LUT:[I


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide v0, 0x40b1940000000000L    # 4500.0

    .line 77
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    sput v0, Lcom/android/server/wifi/ThroughputPredictor;->MAX_BITS_PER_TONE_LEGACY:I

    const-wide v0, 0x40b3880000000000L    # 5000.0

    .line 79
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    sput v0, Lcom/android/server/wifi/ThroughputPredictor;->MAX_BITS_PER_TONE_11N:I

    const-wide v0, 0x40ba0aaaaaaaaaabL    # 6666.666666666667

    .line 81
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    sput v0, Lcom/android/server/wifi/ThroughputPredictor;->MAX_BITS_PER_TONE_11AC:I

    const-wide v0, 0x40c046aaaaaaaaabL    # 8333.333333333334

    .line 83
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    sput v0, Lcom/android/server/wifi/ThroughputPredictor;->MAX_BITS_PER_TONE_11AX:I

    const-wide v0, 0x40c3880000000000L    # 10000.0

    .line 85
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    sput v0, Lcom/android/server/wifi/ThroughputPredictor;->MAX_BITS_PER_TONE_11BE:I

    const/16 v0, 0x14

    .line 94
    new-array v0, v0, [I

    fill-array-data v0, :array_46

    sput-object v0, Lcom/android/server/wifi/ThroughputPredictor;->SNR_DB_TO_BIT_PER_TONE_LUT:[I

    return-void

    :array_46
    .array-data 4
        0x0
        0xab
        0xd4
        0x106
        0x143
        0x18c
        0x1e4
        0x24a
        0x2c2
        0x34c
        0x3e8
        0x498
        0x55a
        0x62f
        0x714
        0x80a
        0x90d
        0xa1c
        0xb36
        0xc59
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Lcom/android/server/wifi/ThroughputPredictor;->mVerboseLoggingEnabled:Z

    .line 111
    iput-object p1, p0, Lcom/android/server/wifi/ThroughputPredictor;->mContext:Landroid/content/Context;

    return-void
.end method

.method private calculateAirTimeFraction(I)I
    .registers 2

    .line 0
    rsub-int p0, p1, 0xff

    return p0
.end method

.method private static calculateBitPerTone(I)I
    .registers 3

    const/16 v0, 0x9

    if-gt p0, v0, :cond_17

    const/16 v0, -0xa

    .line 478
    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    sub-int/2addr p0, v0

    .line 480
    sget-object v0, Lcom/android/server/wifi/ThroughputPredictor;->SNR_DB_TO_BIT_PER_TONE_LUT:[I

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 481
    aget p0, v0, p0

    return p0

    :cond_17
    mul-int/lit16 p0, p0, 0x14d

    return p0
.end method

.method private getValidChannelUtilization(IIZ)I
    .registers 5

    .line 494
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result p1

    .line 495
    invoke-static {p2}, Lcom/android/server/wifi/ThroughputPredictor;->isValidUtilizationRatio(I)Z

    move-result v0

    if-eqz v0, :cond_c

    move v0, p2

    goto :goto_13

    :cond_c
    if-eqz p1, :cond_11

    const/16 v0, 0x5f

    goto :goto_13

    :cond_11
    const/16 v0, 0xf

    :goto_13
    if-eqz p1, :cond_1f

    if-eqz p3, :cond_1f

    add-int/lit8 v0, v0, 0x3f

    const/16 p1, 0xff

    .line 504
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 506
    :cond_1f
    iget-boolean p0, p0, Lcom/android/server/wifi/ThroughputPredictor;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_46

    .line 507
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, " utilization (LLS) "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 509
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " isBluetoothConnected: "

    .line 510
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " final utilization: "

    .line 511
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 512
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 508
    const-string p1, "WifiThroughputPredictor"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_46
    return v0
.end method

.method private static isValidUtilizationRatio(I)Z
    .registers 2

    .line 0
    const/16 v0, 0xff

    if-gt p0, v0, :cond_8

    if-ltz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private predictThroughputInternal(IZIIIII[B)I
    .registers 26

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    move-object/from16 v3, p8

    .line 328
    const-string v4, "WifiThroughputPredictor"

    const/4 v5, 0x1

    move/from16 v6, p5

    if-ge v6, v5, :cond_15

    .line 329
    const-string v6, "maxNumSpatialStream < 1 due to wrong implementation. Overridden to 1"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v6, v5

    :cond_15
    const/4 v7, 0x5

    const/4 v8, 0x3

    const/4 v10, 0x2

    if-ne v1, v5, :cond_25

    .line 337
    sget v3, Lcom/android/server/wifi/ThroughputPredictor;->MAX_BITS_PER_TONE_LEGACY:I

    const/16 v6, 0x30

    const/16 v11, 0xfa0

    move v9, v3

    move v3, v5

    const/4 v14, 0x0

    goto/16 :goto_c7

    :cond_25
    const/16 v12, 0x6c

    const/16 v13, 0x34

    const/4 v14, 0x4

    if-ne v1, v14, :cond_3f

    if-nez v2, :cond_31

    move v12, v13

    const/4 v9, 0x0

    goto :goto_32

    :cond_31
    move v9, v5

    .line 347
    :goto_32
    invoke-static {v6, v14}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 348
    sget v6, Lcom/android/server/wifi/ThroughputPredictor;->MAX_BITS_PER_TONE_11N:I

    move v14, v9

    const/16 v11, 0xe10

    move v9, v6

    move v6, v12

    goto/16 :goto_c7

    :cond_3f
    const/16 v15, 0x1d4

    const/16 p5, 0x0

    const/16 v9, 0x8

    const/16 v11, 0xea

    if-ne v1, v7, :cond_67

    if-nez v2, :cond_4f

    move/from16 v3, p5

    move v11, v13

    goto :goto_5a

    :cond_4f
    if-ne v2, v5, :cond_54

    move v3, v5

    move v11, v12

    goto :goto_5a

    :cond_54
    if-ne v2, v10, :cond_58

    move v3, v10

    goto :goto_5a

    :cond_58
    move v3, v8

    move v11, v15

    .line 364
    :goto_5a
    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 365
    sget v9, Lcom/android/server/wifi/ThroughputPredictor;->MAX_BITS_PER_TONE_11AC:I

    move v14, v3

    move v3, v6

    move v6, v11

    const/16 v11, 0xe10

    goto/16 :goto_c7

    :cond_67
    const/16 v13, 0x7a8

    const/16 v16, 0x3d4

    const/4 v12, 0x6

    if-ne v1, v12, :cond_8c

    if-nez v2, :cond_73

    move/from16 v3, p5

    goto :goto_80

    :cond_73
    if-ne v2, v5, :cond_78

    move v3, v5

    move v11, v15

    goto :goto_80

    :cond_78
    if-ne v2, v10, :cond_7e

    move v3, v10

    move/from16 v11, v16

    goto :goto_80

    :cond_7e
    move v3, v8

    move v11, v13

    .line 381
    :goto_80
    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 382
    sget v9, Lcom/android/server/wifi/ThroughputPredictor;->MAX_BITS_PER_TONE_11AX:I

    move v14, v3

    move v3, v6

    move v6, v11

    :goto_89
    const/16 v11, 0x3520

    goto :goto_c7

    :cond_8c
    if-ne v1, v9, :cond_174

    if-nez v2, :cond_94

    move/from16 v14, p5

    move v15, v11

    goto :goto_a5

    :cond_94
    if-ne v2, v5, :cond_98

    move v14, v5

    goto :goto_a5

    :cond_98
    if-ne v2, v10, :cond_9e

    move v14, v10

    move/from16 v15, v16

    goto :goto_a5

    :cond_9e
    if-ne v2, v8, :cond_a3

    move v14, v8

    move v15, v13

    goto :goto_a5

    :cond_a3
    const/16 v15, 0xf50

    :goto_a5
    if-eqz v3, :cond_b6

    .line 402
    array-length v12, v3

    if-ne v12, v10, :cond_b6

    .line 403
    aget-byte v12, v3, v5

    shl-int/lit8 v9, v12, 0x8

    aget-byte v3, v3, p5

    or-int/2addr v3, v9

    invoke-static {v3}, Ljava/lang/Integer;->bitCount(I)I

    move-result v9

    goto :goto_b8

    :cond_b6
    move/from16 v9, p5

    :goto_b8
    mul-int/2addr v9, v11

    if-ge v9, v15, :cond_bc

    sub-int/2addr v15, v9

    :cond_bc
    const/16 v3, 0x10

    .line 409
    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 410
    sget v6, Lcom/android/server/wifi/ThroughputPredictor;->MAX_BITS_PER_TONE_11BE:I

    move v9, v6

    move v6, v15

    goto :goto_89

    .line 417
    :goto_c7
    iget-object v12, v0, Lcom/android/server/wifi/ThroughputPredictor;->mContext:Landroid/content/Context;

    invoke-virtual {v12}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v13, 0x7f020026

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v12

    if-eqz v12, :cond_f1

    .line 418
    invoke-static/range {p7 .. p7}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result v12

    if-eqz v12, :cond_f1

    if-eq v2, v5, :cond_ee

    if-eq v2, v10, :cond_eb

    if-eq v2, v8, :cond_e8

    if-eq v2, v7, :cond_e5

    goto :goto_f1

    :cond_e5
    add-int/lit8 v5, p4, 0xc

    goto :goto_f3

    :cond_e8
    add-int/lit8 v5, p4, 0x9

    goto :goto_f3

    :cond_eb
    add-int/lit8 v5, p4, 0x6

    goto :goto_f3

    :cond_ee
    add-int/lit8 v5, p4, 0x3

    goto :goto_f3

    :cond_f1
    :goto_f1
    move/from16 v5, p4

    :goto_f3
    mul-int/2addr v14, v8

    add-int/lit8 v14, v14, -0x50

    sub-int v7, v5, v14

    .line 442
    invoke-static {v7}, Lcom/android/server/wifi/ThroughputPredictor;->calculateBitPerTone(I)I

    move-result v8

    .line 443
    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    mul-int v9, v8, v3

    int-to-long v9, v9

    int-to-long v12, v6

    mul-long/2addr v9, v12

    const-wide/16 v12, 0x3e8

    mul-long/2addr v9, v12

    mul-int/lit16 v6, v11, 0x3e8

    int-to-long v12, v6

    .line 447
    div-long/2addr v9, v12

    long-to-int v6, v9

    move/from16 v9, p6

    .line 450
    invoke-direct {v0, v9}, Lcom/android/server/wifi/ThroughputPredictor;->calculateAirTimeFraction(I)I

    move-result v9

    mul-int/2addr v9, v6

    .line 452
    div-int/lit16 v9, v9, 0xff

    if-eqz p2, :cond_11e

    const/16 v10, 0xb

    .line 455
    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 457
    :cond_11e
    iget-boolean v0, v0, Lcom/android/server/wifi/ThroughputPredictor;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_173

    .line 458
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v10, " BW: "

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 459
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " RSSI: "

    .line 460
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Nss: "

    .line 461
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Mode: "

    .line 462
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " symDur: "

    .line 463
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " snrDb "

    .line 464
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " bitPerTone: "

    .line 465
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " rate: "

    .line 466
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " throughput: "

    .line 467
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 468
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 459
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_173
    return v9

    :cond_174
    const/4 v0, -0x1

    return v0
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 120
    iput-boolean p1, p0, Lcom/android/server/wifi/ThroughputPredictor;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public predicMaxRxThroughputForMloLink(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/server/wifi/WifiNative$ConnectionMloLink;)I
    .registers 14

    .line 169
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getChannelBandwidth()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    return v1

    .line 172
    :cond_8
    iget v3, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    iget-boolean v4, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->is11bMode:Z

    .line 173
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getChannelBandwidth()I

    move-result v5

    .line 174
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getMaxNumberRxSpatialStreams()I

    move-result v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v6, 0xc8

    const/4 v8, 0x0

    move-object v2, p0

    .line 172
    invoke-direct/range {v2 .. v10}, Lcom/android/server/wifi/ThroughputPredictor;->predictThroughputInternal(IZIIIII[B)I

    move-result p0

    return p0
.end method

.method public predicMaxTxThroughputForMloLink(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/server/wifi/WifiNative$ConnectionMloLink;)I
    .registers 14

    .line 142
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getChannelBandwidth()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    return v1

    .line 145
    :cond_8
    iget v3, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    iget-boolean v4, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->is11bMode:Z

    .line 146
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getChannelBandwidth()I

    move-result v5

    .line 147
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiNative$ConnectionMloLink;->getMaxNumberTxSpatialStreams()I

    move-result v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v6, 0xc8

    const/4 v8, 0x0

    move-object v2, p0

    .line 145
    invoke-direct/range {v2 .. v10}, Lcom/android/server/wifi/ThroughputPredictor;->predictThroughputInternal(IZIIIII[B)I

    move-result p0

    return p0
.end method

.method public predictMaxRxThroughput(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;)I
    .registers 11

    .line 156
    iget v1, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    iget-boolean v2, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->is11bMode:Z

    iget v3, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->channelBandwidth:I

    iget v5, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberRxSpatialStreams:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v4, 0xc8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/ThroughputPredictor;->predictThroughputInternal(IZIIIII[B)I

    move-result p0

    return p0
.end method

.method public predictMaxTxThroughput(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;)I
    .registers 11

    .line 129
    iget v1, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    iget-boolean v2, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->is11bMode:Z

    iget v3, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->channelBandwidth:I

    iget v5, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberTxSpatialStreams:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v4, 0xc8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/ThroughputPredictor;->predictThroughputInternal(IZIIIII[B)I

    move-result p0

    return p0
.end method

.method public predictRxThroughput(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;III)I
    .registers 15

    const/4 v0, 0x0

    .line 196
    invoke-direct {p0, p3, p4, v0}, Lcom/android/server/wifi/ThroughputPredictor;->getValidChannelUtilization(IIZ)I

    move-result v7

    .line 198
    iget v2, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    iget-boolean v3, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->is11bMode:Z

    iget v4, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->channelBandwidth:I

    iget v6, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberRxSpatialStreams:I

    const/4 v9, 0x0

    move-object v1, p0

    move v5, p2

    move v8, p3

    invoke-direct/range {v1 .. v9}, Lcom/android/server/wifi/ThroughputPredictor;->predictThroughputInternal(IZIIIII[B)I

    move-result p0

    return p0
.end method

.method public predictThroughput(Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;IIIIIIIZ[B)I
    .registers 25

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v7, p5

    move/from16 v3, p6

    const/4 v4, 0x0

    .line 224
    const-string v5, "WifiThroughputPredictor"

    if-nez p1, :cond_13

    .line 225
    const-string p0, "Null device capabilities passed to throughput predictor"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 229
    :cond_13
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->getMaxNumberTxSpatialStreams()I

    move-result v6

    .line 230
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->getMaxNumberRxSpatialStreams()I

    move-result v8

    .line 229
    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 232
    iget-object v8, p0, Lcom/android/server/wifi/ThroughputPredictor;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f02002f

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v8

    if-eqz v8, :cond_3b

    .line 234
    iget-object v6, p0, Lcom/android/server/wifi/ThroughputPredictor;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f05004c

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v6

    .line 238
    :cond_3b
    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v9, 0x4

    const/4 v10, 0x1

    const/4 v11, 0x5

    if-eq v1, v9, :cond_66

    if-eq v1, v11, :cond_5e

    const/4 v12, 0x6

    if-eq v1, v12, :cond_56

    const/16 v13, 0x8

    if-eq v1, v13, :cond_4e

    goto :goto_6e

    .line 244
    :cond_4e
    invoke-virtual {p1, v13}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v1

    if-eqz v1, :cond_56

    move v1, v13

    goto :goto_6f

    .line 250
    :cond_56
    invoke-virtual {p1, v12}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v1

    if-eqz v1, :cond_5e

    move v1, v12

    goto :goto_6f

    .line 256
    :cond_5e
    invoke-virtual {p1, v11}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v1

    if-eqz v1, :cond_66

    move v1, v11

    goto :goto_6f

    .line 262
    :cond_66
    invoke-virtual {p1, v9}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isWifiStandardSupported(I)Z

    move-result v1

    if-eqz v1, :cond_6e

    move v1, v9

    goto :goto_6f

    :cond_6e
    :goto_6e
    move v1, v10

    :goto_6f
    if-eq v2, v10, :cond_92

    const/4 v9, 0x2

    if-eq v2, v9, :cond_8a

    const/4 v12, 0x3

    if-eq v2, v12, :cond_82

    if-eq v2, v11, :cond_7a

    goto :goto_99

    .line 275
    :cond_7a
    invoke-virtual {p1, v11}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isChannelWidthSupported(I)Z

    move-result v2

    if-eqz v2, :cond_82

    move v4, v11

    goto :goto_99

    .line 281
    :cond_82
    invoke-virtual {p1, v12}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isChannelWidthSupported(I)Z

    move-result v2

    if-eqz v2, :cond_8a

    move v4, v12

    goto :goto_99

    .line 287
    :cond_8a
    invoke-virtual {p1, v9}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isChannelWidthSupported(I)Z

    move-result v2

    if-eqz v2, :cond_92

    move v4, v9

    goto :goto_99

    .line 293
    :cond_92
    invoke-virtual {p1, v10}, Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;->isChannelWidthSupported(I)Z

    move-result v0

    if-eqz v0, :cond_99

    move v4, v10

    .line 302
    :cond_99
    :goto_99
    iget-boolean v0, p0, Lcom/android/server/wifi/ThroughputPredictor;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_be

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "AP Nss: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 304
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", Device Nss: "

    .line 305
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", freq: "

    .line 306
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 307
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 304
    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_be
    move/from16 v0, p8

    move/from16 v2, p9

    .line 310
    invoke-direct {p0, v7, v0, v2}, Lcom/android/server/wifi/ThroughputPredictor;->getValidChannelUtilization(IIZ)I

    move-result v6

    const/4 v2, 0x0

    move-object v0, p0

    move v3, v4

    move v5, v8

    move/from16 v4, p4

    move-object/from16 v8, p10

    .line 314
    invoke-direct/range {v0 .. v8}, Lcom/android/server/wifi/ThroughputPredictor;->predictThroughputInternal(IZIIIII[B)I

    move-result p0

    return p0
.end method

.method public predictTxThroughput(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;III)I
    .registers 15

    const/4 v0, 0x0

    .line 183
    invoke-direct {p0, p3, p4, v0}, Lcom/android/server/wifi/ThroughputPredictor;->getValidChannelUtilization(IIZ)I

    move-result v7

    .line 185
    iget v2, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    iget-boolean v3, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->is11bMode:Z

    iget v4, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->channelBandwidth:I

    iget v6, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberTxSpatialStreams:I

    const/4 v9, 0x0

    move-object v1, p0

    move v5, p2

    move v8, p3

    invoke-direct/range {v1 .. v9}, Lcom/android/server/wifi/ThroughputPredictor;->predictThroughputInternal(IZIIIII[B)I

    move-result p0

    return p0
.end method
