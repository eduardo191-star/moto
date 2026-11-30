.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
.super Ljava/lang/Object;
.source "RfTestOpenSessionParams.java"


# instance fields
.field private mDestAddressList:Ljava/util/List;

.field private mDeviceAddress:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mDeviceRole:I

.field private mFcsType:I

.field private mNoOfControlee:I

.field private mNoOfPackets:I

.field private mPhrRangingBit:I

.field private mPreambleCodeIndex:I

.field private mPreambleDuration:I

.field private mPrfMode:I

.field private mPsduDataRate:I

.field private mRandomizePsdu:I

.field private mRframeConfig:I

.field private mRmarkerRxStart:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRmarkerTxStart:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSecureRangingCswLength:I

.field private mSecureRangingNefaLevel:I

.field private mSessionId:I

.field private mSessionType:I

.field private mSfdId:I

.field private mSlotDurationRstu:I

.field private mStsDetectBitmap:I

.field private mStsIndex:I

.field private mStsIndexAutoIncr:I

.field private mStsSegmentCount:I

.field private mTgap:I

.field private mTstart:I

.field private mTwin:I

.field private mUwbChannel:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 521
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 443
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSessionId:I

    const/16 v1, 0xd0

    .line 445
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSessionType:I

    const/16 v1, 0x9

    .line 449
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mUwbChannel:I

    .line 452
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mNoOfControlee:I

    .line 454
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mDeviceAddress:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v1, 0x0

    .line 456
    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    const/16 v1, 0x960

    .line 459
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSlotDurationRstu:I

    .line 461
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsIndex:I

    .line 464
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mFcsType:I

    const/4 v1, 0x3

    .line 468
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRframeConfig:I

    const/16 v1, 0xa

    .line 471
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPreambleCodeIndex:I

    const/4 v1, 0x2

    .line 474
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSfdId:I

    .line 477
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPsduDataRate:I

    const/4 v1, 0x1

    .line 480
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPreambleDuration:I

    .line 483
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPrfMode:I

    .line 486
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsSegmentCount:I

    .line 488
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSecureRangingNefaLevel:I

    const/4 v1, 0x4

    .line 491
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSecureRangingCswLength:I

    const/16 v1, 0x3e8

    .line 494
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mNoOfPackets:I

    const/16 v1, 0x7d0

    .line 497
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mTgap:I

    const/16 v1, 0x1c2

    .line 500
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mTstart:I

    const/16 v1, 0x2ee

    .line 503
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mTwin:I

    .line 506
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRandomizePsdu:I

    .line 509
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPhrRangingBit:I

    .line 511
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRmarkerTxStart:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 513
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRmarkerRxStart:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 516
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsIndexAutoIncr:I

    .line 519
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsDetectBitmap:I

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;
    .registers 33

    move-object/from16 v0, p0

    .line 738
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;

    move-object v2, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSessionId:I

    move-object v3, v2

    iget v2, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSessionType:I

    move-object v4, v3

    iget v3, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mUwbChannel:I

    move-object v5, v4

    iget v4, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mNoOfControlee:I

    iget-object v6, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mDeviceAddress:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 743
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/uwb/UwbAddress;

    move-object v7, v5

    move-object v5, v6

    iget-object v6, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    move-object v8, v7

    iget v7, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSlotDurationRstu:I

    move-object v9, v8

    iget v8, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsIndex:I

    move-object v10, v9

    iget v9, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mFcsType:I

    move-object v11, v10

    iget v10, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mDeviceRole:I

    move-object v12, v11

    iget v11, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRframeConfig:I

    move-object v13, v12

    iget v12, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPreambleCodeIndex:I

    move-object v14, v13

    iget v13, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSfdId:I

    move-object v15, v14

    iget v14, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPsduDataRate:I

    move-object/from16 v16, v15

    iget v15, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPreambleDuration:I

    move/from16 v17, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPrfMode:I

    move/from16 v18, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsSegmentCount:I

    move/from16 v19, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSecureRangingNefaLevel:I

    move/from16 v20, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSecureRangingCswLength:I

    move/from16 v21, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mNoOfPackets:I

    move/from16 v22, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mTgap:I

    move/from16 v23, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mTstart:I

    move/from16 v24, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mTwin:I

    move/from16 v25, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRandomizePsdu:I

    move/from16 v26, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPhrRangingBit:I

    move/from16 v27, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRmarkerTxStart:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 764
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v28, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRmarkerRxStart:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 765
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v29, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsIndexAutoIncr:I

    iget v0, v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsDetectBitmap:I

    const/16 v30, 0x0

    move/from16 v31, v29

    move/from16 v29, v0

    move-object/from16 v0, v16

    move/from16 v16, v18

    move/from16 v18, v20

    move/from16 v20, v22

    move/from16 v22, v24

    move/from16 v24, v26

    move/from16 v26, v28

    move/from16 v28, v1

    move/from16 v1, v17

    move/from16 v17, v19

    move/from16 v19, v21

    move/from16 v21, v23

    move/from16 v23, v25

    move/from16 v25, v27

    move/from16 v27, v31

    invoke-direct/range {v0 .. v30}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams;-><init>(IIIILandroid/uwb/UwbAddress;Ljava/util/List;IIIIIIIIIIIIIIIIIIIIIIILcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$1;)V

    return-object v0
