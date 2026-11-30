.class public abstract Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
.super Landroid/health/connect/internal/datatypes/RecordInternal;
.source "IntervalRecordInternal.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Landroid/health/connect/datatypes/IntervalRecord;",
        ">",
        "Landroid/health/connect/internal/datatypes/RecordInternal<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private blacklist mEndTime:J

.field private blacklist mEndZoneOffset:I

.field private blacklist mStartTime:J

.field private blacklist mStartZoneOffset:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 37
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;-><init>()V

    return-void
.end method

.method constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 40
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    invoke-direct {p0, p1}, Landroid/health/connect/internal/datatypes/RecordInternal;-><init>(Landroid/os/Parcel;)V

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mStartTime:J

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mStartZoneOffset:I

    .line 43
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mEndTime:J

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mEndZoneOffset:I

    .line 45
    return-void
.end method


# virtual methods
.method blacklist getEndTime()Ljava/time/Instant;
    .registers 3

    .line 94
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mEndTime:J

    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getEndTimeInMillis()J
    .registers 3

    .line 56
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mEndTime:J

    return-wide v0
.end method

.method blacklist getEndZoneOffset()Ljava/time/ZoneOffset;
    .registers 2

    .line 113
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iget v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mEndZoneOffset:I

    invoke-static {v0}, Ljava/time/ZoneOffset;->ofTotalSeconds(I)Ljava/time/ZoneOffset;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getEndZoneOffsetInSeconds()I
    .registers 2

    .line 60
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iget v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mEndZoneOffset:I

    return v0
.end method

.method public blacklist getLocalDate()Ljava/time/LocalDate;
    .registers 3

    .line 128
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getStartTime()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/time/LocalDate;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDate;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getRecordTime()J
    .registers 3

    .line 133
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getEndTimeInMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method blacklist getStartTime()Ljava/time/Instant;
    .registers 3

    .line 74
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mStartTime:J

    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getStartTimeInMillis()J
    .registers 3

    .line 48
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mStartTime:J

    return-wide v0
.end method

.method blacklist getStartZoneOffset()Ljava/time/ZoneOffset;
    .registers 2

    .line 84
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iget v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mStartZoneOffset:I

    invoke-static {v0}, Ljava/time/ZoneOffset;->ofTotalSeconds(I)Ljava/time/ZoneOffset;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getStartZoneOffsetInSeconds()I
    .registers 2

    .line 52
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iget v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mStartZoneOffset:I

    return v0
.end method

.method abstract blacklist populateIntervalRecordTo(Landroid/os/Parcel;)V
.end method

.method blacklist populateRecordTo(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 65
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mStartTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 66
    iget v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mStartZoneOffset:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 67
    iget-wide v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mEndTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 68
    iget v0, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mEndZoneOffset:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->populateIntervalRecordTo(Landroid/os/Parcel;)V

    .line 71
    return-void
.end method

.method public blacklist setEndTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 3
    .param p1, "endTime"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 99
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mEndTime:J

    .line 100
    return-object p0
.end method

.method public blacklist setEndZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 2
    .param p1, "endZoneOffset"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 118
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iput p1, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mEndZoneOffset:I

    .line 119
    return-object p0
.end method

.method public blacklist setStartTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 3
    .param p1, "startTime"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 79
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iput-wide p1, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mStartTime:J

    .line 80
    return-object p0
.end method

.method public blacklist setStartZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 2
    .param p1, "startZoneOffset"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 89
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    iput p1, p0, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->mStartZoneOffset:I

    .line 90
    return-object p0
.end method

.method public blacklist setTimeInterval(Landroid/health/connect/datatypes/IntervalRecord;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 5
    .param p1, "record"    # Landroid/health/connect/datatypes/IntervalRecord;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/datatypes/IntervalRecord;",
            ")",
            "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<",
            "TT;>;"
        }
    .end annotation

    .line 106
    .local p0, "this":Landroid/health/connect/internal/datatypes/IntervalRecordInternal;, "Landroid/health/connect/internal/datatypes/IntervalRecordInternal<TT;>;"
    invoke-virtual {p1}, Landroid/health/connect/datatypes/IntervalRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    move-result-object v0

    .line 107
    invoke-virtual {p1}, Landroid/health/connect/datatypes/IntervalRecord;->getEndTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    move-result-object v0

    .line 108
    invoke-virtual {p1}, Landroid/health/connect/datatypes/IntervalRecord;->getStartZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setStartZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    move-result-object v0

    .line 109
    invoke-virtual {p1}, Landroid/health/connect/datatypes/IntervalRecord;->getEndZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setEndZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    move-result-object v0

    .line 106
    return-object v0
.end method
