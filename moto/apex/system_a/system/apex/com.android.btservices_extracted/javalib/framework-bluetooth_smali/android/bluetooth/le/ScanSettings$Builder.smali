.class public final Landroid/bluetooth/le/ScanSettings$Builder;
.super Ljava/lang/Object;
.source "ScanSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/le/ScanSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private greylist-max-o mCallbackType:I

.field private greylist-max-o mLegacy:Z

.field private greylist-max-o mMatchMode:I

.field private greylist-max-o mNumOfMatchesPerFilter:I

.field private greylist-max-o mPhy:I

.field private greylist-max-o mReportDelayMillis:J

.field private blacklist mRssiThreshold:I

.field private greylist-max-o mScanMode:I

.field private greylist-max-o mScanResultType:I


# direct methods
.method public constructor whitelist <init>()V
    .registers 5

    .line 318
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 319
    const/4 v0, 0x0

    iput v0, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mScanMode:I

    .line 320
    const/4 v1, 0x1

    iput v1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mCallbackType:I

    .line 321
    iput v0, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mScanResultType:I

    .line 322
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mReportDelayMillis:J

    .line 323
    iput v1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mMatchMode:I

    .line 324
    const/4 v0, 0x3

    iput v0, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mNumOfMatchesPerFilter:I

    .line 325
    iput-boolean v1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mLegacy:Z

    .line 326
    const/16 v0, 0xff

    iput v0, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mPhy:I

    .line 327
    const/16 v0, -0x80

    iput v0, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mRssiThreshold:I

    return-void
.end method

.method private greylist-max-o isValidCallbackType(I)Z
    .registers 4
    .param p1, "callbackType"    # I

    .line 372
    const/4 v0, 0x1

    if-eq p1, v0, :cond_14

    const/16 v1, 0x8

    if-eq p1, v1, :cond_14

    const/4 v1, 0x2

    if-eq p1, v1, :cond_14

    const/4 v1, 0x4

    if-ne p1, v1, :cond_e

    goto :goto_14

    .line 378
    :cond_e
    const/4 v1, 0x6

    if-ne p1, v1, :cond_12

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0

    .line 376
    :cond_14
    :goto_14
    return v0
.end method


# virtual methods
.method public whitelist build()Landroid/bluetooth/le/ScanSettings;
    .registers 15

    .line 495
    iget v0, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mCallbackType:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_18

    iget-wide v0, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mReportDelayMillis:J

    const-wide/32 v2, 0x927c0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_10

    goto :goto_18

    .line 497
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "report delay for auto batch must be >= 600000"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 501
    :cond_18
    :goto_18
    new-instance v0, Landroid/bluetooth/le/ScanSettings;

    iget v3, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mScanMode:I

    iget v4, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mCallbackType:I

    iget v5, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mScanResultType:I

    iget-wide v6, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mReportDelayMillis:J

    iget v8, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mMatchMode:I

    iget v9, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mNumOfMatchesPerFilter:I

    iget-boolean v10, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mLegacy:Z

    iget v11, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mPhy:I

    iget v12, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mRssiThreshold:I

    const/4 v13, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v13}, Landroid/bluetooth/le/ScanSettings;-><init>(IIIJIIZIILandroid/bluetooth/le/ScanSettings-IA;)V

    return-object v0
.end method

.method public whitelist setCallbackType(I)Landroid/bluetooth/le/ScanSettings$Builder;
    .registers 5
    .param p1, "callbackType"    # I

    .line 363
    invoke-direct {p0, p1}, Landroid/bluetooth/le/ScanSettings$Builder;->isValidCallbackType(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 366
    iput p1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mCallbackType:I

    .line 367
    return-object p0

    .line 364
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid callback type - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setLegacy(Z)Landroid/bluetooth/le/ScanSettings$Builder;
    .registers 2
    .param p1, "legacy"    # Z

    .line 458
    iput-boolean p1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mLegacy:Z

    .line 459
    return-object p0
.end method

.method public whitelist setMatchMode(I)Landroid/bluetooth/le/ScanSettings$Builder;
    .registers 5
    .param p1, "matchMode"    # I

    .line 443
    const/4 v0, 0x1

    if-lt p1, v0, :cond_9

    const/4 v0, 0x2

    if-gt p1, v0, :cond_9

    .line 446
    iput p1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mMatchMode:I

    .line 447
    return-object p0

    .line 444
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid matchMode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setNumOfMatches(I)Landroid/bluetooth/le/ScanSettings$Builder;
    .registers 5
    .param p1, "numOfMatches"    # I

    .line 427
    const/4 v0, 0x1

    if-lt p1, v0, :cond_9

    const/4 v0, 0x3

    if-gt p1, v0, :cond_9

    .line 431
    iput p1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mNumOfMatchesPerFilter:I

    .line 432
    return-object p0

    .line 429
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid numOfMatches "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setPhy(I)Landroid/bluetooth/le/ScanSettings$Builder;
    .registers 2
    .param p1, "phy"    # I

    .line 474
    iput p1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mPhy:I

    .line 475
    return-object p0
.end method

.method public whitelist setReportDelay(J)Landroid/bluetooth/le/ScanSettings$Builder;
    .registers 5
    .param p1, "reportDelayMillis"    # J

    .line 410
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_9

    .line 413
    iput-wide p1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mReportDelayMillis:J

    .line 414
    return-object p0

    .line 411
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "reportDelay must be > 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setRssiThreshold(I)Landroid/bluetooth/le/ScanSettings$Builder;
    .registers 2
    .param p1, "rssiThreshold"    # I

    .line 484
    iput p1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mRssiThreshold:I

    .line 485
    return-object p0
.end method

.method public whitelist setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;
    .registers 5
    .param p1, "scanMode"    # I

    .line 338
    sparse-switch p1, :sswitch_data_20

    .line 350
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid scan mode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 347
    :sswitch_1c
    iput p1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mScanMode:I

    .line 348
    nop

    .line 352
    return-object p0

    :sswitch_data_20
    .sparse-switch
        -0x1 -> :sswitch_1c
        0x0 -> :sswitch_1c
        0x1 -> :sswitch_1c
        0x2 -> :sswitch_1c
        0x3 -> :sswitch_1c
        0x4 -> :sswitch_1c
        0x5 -> :sswitch_1c
        0x63 -> :sswitch_1c
    .end sparse-switch
.end method

.method public whitelist setScanResultType(I)Landroid/bluetooth/le/ScanSettings$Builder;
    .registers 5
    .param p1, "scanResultType"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 392
    if-ltz p1, :cond_8

    const/4 v0, 0x1

    if-gt p1, v0, :cond_8

    .line 396
    iput p1, p0, Landroid/bluetooth/le/ScanSettings$Builder;->mScanResultType:I

    .line 397
    return-object p0

    .line 394
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid scanResultType - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
