.class public final Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
.super Ljava/lang/Object;
.source "WifiUsabilityStatsEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/WifiUsabilityStatsEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mCellularDataNetworkType:I

.field private blacklist mCellularSignalStrengthDb:I

.field private blacklist mCellularSignalStrengthDbm:I

.field private blacklist mChannelUtilizationRatio:I

.field private blacklist mContentionTimeStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$ContentionTimeStats;

.field private blacklist mInternalScore:I

.field private blacklist mInternalScorerType:I

.field private blacklist mIsBluetoothConnected:Z

.field private blacklist mIsCellularDataAvailable:Z

.field private blacklist mIsLowLatencyActivated:Z

.field private blacklist mIsNetworkCapabilitiesDownstreamSufficient:I

.field private blacklist mIsNetworkCapabilitiesUpstreamSufficient:I

.field private blacklist mIsSameRegisteredCell:Z

.field private blacklist mIsThroughputPredictorDownstreamSufficient:I

.field private blacklist mIsThroughputPredictorUpstreamSufficient:I

.field private blacklist mIsThroughputSufficient:Z

.field private blacklist mIsWifiScoringEnabled:Z

.field private blacklist mLabelBadEventCount:I

.field private blacklist mLinkSpeedMbps:I

.field private blacklist mLinkStats:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/WifiUsabilityStatsEntry$LinkStats;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mMaxSupportedRxLinkSpeed:I

.field private blacklist mMaxSupportedTxLinkSpeed:I

.field private blacklist mMloMode:I

.field private blacklist mProbeElapsedTimeSinceLastUpdateMillis:I

.field private blacklist mProbeMcsRateSinceLastUpdate:I

.field private blacklist mProbeStatusSinceLastUpdate:I

.field private blacklist mRadioStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$RadioStats;

.field private blacklist mRateStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$RateStats;

.field private blacklist mRssi:I

.field private blacklist mRxLinkSpeedMbps:I

.field private blacklist mRxTransmittedBytes:J

.field private blacklist mStatusDataStall:I

.field private blacklist mThreadDeviceRole:I

.field private blacklist mTimeSliceDutyCycleInPercent:I

.field private blacklist mTimeStampMillis:J

.field private blacklist mTotalBackgroundScanTimeMillis:J

.field private blacklist mTotalBeaconRx:J

.field private blacklist mTotalCcaBusyFreqTimeMillis:J

.field private blacklist mTotalHotspot2ScanTimeMillis:J

.field private blacklist mTotalNanScanTimeMillis:J

.field private blacklist mTotalPnoScanTimeMillis:J

.field private blacklist mTotalRadioOnFreqTimeMillis:J

.field private blacklist mTotalRadioOnTimeMillis:J

.field private blacklist mTotalRadioRxTimeMillis:J

.field private blacklist mTotalRadioTxTimeMillis:J

.field private blacklist mTotalRoamScanTimeMillis:J

.field private blacklist mTotalRxSuccess:J

.field private blacklist mTotalScanTimeMillis:J

.field private blacklist mTotalTxBad:J

.field private blacklist mTotalTxRetries:J

.field private blacklist mTotalTxSuccess:J

.field private blacklist mTxTransmittedBytes:J

.field private blacklist mUwbAdapterState:I

.field private blacklist mVoipMode:I

.field private blacklist mWifiFrameworkState:I

