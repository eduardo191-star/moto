.class public Lcom/android/server/wifi/DppMetrics;
.super Ljava/lang/Object;
.source "DppMetrics.java"


# static fields
.field public static final DPP_OPERATION_TIME:[I


# instance fields
.field private mHistogramDppConfiguratorSuccessCode:Landroid/util/SparseIntArray;

.field private mHistogramDppFailureCode:Landroid/util/SparseIntArray;

.field private mHistogramDppOperationTime:Lcom/android/server/wifi/util/IntHistogram;

.field private final mLock:Ljava/lang/Object;

.field private final mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x19

    const/16 v1, 0x27

    const/4 v2, 0x1

    const/16 v3, 0xa

    .line 60
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/DppMetrics;->DPP_OPERATION_TIME:[I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    .line 61
    new-instance v0, Lcom/android/server/wifi/util/IntHistogram;

    sget-object v1, Lcom/android/server/wifi/DppMetrics;->DPP_OPERATION_TIME:[I

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/IntHistogram;-><init>([I)V

    iput-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppOperationTime:Lcom/android/server/wifi/util/IntHistogram;

    .line 64
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    .line 67
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppConfiguratorSuccessCode:Landroid/util/SparseIntArray;

    .line 69
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    return-void
.end method

.method private consolidateDppFailure(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;
    .registers 5

    .line 345
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    const/4 v0, 0x0

    .line 347
    :goto_7
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 348
    new-instance v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    invoke-direct {v1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;-><init>()V

    aput-object v1, p0, v0

    .line 350
    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->dppStatusType:I

    .line 351
    aget-object v1, p0, v0

    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;->count:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_25
    return-object p0
.end method

.method private consolidateDppSuccess(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;
    .registers 5

    .line 363
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;

    const/4 v0, 0x0

    .line 365
    :goto_7
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 366
    new-instance v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;

    invoke-direct {v1}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;-><init>()V

    aput-object v1, p0, v0

    .line 368
    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;->dppStatusType:I

    .line 369
    aget-object v1, p0, v0

    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;->count:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_25
    return-object p0
.end method


# virtual methods
.method public clear()V
    .registers 4

    .line 326
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 327
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    const/4 v2, 0x0

    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppConfiguratorInitiatorRequests:I

    .line 328
    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeInitiatorRequests:I

    .line 329
    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderRequests:I

    .line 330
    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderSuccess:I

    .line 331
    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeSuccess:I

    .line 332
    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR1CapableEnrolleeResponderDevices:I

    .line 333
    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2CapableEnrolleeResponderDevices:I

    .line 334
    iput v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2EnrolleeResponderIncompatibleConfiguration:I

    .line 335
    iget-object v1, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    .line 336
    iget-object v1, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppOperationTime:Lcom/android/server/wifi/util/IntHistogram;

    invoke-virtual {v1}, Lcom/android/server/wifi/util/IntHistogram;->clear()V

    .line 337
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppConfiguratorSuccessCode:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    .line 338
    monitor-exit v0

    return-void

    :catchall_27
    move-exception p0

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_27

    throw p0
.end method

.method public consolidateProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;
    .registers 5

    .line 379
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;-><init>()V

    .line 380
    iget-object v1, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 381
    :try_start_8
    iget-object v2, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppConfiguratorInitiatorRequests:I

    iput v3, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppConfiguratorInitiatorRequests:I

    .line 383
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeInitiatorRequests:I

    iput v3, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeInitiatorRequests:I

    .line 384
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderRequests:I

    iput v3, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderRequests:I

    .line 385
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderSuccess:I

    iput v3, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderSuccess:I

    .line 386
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeSuccess:I

    iput v3, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeSuccess:I

    .line 387
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR1CapableEnrolleeResponderDevices:I

    iput v3, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR1CapableEnrolleeResponderDevices:I

    .line 389
    iget v3, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2CapableEnrolleeResponderDevices:I

    iput v3, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2CapableEnrolleeResponderDevices:I

    .line 391
    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2EnrolleeResponderIncompatibleConfiguration:I

    iput v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2EnrolleeResponderIncompatibleConfiguration:I

    .line 393
    iget-object v2, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    invoke-direct {p0, v2}, Lcom/android/server/wifi/DppMetrics;->consolidateDppFailure(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    move-result-object v2

    iput-object v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppFailureCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppFailureStatusHistogramBucket;

    .line 394
    iget-object v2, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppConfiguratorSuccessCode:Landroid/util/SparseIntArray;

    .line 395
    invoke-direct {p0, v2}, Lcom/android/server/wifi/DppMetrics;->consolidateDppSuccess(Landroid/util/SparseIntArray;)[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;

    move-result-object v2

    iput-object v2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppConfiguratorSuccessCode:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog$DppConfiguratorSuccessStatusHistogramBucket;

    .line 396
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppOperationTime:Lcom/android/server/wifi/util/IntHistogram;

    invoke-virtual {p0}, Lcom/android/server/wifi/util/IntHistogram;->toProto()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->dppOperationTime:[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    .line 397
    monitor-exit v1

    return-object v0

    :catchall_44
    move-exception p0

    monitor-exit v1
    :try_end_46
    .catchall {:try_start_8 .. :try_end_46} :catchall_44

    throw p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 12

    .line 285
    const-string v0, "mWifiDppLogProto.numDppR2EnrolleeResponderIncompatibleConfiguration="

    const-string v1, "mWifiDppLogProto.numDppR2CapableEnrolleeResponderDevices="

    const-string v2, "mWifiDppLogProto.numDppR1CapableEnrolleeResponderDevices="

    const-string v3, "mWifiDppLogProto.numDppEnrolleeSuccess="

    const-string v4, "mWifiDppLogProto.numDppEnrolleeResponderSuccess="

    const-string v5, "mWifiDppLogProto.numDppEnrolleeResponderRequests="

    const-string v6, "mWifiDppLogProto.numDppEnrolleeInitiatorRequests="

    const-string v7, "mWifiDppLogProto.numDppConfiguratorInitiatorRequests="

    iget-object v8, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 286
    :try_start_13
    const-string v9, "---Easy Connect/DPP metrics---"

    invoke-virtual {p1, v9}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 287
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v7, v7, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppConfiguratorInitiatorRequests:I

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 289
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v6, v6, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeInitiatorRequests:I

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 291
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v5, v5, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderRequests:I

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 293
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v4, v4, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderSuccess:I

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 295
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v3, v3, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeSuccess:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 297
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v2, v2, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR1CapableEnrolleeResponderDevices:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 299
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2CapableEnrolleeResponderDevices:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 301
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2EnrolleeResponderIncompatibleConfiguration:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 304
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-lez v0, :cond_c5

    .line 305
    const-string v0, "mHistogramDppFailureCode="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 306
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_c5

    :catchall_c3
    move-exception p0

    goto :goto_f0

    .line 309
    :cond_c5
    :goto_c5
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppConfiguratorSuccessCode:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-lez v0, :cond_d7

    .line 310
    const-string v0, "mHistogramDppConfiguratorSuccessCode="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 311
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppConfiguratorSuccessCode:Landroid/util/SparseIntArray;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 314
    :cond_d7
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppOperationTime:Lcom/android/server/wifi/util/IntHistogram;

    invoke-virtual {v0}, Lcom/android/server/wifi/util/IntHistogram;->numNonEmptyBuckets()I

    move-result v0

    if-lez v0, :cond_e9

    .line 315
    const-string v0, "mHistogramDppOperationTime="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 316
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppOperationTime:Lcom/android/server/wifi/util/IntHistogram;

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 318
    :cond_e9
    const-string p0, "---End of Easy Connect/DPP metrics---"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 319
    monitor-exit v8

    return-void

    :goto_f0
    monitor-exit v8
    :try_end_f1
    .catchall {:try_start_13 .. :try_end_f1} :catchall_c3

    throw p0
.end method

.method public updateDppConfiguratorInitiatorRequests()V
    .registers 3

    .line 75
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 76
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppConfiguratorInitiatorRequests:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppConfiguratorInitiatorRequests:I

    .line 77
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public updateDppConfiguratorSuccess(I)V
    .registers 5

    .line 150
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    if-eqz p1, :cond_17

    if-eq p1, v1, :cond_9

    goto :goto_21

    .line 159
    :cond_9
    :try_start_9
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppConfiguratorSuccessCode:Landroid/util/SparseIntArray;

    const/4 p1, 0x2

    .line 161
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 159
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_21

    :catchall_15
    move-exception p0

    goto :goto_23

    .line 153
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppConfiguratorSuccessCode:Landroid/util/SparseIntArray;

    .line 155
    invoke-virtual {p0, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p1

    add-int/2addr p1, v1

    .line 153
    invoke-virtual {p0, v1, p1}, Landroid/util/SparseIntArray;->put(II)V

    .line 167
    :goto_21
    monitor-exit v0

    return-void

    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_9 .. :try_end_24} :catchall_15

    throw p0
.end method

.method public updateDppEnrolleeInitiatorRequests()V
    .registers 3

    .line 84
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 85
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeInitiatorRequests:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeInitiatorRequests:I

    .line 86
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public updateDppEnrolleeResponderRequests()V
    .registers 3

    .line 93
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 94
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderRequests:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderRequests:I

    .line 95
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public updateDppEnrolleeResponderSuccess()V
    .registers 3

    .line 102
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 103
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderSuccess:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeResponderSuccess:I

    .line 104
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public updateDppEnrolleeSuccess()V
    .registers 3

    .line 111
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 112
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeSuccess:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppEnrolleeSuccess:I

    .line 113
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public updateDppFailure(I)V
    .registers 5

    .line 174
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_c2

    goto/16 :goto_be

    .line 177
    :pswitch_9
    :try_start_9
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    .line 179
    invoke-virtual {p0, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p1

    add-int/2addr p1, v1

    .line 177
    invoke-virtual {p0, v1, p1}, Landroid/util/SparseIntArray;->put(II)V

    goto/16 :goto_be

    :catchall_15
    move-exception p0

    goto/16 :goto_c0

    .line 183
    :pswitch_18
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/4 p1, 0x2

    .line 185
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 183
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto/16 :goto_be

    .line 189
    :pswitch_25
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/4 p1, 0x3

    .line 191
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 189
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto/16 :goto_be

    .line 195
    :pswitch_32
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/4 p1, 0x4

    .line 197
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 195
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto/16 :goto_be

    .line 201
    :pswitch_3f
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/4 p1, 0x5

    .line 203
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 201
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto/16 :goto_be

    .line 207
    :pswitch_4c
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/4 p1, 0x6

    .line 209
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 207
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_be

    .line 213
    :pswitch_58
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/4 p1, 0x7

    .line 215
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 213
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_be

    .line 219
    :pswitch_64
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/16 p1, 0x8

    .line 221
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 219
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_be

    .line 225
    :pswitch_71
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/16 p1, 0x9

    .line 227
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 225
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_be

    .line 231
    :pswitch_7e
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/16 p1, 0xa

    .line 233
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 231
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_be

    .line 237
    :pswitch_8b
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/16 p1, 0xb

    .line 239
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 237
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_be

    .line 243
    :pswitch_98
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/16 p1, 0xc

    .line 245
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 243
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_be

    .line 250
    :pswitch_a5
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/16 p1, 0xd

    .line 252
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 250
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_be

    .line 256
    :pswitch_b2
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppFailureCode:Landroid/util/SparseIntArray;

    const/16 p1, 0xe

    .line 258
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 256
    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 265
    :goto_be
    monitor-exit v0

    return-void

    :goto_c0
    monitor-exit v0
    :try_end_c1
    .catchall {:try_start_9 .. :try_end_c1} :catchall_15

    throw p0

    :pswitch_data_c2
    .packed-switch -0xe
        :pswitch_b2
        :pswitch_a5
        :pswitch_98
        :pswitch_8b
        :pswitch_7e
        :pswitch_71
        :pswitch_64
        :pswitch_58
        :pswitch_4c
        :pswitch_3f
        :pswitch_32
        :pswitch_25
        :pswitch_18
        :pswitch_9
    .end packed-switch
.end method

.method public updateDppOperationTime(I)V
    .registers 3

    .line 274
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 275
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mHistogramDppOperationTime:Lcom/android/server/wifi/util/IntHistogram;

    div-int/lit16 p1, p1, 0x3e8

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/IntHistogram;->increment(I)V

    .line 276
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p0

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public updateDppR1CapableEnrolleeResponderDevices()V
    .registers 3

    .line 120
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 121
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR1CapableEnrolleeResponderDevices:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR1CapableEnrolleeResponderDevices:I

    .line 122
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public updateDppR2CapableEnrolleeResponderDevices()V
    .registers 3

    .line 129
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 130
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2CapableEnrolleeResponderDevices:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2CapableEnrolleeResponderDevices:I

    .line 131
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public updateDppR2EnrolleeResponderIncompatibleConfiguration()V
    .registers 3

    .line 140
    iget-object v0, p0, Lcom/android/server/wifi/DppMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 141
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/DppMetrics;->mWifiDppLogProto:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;

    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2EnrolleeResponderIncompatibleConfiguration:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiDppLog;->numDppR2EnrolleeResponderIncompatibleConfiguration:I

    .line 142
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method
