.class public abstract Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public final mLastModifiedTime:J

.field public final mPriority:I

.field public final mRecordEndTime:J

.field public final mRecordStartTime:J

.field public final mStartTimeZoneOffset:Ljava/time/ZoneOffset;


# direct methods
.method public constructor <init>(JJIJLjava/time/ZoneOffset;)V
    .registers 9

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    iput-wide p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 106
    iput-wide p3, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 107
    iput p5, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mPriority:I

    .line 108
    iput-wide p6, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mLastModifiedTime:J

    .line 109
    iput-object p8, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mStartTimeZoneOffset:Ljava/time/ZoneOffset;

    return-void
.end method

.method public constructor <init>(Landroid/database/Cursor;ZLjava/util/Map;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    if-eqz p2, :cond_8

    .line 5
    .line 6
    const-string v0, "local_date_time_start_time"

    .line 7
    .line 8
    goto :goto_a

    .line 9
    :cond_8
    const-string v0, "start_time"

    .line 10
    .line 11
    :goto_a
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorLong(Landroid/database/Cursor;Ljava/lang/String;)J

    .line 12
    .line 13
    .line 14
    move-result-wide v0

    .line 15
    iput-wide v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 16
    .line 17
    if-eqz p2, :cond_15

    .line 18
    .line 19
    const-string p2, "local_date_time_end_time"

    .line 20
    .line 21
    goto :goto_17

    .line 22
    :cond_15
    const-string p2, "end_time"

    .line 23
    .line 24
    :goto_17
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    move-result p2

    .line 28
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    .line 29
    .line 30
    .line 31
    move-result-wide v0

    .line 32
    iput-wide v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 33
    .line 34
    const-string p2, "last_modified_time"

    .line 35
    .line 36
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 37
    .line 38
    .line 39
    move-result p2

    .line 40
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    .line 41
    .line 42
    .line 43
    move-result-wide v0

    .line 44
    iput-wide v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mLastModifiedTime:J

    .line 45
    .line 46
    const-string p2, "start_zone_offset"

    .line 47
    .line 48
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    const/4 v1, -0x1

    .line 53
    if-eq v0, v1, :cond_43

    .line 54
    .line 55
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    move-result p2

    .line 59
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    .line 60
    .line 61
    .line 62
    move-result p2

    .line 63
    invoke-static {p2}, Ljava/time/ZoneOffset;->ofTotalSeconds(I)Ljava/time/ZoneOffset;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    goto :goto_44

    .line 68
    :cond_43
    const/4 p2, 0x0

    .line 69
    :goto_44
    iput-object p2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mStartTimeZoneOffset:Ljava/time/ZoneOffset;

    .line 70
    .line 71
    const-string p2, "app_info_id"

    .line 72
    .line 73
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 74
    .line 75
    .line 76
    move-result p2

    .line 77
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    .line 78
    .line 79
    .line 80
    move-result-wide p1

    .line 81
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    const/high16 p2, -0x80000000

    .line 86
    .line 87
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 88
    .line 89
    .line 90
    move-result-object p2

    .line 91
    invoke-interface {p3, p1, p2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    check-cast p1, Ljava/lang/Integer;

    .line 96
    .line 97
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 98
    .line 99
    .line 100
    move-result p1

    .line 101
    iput p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mPriority:I

    .line 102
    .line 103
    return-void
.end method


# virtual methods
.method public final compareTo(Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;)I
    .registers 8

    .line 1
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return p0

    .line 9
    :cond_8
    iget v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mPriority:I

    .line 10
    .line 11
    iget v1, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mPriority:I

    .line 12
    .line 13
    if-eq v0, v1, :cond_13

    .line 14
    .line 15
    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0

    .line 20
    :cond_13
    iget-wide v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mLastModifiedTime:J

    .line 21
    .line 22
    iget-wide v2, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mLastModifiedTime:J

    .line 23
    .line 24
    cmp-long v4, v0, v2

    .line 25
    .line 26
    if-eqz v4, :cond_20

    .line 27
    .line 28
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    return p0

    .line 33
    :cond_20
    iget-wide v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 34
    .line 35
    iget-wide v2, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 36
    .line 37
    cmp-long v4, v0, v2

    .line 38
    .line 39
    if-eqz v4, :cond_2d

    .line 40
    .line 41
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    .line 42
    .line 43
    .line 44
    move-result p0

    .line 45
    return p0

    .line 46
    :cond_2d
    iget-wide v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 47
    .line 48
    iget-wide v2, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 49
    .line 50
    cmp-long v4, v0, v2

    .line 51
    .line 52
    if-eqz v4, :cond_3a

    .line 53
    .line 54
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    .line 55
    .line 56
    .line 57
    move-result p0

    .line 58
    return p0

    .line 59
    :cond_3a
    new-instance v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;

    .line 60
    .line 61
    iget-wide v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 62
    .line 63
    const/4 v3, 0x1

    .line 64
    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;-><init>(IJ)V

    .line 65
    .line 66
    .line 67
    iput-object p0, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 68
    .line 69
    new-instance v1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;

    .line 70
    .line 71
    iget-wide v4, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 72
    .line 73
    const/4 v2, 0x2

    .line 74
    invoke-direct {v1, v2, v4, v5}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;-><init>(IJ)V

    .line 75
    .line 76
    .line 77
    iput-object p0, v1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 78
    .line 79
    invoke-virtual {p0, v0, v1}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->getResultOnInterval(Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;)D

    .line 80
    .line 81
    .line 82
    move-result-wide v0

    .line 83
    new-instance p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;

    .line 84
    .line 85
    iget-wide v4, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 86
    .line 87
    invoke-direct {p0, v3, v4, v5}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;-><init>(IJ)V

    .line 88
    .line 89
    .line 90
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 91
    .line 92
    new-instance v3, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;

    .line 93
    .line 94
    iget-wide v4, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 95
    .line 96
    invoke-direct {v3, v2, v4, v5}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;-><init>(IJ)V

    .line 97
    .line 98
    .line 99
    iput-object p1, v3, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 100
    .line 101
    invoke-virtual {p1, p0, v3}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->getResultOnInterval(Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;)D

    .line 102
    .line 103
    .line 104
    move-result-wide p0

    .line 105
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    .line 106
    .line 107
    .line 108
    move-result p0

    .line 109
    return p0
.end method

.method public final bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 110
    check-cast p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->compareTo(Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;)I

    move-result p0

    return p0
.end method

.method public abstract getResultOnInterval(Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;)D
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "AggregData{startTime="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-wide v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 9
    .line 10
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", endTime="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-wide v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordEndTime:J

    .line 19
    .line 20
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string p0, "}"

    .line 24
    .line 25
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0
.end method
