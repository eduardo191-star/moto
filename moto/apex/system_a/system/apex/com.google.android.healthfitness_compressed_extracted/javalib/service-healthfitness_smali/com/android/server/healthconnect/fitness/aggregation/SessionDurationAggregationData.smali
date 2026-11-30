.class public Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;
.super Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mExcludeEnds:Ljava/util/List;

.field public mExcludeStarts:Ljava/util/List;


# direct methods
.method public constructor <init>(JJIJLjava/util/List;Ljava/util/List;)V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJIJ",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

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
    move-object/from16 p1, p8

    .line 11
    .line 12
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeStarts:Ljava/util/List;

    .line 13
    .line 14
    move-object/from16 p1, p9

    .line 15
    .line 16
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeEnds:Ljava/util/List;

    .line 17
    .line 18
    return-void
.end method

.method public static calculateLocalTime(Landroid/database/Cursor;Ljava/lang/String;Ljava/time/ZoneOffset;)Ljava/lang/Long;
    .registers 7

    .line 1
    if-nez p2, :cond_c

    .line 2
    .line 3
    const-string p2, "HealthSessionPriorityAggregation"

    .line 4
    .line 5
    const-string v0, "Asked to calculate a local time without a zone offset"

    .line 6
    .line 7
    invoke-static {p2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    .line 9
    .line 10
    const-wide/16 v0, 0x0

    .line 11
    .line 12
    goto :goto_14

    .line 13
    :cond_c
    invoke-virtual {p2}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    .line 14
    .line 15
    .line 16
    move-result p2

    .line 17
    int-to-long v0, p2

    .line 18
    const-wide/16 v2, 0x3e8

    .line 19
    .line 20
    mul-long/2addr v0, v2

    .line 21
    :goto_14
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getLong(I)J

    .line 26
    .line 27
    .line 28
    move-result-wide p0

    .line 29
    add-long/2addr p0, v0

    .line 30
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0
.end method


# virtual methods
.method public final getResultOnInterval(Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;)D
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    iget-wide v3, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 8
    .line 9
    iget-wide v5, v1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 10
    .line 11
    iget-wide v7, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 12
    .line 13
    iget-wide v9, v2, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 14
    .line 15
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    .line 20
    .line 21
    .line 22
    move-result-wide v3

    .line 23
    sub-long/2addr v7, v3

    .line 24
    const-wide/16 v3, 0x0

    .line 25
    .line 26
    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 27
    .line 28
    .line 29
    move-result-wide v5

    .line 30
    iget-wide v7, v1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 31
    .line 32
    iget-wide v1, v2, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 33
    .line 34
    iget-object v9, v0, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeStarts:Ljava/util/List;

    .line 35
    .line 36
    if-eqz v9, :cond_29

    .line 37
    .line 38
    iget-object v10, v0, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeEnds:Ljava/util/List;

    .line 39
    .line 40
    if-nez v10, :cond_2b

    .line 41
    .line 42
    :cond_29
    move-wide v13, v3

    .line 43
    goto :goto_87

    .line 44
    :cond_2b
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 45
    .line 46
    .line 47
    move-result-object v10

    .line 48
    invoke-static {v9, v10}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;)I

    .line 49
    .line 50
    .line 51
    move-result v9

    .line 52
    if-gez v9, :cond_3d

    .line 53
    .line 54
    neg-int v9, v9

    .line 55
    add-int/lit8 v9, v9, -0x2

    .line 56
    .line 57
    const/4 v10, 0x0

    .line 58
    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    .line 59
    .line 60
    .line 61
    move-result v9

    .line 62
    :cond_3d
    iget-object v10, v0, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeEnds:Ljava/util/List;

    .line 63
    .line 64
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 65
    .line 66
    .line 67
    move-result-object v11

    .line 68
    invoke-static {v10, v11}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;)I

    .line 69
    .line 70
    .line 71
    move-result v10

    .line 72
    if-gez v10, :cond_4a

    .line 73
    .line 74
    neg-int v10, v10

    .line 75
    :cond_4a
    move-wide v11, v3

    .line 76
    :goto_4b
    add-int/lit8 v13, v10, 0x1

    .line 77
    .line 78
    iget-object v14, v0, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeStarts:Ljava/util/List;

    .line 79
    .line 80
    invoke-interface {v14}, Ljava/util/List;->size()I

    .line 81
    .line 82
    .line 83
    move-result v14

    .line 84
    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    .line 85
    .line 86
    .line 87
    move-result v13

    .line 88
    if-ge v9, v13, :cond_85

    .line 89
    .line 90
    iget-object v13, v0, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeStarts:Ljava/util/List;

    .line 91
    .line 92
    invoke-interface {v13, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v13

    .line 96
    check-cast v13, Ljava/lang/Long;

    .line 97
    .line 98
    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    .line 99
    .line 100
    .line 101
    move-result-wide v13

    .line 102
    iget-object v15, v0, Lcom/android/server/healthconnect/fitness/aggregation/SessionDurationAggregationData;->mExcludeEnds:Ljava/util/List;

    .line 103
    .line 104
    invoke-interface {v15, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v15

    .line 108
    check-cast v15, Ljava/lang/Long;

    .line 109
    .line 110
    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    .line 111
    .line 112
    .line 113
    move-result-wide v3

    .line 114
    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    .line 115
    .line 116
    .line 117
    move-result-wide v3

    .line 118
    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->max(JJ)J

    .line 119
    .line 120
    .line 121
    move-result-wide v13

    .line 122
    sub-long/2addr v3, v13

    .line 123
    const-wide/16 v13, 0x0

    .line 124
    .line 125
    invoke-static {v3, v4, v13, v14}, Ljava/lang/Math;->max(JJ)J

    .line 126
    .line 127
    .line 128
    move-result-wide v3

    .line 129
    add-long/2addr v11, v3

    .line 130
    add-int/lit8 v9, v9, 0x1

    .line 131
    .line 132
    move-wide v3, v13

    .line 133
    goto :goto_4b

    .line 134
    :cond_85
    move-wide v3, v11

    .line 135
    goto :goto_88

    .line 136
    :goto_87
    move-wide v3, v13

    .line 137
    :goto_88
    sub-long/2addr v5, v3

    .line 138
    long-to-double v0, v5

    .line 139
    return-wide v0
.end method