.end method

.method public setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 589
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mUwbChannel:I

    return-object p0
.end method

.method public setDestAddressList(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 604
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    return-object p0
.end method

.method public setDeviceAddress(Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 3

    .line 599
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mDeviceAddress:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setDeviceRole(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 624
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mDeviceRole:I

    return-object p0
.end method

.method public setFcsType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 619
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mFcsType:I

    return-object p0
.end method

.method public setNumberOfControlee(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 594
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mNoOfControlee:I

    return-object p0
.end method

.method public setNumberOfPackets(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 687
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mNoOfPackets:I

    return-object p0
.end method

.method public setPhrRangingBit(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 712
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPhrRangingBit:I

    return-object p0
.end method

.method public setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 634
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPreambleCodeIndex:I

    return-object p0
.end method

.method public setPreambleDuration(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 649
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPreambleDuration:I

    return-object p0
.end method

.method public setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 654
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPrfMode:I

    return-object p0
.end method

.method public setPsduDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 644
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mPsduDataRate:I

    return-object p0
.end method

.method public setRandomizePsdu(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 707
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRandomizePsdu:I

    return-object p0
.end method

.method public setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 629
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRframeConfig:I

    return-object p0
.end method

.method public setRmarkerRxStart(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 3

    .line 722
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRmarkerRxStart:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRmarkerTxStart(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 3

    .line 717
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mRmarkerTxStart:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSecureRangingCswLength(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 682
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSecureRangingCswLength:I

    return-object p0
.end method

.method public setSecureRangingNefaLevel(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 671
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSecureRangingNefaLevel:I

    return-object p0
.end method

.method public setSfdId(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 639
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSfdId:I

    return-object p0
.end method

.method public setSlotDurationRstu(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 609
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mSlotDurationRstu:I

    return-object p0
.end method

.method public setStsDetectBitmap(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 732
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsDetectBitmap:I

    return-object p0
.end method

.method public setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 614
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsIndex:I

    return-object p0
.end method

.method public setStsIndexAutoIncr(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 727
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsIndexAutoIncr:I

    return-object p0
.end method

.method public setStsSegmentCount(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 660
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mStsSegmentCount:I

    return-object p0
.end method

.method public setTgap(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 692
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mTgap:I

    return-object p0
.end method

.method public setTstart(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 697
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mTstart:I

    return-object p0
.end method

.method public setTwin(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;
    .registers 2

    .line 702
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestOpenSessionParams$Builder;->mTwin:I

    return-object p0
.end method
