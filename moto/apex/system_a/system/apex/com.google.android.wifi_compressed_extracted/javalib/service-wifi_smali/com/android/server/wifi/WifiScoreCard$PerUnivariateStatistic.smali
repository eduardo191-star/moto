.class final Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;
.super Ljava/lang/Object;
.source "WifiScoreCard.java"


# instance fields
.field public count:J

.field public historicalMean:D

.field public historicalVariance:D

.field public intHistogram:Lcom/android/server/wifi/util/IntHistogram;

.field public maxValue:D

.field public minValue:D

.field public sum:D

.field public sumOfSquares:D

.field final synthetic this$0:Lcom/android/server/wifi/WifiScoreCard;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiScoreCard;)V
    .registers 8

    .line 2434
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 2426
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->count:J

    const-wide/16 v0, 0x0

    .line 2427
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sum:D

    .line 2428
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sumOfSquares:D

    const-wide/high16 v2, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    .line 2429
    iput-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->minValue:D

    const-wide/high16 v4, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    .line 2430
    iput-wide v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->maxValue:D

    .line 2431
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalMean:D

    .line 2432
    iput-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalVariance:D

    const/4 p1, 0x0

    .line 2433
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->intHistogram:Lcom/android/server/wifi/util/IntHistogram;

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiScoreCard;[I)V
    .registers 9

    .line 2435
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 2426
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->count:J

    const-wide/16 v0, 0x0

    .line 2427
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sum:D

    .line 2428
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sumOfSquares:D

    const-wide/high16 v2, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    .line 2429
    iput-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->minValue:D

    const-wide/high16 v4, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    .line 2430
    iput-wide v4, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->maxValue:D

    .line 2431
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalMean:D

    .line 2432
    iput-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalVariance:D

    const/4 p1, 0x0

    .line 2433
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->intHistogram:Lcom/android/server/wifi/util/IntHistogram;

    .line 2436
    new-instance p1, Lcom/android/server/wifi/util/IntHistogram;

    invoke-direct {p1, p2}, Lcom/android/server/wifi/util/IntHistogram;-><init>([I)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->intHistogram:Lcom/android/server/wifi/util/IntHistogram;

    return-void
.end method


# virtual methods
.method merge(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V
    .registers 12

    .line 2452
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->hasCount()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 2453
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->count:J

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getCount()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->count:J

    .line 2454
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sum:D

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getSum()D

    move-result-wide v2

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sum:D

    .line 2455
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sumOfSquares:D

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getSumOfSquares()D

    move-result-wide v2

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sumOfSquares:D

    .line 2457
    :cond_21
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->hasMinValue()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 2458
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->minValue:D

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getMinValue()D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->minValue:D

    .line 2460
    :cond_33
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->hasMaxValue()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 2461
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->maxValue:D

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getMaxValue()D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->maxValue:D

    .line 2463
    :cond_45
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->hasHistoricalVariance()Z

    move-result v0

    if-eqz v0, :cond_78

    .line 2464
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalVariance:D

    const-wide/high16 v2, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpg-double v0, v0, v2

    if-gez v0, :cond_6c

    .line 2468
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getHistoricalVariance()D

    move-result-wide v0

    .line 2469
    iget-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalVariance:D

    add-double v4, v0, v2

    .line 2471
    iget-wide v6, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalMean:D

    mul-double/2addr v6, v0

    .line 2472
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getHistoricalMean()D

    move-result-wide v8

    mul-double/2addr v8, v2

    add-double/2addr v6, v8

    div-double/2addr v6, v4

    iput-wide v6, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalMean:D

    mul-double/2addr v0, v2

    div-double/2addr v0, v4

    .line 2474
    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalVariance:D

    goto :goto_78

    .line 2476
    :cond_6c
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getHistoricalMean()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalMean:D

    .line 2477
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getHistoricalVariance()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalVariance:D

    .line 2480
    :cond_78
    :goto_78
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->intHistogram:Lcom/android/server/wifi/util/IntHistogram;

    if-eqz v0, :cond_bd

    .line 2481
    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->getBucketsList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_84
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_bd

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    .line 2482
    invoke-virtual {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->getLow()J

    move-result-wide v1

    .line 2483
    invoke-virtual {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->getNumber()J

    move-result-wide v3

    long-to-int v0, v1

    int-to-long v5, v0

    cmp-long v1, v1, v5

    if-nez v1, :cond_b1

    long-to-int v1, v3

    int-to-long v5, v1

    cmp-long v2, v3, v5

    if-nez v2, :cond_b1

    const-wide/16 v5, 0x0

    cmp-long v2, v3, v5

    if-gez v2, :cond_ab

    goto :goto_b1

    .line 2489
    :cond_ab
    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->intHistogram:Lcom/android/server/wifi/util/IntHistogram;

    invoke-virtual {v2, v0, v1}, Lcom/android/server/wifi/util/IntHistogram;->add(II)V

    goto :goto_84

    .line 2485
    :cond_b1
    :goto_b1
    const-string p1, "WifiScoreCard"

    const-string v0, "Found corrupted histogram! Clearing."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2486
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->intHistogram:Lcom/android/server/wifi/util/IntHistogram;

    invoke-virtual {p0}, Lcom/android/server/wifi/util/IntHistogram;->clear()V

    :cond_bd
    return-void
.end method

.method toUnivariateStatistic()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;
    .registers 6

    .line 2494
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;

    move-result-object v0

    .line 2495
    iget-wide v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->count:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_27

    .line 2496
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;->setCount(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sum:D

    .line 2497
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;->setSum(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sumOfSquares:D

    .line 2498
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;->setSumOfSquares(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->minValue:D

    .line 2499
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;->setMinValue(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->maxValue:D

    .line 2500
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;->setMaxValue(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;

    .line 2502
    :cond_27
    iget-wide v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalVariance:D

    const-wide/high16 v3, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpg-double v1, v1, v3

    if-gez v1, :cond_3a

    .line 2503
    iget-wide v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalMean:D

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;->setHistoricalMean(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->historicalVariance:D

    .line 2504
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;->setHistoricalVariance(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;

    .line 2506
    :cond_3a
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    iget-boolean v1, v1, Lcom/android/server/wifi/WifiScoreCard;->mPersistentHistograms:Z

    if-eqz v1, :cond_77

    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->intHistogram:Lcom/android/server/wifi/util/IntHistogram;

    if-eqz v1, :cond_77

    .line 2507
    invoke-virtual {v1}, Lcom/android/server/wifi/util/IntHistogram;->numNonEmptyBuckets()I

    move-result v1

    if-lez v1, :cond_77

    .line 2508
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->intHistogram:Lcom/android/server/wifi/util/IntHistogram;

    invoke-virtual {p0}, Lcom/android/server/wifi/util/IntHistogram;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_50
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_77

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/util/IntHistogram$Bucket;

    .line 2509
    iget v2, v1, Lcom/android/server/wifi/util/IntHistogram$Bucket;->count:I

    if-nez v2, :cond_61

    goto :goto_50

    .line 2511
    :cond_61
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;

    move-result-object v2

    iget v3, v1, Lcom/android/server/wifi/util/IntHistogram$Bucket;->start:I

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;->setLow(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;

    move-result-object v2

    iget v1, v1, Lcom/android/server/wifi/util/IntHistogram$Bucket;->count:I

    int-to-long v3, v1

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;->setNumber(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;

    move-result-object v1

    .line 2510
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;->addBuckets(Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;

    goto :goto_50

    .line 2514
    :cond_77
    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    return-object p0
.end method

.method update(D)V
    .registers 7

    .line 2439
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->count:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->count:J

    .line 2440
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sum:D

    add-double/2addr v0, p1

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sum:D

    .line 2441
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sumOfSquares:D

    mul-double v2, p1, p1

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->sumOfSquares:D

    .line 2442
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->minValue:D

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->minValue:D

    .line 2443
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->maxValue:D

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->maxValue:D

    .line 2444
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->intHistogram:Lcom/android/server/wifi/util/IntHistogram;

    if-eqz p0, :cond_30

    double-to-float p1, p1

    .line 2445
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/util/IntHistogram;->add(II)V

    :cond_30
    return-void
.end method
