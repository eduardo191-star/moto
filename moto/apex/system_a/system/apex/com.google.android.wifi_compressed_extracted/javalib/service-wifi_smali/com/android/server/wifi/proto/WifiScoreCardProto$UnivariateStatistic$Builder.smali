.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 5161
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addBuckets(Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;
    .registers 3

    .line 5631
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5632
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->-$$Nest$maddBuckets(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;)V

    return-object p0
.end method

.method public setCount(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;
    .registers 4

    .line 5199
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5200
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->-$$Nest$msetCount(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;J)V

    return-object p0
.end method

.method public setHistoricalMean(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;
    .registers 4

    .line 5465
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5466
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->-$$Nest$msetHistoricalMean(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V

    return-object p0
.end method

.method public setHistoricalVariance(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;
    .registers 4

    .line 5519
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5520
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->-$$Nest$msetHistoricalVariance(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V

    return-object p0
.end method

.method public setMaxValue(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;
    .registers 4

    .line 5407
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5408
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->-$$Nest$msetMaxValue(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V

    return-object p0
.end method

.method public setMinValue(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;
    .registers 4

    .line 5355
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5356
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->-$$Nest$msetMinValue(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V

    return-object p0
.end method

.method public setSum(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;
    .registers 4

    .line 5251
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5252
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->-$$Nest$msetSum(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V

    return-object p0
.end method

.method public setSumOfSquares(D)Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic$Builder;
    .registers 4

    .line 5303
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5304
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;->-$$Nest$msetSumOfSquares(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;D)V

    return-object p0
.end method
