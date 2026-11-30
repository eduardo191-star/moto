.class public Lcom/android/server/uwb/DeviceConfigFacade;
.super Ljava/lang/Object;
.source "DeviceConfigFacade.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "DeviceConfigFacade"


# instance fields
.field private mAdvertiseAoaCriteriaAngle:I

.field private mAdvertiseArrayEndIndexToCalVariance:I

.field private mAdvertiseArraySizeToCheck:I

.field private mAdvertiseArrayStartIndexToCalVariance:I

.field private mAdvertiseTimeThresholdMillis:I

.field private mAdvertiseTrustedVarianceValue:I

.field private mBackAzimuthRadiansPerSecond:F

.field private mBackAzimuthWindow:I

.field private mBackNoiseInfluenceCoeff:F

.field private mBackgroundRangingEnabled:Z

.field private mBugReportMinIntervalMs:I

.field private mCccAbsoluteUwbInitiationTimeEnabled:Z

.field private mCccRangingStoppedParamsSendEnabled:Z

.field private mCccSupportedRangeDataNtfConfig:Z

.field private mCccSupportedSyncCodesLittleEndian:Z

.field private final mContext:Landroid/content/Context;

.field private mDeviceErrorBugreportEnabled:Z

.field private mEnableBackAzimuth:Z

.field private mEnableBackAzimuthMasking:Z

.field private mEnableFilters:Z

.field private mEnablePrimerAoA:Z

.field private mEnablePrimerEstElevation:Z

.field private mEnablePrimerFov:Z

.field private mFilterAngleInliersPercent:I

.field private mFilterAngleWindow:I

.field private mFilterDistanceInliersPercent:I

.field private mFilterDistanceWindow:I

.field private mFiraExtensionForCCCSupported:Z

.field private mFrontAzimuthRadiansPerSecond:F

.field private mFusedCountryCodeProviderEnabled:Z

.field private mHwIdleTurnOffEnabled:Z

.field private mIsAntennaModeConfigSupported:Z

.field private mIsRandomHopmodekeySupported:Z

.field private mLocationUseForCountryCodeEnabled:Z

