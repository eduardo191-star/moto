.class final Lcom/android/server/wifi/WifiScoreCard$PerSignal;
.super Ljava/lang/Object;
.source "WifiScoreCard.java"


# instance fields
.field public final elapsedMs:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

.field public final event:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

.field public final frequency:I

.field public final linkspeed:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

.field public final rssi:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

.field final synthetic this$0:Lcom/android/server/wifi/WifiScoreCard;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;I)V
    .registers 7

    .line 2369
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2370
    iput-object p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->event:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    .line 2371
    iput p3, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->frequency:I

    .line 2372
    sget-object p3, Lcom/android/server/wifi/WifiScoreCard$1;->$SwitchMap$com$android$server$wifi$proto$WifiScoreCardProto$Event:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, p3, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_23

    const/4 v2, 0x3

    if-eq v0, v2, :cond_23

    const/16 v2, 0x8

    if-eq v0, v2, :cond_23

    .line 2379
    new-instance v0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;-><init>(Lcom/android/server/wifi/WifiScoreCard;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->rssi:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    goto :goto_2c

    .line 2376
    :cond_23
    new-instance v0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    sget-object v2, Lcom/android/server/wifi/WifiScoreCard;->RSSI_BUCKETS:[I

    invoke-direct {v0, p1, v2}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;-><init>(Lcom/android/server/wifi/WifiScoreCard;[I)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->rssi:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    .line 2382
    :goto_2c
    new-instance v0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;-><init>(Lcom/android/server/wifi/WifiScoreCard;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->linkspeed:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    .line 2383
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p2, p3, p2

    if-eq p2, v1, :cond_53

    const/4 p3, 0x2

    if-eq p2, p3, :cond_53

    const/4 p3, 0x5

    if-eq p2, p3, :cond_53

    const/4 p3, 0x6

    if-eq p2, p3, :cond_53

    const/4 p3, 0x7

    if-eq p2, p3, :cond_53

    const/16 p3, 0x9

    if-eq p2, p3, :cond_53

    const/16 p3, 0xa

    if-eq p2, p3, :cond_53

    const/4 p1, 0x0

    .line 2394
    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->elapsedMs:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    return-void

    .line 2391
    :cond_53
    new-instance p2, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    invoke-direct {p2, p1}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;-><init>(Lcom/android/server/wifi/WifiScoreCard;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->elapsedMs:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    return-void
.end method


# virtual methods
.method merge(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;)Lcom/android/server/wifi/WifiScoreCard$PerSignal;
    .registers 6

    .line 2399
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->event:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getEvent()Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_c

    move v0, v3

    goto :goto_d

    :cond_c
    move v0, v2

    :goto_d
    invoke-static {v0}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 2400
    iget v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->frequency:I

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getFrequency()I

    move-result v1

    if-ne v0, v1, :cond_19

    move v2, v3

    :cond_19
    invoke-static {v2}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 2401
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->rssi:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getRssi()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->merge(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V

    .line 2402
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->linkspeed:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getLinkspeed()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->merge(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V

    .line 2403
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->elapsedMs:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    if-eqz v0, :cond_41

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->hasElapsedMs()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 2404
    iget-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->elapsedMs:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    invoke-virtual {p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->getElapsedMs()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->merge(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V

    :cond_41
    return-object p0
.end method

.method toSignal()Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;
    .registers 5

    .line 2409
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->newBuilder()Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;

    move-result-object v0

    .line 2410
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->event:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;->setEvent(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;

    move-result-object v1

    iget v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->frequency:I

    .line 2411
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;->setFrequency(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->rssi:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    .line 2412
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->toUnivariateStatistic()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;->setRssi(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->linkspeed:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    .line 2413
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->toUnivariateStatistic()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;->setLinkspeed(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;

    .line 2414
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->elapsedMs:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    if-eqz v1, :cond_2e

    .line 2415
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->toUnivariateStatistic()Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;->setElapsedMs(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;

    .line 2417
    :cond_2e
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->rssi:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    iget-object v1, v1, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->intHistogram:Lcom/android/server/wifi/util/IntHistogram;

    if-eqz v1, :cond_5b

    .line 2418
    invoke-virtual {v1}, Lcom/android/server/wifi/util/IntHistogram;->numNonEmptyBuckets()I

    move-result v1

    if-lez v1, :cond_5b

    .line 2419
    iget-object v1, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->this$0:Lcom/android/server/wifi/WifiScoreCard;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Histogram "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->event:Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " RSSI"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerSignal;->rssi:Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;

    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$PerUnivariateStatistic;->intHistogram:Lcom/android/server/wifi/util/IntHistogram;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/android/server/wifi/WifiScoreCard;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiScoreCard;Ljava/lang/String;)V

    .line 2421
    :cond_5b
    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    return-object p0
.end method
