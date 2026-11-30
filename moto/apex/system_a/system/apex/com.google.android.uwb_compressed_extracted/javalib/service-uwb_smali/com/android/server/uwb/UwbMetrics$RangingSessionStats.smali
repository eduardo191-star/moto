.class public Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;
.super Ljava/lang/Object;
.source "UwbMetrics.java"


# instance fields
.field private mActiveDuration:I

.field private mAttributionSource:Landroid/content/AttributionSource;

.field private mChannel:I

.field private mFilterConfigValue:I

.field private mHasValidRangingSinceStart:Z

.field private mInitLatencyMs:I

.field private mInitStatus:I

.field private mInitTimeWallClockMs:J

.field private mIsController:Z

.field private mIsDiscoveredByFramework:Z

.field private mIsInitiator:Z

.field private mIsOutOfBand:Z

.field private mParallelSessionCount:I

.field private mRangingCount:I

.field private mRangingIntervalMs:I

.field private mRangingStatus:I

.field private mRangingType:I

.field private mRxErrorCount:I

.field private mRxPacketCount:I

.field private mRxToUpperLayerCount:I

.field private mSessionId:I

.field private mStartCount:I

.field private mStartFailureCount:I

.field private mStartNoValidReportCount:I

.field private mStartTimeSinceBootMs:J

.field private mStsType:I

.field private mTxErrorCount:I

.field private mTxPacketCount:I

.field private mValidRangingCount:I

