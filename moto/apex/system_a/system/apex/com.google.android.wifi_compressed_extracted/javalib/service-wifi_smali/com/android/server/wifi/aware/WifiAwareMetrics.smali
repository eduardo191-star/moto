.class public Lcom/android/server/wifi/aware/WifiAwareMetrics;
.super Ljava/lang/Object;
.source "WifiAwareMetrics.java"


# static fields
.field private static final DURATION_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

.field private static final RANGING_LIMIT_METERS:[I


# instance fields
.field private mAppsWithDiscoverySessionResourceFailure:Ljava/util/Set;

.field private mAttachDataByUid:Ljava/util/Map;

.field private mAttachStatusData:Landroid/util/SparseIntArray;

.field private mAvailableTimeMs:J

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private mCurrentScreenState:Z

.field private final mDiscoveryAttributionTagMap:Landroid/util/SparseArray;

.field private final mDiscoveryCallerTypeMap:Landroid/util/SparseIntArray;

.field private final mDiscoveryStartTimeMsMap:Landroid/util/SparseLongArray;

.field private final mDiscoveryUidMap:Landroid/util/SparseIntArray;

.field private mEnabledTimeMs:J

.field private final mHasEverScreenOffMap:Landroid/util/SparseBooleanArray;

.field private mHistogramAttachDuration:Landroid/util/SparseIntArray;

.field private mHistogramAwareAvailableDurationMs:Landroid/util/SparseIntArray;

.field private mHistogramAwareEnabledDurationMs:Landroid/util/SparseIntArray;

.field private final mHistogramNdpDuration:Landroid/util/SparseIntArray;

.field private final mHistogramNdpRequestType:Landroid/util/SparseIntArray;

.field private mHistogramPublishDuration:Landroid/util/SparseIntArray;

.field private mHistogramSubscribeDuration:Landroid/util/SparseIntArray;

.field private mHistogramSubscribeGeofenceMax:Landroid/util/SparseIntArray;

.field private mHistogramSubscribeGeofenceMin:Landroid/util/SparseIntArray;

.field private mInBandNdpStatusData:Landroid/util/SparseIntArray;

.field private mInstantModeEnabled:Z

.field private mIs5gAwareSupported:Ljava/lang/Boolean;

.field private mLastCountryCode:Ljava/lang/String;

.field private mLastEnableAwareInThisSampleWindowMs:J

.field private mLastEnableAwareMs:J

.field private mLastEnableUsageInThisSampleWindowMs:J

.field private mLastEnableUsageMs:J

.field private final mLock:Ljava/lang/Object;

.field private mMaxDiscoveryInApp:I

.field private mMaxDiscoveryInSystem:I

.field private mMaxNdiInApp:I

.field private mMaxNdiInSystem:I

.field private mMaxNdpInApp:I

.field private mMaxNdpInSystem:I

.field private mMaxNdpPerNdi:I

.field private mMaxPublishInApp:I

.field private mMaxPublishInSystem:I

.field private mMaxPublishWithRangingInApp:I

.field private mMaxPublishWithRangingInSystem:I

.field private mMaxSecureNdpInApp:I

.field private mMaxSecureNdpInSystem:I

.field private mMaxSubscribeInApp:I

.field private mMaxSubscribeInSystem:I

.field private mMaxSubscribeWithRangingInApp:I

.field private mMaxSubscribeWithRangingInSystem:I

.field private mNdpCreationTimeDuration:Landroid/util/SparseIntArray;

.field private mNdpCreationTimeMax:J

.field private mNdpCreationTimeMin:J

.field private mNdpCreationTimeNumSamples:J

.field private mNdpCreationTimeSum:J

.field private mNdpCreationTimeSumSq:J

.field private mNumMatchesWithRanging:I

.field private mNumMatchesWithoutRangingForRangingEnabledSubscribes:I

.field private mNumSubscribesWithRanging:I

.field private mOutOfBandNdpStatusData:Landroid/util/SparseIntArray;

.field private mPeerFoundByClientId:Ljava/util/Map;

.field private mPublishStatusData:Landroid/util/SparseIntArray;

.field private mSubscribeStatusData:Landroid/util/SparseIntArray;

.field private mWifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 71
    new-instance v0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    const/16 v4, 0x9

    const/16 v5, 0x8

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0xa

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;-><init>(IIIII)V

    sput-object v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->DURATION_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    const/16 v0, 0x3c

    const/16 v1, 0x64

    const/16 v2, 0xa

    const/16 v3, 0x1e

    .line 80
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->RANGING_LIMIT_METERS:[I

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/Clock;Landroid/content/Context;)V
    .registers 7

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    const-wide/16 v0, 0x0

    .line 89
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageMs:J

    .line 90
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageInThisSampleWindowMs:J

    .line 91
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAvailableTimeMs:J

    .line 92
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareAvailableDurationMs:Landroid/util/SparseIntArray;

    .line 95
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareMs:J

    .line 96
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareInThisSampleWindowMs:J

    .line 97
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mEnabledTimeMs:J

    .line 98
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareEnabledDurationMs:Landroid/util/SparseIntArray;

    .line 105
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachDataByUid:Ljava/util/Map;

    .line 106
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachStatusData:Landroid/util/SparseIntArray;

    .line 107
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAttachDuration:Landroid/util/SparseIntArray;

    const/4 v2, 0x0

    .line 110
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInApp:I

    .line 111
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInApp:I

    .line 112
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInApp:I

    .line 113
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInSystem:I

    .line 114
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInSystem:I

    .line 115
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInSystem:I

    .line 116
    new-instance v3, Landroid/util/SparseIntArray;

    invoke-direct {v3}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPublishStatusData:Landroid/util/SparseIntArray;

    .line 117
    new-instance v3, Landroid/util/SparseIntArray;

    invoke-direct {v3}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mSubscribeStatusData:Landroid/util/SparseIntArray;

    .line 118
    new-instance v3, Landroid/util/SparseIntArray;

    invoke-direct {v3}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramPublishDuration:Landroid/util/SparseIntArray;

    .line 119
    new-instance v3, Landroid/util/SparseIntArray;

    invoke-direct {v3}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeDuration:Landroid/util/SparseIntArray;

    .line 120
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    iput-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAppsWithDiscoverySessionResourceFailure:Ljava/util/Set;

    .line 123
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInApp:I

    .line 124
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInApp:I

    .line 125
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInSystem:I

    .line 126
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInSystem:I

    .line 127
    new-instance v3, Landroid/util/SparseIntArray;

    invoke-direct {v3}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMin:Landroid/util/SparseIntArray;

    .line 128
    new-instance v3, Landroid/util/SparseIntArray;

    invoke-direct {v3}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMax:Landroid/util/SparseIntArray;

    .line 129
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumSubscribesWithRanging:I

    .line 130
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithRanging:I

    .line 131
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithoutRangingForRangingEnabledSubscribes:I

    .line 134
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInApp:I

    .line 135
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInApp:I

    .line 136
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInApp:I

    .line 137
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInSystem:I

    .line 138
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInSystem:I

    .line 139
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInSystem:I

    .line 140
    iput v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpPerNdi:I

    .line 141
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mInBandNdpStatusData:Landroid/util/SparseIntArray;

    .line 142
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mOutOfBandNdpStatusData:Landroid/util/SparseIntArray;

    .line 144
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeDuration:Landroid/util/SparseIntArray;

    const-wide/16 v2, -0x1

    .line 145
    iput-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMin:J

    .line 146
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMax:J

    .line 147
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSum:J

    .line 148
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSumSq:J

    .line 149
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeNumSamples:J

    .line 151
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpDuration:Landroid/util/SparseIntArray;

    .line 152
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpRequestType:Landroid/util/SparseIntArray;

    .line 153
    new-instance v0, Landroid/util/SparseLongArray;

    invoke-direct {v0}, Landroid/util/SparseLongArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryStartTimeMsMap:Landroid/util/SparseLongArray;

    .line 154
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryCallerTypeMap:Landroid/util/SparseIntArray;

    .line 155
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryAttributionTagMap:Landroid/util/SparseArray;

    .line 156
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryUidMap:Landroid/util/SparseIntArray;

    const/4 v0, 0x1

    .line 158
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mCurrentScreenState:Z

    const/4 v0, 0x0

    .line 159
    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastCountryCode:Ljava/lang/String;

    .line 160
    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mIs5gAwareSupported:Ljava/lang/Boolean;

    .line 175
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPeerFoundByClientId:Ljava/util/Map;

    .line 176
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHasEverScreenOffMap:Landroid/util/SparseBooleanArray;

    .line 179
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    .line 180
    const-class p1, Landroid/net/wifi/WifiManager;

    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-void
.end method

.method public static addNanHalStatusToHistogram(ILandroid/util/SparseIntArray;)V
    .registers 3

    .line 968
    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->convertNanStatusCodeToProtoEnum(I)I

    move-result p0

    .line 969
    invoke-virtual {p1, p0}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 970
    invoke-virtual {p1, p0, v0}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public static convertNanStatusCodeToProtoEnum(I)I
    .registers 3

    packed-switch p0, :pswitch_data_3a

    .line 1023
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unrecognized NanStatusCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiAwareMetrics"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0xe

    return p0

    :pswitch_19
    const/16 p0, 0xd

    return p0

    :pswitch_1c
    const/16 p0, 0xc

    return p0

    :pswitch_1f
    const/16 p0, 0xb

    return p0

    :pswitch_22
    const/16 p0, 0xa

    return p0

    :pswitch_25
    const/16 p0, 0x9

    return p0

    :pswitch_28
    const/16 p0, 0x8

    return p0

    :pswitch_2b
    const/4 p0, 0x7

    return p0

    :pswitch_2d
    const/4 p0, 0x6

    return p0

    :pswitch_2f
    const/4 p0, 0x5

    return p0

    :pswitch_31
    const/4 p0, 0x4

    return p0

    :pswitch_33
    const/4 p0, 0x3

    return p0

    :pswitch_35
    const/4 p0, 0x2

    return p0

    :pswitch_37
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_37
        :pswitch_35
        :pswitch_33
        :pswitch_31
        :pswitch_2f
        :pswitch_2d
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
    .end packed-switch
.end method

.method public static convertNanStatusCodeToWifiStatsLogEnum(I)I
    .registers 3

    packed-switch p0, :pswitch_data_3a

    .line 1060
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unrecognized NanStatusCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiAwareMetrics"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0xe

    return p0

    :pswitch_19
    const/16 p0, 0xd

    return p0

    :pswitch_1c
    const/16 p0, 0xc

    return p0

    :pswitch_1f
    const/16 p0, 0xb

    return p0

    :pswitch_22
    const/16 p0, 0xa

    return p0

    :pswitch_25
    const/16 p0, 0x9

    return p0

    :pswitch_28
    const/16 p0, 0x8

    return p0

    :pswitch_2b
    const/4 p0, 0x7

    return p0

    :pswitch_2d
    const/4 p0, 0x6

    return p0

    :pswitch_2f
    const/4 p0, 0x5

    return p0

    :pswitch_31
    const/4 p0, 0x4

    return p0

    :pswitch_33
    const/4 p0, 0x3

    return p0

    :pswitch_35
    const/4 p0, 0x2

    return p0

    :pswitch_37
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_37
        :pswitch_35
        :pswitch_33
        :pswitch_31
        :pswitch_2f
        :pswitch_2d
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
    .end packed-switch
.end method

.method private convertNdpRequestTypeToProtoEnum(I)I
    .registers 3

    const/4 p0, 0x1

    if-eqz p1, :cond_23

    const/4 v0, 0x2

    if-eq p1, p0, :cond_22

    const/4 p0, 0x3

    if-eq p1, v0, :cond_21

    if-eq p1, p0, :cond_20

    .line 1099
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unrecognized NdpRequestType: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareMetrics"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_20
    const/4 p0, 0x4

    :cond_21
    return p0

    :cond_22
    return v0

    :cond_23
    return p0
.end method

.method public static convertNdpRoleToWifiStatsLogEnum(I)I
    .registers 3

    const/4 v0, 0x1

    if-eqz p0, :cond_1c

    if-eq p0, v0, :cond_1a

    .line 1075
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unrecognized role: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiAwareMetrics"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1a
    const/4 p0, 0x2

    return p0

    :cond_1c
    return v0
.end method

.method public static histogramToNanRequestProtoArray(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;
    .registers 5

    .line 1112
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    new-array v0, v0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;

    const/4 v1, 0x0

    .line 1114
    :goto_7
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_25

    .line 1115
    new-instance v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;

    invoke-direct {v2}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;-><init>()V

    aput-object v2, v0, v1

    .line 1116
    invoke-virtual {p0, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    iput v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;->ndpRequestType:I

    .line 1117
    aget-object v2, v0, v1

    invoke-virtual {p0, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    iput v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;->count:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_25
    return-object v0
.end method

.method public static histogramToProtoArray([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;
    .registers 7

    .line 951
    array-length v0, p0

    new-array v0, v0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    const/4 v1, 0x0

    .line 954
    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_1f

    .line 955
    new-instance v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    invoke-direct {v2}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;-><init>()V

    aput-object v2, v0, v1

    .line 956
    aget-object v3, p0, v1

    iget-wide v4, v3, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->start:J

    iput-wide v4, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->start:J

    .line 957
    iget-wide v4, v3, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->end:J

    iput-wide v4, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->end:J

    .line 958
    iget v3, v3, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->count:I

    iput v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;->count:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_1f
    return-object v0
.end method

.method public static histogramToProtoArray(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;
    .registers 5

    .line 980
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    new-array v0, v0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    const/4 v1, 0x0

    .line 982
    :goto_7
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_25

    .line 983
    new-instance v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    invoke-direct {v2}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;-><init>()V

    aput-object v2, v0, v1

    .line 984
    invoke-virtual {p0, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    iput v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;->nanStatusType:I

    .line 985
    aget-object v2, v0, v1

    invoke-virtual {p0, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    iput v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;->count:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_25
    return-object v0
.end method

.method private isAwareBandSupported(I)Ljava/lang/Boolean;
    .registers 4

    .line 200
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mWifiManager:Landroid/net/wifi/WifiManager;

    if-eqz p0, :cond_37

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_37

    const/16 v0, 0x10

    .line 202
    :try_start_c
    invoke-virtual {p0, p1, v0}, Landroid/net/wifi/WifiManager;->getUsableChannels(II)Ljava/util/List;

    move-result-object p0

    .line 204
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    .line 202
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_1a
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_c .. :try_end_1a} :catch_1b

    return-object p0

    :catch_1b
    move-exception p0

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to get "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " Aware channels: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareMetrics"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_37
    const/4 p0, 0x0

    return-object p0
.end method

.method private recordDiscoverySessionInternal(ILandroid/util/SparseArray;ZII)V
    .registers 25

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 375
    :goto_f
    invoke-virtual/range {p2 .. p2}, Landroid/util/SparseArray;->size()I

    move-result v13

    if-ge v4, v13, :cond_6a

    move-object/from16 v13, p2

    .line 376
    invoke-virtual {v13, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/server/wifi/aware/WifiAwareClientState;

    .line 377
    invoke-virtual {v15}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v3

    move/from16 v14, p1

    const/16 v16, 0x1

    if-ne v3, v14, :cond_28

    goto :goto_2a

    :cond_28
    const/16 v16, 0x0

    .line 379
    :goto_2a
    invoke-virtual {v15}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getSessions()Landroid/util/SparseArray;

    move-result-object v3

    move/from16 v17, v4

    const/4 v15, 0x0

    .line 380
    :goto_31
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v15, v4, :cond_67

    .line 381
    invoke-virtual {v3, v15}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    .line 382
    invoke-virtual {v4}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isRangingEnabled()Z

    move-result v18

    .line 384
    invoke-virtual {v4}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isPublishSession()Z

    move-result v4

    if-eqz v4, :cond_56

    add-int/lit8 v7, v7, 0x1

    if-eqz v18, :cond_4d

    add-int/lit8 v9, v9, 0x1

    :cond_4d
    if-eqz v16, :cond_64

    add-int/lit8 v5, v5, 0x1

    if-eqz v18, :cond_64

    add-int/lit8 v12, v12, 0x1

    goto :goto_64

    :cond_56
    add-int/lit8 v8, v8, 0x1

    if-eqz v18, :cond_5c

    add-int/lit8 v10, v10, 0x1

    :cond_5c
    if-eqz v16, :cond_64

    add-int/lit8 v6, v6, 0x1

    if-eqz v18, :cond_64

    add-int/lit8 v11, v11, 0x1

    :cond_64
    :goto_64
    add-int/lit8 v15, v15, 0x1

    goto :goto_31

    :cond_67
    add-int/lit8 v4, v17, 0x1

    goto :goto_f

    :cond_6a
    const/16 v16, 0x1

    .line 410
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 411
    :try_start_6f
    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInApp:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInApp:I

    .line 412
    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInApp:I

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInApp:I

    .line 413
    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInApp:I

    add-int/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInApp:I

    .line 415
    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInSystem:I

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInSystem:I

    .line 416
    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInSystem:I

    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInSystem:I

    .line 417
    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInSystem:I

    add-int/2addr v7, v8

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInSystem:I

    .line 420
    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInApp:I

    invoke-static {v4, v12}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInApp:I

    .line 422
    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInApp:I

    invoke-static {v4, v11}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInApp:I

    .line 424
    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInSystem:I

    invoke-static {v4, v9}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInSystem:I

    .line 426
    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInSystem:I

    invoke-static {v4, v10}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInSystem:I

    if-eqz p3, :cond_cc

    .line 429
    iget v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumSubscribesWithRanging:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumSubscribesWithRanging:I

    goto :goto_cc

    :catchall_ca
    move-exception v0

    goto :goto_e1

    :cond_cc
    :goto_cc
    const/4 v4, -0x1

    if-eq v1, v4, :cond_d6

    .line 433
    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMin:Landroid/util/SparseIntArray;

    sget-object v6, Lcom/android/server/wifi/aware/WifiAwareMetrics;->RANGING_LIMIT_METERS:[I

    invoke-static {v1, v5, v6}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLinearHistogram(ILandroid/util/SparseIntArray;[I)I

    :cond_d6
    if-eq v2, v4, :cond_df

    .line 437
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMax:Landroid/util/SparseIntArray;

    sget-object v1, Lcom/android/server/wifi/aware/WifiAwareMetrics;->RANGING_LIMIT_METERS:[I

    invoke-static {v2, v0, v1}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLinearHistogram(ILandroid/util/SparseIntArray;[I)I

    .line 440
    :cond_df
    monitor-exit v3

    return-void

    :goto_e1
    monitor-exit v3
    :try_end_e2
    .catchall {:try_start_6f .. :try_end_e2} :catchall_ca

    throw v0
.end method


# virtual methods
.method public clear()V
    .registers 8

    .line 740
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 741
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 743
    :try_start_9
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareAvailableDurationMs:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->clear()V

    const-wide/16 v3, 0x0

    .line 744
    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAvailableTimeMs:J

    .line 745
    iget-wide v5, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageInThisSampleWindowMs:J

    cmp-long v5, v5, v3

    if-eqz v5, :cond_1e

    .line 746
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageInThisSampleWindowMs:J

    goto :goto_1e

    :catchall_1b
    move-exception p0

    goto/16 :goto_af

    .line 750
    :cond_1e
    :goto_1e
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareEnabledDurationMs:Landroid/util/SparseIntArray;

    invoke-virtual {v5}, Landroid/util/SparseIntArray;->clear()V

    .line 751
    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mEnabledTimeMs:J

    .line 752
    iget-wide v5, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareInThisSampleWindowMs:J

    cmp-long v5, v5, v3

    if-eqz v5, :cond_2d

    .line 753
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareInThisSampleWindowMs:J

    .line 756
    :cond_2d
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachDataByUid:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 757
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 758
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAttachDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    const/4 v0, 0x0

    .line 760
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInApp:I

    .line 761
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInApp:I

    .line 762
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInApp:I

    .line 763
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInSystem:I

    .line 764
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInSystem:I

    .line 765
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInSystem:I

    .line 766
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPublishStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    .line 767
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mSubscribeStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    .line 768
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramPublishDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    .line 769
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    .line 770
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAppsWithDiscoverySessionResourceFailure:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 772
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInApp:I

    .line 773
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInApp:I

    .line 774
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInSystem:I

    .line 775
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInSystem:I

    .line 776
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMin:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    .line 777
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMax:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    .line 778
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumSubscribesWithRanging:I

    .line 779
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithRanging:I

    .line 780
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithoutRangingForRangingEnabledSubscribes:I

    .line 782
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInApp:I

    .line 783
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInApp:I

    .line 784
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInApp:I

    .line 785
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInSystem:I

    .line 786
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInSystem:I

    .line 787
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInSystem:I

    .line 788
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpPerNdi:I

    .line 789
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mInBandNdpStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 790
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mOutOfBandNdpStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 792
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    const-wide/16 v0, -0x1

    .line 793
    iput-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMin:J

    .line 794
    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMax:J

    .line 795
    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSum:J

    .line 796
    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSumSq:J

    .line 797
    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeNumSamples:J

    .line 799
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 800
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpRequestType:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    .line 801
    monitor-exit v2

    return-void

    :goto_af
    monitor-exit v2
    :try_end_b0
    .catchall {:try_start_9 .. :try_end_b0} :catchall_1b

    throw p0
.end method

.method public consolidateProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;
    .registers 13

    .line 643
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;-><init>()V

    .line 644
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 645
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 646
    :try_start_e
    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareAvailableDurationMs:Landroid/util/SparseIntArray;

    sget-object v5, Lcom/android/server/wifi/aware/WifiAwareMetrics;->DURATION_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    .line 647
    invoke-static {v4, v5}, Lcom/android/server/wifi/util/MetricsUtils;->logHistogramToGenericBuckets(Landroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v4

    .line 646
    invoke-static {v4}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v4

    iput-object v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareAvailableDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 649
    iget-wide v6, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAvailableTimeMs:J

    iput-wide v6, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->availableTimeMs:J

    .line 650
    iget-wide v8, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageInThisSampleWindowMs:J

    const-wide/16 v10, 0x0

    cmp-long v4, v8, v10

    if-eqz v4, :cond_31

    sub-long v8, v1, v8

    add-long/2addr v6, v8

    .line 651
    iput-wide v6, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->availableTimeMs:J

    goto :goto_31

    :catchall_2e
    move-exception p0

    goto/16 :goto_179

    .line 654
    :cond_31
    :goto_31
    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareEnabledDurationMs:Landroid/util/SparseIntArray;

    .line 655
    invoke-static {v4, v5}, Lcom/android/server/wifi/util/MetricsUtils;->logHistogramToGenericBuckets(Landroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v4

    .line 654
    invoke-static {v4}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v4

    iput-object v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAwareEnabledDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 657
    iget-wide v4, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mEnabledTimeMs:J

    iput-wide v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->enabledTimeMs:J

    .line 658
    iget-wide v6, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareInThisSampleWindowMs:J

    cmp-long v8, v6, v10

    if-eqz v8, :cond_4b

    sub-long/2addr v1, v6

    add-long/2addr v4, v1

    .line 659
    iput-wide v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->enabledTimeMs:J

    .line 662
    :cond_4b
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachDataByUid:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numApps:I

    const/4 v1, 0x0

    .line 663
    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numAppsUsingIdentityCallback:I

    .line 664
    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentAttachSessionsInApp:I

    .line 665
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachDataByUid:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_62
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_83

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;

    .line 666
    iget-boolean v4, v2, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;->mUsesIdentityCallback:Z

    if-eqz v4, :cond_78

    .line 667
    iget v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numAppsUsingIdentityCallback:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numAppsUsingIdentityCallback:I

    .line 669
    :cond_78
    iget v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentAttachSessionsInApp:I

    iget v2, v2, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;->mMaxConcurrentAttaches:I

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentAttachSessionsInApp:I

    goto :goto_62

    .line 672
    :cond_83
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachStatusData:Landroid/util/SparseIntArray;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachSessionStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    .line 673
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAttachDuration:Landroid/util/SparseIntArray;

    sget-object v2, Lcom/android/server/wifi/aware/WifiAwareMetrics;->DURATION_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    .line 674
    invoke-static {v1, v2}, Lcom/android/server/wifi/util/MetricsUtils;->logHistogramToGenericBuckets(Landroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v1

    .line 673
    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramAttachDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 677
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInApp:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishInApp:I

    .line 678
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInApp:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeInApp:I

    .line 679
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInApp:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentDiscoverySessionsInApp:I

    .line 680
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInSystem:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishInSystem:I

    .line 681
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInSystem:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeInSystem:I

    .line 682
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInSystem:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentDiscoverySessionsInSystem:I

    .line 683
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPublishStatusData:Landroid/util/SparseIntArray;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    .line 684
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mSubscribeStatusData:Landroid/util/SparseIntArray;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    .line 685
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAppsWithDiscoverySessionResourceFailure:Ljava/util/Set;

    .line 686
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numAppsWithDiscoverySessionFailureOutOfResources:I

    .line 687
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramPublishDuration:Landroid/util/SparseIntArray;

    .line 688
    invoke-static {v1, v2}, Lcom/android/server/wifi/util/MetricsUtils;->logHistogramToGenericBuckets(Landroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v1

    .line 687
    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramPublishSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 690
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeDuration:Landroid/util/SparseIntArray;

    .line 691
    invoke-static {v1, v2}, Lcom/android/server/wifi/util/MetricsUtils;->logHistogramToGenericBuckets(Landroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v1

    .line 690
    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 694
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInApp:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishWithRangingInApp:I

    .line 695
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInApp:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeWithRangingInApp:I

    .line 696
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInSystem:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentPublishWithRangingInSystem:I

    .line 697
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInSystem:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSubscribeWithRangingInSystem:I

    .line 698
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMin:Landroid/util/SparseIntArray;

    sget-object v4, Lcom/android/server/wifi/aware/WifiAwareMetrics;->RANGING_LIMIT_METERS:[I

    .line 699
    invoke-static {v1, v4}, Lcom/android/server/wifi/util/MetricsUtils;->linearHistogramToGenericBuckets(Landroid/util/SparseIntArray;[I)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v1

    .line 698
    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMin:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 701
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMax:Landroid/util/SparseIntArray;

    .line 702
    invoke-static {v1, v4}, Lcom/android/server/wifi/util/MetricsUtils;->linearHistogramToGenericBuckets(Landroid/util/SparseIntArray;[I)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v1

    .line 701
    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramSubscribeGeofenceMax:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 704
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumSubscribesWithRanging:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numSubscribesWithRanging:I

    .line 705
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithRanging:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numMatchesWithRanging:I

    .line 706
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithoutRangingForRangingEnabledSubscribes:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->numMatchesWithoutRangingForRangingEnabledSubscribes:I

    .line 709
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInApp:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdiInApp:I

    .line 710
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInSystem:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdiInSystem:I

    .line 711
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInApp:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpInApp:I

    .line 712
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInSystem:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpInSystem:I

    .line 713
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInApp:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSecureNdpInApp:I

    .line 714
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInSystem:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentSecureNdpInSystem:I

    .line 715
    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpPerNdi:I

    iput v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->maxConcurrentNdpPerNdi:I

    .line 716
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mInBandNdpStatusData:Landroid/util/SparseIntArray;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    .line 717
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mOutOfBandNdpStatusData:Landroid/util/SparseIntArray;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramRequestNdpOobStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NanStatusHistogramBucket;

    .line 719
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeDuration:Landroid/util/SparseIntArray;

    .line 720
    invoke-static {v1, v2}, Lcom/android/server/wifi/util/MetricsUtils;->logHistogramToGenericBuckets(Landroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v1

    .line 719
    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpCreationTimeMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 722
    iget-wide v4, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMin:J

    iput-wide v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsMin:J

    .line 723
    iget-wide v4, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMax:J

    iput-wide v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsMax:J

    .line 724
    iget-wide v4, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSum:J

    iput-wide v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsSum:J

    .line 725
    iget-wide v4, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSumSq:J

    iput-wide v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsSumOfSq:J

    .line 726
    iget-wide v4, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeNumSamples:J

    iput-wide v4, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->ndpCreationTimeMsNumSamples:J

    .line 728
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpDuration:Landroid/util/SparseIntArray;

    .line 729
    invoke-static {v1, v2}, Lcom/android/server/wifi/util/MetricsUtils;->logHistogramToGenericBuckets(Landroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v1

    .line 728
    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToProtoArray([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpSessionDurationMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$HistogramBucket;

    .line 731
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpRequestType:Landroid/util/SparseIntArray;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->histogramToNanRequestProtoArray(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog;->histogramNdpRequestType:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiAwareLog$NdpRequestTypeHistogramBucket;

    .line 732
    monitor-exit v3

    return-object v0

    :goto_179
    monitor-exit v3
    :try_end_17a
    .catchall {:try_start_e .. :try_end_17a} :catchall_2e

    throw p0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 813
    const-string p1, "mAvailableTimeMs:"

    const-string p3, "mLastEnableUsageInThisSampleWindowMs:"

    const-string v0, "mLastEnableUsageMs:"

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 814
    :try_start_9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageMs:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 815
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageInThisSampleWindowMs:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 817
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAvailableTimeMs:J

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 818
    const-string p1, "mHistogramAwareAvailableDurationMs:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    move p3, p1

    .line 819
    :goto_43
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareAvailableDurationMs:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_79

    .line 820
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareAvailableDurationMs:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareAvailableDurationMs:Landroid/util/SparseIntArray;

    .line 821
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 820
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_43

    :catchall_76
    move-exception p0

    goto/16 :goto_680

    .line 824
    :cond_79
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mLastEnableAwareMs:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareMs:J

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 825
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mLastEnableAwareInThisSampleWindowMs:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareInThisSampleWindowMs:J

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 827
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mEnabledTimeMs:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mEnabledTimeMs:J

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 828
    const-string p3, "mHistogramAwareEnabledDurationMs:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 829
    :goto_c1
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareEnabledDurationMs:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_f4

    .line 830
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareEnabledDurationMs:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareEnabledDurationMs:Landroid/util/SparseIntArray;

    .line 831
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 830
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_c1

    .line 834
    :cond_f4
    const-string p3, "mAttachDataByUid:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 835
    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachDataByUid:Ljava/util/Map;

    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_103
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_148

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 836
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  uid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ": identity="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 837
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;

    iget-boolean v3, v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;->mUsesIdentityCallback:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", maxConcurrent="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 838
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;

    iget v0, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;->mMaxConcurrentAttaches:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 836
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_103

    .line 840
    :cond_148
    const-string p3, "mAttachStatusData:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 841
    :goto_14e
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_181

    .line 842
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachStatusData:Landroid/util/SparseIntArray;

    .line 843
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 842
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_14e

    .line 845
    :cond_181
    const-string p3, "mHistogramAttachDuration:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 846
    :goto_187
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAttachDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_1ba

    .line 847
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAttachDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAttachDuration:Landroid/util/SparseIntArray;

    .line 848
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 847
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_187

    .line 851
    :cond_1ba
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxPublishInApp:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInApp:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 852
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxSubscribeInApp:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInApp:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 853
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxDiscoveryInApp:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInApp:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 854
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxPublishInSystem:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishInSystem:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 855
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxSubscribeInSystem:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeInSystem:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 856
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxDiscoveryInSystem:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxDiscoveryInSystem:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 857
    const-string p3, "mPublishStatusData:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 858
    :goto_244
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPublishStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_277

    .line 859
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPublishStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPublishStatusData:Landroid/util/SparseIntArray;

    .line 860
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 859
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_244

    .line 862
    :cond_277
    const-string p3, "mSubscribeStatusData:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 863
    :goto_27d
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mSubscribeStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_2b0

    .line 864
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mSubscribeStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mSubscribeStatusData:Landroid/util/SparseIntArray;

    .line 865
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 864
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_27d

    .line 867
    :cond_2b0
    const-string p3, "mHistogramPublishDuration:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 868
    :goto_2b6
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramPublishDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_2e9

    .line 869
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramPublishDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramPublishDuration:Landroid/util/SparseIntArray;

    .line 870
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 869
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_2b6

    .line 872
    :cond_2e9
    const-string p3, "mHistogramSubscribeDuration:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 873
    :goto_2ef
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_322

    .line 874
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeDuration:Landroid/util/SparseIntArray;

    .line 875
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 874
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_2ef

    .line 877
    :cond_322
    const-string p3, "mAppsWithDiscoverySessionResourceFailure:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 878
    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAppsWithDiscoverySessionResourceFailure:Ljava/util/Set;

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_32d
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34e

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 879
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_32d

    .line 883
    :cond_34e
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxPublishWithRangingInApp:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInApp:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 884
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxSubscribeWithRangingInApp:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInApp:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 885
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxPublishWithRangingInSystem:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxPublishWithRangingInSystem:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 886
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxSubscribeWithRangingInSystem:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSubscribeWithRangingInSystem:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 887
    const-string p3, "mHistogramSubscribeGeofenceMin:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 888
    :goto_3ac
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMin:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_3df

    .line 889
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMin:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMin:Landroid/util/SparseIntArray;

    .line 890
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 889
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_3ac

    .line 892
    :cond_3df
    const-string p3, "mHistogramSubscribeGeofenceMax:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 893
    :goto_3e5
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMax:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_418

    .line 894
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMax:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeGeofenceMax:Landroid/util/SparseIntArray;

    .line 895
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 894
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_3e5

    .line 897
    :cond_418
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNumSubscribesWithRanging:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumSubscribesWithRanging:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 898
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNumMatchesWithRanging:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithRanging:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 899
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNumMatchesWithoutRangingForRangingEnabledSubscribes:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithoutRangingForRangingEnabledSubscribes:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 902
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxNdiInApp:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInApp:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 903
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxNdpInApp:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInApp:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 904
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxSecureNdpInApp:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInApp:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 905
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxNdiInSystem:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInSystem:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 906
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxNdpInSystem:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInSystem:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 907
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxSecureNdpInSystem:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInSystem:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 908
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mMaxNdpPerNdi:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpPerNdi:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 909
    const-string p3, "mInBandNdpStatusData:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 910
    :goto_4fa
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mInBandNdpStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_52d

    .line 911
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mInBandNdpStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mInBandNdpStatusData:Landroid/util/SparseIntArray;

    .line 912
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 911
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_4fa

    .line 914
    :cond_52d
    const-string p3, "mOutOfBandNdpStatusData:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 915
    :goto_533
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mOutOfBandNdpStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_566

    .line 916
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mOutOfBandNdpStatusData:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mOutOfBandNdpStatusData:Landroid/util/SparseIntArray;

    .line 917
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 916
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_533

    .line 920
    :cond_566
    const-string p3, "mNdpCreationTimeDuration:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 921
    :goto_56c
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_59f

    .line 922
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeDuration:Landroid/util/SparseIntArray;

    .line 923
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 922
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_56c

    .line 925
    :cond_59f
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNdpCreationTimeMin:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMin:J

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 926
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNdpCreationTimeMax:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMax:J

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 927
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNdpCreationTimeSum:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSum:J

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 928
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNdpCreationTimeSumSq:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSumSq:J

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 929
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNdpCreationTimeNumSamples:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeNumSamples:J

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 931
    const-string p3, "mHistogramNdpDuration:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    move p3, p1

    .line 932
    :goto_613
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p3, v0, :cond_646

    .line 933
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpDuration:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpDuration:Landroid/util/SparseIntArray;

    .line 934
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 933
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_613

    .line 936
    :cond_646
    const-string p3, "mNdpRequestType:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 937
    :goto_64b
    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpRequestType:Landroid/util/SparseIntArray;

    invoke-virtual {p3}, Landroid/util/SparseIntArray;->size()I

    move-result p3

    if-ge p1, p3, :cond_67e

    .line 938
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "  "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpRequestType:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpRequestType:Landroid/util/SparseIntArray;

    .line 939
    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 938
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_64b

    .line 941
    :cond_67e
    monitor-exit v1

    return-void

    :goto_680
    monitor-exit v1
    :try_end_681
    .catchall {:try_start_9 .. :try_end_681} :catchall_76

    throw p0
.end method

.method public handleActiveCountryCodeChanged(Ljava/lang/String;)V
    .registers 3

    .line 216
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastCountryCode:Ljava/lang/String;

    if-eq p1, v0, :cond_d

    .line 217
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastCountryCode:Ljava/lang/String;

    const/4 p1, 0x6

    .line 218
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->isAwareBandSupported(I)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mIs5gAwareSupported:Ljava/lang/Boolean;

    :cond_d
    return-void
.end method

.method public handleScreenStateChanged(Z)V
    .registers 5

    .line 187
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mCurrentScreenState:Z

    if-nez p1, :cond_1a

    const/4 p1, 0x0

    .line 189
    :goto_5
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHasEverScreenOffMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->size()I

    move-result v0

    if-ge p1, v0, :cond_1a

    .line 190
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHasEverScreenOffMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    :cond_1a
    return-void
.end method

.method public recordAttachSession(IZLandroid/util/SparseArray;ILjava/lang/String;I)V
    .registers 12

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 300
    :goto_3
    invoke-virtual {p3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_1a

    .line 301
    invoke-virtual {p3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {v3}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getUid()I

    move-result v3

    if-ne v3, p1, :cond_17

    add-int/lit8 v2, v2, 0x1

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 306
    :cond_1a
    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter p3

    .line 307
    :try_start_1d
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachDataByUid:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;

    if-nez v1, :cond_3d

    .line 309
    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;-><init>(Lcom/android/server/wifi/aware/WifiAwareMetrics-IA;)V

    .line 310
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachDataByUid:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3d

    :catchall_3b
    move-exception p0

    goto :goto_58

    .line 312
    :cond_3d
    :goto_3d
    iget-boolean v3, v1, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;->mUsesIdentityCallback:Z

    or-int/2addr p2, v3

    iput-boolean p2, v1, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;->mUsesIdentityCallback:Z

    .line 313
    iget p2, v1, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;->mMaxConcurrentAttaches:I

    invoke-static {p2, v2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, v1, Lcom/android/server/wifi/aware/WifiAwareMetrics$AttachData;->mMaxConcurrentAttaches:I

    .line 315
    invoke-virtual {p0, v0, p4, p5, p1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordAttachStatus(IILjava/lang/String;I)V

    .line 317
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHasEverScreenOffMap:Landroid/util/SparseBooleanArray;

    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mCurrentScreenState:Z

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {p1, p6, p0}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 318
    monitor-exit p3

    return-void

    :goto_58
    monitor-exit p3
    :try_end_59
    .catchall {:try_start_1d .. :try_end_59} :catchall_3b

    throw p0
.end method

.method public recordAttachSessionDuration(JI)V
    .registers 7

    .line 337
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 338
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    sub-long/2addr v1, p1

    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAttachDuration:Landroid/util/SparseIntArray;

    sget-object p2, Lcom/android/server/wifi/aware/WifiAwareMetrics;->DURATION_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    invoke-static {v1, v2, p1, p2}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLogHistogram(JLandroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)I

    .line 340
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_18

    .line 341
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHasEverScreenOffMap:Landroid/util/SparseBooleanArray;

    invoke-virtual {p0, p3}, Landroid/util/SparseBooleanArray;->delete(I)V

    return-void

    :catchall_18
    move-exception p0

    .line 340
    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw p0
.end method

.method public recordAttachStatus(IILjava/lang/String;I)V
    .registers 6

    .line 325
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 326
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAttachStatusData:Landroid/util/SparseIntArray;

    invoke-static {p1, p0}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->addNanHalStatusToHistogram(ILandroid/util/SparseIntArray;)V

    .line 328
    invoke-static {p1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->convertNanStatusCodeToWifiStatsLogEnum(I)I

    move-result p0

    const/16 p1, 0x27f

    .line 327
    invoke-static {p1, p0, p2, p3, p4}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIILjava/lang/String;I)V

    .line 330
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public recordDisableAware()V
    .registers 10

    .line 278
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 279
    :try_start_3
    iget-wide v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_f

    .line 280
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_2e

    .line 283
    :cond_f
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 284
    iget-wide v5, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareMs:J

    sub-long v5, v1, v5

    iget-object v7, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareEnabledDurationMs:Landroid/util/SparseIntArray;

    sget-object v8, Lcom/android/server/wifi/aware/WifiAwareMetrics;->DURATION_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    invoke-static {v5, v6, v7, v8}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLogHistogram(JLandroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)I

    .line 286
    iget-wide v5, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mEnabledTimeMs:J

    iget-wide v7, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareInThisSampleWindowMs:J

    sub-long/2addr v1, v7

    add-long/2addr v5, v1

    iput-wide v5, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mEnabledTimeMs:J

    .line 287
    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareMs:J

    .line 288
    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareInThisSampleWindowMs:J

    .line 289
    monitor-exit v0

    return-void

    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_d

    throw p0
.end method

.method public recordDisableUsage()V
    .registers 10

    .line 242
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 243
    :try_start_3
    iget-wide v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_16

    .line 244
    const-string p0, "WifiAwareMetrics"

    const-string v1, "disableUsage: mLastEnableUsage not initialized!?"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    monitor-exit v0

    return-void

    :catchall_14
    move-exception p0

    goto :goto_35

    .line 248
    :cond_16
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 249
    iget-wide v5, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageMs:J

    sub-long v5, v1, v5

    iget-object v7, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramAwareAvailableDurationMs:Landroid/util/SparseIntArray;

    sget-object v8, Lcom/android/server/wifi/aware/WifiAwareMetrics;->DURATION_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    invoke-static {v5, v6, v7, v8}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLogHistogram(JLandroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)I

    .line 251
    iget-wide v5, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAvailableTimeMs:J

    iget-wide v7, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageInThisSampleWindowMs:J

    sub-long/2addr v1, v7

    add-long/2addr v5, v1

    iput-wide v5, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAvailableTimeMs:J

    .line 252
    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageMs:J

    .line 253
    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageInThisSampleWindowMs:J

    .line 254
    monitor-exit v0

    return-void

    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_3 .. :try_end_36} :catchall_14

    throw p0
.end method

.method public recordDiscoverySession(ILandroid/util/SparseArray;)V
    .registers 9

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    .line 348
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoverySessionInternal(ILandroid/util/SparseArray;ZII)V

    return-void
.end method

.method public recordDiscoverySessionDuration(JZI)V
    .registers 8

    .line 482
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 483
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    sub-long/2addr v1, p1

    if-eqz p3, :cond_11

    .line 484
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramPublishDuration:Landroid/util/SparseIntArray;

    goto :goto_13

    :catchall_f
    move-exception p0

    goto :goto_2e

    :cond_11
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramSubscribeDuration:Landroid/util/SparseIntArray;

    :goto_13
    sget-object p2, Lcom/android/server/wifi/aware/WifiAwareMetrics;->DURATION_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    .line 483
    invoke-static {v1, v2, p1, p2}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLogHistogram(JLandroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)I

    .line 486
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryStartTimeMsMap:Landroid/util/SparseLongArray;

    invoke-virtual {p1, p4}, Landroid/util/SparseLongArray;->delete(I)V

    .line 487
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryCallerTypeMap:Landroid/util/SparseIntArray;

    invoke-virtual {p1, p4}, Landroid/util/SparseIntArray;->delete(I)V

    .line 488
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryAttributionTagMap:Landroid/util/SparseArray;

    invoke-virtual {p1, p4}, Landroid/util/SparseArray;->delete(I)V

    .line 489
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryUidMap:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p4}, Landroid/util/SparseIntArray;->delete(I)V

    .line 490
    monitor-exit v0

    return-void

    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_f

    throw p0
.end method

.method public recordDiscoverySessionWithRanging(IZIILandroid/util/SparseArray;)V
    .registers 7

    move v0, p3

    move p3, p2

    move-object p2, p5

    move p5, p4

    move p4, v0

    .line 356
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoverySessionInternal(ILandroid/util/SparseArray;ZII)V

    return-void
.end method

.method public recordDiscoveryStatus(IIZIILjava/lang/String;)V
    .registers 10

    .line 458
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p3, :cond_d

    .line 460
    :try_start_5
    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPublishStatusData:Landroid/util/SparseIntArray;

    invoke-static {p2, p3}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->addNanHalStatusToHistogram(ILandroid/util/SparseIntArray;)V

    goto :goto_12

    :catchall_b
    move-exception p0

    goto :goto_3d

    .line 462
    :cond_d
    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mSubscribeStatusData:Landroid/util/SparseIntArray;

    invoke-static {p2, p3}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->addNanHalStatusToHistogram(ILandroid/util/SparseIntArray;)V

    :goto_12
    const/4 p3, 0x4

    if-ne p2, p3, :cond_1e

    .line 466
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mAppsWithDiscoverySessionResourceFailure:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1e
    const/4 p2, -0x1

    if-eq p4, p2, :cond_3b

    .line 469
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryStartTimeMsMap:Landroid/util/SparseLongArray;

    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-virtual {p2, p4, v1, v2}, Landroid/util/SparseLongArray;->put(IJ)V

    .line 470
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryCallerTypeMap:Landroid/util/SparseIntArray;

    invoke-virtual {p2, p4, p5}, Landroid/util/SparseIntArray;->put(II)V

    .line 471
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryAttributionTagMap:Landroid/util/SparseArray;

    invoke-virtual {p2, p4, p6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 472
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryUidMap:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p4, p1}, Landroid/util/SparseIntArray;->put(II)V

    .line 474
    :cond_3b
    monitor-exit v0

    return-void

    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_5 .. :try_end_3e} :catchall_b

    throw p0
.end method

.method public recordDiscoveryStatus(IIZILjava/lang/String;)V
    .registers 13

    const/4 v4, -0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v5, p4

    move-object v6, p5

    .line 449
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordDiscoveryStatus(IIZIILjava/lang/String;)V

    return-void
.end method

.method public recordEnableAware()V
    .registers 6

    .line 261
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 262
    :try_start_3
    iget-wide v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_f

    .line 263
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_26

    .line 265
    :cond_f
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareMs:J

    .line 266
    iput-wide v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableAwareInThisSampleWindowMs:J

    .line 267
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_d

    .line 269
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mIs5gAwareSupported:Ljava/lang/Boolean;

    if-nez v0, :cond_25

    const/4 v0, 0x6

    .line 270
    invoke-direct {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->isAwareBandSupported(I)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mIs5gAwareSupported:Ljava/lang/Boolean;

    :cond_25
    return-void

    .line 267
    :goto_26
    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_d

    throw p0
.end method

.method public recordEnableUsage()V
    .registers 6

    .line 227
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 228
    :try_start_3
    iget-wide v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_15

    .line 229
    const-string v1, "WifiAwareMetrics"

    const-string v2, "enableUsage: mLastEnableUsage*Ms initialized!?"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_21

    .line 231
    :cond_15
    :goto_15
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageMs:J

    .line 232
    iput-wide v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLastEnableUsageInThisSampleWindowMs:J

    .line 233
    monitor-exit v0

    return-void

    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_13

    throw p0
.end method

.method public recordMatchIndicationForRangeEnabledSubscribe(Z)V
    .registers 2

    if-eqz p1, :cond_9

    .line 507
    iget p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithRanging:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithRanging:I

    return-void

    .line 509
    :cond_9
    iget p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithoutRangingForRangingEnabledSubscribes:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNumMatchesWithoutRangingForRangingEnabledSubscribes:I

    return-void
.end method

.method public recordNdpCreation(ILjava/lang/String;Ljava/util/Map;)V
    .registers 16

    .line 524
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 525
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 526
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 529
    invoke-interface {p3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_1c
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_83

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;

    .line 530
    iget v9, v8, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->state:I

    const/16 v10, 0x65

    if-eq v9, v10, :cond_2f

    goto :goto_1c

    .line 536
    :cond_2f
    iget v9, v8, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->uid:I

    const/4 v10, 0x1

    if-ne v9, p1, :cond_3e

    iget-object v9, v8, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->packageName:Ljava/lang/String;

    invoke-static {v9, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3e

    move v9, v10

    goto :goto_3f

    :cond_3e
    move v9, v3

    .line 537
    :goto_3f
    iget-object v11, v8, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->networkSpecifier:Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;

    invoke-virtual {v11}, Landroid/net/wifi/aware/WifiAwareNetworkSpecifier;->getWifiAwareDataPathSecurityConfig()Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    move-result-object v11

    if-eqz v11, :cond_49

    move v11, v10

    goto :goto_4a

    :cond_49
    move v11, v3

    :goto_4a
    if-eqz v9, :cond_57

    add-int/lit8 v4, v4, 0x1

    if-eqz v11, :cond_52

    add-int/lit8 v7, v7, 0x1

    .line 546
    :cond_52
    iget-object v9, v8, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-interface {v1, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_57
    add-int/lit8 v5, v5, 0x1

    if-eqz v11, :cond_5d

    add-int/lit8 v6, v6, 0x1

    .line 556
    :cond_5d
    iget-object v9, v8, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    .line 560
    iget-object v11, v8, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    if-nez v9, :cond_71

    .line 558
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7d

    .line 560
    :cond_71
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 564
    :goto_7d
    iget-object v8, v8, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$AwareNetworkRequestInformation;->interfaceName:Ljava/lang/String;

    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 567
    :cond_83
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 568
    :try_start_86
    iget p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInApp:I

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInApp:I

    .line 569
    iget p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInApp:I

    invoke-static {p2, v4}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInApp:I

    .line 570
    iget p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInApp:I

    invoke-static {p2, v7}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInApp:I

    .line 571
    iget p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInSystem:I

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdiInSystem:I

    .line 572
    iget p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInSystem:I

    invoke-static {p2, v5}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpInSystem:I

    .line 573
    iget p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInSystem:I

    invoke-static {p2, v6}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxSecureNdpInSystem:I

    .line 574
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_c8

    .line 575
    monitor-exit p1

    return-void

    :catchall_c6
    move-exception p0

    goto :goto_e0

    .line 577
    :cond_c8
    iget p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpPerNdi:I

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p3

    invoke-static {p3}, Ljava/util/Collections;->max(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mMaxNdpPerNdi:I

    .line 578
    monitor-exit p1

    return-void

    :goto_e0
    monitor-exit p1
    :try_end_e1
    .catchall {:try_start_86 .. :try_end_e1} :catchall_c6

    throw p0
.end method

.method public recordNdpRequestType(I)V
    .registers 3

    .line 1084
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->convertNdpRequestTypeToProtoEnum(I)I

    move-result p1

    .line 1085
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpRequestType:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public recordNdpSessionDuration(J)V
    .registers 6

    .line 633
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 634
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    sub-long/2addr v1, p1

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHistogramNdpDuration:Landroid/util/SparseIntArray;

    sget-object p1, Lcom/android/server/wifi/aware/WifiAwareMetrics;->DURATION_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    invoke-static {v1, v2, p0, p1}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLogHistogram(JLandroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)I

    .line 636
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public recordNdpStatus(IZIJI)V
    .registers 15

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-wide v4, p4

    move v6, p6

    .line 588
    invoke-virtual/range {v0 .. v7}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->recordNdpStatus(IZIJII)V

    return-void
.end method

.method public recordNdpStatus(IZIJII)V
    .registers 31

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p6

    .line 596
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v3

    if-eqz p2, :cond_14

    .line 598
    :try_start_b
    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mOutOfBandNdpStatusData:Landroid/util/SparseIntArray;

    invoke-static {v1, v4}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->addNanHalStatusToHistogram(ILandroid/util/SparseIntArray;)V

    goto :goto_19

    :catchall_11
    move-exception v0

    goto/16 :goto_9b

    .line 600
    :cond_14
    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mInBandNdpStatusData:Landroid/util/SparseIntArray;

    invoke-static {v1, v4}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->addNanHalStatusToHistogram(ILandroid/util/SparseIntArray;)V

    .line 603
    :goto_19
    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v4}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v4

    sub-long v6, v4, p4

    const-wide/32 v8, 0x7fffffff

    .line 605
    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v10, v10

    .line 607
    iget-object v11, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryStartTimeMsMap:Landroid/util/SparseLongArray;

    const-wide/16 v12, 0x0

    invoke-virtual {v11, v2, v12, v13}, Landroid/util/SparseLongArray;->get(IJ)J

    move-result-wide v11

    sub-long/2addr v4, v11

    .line 608
    invoke-static {v4, v5, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    .line 610
    invoke-static/range {p3 .. p3}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->convertNdpRoleToWifiStatsLogEnum(I)I

    move-result v13

    .line 611
    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->convertNanStatusCodeToWifiStatsLogEnum(I)I

    move-result v15

    iget-boolean v5, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mInstantModeEnabled:Z

    iget-object v8, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryCallerTypeMap:Landroid/util/SparseIntArray;

    .line 613
    invoke-virtual {v8, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v20

    iget-object v8, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryAttributionTagMap:Landroid/util/SparseArray;

    .line 614
    invoke-virtual {v8, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v21, v8

    check-cast v21, Ljava/lang/String;

    iget-object v8, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryUidMap:Landroid/util/SparseIntArray;

    invoke-virtual {v8, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v22

    const/16 v12, 0x27e

    move/from16 v14, p2

    move/from16 v18, p7

    move/from16 v17, v4

    move/from16 v19, v5

    move/from16 v16, v10

    .line 609
    invoke-static/range {v12 .. v22}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIZIIIIZILjava/lang/String;I)V

    if-nez v1, :cond_99

    .line 616
    iget-object v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeDuration:Landroid/util/SparseIntArray;

    sget-object v2, Lcom/android/server/wifi/aware/WifiAwareMetrics;->DURATION_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    invoke-static {v6, v7, v1, v2}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLogHistogram(JLandroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)I

    .line 618
    iget-wide v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMin:J

    const-wide/16 v4, -0x1

    cmp-long v4, v1, v4

    if-nez v4, :cond_79

    move-wide v1, v6

    goto :goto_7d

    :cond_79
    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    :goto_7d
    iput-wide v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMin:J

    .line 620
    iget-wide v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMax:J

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeMax:J

    .line 621
    iget-wide v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSum:J

    add-long/2addr v1, v6

    iput-wide v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSum:J

    .line 622
    iget-wide v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSumSq:J

    mul-long/2addr v6, v6

    add-long/2addr v1, v6

    iput-wide v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeSumSq:J

    .line 623
    iget-wide v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeNumSamples:J

    const-wide/16 v4, 0x1

    add-long/2addr v1, v4

    iput-wide v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mNdpCreationTimeNumSamples:J

    .line 625
    :cond_99
    monitor-exit v3

    return-void

    :goto_9b
    monitor-exit v3
    :try_end_9c
    .catchall {:try_start_b .. :try_end_9c} :catchall_11

    throw v0
.end method

.method public recordPeerFoundResult(II)V
    .registers 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    .line 1180
    iget-object v3, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPeerFoundByClientId:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;

    .line 1181
    const-string v4, "WifiAwareMetrics"

    if-nez v3, :cond_28

    .line 1182
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "No peer found data for clientId= "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1186
    :cond_28
    iget v5, v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mPeerFoundResult:I

    const/4 v6, 0x0

    if-nez v5, :cond_31

    const/4 v5, 0x3

    .line 1188
    invoke-virtual {v0, v1, v2, v5, v6}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->updatePeerFoundResult(IIII)V

    .line 1191
    :cond_31
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "Report peer found result for clientId= "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", sessionId= "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1194
    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryUidMap:Landroid/util/SparseIntArray;

    invoke-virtual {v4, v2, v6}, Landroid/util/SparseIntArray;->get(II)I

    move-result v4

    filled-new-array {v4}, [I

    move-result-object v6

    .line 1195
    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryAttributionTagMap:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v7

    .line 1196
    iget v8, v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mRole:I

    iget v9, v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mPeerFoundResult:I

    iget-wide v10, v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mFromPubSubLatencyMs:J

    iget-wide v12, v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mFromDiscoveryLatencyMs:J

    iget v14, v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mRangingIndication:I

    iget-boolean v15, v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mIsStaConnected:Z

    iget v2, v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mStaFrequency:I

    iget-boolean v4, v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mIs5gAwareSupported:Z

    iget-boolean v3, v3, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mHasEverScreenOff:Z

    const/16 v5, 0x4c6

    move/from16 v16, v2

    move/from16 v18, v3

    move/from16 v17, v4

    invoke-static/range {v5 .. v18}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(I[I[Ljava/lang/String;IIJJIZIZZ)V

    .line 1209
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPeerFoundByClientId:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public recordPeerFoundStart(IZ)V
    .registers 6

    .line 1127
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1128
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPeerFoundByClientId:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;

    if-nez v1, :cond_23

    .line 1130
    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;-><init>(Lcom/android/server/wifi/aware/WifiAwareMetrics-IA;)V

    .line 1131
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPeerFoundByClientId:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_23

    :catchall_21
    move-exception p0

    goto :goto_37

    .line 1133
    :cond_23
    :goto_23
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p0

    iput-wide p0, v1, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mPubSubStartTime:J

    const/4 p0, 0x0

    .line 1134
    iput p0, v1, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mPeerFoundResult:I

    if-eqz p2, :cond_32

    const/4 p0, 0x1

    goto :goto_33

    :cond_32
    const/4 p0, 0x2

    .line 1137
    :goto_33
    iput p0, v1, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mRole:I

    .line 1138
    monitor-exit v0

    return-void

    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_21

    throw p0
.end method

.method public reportAwareInstantModeEnabled(Z)V
    .registers 2

    .line 497
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mInstantModeEnabled:Z

    return-void
.end method

.method public updatePeerFoundResult(IIII)V
    .registers 11

    .line 1146
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mPeerFoundByClientId:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;

    .line 1147
    const-string v1, "WifiAwareMetrics"

    if-nez v0, :cond_22

    .line 1148
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "No peer found data for clientId= "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1151
    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Update peer found for clientId= "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", sessionId= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", result= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", rangingIndication= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1157
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 1158
    iget-wide v3, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mPubSubStartTime:J

    sub-long v3, v1, v3

    iput-wide v3, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mFromPubSubLatencyMs:J

    .line 1159
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mDiscoveryStartTimeMsMap:Landroid/util/SparseLongArray;

    const-wide/16 v4, 0x0

    invoke-virtual {v3, p2, v4, v5}, Landroid/util/SparseLongArray;->get(IJ)J

    move-result-wide v3

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mFromDiscoveryLatencyMs:J

    .line 1160
    iput p3, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mPeerFoundResult:I

    .line 1161
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mHasEverScreenOffMap:Landroid/util/SparseBooleanArray;

    iget-boolean p3, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mCurrentScreenState:Z

    const/4 v1, 0x1

    xor-int/2addr p3, v1

    invoke-virtual {p2, p1, p3}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result p1

    iput-boolean p1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mHasEverScreenOff:Z

    .line 1162
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mIs5gAwareSupported:Ljava/lang/Boolean;

    const/4 p2, 0x0

    if-nez p1, :cond_77

    move p1, p2

    goto :goto_7b

    :cond_77
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    :goto_7b
    iput-boolean p1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mIs5gAwareSupported:Z

    .line 1163
    iget p1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mRangingIndication:I

    or-int/2addr p1, p4

    iput p1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mRangingIndication:I

    .line 1165
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareMetrics;->mWifiManager:Landroid/net/wifi/WifiManager;

    const/4 p1, -0x1

    if-eqz p0, :cond_a0

    .line 1166
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    .line 1167
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object p3

    sget-object p4, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-ne p3, p4, :cond_94

    goto :goto_95

    :cond_94
    move v1, p2

    :goto_95
    iput-boolean v1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mIsStaConnected:Z

    if-eqz v1, :cond_9d

    .line 1169
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result p1

    :cond_9d
    iput p1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mStaFrequency:I

    return-void

    .line 1171
    :cond_a0
    iput-boolean p2, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mIsStaConnected:Z

    .line 1172
    iput p1, v0, Lcom/android/server/wifi/aware/WifiAwareMetrics$PeerFoundSession;->mStaFrequency:I

    return-void
.end method
