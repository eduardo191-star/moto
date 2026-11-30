.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# static fields
.field public static final BUCKETS_FIELD_NUMBER:I = 0x8

.field public static final COUNT_FIELD_NUMBER:I = 0x1

.field private static final DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

.field public static final HISTORICAL_MEAN_FIELD_NUMBER:I = 0x6

.field public static final HISTORICAL_VARIANCE_FIELD_NUMBER:I = 0x7

.field public static final MAX_VALUE_FIELD_NUMBER:I = 0x5

.field public static final MIN_VALUE_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser; = null

.field public static final SUM_FIELD_NUMBER:I = 0x2

.field public static final SUM_OF_SQUARES_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private buckets_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

.field private count_:J

.field private historicalMean_:D

.field private historicalVariance_:D

.field private maxValue_:D

.field private minValue_:D

.field private sumOfSquares_:D

.field private sum_:D


# direct methods
.method static bridge synthetic -$$Nest$maddBuckets(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->addBuckets(Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetCount(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->setCount(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetHistoricalMean(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->setHistoricalMean(D)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetHistoricalVariance(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->setHistoricalVariance(D)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMaxValue(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->setMaxValue(D)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMinValue(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->setMinValue(D)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSum(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->setSum(D)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSumOfSquares(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->setSumOfSquares(D)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 5753
    new-instance v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;-><init>()V

    .line 5756
    sput-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    .line 5757
    const-class v1, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-static {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 4561
    invoke-direct {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 4562
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->buckets_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addBuckets(Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;)V
    .registers 2

    .line 5011
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5012
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->ensureBucketsIsMutable()V

    .line 5013
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->buckets_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ensureBucketsIsMutable()V
    .registers 3

    .line 4981
    iget-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->buckets_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    .line 4982
    invoke-interface {v0}, Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 4984
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;)Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->buckets_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;
    .registers 1

    .line 5762
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;
    .registers 1

    .line 5141
    sget-object v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;

    return-object v0
.end method

.method private setCount(J)V
    .registers 4

    .line 4600
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    .line 4601
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->count_:J

    return-void
.end method

.method private setHistoricalMean(D)V
    .registers 4

    .line 4856
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    .line 4857
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->historicalMean_:D

    return-void
.end method

.method private setHistoricalVariance(D)V
    .registers 4

    .line 4908
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    or-int/lit8 v0, v0, 0x40

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    .line 4909
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->historicalVariance_:D

    return-void
.end method

.method private setMaxValue(D)V
    .registers 4

    .line 4800
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    .line 4801
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->maxValue_:D

    return-void
.end method

.method private setMinValue(D)V
    .registers 4

    .line 4750
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    .line 4751
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->minValue_:D

    return-void
.end method

.method private setSum(D)V
    .registers 4

    .line 4650
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    .line 4651
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->sum_:D

    return-void
.end method

.method private setSumOfSquares(D)V
    .registers 4

    .line 4700
    iget v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    .line 4701
    iput-wide p1, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->sumOfSquares_:D

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    .line 5694
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_60

    .line 5746
    throw p1

    :pswitch_d
    const/4 p0, 0x1

    .line 5739
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 5724
    :pswitch_13
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2f

    .line 5726
    const-class p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    monitor-enter p1

    .line 5727
    :try_start_1a
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    if-nez p0, :cond_2b

    .line 5729
    new-instance p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-direct {p0, p2}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    .line 5732
    sput-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->PARSER:Lcom/android/wifi/x/com/google/protobuf/Parser;

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_2d

    .line 5734
    :cond_2b
    :goto_2b
    monitor-exit p1

    return-object p0

    :goto_2d
    monitor-exit p1
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_28

    throw p0

    :cond_2f
    return-object p0

    .line 5721
    :pswitch_30
    sget-object p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    return-object p0

    .line 5702
    :pswitch_33
    const-string v0, "bitField0_"

    const-string v1, "count_"

    const-string v2, "sum_"

    const-string v3, "sumOfSquares_"

    const-string v4, "minValue_"

    const-string v5, "maxValue_"

    const-string v6, "historicalMean_"

    const-string v7, "historicalVariance_"

    const-string v8, "buckets_"

    const-class v9, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    filled-new-array/range {v0 .. v9}, [Ljava/lang/Object;

    move-result-object p0

    .line 5714
    const-string p1, "\u0001\u0008\u0000\u0001\u0001\u0008\u0008\u0000\u0001\u0000\u0001\u1002\u0000\u0002\u1000\u0001\u0003\u1000\u0002\u0004\u1000\u0003\u0005\u1000\u0004\u0006\u1000\u0005\u0007\u1000\u0006\u0008\u001b"

    .line 5718
    sget-object p2, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->DEFAULT_INSTANCE:Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-static {p2, p1, p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/wifi/x/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 5699
    :pswitch_54
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;-><init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V

    return-object p0

    .line 5696
    :pswitch_5a
    new-instance p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;-><init>()V

    return-object p0

    :pswitch_data_60
    .packed-switch 0x1
        :pswitch_5a
        :pswitch_54
        :pswitch_33
        :pswitch_30
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public getBucketsList()Ljava/util/List;
    .registers 1

    .line 4934
    iget-object p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->buckets_:Lcom/android/wifi/x/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getCount()J
    .registers 3

    .line 4589
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->count_:J

    return-wide v0
.end method

.method public getHistoricalMean()D
    .registers 3

    .line 4843
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->historicalMean_:D

    return-wide v0
.end method

.method public getHistoricalVariance()D
    .registers 3

    .line 4897
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->historicalVariance_:D

    return-wide v0
.end method

.method public getMaxValue()D
    .registers 3

    .line 4789
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->maxValue_:D

    return-wide v0
.end method

.method public getMinValue()D
    .registers 3

    .line 4739
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->minValue_:D

    return-wide v0
.end method

.method public getSum()D
    .registers 3

    .line 4639
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->sum_:D

    return-wide v0
.end method

.method public getSumOfSquares()D
    .registers 3

    .line 4689
    iget-wide v0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->sumOfSquares_:D

    return-wide v0
.end method

.method public hasCount()Z
    .registers 2

    .line 4577
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public hasHistoricalVariance()Z
    .registers 1

    .line 4885
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasMaxValue()Z
    .registers 1

    .line 4777
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasMinValue()Z
    .registers 1

    .line 4727
    iget p0, p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->bitField0_:I

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