.field private mMccMncOemOverrideList:[Ljava/lang/String;

.field private mMirrorScoreStdRadians:F

.field private mPersistentCacheUseForCountryCodeEnabled:Z

.field private mPoseSourceType:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

.field private mPredictionTimeoutSeconds:I

.field private mPrimerFovDegree:I

.field private mRangingErrorStreakTimerEnabled:Z

.field private mRangingResultLogIntervalMs:I

.field private mRxDataMaxPacketsToStore:I

.field private mSessionInitErrorBugreportEnabled:Z

.field private mUwbDisabledUntilFirstToggle:Z


# direct methods
.method public static synthetic $r8$lambda$GtS8N8fJhlsTgluAbf28Zy29b6o(Lcom/android/server/uwb/DeviceConfigFacade;Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/DeviceConfigFacade;->lambda$new$1(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RT9Fx_Lh0SkQm-j9WIznkvpbqrs(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .registers 2

    .line 117
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
    .registers 3

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 114
    invoke-direct {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->updateDeviceConfigFlags()V

    .line 115
    new-instance p2, Lcom/android/server/uwb/DeviceConfigFacade$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Lcom/android/server/uwb/DeviceConfigFacade$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    new-instance p1, Lcom/android/server/uwb/DeviceConfigFacade$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/server/uwb/DeviceConfigFacade$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/DeviceConfigFacade;)V

    const-string p0, "uwb"

    invoke-static {p0, p2, p1}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    return-void
.end method

.method private synthetic lambda$new$1(Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 119
    invoke-direct {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->updateDeviceConfigFlags()V

    return-void
.end method

.method private updateDeviceConfigFlags()V
    .registers 12

    .line 125
    const-string v0, "uwb"

    const-string v1, "ranging_result_log_interval_ms"

    const/16 v2, 0x1388

    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mRangingResultLogIntervalMs:I

    .line 127
    const-string v1, "device_error_bugreport_enabled"

    const/4 v3, 0x1

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mDeviceErrorBugreportEnabled:Z

    .line 129
    const-string v1, "session_init_error_bugreport_enabled"

    invoke-static {v0, v1, v3}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mSessionInitErrorBugreportEnabled:Z

    .line 131
    const-string v1, "bug_report_min_interval_ms"

    const v4, 0x5265c00

    invoke-static {v0, v1, v4}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBugReportMinIntervalMs:I

    .line 135
    iget-object v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/16 v4, 0xb4

    const/4 v5, 0x0

    if-eqz v1, :cond_39d

    .line 136
    iget-object v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 139
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020008

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    .line 136
    const-string v2, "enable_filters"

    invoke-static {v0, v2, v1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnableFilters:Z

    .line 141
    iget-object v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 144
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f03000a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 141
    const-string v2, "filter_distance_inliers_percent"

    invoke-static {v0, v2, v1}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterDistanceInliersPercent:I

    .line 146
    iget-object v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 149
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f03000b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 146
    const-string v2, "filter_distance_window"

    invoke-static {v0, v2, v1}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterDistanceWindow:I

    .line 151
    iget-object v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 154
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f030008

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 151
    const-string v2, "filter_angle_inliers_percent"

    invoke-static {v0, v2, v1}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterAngleInliersPercent:I

    .line 156
    iget-object v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 159
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f030009

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 156
    const-string v2, "filter_angle_window"

    invoke-static {v0, v2, v1}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterAngleWindow:I

    .line 161
    iget-object v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 164
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f040001

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 161
    const-string v2, "pose_source_type"

    invoke-static {v0, v2, v1}, Landroid/provider/DeviceConfig;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 166
    iget-object v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 169
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v6, 0x7f02000a

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    .line 166
    const-string v6, "enable_primer_est_elevation"

    invoke-static {v0, v6, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnablePrimerEstElevation:Z

    .line 171
    iget-object v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 174
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v6, 0x7f020009

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    .line 171
    const-string v6, "enable_primer_aoa"

    invoke-static {v0, v6, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnablePrimerAoA:Z

    .line 176
    iget-object v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 179
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v6, 0x7f030010

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 176
    const-string v6, "primer_fov_degrees"

    invoke-static {v0, v6, v2}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPrimerFovDegree:I

    .line 181
    iget-object v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 184
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v6, 0x7f03000f

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 181
    const-string v6, "prediction_timeout_seconds"

    invoke-static {v0, v6, v2}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPredictionTimeoutSeconds:I

    .line 186
    iget-object v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 189
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v6, 0x7f020007

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    .line 186
    const-string v6, "enable_azimuth_mirroring"

    invoke-static {v0, v6, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnableBackAzimuth:Z

    .line 191
    iget-object v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 194
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v6, 0x7f020014

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    .line 191
    const-string v6, "predict_rear_azimuths"

    invoke-static {v0, v6, v2}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnableBackAzimuthMasking:Z

    .line 196
    iget-object v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 199
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v6, 0x7f03000d

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 196
    const-string v6, "mirror_detection_window"

    invoke-static {v0, v6, v2}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackAzimuthWindow:I

    .line 201
    iget-object v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 204
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v6, 0x7f03000c

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 201
    const-string v6, "front_mirror_dps"

    invoke-static {v0, v6, v2}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    .line 206
    iget-object v6, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 209
    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f030006

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v6

    .line 206
    const-string v7, "back_mirror_dps"

    invoke-static {v0, v7, v6}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v6

    .line 211
    iget-object v7, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 214
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f03000e

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v7

    .line 211
    const-string v8, "mirror_score_std_degrees"

    invoke-static {v0, v8, v7}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v7

    .line 216
    iget-object v8, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 219
    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f030007

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v8

    .line 216
    const-string v9, "back_noise_influence_percent"

    invoke-static {v0, v9, v8}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v8

    .line 223
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 226
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const/high16 v10, 0x7f030000

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v9

    .line 223
    const-string v10, "advertise_aoa_criteria_angle"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v9

    iput v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseAoaCriteriaAngle:I

    .line 228
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 231
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f030004

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v9

    .line 228
    const-string v10, "advertise_time_threshold_millis"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v9

    iput v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseTimeThresholdMillis:I

    .line 233
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 236
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f030002

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v9

    .line 233
    const-string v10, "advertise_array_size_to_check"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v9

    iput v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseArraySizeToCheck:I

    .line 238
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 241
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f030003

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v9

    .line 238
    const-string v10, "advertise_array_start_index_to_cal_variance"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v9

    iput v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseArrayStartIndexToCalVariance:I

    .line 244
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 247
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f030001

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v9

    .line 244
    const-string v10, "advertise_array_end_index_to_cal_variance"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v9

    iput v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseArrayEndIndexToCalVariance:I

    .line 250
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 253
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f030005

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v9

    .line 250
    const-string v10, "advertise_trusted_variance_value"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v9

    iput v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseTrustedVarianceValue:I

    .line 257
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 260
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f030012

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v9

    .line 257
    const-string v10, "rx_data_max_packets_to_store"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v9

    iput v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mRxDataMaxPacketsToStore:I

    .line 263
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 266
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const/high16 v10, 0x7f020000

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 263
    const-string v10, "background_ranging_enabled"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackgroundRangingEnabled:Z

    .line 269
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 272
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f020015

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 269
    const-string v10, "ranging_error_streak_timer_enabled"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mRangingErrorStreakTimerEnabled:Z

    .line 275
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 278
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f020002

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 275
    const-string v10, "ccc_ranging_stopped_params_send_enabled"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccRangingStoppedParamsSendEnabled:Z

    .line 282
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 285
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f020001

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 282
    const-string v10, "ccc_absolute_uwb_initiation_time_enabled"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccAbsoluteUwbInitiationTimeEnabled:Z

    .line 289
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 292
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f020012

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 289
    const-string v10, "location_use_for_country_code_enabled"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mLocationUseForCountryCodeEnabled:Z

    .line 295
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 298
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f020016

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 295
    const-string v10, "uwb_disabled_until_first_toggle"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mUwbDisabledUntilFirstToggle:Z

    .line 301
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 304
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f020004

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 301
    const-string v10, "ccc_supported_sync_codes_little_endian"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccSupportedSyncCodesLittleEndian:Z

    .line 308
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 311
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f020003

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 308
    const-string v10, "ccc_supported_range_data_ntf_config"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccSupportedRangeDataNtfConfig:Z

    .line 314
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 317
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f020013

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 314
    const-string v10, "persistent_cache_use_for_country_code_enabled"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPersistentCacheUseForCountryCodeEnabled:Z

    .line 321
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 324
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f02000e

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 321
    const-string v10, "hw_idle_turn_off_enabled"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mHwIdleTurnOffEnabled:Z

    .line 327
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 330
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f02000d

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 327
    const-string v10, "fused_country_code_provider_enabled"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFusedCountryCodeProviderEnabled:Z

    .line 333
    iget-object v9, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    .line 336
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f02000f

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v9

    .line 333
    const-string v10, "is_antenna_mode_config_supported"

    invoke-static {v0, v10, v9}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mIsAntennaModeConfigSupported:Z

    .line 340
    iget-object v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v9, 0x7f010000

    .line 341
    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mMccMncOemOverrideList:[Ljava/lang/String;

    .line 343
    iget-object v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v9, 0x7f02000b

    .line 344
    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mIsRandomHopmodekeySupported:Z

    int-to-double v9, v2

    .line 347
    invoke-static {v9, v10}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v9

    double-to-float v0, v9

    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFrontAzimuthRadiansPerSecond:F

    int-to-double v9, v6

    .line 348
    invoke-static {v9, v10}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v9

    double-to-float v0, v9

    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackAzimuthRadiansPerSecond:F

    int-to-double v6, v7

    .line 349
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    double-to-float v0, v6

    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mMirrorScoreStdRadians:F

    int-to-float v0, v8

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    .line 350
    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackNoiseInfluenceCoeff:F

    .line 352
    :try_start_356
    invoke-static {v1}, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->valueOf(Ljava/lang/String;)Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPoseSourceType:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;
    :try_end_35c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_356 .. :try_end_35c} :catch_35d

    goto :goto_382

    .line 354
    :catch_35d
    sget-object v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->ROTATION_VECTOR:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    iput-object v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPoseSourceType:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    .line 355
    sget-object v0, Lcom/android/server/uwb/DeviceConfigFacade;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "UWB pose source \'"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' defined in flags oroverlay file is invalid. Defaulting to "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPoseSourceType:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    .line 356
    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 355
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    :goto_382
    iget v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPrimerFovDegree:I

    if-lez v0, :cond_389

    if-ge v0, v4, :cond_389

    goto :goto_38a

    :cond_389
    move v3, v5

    :goto_38a
    iput-boolean v3, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnablePrimerFov:Z

    .line 361
    iget-object v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f02000c

    .line 362
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFiraExtensionForCCCSupported:Z

    goto/16 :goto_43e

    .line 364
    :cond_39d
    iput-boolean v3, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnableFilters:Z

    .line 365
    iput v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterDistanceInliersPercent:I

    const/4 v0, 0x3

    .line 366
    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterDistanceWindow:I

    const/16 v0, 0x32

    .line 367
    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterAngleInliersPercent:I

    const/4 v0, 0x5

    .line 368
    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterAngleWindow:I

    .line 369
    const-string v1, "ROTATION_VECTOR"

    .line 370
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnablePrimerEstElevation:Z

    .line 371
    iput-boolean v3, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnablePrimerAoA:Z

    const/16 v6, 0x3c

    .line 372
    iput v6, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPrimerFovDegree:I

    .line 373
    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPredictionTimeoutSeconds:I

    .line 374
    iput-boolean v3, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnableBackAzimuth:Z

    .line 375
    iput-boolean v3, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnableBackAzimuthMasking:Z

    .line 376
    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackAzimuthWindow:I

    const/16 v6, 0xa

    .line 383
    iput v6, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseAoaCriteriaAngle:I

    .line 384
    iput v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseTimeThresholdMillis:I

    .line 385
    iput v6, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseArraySizeToCheck:I

    const/4 v2, 0x2

    .line 386
    iput v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseArrayStartIndexToCalVariance:I

    const/16 v2, 0x8

    .line 387
    iput v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseArrayEndIndexToCalVariance:I

    .line 388
    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseTrustedVarianceValue:I

    .line 391
    iput v6, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mRxDataMaxPacketsToStore:I

    .line 392
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackgroundRangingEnabled:Z

    .line 393
    iput-boolean v3, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mRangingErrorStreakTimerEnabled:Z

    .line 394
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccRangingStoppedParamsSendEnabled:Z

    .line 395
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccAbsoluteUwbInitiationTimeEnabled:Z

    .line 396
    iput-boolean v3, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mLocationUseForCountryCodeEnabled:Z

    .line 397
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mUwbDisabledUntilFirstToggle:Z

    .line 398
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccSupportedSyncCodesLittleEndian:Z

    .line 399
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccSupportedRangeDataNtfConfig:Z

    .line 400
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPersistentCacheUseForCountryCodeEnabled:Z

    .line 401
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mHwIdleTurnOffEnabled:Z

    .line 402
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFusedCountryCodeProviderEnabled:Z

    .line 403
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mIsAntennaModeConfigSupported:Z

    .line 406
    new-array v0, v5, [Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mMccMncOemOverrideList:[Ljava/lang/String;

    .line 407
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mIsRandomHopmodekeySupported:Z

    const-wide/high16 v6, 0x4028000000000000L    # 12.0

    .line 410
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    double-to-float v0, v6

    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFrontAzimuthRadiansPerSecond:F

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    .line 411
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    double-to-float v0, v6

    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackAzimuthRadiansPerSecond:F

    const-wide/high16 v6, 0x4020000000000000L    # 8.0

    .line 412
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    double-to-float v0, v6

    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mMirrorScoreStdRadians:F

    const v0, 0x3da3d70a    # 0.08f

    .line 413
    iput v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackNoiseInfluenceCoeff:F

    .line 415
    :try_start_40e
    invoke-static {v1}, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->valueOf(Ljava/lang/String;)Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPoseSourceType:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;
    :try_end_414
    .catch Ljava/lang/IllegalArgumentException; {:try_start_40e .. :try_end_414} :catch_415

    goto :goto_432

    .line 417
    :catch_415
    sget-object v0, Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;->ROTATION_VECTOR:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    iput-object v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPoseSourceType:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    .line 418
    sget-object v0, Lcom/android/server/uwb/DeviceConfigFacade;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UWB pose source \'ROTATION_VECTOR\' defined in flags oroverlay file is invalid. Defaulting to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPoseSourceType:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    .line 419
    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 418
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 421
    :goto_432
    iget v0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPrimerFovDegree:I

    if-lez v0, :cond_439

    if-ge v0, v4, :cond_439

    goto :goto_43a

    :cond_439
    move v3, v5

    :goto_43a
    iput-boolean v3, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnablePrimerFov:Z

    .line 424
    iput-boolean v5, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFiraExtensionForCCCSupported:Z

    :goto_43e
    return-void
.end method


# virtual methods
.method public getAdvertiseAoaCriteriaAngle()I
    .registers 1

    .line 586
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseAoaCriteriaAngle:I

    return p0
.end method

.method public getAdvertiseArrayEndIndexToCalVariance()I
    .registers 1

    .line 616
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseArrayEndIndexToCalVariance:I

    return p0
.end method

.method public getAdvertiseArraySizeToCheck()I
    .registers 1

    .line 600
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseArraySizeToCheck:I

    return p0
.end method

.method public getAdvertiseArrayStartIndexToCalVariance()I
    .registers 1

    .line 608
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseArrayStartIndexToCalVariance:I

    return p0
.end method

.method public getAdvertiseTimeThresholdMillis()I
    .registers 1

    .line 593
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseTimeThresholdMillis:I

    return p0
.end method

.method public getAdvertiseTrustedVarianceValue()I
    .registers 1

    .line 624
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mAdvertiseTrustedVarianceValue:I

    return p0
.end method

.method public getBackAzimuthRadiansPerSecond()F
    .registers 1

    .line 565
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackAzimuthRadiansPerSecond:F

    return p0
.end method

.method public getBackAzimuthWindow()I
    .registers 1

    .line 551
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackAzimuthWindow:I

    return p0
.end method

.method public getBackNoiseInfluenceCoeff()F
    .registers 1

    .line 579
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackNoiseInfluenceCoeff:F

    return p0
.end method

.method public getBugReportMinIntervalMs()I
    .registers 1

    .line 453
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBugReportMinIntervalMs:I

    return p0
.end method

.method public getFilterAngleInliersPercent()I
    .registers 1

    .line 481
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterAngleInliersPercent:I

    return p0
.end method

.method public getFilterAngleWindow()I
    .registers 1

    .line 488
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterAngleWindow:I

    return p0
.end method

.method public getFilterDistanceInliersPercent()I
    .registers 1

    .line 467
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterDistanceInliersPercent:I

    return p0
.end method

.method public getFilterDistanceWindow()I
    .registers 1

    .line 474
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFilterDistanceWindow:I

    return p0
.end method

.method public getFrontAzimuthRadiansPerSecond()F
    .registers 1

    .line 558
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFrontAzimuthRadiansPerSecond:F

    return p0
.end method

.method public getMccMncOemOverrideList()[Ljava/lang/String;
    .registers 1

    .line 735
    iget-object p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mMccMncOemOverrideList:[Ljava/lang/String;

    return-object p0
.end method

.method public getMirrorScoreStdRadians()F
    .registers 1

    .line 572
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mMirrorScoreStdRadians:F

    return p0
.end method

.method public getPoseSourceType()Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;
    .registers 1

    .line 495
    iget-object p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPoseSourceType:Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    return-object p0
.end method

.method public getPredictionTimeoutSeconds()I
    .registers 1

    .line 530
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPredictionTimeoutSeconds:I

    return p0
.end method

.method public getPrimerFovDegree()I
    .registers 1

    .line 523
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPrimerFovDegree:I

    return p0
.end method

.method public getRangingResultLogIntervalMs()I
    .registers 1

    .line 432
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mRangingResultLogIntervalMs:I

    return p0
.end method

.method public getRxDataMaxPacketsToStore()I
    .registers 1

    .line 632
    iget p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mRxDataMaxPacketsToStore:I

    return p0
.end method

.method public isAntennaModeConfigSupported()Z
    .registers 1

    .line 728
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mIsAntennaModeConfigSupported:Z

    return p0
.end method

.method public isBackgroundRangingEnabled()Z
    .registers 1

    .line 642
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mBackgroundRangingEnabled:Z

    return p0
.end method

.method public isCccAbsoluteUwbInitiationTimeEnabled()Z
    .registers 1

    .line 668
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccAbsoluteUwbInitiationTimeEnabled:Z

    return p0
.end method

.method public isCccRangingStoppedParamsSendEnabled()Z
    .registers 1

    .line 658
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccRangingStoppedParamsSendEnabled:Z

    return p0
.end method

.method public isCccSupportedRangeDataNtfConfig()Z
    .registers 1

    .line 701
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccSupportedRangeDataNtfConfig:Z

    return p0
.end method

.method public isCccSupportedSyncCodesLittleEndian()Z
    .registers 1

    .line 693
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mCccSupportedSyncCodesLittleEndian:Z

    return p0
.end method

.method public isDeviceErrorBugreportEnabled()Z
    .registers 1

    .line 439
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mDeviceErrorBugreportEnabled:Z

    return p0
.end method

.method public isEnableBackAzimuth()Z
    .registers 1

    .line 537
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnableBackAzimuth:Z

    return p0
.end method

.method public isEnableBackAzimuthMasking()Z
    .registers 1

    .line 544
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnableBackAzimuthMasking:Z

    return p0
.end method

.method public isEnableFilters()Z
    .registers 1

    .line 460
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnableFilters:Z

    return p0
.end method

.method public isEnablePrimerAoA()Z
    .registers 1

    .line 509
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnablePrimerAoA:Z

    return p0
.end method

.method public isEnablePrimerEstElevation()Z
    .registers 1

    .line 502
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnablePrimerEstElevation:Z

    return p0
.end method

.method public isEnablePrimerFov()Z
    .registers 1

    .line 516
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mEnablePrimerFov:Z

    return p0
.end method

.method public isFiraSupportedExtensionForCCC()Z
    .registers 1

    .line 749
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFiraExtensionForCCCSupported:Z

    return p0
.end method

.method public isFusedCountryCodeProviderEnabled()Z
    .registers 1

    .line 722
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mFusedCountryCodeProviderEnabled:Z

    return p0
.end method

.method public isHwIdleTurnOffEnabled()Z
    .registers 1

    .line 715
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mHwIdleTurnOffEnabled:Z

    return p0
.end method

.method public isLocationUseForCountryCodeEnabled()Z
    .registers 1

    .line 677
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mLocationUseForCountryCodeEnabled:Z

    return p0
.end method

.method public isPersistentCacheUseForCountryCodeEnabled()Z
    .registers 1

    .line 708
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mPersistentCacheUseForCountryCodeEnabled:Z

    return p0
.end method

.method public isRandomHopmodekeySupported()Z
    .registers 1

    .line 742
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mIsRandomHopmodekeySupported:Z

    return p0
.end method

.method public isRangingErrorStreakTimerEnabled()Z
    .registers 1

    .line 650
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mRangingErrorStreakTimerEnabled:Z

    return p0
.end method

.method public isSessionInitErrorBugreportEnabled()Z
    .registers 1

    .line 446
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mSessionInitErrorBugreportEnabled:Z

    return p0
.end method

.method public isUwbDisabledUntilFirstToggle()Z
    .registers 1

    .line 686
    iget-boolean p0, p0, Lcom/android/server/uwb/DeviceConfigFacade;->mUwbDisabledUntilFirstToggle:Z

    return p0
.end method
