.class public final Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
.super Ljava/lang/Object;
.source "AdvertisingSetParameters.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/le/AdvertisingSetParameters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private greylist-max-o mConnectable:Z

.field private blacklist mDiscoverable:Z

.field private greylist-max-o mIncludeTxPower:Z

.field private greylist-max-o mInterval:I

.field private greylist-max-o mIsAnonymous:Z

.field private greylist-max-o mIsLegacy:Z

.field private blacklist mOwnAddressType:I

.field private greylist-max-o mPrimaryPhy:I

.field private greylist-max-o mScannable:Z

.field private greylist-max-o mSecondaryPhy:I

.field private greylist-max-o mTxPowerLevel:I

.field private blacklist mVendorInterval:I


# direct methods
.method public constructor whitelist <init>()V
    .registers 3

    .line 346
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 347
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mConnectable:Z

    .line 348
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mDiscoverable:Z

    .line 349
    iput-boolean v0, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mScannable:Z

    .line 350
    iput-boolean v0, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIsLegacy:Z

    .line 351
    iput-boolean v0, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIsAnonymous:Z

    .line 352
    iput-boolean v0, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIncludeTxPower:Z

    .line 353
    iput v1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mPrimaryPhy:I

    .line 354
    iput v1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mSecondaryPhy:I

    .line 355
    const/16 v1, 0xa0

    iput v1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mInterval:I

    .line 356
    const/4 v1, -0x7

    iput v1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mTxPowerLevel:I

    .line 357
    const/4 v1, -0x1

    iput v1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mOwnAddressType:I

    .line 359
    iput v0, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mVendorInterval:I

    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/bluetooth/le/AdvertisingSetParameters;
    .registers 18

    .line 556
    move-object/from16 v0, p0

    iget-boolean v1, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIsLegacy:Z

    if-eqz v1, :cond_30

    .line 557
    iget-boolean v1, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIsAnonymous:Z

    if-nez v1, :cond_28

    .line 561
    iget-boolean v1, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mConnectable:Z

    if-eqz v1, :cond_1b

    iget-boolean v1, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mScannable:Z

    if-eqz v1, :cond_13

    goto :goto_1b

    .line 562
    :cond_13
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Legacy advertisement can\'t be connectable and non-scannable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 566
    :cond_1b
    :goto_1b
    iget-boolean v1, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIncludeTxPower:Z

    if-nez v1, :cond_20

    goto :goto_52

    .line 567
    :cond_20
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Legacy advertising can\'t include TX power level in header"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 558
    :cond_28
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Legacy advertising can\'t be anonymous"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 571
    :cond_30
    iget-boolean v1, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mConnectable:Z

    if-eqz v1, :cond_41

    iget-boolean v1, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mScannable:Z

    if-nez v1, :cond_39

    goto :goto_41

    .line 572
    :cond_39
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Advertising can\'t be both connectable and scannable"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 576
    :cond_41
    :goto_41
    iget-boolean v1, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIsAnonymous:Z

    if-eqz v1, :cond_52

    iget-boolean v1, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mConnectable:Z

    if-nez v1, :cond_4a

    goto :goto_52

    .line 577
    :cond_4a
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Advertising can\'t be both connectable and anonymous"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 582
    :cond_52
    :goto_52
    new-instance v1, Landroid/bluetooth/le/AdvertisingSetParameters;

    iget-boolean v4, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mConnectable:Z

    iget-boolean v5, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mDiscoverable:Z

    iget-boolean v6, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mScannable:Z

    iget-boolean v7, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIsLegacy:Z

    iget-boolean v8, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIsAnonymous:Z

    iget-boolean v9, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIncludeTxPower:Z

    iget v10, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mPrimaryPhy:I

    iget v11, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mSecondaryPhy:I

    iget v12, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mInterval:I

    iget v13, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mTxPowerLevel:I

    iget v14, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mOwnAddressType:I

    iget v15, v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mVendorInterval:I

    const/16 v16, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v16}, Landroid/bluetooth/le/AdvertisingSetParameters;-><init>(ZZZZZZIIIIIILandroid/bluetooth/le/AdvertisingSetParameters-IA;)V

    return-object v1
