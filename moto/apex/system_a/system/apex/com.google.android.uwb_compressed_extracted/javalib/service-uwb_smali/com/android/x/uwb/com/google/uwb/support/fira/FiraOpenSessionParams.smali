.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;
.super Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;
.source "FiraOpenSessionParams.java"


# instance fields
.field private final mAbsoluteInitiationTime:J

.field private final mAntennaMode:B

.field private final mAoaResultRequest:I

.field private final mAoaType:I

.field private final mApplicationDataEndpoint:I

.field private final mBlockStrideLength:I

.field private final mBprfPhrDataRate:I

.field private final mCapSize:[B

.field private final mChannelNumber:I

.field private final mDataRepetitionCount:I

.field private final mDestAddressList:Ljava/util/List;

.field private final mDeviceAddress:Landroid/uwb/UwbAddress;

.field private final mDeviceRole:I

.field private final mDeviceType:I

.field private final mDiagramsFrameReportsFieldsFlags:B

.field private final mDlTdoaBlockStriding:I

.field private final mFcsType:I

.field private final mFilterType:I

.field private final mHasAngleOfArrivalAzimuthReport:Z

.field private final mHasAngleOfArrivalElevationReport:Z

.field private final mHasAngleOfArrivalFigureOfMeritReport:Z

.field private final mHasControlMessage:Z

.field private final mHasRangingControlPhase:Z

.field private final mHasRangingResultReportMessage:Z

.field private final mHasTimeOfFlightReport:Z

.field private final mHoppingMode:I

.field private final mInBandTerminationAttemptCount:I

.field private final mInitiationTime:J

.field private final mInterFrameInterval:I

.field private final mIsDiagnosticsEnabled:Z

.field private final mIsKeyRotationEnabled:Z

.field private final mIsRssiReportingEnabled:Z

.field private final mIsTxAdaptivePayloadPowerEnabled:Z

.field private final mKeyRotationRate:I

.field private final mLinkLayerMode:I

.field final mMacAddressMode:I

.field private final mMaxNumberOfMeasurements:I

.field private final mMaxRangingRoundRetries:I

.field private final mMeasurementReportPhase:I

.field private final mMeasurementReportType:I

.field private final mMinFramesPerRr:I

.field private final mMtuSize:I

.field private final mMultiNodeMode:I

.field private final mNumOfMsrmtFocusOnAoaAzimuth:I

.field private final mNumOfMsrmtFocusOnAoaElevation:I

.field private final mNumOfMsrmtFocusOnRange:I

.field private final mPreambleCodeIndex:I

.field private final mPreambleDuration:I

.field private final mPrfMode:I

.field private final mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

.field private final mPsduDataRate:I

.field private mRangeDataNtfAoaAzimuthLower:D

.field private mRangeDataNtfAoaAzimuthUpper:D

.field private mRangeDataNtfAoaElevationLower:D

.field private mRangeDataNtfAoaElevationUpper:D

.field private final mRangeDataNtfConfig:I

.field private final mRangeDataNtfProximityFar:I

.field private final mRangeDataNtfProximityNear:I

.field private final mRangingErrorStreakTimeoutMs:Ljava/lang/Long;

.field private final mRangingIntervalMs:I

.field private final mRangingRoundUsage:I

.field private final mRangingTimeStruct:I

.field private final mReferenceSessionHandle:I

.field private final mReferenceTimeBase:I

.field private final mRframeConfig:I

.field private final mScheduledMode:I

.field private final mSecureRangingCswLength:I

.field private final mSecureRangingNefaLevel:I

.field private final mSessionDataTransferStatusNtfConfig:Z

.field private final mSessionId:I

.field private final mSessionKey:[B

.field private final mSessionOffsetInMicroSeconds:I

.field private final mSessionPriority:I

.field private final mSessionType:I

.field private final mSfdId:I

.field private final mSlotDurationRstu:I

.field private final mSlotsPerRangingRound:I

.field private final mStaticStsIV:[B

.field private final mStsConfig:I

.field private final mStsLength:I

.field private final mStsSegmentCount:I

.field private final mSubSessionId:I

.field private final mSubSessionKey:[B

.field private final mUlTdoaDeviceId:[B

.field private final mUlTdoaDeviceIdType:I

.field private final mUlTdoaRandomWindowMs:I

.field private final mUlTdoaTxIntervalMs:I

.field private final mUlTdoaTxTimestampType:I

.field private final mVendorId:[B


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;IIIIIILandroid/uwb/UwbAddress;Ljava/util/List;JJIIIIIIIIZZZIIIIIII[BIIIII[B[BIIIZII[B[BZZBBZIIIIIDDDDZZZZIIIILjava/lang/Long;IIIIIIIIII[BIIIZIIIIII)V
    .registers 96

    .line 368
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 369
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 370
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionId:I

    .line 371
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionType:I

    .line 372
    iput p4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceType:I

    .line 373
    iput p5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceRole:I

    .line 374
    iput p6, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingRoundUsage:I

    .line 375
    iput p7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMultiNodeMode:I

    .line 376
    iput-object p8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceAddress:Landroid/uwb/UwbAddress;

    .line 377
    iput-object p9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDestAddressList:Ljava/util/List;

    .line 378
    iput-wide p10, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInitiationTime:J

    .line 379
    iput-wide p12, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAbsoluteInitiationTime:J

    .line 380
    iput p14, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotDurationRstu:I

    .line 381
    iput p15, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotsPerRangingRound:I

    move/from16 p1, p16

    .line 382
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingIntervalMs:I

    move/from16 p1, p17

    .line 383
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mBlockStrideLength:I

    move/from16 p1, p18

    .line 384
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHoppingMode:I

    move/from16 p1, p19

    .line 385
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxRangingRoundRetries:I

    move/from16 p1, p20

    .line 386
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionPriority:I

    move/from16 p1, p21

    .line 387
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMacAddressMode:I

    move/from16 p1, p22

    .line 388
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingResultReportMessage:Z

    move/from16 p1, p23

    .line 389
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasControlMessage:Z

    move/from16 p1, p24

    .line 390
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingControlPhase:Z

    move/from16 p1, p25

    .line 391
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportType:I

    move/from16 p1, p26

    .line 392
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportPhase:I

    move/from16 p1, p27

    .line 393
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInBandTerminationAttemptCount:I

    move/from16 p1, p28

    .line 394
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mChannelNumber:I

    move/from16 p1, p29

    .line 395
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleCodeIndex:I

    move/from16 p1, p30

    .line 396
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRframeConfig:I

    move/from16 p1, p31

    .line 397
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPrfMode:I

    move-object/from16 p1, p32

    .line 398
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mCapSize:[B

    move/from16 p1, p33

    .line 399
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I

    move/from16 p1, p34

    .line 400
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleDuration:I

    move/from16 p1, p35

    .line 401
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSfdId:I

    move/from16 p1, p36

    .line 402
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsSegmentCount:I

    move/from16 p1, p37

    .line 403
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsLength:I

    move-object/from16 p1, p38

    .line 404
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionKey:[B

    move-object/from16 p1, p39

    .line 405
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionKey:[B

    move/from16 p1, p40

    .line 406
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPsduDataRate:I

    move/from16 p1, p41

    .line 407
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mBprfPhrDataRate:I

    move/from16 p1, p42

    .line 408
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mFcsType:I

    move/from16 p1, p43

    .line 409
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsTxAdaptivePayloadPowerEnabled:Z

    move/from16 p1, p44

    .line 410
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsConfig:I

    move/from16 p1, p45

    .line 411
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionId:I

    move-object/from16 p1, p46

    .line 412
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mVendorId:[B

    move-object/from16 p1, p47

    .line 413
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStaticStsIV:[B

    move/from16 p1, p48

    .line 414
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsRssiReportingEnabled:Z

    move/from16 p1, p49

    .line 415
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsDiagnosticsEnabled:Z

    move/from16 p1, p50

    .line 416
    iput-byte p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDiagramsFrameReportsFieldsFlags:B

    move/from16 p1, p51

    .line 417
    iput-byte p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAntennaMode:B

    move/from16 p1, p52

    .line 418
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsKeyRotationEnabled:Z

    move/from16 p1, p53

    .line 419
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mKeyRotationRate:I

    move/from16 p1, p54

    .line 420
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaResultRequest:I

    move/from16 p1, p55

    .line 421
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfConfig:I

    move/from16 p1, p56

    .line 422
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityNear:I

    move/from16 p1, p57

    .line 423
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityFar:I

    move-wide/from16 p1, p58

    .line 424
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthLower:D

    move-wide/from16 p1, p60

    .line 425
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthUpper:D

    move-wide/from16 p1, p62

    .line 426
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationLower:D

    move-wide/from16 p1, p64

    .line 427
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationUpper:D

    move/from16 p1, p66

    .line 428
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasTimeOfFlightReport:Z

    move/from16 p1, p67

    .line 429
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalAzimuthReport:Z

    move/from16 p1, p68

    .line 430
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalElevationReport:Z

    move/from16 p1, p69

    .line 431
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalFigureOfMeritReport:Z

    move/from16 p1, p70

    .line 432
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaType:I

    move/from16 p1, p71

    .line 433
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnRange:I

    move/from16 p1, p72

    .line 434
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaAzimuth:I

    move/from16 p1, p73

    .line 435
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaElevation:I

    move-object/from16 p1, p74

    .line 436
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingErrorStreakTimeoutMs:Ljava/lang/Long;

    move/from16 p1, p75

    .line 437
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mLinkLayerMode:I

    move/from16 p1, p76

    .line 438
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDataRepetitionCount:I

    move/from16 p1, p77

    .line 439
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingTimeStruct:I

    move/from16 p1, p78

    .line 440
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMinFramesPerRr:I

    move/from16 p1, p79

    .line 441
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMtuSize:I

    move/from16 p1, p80

    .line 442
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInterFrameInterval:I

    move/from16 p1, p81

    .line 443
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDlTdoaBlockStriding:I

    move/from16 p1, p82

    .line 444
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxIntervalMs:I

    move/from16 p1, p83

    .line 445
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaRandomWindowMs:I

    move/from16 p1, p84

    .line 446
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceIdType:I

    move-object/from16 p1, p85

    .line 447
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceId:[B

    move/from16 p1, p86

    .line 448
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxTimestampType:I

    move/from16 p1, p87

    .line 449
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mFilterType:I

    move/from16 p1, p88

    .line 450
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxNumberOfMeasurements:I

    move/from16 p1, p89

    .line 451
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionDataTransferStatusNtfConfig:Z

    move/from16 p1, p90

    .line 452
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceTimeBase:I

    move/from16 p1, p91

    .line 453
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceSessionHandle:I

    move/from16 p1, p92

    .line 454
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionOffsetInMicroSeconds:I

    move/from16 p1, p93

    .line 455
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingNefaLevel:I

    move/from16 p1, p94

    .line 456
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingCswLength:I

    move/from16 p1, p95

    .line 457
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mApplicationDataEndpoint:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;IIIIIILandroid/uwb/UwbAddress;Ljava/util/List;JJIIIIIIIIZZZIIIIIII[BIIIII[B[BIIIZII[B[BZZBBZIIIIIDDDDZZZZIIIILjava/lang/Long;IIIIIIIIII[BIIIZIIIIIILcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$1;)V
    .registers 97

    .line 49
    invoke-direct/range {p0 .. p95}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;IIIIIILandroid/uwb/UwbAddress;Ljava/util/List;JJIIIIIIIIZZZIIIIIII[BIIIII[B[BIIIZII[B[BZZBBZIIIIIDDDDZZZZIIIILjava/lang/Long;IIIIIIIIII[BIIIZIIIIII)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionId:I

    return p0
.end method

.method static synthetic access$1000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)J
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAbsoluteInitiationTime:J

    return-wide v0
.end method

.method static synthetic access$1100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotDurationRstu:I

    return p0
.end method

.method static synthetic access$1200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotsPerRangingRound:I

    return p0
.end method

.method static synthetic access$1300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingIntervalMs:I

    return p0
.end method

.method static synthetic access$1400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mBlockStrideLength:I

    return p0
.end method

.method static synthetic access$1500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHoppingMode:I

    return p0
.end method

.method static synthetic access$1600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxRangingRoundRetries:I

    return p0
.end method

.method static synthetic access$1700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionPriority:I

    return p0
.end method

.method static synthetic access$1800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingResultReportMessage:Z

    return p0
.end method

.method static synthetic access$1900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasControlMessage:Z

    return p0
.end method

.method static synthetic access$200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionType:I

    return p0
.end method

.method static synthetic access$2000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingControlPhase:Z

    return p0
.end method

.method static synthetic access$2100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportType:I

    return p0
.end method

.method static synthetic access$2200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportPhase:I

    return p0
.end method

.method static synthetic access$2300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInBandTerminationAttemptCount:I

    return p0
.end method

.method static synthetic access$2400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mChannelNumber:I

    return p0
.end method

.method static synthetic access$2500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleCodeIndex:I

    return p0
.end method

.method static synthetic access$2600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRframeConfig:I

    return p0
.end method

.method static synthetic access$2700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPrfMode:I

    return p0
.end method

.method static synthetic access$2800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I

    return p0
.end method

.method static synthetic access$2900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mCapSize:[B

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceType:I

    return p0
.end method

.method static synthetic access$3000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleDuration:I

    return p0
.end method

.method static synthetic access$3100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSfdId:I

    return p0
.end method

.method static synthetic access$3200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsSegmentCount:I

    return p0
.end method

.method static synthetic access$3300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsLength:I

    return p0
.end method

.method static synthetic access$3400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionKey:[B

    return-object p0
.end method

.method static synthetic access$3500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionKey:[B

    return-object p0
.end method

.method static synthetic access$3600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPsduDataRate:I

    return p0
.end method

.method static synthetic access$3700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mBprfPhrDataRate:I

    return p0
.end method

.method static synthetic access$3800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mFcsType:I

    return p0
.end method

.method static synthetic access$3900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsTxAdaptivePayloadPowerEnabled:Z

    return p0
.end method

.method static synthetic access$400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceRole:I

    return p0
.end method

.method static synthetic access$4000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsConfig:I

    return p0
.end method

.method static synthetic access$4100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionId:I

    return p0
.end method

.method static synthetic access$4200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mVendorId:[B

    return-object p0
.end method

.method static synthetic access$4300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStaticStsIV:[B

    return-object p0
.end method

.method static synthetic access$4400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsRssiReportingEnabled:Z

    return p0
.end method

.method static synthetic access$4500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsDiagnosticsEnabled:Z

    return p0
.end method

.method static synthetic access$4600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)B
    .registers 1

    .line 49
    iget-byte p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDiagramsFrameReportsFieldsFlags:B

    return p0
.end method

.method static synthetic access$4700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)B
    .registers 1

    .line 49
    iget-byte p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAntennaMode:B

    return p0
.end method

.method static synthetic access$4800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsKeyRotationEnabled:Z

    return p0
.end method

.method static synthetic access$4900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mKeyRotationRate:I

    return p0
.end method

.method static synthetic access$500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingRoundUsage:I

    return p0
.end method

.method static synthetic access$5000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaResultRequest:I

    return p0
.end method

.method static synthetic access$5100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfConfig:I

    return p0
.end method

.method static synthetic access$5200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityNear:I

    return p0
.end method

.method static synthetic access$5300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityFar:I

    return p0
.end method

.method static synthetic access$5400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)D
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthLower:D

    return-wide v0
.end method

.method static synthetic access$5500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)D
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthUpper:D

    return-wide v0
.end method

.method static synthetic access$5600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)D
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationLower:D

    return-wide v0
.end method

.method static synthetic access$5700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)D
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationUpper:D

    return-wide v0
.end method

.method static synthetic access$5800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasTimeOfFlightReport:Z

    return p0
.end method

.method static synthetic access$5900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalAzimuthReport:Z

    return p0
.end method

.method static synthetic access$600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMultiNodeMode:I

    return p0
.end method

.method static synthetic access$6000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalElevationReport:Z

    return p0
.end method

.method static synthetic access$6100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalFigureOfMeritReport:Z

    return p0
.end method

.method static synthetic access$6200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaType:I

    return p0
.end method

.method static synthetic access$6300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnRange:I

    return p0
.end method

.method static synthetic access$6400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaAzimuth:I

    return p0
.end method

.method static synthetic access$6500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaElevation:I

    return p0
.end method

.method static synthetic access$6600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Ljava/lang/Long;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingErrorStreakTimeoutMs:Ljava/lang/Long;

    return-object p0
.end method

.method static synthetic access$6700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mLinkLayerMode:I

    return p0
.end method

.method static synthetic access$6800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDataRepetitionCount:I

    return p0
.end method

.method static synthetic access$6900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingTimeStruct:I

    return p0
.end method

.method static synthetic access$700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Landroid/uwb/UwbAddress;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceAddress:Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method static synthetic access$7000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMinFramesPerRr:I

    return p0
.end method

.method static synthetic access$7100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMtuSize:I

    return p0
.end method

.method static synthetic access$7200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInterFrameInterval:I

    return p0
.end method

.method static synthetic access$7300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDlTdoaBlockStriding:I

    return p0
.end method

.method static synthetic access$7400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxIntervalMs:I

    return p0
.end method

.method static synthetic access$7500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaRandomWindowMs:I

    return p0
.end method

.method static synthetic access$7600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceIdType:I

    return p0
.end method

.method static synthetic access$7700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceId:[B

    return-object p0
.end method

.method static synthetic access$7800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxTimestampType:I

    return p0
.end method

.method static synthetic access$7900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mFilterType:I

    return p0
.end method

.method static synthetic access$800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Ljava/util/List;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDestAddressList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$8000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxNumberOfMeasurements:I

    return p0
.end method

.method static synthetic access$8100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionDataTransferStatusNtfConfig:Z

    return p0
.end method

.method static synthetic access$8200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceTimeBase:I

    return p0
.end method

.method static synthetic access$8300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceSessionHandle:I

    return p0
.end method

.method static synthetic access$8400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionOffsetInMicroSeconds:I

    return p0
.end method

.method static synthetic access$8500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingNefaLevel:I

    return p0
.end method

.method static synthetic access$8600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingCswLength:I

    return p0
.end method

.method static synthetic access$8700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mApplicationDataEndpoint:I

    return p0
.end method

.method static synthetic access$900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)J
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInitiationTime:J

    return-wide v0
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 856
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 858
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;
    .registers 3

    .line 1003
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 1007
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 1009
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p0

    return-object p0

    .line 1012
    :cond_12
    const-string p0, "unknown bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 1004
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static intArrayToByteArray([I)[B
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 868
    :cond_4
    array-length v0, p0

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 869
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_13

    .line 870
    aget v2, p0, v1

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_13
    return-object v0
.end method

.method private static parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;
    .registers 9

    .line 1017
    const-string v0, "mac_address_mode"

    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_b

    const/16 v2, 0x8

    .line 1022
    :cond_b
    const-string v1, "device_address"

    .line 1023
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->longToUwbAddress(JI)Landroid/uwb/UwbAddress;

    move-result-object v1

    .line 1025
    new-instance v3, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    invoke-direct {v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;-><init>()V

    const-string v4, "protocol_version"

    .line 1028
    invoke-virtual {p0, v4}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1027
    invoke-static {v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;->fromString(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v4

    .line 1026
    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v3

    const-string v4, "session_id"

    .line 1029
    invoke-virtual {p0, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v3

    const-string v4, "session_type"

    const/4 v5, 0x0

    .line 1030
    invoke-virtual {p0, v4, v5}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v3

    const-string v4, "device_type"

    .line 1031
    invoke-virtual {p0, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v3

    const-string v4, "device_role"

    .line 1032
    invoke-virtual {p0, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceRole(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v3

    const-string v4, "ranging_round_usage"

    .line 1033
    invoke-virtual {p0, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingRoundUsage(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v3

    const-string v4, "multi_node_mode"

    .line 1034
    invoke-virtual {p0, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMultiNodeMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v3

    .line 1035
    invoke-virtual {v3, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceAddress(Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    const-string v3, "initiation_time_ms"

    .line 1038
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setInitiationTime(J)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    const-string v3, "absolute_initiation_time_us"

    .line 1039
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAbsoluteInitiationTime(J)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    const-string v3, "slot_duration_rstu"

    .line 1040
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSlotDurationRstu(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    const-string v3, "slots_per_ranging_round"

    .line 1041
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSlotsPerRangingRound(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    const-string v3, "ranging_interval_ms"

    .line 1042
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingIntervalMs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    const-string v3, "block_stride_length"

    .line 1043
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setBlockStrideLength(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    const-string v3, "hopping_mode"

    .line 1044
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHoppingMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    const-string v3, "max_ranging_round_retries"

    .line 1045
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMaxRangingRoundRetries(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    const-string v3, "session_priority"

    .line 1046
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionPriority(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v1

    .line 1047
    invoke-virtual {p0, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMacAddressMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "has_result_report_phase"

    .line 1049
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 1048
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasRangingResultReportMessage(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "has_control_message"

    const/4 v3, 0x1

    .line 1051
    invoke-virtual {p0, v1, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 1050
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasControlMessage(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "has_ranging_control_phase"

    .line 1053
    invoke-virtual {p0, v1, v5}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 1052
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasRangingControlPhase(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "measurement_report_type"

    .line 1054
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMeasurementReportType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "measurement_report_phase"

    .line 1055
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMeasurementReportPhase(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "in_band_termination_attempt_count"

    .line 1057
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 1056
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setInBandTerminationAttemptCount(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "channel_number"

    .line 1058
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "preamble_code_index"

    .line 1059
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "rframe_config"

    .line 1060
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "prf_mode"

    .line 1061
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "cap_size_range"

    .line 1062
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->intArrayToByteArray([I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setCapSize([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "scheduled_mode"

    .line 1063
    invoke-virtual {p0, v1, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setScheduledMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "preamble_duration"

    .line 1064
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPreambleDuration(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sfd_id"

    .line 1065
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSfdId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sts_segment_count"

    .line 1066
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStsSegmentCount(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sts_length"

    .line 1067
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStsLength(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "session_key"

    .line 1068
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->intArrayToByteArray([I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionKey([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "subsession_key"

    .line 1069
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->intArrayToByteArray([I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSubsessionKey([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "psdu_data_rate"

    .line 1070
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPsduDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "bprf_phr_data_rate"

    .line 1071
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setBprfPhrDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "fcs_type"

    .line 1072
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setFcsType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "is_tx_adaptive_payload_power_enabled"

    .line 1074
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 1073
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setIsTxAdaptivePayloadPowerEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sts_config"

    .line 1075
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStsConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "sub_session_id"

    .line 1076
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSubSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "vendor_id"

    .line 1077
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->intArrayToByteArray([I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setVendorId([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "static_sts_iv"

    .line 1078
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->intArrayToByteArray([I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStaticStsIV([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "is_rssi_reporting_enabled"

    .line 1079
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setIsRssiReportingEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "is_diagnostics_enabled"

    .line 1080
    invoke-virtual {p0, v1, v5}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setIsDiagnosticsEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "diagrams_frame_reports_fields_flags"

    .line 1082
    invoke-virtual {p0, v1, v5}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-byte v1, v1

    .line 1081
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDiagramsFrameReportsFieldsFlags(B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "antenna_mode"

    .line 1083
    invoke-virtual {p0, v1, v5}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAntennaMode(B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "is_key_rotation_enabled"

    .line 1084
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setIsKeyRotationEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "key_rotation_rate"

    .line 1085
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setKeyRotationRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "aoa_result_request"

    .line 1086
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAoaResultRequest(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_config"

    .line 1087
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_proximity_near"

    .line 1088
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_proximity_far"

    .line 1089
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_azimuth_lower"

    const-wide v6, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 1091
    invoke-virtual {p0, v1, v6, v7}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 1090
    invoke-virtual {v0, v6, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_azimuth_upper"

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    .line 1094
    invoke-virtual {p0, v1, v6, v7}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 1093
    invoke-virtual {v0, v6, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_elevation_lower"

    const-wide v6, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 1097
    invoke-virtual {p0, v1, v6, v7}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 1096
    invoke-virtual {v0, v6, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "range_data_ntf_aoa_elevation_upper"

    const-wide v6, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 1100
    invoke-virtual {p0, v1, v6, v7}, Landroid/os/PersistableBundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide v6

    .line 1099
    invoke-virtual {v0, v6, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "has_time_of_flight_report"

    .line 1102
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasTimeOfFlightReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "has_angle_of_arrival_azimuth_report"

    .line 1104
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 1103
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasAngleOfArrivalAzimuthReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "has_angle_of_arrival_elevation_report"

    .line 1106
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 1105
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasAngleOfArrivalElevationReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "has_angle_of_arrival_figure_of_merit_report"

    .line 1108
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 1107
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasAngleOfArrivalFigureOfMeritReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "aoa_type"

    .line 1109
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAoaType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "num_of_msrmt_focus_on_range"

    .line 1111
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v4, "num_of_msrmt_focus_on_aoa_azimuth"

    .line 1112
    invoke-virtual {p0, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v6, "num_of_msrmt_focus_on_aoa_elevation"

    .line 1113
    invoke-virtual {p0, v6}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 1110
    invoke-virtual {v0, v1, v4, v6}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMeasurementFocusRatio(III)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "ranging_error_streak_timeout_ms"

    const-wide/16 v6, 0x2710

    .line 1115
    invoke-virtual {p0, v1, v6, v7}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 1114
    invoke-virtual {v0, v6, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingErrorStreakTimeoutMs(J)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "link_layer_mode"

    .line 1116
    invoke-virtual {p0, v1, v5}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setLinkLayerMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "data_repetition_count"

    .line 1117
    invoke-virtual {p0, v1, v5}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDataRepetitionCount(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "ranging_time_struct"

    .line 1118
    invoke-virtual {p0, v1, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingTimeStruct(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "min_frames_per_rr"

    .line 1120
    invoke-virtual {p0, v1, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMinFramePerRr(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "mtu_size"

    const/16 v4, 0x418

    .line 1121
    invoke-virtual {p0, v1, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMtuSize(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "inter_frame_interval"

    .line 1122
    invoke-virtual {p0, v1, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setInterFrameInterval(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "dltdoa_block_striding"

    .line 1123
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDlTdoaBlockStriding(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "ul_tdoa_tx_interval"

    .line 1124
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setUlTdoaTxIntervalMs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "ul_tdoa_random_window"

    .line 1125
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setUlTdoaRandomWindowMs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "ul_tdoa_device_id_type"

    .line 1126
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setUlTdoaDeviceIdType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "ul_tdoa_device_id"

    .line 1127
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->intArrayToByteArray([I)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setUlTdoaDeviceId([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "ul_tdoa_tx_timestamp_type"

    .line 1128
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setUlTdoaTxTimestampType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "filter_type"

    .line 1129
    invoke-virtual {p0, v1, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setFilterType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "max_number_of_measurements"

    .line 1130
    invoke-virtual {p0, v1, v5}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMaxNumberOfMeasurements(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "session_data_transfer_status_ntf_config"

    .line 1132
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionDataTransferStatusNtfConfig(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "reference_time_base"

    .line 1134
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v3, "reference_session_handle"

    .line 1135
    invoke-virtual {p0, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "session_offset_in_micro_seconds"

    .line 1136
    invoke-virtual {p0, v4}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 1134
    invoke-virtual {v0, v1, v3, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionTimeBase(III)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "secure_ranging_nefa_level"

    .line 1137
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSecureRangingNefaLevel(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 1138
    const-string v1, "secure_ranging_csw_length"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_3a3

    const/4 v1, 0x4

    goto :goto_3a7

    .line 1140
    :cond_3a3
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 1138
    :goto_3a7
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSecureRangingCswLength(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const-string v1, "application_data_endpoint"

    .line 1141
    invoke-virtual {p0, v1, v5}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setApplicationDataEndpoint(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 1144
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->isTimeScheduledTwrSession()Z

    move-result v1

    if-eqz v1, :cond_3da

    .line 1145
    const-string v1, "dest_address_list"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object p0

    if-eqz p0, :cond_3da

    .line 1147
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1148
    array-length v3, p0

    :goto_3c9
    if-ge v5, v3, :cond_3d7

    aget-wide v6, p0, v5

    .line 1149
    invoke-static {v6, v7, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->longToUwbAddress(JI)Landroid/uwb/UwbAddress;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_3c9

    .line 1151
    :cond_3d7
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDestAddressList(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 1154
    :cond_3da
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAbsoluteInitiationTime()J
    .registers 3

    .line 507
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAbsoluteInitiationTime:J

    return-wide v0
.end method

.method public getAntennaMode()B
    .registers 1

    .line 681
    iget-byte p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAntennaMode:B

    return p0
.end method

.method public getAoaResultRequest()I
    .registers 1

    .line 694
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaResultRequest:I

    return p0
.end method

.method public getApplicationDataEndpoint()I
    .registers 1

    .line 847
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mApplicationDataEndpoint:I

    return p0
.end method

.method public getBlockStrideLength()I
    .registers 1

    .line 523
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mBlockStrideLength:I

    return p0
.end method

.method public getBprfPhrDataRate()I
    .registers 1

    .line 636
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mBprfPhrDataRate:I

    return p0
.end method

.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getCapSize()[B
    .registers 1

    .line 591
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mCapSize:[B

    return-object p0
.end method

.method public getChannelNumber()I
    .registers 1

    .line 573
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mChannelNumber:I

    return p0
.end method

.method public getDataRepetitionCount()I
    .registers 1

    .line 769
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDataRepetitionCount:I

    return p0
.end method

.method public getDestAddressList()Ljava/util/List;
    .registers 1

    .line 499
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDestAddressList:Ljava/util/List;

    if-eqz p0, :cond_9

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeviceAddress()Landroid/uwb/UwbAddress;
    .registers 1

    .line 495
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceAddress:Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method public getDeviceRole()I
    .registers 1

    .line 481
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceRole:I

    return p0
.end method

.method public getDeviceType()I
    .registers 1

    .line 476
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceType:I

    return p0
.end method

.method public getDiagramsFrameReportsFieldsFlags()B
    .registers 1

    .line 676
    iget-byte p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDiagramsFrameReportsFieldsFlags:B

    return p0
.end method

.method public getDlTdoaBlockStriding()I
    .registers 1

    .line 790
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDlTdoaBlockStriding:I

    return p0
.end method

.method public getFcsType()I
    .registers 1

    .line 641
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mFcsType:I

    return p0
.end method

.method public getFilterType()I
    .registers 1

    .line 816
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mFilterType:I

    return p0
.end method

.method public getHoppingMode()I
    .registers 1

    .line 527
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHoppingMode:I

    return p0
.end method

.method public getInBandTerminationAttemptCount()I
    .registers 1

    .line 568
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInBandTerminationAttemptCount:I

    return p0
.end method

.method public getInitiationTime()J
    .registers 3

    .line 503
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInitiationTime:J

    return-wide v0
.end method

.method public getInterFrameInterval()I
    .registers 1

    .line 786
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInterFrameInterval:I

    return p0
.end method

.method public getKeyRotationRate()I
    .registers 1

    .line 689
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mKeyRotationRate:I

    return p0
.end method

.method public getLinkLayerMode()I
    .registers 1

    .line 765
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mLinkLayerMode:I

    return p0
.end method

.method public getMacAddressMode()I
    .registers 1

    .line 541
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMacAddressMode:I

    return p0
.end method

.method public getMaxNumberOfMeasurements()I
    .registers 1

    .line 819
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxNumberOfMeasurements:I

    return p0
.end method

.method public getMaxRangingRoundRetries()I
    .registers 1

    .line 532
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxRangingRoundRetries:I

    return p0
.end method

.method public getMeasurementReportPhase()I
    .registers 1

    .line 563
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportPhase:I

    return p0
.end method

.method public getMeasurementReportType()I
    .registers 1

    .line 558
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportType:I

    return p0
.end method

.method public getMinFramesPerRr()I
    .registers 1

    .line 778
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMinFramesPerRr:I

    return p0
.end method

.method public getMtuSize()I
    .registers 1

    .line 782
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMtuSize:I

    return p0
.end method

.method public getMultiNodeMode()I
    .registers 1

    .line 491
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMultiNodeMode:I

    return p0
.end method

.method public getNumOfMsrmtFocusOnAoaAzimuth()I
    .registers 1

    .line 752
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaAzimuth:I

    return p0
.end method

.method public getNumOfMsrmtFocusOnAoaElevation()I
    .registers 1

    .line 756
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaElevation:I

    return p0
.end method

.method public getNumOfMsrmtFocusOnRange()I
    .registers 1

    .line 748
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnRange:I

    return p0
.end method

.method public getPreambleCodeIndex()I
    .registers 1

    .line 577
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleCodeIndex:I

    return p0
.end method

.method public getPreambleDuration()I
    .registers 1

    .line 601
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleDuration:I

    return p0
.end method

.method public getPrfMode()I
    .registers 1

    .line 587
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPrfMode:I

    return p0
.end method

.method public getPsduDataRate()I
    .registers 1

    .line 631
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPsduDataRate:I

    return p0
.end method

.method public getRangeDataNtfAoaAzimuthLower()D
    .registers 3

    .line 711
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthLower:D

    return-wide v0
.end method

.method public getRangeDataNtfAoaAzimuthUpper()D
    .registers 3

    .line 715
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthUpper:D

    return-wide v0
.end method

.method public getRangeDataNtfAoaElevationLower()D
    .registers 3

    .line 719
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationLower:D

    return-wide v0
.end method

.method public getRangeDataNtfAoaElevationUpper()D
    .registers 3

    .line 723
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationUpper:D

    return-wide v0
.end method

.method public getRangeDataNtfConfig()I
    .registers 1

    .line 699
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfConfig:I

    return p0
.end method

.method public getRangeDataNtfProximityFar()I
    .registers 1

    .line 707
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityFar:I

    return p0
.end method

.method public getRangeDataNtfProximityNear()I
    .registers 1

    .line 703
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityNear:I

    return p0
.end method

.method public getRangingErrorStreakTimeoutMs()J
    .registers 3

    .line 760
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingErrorStreakTimeoutMs:Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getRangingIntervalMs()I
    .registers 1

    .line 519
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingIntervalMs:I

    return p0
.end method

.method public getRangingRoundUsage()I
    .registers 1

    .line 486
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingRoundUsage:I

    return p0
.end method

.method public getRangingTimeStruct()I
    .registers 1

    .line 774
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingTimeStruct:I

    return p0
.end method

.method public getReferenceSessionHandle()I
    .registers 1

    .line 830
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceSessionHandle:I

    return p0
.end method

.method public getReferenceTimeBase()I
    .registers 1

    .line 826
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceTimeBase:I

    return p0
.end method

.method public getRframeConfig()I
    .registers 1

    .line 582
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRframeConfig:I

    return p0
.end method

.method public getScheduledMode()I
    .registers 1

    .line 596
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I

    return p0
.end method

.method public getSecureRangingCswLength()I
    .registers 1

    .line 843
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingCswLength:I

    return p0
.end method

.method public getSecureRangingNefaLevel()I
    .registers 1

    .line 839
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingNefaLevel:I

    return p0
.end method

.method public getSessionDataTransferStatusNtfConfig()Z
    .registers 1

    .line 822
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionDataTransferStatusNtfConfig:Z

    return p0
.end method

.method public getSessionId()I
    .registers 1

    .line 466
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionId:I

    return p0
.end method

.method public getSessionKey()[B
    .registers 1

    .line 621
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionKey:[B

    return-object p0
.end method

.method public getSessionOffsetInMicroSeconds()I
    .registers 1

    .line 834
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionOffsetInMicroSeconds:I

    return p0
.end method

.method public getSessionPriority()I
    .registers 1

    .line 536
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionPriority:I

    return p0
.end method

.method public getSessionType()I
    .registers 1

    .line 471
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionType:I

    return p0
.end method

.method public getSfdId()I
    .registers 1

    .line 606
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSfdId:I

    return p0
.end method

.method public getSlotDurationRstu()I
    .registers 1

    .line 511
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotDurationRstu:I

    return p0
.end method

.method public getSlotsPerRangingRound()I
    .registers 1

    .line 515
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotsPerRangingRound:I

    return p0
.end method

.method public getStaticStsIV()[B
    .registers 1

    .line 664
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStaticStsIV:[B

    return-object p0
.end method

.method public getStsConfig()I
    .registers 1

    .line 650
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsConfig:I

    return p0
.end method

.method public getStsLength()I
    .registers 1

    .line 616
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsLength:I

    return p0
.end method

.method public getStsSegmentCount()I
    .registers 1

    .line 611
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsSegmentCount:I

    return p0
.end method

.method public getSubSessionId()I
    .registers 1

    .line 654
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionId:I

    return p0
.end method

.method public getSubsessionKey()[B
    .registers 1

    .line 626
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionKey:[B

    return-object p0
.end method

.method public getUlTdoaDeviceId()[B
    .registers 1

    .line 807
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceId:[B

    return-object p0
.end method

.method public getUlTdoaDeviceIdType()I
    .registers 1

    .line 802
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceIdType:I

    return p0
.end method

.method public getUlTdoaRandomWindowMs()I
    .registers 1

    .line 798
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaRandomWindowMs:I

    return p0
.end method

.method public getUlTdoaTxIntervalMs()I
    .registers 1

    .line 794
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxIntervalMs:I

    return p0
.end method

.method public getUlTdoaTxTimestampType()I
    .registers 1

    .line 811
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxTimestampType:I

    return p0
.end method

.method public getVendorId()[B
    .registers 1

    .line 659
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mVendorId:[B

    return-object p0
.end method

.method public hasAngleOfArrivalAzimuthReport()Z
    .registers 1

    .line 731
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalAzimuthReport:Z

    return p0
.end method

.method public hasAngleOfArrivalElevationReport()Z
    .registers 1

    .line 735
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalElevationReport:Z

    return p0
.end method

.method public hasAngleOfArrivalFigureOfMeritReport()Z
    .registers 1

    .line 739
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalFigureOfMeritReport:Z

    return p0
.end method

.method public hasControlMessage()Z
    .registers 1

    .line 549
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasControlMessage:Z

    return p0
.end method

.method public hasRangingControlPhase()Z
    .registers 1

    .line 553
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingControlPhase:Z

    return p0
.end method

.method public hasRangingResultReportMessage()Z
    .registers 1

    .line 545
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingResultReportMessage:Z

    return p0
.end method

.method public hasTimeOfFlightReport()Z
    .registers 1

    .line 727
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasTimeOfFlightReport:Z

    return p0
.end method

.method public isDiagnosticsEnabled()Z
    .registers 1

    .line 672
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsDiagnosticsEnabled:Z

    return p0
.end method

.method public isKeyRotationEnabled()Z
    .registers 1

    .line 685
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsKeyRotationEnabled:Z

    return p0
.end method

.method public isRssiReportingEnabled()Z
    .registers 1

    .line 668
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsRssiReportingEnabled:Z

    return p0
.end method

.method public isTxAdaptivePayloadPowerEnabled()Z
    .registers 1

    .line 645
    iget-boolean p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsTxAdaptivePayloadPowerEnabled:Z

    return p0
.end method

.method public toBuilder()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1163
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    invoke-direct {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)V

    return-object v0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 9

    .line 877
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 878
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "protocol_version"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 879
    const-string v1, "session_id"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 880
    const-string v1, "session_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 881
    const-string v1, "device_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 882
    const-string v1, "device_role"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceRole:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 883
    const-string v1, "ranging_round_usage"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingRoundUsage:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 884
    const-string v1, "multi_node_mode"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMultiNodeMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 886
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceAddress:Landroid/uwb/UwbAddress;

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

    move-result-wide v1

    const-string v3, "device_address"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 888
    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I

    if-eqz v1, :cond_74

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDestAddressList:Ljava/util/List;

    if-eqz v1, :cond_74

    .line 891
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [J

    .line 893
    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDestAddressList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_59
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/uwb/UwbAddress;

    add-int/lit8 v5, v3, 0x1

    .line 894
    invoke-static {v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

    move-result-wide v6

    aput-wide v6, v1, v3

    move v3, v5

    goto :goto_59

    .line 896
    :cond_6f
    const-string v2, "dest_address_list"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putLongArray(Ljava/lang/String;[J)V

    .line 899
    :cond_74
    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingRoundUsage:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_86

    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceRole:I

    const/16 v2, 0x8

    if-ne v1, v2, :cond_86

    .line 901
    const-string v1, "dltdoa_block_striding"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDlTdoaBlockStriding:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 904
    :cond_86
    const-string v1, "initiation_time_ms"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInitiationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 905
    const-string v1, "absolute_initiation_time_us"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAbsoluteInitiationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 906
    const-string v1, "slot_duration_rstu"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotDurationRstu:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 907
    const-string v1, "slots_per_ranging_round"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotsPerRangingRound:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 908
    const-string v1, "ranging_interval_ms"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingIntervalMs:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 909
    const-string v1, "block_stride_length"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mBlockStrideLength:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 910
    const-string v1, "hopping_mode"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHoppingMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 911
    const-string v1, "max_ranging_round_retries"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxRangingRoundRetries:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 912
    const-string v1, "session_priority"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionPriority:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 913
    const-string v1, "mac_address_mode"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMacAddressMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 914
    const-string v1, "has_result_report_phase"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingResultReportMessage:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 915
    const-string v1, "has_control_message"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasControlMessage:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 916
    const-string v1, "has_ranging_control_phase"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingControlPhase:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 917
    const-string v1, "measurement_report_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 918
    const-string v1, "measurement_report_phase"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportPhase:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 919
    const-string v1, "in_band_termination_attempt_count"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInBandTerminationAttemptCount:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 920
    const-string v1, "channel_number"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mChannelNumber:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 921
    const-string v1, "preamble_code_index"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleCodeIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 922
    const-string v1, "rframe_config"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRframeConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 923
    const-string v1, "prf_mode"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPrfMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 924
    const-string v1, "scheduled_mode"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 925
    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I

    if-nez v1, :cond_128

    .line 926
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mCapSize:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "cap_size_range"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 928
    :cond_128
    const-string v1, "preamble_duration"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleDuration:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 929
    const-string v1, "sfd_id"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSfdId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 930
    const-string v1, "sts_segment_count"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsSegmentCount:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 931
    const-string v1, "sts_length"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsLength:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 932
    const-string v1, "psdu_data_rate"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPsduDataRate:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 933
    const-string v1, "bprf_phr_data_rate"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mBprfPhrDataRate:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 934
    const-string v1, "fcs_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mFcsType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 935
    const-string v1, "is_tx_adaptive_payload_power_enabled"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsTxAdaptivePayloadPowerEnabled:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 937
    const-string v1, "sts_config"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 938
    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsConfig:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_16f

    const/4 v2, 0x4

    if-ne v1, v2, :cond_176

    .line 940
    :cond_16f
    const-string v1, "sub_session_id"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 942
    :cond_176
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionKey:[B

    if-eqz v1, :cond_183

    .line 943
    const-string v2, "session_key"

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 945
    :cond_183
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionKey:[B

    if-eqz v1, :cond_190

    .line 946
    const-string v2, "subsession_key"

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 948
    :cond_190
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mVendorId:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "vendor_id"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 949
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStaticStsIV:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "static_sts_iv"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 950
    const-string v1, "is_rssi_reporting_enabled"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsRssiReportingEnabled:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 951
    const-string v1, "is_diagnostics_enabled"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsDiagnosticsEnabled:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 952
    const-string v1, "diagrams_frame_reports_fields_flags"

    iget-byte v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDiagramsFrameReportsFieldsFlags:B

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 953
    const-string v1, "antenna_mode"

    iget-byte v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAntennaMode:B

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 954
    const-string v1, "is_key_rotation_enabled"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsKeyRotationEnabled:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 955
    const-string v1, "key_rotation_rate"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mKeyRotationRate:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 956
    const-string v1, "aoa_result_request"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaResultRequest:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 957
    const-string v1, "range_data_ntf_config"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 958
    const-string v1, "range_data_ntf_proximity_near"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityNear:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 959
    const-string v1, "range_data_ntf_proximity_far"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityFar:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 960
    const-string v1, "range_data_ntf_aoa_azimuth_lower"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthLower:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 961
    const-string v1, "range_data_ntf_aoa_azimuth_upper"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthUpper:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 962
    const-string v1, "range_data_ntf_aoa_elevation_lower"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationLower:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 963
    const-string v1, "range_data_ntf_aoa_elevation_upper"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationUpper:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 964
    const-string v1, "has_time_of_flight_report"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasTimeOfFlightReport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 965
    const-string v1, "has_angle_of_arrival_azimuth_report"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalAzimuthReport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 966
    const-string v1, "has_angle_of_arrival_elevation_report"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalElevationReport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 968
    const-string v1, "has_angle_of_arrival_figure_of_merit_report"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalFigureOfMeritReport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 971
    const-string v1, "aoa_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 972
    const-string v1, "num_of_msrmt_focus_on_range"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnRange:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 973
    const-string v1, "num_of_msrmt_focus_on_aoa_azimuth"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaAzimuth:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 974
    const-string v1, "num_of_msrmt_focus_on_aoa_elevation"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaElevation:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 975
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingErrorStreakTimeoutMs:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-string v3, "ranging_error_streak_timeout_ms"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 976
    const-string v1, "link_layer_mode"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mLinkLayerMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 977
    const-string v1, "data_repetition_count"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDataRepetitionCount:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 978
    const-string v1, "ranging_time_struct"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingTimeStruct:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 979
    const-string v1, "min_frames_per_rr"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMinFramesPerRr:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 980
    const-string v1, "mtu_size"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMtuSize:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 981
    const-string v1, "inter_frame_interval"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInterFrameInterval:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 982
    const-string v1, "ul_tdoa_tx_interval"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxIntervalMs:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 983
    const-string v1, "ul_tdoa_random_window"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaRandomWindowMs:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 984
    const-string v1, "ul_tdoa_device_id_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceIdType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 985
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceId:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "ul_tdoa_device_id"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 986
    const-string v1, "ul_tdoa_tx_timestamp_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxTimestampType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 987
    const-string v1, "filter_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mFilterType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 988
    const-string v1, "max_number_of_measurements"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxNumberOfMeasurements:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 989
    const-string v1, "session_data_transfer_status_ntf_config"

    iget-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionDataTransferStatusNtfConfig:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 991
    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2cb

    .line 992
    const-string v1, "reference_time_base"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceTimeBase:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 993
    const-string v1, "reference_session_handle"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceSessionHandle:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 994
    const-string v1, "session_offset_in_micro_seconds"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionOffsetInMicroSeconds:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 996
    :cond_2cb
    const-string v1, "secure_ranging_nefa_level"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingNefaLevel:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 997
    const-string v1, "secure_ranging_csw_length"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingCswLength:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 998
    const-string v1, "application_data_endpoint"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mApplicationDataEndpoint:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
