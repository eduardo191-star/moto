.class public Lcom/android/server/healthconnect/fitness/aggregation/ValueColumnAggregationData;
.super Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mValue:D


# direct methods
.method public constructor <init>(JJIJD)V
    .registers 19

    .line 1
    const/4 v8, 0x0

    .line 2
    move-object v0, p0

    .line 3
    move-wide v1, p1

    .line 4
    move-wide v3, p3

    .line 5
    move v5, p5

    .line 6
    move-wide v6, p6

    .line 7
    invoke-direct/range {v0 .. v8}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;-><init>(JJIJLjava/time/ZoneOffset;)V

    .line 8
    .line 9
    .line 10
    move-wide/from16 p1, p8

    .line 11
    .line 12
    iput-wide p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/ValueColumnAggregationData;->mValue:D

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final getResultOnInterval(Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;)D
    .registers 11

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 2
    .line 3
    iget-wide v2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 4
    .line 5
    sub-long v2, v0, v2

    .line 6
    .line 7
    long-to-double v2, v2

    .line 8
    iget-wide v4, p2, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 9
    .line 10
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    .line 11
    .line 12
    .line 13
    move-result-wide v0

    .line 14
    iget-wide v4, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 15
    .line 16
    iget-wide v6, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 17
    .line 18
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    .line 19
    .line 20
    .line 21
    move-result-wide v4

    .line 22
    sub-long/2addr v0, v4

    .line 23
    long-to-double v0, v0

    .line 24
    const-wide/16 v4, 0x0

    .line 25
    .line 26
    cmpl-double v6, v2, v4

    .line 27
    .line 28
    if-nez v6, :cond_2a

    .line 29
    .line 30
    iget p1, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mType:I

    .line 31
    .line 32
    const/4 v6, 0x1

    .line 33
    if-ne p1, v6, :cond_2a

    .line 34
    .line 35
    iget p1, p2, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mType:I

    .line 36
    .line 37
    const/4 p2, 0x2

    .line 38
    if-ne p1, p2, :cond_2a

    .line 39
    .line 40
    iget-wide p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/ValueColumnAggregationData;->mValue:D

    .line 41
    .line 42
    return-wide p0

    .line 43
    :cond_2a
    cmpg-double p1, v2, v4

    .line 44
    .line 45
    if-ltz p1, :cond_38

    .line 46
    .line 47
    cmpg-double p1, v0, v4

    .line 48
    .line 49
    if-gtz p1, :cond_33

    .line 50
    .line 51
    goto :goto_38

    .line 52
    :cond_33
    iget-wide p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/ValueColumnAggregationData;->mValue:D

    .line 53
    .line 54
    mul-double/2addr p0, v0

    .line 55
    div-double/2addr p0, v2

    .line 56
    return-wide p0

    .line 57
    :cond_38
    :goto_38
    return-wide v4
.end method