.end method

.method public whitelist setAnonymous(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 2
    .param p1, "isAnonymous"    # Z

    .line 420
    iput-boolean p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIsAnonymous:Z

    .line 421
    return-object p0
.end method

.method public whitelist setConnectable(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 2
    .param p1, "connectable"    # Z

    .line 371
    iput-boolean p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mConnectable:Z

    .line 372
    return-object p0
.end method

.method public whitelist setDiscoverable(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 2
    .param p1, "discoverable"    # Z

    .line 384
    iput-boolean p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mDiscoverable:Z

    .line 385
    return-object p0
.end method

.method public whitelist setIncludeTxPower(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 2
    .param p1, "includeTxPower"    # Z

    .line 432
    iput-boolean p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIncludeTxPower:Z

    .line 433
    return-object p0
.end method

.method public whitelist setInterval(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 5
    .param p1, "interval"    # I

    .line 492
    const/16 v0, 0xa0

    if-lt p1, v0, :cond_c

    const v0, 0xffffff

    if-gt p1, v0, :cond_c

    .line 495
    iput p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mInterval:I

    .line 496
    return-object p0

    .line 493
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown interval "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setLegacyMode(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 2
    .param p1, "isLegacy"    # Z

    .line 407
    iput-boolean p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mIsLegacy:Z

    .line 408
    return-object p0
.end method

.method public whitelist setOwnAddressType(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 5
    .param p1, "ownAddressType"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 529
    const/4 v0, -0x1

    if-lt p1, v0, :cond_9

    const/4 v0, 0x2

    if-gt p1, v0, :cond_9

    .line 534
    iput p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mOwnAddressType:I

    .line 535
    return-object p0

    .line 532
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown address type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setPrimaryPhy(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 5
    .param p1, "primaryPhy"    # I

    .line 449
    const/4 v0, 0x1

    if-eq p1, v0, :cond_20

    const/4 v0, 0x3

    if-ne p1, v0, :cond_7

    goto :goto_20

    .line 451
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad primaryPhy "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 453
    :cond_20
    :goto_20
    iput p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mPrimaryPhy:I

    .line 454
    return-object p0
.end method

.method public whitelist setScannable(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 2
    .param p1, "scannable"    # Z

    .line 397
    iput-boolean p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mScannable:Z

    .line 398
    return-object p0
.end method

.method public whitelist setSecondaryPhy(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 5
    .param p1, "secondaryPhy"    # I

    .line 472
    const/4 v0, 0x1

    if-eq p1, v0, :cond_23

    const/4 v0, 0x2

    if-eq p1, v0, :cond_23

    const/4 v0, 0x3

    if-ne p1, v0, :cond_a

    goto :goto_23

    .line 475
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad secondaryPhy "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 477
    :cond_23
    :goto_23
    iput p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mSecondaryPhy:I

    .line 478
    return-object p0
.end method

.method public whitelist setTxPowerLevel(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 5
    .param p1, "txPowerLevel"    # I

    .line 511
    const/16 v0, -0x7f

    if-lt p1, v0, :cond_a

    const/4 v0, 0x1

    if-gt p1, v0, :cond_a

    .line 514
    iput p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mTxPowerLevel:I

    .line 515
    return-object p0

    .line 512
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown txPowerLevel "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setVendorInterval(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;
    .registers 5
    .param p1, "interval"    # I

    .line 541
    const/16 v0, 0x20

    if-lt p1, v0, :cond_9

    const v0, 0xffffff

    if-le p1, v0, :cond_24

    .line 542
    :cond_9
    invoke-static {}, Landroid/bluetooth/le/AdvertisingSetParameters;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "vendorInterval invalid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    const/4 p1, 0x0

    .line 545
    :cond_24
    iput p1, p0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->mVendorInterval:I

    .line 546
    return-object p0
.end method
