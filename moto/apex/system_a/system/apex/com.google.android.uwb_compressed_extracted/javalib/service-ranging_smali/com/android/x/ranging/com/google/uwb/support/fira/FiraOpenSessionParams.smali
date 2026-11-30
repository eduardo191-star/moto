.class public Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;
.super Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;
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

.field private final mProtocolVersion:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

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
.method private constructor <init>(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;IIIIIILandroid/uwb/UwbAddress;Ljava/util/List;JJIIIIIIIIZZZIIIIIII[BIIIII[B[BIIIZII[B[BZZBBZIIIIIDDDDZZZZIIIILjava/lang/Long;IIIIIIIIII[BIIIZIIIIII)V
    .registers 96

    .line 368
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 369
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mProtocolVersion:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 370
    iput p2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionId:I

    .line 371
    iput p3, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionType:I

    .line 372
    iput p4, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceType:I

    .line 373
    iput p5, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceRole:I

    .line 374
    iput p6, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingRoundUsage:I

    .line 375
    iput p7, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMultiNodeMode:I

    .line 376
    iput-object p8, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceAddress:Landroid/uwb/UwbAddress;

    .line 377
    iput-object p9, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDestAddressList:Ljava/util/List;

    .line 378
    iput-wide p10, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mInitiationTime:J

    .line 379
    iput-wide p12, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAbsoluteInitiationTime:J

    .line 380
    iput p14, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotDurationRstu:I

    .line 381
    iput p15, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotsPerRangingRound:I

    move/from16 p1, p16

    .line 382
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingIntervalMs:I

    move/from16 p1, p17

    .line 383
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mBlockStrideLength:I

    move/from16 p1, p18

    .line 384
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHoppingMode:I

    move/from16 p1, p19

    .line 385
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxRangingRoundRetries:I

    move/from16 p1, p20

    .line 386
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionPriority:I

    move/from16 p1, p21

    .line 387
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMacAddressMode:I

    move/from16 p1, p22

    .line 388
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingResultReportMessage:Z

    move/from16 p1, p23

    .line 389
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasControlMessage:Z

    move/from16 p1, p24

    .line 390
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingControlPhase:Z

    move/from16 p1, p25

    .line 391
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportType:I

    move/from16 p1, p26

    .line 392
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportPhase:I

    move/from16 p1, p27

    .line 393
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mInBandTerminationAttemptCount:I

    move/from16 p1, p28

    .line 394
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mChannelNumber:I

    move/from16 p1, p29

    .line 395
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleCodeIndex:I

    move/from16 p1, p30

    .line 396
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRframeConfig:I

    move/from16 p1, p31

    .line 397
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPrfMode:I

    move-object/from16 p1, p32

    .line 398
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mCapSize:[B

    move/from16 p1, p33

    .line 399
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I

    move/from16 p1, p34

    .line 400
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleDuration:I

    move/from16 p1, p35

    .line 401
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSfdId:I

    move/from16 p1, p36

    .line 402
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsSegmentCount:I

    move/from16 p1, p37

    .line 403
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsLength:I

    move-object/from16 p1, p38

    .line 404
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionKey:[B

    move-object/from16 p1, p39

    .line 405
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionKey:[B

    move/from16 p1, p40

    .line 406
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPsduDataRate:I

    move/from16 p1, p41

    .line 407
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mBprfPhrDataRate:I

    move/from16 p1, p42

    .line 408
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mFcsType:I

    move/from16 p1, p43

    .line 409
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsTxAdaptivePayloadPowerEnabled:Z

    move/from16 p1, p44

    .line 410
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsConfig:I

    move/from16 p1, p45

    .line 411
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionId:I

    move-object/from16 p1, p46

    .line 412
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mVendorId:[B

    move-object/from16 p1, p47

    .line 413
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStaticStsIV:[B

    move/from16 p1, p48

    .line 414
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsRssiReportingEnabled:Z

    move/from16 p1, p49

    .line 415
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsDiagnosticsEnabled:Z

    move/from16 p1, p50

    .line 416
    iput-byte p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDiagramsFrameReportsFieldsFlags:B

    move/from16 p1, p51

    .line 417
    iput-byte p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAntennaMode:B

    move/from16 p1, p52

    .line 418
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsKeyRotationEnabled:Z

    move/from16 p1, p53

    .line 419
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mKeyRotationRate:I

    move/from16 p1, p54

    .line 420
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaResultRequest:I

    move/from16 p1, p55

    .line 421
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfConfig:I

    move/from16 p1, p56

    .line 422
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityNear:I

    move/from16 p1, p57

    .line 423
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityFar:I

    move-wide/from16 p1, p58

    .line 424
    iput-wide p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthLower:D

    move-wide/from16 p1, p60

    .line 425
    iput-wide p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthUpper:D

    move-wide/from16 p1, p62

    .line 426
    iput-wide p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationLower:D

    move-wide/from16 p1, p64

    .line 427
    iput-wide p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationUpper:D

    move/from16 p1, p66

    .line 428
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasTimeOfFlightReport:Z

    move/from16 p1, p67

    .line 429
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalAzimuthReport:Z

    move/from16 p1, p68

    .line 430
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalElevationReport:Z

    move/from16 p1, p69

    .line 431
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalFigureOfMeritReport:Z

    move/from16 p1, p70

    .line 432
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaType:I

    move/from16 p1, p71

    .line 433
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnRange:I

    move/from16 p1, p72

    .line 434
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaAzimuth:I

    move/from16 p1, p73

    .line 435
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaElevation:I

    move-object/from16 p1, p74

    .line 436
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingErrorStreakTimeoutMs:Ljava/lang/Long;

    move/from16 p1, p75

    .line 437
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mLinkLayerMode:I

    move/from16 p1, p76

    .line 438
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDataRepetitionCount:I

    move/from16 p1, p77

    .line 439
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingTimeStruct:I

    move/from16 p1, p78

    .line 440
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMinFramesPerRr:I

    move/from16 p1, p79

    .line 441
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMtuSize:I

    move/from16 p1, p80

    .line 442
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mInterFrameInterval:I

    move/from16 p1, p81

    .line 443
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDlTdoaBlockStriding:I

    move/from16 p1, p82

    .line 444
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxIntervalMs:I

    move/from16 p1, p83

    .line 445
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaRandomWindowMs:I

    move/from16 p1, p84

    .line 446
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceIdType:I

    move-object/from16 p1, p85

    .line 447
    iput-object p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceId:[B

    move/from16 p1, p86

    .line 448
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxTimestampType:I

    move/from16 p1, p87

    .line 449
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mFilterType:I

    move/from16 p1, p88

    .line 450
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxNumberOfMeasurements:I

    move/from16 p1, p89

    .line 451
    iput-boolean p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionDataTransferStatusNtfConfig:Z

    move/from16 p1, p90

    .line 452
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceTimeBase:I

    move/from16 p1, p91

    .line 453
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceSessionHandle:I

    move/from16 p1, p92

    .line 454
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionOffsetInMicroSeconds:I

    move/from16 p1, p93

    .line 455
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingNefaLevel:I

    move/from16 p1, p94

    .line 456
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingCswLength:I

    move/from16 p1, p95

    .line 457
    iput p1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mApplicationDataEndpoint:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;IIIIIILandroid/uwb/UwbAddress;Ljava/util/List;JJIIIIIIIIZZZIIIIIII[BIIIII[B[BIIIZII[B[BZZBBZIIIIIDDDDZZZZIIIILjava/lang/Long;IIIIIIIIII[BIIIZIIIIIILcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$1;)V
    .registers 97

    .line 49
    invoke-direct/range {p0 .. p95}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;-><init>(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;IIIIIILandroid/uwb/UwbAddress;Ljava/util/List;JJIIIIIIIIZZZIIIIIII[BIIIII[B[BIIIZII[B[BZZBBZIIIIIDDDDZZZZIIIILjava/lang/Long;IIIIIIIIII[BIIIZIIIIII)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mProtocolVersion:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

    return-object p0
.end method

.method static synthetic access$100(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionId:I

    return p0
.end method

.method static synthetic access$1000(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)J
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAbsoluteInitiationTime:J

    return-wide v0
.end method

.method static synthetic access$1100(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotDurationRstu:I

    return p0
.end method

.method static synthetic access$1200(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotsPerRangingRound:I

    return p0
.end method

.method static synthetic access$1300(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingIntervalMs:I

    return p0
.end method

.method static synthetic access$1400(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mBlockStrideLength:I

    return p0
.end method

.method static synthetic access$1500(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHoppingMode:I

    return p0
.end method

.method static synthetic access$1600(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxRangingRoundRetries:I

    return p0
.end method

.method static synthetic access$1700(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionPriority:I

    return p0
.end method

.method static synthetic access$1800(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingResultReportMessage:Z

    return p0
.end method

.method static synthetic access$1900(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasControlMessage:Z

    return p0
.end method

.method static synthetic access$200(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionType:I

    return p0
.end method

.method static synthetic access$2000(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingControlPhase:Z

    return p0
.end method

.method static synthetic access$2100(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportType:I

    return p0
.end method

.method static synthetic access$2200(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportPhase:I

    return p0
.end method

.method static synthetic access$2300(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mInBandTerminationAttemptCount:I

    return p0
.end method

.method static synthetic access$2400(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mChannelNumber:I

    return p0
.end method

.method static synthetic access$2500(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleCodeIndex:I

    return p0
.end method

.method static synthetic access$2600(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRframeConfig:I

    return p0
.end method

.method static synthetic access$2700(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPrfMode:I

    return p0
.end method

.method static synthetic access$2800(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I

    return p0
.end method

.method static synthetic access$2900(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mCapSize:[B

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceType:I

    return p0
.end method

.method static synthetic access$3000(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleDuration:I

    return p0
.end method

.method static synthetic access$3100(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSfdId:I

    return p0
.end method

.method static synthetic access$3200(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsSegmentCount:I

    return p0
.end method

.method static synthetic access$3300(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsLength:I

    return p0
.end method

.method static synthetic access$3400(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionKey:[B

    return-object p0
.end method

.method static synthetic access$3500(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionKey:[B

    return-object p0
.end method

.method static synthetic access$3600(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPsduDataRate:I

    return p0
.end method

.method static synthetic access$3700(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mBprfPhrDataRate:I

    return p0
.end method

.method static synthetic access$3800(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mFcsType:I

    return p0
.end method

.method static synthetic access$3900(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsTxAdaptivePayloadPowerEnabled:Z

    return p0
.end method

.method static synthetic access$400(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceRole:I

    return p0
.end method

.method static synthetic access$4000(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsConfig:I

    return p0
.end method

.method static synthetic access$4100(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionId:I

    return p0
.end method

.method static synthetic access$4200(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mVendorId:[B

    return-object p0
.end method

.method static synthetic access$4300(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStaticStsIV:[B

    return-object p0
.end method

.method static synthetic access$4400(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsRssiReportingEnabled:Z

    return p0
.end method

.method static synthetic access$4500(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsDiagnosticsEnabled:Z

    return p0
.end method

.method static synthetic access$4600(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)B
    .registers 1

    .line 49
    iget-byte p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDiagramsFrameReportsFieldsFlags:B

    return p0
.end method

.method static synthetic access$4700(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)B
    .registers 1

    .line 49
    iget-byte p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAntennaMode:B

    return p0
.end method

.method static synthetic access$4800(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsKeyRotationEnabled:Z

    return p0
.end method

.method static synthetic access$4900(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mKeyRotationRate:I

    return p0
.end method

.method static synthetic access$500(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingRoundUsage:I

    return p0
.end method

.method static synthetic access$5000(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaResultRequest:I

    return p0
.end method

.method static synthetic access$5100(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfConfig:I

    return p0
.end method

.method static synthetic access$5200(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityNear:I

    return p0
.end method

.method static synthetic access$5300(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityFar:I

    return p0
.end method

.method static synthetic access$5400(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)D
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthLower:D

    return-wide v0
.end method

.method static synthetic access$5500(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)D
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthUpper:D

    return-wide v0
.end method

.method static synthetic access$5600(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)D
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationLower:D

    return-wide v0
.end method

.method static synthetic access$5700(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)D
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationUpper:D

    return-wide v0
.end method

.method static synthetic access$5800(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasTimeOfFlightReport:Z

    return p0
.end method

.method static synthetic access$5900(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalAzimuthReport:Z

    return p0
.end method

.method static synthetic access$600(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMultiNodeMode:I

    return p0
.end method

.method static synthetic access$6000(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalElevationReport:Z

    return p0
.end method

.method static synthetic access$6100(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalFigureOfMeritReport:Z

    return p0
.end method

.method static synthetic access$6200(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaType:I

    return p0
.end method

.method static synthetic access$6300(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnRange:I

    return p0
.end method

.method static synthetic access$6400(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaAzimuth:I

    return p0
.end method

.method static synthetic access$6500(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaElevation:I

    return p0
.end method

.method static synthetic access$6600(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Ljava/lang/Long;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingErrorStreakTimeoutMs:Ljava/lang/Long;

    return-object p0
.end method

.method static synthetic access$6700(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mLinkLayerMode:I

    return p0
.end method

.method static synthetic access$6800(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDataRepetitionCount:I

    return p0
.end method

.method static synthetic access$6900(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingTimeStruct:I

    return p0
.end method

.method static synthetic access$700(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Landroid/uwb/UwbAddress;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceAddress:Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method static synthetic access$7000(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMinFramesPerRr:I

    return p0
.end method

.method static synthetic access$7100(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMtuSize:I

    return p0
.end method

.method static synthetic access$7200(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mInterFrameInterval:I

    return p0
.end method

.method static synthetic access$7300(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDlTdoaBlockStriding:I

    return p0
.end method

.method static synthetic access$7400(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxIntervalMs:I

    return p0
.end method

.method static synthetic access$7500(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaRandomWindowMs:I

    return p0
.end method

.method static synthetic access$7600(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceIdType:I

    return p0
.end method

.method static synthetic access$7700(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)[B
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceId:[B

    return-object p0
.end method

.method static synthetic access$7800(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxTimestampType:I

    return p0
.end method

.method static synthetic access$7900(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mFilterType:I

    return p0
.end method

.method static synthetic access$800(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Ljava/util/List;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDestAddressList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$8000(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxNumberOfMeasurements:I

    return p0
.end method

.method static synthetic access$8100(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionDataTransferStatusNtfConfig:Z

    return p0
.end method

.method static synthetic access$8200(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceTimeBase:I

    return p0
.end method

.method static synthetic access$8300(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceSessionHandle:I

    return p0
.end method

.method static synthetic access$8400(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionOffsetInMicroSeconds:I

    return p0
.end method

.method static synthetic access$8500(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingNefaLevel:I

    return p0
.end method

.method static synthetic access$8600(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingCswLength:I

    return p0
.end method

.method static synthetic access$8700(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mApplicationDataEndpoint:I

    return p0
.end method

.method static synthetic access$900(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)J
    .registers 3

    .line 49
    iget-wide v0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mInitiationTime:J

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


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getSessionId()I
    .registers 1

    .line 466
    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionId:I

    return p0
.end method

.method public toBuilder()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1163
    new-instance v0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;-><init>(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;)V

    return-object v0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 9

    .line 877
    invoke-super {p0}, Lcom/android/x/ranging/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 878
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mProtocolVersion:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v1}, Lcom/android/x/ranging/com/google/uwb/support/base/ProtocolVersion;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "protocol_version"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 879
    const-string v1, "session_id"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 880
    const-string v1, "session_type"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 881
    const-string v1, "device_type"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 882
    const-string v1, "device_role"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceRole:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 883
    const-string v1, "ranging_round_usage"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingRoundUsage:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 884
    const-string v1, "multi_node_mode"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMultiNodeMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 886
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceAddress:Landroid/uwb/UwbAddress;

    invoke-static {v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

    move-result-wide v1

    const-string v3, "device_address"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 888
    iget v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I

    if-eqz v1, :cond_74

    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDestAddressList:Ljava/util/List;

    if-eqz v1, :cond_74

    .line 891
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [J

    .line 893
    iget-object v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDestAddressList:Ljava/util/List;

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
    invoke-static {v4}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraParams;->uwbAddressToLong(Landroid/uwb/UwbAddress;)J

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
    iget v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingRoundUsage:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_86

    iget v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceRole:I

    const/16 v2, 0x8

    if-ne v1, v2, :cond_86

    .line 901
    const-string v1, "dltdoa_block_striding"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDlTdoaBlockStriding:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 904
    :cond_86
    const-string v1, "initiation_time_ms"

    iget-wide v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mInitiationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 905
    const-string v1, "absolute_initiation_time_us"

    iget-wide v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAbsoluteInitiationTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 906
    const-string v1, "slot_duration_rstu"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotDurationRstu:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 907
    const-string v1, "slots_per_ranging_round"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotsPerRangingRound:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 908
    const-string v1, "ranging_interval_ms"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingIntervalMs:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 909
    const-string v1, "block_stride_length"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mBlockStrideLength:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 910
    const-string v1, "hopping_mode"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHoppingMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 911
    const-string v1, "max_ranging_round_retries"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxRangingRoundRetries:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 912
    const-string v1, "session_priority"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionPriority:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 913
    const-string v1, "mac_address_mode"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMacAddressMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 914
    const-string v1, "has_result_report_phase"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingResultReportMessage:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 915
    const-string v1, "has_control_message"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasControlMessage:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 916
    const-string v1, "has_ranging_control_phase"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingControlPhase:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 917
    const-string v1, "measurement_report_type"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 918
    const-string v1, "measurement_report_phase"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportPhase:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 919
    const-string v1, "in_band_termination_attempt_count"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mInBandTerminationAttemptCount:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 920
    const-string v1, "channel_number"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mChannelNumber:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 921
    const-string v1, "preamble_code_index"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleCodeIndex:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 922
    const-string v1, "rframe_config"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRframeConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 923
    const-string v1, "prf_mode"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPrfMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 924
    const-string v1, "scheduled_mode"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 925
    iget v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I

    if-nez v1, :cond_128

    .line 926
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mCapSize:[B

    invoke-static {v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "cap_size_range"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 928
    :cond_128
    const-string v1, "preamble_duration"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleDuration:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 929
    const-string v1, "sfd_id"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSfdId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 930
    const-string v1, "sts_segment_count"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsSegmentCount:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 931
    const-string v1, "sts_length"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsLength:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 932
    const-string v1, "psdu_data_rate"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mPsduDataRate:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 933
    const-string v1, "bprf_phr_data_rate"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mBprfPhrDataRate:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 934
    const-string v1, "fcs_type"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mFcsType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 935
    const-string v1, "is_tx_adaptive_payload_power_enabled"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsTxAdaptivePayloadPowerEnabled:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 937
    const-string v1, "sts_config"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 938
    iget v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsConfig:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_16f

    const/4 v2, 0x4

    if-ne v1, v2, :cond_176

    .line 940
    :cond_16f
    const-string v1, "sub_session_id"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionId:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 942
    :cond_176
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionKey:[B

    if-eqz v1, :cond_183

    .line 943
    const-string v2, "session_key"

    invoke-static {v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 945
    :cond_183
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionKey:[B

    if-eqz v1, :cond_190

    .line 946
    const-string v2, "subsession_key"

    invoke-static {v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 948
    :cond_190
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mVendorId:[B

    invoke-static {v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "vendor_id"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 949
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mStaticStsIV:[B

    invoke-static {v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "static_sts_iv"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 950
    const-string v1, "is_rssi_reporting_enabled"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsRssiReportingEnabled:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 951
    const-string v1, "is_diagnostics_enabled"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsDiagnosticsEnabled:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 952
    const-string v1, "diagrams_frame_reports_fields_flags"

    iget-byte v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDiagramsFrameReportsFieldsFlags:B

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 953
    const-string v1, "antenna_mode"

    iget-byte v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAntennaMode:B

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 954
    const-string v1, "is_key_rotation_enabled"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsKeyRotationEnabled:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 955
    const-string v1, "key_rotation_rate"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mKeyRotationRate:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 956
    const-string v1, "aoa_result_request"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaResultRequest:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 957
    const-string v1, "range_data_ntf_config"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfConfig:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 958
    const-string v1, "range_data_ntf_proximity_near"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityNear:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 959
    const-string v1, "range_data_ntf_proximity_far"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityFar:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 960
    const-string v1, "range_data_ntf_aoa_azimuth_lower"

    iget-wide v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthLower:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 961
    const-string v1, "range_data_ntf_aoa_azimuth_upper"

    iget-wide v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthUpper:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 962
    const-string v1, "range_data_ntf_aoa_elevation_lower"

    iget-wide v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationLower:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 963
    const-string v1, "range_data_ntf_aoa_elevation_upper"

    iget-wide v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationUpper:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putDouble(Ljava/lang/String;D)V

    .line 964
    const-string v1, "has_time_of_flight_report"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasTimeOfFlightReport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 965
    const-string v1, "has_angle_of_arrival_azimuth_report"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalAzimuthReport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 966
    const-string v1, "has_angle_of_arrival_elevation_report"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalElevationReport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 968
    const-string v1, "has_angle_of_arrival_figure_of_merit_report"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalFigureOfMeritReport:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 971
    const-string v1, "aoa_type"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 972
    const-string v1, "num_of_msrmt_focus_on_range"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnRange:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 973
    const-string v1, "num_of_msrmt_focus_on_aoa_azimuth"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaAzimuth:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 974
    const-string v1, "num_of_msrmt_focus_on_aoa_elevation"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaElevation:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 975
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingErrorStreakTimeoutMs:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-string v3, "ranging_error_streak_timeout_ms"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 976
    const-string v1, "link_layer_mode"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mLinkLayerMode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 977
    const-string v1, "data_repetition_count"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDataRepetitionCount:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 978
    const-string v1, "ranging_time_struct"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingTimeStruct:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 979
    const-string v1, "min_frames_per_rr"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMinFramesPerRr:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 980
    const-string v1, "mtu_size"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMtuSize:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 981
    const-string v1, "inter_frame_interval"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mInterFrameInterval:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 982
    const-string v1, "ul_tdoa_tx_interval"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxIntervalMs:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 983
    const-string v1, "ul_tdoa_random_window"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaRandomWindowMs:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 984
    const-string v1, "ul_tdoa_device_id_type"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceIdType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 985
    iget-object v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceId:[B

    invoke-static {v1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "ul_tdoa_device_id"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 986
    const-string v1, "ul_tdoa_tx_timestamp_type"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxTimestampType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 987
    const-string v1, "filter_type"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mFilterType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 988
    const-string v1, "max_number_of_measurements"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxNumberOfMeasurements:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 989
    const-string v1, "session_data_transfer_status_ntf_config"

    iget-boolean v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionDataTransferStatusNtfConfig:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 991
    iget v1, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2cb

    .line 992
    const-string v1, "reference_time_base"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceTimeBase:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 993
    const-string v1, "reference_session_handle"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceSessionHandle:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 994
    const-string v1, "session_offset_in_micro_seconds"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionOffsetInMicroSeconds:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 996
    :cond_2cb
    const-string v1, "secure_ranging_nefa_level"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingNefaLevel:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 997
    const-string v1, "secure_ranging_csw_length"

    iget v2, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingCswLength:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 998
    const-string v1, "application_data_endpoint"

    iget p0, p0, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->mApplicationDataEndpoint:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
