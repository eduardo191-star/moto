.class public final Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mActiveStats:Ljava/util/List;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mAppToSessionTimeMap:Ljava/util/Map;

.field public mClock:Ljava/time/Clock;

.field public mPassiveStats:Ljava/util/List;

.field public mSevenDaysAgoMillis:J

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# virtual methods
.method public final getActiveSessionTimeRanges(JJ)Ljava/util/List;
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mAppToSessionTimeMap:Ljava/util/Map;

    .line 2
    .line 3
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_f

    .line 12
    .line 13
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 14
    .line 15
    return-object p0

    .line 16
    :cond_f
    new-instance v0, Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 19
    .line 20
    .line 21
    iget-object p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mAppToSessionTimeMap:Ljava/util/Map;

    .line 22
    .line 23
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 24
    .line 25
    .line 26
    move-result-object p3

    .line 27
    invoke-interface {p0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Ljava/util/List;

    .line 32
    .line 33
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    :cond_24
    :goto_24
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 38
    .line 39
    .line 40
    move-result p3

    .line 41
    if-eqz p3, :cond_40

    .line 42
    .line 43
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p3

    .line 47
    check-cast p3, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;

    .line 48
    .line 49
    iget-wide v1, p3, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->startTime:J

    .line 50
    .line 51
    cmp-long p4, p1, v1

    .line 52
    .line 53
    if-ltz p4, :cond_24

    .line 54
    .line 55
    iget-wide v1, p3, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->endTime:J

    .line 56
    .line 57
    cmp-long p4, p1, v1

    .line 58
    .line 59
    if-gtz p4, :cond_24

    .line 60
    .line 61
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    goto :goto_24

    .line 65
    :cond_40
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    return-object p0
.end method