.field private blacklist mWifiLinkCount:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 6

    .line 2276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2215
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTimeStampMillis:J

    .line 2216
    const/16 v2, -0x7f

    iput v2, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRssi:I

    .line 2217
    const/4 v2, -0x1

    iput v2, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mLinkSpeedMbps:I

    .line 2218
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalTxSuccess:J

    .line 2219
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalTxRetries:J

    .line 2220
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalTxBad:J

    .line 2221
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRxSuccess:J

    .line 2222
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioOnTimeMillis:J

    .line 2223
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioTxTimeMillis:J

    .line 2224
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioRxTimeMillis:J

    .line 2225
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalScanTimeMillis:J

    .line 2226
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalNanScanTimeMillis:J

    .line 2227
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalBackgroundScanTimeMillis:J

    .line 2228
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRoamScanTimeMillis:J

    .line 2229
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalPnoScanTimeMillis:J

    .line 2230
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalHotspot2ScanTimeMillis:J

    .line 2231
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalCcaBusyFreqTimeMillis:J

    .line 2232
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioOnFreqTimeMillis:J

    .line 2233
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalBeaconRx:J

    .line 2234
    const/4 v3, 0x0

    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mProbeStatusSinceLastUpdate:I

    .line 2236
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mProbeElapsedTimeSinceLastUpdateMillis:I

    .line 2237
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mProbeMcsRateSinceLastUpdate:I

    .line 2238
    iput v2, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRxLinkSpeedMbps:I

    .line 2239
    iput v2, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTimeSliceDutyCycleInPercent:I

    .line 2240
    const/4 v4, 0x0

    iput-object v4, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mContentionTimeStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$ContentionTimeStats;

    .line 2241
    iput-object v4, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRateStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$RateStats;

    .line 2242
    iput-object v4, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRadioStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$RadioStats;

    .line 2243
    iput v2, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mChannelUtilizationRatio:I

    .line 2244
    iput-boolean v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsThroughputSufficient:Z

    .line 2245
    iput-boolean v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsWifiScoringEnabled:Z

    .line 2246
    iput-boolean v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsCellularDataAvailable:Z

    .line 2247
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mCellularDataNetworkType:I

    .line 2248
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mCellularSignalStrengthDbm:I

    .line 2249
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mCellularSignalStrengthDb:I

    .line 2250
    iput-boolean v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsSameRegisteredCell:Z

    .line 2251
    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4}, Landroid/util/SparseArray;-><init>()V

    iput-object v4, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mLinkStats:Landroid/util/SparseArray;

    .line 2252
    const/4 v4, 0x1

    iput v4, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mWifiLinkCount:I

    .line 2253
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mMloMode:I

    .line 2254
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTxTransmittedBytes:J

    .line 2255
    iput-wide v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRxTransmittedBytes:J

    .line 2256
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mLabelBadEventCount:I

    .line 2257
    const/4 v0, 0x4

    iput v0, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mWifiFrameworkState:I

    .line 2258
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsNetworkCapabilitiesDownstreamSufficient:I

    .line 2259
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsNetworkCapabilitiesUpstreamSufficient:I

    .line 2260
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsThroughputPredictorDownstreamSufficient:I

    .line 2261
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsThroughputPredictorUpstreamSufficient:I

    .line 2262
    iput-boolean v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsBluetoothConnected:Z

    .line 2263
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mUwbAdapterState:I

    .line 2264
    iput-boolean v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsLowLatencyActivated:Z

    .line 2265
    iput v2, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mMaxSupportedTxLinkSpeed:I

    .line 2266
    iput v2, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mMaxSupportedRxLinkSpeed:I

    .line 2267
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mVoipMode:I

    .line 2268
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mThreadDeviceRole:I

    .line 2269
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mStatusDataStall:I

    .line 2270
    iput v3, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mInternalScore:I

    .line 2271
    iput v2, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mInternalScorerType:I

    .line 2277
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/net/wifi/WifiUsabilityStatsEntry;
    .registers 83

    .line 2969
    move-object/from16 v0, p0

    new-instance v1, Landroid/net/wifi/WifiUsabilityStatsEntry;

    iget-wide v2, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTimeStampMillis:J

    iget v4, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRssi:I

    iget v5, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mLinkSpeedMbps:I

    iget-wide v6, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalTxSuccess:J

    iget-wide v8, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalTxRetries:J

    iget-wide v10, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalTxBad:J

    iget-wide v12, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRxSuccess:J

    iget-wide v14, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioOnTimeMillis:J

    move-object/from16 v16, v1

    move-wide/from16 v17, v2

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioTxTimeMillis:J

    move-wide/from16 v19, v1

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioRxTimeMillis:J

    move-wide/from16 v21, v1

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalScanTimeMillis:J

    move-wide/from16 v23, v1

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalNanScanTimeMillis:J

    move-wide/from16 v25, v1

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalBackgroundScanTimeMillis:J

    move-wide/from16 v27, v1

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRoamScanTimeMillis:J

    move-wide/from16 v29, v1

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalPnoScanTimeMillis:J

    move-wide/from16 v31, v1

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalHotspot2ScanTimeMillis:J

    move-wide/from16 v33, v1

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalCcaBusyFreqTimeMillis:J

    move-wide/from16 v35, v1

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioOnFreqTimeMillis:J

    move-wide/from16 v37, v1

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalBeaconRx:J

    iget v3, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mProbeStatusSinceLastUpdate:I

    move-wide/from16 v39, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mProbeElapsedTimeSinceLastUpdateMillis:I

    iget v2, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mProbeMcsRateSinceLastUpdate:I

    move/from16 v41, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRxLinkSpeedMbps:I

    move/from16 v42, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTimeSliceDutyCycleInPercent:I

    move/from16 v43, v1

    iget-object v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mContentionTimeStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$ContentionTimeStats;

    move-object/from16 v44, v1

    iget-object v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRateStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$RateStats;

    move-object/from16 v45, v1

    iget-object v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRadioStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$RadioStats;

    move-object/from16 v46, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mChannelUtilizationRatio:I

    move/from16 v47, v1

    iget-boolean v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsThroughputSufficient:Z

    move/from16 v48, v1

    iget-boolean v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsWifiScoringEnabled:Z

    move/from16 v49, v1

    iget-boolean v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsCellularDataAvailable:Z

    move/from16 v50, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mCellularDataNetworkType:I

    move/from16 v51, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mCellularSignalStrengthDbm:I

    move/from16 v52, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mCellularSignalStrengthDb:I

    move/from16 v53, v1

    iget-boolean v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsSameRegisteredCell:Z

    move/from16 v54, v1

    iget-object v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mLinkStats:Landroid/util/SparseArray;

    move-object/from16 v55, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mWifiLinkCount:I

    move/from16 v56, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mMloMode:I

    move/from16 v58, v1

    move/from16 v57, v2

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTxTransmittedBytes:J

    move-wide/from16 v59, v1

    iget-wide v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRxTransmittedBytes:J

    move-wide/from16 v61, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mLabelBadEventCount:I

    iget v2, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mWifiFrameworkState:I

    move/from16 v63, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsNetworkCapabilitiesDownstreamSufficient:I

    move/from16 v64, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsNetworkCapabilitiesUpstreamSufficient:I

    move/from16 v65, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsThroughputPredictorDownstreamSufficient:I

    move/from16 v66, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsThroughputPredictorUpstreamSufficient:I

    move/from16 v67, v1

    iget-boolean v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsBluetoothConnected:Z

    move/from16 v68, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mUwbAdapterState:I

    move/from16 v69, v1

    iget-boolean v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsLowLatencyActivated:Z

    move/from16 v70, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mMaxSupportedTxLinkSpeed:I

    move/from16 v71, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mMaxSupportedRxLinkSpeed:I

    move/from16 v72, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mVoipMode:I

    move/from16 v73, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mThreadDeviceRole:I

    move/from16 v74, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mStatusDataStall:I

    move/from16 v75, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mInternalScore:I

    move/from16 v76, v1

    iget v1, v0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mInternalScorerType:I

    move/from16 v77, v76

    move/from16 v76, v1

    move-object/from16 v1, v16

    move-wide/from16 v78, v61

    move/from16 v62, v2

    move/from16 v61, v63

    move/from16 v63, v64

    move/from16 v64, v65

    move/from16 v65, v66

    move/from16 v66, v67

    move/from16 v67, v68

    move/from16 v68, v69

    move/from16 v69, v70

    move/from16 v70, v71

    move/from16 v71, v72

    move/from16 v72, v73

    move/from16 v73, v74

    move/from16 v74, v75

    move/from16 v75, v77

    move-wide/from16 v80, v37

    move/from16 v38, v3

    move-wide/from16 v2, v17

    move-wide/from16 v16, v19

    move-wide/from16 v18, v21

    move-wide/from16 v20, v23

    move-wide/from16 v22, v25

    move-wide/from16 v24, v27

    move-wide/from16 v26, v29

    move-wide/from16 v28, v31

    move-wide/from16 v30, v33

    move-wide/from16 v32, v35

    move-wide/from16 v34, v80

    move-wide/from16 v36, v39

    move/from16 v39, v41

    move/from16 v41, v42

    move/from16 v42, v43

    move-object/from16 v43, v44

    move-object/from16 v44, v45

    move-object/from16 v45, v46

    move/from16 v46, v47

    move/from16 v47, v48

    move/from16 v48, v49

    move/from16 v49, v50

    move/from16 v50, v51

    move/from16 v51, v52

    move/from16 v52, v53

    move/from16 v53, v54

    move-object/from16 v54, v55

    move/from16 v55, v56

    move/from16 v40, v57

    move/from16 v56, v58

    move-wide/from16 v57, v59

    move-wide/from16 v59, v78

    invoke-direct/range {v1 .. v76}, Landroid/net/wifi/WifiUsabilityStatsEntry;-><init>(JIIJJJJJJJJJJJJJJJJIIIII[Landroid/net/wifi/WifiUsabilityStatsEntry$ContentionTimeStats;[Landroid/net/wifi/WifiUsabilityStatsEntry$RateStats;[Landroid/net/wifi/WifiUsabilityStatsEntry$RadioStats;IZZZIIIZLandroid/util/SparseArray;IIJJIIIIIIZIZIIIIIII)V

    move-object/from16 v16, v1

    return-object v16
.end method

.method public blacklist setCellularDataNetworkType(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "cellularDataNetworkType"    # I

    .line 2660
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mCellularDataNetworkType:I

    .line 2661
    return-object p0
.end method

.method public blacklist setCellularSignalStrengthDb(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "cellularSignalStrengthDb"    # I

    .line 2684
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mCellularSignalStrengthDb:I

    .line 2685
    return-object p0
.end method

.method public blacklist setCellularSignalStrengthDbm(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "cellularSignalStrengthDbm"    # I

    .line 2672
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mCellularSignalStrengthDbm:I

    .line 2673
    return-object p0
.end method

.method public blacklist setChannelUtilizationRatio(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "channelUtilizationRatio"    # I

    .line 2612
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mChannelUtilizationRatio:I

    .line 2613
    return-object p0
.end method

.method public blacklist setContentionTimeStats([Landroid/net/wifi/WifiUsabilityStatsEntry$ContentionTimeStats;)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "contentionTimeStats"    # [Landroid/net/wifi/WifiUsabilityStatsEntry$ContentionTimeStats;

    .line 2576
    iput-object p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mContentionTimeStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$ContentionTimeStats;

    .line 2577
    return-object p0
.end method

.method public blacklist setInternalScore(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "internalScore"    # I

    .line 2945
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mInternalScore:I

    .line 2946
    return-object p0
.end method

.method public blacklist setInternalScorerType(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "internalScorerType"    # I

    .line 2957
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mInternalScorerType:I

    .line 2958
    return-object p0
.end method

.method public blacklist setIsBluetoothConnected(Z)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "isBluetoothConnected"    # Z

    .line 2848
    iput-boolean p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsBluetoothConnected:Z

    .line 2849
    return-object p0
.end method

.method public blacklist setIsCellularDataAvailable(Z)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "isCellularDataAvailable"    # Z

    .line 2648
    iput-boolean p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsCellularDataAvailable:Z

    .line 2649
    return-object p0
.end method

.method public blacklist setIsLowLatencyActivated(Z)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "isLowLatencyActivated"    # Z

    .line 2872
    iput-boolean p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsLowLatencyActivated:Z

    .line 2873
    return-object p0
.end method

.method public blacklist setIsNetworkCapabilitiesDownstreamSufficient(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "isNetworkCapabilitiesDownstreamSufficient"    # I

    .line 2793
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsNetworkCapabilitiesDownstreamSufficient:I

    .line 2795
    return-object p0
.end method

.method public blacklist setIsNetworkCapabilitiesUpstreamSufficient(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "isNetworkCapabilitiesUpstreamSufficient"    # I

    .line 2807
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsNetworkCapabilitiesUpstreamSufficient:I

    .line 2809
    return-object p0
.end method

.method public blacklist setIsSameRegisteredCell(Z)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "isSameRegisteredCell"    # Z

    .line 2696
    iput-boolean p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsSameRegisteredCell:Z

    .line 2697
    return-object p0
.end method

.method public blacklist setIsThroughputPredictorDownstreamSufficient(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "isThroughputPredictorDownstreamSufficient"    # I

    .line 2821
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsThroughputPredictorDownstreamSufficient:I

    .line 2823
    return-object p0
.end method

.method public blacklist setIsThroughputPredictorUpstreamSufficient(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "isThroughputPredictorUpstreamSufficient"    # I

    .line 2835
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsThroughputPredictorUpstreamSufficient:I

    .line 2837
    return-object p0
.end method

.method public blacklist setIsThroughputSufficient(Z)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "isThroughputSufficient"    # Z

    .line 2624
    iput-boolean p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsThroughputSufficient:Z

    .line 2625
    return-object p0
.end method

.method public blacklist setIsWifiScoringEnabled(Z)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "isWifiScoringEnabled"    # Z

    .line 2636
    iput-boolean p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mIsWifiScoringEnabled:Z

    .line 2637
    return-object p0
.end method

.method public blacklist setLabelBadEventCount(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "labelBadEventCount"    # I

    .line 2768
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mLabelBadEventCount:I

    .line 2769
    return-object p0
.end method

.method public blacklist setLinkSpeedMbps(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "linkSpeedMbps"    # I

    .line 2311
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mLinkSpeedMbps:I

    .line 2312
    return-object p0
.end method

.method public blacklist setLinkStats(Landroid/util/SparseArray;)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/net/wifi/WifiUsabilityStatsEntry$LinkStats;",
            ">;)",
            "Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;"
        }
    .end annotation

    .line 2708
    .local p1, "linkStats":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/net/wifi/WifiUsabilityStatsEntry$LinkStats;>;"
    iput-object p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mLinkStats:Landroid/util/SparseArray;

    .line 2709
    return-object p0
.end method

.method public blacklist setMaxSupportedRxLinkSpeed(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "maxSupportedRxLinkSpeed"    # I

    .line 2896
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mMaxSupportedRxLinkSpeed:I

    .line 2897
    return-object p0
.end method

.method public blacklist setMaxSupportedTxLinkSpeed(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "maxSupportedTxLinkSpeed"    # I

    .line 2884
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mMaxSupportedTxLinkSpeed:I

    .line 2885
    return-object p0
.end method

.method public blacklist setMloMode(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "mloMode"    # I

    .line 2732
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mMloMode:I

    .line 2733
    return-object p0
.end method

.method public blacklist setProbeElapsedTimeSinceLastUpdateMillis(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "probeElapsedTimeSinceLastUpdateMillis"    # I

    .line 2528
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mProbeElapsedTimeSinceLastUpdateMillis:I

    .line 2529
    return-object p0
.end method

.method public blacklist setProbeMcsRateSinceLastUpdate(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "probeMcsRateSinceLastUpdate"    # I

    .line 2540
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mProbeMcsRateSinceLastUpdate:I

    .line 2541
    return-object p0
.end method

.method public blacklist setProbeStatusSinceLastUpdate(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "probeStatusSinceLastUpdate"    # I

    .line 2515
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mProbeStatusSinceLastUpdate:I

    .line 2516
    return-object p0
.end method

.method public blacklist setRateStats([Landroid/net/wifi/WifiUsabilityStatsEntry$RateStats;)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "rateStats"    # [Landroid/net/wifi/WifiUsabilityStatsEntry$RateStats;

    .line 2588
    iput-object p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRateStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$RateStats;

    .line 2589
    return-object p0
.end method

.method public blacklist setRssi(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "rssi"    # I

    .line 2299
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRssi:I

    .line 2300
    return-object p0
.end method

.method public blacklist setRxLinkSpeedMbps(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "rxLinkSpeedMbps"    # I

    .line 2552
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRxLinkSpeedMbps:I

    .line 2553
    return-object p0
.end method

.method public blacklist setRxTransmittedBytes(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "rxTransmittedBytes"    # J

    .line 2756
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRxTransmittedBytes:J

    .line 2757
    return-object p0
.end method

.method public blacklist setStatusDataStall(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "statusDataStall"    # I

    .line 2933
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mStatusDataStall:I

    .line 2934
    return-object p0
.end method

.method public blacklist setThreadDeviceRole(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "threadDeviceRole"    # I

    .line 2921
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mThreadDeviceRole:I

    .line 2922
    return-object p0
.end method

.method public blacklist setTimeSliceDutyCycleInPercent(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "timeSliceDutyCycleInPercent"    # I

    .line 2564
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTimeSliceDutyCycleInPercent:I

    .line 2565
    return-object p0
.end method

.method public blacklist setTimeStampMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "timeStampMillis"    # J

    .line 2287
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTimeStampMillis:J

    .line 2288
    return-object p0
.end method

.method public blacklist setTotalBackgroundScanTimeMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalBackgroundScanTimeMillis"    # J

    .line 2431
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalBackgroundScanTimeMillis:J

    .line 2432
    return-object p0
.end method

.method public blacklist setTotalBeaconRx(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalBeaconRx"    # J

    .line 2503
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalBeaconRx:J

    .line 2504
    return-object p0
.end method

.method public blacklist setTotalCcaBusyFreqTimeMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalCcaBusyFreqTimeMillis"    # J

    .line 2479
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalCcaBusyFreqTimeMillis:J

    .line 2480
    return-object p0
.end method

.method public blacklist setTotalHotspot2ScanTimeMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalHotspot2ScanTimeMillis"    # J

    .line 2467
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalHotspot2ScanTimeMillis:J

    .line 2468
    return-object p0
.end method

.method public blacklist setTotalNanScanTimeMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalNanScanTimeMillis"    # J

    .line 2419
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalNanScanTimeMillis:J

    .line 2420
    return-object p0
.end method

.method public blacklist setTotalPnoScanTimeMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalPnoScanTimeMillis"    # J

    .line 2455
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalPnoScanTimeMillis:J

    .line 2456
    return-object p0
.end method

.method public blacklist setTotalRadioOnFreqTimeMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalRadioOnFreqTimeMillis"    # J

    .line 2491
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioOnFreqTimeMillis:J

    .line 2492
    return-object p0
.end method

.method public blacklist setTotalRadioOnTimeMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalRadioOnTimeMillis"    # J

    .line 2371
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioOnTimeMillis:J

    .line 2372
    return-object p0
.end method

.method public blacklist setTotalRadioRxTimeMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalRadioRxTimeMillis"    # J

    .line 2395
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioRxTimeMillis:J

    .line 2396
    return-object p0
.end method

.method public blacklist setTotalRadioTxTimeMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalRadioTxTimeMillis"    # J

    .line 2383
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRadioTxTimeMillis:J

    .line 2384
    return-object p0
.end method

.method public blacklist setTotalRoamScanTimeMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalRoamScanTimeMillis"    # J

    .line 2443
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRoamScanTimeMillis:J

    .line 2444
    return-object p0
.end method

.method public blacklist setTotalRxSuccess(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalRxSuccess"    # J

    .line 2359
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalRxSuccess:J

    .line 2360
    return-object p0
.end method

.method public blacklist setTotalScanTimeMillis(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalScanTimeMillis"    # J

    .line 2407
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalScanTimeMillis:J

    .line 2408
    return-object p0
.end method

.method public blacklist setTotalTxBad(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalTxBad"    # J

    .line 2347
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalTxBad:J

    .line 2348
    return-object p0
.end method

.method public blacklist setTotalTxRetries(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalTxRetries"    # J

    .line 2335
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalTxRetries:J

    .line 2336
    return-object p0
.end method

.method public blacklist setTotalTxSuccess(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "totalTxSuccess"    # J

    .line 2323
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTotalTxSuccess:J

    .line 2324
    return-object p0
.end method

.method public blacklist setTxTransmittedBytes(J)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 3
    .param p1, "txTransmittedBytes"    # J

    .line 2744
    iput-wide p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mTxTransmittedBytes:J

    .line 2745
    return-object p0
.end method

.method public blacklist setUwbAdapterState(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "uwbAdapterState"    # I

    .line 2860
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mUwbAdapterState:I

    .line 2861
    return-object p0
.end method

.method public blacklist setVoipMode(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "voipMode"    # I

    .line 2909
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mVoipMode:I

    .line 2910
    return-object p0
.end method

.method public blacklist setWifiFrameworkState(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "wifiFrameworkState"    # I

    .line 2780
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mWifiFrameworkState:I

    .line 2781
    return-object p0
.end method

.method public blacklist setWifiLinkCount(I)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "wifiLinkCount"    # I

    .line 2720
    iput p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mWifiLinkCount:I

    .line 2721
    return-object p0
.end method

.method public blacklist setWifiLinkLayerRadioStats([Landroid/net/wifi/WifiUsabilityStatsEntry$RadioStats;)Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;
    .registers 2
    .param p1, "radiostats"    # [Landroid/net/wifi/WifiUsabilityStatsEntry$RadioStats;

    .line 2600
    iput-object p1, p0, Landroid/net/wifi/WifiUsabilityStatsEntry$Builder;->mRadioStats:[Landroid/net/wifi/WifiUsabilityStatsEntry$RadioStats;

    .line 2601
    return-object p0
.end method