.field final synthetic this$0:Lcom/android/server/uwb/UwbMetrics;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveDuration(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mActiveDuration:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmAttributionSource(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Landroid/content/AttributionSource;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mAttributionSource:Landroid/content/AttributionSource;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmChannel(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mChannel:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFilterConfigValue(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mFilterConfigValue:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHasValidRangingSinceStart(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mHasValidRangingSinceStart:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmInitLatencyMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitLatencyMs:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmInitStatus(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitStatus:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsController(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mIsController:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsDiscoveredByFramework(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mIsDiscoveredByFramework:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsInitiator(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mIsInitiator:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsOutOfBand(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mIsOutOfBand:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmParallelSessionCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mParallelSessionCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingIntervalMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingIntervalMs:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingStatus(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingStatus:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingType(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRxErrorCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRxErrorCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRxPacketCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRxPacketCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRxToUpperLayerCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRxToUpperLayerCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStartCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartFailureCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStartFailureCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartNoValidReportCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStartNoValidReportCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartTimeSinceBootMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStartTimeSinceBootMs:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmStsType(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStsType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTxErrorCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mTxErrorCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTxPacketCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mTxPacketCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmValidRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mValidRangingCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmActiveDuration(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mActiveDuration:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHasValidRangingSinceStart(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mHasValidRangingSinceStart:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRangingType(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingType:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRxErrorCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRxErrorCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRxPacketCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRxPacketCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRxToUpperLayerCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRxToUpperLayerCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmStartCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStartCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmStartFailureCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStartFailureCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmStartNoValidReportCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStartNoValidReportCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmStartTimeSinceBootMs(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStartTimeSinceBootMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTxErrorCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mTxErrorCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTxPacketCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mTxPacketCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmValidRangingCount(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mValidRangingCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mconvertInitStatus(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->convertInitStatus(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mconvertRangingStatus(Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->convertRangingStatus(I)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/uwb/UwbMetrics;ILandroid/content/AttributionSource;I)V
    .registers 7

    .line 135
    iput-object p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->this$0:Lcom/android/server/uwb/UwbMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x9

    .line 104
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mChannel:I

    const/4 v0, 0x0

    .line 117
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStsType:I

    .line 120
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mIsDiscoveredByFramework:Z

    const/4 v1, 0x1

    .line 121
    iput-boolean v1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mIsOutOfBand:Z

    .line 129
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingType:I

    .line 131
    invoke-direct {p0}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->composeFilterConfigValue()I

    move-result v0

    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mFilterConfigValue:I

    .line 136
    iput p2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mSessionId:I

    .line 137
    invoke-static {p1}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbMetrics;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getWallClockMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitTimeWallClockMs:J

    .line 138
    iput-object p3, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mAttributionSource:Landroid/content/AttributionSource;

    .line 139
    iput p4, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mParallelSessionCount:I

    return-void
.end method

.method private composeFilterConfigValue()I
    .registers 6

    .line 143
    iget-object p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->this$0:Lcom/android/server/uwb/UwbMetrics;

    invoke-static {p0}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbMetrics;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object p0

    .line 144
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnableFilters()Z

    move-result v0

    .line 145
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnableBackAzimuth()Z

    move-result v1

    shl-int/lit8 v1, v1, 0x1

    .line 146
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnablePrimerAoA()Z

    move-result v2

    shl-int/lit8 v2, v2, 0x2

    .line 147
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnablePrimerEstElevation()Z

    move-result v3

    shl-int/lit8 v3, v3, 0x3

    .line 148
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnablePrimerFov()Z

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    .line 149
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnableBackAzimuthMasking()Z

    move-result p0

    shl-int/lit8 p0, p0, 0x5

    add-int/2addr v0, v1

    add-int/2addr v0, v2

    add-int/2addr v0, v3

    add-int/2addr v0, v4

    add-int/2addr v0, p0

    return v0
.end method

.method private convertInitStatus(I)V
    .registers 5

    const/4 v0, 0x2

    .line 199
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitStatus:I

    if-eqz p1, :cond_21

    const/16 v0, 0x12

    const/4 v1, 0x5

    if-eq p1, v0, :cond_1e

    const/16 v0, 0x14

    const/4 v2, 0x6

    if-eq p1, v0, :cond_1b

    const/4 v0, 0x4

    if-eq p1, v0, :cond_17

    if-eq p1, v1, :cond_17

    if-eq p1, v2, :cond_17

    return-void

    :cond_17
    const/4 p1, 0x3

    .line 213
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitStatus:I

    return-void

    .line 205
    :cond_1b
    iput v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitStatus:I

    return-void

    .line 208
    :cond_1e
    iput v1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitStatus:I

    return-void

    :cond_21
    const/4 p1, 0x1

    .line 202
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitStatus:I

    return-void
.end method

.method private convertRangingStatus(I)V
    .registers 4

    const/4 v0, 0x2

    .line 219
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingStatus:I

    if-eqz p1, :cond_3b

    const/16 v0, 0x1b

    if-eq p1, v0, :cond_3b

    const/16 v0, 0x20

    const/4 v1, 0x5

    if-eq p1, v0, :cond_38

    const/4 v0, 0x4

    if-eq p1, v0, :cond_35

    if-eq p1, v1, :cond_35

    const/4 v1, 0x6

    if-eq p1, v1, :cond_35

    packed-switch p1, :pswitch_data_40

    return-void

    :pswitch_1a
    const/16 p1, 0xb

    .line 244
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingStatus:I

    return-void

    :pswitch_1f
    const/16 p1, 0xa

    .line 241
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingStatus:I

    return-void

    :pswitch_24
    const/16 p1, 0x9

    .line 238
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingStatus:I

    return-void

    :pswitch_29
    const/16 p1, 0x8

    .line 235
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingStatus:I

    return-void

    :pswitch_2e
    const/4 p1, 0x7

    .line 232
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingStatus:I

    return-void

    .line 229
    :pswitch_32
    iput v1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingStatus:I

    return-void

    .line 249
    :cond_35
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingStatus:I

    return-void

    .line 226
    :cond_38
    iput v1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingStatus:I

    return-void

    :cond_3b
    const/4 p1, 0x1

    .line 223
    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingStatus:I

    return-void

    nop

    :pswitch_data_40
    .packed-switch 0x22
        :pswitch_32
        :pswitch_2e
        :pswitch_29
        :pswitch_24
        :pswitch_1f
        :pswitch_1a
    .end packed-switch
.end method

.method private parseAliroParams(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)V
    .registers 3

    const/4 v0, 0x3

    .line 194
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStsType:I

    .line 195
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getChannel()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mChannel:I

    return-void
.end method

.method private parseCccParams(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)V
    .registers 3

    const/4 v0, 0x2

    .line 189
    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStsType:I

    .line 190
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getChannel()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mChannel:I

    return-void
.end method

.method private parseFiraParams(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)V
    .registers 7

    .line 168
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getStsConfig()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_b

    .line 169
    iput v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStsType:I

    goto :goto_30

    .line 170
    :cond_b
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getStsConfig()I

    move-result v0

    const/4 v3, 0x2

    if-eq v0, v2, :cond_2e

    .line 171
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getStsConfig()I

    move-result v0

    if-ne v0, v3, :cond_19

    goto :goto_2e

    .line 174
    :cond_19
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getStsConfig()I

    move-result v0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2b

    .line 175
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getStsConfig()I

    move-result v0

    const/4 v4, 0x4

    if-ne v0, v4, :cond_28

    goto :goto_2b

    .line 179
    :cond_28
    iput v1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStsType:I

    goto :goto_30

    .line 177
    :cond_2b
    :goto_2b
    iput v3, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStsType:I

    goto :goto_30

    .line 173
    :cond_2e
    :goto_2e
    iput v3, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStsType:I

    .line 182
    :goto_30
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceRole()I

    move-result v0

    if-ne v0, v2, :cond_38

    move v0, v2

    goto :goto_39

    :cond_38
    move v0, v1

    :goto_39
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mIsInitiator:Z

    .line 183
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceType()I

    move-result v0

    if-ne v0, v2, :cond_42

    move v1, v2

    :cond_42
    iput-boolean v1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mIsController:Z

    .line 184
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getChannelNumber()I

    move-result v0

    iput v0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mChannel:I

    .line 185
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getRangingIntervalMs()I

    move-result p1

    iput p1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingIntervalMs:I

    return-void
.end method


# virtual methods
.method public parseParams(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V
    .registers 3

    .line 158
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    if-eqz v0, :cond_a

    .line 159
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->parseFiraParams(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)V

    return-void

    .line 160
    :cond_a
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    if-eqz v0, :cond_14

    .line 161
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->parseCccParams(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;)V

    return-void

    .line 162
    :cond_14
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    if-eqz v0, :cond_1d

    .line 163
    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->parseAliroParams(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;)V

    :cond_1d
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 10

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initTime="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 258
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 259
    iget-object v1, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->this$0:Lcom/android/server/uwb/UwbMetrics;

    invoke-static {v1}, Lcom/android/server/uwb/UwbMetrics;->-$$Nest$fgetmLock(Lcom/android/server/uwb/UwbMetrics;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 260
    :try_start_12
    iget-wide v3, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitTimeWallClockMs:J

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 261
    iget-wide v3, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitTimeWallClockMs:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_26

    const-string v2, "            <null>"

    goto :goto_35

    :catchall_22
    move-exception v0

    move-object p0, v0

    goto/16 :goto_12c

    .line 262
    :cond_26
    const-string v8, "%tm-%td %tH:%tM:%tS.%tL"

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    move-object v6, v2

    move-object v7, v2

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v8, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 261
    :goto_35
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    const-string v2, ", sessionId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mSessionId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 264
    const-string v2, ", initLatencyMs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitLatencyMs:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 265
    const-string v2, ", activeDurationMs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mActiveDuration:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 266
    const-string v2, ", rangingCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 267
    const-string v2, ", validRangingCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mValidRangingCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 268
    const-string v2, ", startCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStartCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 269
    const-string v2, ", startFailureCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStartFailureCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 270
    const-string v2, ", startNoValidReportCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mStartNoValidReportCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 271
    const-string v2, ", initStatus="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mInitStatus:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 272
    const-string v2, ", channel="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mChannel:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 273
    const-string v2, ", initiator="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mIsInitiator:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 274
    const-string v2, ", controller="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mIsController:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 275
    const-string v2, ", discoveredByFramework="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mIsDiscoveredByFramework:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 276
    const-string v2, ", uid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-virtual {v2}, Landroid/content/AttributionSource;->getUid()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 277
    const-string v2, ", packageName="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mAttributionSource:Landroid/content/AttributionSource;

    invoke-virtual {v2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 278
    const-string v2, ", rangingIntervalMs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingIntervalMs:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 279
    const-string v2, ", parallelSessionCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mParallelSessionCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 280
    const-string v2, ", rxPacketCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRxPacketCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 281
    const-string v2, ", txPacketCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mTxPacketCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 282
    const-string v2, ", rxErrorCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRxErrorCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 283
    const-string v2, ", txErrorCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mTxErrorCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 284
    const-string v2, ", rxToUpperLayerCount="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRxToUpperLayerCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 285
    const-string v2, ", rangingType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/uwb/UwbMetrics$RangingSessionStats;->mRangingType:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 286
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    .line 287
    :goto_12c
    monitor-exit v1
    :try_end_12d
    .catchall {:try_start_12 .. :try_end_12d} :catchall_22

    throw p0
.end method
