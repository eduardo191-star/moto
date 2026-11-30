.class public Lcom/android/server/wifi/rtt/RttMetrics;
.super Ljava/lang/Object;
.source "RttMetrics.java"


# static fields
.field private static final COUNT_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

.field private static final DISTANCE_MM_HISTOGRAM:[I

.field private static final MEASUREMENT_DURATION_HISTOGRAM_AP:[I

.field private static final MEASUREMENT_DURATION_HISTOGRAM_AWARE:[I


# instance fields
.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mLock:Ljava/lang/Object;

.field private mMeasurementDurationApOnlyHistogram:Landroid/util/SparseIntArray;

.field private mMeasurementDurationWithAwareHistogram:Landroid/util/SparseIntArray;

.field private mNumStartRangingCalls:I

.field private mOverallStatusHistogram:Landroid/util/SparseIntArray;

.field private mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

.field private mVerboseLoggingEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 66
    new-instance v0, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    const/4 v4, 0x1

    const/4 v5, 0x7

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0xa

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;-><init>(IIIII)V

    sput-object v0, Lcom/android/server/wifi/rtt/RttMetrics;->COUNT_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    const/4 v0, 0x6

    .line 77
    new-array v0, v0, [I

    fill-array-data v0, :array_2e

    sput-object v0, Lcom/android/server/wifi/rtt/RttMetrics;->DISTANCE_MM_HISTOGRAM:[I

    const/16 v0, 0x3e8

    const/16 v1, 0x7d0

    const/16 v2, 0xbb8

    const/16 v3, 0xfa0

    .line 80
    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/rtt/RttMetrics;->MEASUREMENT_DURATION_HISTOGRAM_AP:[I

    const/16 v0, 0x1770

    const/16 v2, 0x1f40

    .line 84
    filled-new-array {v1, v3, v0, v2}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/rtt/RttMetrics;->MEASUREMENT_DURATION_HISTOGRAM_AWARE:[I

    return-void

    :array_2e
    .array-data 4
        0x0
        0x1388
        0x3a98
        0x7530
        0xea60
        0x186a0
    .end array-data
.end method

.method public constructor <init>(Lcom/android/server/wifi/Clock;)V
    .registers 5

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mVerboseLoggingEnabled:Z

    .line 52
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mLock:Ljava/lang/Object;

    .line 90
    iput v0, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mNumStartRangingCalls:I

    .line 91
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mOverallStatusHistogram:Landroid/util/SparseIntArray;

    .line 92
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mMeasurementDurationApOnlyHistogram:Landroid/util/SparseIntArray;

    .line 93
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mMeasurementDurationWithAwareHistogram:Landroid/util/SparseIntArray;

    .line 97
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mClock:Lcom/android/server/wifi/Clock;

    const/4 p1, 0x2

    .line 99
    new-array p1, p1, [Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    .line 100
    new-instance v1, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;-><init>(Lcom/android/server/wifi/rtt/RttMetrics;Lcom/android/server/wifi/rtt/RttMetrics-IA;)V

    aput-object v1, p1, v0

    .line 101
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    new-instance v0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    invoke-direct {v0, p0, v2}, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;-><init>(Lcom/android/server/wifi/rtt/RttMetrics;Lcom/android/server/wifi/rtt/RttMetrics-IA;)V

    const/4 p0, 0x1

    aput-object v0, p1, p0

    return-void
.end method

.method private consolidateIndividualStatus(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;
    .registers 5

    .line 333
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;

    const/4 v0, 0x0

    .line 335
    :goto_7
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 336
    new-instance v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;

    invoke-direct {v1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;-><init>()V

    aput-object v1, p0, v0

    .line 337
    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;->statusType:I

    .line 338
    aget-object v1, p0, v0

    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;->count:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_25
    return-object p0
.end method

.method private consolidateNumPeersPerRequest(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;
    .registers 6

    .line 346
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    const/4 v0, 0x0

    .line 348
    :goto_7
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_2f

    .line 349
    new-instance v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    invoke-direct {v1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;-><init>()V

    aput-object v1, p0, v0

    .line 350
    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->start:J

    .line 351
    aget-object v1, p0, v0

    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->end:J

    .line 352
    aget-object v1, p0, v0

    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->count:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_2f
    return-object p0
.end method

.method private consolidateNumRequestsPerApp(Landroid/util/SparseArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;
    .registers 7

    .line 360
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    const/4 v1, 0x0

    .line 361
    :goto_6
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 362
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/rtt/RttMetrics$PerUidInfo;

    iget v2, v2, Lcom/android/server/wifi/rtt/RttMetrics$PerUidInfo;->numRequests:I

    int-to-long v2, v2

    sget-object v4, Lcom/android/server/wifi/rtt/RttMetrics;->COUNT_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    invoke-static {v2, v3, v0, v4}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLogHistogram(JLandroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)I

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 366
    :cond_1d
    sget-object p1, Lcom/android/server/wifi/rtt/RttMetrics;->COUNT_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    invoke-static {v0, p1}, Lcom/android/server/wifi/util/MetricsUtils;->logHistogramToGenericBuckets(Landroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttMetrics;->genericBucketsToRttBuckets([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object p0

    return-object p0
.end method

.method private consolidateOverallStatus(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;
    .registers 5

    .line 305
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;

    const/4 v0, 0x0

    .line 306
    :goto_7
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 307
    new-instance v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;

    invoke-direct {v1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;-><init>()V

    aput-object v1, p0, v0

    .line 308
    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;->statusType:I

    .line 309
    aget-object v1, p0, v0

    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;->count:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_25
    return-object p0
.end method

.method private consolidatePeerType(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;)V
    .registers 5

    .line 316
    iget v0, p2, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numCalls:I

    iput v0, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numRequests:I

    .line 317
    iget v0, p2, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numIndividualCalls:I

    iput v0, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numIndividualRequests:I

    .line 318
    iget-object v0, p2, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->perUidInfo:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    iput v0, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->numApps:I

    .line 319
    iget-object v0, p2, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numRequestsHistogram:Landroid/util/SparseIntArray;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/rtt/RttMetrics;->consolidateNumPeersPerRequest(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumPeersPerRequest:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    .line 321
    iget-object v0, p2, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->perUidInfo:Landroid/util/SparseArray;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/rtt/RttMetrics;->consolidateNumRequestsPerApp(Landroid/util/SparseArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramNumRequestsPerApp:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    .line 322
    iget-object v0, p2, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->requestGapHistogram:Landroid/util/SparseIntArray;

    sget-object v1, Lcom/android/server/wifi/rtt/RttMetrics;->COUNT_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    .line 323
    invoke-static {v0, v1}, Lcom/android/server/wifi/util/MetricsUtils;->logHistogramToGenericBuckets(Landroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v0

    .line 322
    invoke-direct {p0, v0}, Lcom/android/server/wifi/rtt/RttMetrics;->genericBucketsToRttBuckets([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramRequestIntervalMs:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    .line 324
    iget-object v0, p2, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->statusHistogram:Landroid/util/SparseIntArray;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/rtt/RttMetrics;->consolidateIndividualStatus(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramIndividualStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttIndividualStatusHistogramBucket;

    .line 325
    iget-object p2, p2, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->measuredDistanceHistogram:Landroid/util/SparseIntArray;

    sget-object v0, Lcom/android/server/wifi/rtt/RttMetrics;->DISTANCE_MM_HISTOGRAM:[I

    .line 326
    invoke-static {p2, v0}, Lcom/android/server/wifi/util/MetricsUtils;->linearHistogramToGenericBuckets(Landroid/util/SparseIntArray;[I)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object p2

    .line 325
    invoke-direct {p0, p2}, Lcom/android/server/wifi/rtt/RttMetrics;->genericBucketsToRttBuckets([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object p0

    iput-object p0, p1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;->histogramDistance:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    return-void
.end method

.method public static convertRttStatusTypeToProtoEnum(I)I
    .registers 3

    packed-switch p0, :pswitch_data_42

    .line 456
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unrecognized RttStatus: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "RttMetrics"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :pswitch_18
    const/16 p0, 0x10

    return p0

    :pswitch_1b
    const/16 p0, 0xf

    return p0

    :pswitch_1e
    const/16 p0, 0xe

    return p0

    :pswitch_21
    const/16 p0, 0xd

    return p0

    :pswitch_24
    const/16 p0, 0xc

    return p0

    :pswitch_27
    const/16 p0, 0xb

    return p0

    :pswitch_2a
    const/16 p0, 0xa

    return p0

    :pswitch_2d
    const/16 p0, 0x9

    return p0

    :pswitch_30
    const/16 p0, 0x8

    return p0

    :pswitch_33
    const/4 p0, 0x7

    return p0

    :pswitch_35
    const/4 p0, 0x6

    return p0

    :pswitch_37
    const/4 p0, 0x5

    return p0

    :pswitch_39
    const/4 p0, 0x4

    return p0

    :pswitch_3b
    const/4 p0, 0x3

    return p0

    :pswitch_3d
    const/4 p0, 0x2

    return p0

    :pswitch_3f
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_3f
        :pswitch_3d
        :pswitch_3b
        :pswitch_39
        :pswitch_37
        :pswitch_35
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
    .end packed-switch
.end method

.method private genericBucketsToRttBuckets([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;
    .registers 7

    .line 372
    array-length p0, p1

    new-array p0, p0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    const/4 v0, 0x0

    .line 374
    :goto_4
    array-length v1, p1

    if-ge v0, v1, :cond_1f

    .line 375
    new-instance v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    invoke-direct {v1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;-><init>()V

    aput-object v1, p0, v0

    .line 376
    aget-object v2, p1, v0

    iget-wide v3, v2, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->start:J

    iput-wide v3, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->start:J

    .line 377
    iget-wide v3, v2, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->end:J

    iput-wide v3, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->end:J

    .line 378
    iget v2, v2, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->count:I

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;->count:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_1f
    return-object p0
.end method

.method private updatePeerInfoWithRequestInfo(Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;Landroid/os/WorkSource;I)V
    .registers 14

    if-nez p3, :cond_3

    goto :goto_5d

    .line 241
    :cond_3
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 242
    iget v2, p1, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numCalls:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p1, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numCalls:I

    .line 243
    iget v2, p1, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numIndividualCalls:I

    add-int/2addr v2, p3

    iput v2, p1, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numIndividualCalls:I

    .line 244
    iget-object v2, p1, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numRequestsHistogram:Landroid/util/SparseIntArray;

    .line 245
    invoke-virtual {v2, p3}, Landroid/util/SparseIntArray;->get(I)I

    move-result v4

    add-int/2addr v4, v3

    .line 244
    invoke-virtual {v2, p3, v4}, Landroid/util/SparseIntArray;->put(II)V

    const/4 p3, 0x0

    move v2, p3

    .line 248
    :goto_20
    invoke-virtual {p2}, Landroid/os/WorkSource;->size()I

    move-result v4

    if-ge p3, v4, :cond_5d

    .line 249
    invoke-virtual {p2, p3}, Landroid/os/WorkSource;->getUid(I)I

    move-result v4

    .line 251
    iget-object v5, p1, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->perUidInfo:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/rtt/RttMetrics$PerUidInfo;

    if-nez v5, :cond_3a

    .line 253
    new-instance v5, Lcom/android/server/wifi/rtt/RttMetrics$PerUidInfo;

    const/4 v6, 0x0

    invoke-direct {v5, p0, v6}, Lcom/android/server/wifi/rtt/RttMetrics$PerUidInfo;-><init>(Lcom/android/server/wifi/rtt/RttMetrics;Lcom/android/server/wifi/rtt/RttMetrics-IA;)V

    .line 256
    :cond_3a
    iget v6, v5, Lcom/android/server/wifi/rtt/RttMetrics$PerUidInfo;->numRequests:I

    add-int/2addr v6, v3

    iput v6, v5, Lcom/android/server/wifi/rtt/RttMetrics$PerUidInfo;->numRequests:I

    if-nez v2, :cond_53

    .line 258
    iget-wide v6, v5, Lcom/android/server/wifi/rtt/RttMetrics$PerUidInfo;->lastRequestMs:J

    const-wide/16 v8, 0x0

    cmp-long v8, v6, v8

    if-eqz v8, :cond_53

    sub-long v6, v0, v6

    .line 260
    iget-object v2, p1, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->requestGapHistogram:Landroid/util/SparseIntArray;

    sget-object v8, Lcom/android/server/wifi/rtt/RttMetrics;->COUNT_LOG_HISTOGRAM:Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;

    invoke-static {v6, v7, v2, v8}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLogHistogram(JLandroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)I

    move v2, v3

    .line 263
    :cond_53
    iput-wide v0, v5, Lcom/android/server/wifi/rtt/RttMetrics$PerUidInfo;->lastRequestMs:J

    .line 265
    iget-object v6, p1, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->perUidInfo:Landroid/util/SparseArray;

    invoke-virtual {v6, v4, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_20

    :cond_5d
    :goto_5d
    return-void
.end method

.method private updatePeerInfoWithResultInfo(Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;Landroid/net/wifi/rtt/RangingResult;)V
    .registers 5

    .line 270
    invoke-virtual {p2}, Landroid/net/wifi/rtt/RangingResult;->getStatus()I

    move-result p0

    invoke-static {p0}, Lcom/android/server/wifi/rtt/RttMetrics;->convertRttStatusTypeToProtoEnum(I)I

    move-result p0

    .line 271
    iget-object v0, p1, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->statusHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseIntArray;->get(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 272
    invoke-virtual {p2}, Landroid/net/wifi/rtt/RangingResult;->getStatus()I

    move-result p0

    if-eqz p0, :cond_1a

    return-void

    .line 275
    :cond_1a
    invoke-virtual {p2}, Landroid/net/wifi/rtt/RangingResult;->getDistanceMm()I

    move-result p0

    iget-object p1, p1, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->measuredDistanceHistogram:Landroid/util/SparseIntArray;

    sget-object p2, Lcom/android/server/wifi/rtt/RttMetrics;->DISTANCE_MM_HISTOGRAM:[I

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLinearHistogram(ILandroid/util/SparseIntArray;[I)I

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 6

    .line 408
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 409
    :try_start_4
    iput v1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mNumStartRangingCalls:I

    .line 410
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mOverallStatusHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->clear()V

    .line 411
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    new-instance v3, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;-><init>(Lcom/android/server/wifi/rtt/RttMetrics;Lcom/android/server/wifi/rtt/RttMetrics-IA;)V

    aput-object v3, v2, v1

    .line 412
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    new-instance v2, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    invoke-direct {v2, p0, v4}, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;-><init>(Lcom/android/server/wifi/rtt/RttMetrics;Lcom/android/server/wifi/rtt/RttMetrics-IA;)V

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 413
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mMeasurementDurationApOnlyHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    .line 414
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mMeasurementDurationWithAwareHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    .line 415
    monitor-exit v0

    return-void

    :catchall_2b
    move-exception p0

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_4 .. :try_end_2d} :catchall_2b

    throw p0
.end method

.method public consolidateProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;
    .registers 6

    .line 283
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;-><init>()V

    .line 284
    new-instance v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    invoke-direct {v1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;-><init>()V

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->rttToAp:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    .line 285
    new-instance v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    invoke-direct {v1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;-><init>()V

    iput-object v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->rttToAware:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    .line 286
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 287
    :try_start_16
    iget v2, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mNumStartRangingCalls:I

    iput v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->numRequests:I

    .line 288
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mOverallStatusHistogram:Landroid/util/SparseIntArray;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/rtt/RttMetrics;->consolidateOverallStatus(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;

    move-result-object v2

    iput-object v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramOverallStatus:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttOverallStatusHistogramBucket;

    .line 289
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mMeasurementDurationApOnlyHistogram:Landroid/util/SparseIntArray;

    sget-object v3, Lcom/android/server/wifi/rtt/RttMetrics;->MEASUREMENT_DURATION_HISTOGRAM_AP:[I

    .line 290
    invoke-static {v2, v3}, Lcom/android/server/wifi/util/MetricsUtils;->linearHistogramToGenericBuckets(Landroid/util/SparseIntArray;[I)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v2

    .line 289
    invoke-direct {p0, v2}, Lcom/android/server/wifi/rtt/RttMetrics;->genericBucketsToRttBuckets([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object v2

    iput-object v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationApOnly:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    .line 292
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mMeasurementDurationWithAwareHistogram:Landroid/util/SparseIntArray;

    sget-object v3, Lcom/android/server/wifi/rtt/RttMetrics;->MEASUREMENT_DURATION_HISTOGRAM_AWARE:[I

    .line 293
    invoke-static {v2, v3}, Lcom/android/server/wifi/util/MetricsUtils;->linearHistogramToGenericBuckets(Landroid/util/SparseIntArray;[I)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    move-result-object v2

    .line 292
    invoke-direct {p0, v2}, Lcom/android/server/wifi/rtt/RttMetrics;->genericBucketsToRttBuckets([Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    move-result-object v2

    iput-object v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->histogramMeasurementDurationWithAware:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$HistogramBucket;

    .line 296
    iget-object v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->rttToAp:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    iget-object v3, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/rtt/RttMetrics;->consolidatePeerType(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;)V

    .line 297
    iget-object v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog;->rttToAware:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;

    iget-object v3, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/rtt/RttMetrics;->consolidatePeerType(Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiRttLog$RttToPeerLog;Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;)V

    .line 298
    monitor-exit v1

    return-object v0

    :catchall_54
    move-exception p0

    monitor-exit v1
    :try_end_56
    .catchall {:try_start_16 .. :try_end_56} :catchall_54

    throw p0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 10

    .line 392
    const-string p1, "AWARE:"

    const-string p3, "AP:"

    const-string v0, "mMeasurementDurationWithAwareHistogram"

    const-string v1, "mMeasurementDurationApOnlyHistogram"

    const-string v2, "mOverallStatusHistogram:"

    const-string v3, "mNumStartRangingCalls:"

    iget-object v4, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 393
    :try_start_f
    const-string v5, "RTT Metrics:"

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 394
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mNumStartRangingCalls:I

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 395
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mOverallStatusHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 396
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mMeasurementDurationApOnlyHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 397
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mMeasurementDurationWithAwareHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 399
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    const/4 v1, 0x0

    aget-object p3, p3, v1

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 400
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    const/4 p1, 0x1

    aget-object p0, p0, p1

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 401
    monitor-exit v4

    return-void

    :catchall_82
    move-exception p0

    monitor-exit v4
    :try_end_84
    .catchall {:try_start_f .. :try_end_84} :catchall_82

    throw p0
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 137
    iput-boolean p1, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public recordOverallStatus(I)V
    .registers 3

    .line 232
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mOverallStatusHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public recordRequest(Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;)V
    .registers 10

    .line 146
    iget v0, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mNumStartRangingCalls:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mNumStartRangingCalls:I

    .line 150
    iget-object p2, p2, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    move v2, v0

    move v3, v2

    :cond_f
    :goto_f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_45

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/rtt/ResponderConfig;

    if-nez v4, :cond_1e

    goto :goto_f

    .line 154
    :cond_1e
    iget v5, v4, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    const/4 v6, 0x4

    if-ne v5, v6, :cond_26

    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_26
    if-nez v5, :cond_2b

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 159
    :cond_2b
    iget-boolean v5, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mVerboseLoggingEnabled:Z

    if-eqz v5, :cond_f

    .line 160
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Unexpected Responder type: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v4, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "RttMetrics"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f

    .line 166
    :cond_45
    iget-object p2, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    aget-object p2, p2, v0

    invoke-direct {p0, p2, p1, v2}, Lcom/android/server/wifi/rtt/RttMetrics;->updatePeerInfoWithRequestInfo(Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;Landroid/os/WorkSource;I)V

    .line 167
    iget-object p2, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    aget-object p2, p2, v1

    invoke-direct {p0, p2, p1, v3}, Lcom/android/server/wifi/rtt/RttMetrics;->updatePeerInfoWithRequestInfo(Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;Landroid/os/WorkSource;I)V

    return-void
.end method

.method public recordResult(Landroid/net/wifi/rtt/RangingRequest;Ljava/util/List;I)V
    .registers 13

    .line 175
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 176
    iget-object p1, p1, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/rtt/ResponderConfig;

    .line 177
    iget-object v2, v1, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    .line 179
    :cond_1d
    const-string p1, "recordResult: unexpected peer type in responder: "

    const/4 v1, 0x4

    const-string v2, "RttMetrics"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p2, :cond_90

    .line 181
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move v5, v3

    :goto_2b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/rtt/RangingResult;

    if-nez v6, :cond_3a

    goto :goto_2b

    .line 185
    :cond_3a
    invoke-virtual {v6}, Landroid/net/wifi/rtt/RangingResult;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/rtt/ResponderConfig;

    if-nez v7, :cond_58

    .line 187
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "recordResult: found a result which doesn\'t match any requests: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2b

    .line 193
    :cond_58
    iget v8, v7, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    if-nez v8, :cond_64

    .line 194
    iget-object v7, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    aget-object v7, v7, v3

    invoke-direct {p0, v7, v6}, Lcom/android/server/wifi/rtt/RttMetrics;->updatePeerInfoWithResultInfo(Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;Landroid/net/wifi/rtt/RangingResult;)V

    goto :goto_2b

    :cond_64
    if-ne v8, v1, :cond_6f

    .line 197
    iget-object v5, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    aget-object v5, v5, v4

    invoke-direct {p0, v5, v6}, Lcom/android/server/wifi/rtt/RttMetrics;->updatePeerInfoWithResultInfo(Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;Landroid/net/wifi/rtt/RangingResult;)V

    move v5, v4

    goto :goto_2b

    .line 199
    :cond_6f
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2b

    :cond_7f
    if-eqz v5, :cond_89

    .line 203
    iget-object p2, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mMeasurementDurationWithAwareHistogram:Landroid/util/SparseIntArray;

    sget-object v5, Lcom/android/server/wifi/rtt/RttMetrics;->MEASUREMENT_DURATION_HISTOGRAM_AWARE:[I

    invoke-static {p3, p2, v5}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLinearHistogram(ILandroid/util/SparseIntArray;[I)I

    goto :goto_90

    .line 207
    :cond_89
    iget-object p2, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mMeasurementDurationApOnlyHistogram:Landroid/util/SparseIntArray;

    sget-object v5, Lcom/android/server/wifi/rtt/RttMetrics;->MEASUREMENT_DURATION_HISTOGRAM_AP:[I

    invoke-static {p3, p2, v5}, Lcom/android/server/wifi/util/MetricsUtils;->addValueToLinearHistogram(ILandroid/util/SparseIntArray;[I)I

    .line 213
    :cond_90
    :goto_90
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_98
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_d0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/wifi/rtt/ResponderConfig;

    .line 215
    iget v0, p3, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    if-nez v0, :cond_ad

    .line 216
    iget-object p3, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    aget-object p3, p3, v3

    goto :goto_b3

    :cond_ad
    if-ne v0, v1, :cond_c0

    .line 218
    iget-object p3, p0, Lcom/android/server/wifi/rtt/RttMetrics;->mPerPeerTypeInfo:[Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;

    aget-object p3, p3, v4

    .line 223
    :goto_b3
    iget-object p3, p3, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->statusHistogram:Landroid/util/SparseIntArray;

    const/16 v0, 0x11

    .line 224
    invoke-virtual {p3, v0}, Landroid/util/SparseIntArray;->get(I)I

    move-result v5

    add-int/2addr v5, v4

    .line 223
    invoke-virtual {p3, v0, v5}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_98

    .line 220
    :cond_c0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_98

    :cond_d0
    return-void
.end method
