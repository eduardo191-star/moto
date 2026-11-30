.class public final synthetic Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_34

    .line 4
    .line 5
    .line 6
    check-cast p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 7
    .line 8
    iget p0, p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 9
    .line 10
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0

    .line 15
    :pswitch_e
    check-cast p1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;

    .line 16
    .line 17
    new-instance p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;

    .line 18
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    const-wide/16 v0, 0x0

    .line 23
    .line 24
    iput-wide v0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;->mTotalDuration:J

    .line 25
    .line 26
    iput-wide v0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;->mRecordCount:J

    .line 27
    .line 28
    return-object p0

    .line 29
    :pswitch_1c
    check-cast p1, Ljava/lang/Long;

    .line 30
    .line 31
    new-instance p0, Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 34
    .line 35
    .line 36
    return-object p0

    .line 37
    :pswitch_24
    check-cast p1, Ljava/lang/Integer;

    .line 38
    .line 39
    new-instance p0, Ljava/util/ArrayList;

    .line 40
    .line 41
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 42
    .line 43
    .line 44
    return-object p0

    .line 45
    :pswitch_2c
    check-cast p1, Ljava/lang/Long;

    .line 46
    .line 47
    new-instance p0, Ljava/util/HashMap;

    .line 48
    .line 49
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 50
    .line 51
    .line 52
    return-object p0

    .line 53
    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_24
        :pswitch_1c
        :pswitch_e
    .end packed-switch
.end method
