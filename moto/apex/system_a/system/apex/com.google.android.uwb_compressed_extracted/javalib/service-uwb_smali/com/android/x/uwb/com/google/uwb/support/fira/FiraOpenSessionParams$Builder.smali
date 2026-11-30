.class public final Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
.super Ljava/lang/Object;
.source "FiraOpenSessionParams.java"


# instance fields
.field private mAbsoluteInitiationTime:J

.field private mAntennaMode:B

.field private mAoaResultRequest:I

.field private mAoaType:I

.field private mApplicationDataEndpoint:I

.field private mBlockStrideLength:I

.field private mBprfPhrDataRate:I

.field private mCapSize:[B

.field private mChannelNumber:I

.field private mDataRepetitionCount:I

.field private mDestAddressList:Ljava/util/List;

.field private mDeviceAddress:Landroid/uwb/UwbAddress;

.field private final mDeviceRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private final mDeviceType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mDiagramsFrameReportsFieldsFlags:B

.field private mDlTdoaBlockStriding:I

.field private mFcsType:I

.field private mFilterType:I

.field private mHasAngleOfArrivalAzimuthReport:Z

.field private mHasAngleOfArrivalElevationReport:Z

.field private mHasAngleOfArrivalFigureOfMeritReport:Z

.field private mHasControlMessage:Z

.field private mHasRangingControlPhase:Z

.field private mHasRangingResultReportMessage:Z

.field private mHasTimeOfFlightReport:Z

.field private mHoppingMode:I

.field private mInBandTerminationAttemptCount:I

.field private mInitiationTime:J

.field public mInterFrameInterval:I

.field private mIsDiagnosticsEnabled:Z

.field private mIsKeyRotationEnabled:Z

.field private mIsRssiReportingEnabled:Z

.field private mIsTxAdaptivePayloadPowerEnabled:Z

.field private mKeyRotationRate:I

.field private mLinkLayerMode:I

.field private mMacAddressMode:I

.field private mMaxNumberOfMeasurements:I

.field private mMaxRangingRoundRetries:I

.field private mMeasurementReportPhase:I

.field private mMeasurementReportType:I

.field public mMinFramesPerRr:I

.field public mMtuSize:I

.field private final mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mNumOfMsrmtFocusOnAoaAzimuth:I

.field private mNumOfMsrmtFocusOnAoaElevation:I

.field private mNumOfMsrmtFocusOnRange:I

.field private mPreambleCodeIndex:I

.field private mPreambleDuration:I

.field private mPrfMode:I

.field private final mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mPsduDataRate:I

.field private mRangeDataNtfAoaAzimuthLower:D

.field private mRangeDataNtfAoaAzimuthUpper:D

.field private mRangeDataNtfAoaElevationLower:D

.field private mRangeDataNtfAoaElevationUpper:D

.field private mRangeDataNtfConfig:I

.field private mRangeDataNtfProximityFar:I

.field private mRangeDataNtfProximityNear:I

.field private mRangingErrorStreakTimeoutMs:J

.field private mRangingIntervalMs:I

.field private mRangingRoundUsage:I

.field private mRangingTimeStruct:I

.field private mReferenceSessionHandle:I

.field private mReferenceTimeBase:I

.field private mRframeConfig:I

.field private mScheduledMode:I

.field private mSecureRangingCswLength:I

.field private mSecureRangingNefaLevel:I

.field private mSessionDataTransferStatusNtfConfig:Z

.field private final mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSessionKey:[B

.field private mSessionOffsetInMicroSeconds:I

.field private mSessionPriority:I

.field private mSessionType:I

.field private mSfdId:I

.field private mSlotDurationRstu:I

.field private mSlotsPerRangingRound:I

.field private mStaticStsIV:[B

.field private mStsConfig:I

.field private mStsLength:I

.field private mStsSegmentCount:I

.field private final mSubSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSubsessionKey:[B

.field private mUlTdoaDeviceId:[B

.field private mUlTdoaDeviceIdType:I

.field private mUlTdoaRandomWindowMs:I

.field private mUlTdoaTxIntervalMs:I

.field private mUlTdoaTxTimestampType:I

.field private mVendorId:[B


# direct methods
.method public constructor <init>()V
    .registers 6

    .line 1421
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1168
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 1170
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x0

    .line 1171
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionType:I

    .line 1173
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 1174
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v1, 0x2

    .line 1177
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingRoundUsage:I

    .line 1180
    new-instance v2, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v2, 0x0

    .line 1181
    iput-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceAddress:Landroid/uwb/UwbAddress;

    .line 1182
    iput-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    const-wide/16 v3, 0x0

    .line 1185
    iput-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInitiationTime:J

    .line 1186
    iput-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAbsoluteInitiationTime:J

    const/16 v3, 0x960

    .line 1189
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotDurationRstu:I

    const/16 v3, 0x19

    .line 1192
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotsPerRangingRound:I

    const/16 v3, 0xc8

    .line 1195
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingIntervalMs:I

    .line 1198
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBlockStrideLength:I

    .line 1201
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHoppingMode:I

    .line 1204
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxRangingRoundRetries:I

    const/16 v3, 0x32

    .line 1208
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionPriority:I

    .line 1211
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMacAddressMode:I

    const/4 v3, 0x1

    .line 1214
    iput-boolean v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingResultReportMessage:Z

    .line 1217
    iput-boolean v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasControlMessage:Z

    .line 1220
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingControlPhase:Z

    .line 1223
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportType:I

    .line 1227
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportPhase:I

    .line 1231
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInBandTerminationAttemptCount:I

    const/16 v4, 0x9

    .line 1235
    iput v4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mChannelNumber:I

    const/16 v4, 0xa

    .line 1238
    iput v4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleCodeIndex:I

    const/4 v4, 0x3

    .line 1241
    iput v4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRframeConfig:I

    .line 1244
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPrfMode:I

    .line 1247
    new-array v4, v1, [B

    fill-array-data v4, :array_108

    iput-object v4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mCapSize:[B

    .line 1250
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mScheduledMode:I

    .line 1253
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleDuration:I

    .line 1256
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSfdId:I

    .line 1259
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsSegmentCount:I

    .line 1262
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsLength:I

    .line 1265
    iput-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionKey:[B

    .line 1268
    iput-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubsessionKey:[B

    .line 1271
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPsduDataRate:I

    .line 1274
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBprfPhrDataRate:I

    .line 1277
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFcsType:I

    .line 1280
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsTxAdaptivePayloadPowerEnabled:Z

    .line 1283
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    .line 1289
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 1292
    iput-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mVendorId:[B

    .line 1295
    iput-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStaticStsIV:[B

    .line 1298
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsRssiReportingEnabled:Z

    .line 1301
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsDiagnosticsEnabled:Z

    .line 1304
    iput-byte v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDiagramsFrameReportsFieldsFlags:B

    .line 1307
    iput-byte v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAntennaMode:B

    .line 1310
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsKeyRotationEnabled:Z

    .line 1313
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mKeyRotationRate:I

    .line 1316
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaResultRequest:I

    .line 1320
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfConfig:I

    .line 1323
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    const/16 v1, 0x4e20

    .line 1326
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    const-wide v1, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 1329
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    const-wide v1, 0x400921fb54442d18L    # Math.PI

    .line 1332
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    const-wide v1, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 1335
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    const-wide v1, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 1338
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    .line 1341
    iput-boolean v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasTimeOfFlightReport:Z

    .line 1344
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalAzimuthReport:Z

    .line 1347
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalElevationReport:Z

    .line 1350
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalFigureOfMeritReport:Z

    .line 1353
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaType:I

    .line 1356
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnRange:I

    .line 1357
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaAzimuth:I

    .line 1358
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaElevation:I

    const-wide/16 v1, 0x2710

    .line 1361
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingErrorStreakTimeoutMs:J

    .line 1364
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mLinkLayerMode:I

    .line 1367
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDataRepetitionCount:I

    .line 1370
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingTimeStruct:I

    .line 1373
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMinFramesPerRr:I

    const/16 v1, 0x418

    .line 1376
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMtuSize:I

    .line 1379
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInterFrameInterval:I

    .line 1382
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDlTdoaBlockStriding:I

    const/16 v1, 0x7d0

    .line 1385
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxIntervalMs:I

    .line 1388
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaRandomWindowMs:I

    .line 1391
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceIdType:I

    .line 1397
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxTimestampType:I

    .line 1400
    iput v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFilterType:I

    .line 1402
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxNumberOfMeasurements:I

    .line 1405
    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionDataTransferStatusNtfConfig:Z

    .line 1408
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceTimeBase:I

    .line 1410
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceSessionHandle:I

    .line 1412
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionOffsetInMicroSeconds:I

    .line 1414
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingNefaLevel:I

    const/4 v1, 0x4

    .line 1417
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingCswLength:I

    .line 1419
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mApplicationDataEndpoint:I

    return-void

    nop

    :array_108
    .array-data 1
        0x18t
        0x5t
    .end array-data
.end method

.method public constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;)V
    .registers 13

    .line 1423
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1168
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 1170
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v2, 0x0

    .line 1171
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionType:I

    .line 1173
    new-instance v3, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v3}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 1174
    new-instance v4, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v4}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v5, 0x2

    .line 1177
    iput v5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingRoundUsage:I

    .line 1180
    new-instance v6, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v6}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v6, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v7, 0x0

    .line 1181
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceAddress:Landroid/uwb/UwbAddress;

    .line 1182
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    const-wide/16 v8, 0x0

    .line 1185
    iput-wide v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInitiationTime:J

    .line 1186
    iput-wide v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAbsoluteInitiationTime:J

    const/16 v8, 0x960

    .line 1189
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotDurationRstu:I

    const/16 v8, 0x19

    .line 1192
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotsPerRangingRound:I

    const/16 v8, 0xc8

    .line 1195
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingIntervalMs:I

    .line 1198
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBlockStrideLength:I

    .line 1201
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHoppingMode:I

    .line 1204
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxRangingRoundRetries:I

    const/16 v8, 0x32

    .line 1208
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionPriority:I

    .line 1211
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMacAddressMode:I

    const/4 v8, 0x1

    .line 1214
    iput-boolean v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingResultReportMessage:Z

    .line 1217
    iput-boolean v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasControlMessage:Z

    .line 1220
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingControlPhase:Z

    .line 1223
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportType:I

    .line 1227
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportPhase:I

    .line 1231
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInBandTerminationAttemptCount:I

    const/16 v9, 0x9

    .line 1235
    iput v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mChannelNumber:I

    const/16 v9, 0xa

    .line 1238
    iput v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleCodeIndex:I

    const/4 v9, 0x3

    .line 1241
    iput v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRframeConfig:I

    .line 1244
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPrfMode:I

    .line 1247
    new-array v9, v5, [B

    fill-array-data v9, :array_29e

    iput-object v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mCapSize:[B

    .line 1250
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mScheduledMode:I

    .line 1253
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleDuration:I

    .line 1256
    iput v5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSfdId:I

    .line 1259
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsSegmentCount:I

    .line 1262
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsLength:I

    .line 1265
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionKey:[B

    .line 1268
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubsessionKey:[B

    .line 1271
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPsduDataRate:I

    .line 1274
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBprfPhrDataRate:I

    .line 1277
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFcsType:I

    .line 1280
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsTxAdaptivePayloadPowerEnabled:Z

    .line 1283
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    .line 1289
    new-instance v5, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v5}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 1292
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mVendorId:[B

    .line 1295
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStaticStsIV:[B

    .line 1298
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsRssiReportingEnabled:Z

    .line 1301
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsDiagnosticsEnabled:Z

    .line 1304
    iput-byte v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDiagramsFrameReportsFieldsFlags:B

    .line 1307
    iput-byte v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAntennaMode:B

    .line 1310
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsKeyRotationEnabled:Z

    .line 1313
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mKeyRotationRate:I

    .line 1316
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaResultRequest:I

    .line 1320
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfConfig:I

    .line 1323
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    const/16 v7, 0x4e20

    .line 1326
    iput v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    const-wide v9, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 1329
    iput-wide v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    const-wide v9, 0x400921fb54442d18L    # Math.PI

    .line 1332
    iput-wide v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    const-wide v9, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 1335
    iput-wide v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    const-wide v9, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 1338
    iput-wide v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    .line 1341
    iput-boolean v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasTimeOfFlightReport:Z

    .line 1344
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalAzimuthReport:Z

    .line 1347
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalElevationReport:Z

    .line 1350
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalFigureOfMeritReport:Z

    .line 1353
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaType:I

    .line 1356
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnRange:I

    .line 1357
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaAzimuth:I

    .line 1358
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaElevation:I

    const-wide/16 v9, 0x2710

    .line 1361
    iput-wide v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingErrorStreakTimeoutMs:J

    .line 1364
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mLinkLayerMode:I

    .line 1367
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDataRepetitionCount:I

    .line 1370
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingTimeStruct:I

    .line 1373
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMinFramesPerRr:I

    const/16 v7, 0x418

    .line 1376
    iput v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMtuSize:I

    .line 1379
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInterFrameInterval:I

    .line 1382
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDlTdoaBlockStriding:I

    const/16 v7, 0x7d0

    .line 1385
    iput v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxIntervalMs:I

    .line 1388
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaRandomWindowMs:I

    .line 1391
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceIdType:I

    .line 1397
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxTimestampType:I

    .line 1400
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFilterType:I

    .line 1402
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxNumberOfMeasurements:I

    .line 1405
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionDataTransferStatusNtfConfig:Z

    .line 1408
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceTimeBase:I

    .line 1410
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceSessionHandle:I

    .line 1412
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionOffsetInMicroSeconds:I

    .line 1414
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingNefaLevel:I

    const/4 v7, 0x4

    .line 1417
    iput v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingCswLength:I

    .line 1419
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mApplicationDataEndpoint:I

    .line 1424
    iget-object v2, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1425
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v1, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1426
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionType:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionType:I

    .line 1427
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v3, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1428
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v4, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1429
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingRoundUsage:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingRoundUsage:I

    .line 1430
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v6, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1431
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceAddress:Landroid/uwb/UwbAddress;

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceAddress:Landroid/uwb/UwbAddress;

    .line 1432
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    .line 1433
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInitiationTime:J

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInitiationTime:J

    .line 1434
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAbsoluteInitiationTime:J

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAbsoluteInitiationTime:J

    .line 1435
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotDurationRstu:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotDurationRstu:I

    .line 1436
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotsPerRangingRound:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotsPerRangingRound:I

    .line 1437
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingIntervalMs:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingIntervalMs:I

    .line 1438
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBlockStrideLength:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBlockStrideLength:I

    .line 1439
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHoppingMode:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHoppingMode:I

    .line 1440
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxRangingRoundRetries:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxRangingRoundRetries:I

    .line 1441
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionPriority:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionPriority:I

    .line 1442
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMacAddressMode:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMacAddressMode:I

    .line 1443
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingResultReportMessage:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingResultReportMessage:Z

    .line 1444
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasControlMessage:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasControlMessage:Z

    .line 1445
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingControlPhase:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingControlPhase:Z

    .line 1446
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportType:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportType:I

    .line 1447
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportPhase:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportPhase:I

    .line 1448
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInBandTerminationAttemptCount:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInBandTerminationAttemptCount:I

    .line 1449
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mChannelNumber:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mChannelNumber:I

    .line 1450
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleCodeIndex:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleCodeIndex:I

    .line 1451
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRframeConfig:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRframeConfig:I

    .line 1452
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPrfMode:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPrfMode:I

    .line 1453
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mScheduledMode:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mScheduledMode:I

    .line 1454
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mScheduledMode:I

    if-nez v0, :cond_1a9

    .line 1455
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mCapSize:[B

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mCapSize:[B

    .line 1457
    :cond_1a9
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleDuration:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleDuration:I

    .line 1458
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSfdId:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSfdId:I

    .line 1459
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsSegmentCount:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsSegmentCount:I

    .line 1460
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsLength:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsLength:I

    .line 1461
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionKey:[B

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionKey:[B

    .line 1462
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubsessionKey:[B

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubsessionKey:[B

    .line 1463
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPsduDataRate:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPsduDataRate:I

    .line 1464
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBprfPhrDataRate:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBprfPhrDataRate:I

    .line 1465
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFcsType:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFcsType:I

    .line 1466
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsTxAdaptivePayloadPowerEnabled:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsTxAdaptivePayloadPowerEnabled:Z

    .line 1467
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    .line 1468
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->isSet()Z

    move-result v0

    if-eqz v0, :cond_1e8

    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v5, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1469
    :cond_1e8
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mVendorId:[B

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mVendorId:[B

    .line 1470
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStaticStsIV:[B

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStaticStsIV:[B

    .line 1471
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsRssiReportingEnabled:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsRssiReportingEnabled:Z

    .line 1472
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsDiagnosticsEnabled:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsDiagnosticsEnabled:Z

    .line 1473
    iget-byte v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDiagramsFrameReportsFieldsFlags:B

    iput-byte v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDiagramsFrameReportsFieldsFlags:B

    .line 1474
    iget-byte v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAntennaMode:B

    iput-byte v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAntennaMode:B

    .line 1475
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsKeyRotationEnabled:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsKeyRotationEnabled:Z

    .line 1476
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mKeyRotationRate:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mKeyRotationRate:I

    .line 1477
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaResultRequest:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaResultRequest:I

    .line 1478
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfConfig:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfConfig:I

    .line 1479
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    .line 1480
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    .line 1481
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    .line 1482
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    .line 1483
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    .line 1484
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    .line 1485
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasTimeOfFlightReport:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasTimeOfFlightReport:Z

    .line 1486
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalAzimuthReport:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalAzimuthReport:Z

    .line 1487
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalElevationReport:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalElevationReport:Z

    .line 1488
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalFigureOfMeritReport:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalFigureOfMeritReport:Z

    .line 1489
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaType:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaType:I

    .line 1490
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnRange:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnRange:I

    .line 1491
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaAzimuth:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaAzimuth:I

    .line 1492
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaElevation:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaElevation:I

    .line 1493
    iget-wide v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingErrorStreakTimeoutMs:J

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingErrorStreakTimeoutMs:J

    .line 1494
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mLinkLayerMode:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mLinkLayerMode:I

    .line 1495
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDataRepetitionCount:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDataRepetitionCount:I

    .line 1496
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingTimeStruct:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingTimeStruct:I

    .line 1497
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMinFramesPerRr:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMinFramesPerRr:I

    .line 1498
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMtuSize:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMtuSize:I

    .line 1499
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInterFrameInterval:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInterFrameInterval:I

    .line 1500
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDlTdoaBlockStriding:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDlTdoaBlockStriding:I

    .line 1501
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxIntervalMs:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxIntervalMs:I

    .line 1502
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaRandomWindowMs:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaRandomWindowMs:I

    .line 1503
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceIdType:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceIdType:I

    .line 1504
    iget-object v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceId:[B

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceId:[B

    .line 1505
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxTimestampType:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxTimestampType:I

    .line 1506
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxNumberOfMeasurements:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxNumberOfMeasurements:I

    .line 1507
    iget-boolean v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionDataTransferStatusNtfConfig:Z

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionDataTransferStatusNtfConfig:Z

    .line 1508
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceTimeBase:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceTimeBase:I

    .line 1509
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceSessionHandle:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceSessionHandle:I

    .line 1510
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionOffsetInMicroSeconds:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionOffsetInMicroSeconds:I

    .line 1511
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingNefaLevel:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingNefaLevel:I

    .line 1512
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingCswLength:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingCswLength:I

    .line 1513
    iget p1, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mApplicationDataEndpoint:I

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mApplicationDataEndpoint:I

    return-void

    nop

    :array_29e
    .array-data 1
        0x18t
        0x5t
    .end array-data
.end method

.method public constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)V
    .registers 13

    .line 1516
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1168
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 1170
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v2, 0x0

    .line 1171
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionType:I

    .line 1173
    new-instance v3, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v3}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 1174
    new-instance v4, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v4}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v5, 0x2

    .line 1177
    iput v5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingRoundUsage:I

    .line 1180
    new-instance v6, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v6}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v6, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v7, 0x0

    .line 1181
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceAddress:Landroid/uwb/UwbAddress;

    .line 1182
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    const-wide/16 v8, 0x0

    .line 1185
    iput-wide v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInitiationTime:J

    .line 1186
    iput-wide v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAbsoluteInitiationTime:J

    const/16 v8, 0x960

    .line 1189
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotDurationRstu:I

    const/16 v8, 0x19

    .line 1192
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotsPerRangingRound:I

    const/16 v8, 0xc8

    .line 1195
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingIntervalMs:I

    .line 1198
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBlockStrideLength:I

    .line 1201
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHoppingMode:I

    .line 1204
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxRangingRoundRetries:I

    const/16 v8, 0x32

    .line 1208
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionPriority:I

    .line 1211
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMacAddressMode:I

    const/4 v8, 0x1

    .line 1214
    iput-boolean v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingResultReportMessage:Z

    .line 1217
    iput-boolean v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasControlMessage:Z

    .line 1220
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingControlPhase:Z

    .line 1223
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportType:I

    .line 1227
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportPhase:I

    .line 1231
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInBandTerminationAttemptCount:I

    const/16 v9, 0x9

    .line 1235
    iput v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mChannelNumber:I

    const/16 v9, 0xa

    .line 1238
    iput v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleCodeIndex:I

    const/4 v9, 0x3

    .line 1241
    iput v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRframeConfig:I

    .line 1244
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPrfMode:I

    .line 1247
    new-array v9, v5, [B

    fill-array-data v9, :array_340

    iput-object v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mCapSize:[B

    .line 1250
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mScheduledMode:I

    .line 1253
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleDuration:I

    .line 1256
    iput v5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSfdId:I

    .line 1259
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsSegmentCount:I

    .line 1262
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsLength:I

    .line 1265
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionKey:[B

    .line 1268
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubsessionKey:[B

    .line 1271
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPsduDataRate:I

    .line 1274
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBprfPhrDataRate:I

    .line 1277
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFcsType:I

    .line 1280
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsTxAdaptivePayloadPowerEnabled:Z

    .line 1283
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    .line 1289
    new-instance v5, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v5}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 1292
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mVendorId:[B

    .line 1295
    iput-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStaticStsIV:[B

    .line 1298
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsRssiReportingEnabled:Z

    .line 1301
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsDiagnosticsEnabled:Z

    .line 1304
    iput-byte v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDiagramsFrameReportsFieldsFlags:B

    .line 1307
    iput-byte v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAntennaMode:B

    .line 1310
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsKeyRotationEnabled:Z

    .line 1313
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mKeyRotationRate:I

    .line 1316
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaResultRequest:I

    .line 1320
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfConfig:I

    .line 1323
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    const/16 v7, 0x4e20

    .line 1326
    iput v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    const-wide v9, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    .line 1329
    iput-wide v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    const-wide v9, 0x400921fb54442d18L    # Math.PI

    .line 1332
    iput-wide v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    const-wide v9, -0x4006de04abbbd2e8L    # -1.5707963267948966

    .line 1335
    iput-wide v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    const-wide v9, 0x3ff921fb54442d18L    # 1.5707963267948966

    .line 1338
    iput-wide v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    .line 1341
    iput-boolean v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasTimeOfFlightReport:Z

    .line 1344
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalAzimuthReport:Z

    .line 1347
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalElevationReport:Z

    .line 1350
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalFigureOfMeritReport:Z

    .line 1353
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaType:I

    .line 1356
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnRange:I

    .line 1357
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaAzimuth:I

    .line 1358
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaElevation:I

    const-wide/16 v9, 0x2710

    .line 1361
    iput-wide v9, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingErrorStreakTimeoutMs:J

    .line 1364
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mLinkLayerMode:I

    .line 1367
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDataRepetitionCount:I

    .line 1370
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingTimeStruct:I

    .line 1373
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMinFramesPerRr:I

    const/16 v7, 0x418

    .line 1376
    iput v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMtuSize:I

    .line 1379
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInterFrameInterval:I

    .line 1382
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDlTdoaBlockStriding:I

    const/16 v7, 0x7d0

    .line 1385
    iput v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxIntervalMs:I

    .line 1388
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaRandomWindowMs:I

    .line 1391
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceIdType:I

    .line 1397
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxTimestampType:I

    .line 1400
    iput v8, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFilterType:I

    .line 1402
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxNumberOfMeasurements:I

    .line 1405
    iput-boolean v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionDataTransferStatusNtfConfig:Z

    .line 1408
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceTimeBase:I

    .line 1410
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceSessionHandle:I

    .line 1412
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionOffsetInMicroSeconds:I

    .line 1414
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingNefaLevel:I

    const/4 v7, 0x4

    .line 1417
    iput v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingCswLength:I

    .line 1419
    iput v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mApplicationDataEndpoint:I

    .line 1517
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1518
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionId:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1519
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionType:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionType:I

    .line 1520
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceType:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1521
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceRole:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1522
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingRoundUsage:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingRoundUsage:I

    .line 1523
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMultiNodeMode:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1524
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDeviceAddress:Landroid/uwb/UwbAddress;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Landroid/uwb/UwbAddress;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceAddress:Landroid/uwb/UwbAddress;

    .line 1525
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDestAddressList:Ljava/util/List;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    .line 1526
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInitiationTime:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInitiationTime:J

    .line 1527
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAbsoluteInitiationTime:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$1000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAbsoluteInitiationTime:J

    .line 1528
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotDurationRstu:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$1100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotDurationRstu:I

    .line 1529
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSlotsPerRangingRound:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$1200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotsPerRangingRound:I

    .line 1530
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingIntervalMs:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$1300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingIntervalMs:I

    .line 1531
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mBlockStrideLength:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$1400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBlockStrideLength:I

    .line 1532
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHoppingMode:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$1500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHoppingMode:I

    .line 1533
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxRangingRoundRetries:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$1600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxRangingRoundRetries:I

    .line 1534
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionPriority:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$1700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionPriority:I

    .line 1535
    iget v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMacAddressMode:I

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMacAddressMode:I

    .line 1536
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingResultReportMessage:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$1800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingResultReportMessage:Z

    .line 1537
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasControlMessage:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$1900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasControlMessage:Z

    .line 1538
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasRangingControlPhase:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$2000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingControlPhase:Z

    .line 1539
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportType:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$2100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportType:I

    .line 1540
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMeasurementReportPhase:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$2200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportPhase:I

    .line 1541
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInBandTerminationAttemptCount:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$2300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInBandTerminationAttemptCount:I

    .line 1542
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mChannelNumber:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$2400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mChannelNumber:I

    .line 1543
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleCodeIndex:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$2500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleCodeIndex:I

    .line 1544
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRframeConfig:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$2600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRframeConfig:I

    .line 1545
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPrfMode:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$2700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPrfMode:I

    .line 1546
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$2800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mScheduledMode:I

    .line 1547
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mScheduledMode:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$2800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    if-nez v0, :cond_1d9

    .line 1548
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mCapSize:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$2900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mCapSize:[B

    .line 1550
    :cond_1d9
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPreambleDuration:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$3000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleDuration:I

    .line 1551
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSfdId:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$3100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSfdId:I

    .line 1552
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsSegmentCount:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$3200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsSegmentCount:I

    .line 1553
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsLength:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$3300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsLength:I

    .line 1554
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionKey:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$3400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionKey:[B

    .line 1555
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionKey:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$3500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubsessionKey:[B

    .line 1556
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mPsduDataRate:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$3600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPsduDataRate:I

    .line 1557
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mBprfPhrDataRate:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$3700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBprfPhrDataRate:I

    .line 1558
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mFcsType:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$3800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFcsType:I

    .line 1559
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsTxAdaptivePayloadPowerEnabled:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$3900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsTxAdaptivePayloadPowerEnabled:Z

    .line 1560
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStsConfig:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$4000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    .line 1561
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSubSessionId:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$4100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 1562
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mVendorId:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$4200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mVendorId:[B

    .line 1563
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mStaticStsIV:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$4300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStaticStsIV:[B

    .line 1564
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsRssiReportingEnabled:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$4400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsRssiReportingEnabled:Z

    .line 1565
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsDiagnosticsEnabled:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$4500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsDiagnosticsEnabled:Z

    .line 1566
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDiagramsFrameReportsFieldsFlags:B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$4600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)B

    move-result v0

    iput-byte v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDiagramsFrameReportsFieldsFlags:B

    .line 1567
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAntennaMode:B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$4700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)B

    move-result v0

    iput-byte v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAntennaMode:B

    .line 1568
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mIsKeyRotationEnabled:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$4800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsKeyRotationEnabled:Z

    .line 1569
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mKeyRotationRate:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$4900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mKeyRotationRate:I

    .line 1570
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaResultRequest:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$5000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaResultRequest:I

    .line 1571
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfConfig:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$5100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfConfig:I

    .line 1572
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityNear:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$5200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    .line 1573
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfProximityFar:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$5300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    .line 1574
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthLower:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$5400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    .line 1575
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaAzimuthUpper:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$5500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    .line 1576
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationLower:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$5600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    .line 1577
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangeDataNtfAoaElevationUpper:D
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$5700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    .line 1578
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasTimeOfFlightReport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$5800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasTimeOfFlightReport:Z

    .line 1579
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalAzimuthReport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$5900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalAzimuthReport:Z

    .line 1580
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalElevationReport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$6000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalElevationReport:Z

    .line 1581
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mHasAngleOfArrivalFigureOfMeritReport:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$6100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalFigureOfMeritReport:Z

    .line 1582
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mAoaType:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$6200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaType:I

    .line 1583
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnRange:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$6300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnRange:I

    .line 1584
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaAzimuth:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$6400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaAzimuth:I

    .line 1585
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mNumOfMsrmtFocusOnAoaElevation:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$6500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaElevation:I

    .line 1586
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingErrorStreakTimeoutMs:Ljava/lang/Long;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$6600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingErrorStreakTimeoutMs:J

    .line 1587
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mLinkLayerMode:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$6700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mLinkLayerMode:I

    .line 1588
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDataRepetitionCount:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$6800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDataRepetitionCount:I

    .line 1589
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mRangingTimeStruct:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$6900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingTimeStruct:I

    .line 1590
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMinFramesPerRr:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$7000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMinFramesPerRr:I

    .line 1591
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMtuSize:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$7100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMtuSize:I

    .line 1592
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mInterFrameInterval:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$7200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInterFrameInterval:I

    .line 1593
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mDlTdoaBlockStriding:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$7300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDlTdoaBlockStriding:I

    .line 1594
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxIntervalMs:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$7400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxIntervalMs:I

    .line 1595
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaRandomWindowMs:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$7500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaRandomWindowMs:I

    .line 1596
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceIdType:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$7600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceIdType:I

    .line 1597
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaDeviceId:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$7700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceId:[B

    .line 1598
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mUlTdoaTxTimestampType:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$7800(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxTimestampType:I

    .line 1599
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mFilterType:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$7900(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFilterType:I

    .line 1600
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mMaxNumberOfMeasurements:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$8000(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxNumberOfMeasurements:I

    .line 1601
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionDataTransferStatusNtfConfig:Z
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$8100(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionDataTransferStatusNtfConfig:Z

    .line 1602
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceTimeBase:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$8200(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceTimeBase:I

    .line 1603
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mReferenceSessionHandle:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$8300(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceSessionHandle:I

    .line 1604
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSessionOffsetInMicroSeconds:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$8400(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionOffsetInMicroSeconds:I

    .line 1605
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingNefaLevel:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$8500(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingNefaLevel:I

    .line 1606
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mSecureRangingCswLength:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$8600(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingCswLength:I

    .line 1607
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->mApplicationDataEndpoint:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->access$8700(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mApplicationDataEndpoint:I

    return-void

    nop

    :array_340
    .array-data 1
        0x18t
        0x5t
    .end array-data
.end method

.method public static asUnsigned(J)I
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz v0, :cond_a

    move v0, v2

    goto :goto_b

    :cond_a
    move v0, v1

    .line 2376
    :goto_b
    const-string v3, "Input was negative"

    invoke-static {v0, v3}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    const-wide v3, 0x100000000L

    cmp-long v0, p0, v3

    if-gez v0, :cond_1a

    move v1, v2

    .line 2377
    :cond_1a
    const-string v0, "Input does not fit in an unsigned 32 bit integer"

    invoke-static {v1, v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 2379
    invoke-static {p0, p1}, Lcom/android/x/uwb/com/google/common/primitives/Longs;->toByteArray(J)[B

    move-result-object p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p0

    return p0
.end method

.method private checkAddress()V
    .registers 8

    .line 2196
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMacAddressMode:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_c

    if-ne v0, v1, :cond_a

    goto :goto_c

    :cond_a
    move v0, v2

    goto :goto_d

    :cond_c
    :goto_c
    move v0, v3

    :goto_d
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2200
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMacAddressMode:I

    if-ne v0, v1, :cond_17

    const/16 v0, 0x8

    goto :goto_18

    :cond_17
    move v0, v1

    .line 2205
    :goto_18
    iget-object v4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceAddress:Landroid/uwb/UwbAddress;

    if-eqz v4, :cond_1e

    move v4, v3

    goto :goto_1f

    :cond_1e
    move v4, v2

    :goto_1f
    invoke-static {v4}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2206
    iget-object v4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceAddress:Landroid/uwb/UwbAddress;

    invoke-virtual {v4}, Landroid/uwb/UwbAddress;->size()I

    move-result v4

    if-ne v4, v0, :cond_2c

    move v4, v3

    goto :goto_2d

    :cond_2c
    move v4, v2

    :goto_2d
    invoke-static {v4}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2207
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->isTimeScheduledTwrSession()Z

    move-result v4

    if-eqz v4, :cond_67

    iget v4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    const/4 v5, 0x4

    if-eq v4, v5, :cond_67

    .line 2209
    iget-object v4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    invoke-static {v4}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2210
    iget-object v4, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_46
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_67

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/uwb/UwbAddress;

    if-eqz v5, :cond_56

    move v6, v3

    goto :goto_57

    :cond_56
    move v6, v2

    .line 2211
    :goto_57
    invoke-static {v6}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2212
    invoke-virtual {v5}, Landroid/uwb/UwbAddress;->size()I

    move-result v5

    if-ne v5, v0, :cond_62

    move v5, v3

    goto :goto_63

    :cond_62
    move v5, v2

    :goto_63
    invoke-static {v5}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    goto :goto_46

    .line 2216
    :cond_67
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMacAddressMode:I

    .line 2226
    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceAddress:Landroid/uwb/UwbAddress;

    if-ne v0, v1, :cond_a6

    .line 2217
    invoke-virtual {v2}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object v0

    .line 2218
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->getExtendedForbiddenAddress()[B

    move-result-object v1

    .line 2217
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    xor-int/2addr v0, v3

    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2219
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->isTimeScheduledTwrSession()Z

    move-result v0

    if-eqz v0, :cond_df

    .line 2220
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_89
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_df

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/uwb/UwbAddress;

    .line 2221
    invoke-virtual {v0}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object v0

    .line 2222
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->getExtendedForbiddenAddress()[B

    move-result-object v1

    .line 2221
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    xor-int/2addr v0, v3

    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    goto :goto_89

    .line 2226
    :cond_a6
    invoke-virtual {v2}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object v0

    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->getShortForbiddenAddress()[B

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    xor-int/2addr v0, v3

    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2227
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->isTimeScheduledTwrSession()Z

    move-result v0

    if-eqz v0, :cond_df

    .line 2228
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_c2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_df

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/uwb/UwbAddress;

    .line 2229
    invoke-virtual {v0}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object v0

    .line 2230
    invoke-static {}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->getShortForbiddenAddress()[B

    move-result-object v1

    .line 2229
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    xor-int/2addr v0, v3

    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    goto :goto_c2

    :cond_df
    return-void
.end method

.method private checkDlTdoaParameters()V
    .registers 4

    .line 2338
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_38

    .line 2339
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_18

    move v0, v2

    goto :goto_19

    :cond_18
    move v0, v1

    :goto_19
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2340
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_2c

    move v0, v2

    goto :goto_2d

    :cond_2c
    move v0, v1

    :goto_2d
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2341
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRframeConfig:I

    if-ne p0, v2, :cond_35

    move v1, v2

    :cond_35
    invoke-static {v1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    :cond_38
    return-void
.end method

.method private checkInterleavingRatio()V
    .registers 6

    .line 2268
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaResultRequest:I

    .line 2274
    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnRange:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0xf0

    if-eq v0, v4, :cond_25

    if-nez v1, :cond_e

    move v0, v3

    goto :goto_f

    :cond_e
    move v0, v2

    .line 2269
    :goto_f
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2270
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaAzimuth:I

    if-nez v0, :cond_18

    move v0, v3

    goto :goto_19

    :cond_18
    move v0, v2

    :goto_19
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2271
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaElevation:I

    if-nez p0, :cond_21

    move v2, v3

    :cond_21
    invoke-static {v2}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    :cond_25
    if-gtz v1, :cond_2f

    .line 2274
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaAzimuth:I

    if-gtz v0, :cond_2f

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaElevation:I

    if-lez p0, :cond_30

    :cond_2f
    move v2, v3

    :cond_30
    invoke-static {v2}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void
.end method

.method private checkRangeDataNtfConfig()V
    .registers 15

    .line 2281
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfConfig:I

    const-wide v1, 0x3ff921fb54442d18L    # 1.5707963267948966

    const-wide v3, -0x4006de04abbbd2e8L    # -1.5707963267948966

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    const-wide v7, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    const/16 v9, 0x4e20

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-nez v0, :cond_5f

    .line 2282
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_22

    move v0, v11

    goto :goto_23

    :cond_22
    move v0, v10

    :goto_23
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2284
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    if-ne v0, v9, :cond_2c

    move v0, v11

    goto :goto_2d

    :cond_2c
    move v0, v10

    :goto_2d
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2286
    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_38

    move v0, v11

    goto :goto_39

    :cond_38
    move v0, v10

    :goto_39
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2288
    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_44

    move v0, v11

    goto :goto_45

    :cond_44
    move v0, v10

    :goto_45
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2290
    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_50

    move v0, v11

    goto :goto_51

    :cond_50
    move v0, v10

    :goto_51
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2292
    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    cmpl-double p0, v3, v1

    if-nez p0, :cond_5b

    move v10, v11

    :cond_5b
    invoke-static {v10}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    :cond_5f
    const/4 v12, 0x2

    if-eq v0, v12, :cond_cc

    const/4 v12, 0x5

    if-ne v0, v12, :cond_67

    goto/16 :goto_cc

    :cond_67
    const/4 v12, 0x3

    if-eq v0, v12, :cond_9b

    const/4 v12, 0x6

    if-ne v0, v12, :cond_6e

    goto :goto_9b

    :cond_6e
    const/4 v12, 0x4

    if-eq v0, v12, :cond_76

    const/4 v12, 0x7

    if-ne v0, v12, :cond_75

    goto :goto_76

    :cond_75
    return-void

    .line 2324
    :cond_76
    :goto_76
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_96

    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    if-ne v0, v9, :cond_96

    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_96

    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_96

    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_96

    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    cmpl-double p0, v3, v1

    if-eqz p0, :cond_97

    :cond_96
    move v10, v11

    :cond_97
    invoke-static {v10}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    .line 2309
    :cond_9b
    :goto_9b
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_a1

    move v0, v11

    goto :goto_a2

    :cond_a1
    move v0, v10

    :goto_a2
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2311
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    if-ne v0, v9, :cond_ab

    move v0, v11

    goto :goto_ac

    :cond_ab
    move v0, v10

    :goto_ac
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2313
    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_c7

    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_c7

    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_c7

    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    cmpl-double p0, v3, v1

    if-eqz p0, :cond_c8

    :cond_c7
    move v10, v11

    :cond_c8
    invoke-static {v10}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void

    .line 2296
    :cond_cc
    :goto_cc
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    if-nez v0, :cond_d7

    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    if-eq v0, v9, :cond_d5

    goto :goto_d7

    :cond_d5
    move v0, v10

    goto :goto_d8

    :cond_d7
    :goto_d7
    move v0, v11

    :goto_d8
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2299
    iget-wide v12, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    cmpl-double v0, v12, v7

    if-nez v0, :cond_e3

    move v0, v11

    goto :goto_e4

    :cond_e3
    move v0, v10

    :goto_e4
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2301
    iget-wide v7, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    cmpl-double v0, v7, v5

    if-nez v0, :cond_ef

    move v0, v11

    goto :goto_f0

    :cond_ef
    move v0, v10

    :goto_f0
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2303
    iget-wide v5, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    cmpl-double v0, v5, v3

    if-nez v0, :cond_fb

    move v0, v11

    goto :goto_fc

    :cond_fb
    move v0, v10

    :goto_fc
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2305
    iget-wide v3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    cmpl-double p0, v3, v1

    if-nez p0, :cond_106

    move v10, v11

    :cond_106
    invoke-static {v10}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void
.end method

.method private checkStsConfig()V
    .registers 8

    .line 2237
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_32

    .line 2239
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mVendorId:[B

    if-eqz v0, :cond_d

    move v0, v2

    goto :goto_e

    :cond_d
    move v0, v3

    :goto_e
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2240
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mVendorId:[B

    array-length v0, v0

    if-ne v0, v1, :cond_18

    move v0, v2

    goto :goto_19

    :cond_18
    move v0, v3

    :goto_19
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2241
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStaticStsIV:[B

    if-eqz v0, :cond_22

    move v0, v2

    goto :goto_23

    :cond_22
    move v0, v3

    :goto_23
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2242
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStaticStsIV:[B

    array-length v0, v0

    const/4 v4, 0x6

    if-ne v0, v4, :cond_2e

    move v0, v2

    goto :goto_2f

    :cond_2e
    move v0, v3

    :goto_2f
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2245
    :cond_32
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    const/4 v4, 0x4

    if-eq v0, v1, :cond_39

    if-ne v0, v4, :cond_51

    :cond_39
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 2247
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_51

    .line 2250
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->isSet()Z

    move-result v0

    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    goto :goto_5a

    .line 2252
    :cond_51
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 2255
    :goto_5a
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    const/4 v1, 0x3

    const/16 v5, 0x20

    const/16 v6, 0x10

    if-ne v0, v1, :cond_74

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionKey:[B

    if-eqz v0, :cond_74

    .line 2256
    array-length v1, v0

    if-eq v1, v6, :cond_70

    array-length v0, v0

    if-ne v0, v5, :cond_6e

    goto :goto_70

    :cond_6e
    move v0, v3

    goto :goto_71

    :cond_70
    :goto_70
    move v0, v2

    :goto_71
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2259
    :cond_74
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    if-ne v0, v4, :cond_b0

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 2260
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_b0

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubsessionKey:[B

    if-eqz v0, :cond_b0

    .line 2261
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionKey:[B

    if-eqz v0, :cond_90

    move v0, v2

    goto :goto_91

    :cond_90
    move v0, v3

    :goto_91
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2262
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionKey:[B

    array-length v1, v0

    if-eq v1, v6, :cond_9f

    array-length v0, v0

    if-ne v0, v5, :cond_9d

    goto :goto_9f

    :cond_9d
    move v0, v3

    goto :goto_a0

    :cond_9f
    :goto_9f
    move v0, v2

    :goto_a0
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    .line 2263
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubsessionKey:[B

    array-length v0, p0

    if-eq v0, v6, :cond_ad

    array-length p0, p0

    if-ne p0, v5, :cond_ac

    goto :goto_ad

    :cond_ac
    move v2, v3

    :cond_ad
    :goto_ad
    invoke-static {v2}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    :cond_b0
    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;
    .registers 101

    move-object/from16 v0, p0

    .line 2383
    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->checkAddress()V

    .line 2384
    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->checkStsConfig()V

    .line 2385
    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->checkInterleavingRatio()V

    .line 2386
    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->checkRangeDataNtfConfig()V

    .line 2387
    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->checkDlTdoaParameters()V

    .line 2388
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    iget-object v2, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 2389
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    iget-object v3, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 2390
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move-object v4, v1

    move-object v1, v2

    move v2, v3

    iget v3, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionType:I

    iget-object v5, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 2392
    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v6, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 2393
    invoke-virtual {v6}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    move-object v7, v4

    move v4, v5

    move v5, v6

    iget v6, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingRoundUsage:I

    iget-object v8, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 2395
    invoke-virtual {v8}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move-object v9, v7

    move v7, v8

    iget-object v8, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceAddress:Landroid/uwb/UwbAddress;

    move-object v10, v9

    iget-object v9, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    move-object v12, v10

    iget-wide v10, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInitiationTime:J

    move-object v14, v12

    iget-wide v12, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAbsoluteInitiationTime:J

    move-object v15, v14

    iget v14, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotDurationRstu:I

    move-object/from16 v16, v15

    iget v15, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotsPerRangingRound:I

    move-object/from16 v17, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingIntervalMs:I

    move/from16 v18, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBlockStrideLength:I

    move/from16 v19, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHoppingMode:I

    move/from16 v20, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxRangingRoundRetries:I

    move/from16 v21, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionPriority:I

    move/from16 v22, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMacAddressMode:I

    move/from16 v23, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingResultReportMessage:Z

    move/from16 v24, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasControlMessage:Z

    move/from16 v25, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingControlPhase:Z

    move/from16 v26, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportType:I

    move/from16 v27, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportPhase:I

    move/from16 v28, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInBandTerminationAttemptCount:I

    move/from16 v29, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mChannelNumber:I

    move/from16 v30, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleCodeIndex:I

    move/from16 v31, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRframeConfig:I

    move/from16 v32, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPrfMode:I

    move/from16 v33, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mCapSize:[B

    move-object/from16 v34, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mScheduledMode:I

    move/from16 v35, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleDuration:I

    move/from16 v36, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSfdId:I

    move/from16 v37, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsSegmentCount:I

    move/from16 v38, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsLength:I

    move/from16 v39, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionKey:[B

    move-object/from16 v40, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubsessionKey:[B

    move-object/from16 v41, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPsduDataRate:I

    move/from16 v42, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBprfPhrDataRate:I

    move/from16 v43, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFcsType:I

    move/from16 v44, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsTxAdaptivePayloadPowerEnabled:Z

    move/from16 v45, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    move/from16 v46, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 2431
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v47, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mVendorId:[B

    move-object/from16 v48, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStaticStsIV:[B

    move-object/from16 v49, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsRssiReportingEnabled:Z

    move/from16 v50, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsDiagnosticsEnabled:Z

    move/from16 v51, v1

    iget-byte v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDiagramsFrameReportsFieldsFlags:B

    move/from16 v52, v1

    iget-byte v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAntennaMode:B

    move/from16 v53, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsKeyRotationEnabled:Z

    move/from16 v54, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mKeyRotationRate:I

    move/from16 v55, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaResultRequest:I

    move/from16 v56, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfConfig:I

    move/from16 v57, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    move/from16 v58, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    move/from16 v60, v1

    move/from16 v59, v2

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    move-wide/from16 v61, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    move-wide/from16 v63, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    move-wide/from16 v65, v1

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    move-wide/from16 v67, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasTimeOfFlightReport:Z

    iget-boolean v2, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalAzimuthReport:Z

    move/from16 v69, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalElevationReport:Z

    move/from16 v70, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalFigureOfMeritReport:Z

    move/from16 v71, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaType:I

    move/from16 v72, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnRange:I

    move/from16 v73, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaAzimuth:I

    move/from16 v74, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaElevation:I

    move/from16 v76, v1

    move/from16 v75, v2

    iget-wide v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingErrorStreakTimeoutMs:J

    .line 2456
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget v2, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mLinkLayerMode:I

    move-object/from16 v77, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDataRepetitionCount:I

    move/from16 v78, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingTimeStruct:I

    move/from16 v79, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMinFramesPerRr:I

    move/from16 v80, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMtuSize:I

    move/from16 v81, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInterFrameInterval:I

    move/from16 v82, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDlTdoaBlockStriding:I

    move/from16 v83, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxIntervalMs:I

    move/from16 v84, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaRandomWindowMs:I

    move/from16 v85, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceIdType:I

    move/from16 v86, v1

    iget-object v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceId:[B

    move-object/from16 v87, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxTimestampType:I

    move/from16 v88, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFilterType:I

    move/from16 v89, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxNumberOfMeasurements:I

    move/from16 v90, v1

    iget-boolean v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionDataTransferStatusNtfConfig:Z

    move/from16 v91, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceTimeBase:I

    move/from16 v92, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceSessionHandle:I

    move/from16 v93, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionOffsetInMicroSeconds:I

    move/from16 v94, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingNefaLevel:I

    move/from16 v95, v1

    iget v1, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingCswLength:I

    iget v0, v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mApplicationDataEndpoint:I

    const/16 v96, 0x0

    move/from16 v97, v95

    move/from16 v95, v0

    move-object/from16 v0, v16

    move/from16 v16, v18

    move/from16 v18, v20

    move/from16 v20, v22

    move/from16 v22, v24

    move/from16 v24, v26

    move/from16 v26, v28

    move/from16 v28, v30

    move/from16 v30, v32

    move-object/from16 v32, v34

    move/from16 v34, v36

    move/from16 v36, v38

    move-object/from16 v38, v40

    move/from16 v40, v42

    move/from16 v42, v44

    move/from16 v44, v46

    move-object/from16 v46, v48

    move/from16 v48, v50

    move/from16 v50, v52

    move/from16 v52, v54

    move/from16 v54, v56

    move/from16 v56, v58

    move/from16 v98, v94

    move/from16 v94, v1

    move-object/from16 v1, v17

    move/from16 v17, v19

    move/from16 v19, v21

    move/from16 v21, v23

    move/from16 v23, v25

    move/from16 v25, v27

    move/from16 v27, v29

    move/from16 v29, v31

    move/from16 v31, v33

    move/from16 v33, v35

    move/from16 v35, v37

    move/from16 v37, v39

    move-object/from16 v39, v41

    move/from16 v41, v43

    move/from16 v43, v45

    move/from16 v45, v47

    move-object/from16 v47, v49

    move/from16 v49, v51

    move/from16 v51, v53

    move/from16 v53, v55

    move/from16 v55, v57

    move/from16 v57, v60

    move/from16 v99, v75

    move/from16 v75, v2

    move/from16 v2, v59

    move-wide/from16 v58, v61

    move-wide/from16 v60, v63

    move-wide/from16 v62, v65

    move-wide/from16 v64, v67

    move/from16 v66, v69

    move/from16 v68, v70

    move/from16 v69, v71

    move/from16 v70, v72

    move/from16 v71, v73

    move/from16 v72, v74

    move/from16 v67, v99

    move/from16 v73, v76

    move-object/from16 v74, v77

    move/from16 v76, v78

    move/from16 v77, v79

    move/from16 v78, v80

    move/from16 v79, v81

    move/from16 v80, v82

    move/from16 v81, v83

    move/from16 v82, v84

    move/from16 v83, v85

    move/from16 v84, v86

    move-object/from16 v85, v87

    move/from16 v86, v88

    move/from16 v87, v89

    move/from16 v88, v90

    move/from16 v89, v91

    move/from16 v90, v92

    move/from16 v91, v93

    move/from16 v92, v98

    move/from16 v93, v97

    invoke-direct/range {v0 .. v96}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;IIIIIILandroid/uwb/UwbAddress;Ljava/util/List;JJIIIIIIIIZZZIIIIIII[BIIIII[B[BIIIZII[B[BZZBBZIIIIIDDDDZZZZIIIILjava/lang/Long;IIIIIIIIII[BIIIZIIIIIILcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$1;)V

    move-object v15, v0

    return-object v15
.end method

.method public isTimeScheduledTwrSession()Z
    .registers 3

    .line 2356
    iget v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mScheduledMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    .line 2357
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingRoundUsage:I

    if-eq p0, v1, :cond_12

    const/4 v0, 0x2

    if-eq p0, v0, :cond_12

    const/4 v0, 0x3

    if-eq p0, v0, :cond_12

    const/4 v0, 0x4

    if-ne p0, v0, :cond_13

    :cond_12
    return v1

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public setAbsoluteInitiationTime(J)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1684
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAbsoluteInitiationTime:J

    return-object p0
.end method

.method public setAntennaMode(B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1928
    iput-byte p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAntennaMode:B

    return-object p0
.end method

.method public setAoaResultRequest(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1944
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaResultRequest:I

    return-object p0
.end method

.method public setAoaType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2027
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mAoaType:I

    return-object p0
.end method

.method public setApplicationDataEndpoint(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2190
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mApplicationDataEndpoint:I

    return-object p0
.end method

.method public setBlockStrideLength(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1704
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBlockStrideLength:I

    return-object p0
.end method

.method public setBprfPhrDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1861
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mBprfPhrDataRate:I

    return-object p0
.end method

.method public setCapSize([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1811
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mCapSize:[B

    return-object p0
.end method

.method public setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1790
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mChannelNumber:I

    return-object p0
.end method

.method public setDataRepetitionCount(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2043
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDataRepetitionCount:I

    return-object p0
.end method

.method public setDestAddressList(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1657
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDestAddressList:Ljava/util/List;

    return-object p0
.end method

.method public setDeviceAddress(Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1652
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceAddress:Landroid/uwb/UwbAddress;

    return-object p0
.end method

.method public setDeviceRole(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1636
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceRole:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setDeviceType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1631
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDeviceType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setDiagramsFrameReportsFieldsFlags(B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1922
    iput-byte p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDiagramsFrameReportsFieldsFlags:B

    return-object p0
.end method

.method public setDlTdoaBlockStriding(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2069
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mDlTdoaBlockStriding:I

    return-object p0
.end method

.method public setFcsType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1866
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFcsType:I

    return-object p0
.end method

.method public setFilterType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2347
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mFilterType:I

    return-object p0
.end method

.method public setHasAngleOfArrivalAzimuthReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2010
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalAzimuthReport:Z

    return-object p0
.end method

.method public setHasAngleOfArrivalElevationReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2016
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalElevationReport:Z

    return-object p0
.end method

.method public setHasAngleOfArrivalFigureOfMeritReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2022
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasAngleOfArrivalFigureOfMeritReport:Z

    return-object p0
.end method

.method public setHasControlMessage(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1761
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasControlMessage:Z

    return-object p0
.end method

.method public setHasRangingControlPhase(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1767
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingControlPhase:Z

    return-object p0
.end method

.method public setHasRangingResultReportMessage(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1756
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasRangingResultReportMessage:Z

    return-object p0
.end method

.method public setHasTimeOfFlightReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2004
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHasTimeOfFlightReport:Z

    return-object p0
.end method

.method public setHoppingMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1709
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mHoppingMode:I

    return-object p0
.end method

.method public setInBandTerminationAttemptCount(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1785
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInBandTerminationAttemptCount:I

    return-object p0
.end method

.method public setInitiationTime(J)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1672
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInitiationTime:J

    return-object p0
.end method

.method public setInterFrameInterval(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2064
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mInterFrameInterval:I

    return-object p0
.end method

.method public setIsDiagnosticsEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1910
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsDiagnosticsEnabled:Z

    return-object p0
.end method

.method public setIsKeyRotationEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1933
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsKeyRotationEnabled:Z

    return-object p0
.end method

.method public setIsRssiReportingEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1904
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsRssiReportingEnabled:Z

    return-object p0
.end method

.method public setIsTxAdaptivePayloadPowerEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1872
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mIsTxAdaptivePayloadPowerEnabled:Z

    return-object p0
.end method

.method public setKeyRotationRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1938
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mKeyRotationRate:I

    return-object p0
.end method

.method public setLinkLayerMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2038
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mLinkLayerMode:I

    return-object p0
.end method

.method public setMacAddressMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1750
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMacAddressMode:I

    return-object p0
.end method

.method public setMaxNumberOfMeasurements(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2127
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxNumberOfMeasurements:I

    return-object p0
.end method

.method public setMaxRangingRoundRetries(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1715
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMaxRangingRoundRetries:I

    return-object p0
.end method

.method public setMeasurementFocusRatio(III)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 4

    .line 2119
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnRange:I

    .line 2120
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaAzimuth:I

    .line 2121
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mNumOfMsrmtFocusOnAoaElevation:I

    return-object p0
.end method

.method public setMeasurementReportPhase(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1779
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportPhase:I

    return-object p0
.end method

.method public setMeasurementReportType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1773
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMeasurementReportType:I

    return-object p0
.end method

.method public setMinFramePerRr(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2054
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMinFramesPerRr:I

    return-object p0
.end method

.method public setMtuSize(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2059
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMtuSize:I

    return-object p0
.end method

.method public setMultiNodeMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1647
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mMultiNodeMode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1796
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleCodeIndex:I

    return-object p0
.end method

.method public setPreambleDuration(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1822
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPreambleDuration:I

    return-object p0
.end method

.method public setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1806
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPrfMode:I

    return-object p0
.end method

.method public setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1611
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mProtocolVersion:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPsduDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1855
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mPsduDataRate:I

    return-object p0
.end method

.method public setRangeDataNtfAoaAzimuthLower(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1974
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthLower:D

    return-object p0
.end method

.method public setRangeDataNtfAoaAzimuthUpper(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1982
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaAzimuthUpper:D

    return-object p0
.end method

.method public setRangeDataNtfAoaElevationLower(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1990
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationLower:D

    return-object p0
.end method

.method public setRangeDataNtfAoaElevationUpper(D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1998
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfAoaElevationUpper:D

    return-object p0
.end method

.method public setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1950
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfConfig:I

    return-object p0
.end method

.method public setRangeDataNtfProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1966
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityFar:I

    return-object p0
.end method

.method public setRangeDataNtfProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1958
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangeDataNtfProximityNear:I

    return-object p0
.end method

.method public setRangingErrorStreakTimeoutMs(J)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 2033
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingErrorStreakTimeoutMs:J

    return-object p0
.end method

.method public setRangingIntervalMs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1699
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingIntervalMs:I

    return-object p0
.end method

.method public setRangingRoundUsage(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1642
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingRoundUsage:I

    return-object p0
.end method

.method public setRangingTimeStruct(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2049
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRangingTimeStruct:I

    return-object p0
.end method

.method public setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1801
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mRframeConfig:I

    return-object p0
.end method

.method public setScheduledMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1816
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mScheduledMode:I

    return-object p0
.end method

.method public setSecureRangingCswLength(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2184
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingCswLength:I

    return-object p0
.end method

.method public setSecureRangingNefaLevel(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2168
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSecureRangingNefaLevel:I

    return-object p0
.end method

.method public setSessionDataTransferStatusNtfConfig(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2133
    iput-boolean p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionDataTransferStatusNtfConfig:Z

    return-object p0
.end method

.method public setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1616
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSessionKey([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1844
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionKey:[B

    return-object p0
.end method

.method public setSessionPriority(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1745
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionPriority:I

    return-object p0
.end method

.method public setSessionTimeBase(III)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 4

    .line 2140
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceTimeBase:I

    .line 2141
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mReferenceSessionHandle:I

    .line 2142
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionOffsetInMicroSeconds:I

    return-object p0
.end method

.method public setSessionType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1626
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSessionType:I

    return-object p0
.end method

.method public setSfdId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1827
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSfdId:I

    return-object p0
.end method

.method public setSlotDurationRstu(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1689
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotDurationRstu:I

    return-object p0
.end method

.method public setSlotsPerRangingRound(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1694
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSlotsPerRangingRound:I

    return-object p0
.end method

.method public setStaticStsIV([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1897
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStaticStsIV:[B

    return-object p0
.end method

.method public setStsConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1877
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsConfig:I

    return-object p0
.end method

.method public setStsLength(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1838
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsLength:I

    return-object p0
.end method

.method public setStsSegmentCount(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1833
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mStsSegmentCount:I

    return-object p0
.end method

.method public setSubSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 3

    .line 1882
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubSessionId:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSubsessionKey([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1850
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mSubsessionKey:[B

    return-object p0
.end method

.method public setUlTdoaDeviceId([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2093
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceId:[B

    return-object p0
.end method

.method public setUlTdoaDeviceIdType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2087
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaDeviceIdType:I

    return-object p0
.end method

.method public setUlTdoaRandomWindowMs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2081
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaRandomWindowMs:I

    return-object p0
.end method

.method public setUlTdoaTxIntervalMs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2075
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxIntervalMs:I

    return-object p0
.end method

.method public setUlTdoaTxTimestampType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 2099
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mUlTdoaTxTimestampType:I

    return-object p0
.end method

.method public setVendorId([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;
    .registers 2

    .line 1892
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->mVendorId:[B

    return-object p0
.end method
