.class public final Lcom/android/server/healthconnect/fitness/aggregation/ActivityIntensityAggregationData;
.super Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mActivityIntensityType:I

.field public mAggregationType:I


# virtual methods
.method public final getResultOnInterval(Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;)D
    .registers 9

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 2
    .line 3
    iget-wide v2, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 4
    .line 5
    iget-wide v4, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 6
    .line 7
    iget-wide p1, p2, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 8
    .line 9
    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->min(JJ)J

    .line 10
    .line 11
    .line 12
    move-result-wide p1

    .line 13
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    .line 14
    .line 15
    .line 16
    move-result-wide v0

    .line 17
    sub-long/2addr p1, v0

    .line 18
    const-wide/16 v0, 0x0

    .line 19
    .line 20
    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(JJ)J

    .line 21
    .line 22
    .line 23
    move-result-wide p1

    .line 24
    long-to-double p1, p1

    .line 25
    iget v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/ActivityIntensityAggregationData;->mAggregationType:I

    .line 26
    .line 27
    const/4 v1, 0x0

    .line 28
    const/4 v2, 0x1

    .line 29
    packed-switch v0, :pswitch_data_56

    .line 30
    .line 31
    .line 32
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 33
    .line 34
    iget p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/ActivityIntensityAggregationData;->mAggregationType:I

    .line 35
    .line 36
    new-instance p2, Ljava/lang/StringBuilder;

    .line 37
    .line 38
    const-string v0, "Unsupported aggregation type: "

    .line 39
    .line 40
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw p1

    .line 54
    :pswitch_35
    iget p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/ActivityIntensityAggregationData;->mActivityIntensityType:I

    .line 55
    .line 56
    if-nez p0, :cond_3b

    .line 57
    .line 58
    :goto_39
    :pswitch_39
    move v1, v2

    .line 59
    goto :goto_47

    .line 60
    :cond_3b
    const/4 v1, 0x2

    .line 61
    goto :goto_47

    .line 62
    :pswitch_3d
    iget p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/ActivityIntensityAggregationData;->mActivityIntensityType:I

    .line 63
    .line 64
    if-ne p0, v2, :cond_47

    .line 65
    .line 66
    goto :goto_39

    .line 67
    :pswitch_42
    iget p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/ActivityIntensityAggregationData;->mActivityIntensityType:I

    .line 68
    .line 69
    if-nez p0, :cond_47

    .line 70
    .line 71
    goto :goto_39

    .line 72
    :cond_47
    :goto_47
    int-to-double v1, v1

    .line 73
    mul-double/2addr p1, v1

    .line 74
    const/16 p0, 0x5b

    .line 75
    .line 76
    if-ne v0, p0, :cond_51

    .line 77
    .line 78
    const-wide/32 v0, 0xea60

    .line 79
    .line 80
    .line 81
    goto :goto_53

    .line 82
    :cond_51
    const-wide/16 v0, 0x1

    .line 83
    .line 84
    :goto_53
    long-to-double v0, v0

    .line 85
    div-double/2addr p1, v0

    .line 86
    return-wide p1

    .line 87
    :pswitch_data_56
    .packed-switch 0x58
        :pswitch_42
        :pswitch_3d
        :pswitch_39
        :pswitch_35
    .end packed-switch
.end method
