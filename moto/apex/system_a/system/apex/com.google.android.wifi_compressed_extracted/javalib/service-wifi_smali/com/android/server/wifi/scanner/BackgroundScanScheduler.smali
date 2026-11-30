.class public Lcom/android/server/wifi/scanner/BackgroundScanScheduler;
.super Ljava/lang/Object;
.source "BackgroundScanScheduler.java"


# static fields
.field private static final EXPONENTIAL_BACK_OFF_BUCKET_IDX:I

.field private static final NUM_OF_REGULAR_BUCKETS:I

.field private static final PREDEFINED_BUCKET_PERIODS:[I


# instance fields
.field private final mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

.field private final mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

.field private mMaxApPerScan:I

.field private mMaxBatch:I

.field private mMaxBuckets:I

.field private mMaxChannelsPerBucket:I

.field private mSchedule:Lcom/android/server/wifi/WifiNative$ScanSettings;

.field private final mSettingsToScheduledBucket:Ljava/util/Map;


# direct methods
.method static bridge synthetic -$$Nest$fgetmChannelHelper(Lcom/android/server/wifi/scanner/BackgroundScanScheduler;)Lcom/android/server/wifi/scanner/ChannelHelper;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetEXPONENTIAL_BACK_OFF_BUCKET_IDX()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->EXPONENTIAL_BACK_OFF_BUCKET_IDX:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetNUM_OF_REGULAR_BUCKETS()I
    .registers 1

    .line 0
    sget v0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->NUM_OF_REGULAR_BUCKETS:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetPREDEFINED_BUCKET_PERIODS()[I
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->PREDEFINED_BUCKET_PERIODS:[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smfindBestRegularBucketIndex(II)I
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->findBestRegularBucketIndex(II)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0xa

    .line 108
    new-array v0, v0, [I

    fill-array-data v0, :array_14

    sput-object v0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->PREDEFINED_BUCKET_PERIODS:[I

    .line 121
    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    sput v1, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->EXPONENTIAL_BACK_OFF_BUCKET_IDX:I

    .line 123
    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    sput v0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->NUM_OF_REGULAR_BUCKETS:I

    return-void

    :array_14
    .array-data 4
        0x7530
        0x1d4c0
        0x75300
        0x2710
        0xea60
        0x1d4c00
        0x3a980
        0xea600
        0x3a9800
        -0x1
    .end array-data
.end method

.method public constructor <init>(Lcom/android/server/wifi/scanner/ChannelHelper;)V
    .registers 3

    .line 368
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    .line 323
    iput v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mMaxBuckets:I

    const/16 v0, 0x10

    .line 324
    iput v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mMaxChannelsPerBucket:I

    const/16 v0, 0xa

    .line 325
    iput v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mMaxBatch:I

    const/16 v0, 0x20

    .line 326
    iput v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mMaxApPerScan:I

    .line 362
    new-instance v0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;-><init>(Lcom/android/server/wifi/scanner/BackgroundScanScheduler;)V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    .line 366
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mSettingsToScheduledBucket:Ljava/util/Map;

    .line 369
    iput-object p1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    .line 370
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->getMaxChannelsPerBucket()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->createSchedule(Ljava/util/List;I)V

    return-void
.end method

.method private addScanToBuckets(Landroid/net/wifi/WifiScanner$ScanSettings;)V
    .registers 4

    .line 495
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->maxPeriodInMs:I

    if-eqz v0, :cond_b

    iget v1, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->periodInMs:I

    if-eq v0, v1, :cond_b

    .line 497
    sget v0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->EXPONENTIAL_BACK_OFF_BUCKET_IDX:I

    goto :goto_13

    .line 499
    :cond_b
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->periodInMs:I

    sget v1, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->NUM_OF_REGULAR_BUCKETS:I

    invoke-static {v0, v1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->findBestRegularBucketIndex(II)I

    move-result v0

    .line 502
    :goto_13
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->getOrCreate(I)Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->addSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    return-void
.end method

.method private cloneScanSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Landroid/net/wifi/WifiScanner$ScanSettings;
    .registers 3

    .line 554
    new-instance p0, Landroid/net/wifi/WifiScanner$ScanSettings;

    invoke-direct {p0}, Landroid/net/wifi/WifiScanner$ScanSettings;-><init>()V

    .line 555
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    iput v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    .line 556
    iget-object v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    iput-object v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    .line 557
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->periodInMs:I

    iput v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->periodInMs:I

    .line 558
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    iput v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    .line 559
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->numBssidsPerScan:I

    iput v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->numBssidsPerScan:I

    .line 560
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->maxScansToCache:I

    iput v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->maxScansToCache:I

    .line 561
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->maxPeriodInMs:I

    iput v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->maxPeriodInMs:I

    .line 562
    iget v0, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->stepCount:I

    iput v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->stepCount:I

    .line 563
    iget-boolean p1, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->isPnoScan:Z

    iput-boolean p1, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->isPnoScan:Z

    return-object p0
.end method

.method private compactBuckets(I)V
    .registers 7

    .line 535
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    sget v1, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->EXPONENTIAL_BACK_OFF_BUCKET_IDX:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->isActive(I)Z

    move-result v0

    if-eqz v0, :cond_c

    add-int/lit8 p1, p1, -0x1

    .line 538
    :cond_c
    sget v0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->NUM_OF_REGULAR_BUCKETS:I

    add-int/lit8 v0, v0, -0x1

    :goto_10
    if-ltz v0, :cond_54

    .line 539
    iget-object v1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    invoke-virtual {v1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->getActiveRegularBucketCount()I

    move-result v1

    if-le v1, p1, :cond_54

    .line 540
    iget-object v1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->isActive(I)Z

    move-result v1

    if-eqz v1, :cond_51

    .line 541
    iget-object v1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->get(I)Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->getSettingsList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 542
    iget v3, v2, Landroid/net/wifi/WifiScanner$ScanSettings;->periodInMs:I

    invoke-static {v3, v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->findBestRegularBucketIndex(II)I

    move-result v3

    .line 543
    iget-object v4, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->getOrCreate(I)Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->addSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    goto :goto_30

    .line 545
    :cond_4c
    iget-object v1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->clear(I)V

    :cond_51
    add-int/lit8 v0, v0, -0x1

    goto :goto_10

    :cond_54
    return-void
.end method

.method private createCurrentBucketSplitSettings(Landroid/net/wifi/WifiScanner$ScanSettings;Ljava/util/Set;)Landroid/net/wifi/WifiScanner$ScanSettings;
    .registers 7

    .line 572
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->cloneScanSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Landroid/net/wifi/WifiScanner$ScanSettings;

    move-result-object p0

    const/4 p1, 0x0

    .line 575
    iput p1, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    .line 576
    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    iput-object v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    .line 578
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_13
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 579
    iget-object v1, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    add-int/lit8 v2, p1, 0x1

    new-instance v3, Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v3, v0}, Landroid/net/wifi/WifiScanner$ChannelSpec;-><init>(I)V

    aput-object v3, v1, p1

    move p1, v2

    goto :goto_13

    :cond_30
    return-object p0
.end method

.method private createSchedule(Ljava/util/List;I)V
    .registers 10

    .line 437
    new-instance v0, Lcom/android/server/wifi/WifiNative$ScanSettings;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNative$ScanSettings;-><init>()V

    .line 438
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->num_buckets:I

    .line 439
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/android/server/wifi/WifiNative$BucketSettings;

    iput-object v1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

    const/4 v1, 0x0

    .line 441
    iput v1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->max_ap_per_scan:I

    .line 442
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->getMaxBatch()I

    move-result v2

    iput v2, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->report_threshold_num_scans:I

    .line 446
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v2, v1

    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    .line 447
    iget-object v4, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

    .line 448
    invoke-virtual {v3, v2, p2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->createBucketSettings(II)Lcom/android/server/wifi/WifiNative$BucketSettings;

    move-result-object v5

    aput-object v5, v4, v2

    .line 449
    invoke-virtual {v3}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->getSettingsList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3d
    :goto_3d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 451
    iget v5, v4, Landroid/net/wifi/WifiScanner$ScanSettings;->numBssidsPerScan:I

    iget v6, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->max_ap_per_scan:I

    if-le v5, v6, :cond_51

    .line 452
    iput v5, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->max_ap_per_scan:I

    .line 455
    :cond_51
    iget v4, v4, Landroid/net/wifi/WifiScanner$ScanSettings;->maxScansToCache:I

    if-eqz v4, :cond_3d

    iget v5, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->report_threshold_num_scans:I

    if-ge v4, v5, :cond_3d

    .line 457
    iput v4, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->report_threshold_num_scans:I

    goto :goto_3d

    :cond_5c
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    :cond_5f
    const/16 p1, 0x64

    .line 463
    iput p1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->report_threshold_percent:I

    .line 465
    iget p1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->max_ap_per_scan:I

    if-eqz p1, :cond_6d

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->getMaxApPerScan()I

    move-result p2

    if-le p1, p2, :cond_73

    .line 466
    :cond_6d
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->getMaxApPerScan()I

    move-result p1

    iput p1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->max_ap_per_scan:I

    .line 470
    :cond_73
    iget p1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->num_buckets:I

    if-lez p1, :cond_9e

    .line 471
    iget-object p1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

    aget-object p1, p1, v1

    iget p1, p1, Lcom/android/server/wifi/WifiNative$BucketSettings;->period_ms:I

    const/4 p2, 0x1

    .line 472
    :goto_7e
    iget v1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->num_buckets:I

    if-ge p2, v1, :cond_8f

    .line 473
    iget-object v1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->buckets:[Lcom/android/server/wifi/WifiNative$BucketSettings;

    aget-object v1, v1, p2

    iget v1, v1, Lcom/android/server/wifi/WifiNative$BucketSettings;->period_ms:I

    invoke-static {v1, p1}, Lcom/android/wifi/x/android/util/Rational;->gcd(II)I

    move-result p1

    add-int/lit8 p2, p2, 0x1

    goto :goto_7e

    :cond_8f
    const/16 p2, 0x2710

    if-ge p1, p2, :cond_9b

    .line 477
    const-string p1, "BackgroundScanScheduler"

    const-string v1, "found gcd less than min gcd"

    invoke-static {p1, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    move p1, p2

    .line 481
    :cond_9b
    iput p1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->base_period_ms:I

    goto :goto_a2

    :cond_9e
    const/16 p1, 0x7530

    .line 483
    iput p1, v0, Lcom/android/server/wifi/WifiNative$ScanSettings;->base_period_ms:I

    .line 486
    :goto_a2
    iput-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mSchedule:Lcom/android/server/wifi/WifiNative$ScanSettings;

    return-void
.end method

.method private createSplitBuckets(Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;Ljava/util/List;)Ljava/util/List;
    .registers 9

    .line 783
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 786
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v1, 0x0

    :goto_a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    if-nez v1, :cond_1a

    move-object v3, p1

    goto :goto_1f

    .line 793
    :cond_1a
    new-instance v3, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    invoke-direct {v3, p0, p1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;-><init>(Lcom/android/server/wifi/scanner/BackgroundScanScheduler;Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;)V

    .line 795
    :goto_1f
    invoke-virtual {v3}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->getChannelCollection()Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    move-result-object v4

    .line 796
    invoke-virtual {v4}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->clear()V

    .line 797
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 798
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->addChannel(I)V

    goto :goto_2a

    :cond_3e
    add-int/lit8 v1, v1, 0x1

    .line 801
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_44
    return-object v0
.end method

.method private createSplitSettings(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;)Landroid/util/Pair;
    .registers 4

    .line 615
    invoke-virtual {p2, p1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->getMissingChannelsFromSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Ljava/util/Set;

    move-result-object v0

    .line 617
    invoke-virtual {p2, p1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->getContainingChannelsFromSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Ljava/util/Set;

    move-result-object p2

    .line 620
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->createCurrentBucketSplitSettings(Landroid/net/wifi/WifiScanner$ScanSettings;Ljava/util/Set;)Landroid/net/wifi/WifiScanner$ScanSettings;

    move-result-object v0

    .line 622
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->createTargetBucketSplitSettings(Landroid/net/wifi/WifiScanner$ScanSettings;Ljava/util/Set;)Landroid/net/wifi/WifiScanner$ScanSettings;

    move-result-object p0

    .line 623
    invoke-static {v0, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method private createTargetBucketSplitSettings(Landroid/net/wifi/WifiScanner$ScanSettings;Ljava/util/Set;)Landroid/net/wifi/WifiScanner$ScanSettings;
    .registers 8

    .line 591
    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->cloneScanSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Landroid/net/wifi/WifiScanner$ScanSettings;

    move-result-object p0

    const/4 v0, 0x0

    .line 594
    iput v0, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->band:I

    .line 595
    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [Landroid/net/wifi/WifiScanner$ChannelSpec;

    iput-object v1, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    .line 597
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_13
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 598
    iget-object v2, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->channels:[Landroid/net/wifi/WifiScanner$ChannelSpec;

    add-int/lit8 v3, v0, 0x1

    new-instance v4, Landroid/net/wifi/WifiScanner$ChannelSpec;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {v4, v1}, Landroid/net/wifi/WifiScanner$ChannelSpec;-><init>(I)V

    aput-object v4, v2, v0

    move v0, v3

    goto :goto_13

    .line 600
    :cond_30
    iget p1, p1, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    and-int/lit8 p1, p1, 0x6

    iput p1, p0, Landroid/net/wifi/WifiScanner$ScanSettings;->reportEvents:I

    return-object p0
.end method

.method private static findBestRegularBucketIndex(II)I
    .registers 7

    .line 509
    sget v0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->NUM_OF_REGULAR_BUCKETS:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, -0x1

    const v1, 0x7fffffff

    const/4 v2, 0x0

    move v3, v0

    :goto_c
    if-ge v2, p1, :cond_1e

    .line 513
    sget-object v4, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->PREDEFINED_BUCKET_PERIODS:[I

    aget v4, v4, v2

    sub-int/2addr v4, p0

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-ge v4, v1, :cond_1b

    move v3, v2

    move v1, v4

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_1e
    if-ne v3, v0, :cond_40

    .line 520
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not find best bucket for period "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " in "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " buckets"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "BackgroundScanScheduler"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_40
    return v3
.end method

.method private fixBuckets(Ljava/util/List;II)Ljava/util/List;
    .registers 9

    .line 814
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 815
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    .line 817
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_56

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    .line 818
    invoke-virtual {v2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->getChannelCollection()Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    move-result-object v3

    .line 819
    invoke-virtual {v3}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->getChannelSet()Ljava/util/Set;

    move-result-object v3

    .line 820
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v4

    if-le v4, p3, :cond_52

    .line 822
    invoke-direct {p0, v3, p3}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->partitionChannelSet(Ljava/util/Set;I)Ljava/util/List;

    move-result-object v3

    .line 823
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v4, v1

    add-int/lit8 v4, v4, -0x1

    if-gt v4, p2, :cond_4e

    .line 825
    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->createSplitBuckets(Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 826
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    .line 827
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3c

    :cond_4c
    move v1, v4

    goto :goto_d

    .line 831
    :cond_4e
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 834
    :cond_52
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_56
    return-object v0
.end method

.method private mergeSettingsToLowerBuckets(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;Ljava/util/ListIterator;)Landroid/util/Pair;
    .registers 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 644
    :cond_2
    :goto_2
    invoke-interface {p3}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 645
    invoke-interface {p3}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    .line 646
    invoke-virtual {v2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->getChannelCollection()Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;

    move-result-object v3

    .line 647
    invoke-virtual {v3, p1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->containsSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1f

    .line 648
    invoke-virtual {v2, p1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->addSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    move-object p2, v2

    :goto_1d
    move v1, v5

    goto :goto_2

    .line 652
    :cond_1f
    invoke-virtual {v3, p1}, Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;->partiallyContainsSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-nez v0, :cond_2c

    .line 655
    invoke-direct {p0, p1, v3}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->createSplitSettings(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;)Landroid/util/Pair;

    move-result-object v0

    goto :goto_30

    .line 658
    :cond_2c
    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->createSplitSettings(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/ChannelHelper$ChannelCollection;)Landroid/util/Pair;

    move-result-object v0

    .line 660
    :goto_30
    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/WifiScanner$ScanSettings;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->addSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    .line 663
    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/net/wifi/WifiScanner$ScanSettings;

    goto :goto_1d

    .line 669
    :cond_3c
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mSettingsToScheduledBucket:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 671
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method private optimizeBuckets()Ljava/util/List;
    .registers 8

    .line 686
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mSettingsToScheduledBucket:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 687
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    invoke-virtual {v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->getSortedActiveRegularBucketList()Ljava/util/List;

    move-result-object v0

    .line 688
    invoke-interface {v0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v1

    .line 692
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 700
    :goto_14
    invoke-interface {v1}, Ljava/util/ListIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7f

    .line 701
    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    .line 702
    invoke-virtual {v3}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->getSettingsList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 704
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 706
    :cond_2b
    :goto_2b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5a

    .line 707
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 709
    invoke-interface {v1}, Ljava/util/ListIterator;->previousIndex()I

    move-result v6

    invoke-interface {v0, v6}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v6

    .line 712
    invoke-direct {p0, v5, v3, v6}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mergeSettingsToLowerBuckets(Landroid/net/wifi/WifiScanner$ScanSettings;Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;Ljava/util/ListIterator;)Landroid/util/Pair;

    move-result-object v5

    .line 715
    iget-object v6, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_2b

    .line 718
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    .line 719
    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Landroid/net/wifi/WifiScanner$ScanSettings;

    if-eqz v5, :cond_2b

    .line 722
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    .line 727
    :cond_5a
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_5f
    if-ge v5, v4, :cond_6d

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 728
    invoke-virtual {v3, v6}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->addSettings(Landroid/net/wifi/WifiScanner$ScanSettings;)Z

    goto :goto_5f

    .line 730
    :cond_6d
    invoke-virtual {v3}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->getSettingsList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7b

    .line 731
    invoke-interface {v1}, Ljava/util/ListIterator;->remove()V

    goto :goto_14

    .line 734
    :cond_7b
    invoke-virtual {v3}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->updateChannelCollection()V

    goto :goto_14

    .line 739
    :cond_7f
    iget-object v1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    sget v2, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->EXPONENTIAL_BACK_OFF_BUCKET_IDX:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->isActive(I)Z

    move-result v1

    if-eqz v1, :cond_ac

    .line 740
    iget-object v1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->get(I)Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    move-result-object v1

    .line 741
    invoke-virtual {v1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->getSettingsList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_97
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 742
    iget-object v4, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mSettingsToScheduledBucket:Ljava/util/Map;

    invoke-interface {v4, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_97

    .line 744
    :cond_a9
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_ac
    return-object v0
.end method

.method private partitionChannelSet(Ljava/util/Set;I)Ljava/util/List;
    .registers 5

    .line 756
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 757
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 758
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 760
    :cond_e
    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 761
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 762
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v1

    if-ne v1, p2, :cond_e

    .line 763
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 764
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    goto :goto_e

    .line 768
    :cond_2c
    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_35

    .line 769
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_35
    return-object p0
.end method


# virtual methods
.method public filterResultsForSettings([Landroid/net/wifi/WifiScanner$ScanData;Landroid/net/wifi/WifiScanner$ScanSettings;)[Landroid/net/wifi/WifiScanner$ScanData;
    .registers 4

    .line 416
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    .line 417
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->getScheduledBucket(Landroid/net/wifi/WifiScanner$ScanSettings;)I

    move-result p0

    .line 416
    invoke-static {v0, p1, p2, p0}, Lcom/android/server/wifi/scanner/ScanScheduleUtil;->filterResultsForSettings(Lcom/android/server/wifi/scanner/ChannelHelper;[Landroid/net/wifi/WifiScanner$ScanData;Landroid/net/wifi/WifiScanner$ScanSettings;I)[Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    return-object p0
.end method

.method public getMaxApPerScan()I
    .registers 1

    .line 355
    iget p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mMaxApPerScan:I

    return p0
.end method

.method public getMaxBatch()I
    .registers 1

    .line 346
    iget p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mMaxBatch:I

    return p0
.end method

.method public getMaxBuckets()I
    .registers 1

    .line 329
    iget p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mMaxBuckets:I

    return p0
.end method

.method public getMaxChannelsPerBucket()I
    .registers 1

    .line 337
    iget p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mMaxChannelsPerBucket:I

    return p0
.end method

.method public getSchedule()Lcom/android/server/wifi/WifiNative$ScanSettings;
    .registers 1

    .line 397
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mSchedule:Lcom/android/server/wifi/WifiNative$ScanSettings;

    return-object p0
.end method

.method public getScheduledBucket(Landroid/net/wifi/WifiScanner$ScanSettings;)I
    .registers 2

    .line 424
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mSettingsToScheduledBucket:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    if-eqz p0, :cond_d

    .line 426
    iget p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;->bucketId:I

    return p0

    .line 428
    :cond_d
    const-string p0, "BackgroundScanScheduler"

    const-string p1, "No bucket found for settings"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0
.end method

.method public setMaxApPerScan(I)V
    .registers 2

    .line 359
    iput p1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mMaxApPerScan:I

    return-void
.end method

.method public setMaxBuckets(I)V
    .registers 2

    .line 333
    iput p1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mMaxBuckets:I

    return-void
.end method

.method public shouldReportFullScanResultForSettings(Landroid/net/wifi/ScanResult;ILandroid/net/wifi/WifiScanner$ScanSettings;)Z
    .registers 5

    .line 406
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mChannelHelper:Lcom/android/server/wifi/scanner/ChannelHelper;

    .line 407
    invoke-virtual {p0, p3}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->getScheduledBucket(Landroid/net/wifi/WifiScanner$ScanSettings;)I

    move-result p0

    .line 406
    invoke-static {v0, p1, p2, p3, p0}, Lcom/android/server/wifi/scanner/ScanScheduleUtil;->shouldReportFullScanResultForSettings(Lcom/android/server/wifi/scanner/ChannelHelper;Landroid/net/wifi/ScanResult;ILandroid/net/wifi/WifiScanner$ScanSettings;I)Z

    move-result p0

    return p0
.end method

.method public updateSchedule(Ljava/util/Collection;)V
    .registers 4

    .line 378
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->mBuckets:Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;

    invoke-virtual {v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->clearAll()V

    .line 379
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiScanner$ScanSettings;

    .line 380
    invoke-direct {p0, v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->addScanToBuckets(Landroid/net/wifi/WifiScanner$ScanSettings;)V

    goto :goto_9

    .line 383
    :cond_19
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->getMaxBuckets()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->compactBuckets(I)V

    .line 385
    invoke-direct {p0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->optimizeBuckets()Ljava/util/List;

    move-result-object p1

    .line 388
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->getMaxBuckets()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->getMaxChannelsPerBucket()I

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->fixBuckets(Ljava/util/List;II)Ljava/util/List;

    move-result-object p1

    .line 390
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->getMaxChannelsPerBucket()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->createSchedule(Ljava/util/List;I)V

    return-void
.end method
