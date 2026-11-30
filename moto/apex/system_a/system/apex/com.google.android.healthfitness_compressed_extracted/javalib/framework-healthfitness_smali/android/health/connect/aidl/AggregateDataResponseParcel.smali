.class public Landroid/health/connect/aidl/AggregateDataResponseParcel;
.super Ljava/lang/Object;
.source "AggregateDataResponseParcel.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/health/connect/internal/PackageNameMasker;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable;",
        "Landroid/health/connect/internal/PackageNameMasker<",
        "Landroid/health/connect/aidl/AggregateDataResponseParcel;",
        ">;"
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/aidl/AggregateDataResponseParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mAggregateRecordsResponses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/AggregateRecordsResponse<",
            "*>;>;"
        }
    .end annotation
.end field

.field private blacklist mDuration:Ljava/time/Duration;

.field private blacklist mPeriod:Ljava/time/Period;

.field private blacklist mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 56
    new-instance v0, Landroid/health/connect/aidl/AggregateDataResponseParcel$1;

    invoke-direct {v0}, Landroid/health/connect/aidl/AggregateDataResponseParcel$1;-><init>()V

    sput-object v0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 15
    .param p1, "in"    # Landroid/os/Parcel;

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 90
    .local v0, "size":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    .line 92
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->getInstance()Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    move-result-object v1

    .line 93
    .local v1, "aggregationTypeIdMapper":Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_13
    if-ge v2, v0, :cond_54

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 95
    .local v3, "mapSize":I
    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4, v3}, Landroid/util/ArrayMap;-><init>(I)V

    .line 97
    .local v4, "result":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/health/connect/AggregateResult<*>;>;"
    const/4 v5, 0x0

    .local v5, "mapI":I
    :goto_1f
    if-ge v5, v3, :cond_47

    .line 98
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 99
    .local v6, "id":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v7

    .line 100
    .local v7, "hasValue":Z
    if-eqz v7, :cond_3c

    .line 101
    nop

    .line 102
    invoke-virtual {v1, v6}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->getParcelDataReaderFor(I)Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;

    move-result-object v8

    .line 103
    .local v8, "parcelDataReader":Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;, "Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader<*>;"
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {p1, v8}, Landroid/health/connect/aidl/AggregateDataResponseParcel;->getAggregateResult(Landroid/os/Parcel;Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;)Landroid/health/connect/AggregateResult;

    move-result-object v10

    invoke-interface {v4, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    .end local v8    # "parcelDataReader":Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;, "Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader<*>;"
    goto :goto_44

    .line 105
    :cond_3c
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x0

    invoke-interface {v4, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    .end local v6    # "id":I
    .end local v7    # "hasValue":Z
    :goto_44
    add-int/lit8 v5, v5, 0x1

    goto :goto_1f

    .line 109
    .end local v5    # "mapI":I
    :cond_47
    iget-object v5, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    new-instance v6, Landroid/health/connect/AggregateRecordsResponse;

    invoke-direct {v6, v4}, Landroid/health/connect/AggregateRecordsResponse;-><init>(Ljava/util/Map;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    .end local v3    # "mapSize":I
    .end local v4    # "result":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Landroid/health/connect/AggregateResult<*>;>;"
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 112
    .end local v2    # "i":I
    :cond_54
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 113
    .local v2, "periodDays":I
    const/4 v3, -0x1

    if-eq v2, v3, :cond_69

    .line 114
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 115
    .local v3, "periodMonths":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 116
    .local v4, "periodYears":I
    invoke-static {v4, v3, v2}, Ljava/time/Period;->of(III)Ljava/time/Period;

    move-result-object v5

    iput-object v5, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mPeriod:Ljava/time/Period;

    .line 119
    .end local v3    # "periodMonths":I
    .end local v4    # "periodYears":I
    :cond_69
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 120
    .local v3, "duration":J
    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    if-eqz v7, :cond_79

    .line 121
    invoke-static {v3, v4}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v7

    iput-object v7, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mDuration:Ljava/time/Duration;

    .line 124
    :cond_79
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v7

    .line 125
    .local v7, "isLocaltimeFilter":Z
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v8

    .line 126
    .local v8, "startTime":J
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v10

    .line 127
    .local v10, "endTime":J
    cmp-long v12, v8, v5

    if-eqz v12, :cond_ce

    cmp-long v5, v10, v5

    if-eqz v5, :cond_ce

    .line 128
    if-eqz v7, :cond_b3

    .line 129
    new-instance v5, Landroid/health/connect/LocalTimeRangeFilter$Builder;

    invoke-direct {v5}, Landroid/health/connect/LocalTimeRangeFilter$Builder;-><init>()V

    .line 132
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v6}, Landroid/health/connect/TimeRangeFilterHelper;->getLocalTimeFromMillis(Ljava/lang/Long;)Ljava/time/LocalDateTime;

    move-result-object v6

    .line 131
    invoke-virtual {v5, v6}, Landroid/health/connect/LocalTimeRangeFilter$Builder;->setStartTime(Ljava/time/LocalDateTime;)Landroid/health/connect/LocalTimeRangeFilter$Builder;

    move-result-object v5

    .line 133
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v6}, Landroid/health/connect/TimeRangeFilterHelper;->getLocalTimeFromMillis(Ljava/lang/Long;)Ljava/time/LocalDateTime;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/health/connect/LocalTimeRangeFilter$Builder;->setEndTime(Ljava/time/LocalDateTime;)Landroid/health/connect/LocalTimeRangeFilter$Builder;

    move-result-object v5

    .line 134
    invoke-virtual {v5}, Landroid/health/connect/LocalTimeRangeFilter$Builder;->build()Landroid/health/connect/LocalTimeRangeFilter;

    move-result-object v5

    iput-object v5, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    goto :goto_ce

    .line 136
    :cond_b3
    new-instance v5, Landroid/health/connect/TimeInstantRangeFilter$Builder;

    invoke-direct {v5}, Landroid/health/connect/TimeInstantRangeFilter$Builder;-><init>()V

    .line 138
    invoke-static {v8, v9}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/health/connect/TimeInstantRangeFilter$Builder;->setStartTime(Ljava/time/Instant;)Landroid/health/connect/TimeInstantRangeFilter$Builder;

    move-result-object v5

    .line 139
    invoke-static {v10, v11}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/health/connect/TimeInstantRangeFilter$Builder;->setEndTime(Ljava/time/Instant;)Landroid/health/connect/TimeInstantRangeFilter$Builder;

    move-result-object v5

    .line 140
    invoke-virtual {v5}, Landroid/health/connect/TimeInstantRangeFilter$Builder;->build()Landroid/health/connect/TimeInstantRangeFilter;

    move-result-object v5

    iput-object v5, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    .line 143
    :cond_ce
    :goto_ce
    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/AggregateRecordsResponse<",
            "*>;>;)V"
        }
    .end annotation

    .line 73
    .local p1, "aggregateRecordsResponse":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/AggregateRecordsResponse<*>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput-object p1, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    .line 75
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/List;Ljava/time/Duration;Ljava/time/Period;Landroid/health/connect/TimeRangeFilter;)V
    .registers 5
    .param p2, "duration"    # Ljava/time/Duration;
    .param p3, "period"    # Ljava/time/Period;
    .param p4, "timeRangeFilter"    # Landroid/health/connect/TimeRangeFilter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/AggregateRecordsResponse<",
            "*>;>;",
            "Ljava/time/Duration;",
            "Ljava/time/Period;",
            "Landroid/health/connect/TimeRangeFilter;",
            ")V"
        }
    .end annotation

    .line 81
    .local p1, "aggregateRecordsResponses":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/AggregateRecordsResponse<*>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    .line 83
    iput-object p2, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mDuration:Ljava/time/Duration;

    .line 84
    iput-object p3, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mPeriod:Ljava/time/Period;

    .line 85
    iput-object p4, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    .line 86
    return-void
.end method

.method private blacklist getAggregateDataResponseForInstantTimeGroupedByDuration(Ljava/time/Instant;Ljava/time/Instant;)Ljava/util/List;
    .registers 11
    .param p1, "startTime"    # Ljava/time/Instant;
    .param p2, "endTime"    # Ljava/time/Instant;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/Instant;",
            "Ljava/time/Instant;",
            ")",
            "Ljava/util/List<",
            "Landroid/health/connect/AggregateRecordsGroupedByDurationResponse<",
            "*>;>;"
        }
    .end annotation

    .line 268
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 269
    .local v0, "responses":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/AggregateRecordsGroupedByDurationResponse<*>;>;"
    sget-object v1, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    .line 270
    .local v1, "offsetDuration":Ljava/time/Duration;
    iget-object v2, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/AggregateRecordsResponse;

    .line 271
    .local v3, "response":Landroid/health/connect/AggregateRecordsResponse;, "Landroid/health/connect/AggregateRecordsResponse<*>;"
    invoke-virtual {p1, v1}, Ljava/time/Instant;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    move-result-object v4

    .line 272
    .local v4, "buckedStartTime":Ljava/time/Instant;
    iget-object v5, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mDuration:Ljava/time/Duration;

    invoke-virtual {v4, v5}, Ljava/time/Instant;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    move-result-object v5

    .line 273
    .local v5, "buckedEndTime":Ljava/time/Instant;
    invoke-virtual {v5, p2}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    move-result v6

    if-eqz v6, :cond_2a

    .line 274
    move-object v5, p2

    .line 277
    :cond_2a
    new-instance v6, Landroid/health/connect/AggregateRecordsGroupedByDurationResponse;

    .line 279
    invoke-virtual {v3}, Landroid/health/connect/AggregateRecordsResponse;->getAggregateResults()Ljava/util/Map;

    move-result-object v7

    invoke-direct {v6, v4, v5, v7}, Landroid/health/connect/AggregateRecordsGroupedByDurationResponse;-><init>(Ljava/time/Instant;Ljava/time/Instant;Ljava/util/Map;)V

    .line 277
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 281
    iget-object v6, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mDuration:Ljava/time/Duration;

    invoke-virtual {v1, v6}, Ljava/time/Duration;->plus(Ljava/time/Duration;)Ljava/time/Duration;

    move-result-object v1

    .line 282
    .end local v3    # "response":Landroid/health/connect/AggregateRecordsResponse;, "Landroid/health/connect/AggregateRecordsResponse<*>;"
    .end local v4    # "buckedStartTime":Ljava/time/Instant;
    .end local v5    # "buckedEndTime":Ljava/time/Instant;
    goto :goto_d

    .line 284
    :cond_3d
    return-object v0
.end method

.method private blacklist getAggregateDataResponseForLocalTimeGroupedByDuration(Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;)Ljava/util/List;
    .registers 13
    .param p1, "startTime"    # Ljava/time/LocalDateTime;
    .param p2, "endTime"    # Ljava/time/LocalDateTime;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDateTime;",
            "Ljava/time/LocalDateTime;",
            ")",
            "Ljava/util/List<",
            "Landroid/health/connect/AggregateRecordsGroupedByDurationResponse<",
            "*>;>;"
        }
    .end annotation

    .line 244
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 245
    .local v0, "responses":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/AggregateRecordsGroupedByDurationResponse<*>;>;"
    sget-object v1, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    .line 246
    .local v1, "bucketStartTimeOffset":Ljava/time/Duration;
    iget-object v2, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/AggregateRecordsResponse;

    .line 247
    .local v3, "response":Landroid/health/connect/AggregateRecordsResponse;, "Landroid/health/connect/AggregateRecordsResponse<*>;"
    invoke-virtual {v3}, Landroid/health/connect/AggregateRecordsResponse;->getFirstZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v4

    .line 248
    .local v4, "zoneOffset":Ljava/time/ZoneOffset;
    invoke-static {p2, v4}, Landroid/health/connect/TimeRangeFilterHelper;->getInstantFromLocalTime(Ljava/time/LocalDateTime;Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v5

    .line 249
    .local v5, "endTimeInstant":Ljava/time/Instant;
    nop

    .line 250
    invoke-static {p1, v4}, Landroid/health/connect/TimeRangeFilterHelper;->getInstantFromLocalTime(Ljava/time/LocalDateTime;Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/time/Instant;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    move-result-object v6

    .line 251
    .local v6, "bucketStartTime":Ljava/time/Instant;
    iget-object v7, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mDuration:Ljava/time/Duration;

    invoke-virtual {v6, v7}, Ljava/time/Instant;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    move-result-object v7

    .line 252
    .local v7, "bucketEndTime":Ljava/time/Instant;
    invoke-virtual {v7, v5}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    move-result v8

    if-eqz v8, :cond_37

    .line 253
    move-object v7, v5

    .line 256
    :cond_37
    new-instance v8, Landroid/health/connect/AggregateRecordsGroupedByDurationResponse;

    .line 258
    invoke-virtual {v3}, Landroid/health/connect/AggregateRecordsResponse;->getAggregateResults()Ljava/util/Map;

    move-result-object v9

    invoke-direct {v8, v6, v7, v9}, Landroid/health/connect/AggregateRecordsGroupedByDurationResponse;-><init>(Ljava/time/Instant;Ljava/time/Instant;Ljava/util/Map;)V

    .line 256
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 259
    iget-object v8, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mDuration:Ljava/time/Duration;

    invoke-virtual {v1, v8}, Ljava/time/Duration;->plus(Ljava/time/Duration;)Ljava/time/Duration;

    move-result-object v1

    .line 260
    .end local v3    # "response":Landroid/health/connect/AggregateRecordsResponse;, "Landroid/health/connect/AggregateRecordsResponse<*>;"
    .end local v4    # "zoneOffset":Ljava/time/ZoneOffset;
    .end local v5    # "endTimeInstant":Ljava/time/Instant;
    .end local v6    # "bucketStartTime":Ljava/time/Instant;
    .end local v7    # "bucketEndTime":Ljava/time/Instant;
    goto :goto_d

    .line 262
    :cond_4a
    return-object v0
.end method

.method private static blacklist getAggregateResult(Landroid/os/Parcel;Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;)Landroid/health/connect/AggregateResult;
    .registers 6
    .param p0, "parcel"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/os/Parcel;",
            "Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader<",
            "TT;>;)",
            "Landroid/health/connect/AggregateResult<",
            "TT;>;"
        }
    .end annotation

    .line 147
    .local p1, "parcelReader":Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;, "Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader<TT;>;"
    invoke-interface {p1, p0}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;->readData(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    .line 148
    .local v0, "value":Ljava/lang/Object;, "TT;"
    invoke-static {p0}, Landroid/health/connect/aidl/AggregateDataResponseParcel;->parseZoneOffset(Landroid/os/Parcel;)Ljava/time/ZoneOffset;

    move-result-object v1

    .line 149
    .local v1, "zoneOffset":Ljava/time/ZoneOffset;
    nop

    .line 151
    invoke-virtual {p0}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 150
    invoke-static {v2}, Landroid/health/connect/AggregateResult;->convertDataOrigins(Ljava/util/List;)Ljava/util/Set;

    move-result-object v2

    .line 152
    .local v2, "dataOrigins":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/datatypes/DataOrigin;>;"
    new-instance v3, Landroid/health/connect/AggregateResult;

    invoke-direct {v3, v0, v1, v2}, Landroid/health/connect/AggregateResult;-><init>(Ljava/lang/Object;Ljava/time/ZoneOffset;Ljava/util/Set;)V

    return-object v3
.end method

.method private blacklist getDurationDelta(Ljava/time/Duration;)J
    .registers 4
    .param p1, "duration"    # Ljava/time/Duration;

    .line 415
    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private blacklist getDurationInstant(J)Ljava/time/Instant;
    .registers 4
    .param p1, "duration"    # J

    .line 411
    invoke-static {p1, p2}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    return-object v0
.end method

.method private blacklist getPeriodDeltaInDays(Ljava/time/Period;)J
    .registers 4
    .param p1, "period"    # Ljava/time/Period;

    .line 407
    invoke-virtual {p1}, Ljava/time/Period;->getDays()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method private blacklist getPeriodEndLocalDateTime(Landroid/health/connect/TimeRangeFilter;)Ljava/time/LocalDateTime;
    .registers 7
    .param p1, "timeRangeFilter"    # Landroid/health/connect/TimeRangeFilter;

    .line 385
    instance-of v0, p1, Landroid/health/connect/TimeInstantRangeFilter;

    if-eqz v0, :cond_14

    .line 386
    move-object v0, p1

    check-cast v0, Landroid/health/connect/TimeInstantRangeFilter;

    .line 387
    invoke-virtual {v0}, Landroid/health/connect/TimeInstantRangeFilter;->getEndTime()Ljava/time/Instant;

    move-result-object v0

    .line 388
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    .line 386
    invoke-static {v0, v1}, Ljava/time/LocalDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v0

    return-object v0

    .line 389
    :cond_14
    instance-of v0, p1, Landroid/health/connect/LocalTimeRangeFilter;

    if-eqz v0, :cond_34

    .line 390
    move-object v0, p1

    check-cast v0, Landroid/health/connect/LocalTimeRangeFilter;

    invoke-virtual {v0}, Landroid/health/connect/LocalTimeRangeFilter;->getEndTime()Ljava/time/LocalDateTime;

    move-result-object v0

    .line 393
    .local v0, "endTime":Ljava/time/LocalDateTime;
    if-nez v0, :cond_33

    .line 396
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v1

    const-wide/16 v2, 0x1

    sget-object v4, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {v1, v2, v3, v4}, Ljava/time/Instant;->plus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    move-result-object v1

    sget-object v2, Ljava/time/ZoneOffset;->MAX:Ljava/time/ZoneOffset;

    .line 395
    invoke-static {v1, v2}, Ljava/time/LocalDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v0

    .line 398
    :cond_33
    return-object v0

    .line 400
    .end local v0    # "endTime":Ljava/time/LocalDateTime;
    :cond_34
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid time filter object. Object should be either TimeInstantRangeFilter or LocalTimeRangeFilter."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic blacklist lambda$toMasked$1(Ljava/util/function/Function;Landroid/health/connect/AggregateRecordsResponse;)Landroid/health/connect/AggregateRecordsResponse;
    .registers 3
    .param p0, "packageMasker"    # Ljava/util/function/Function;
    .param p1, "response"    # Landroid/health/connect/AggregateRecordsResponse;

    .line 424
    invoke-virtual {p1, p0}, Landroid/health/connect/AggregateRecordsResponse;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/AggregateRecordsResponse;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$writeToParcel$0(Landroid/os/Parcel;Ljava/lang/Integer;Landroid/health/connect/AggregateResult;)V
    .registers 9
    .param p0, "dest"    # Landroid/os/Parcel;
    .param p1, "key"    # Ljava/lang/Integer;
    .param p2, "val"    # Landroid/health/connect/AggregateResult;

    .line 338
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 340
    if-eqz p2, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 341
    if-eqz p2, :cond_4a

    .line 342
    invoke-virtual {p2, p0}, Landroid/health/connect/AggregateResult;->putToParcel(Landroid/os/Parcel;)V

    .line 343
    invoke-virtual {p2}, Landroid/health/connect/AggregateResult;->getZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v0

    .line 344
    .local v0, "zoneOffset":Ljava/time/ZoneOffset;
    if-eqz v0, :cond_22

    .line 345
    invoke-virtual {v0}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_26

    .line 347
    :cond_22
    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 349
    :goto_26
    invoke-virtual {p2}, Landroid/health/connect/AggregateResult;->getDataOrigins()Ljava/util/Set;

    move-result-object v1

    .line 350
    .local v1, "dataOrigins":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/datatypes/DataOrigin;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 351
    .local v2, "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_33
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_47

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/health/connect/datatypes/DataOrigin;

    .line 352
    .local v4, "dataOrigin":Landroid/health/connect/datatypes/DataOrigin;
    invoke-virtual {v4}, Landroid/health/connect/datatypes/DataOrigin;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 353
    .end local v4    # "dataOrigin":Landroid/health/connect/datatypes/DataOrigin;
    goto :goto_33

    .line 354
    :cond_47
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 356
    .end local v0    # "zoneOffset":Ljava/time/ZoneOffset;
    .end local v1    # "dataOrigins":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/datatypes/DataOrigin;>;"
    .end local v2    # "packageNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_4a
    return-void
.end method

.method private static blacklist parseZoneOffset(Landroid/os/Parcel;)Ljava/time/ZoneOffset;
    .registers 4
    .param p0, "in"    # Landroid/os/Parcel;

    .line 157
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 158
    .local v0, "zoneOffsetInSecs":I
    const/4 v1, 0x0

    .line 159
    .local v1, "zoneOffset":Ljava/time/ZoneOffset;
    const/4 v2, -0x1

    if-eq v0, v2, :cond_c

    .line 160
    invoke-static {v0}, Ljava/time/ZoneOffset;->ofTotalSeconds(I)Ljava/time/ZoneOffset;

    move-result-object v1

    .line 163
    :cond_c
    return-object v1
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 326
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getAggregateDataResponse()Landroid/health/connect/AggregateRecordsResponse;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/health/connect/AggregateRecordsResponse<",
            "*>;"
        }
    .end annotation

    .line 186
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/AggregateRecordsResponse;

    return-object v0
.end method

.method public blacklist getAggregateDataResponseGroupedByDuration()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/AggregateRecordsGroupedByDurationResponse<",
            "*>;>;"
        }
    .end annotation

    .line 196
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mDuration:Ljava/time/Duration;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 199
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 202
    :cond_12
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    instance-of v1, v0, Landroid/health/connect/LocalTimeRangeFilter;

    const-wide/16 v2, 0x1

    if-eqz v1, :cond_45

    check-cast v0, Landroid/health/connect/LocalTimeRangeFilter;

    .line 203
    .local v0, "timeFilter":Landroid/health/connect/LocalTimeRangeFilter;
    invoke-virtual {v0}, Landroid/health/connect/LocalTimeRangeFilter;->getStartTime()Ljava/time/LocalDateTime;

    move-result-object v1

    .line 206
    .local v1, "startTime":Ljava/time/LocalDateTime;
    if-nez v1, :cond_2a

    .line 207
    sget-object v4, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    sget-object v5, Ljava/time/ZoneOffset;->MIN:Ljava/time/ZoneOffset;

    invoke-static {v4, v5}, Ljava/time/LocalDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v1

    .line 209
    :cond_2a
    invoke-virtual {v0}, Landroid/health/connect/LocalTimeRangeFilter;->getEndTime()Ljava/time/LocalDateTime;

    move-result-object v4

    .line 212
    .local v4, "endTime":Ljava/time/LocalDateTime;
    if-nez v4, :cond_40

    .line 215
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v5

    sget-object v6, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {v5, v2, v3, v6}, Ljava/time/Instant;->plus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    move-result-object v2

    sget-object v3, Ljava/time/ZoneOffset;->MAX:Ljava/time/ZoneOffset;

    .line 214
    invoke-static {v2, v3}, Ljava/time/LocalDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v4

    .line 217
    :cond_40
    invoke-direct {p0, v1, v4}, Landroid/health/connect/aidl/AggregateDataResponseParcel;->getAggregateDataResponseForLocalTimeGroupedByDuration(Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;)Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 220
    .end local v0    # "timeFilter":Landroid/health/connect/LocalTimeRangeFilter;
    .end local v1    # "startTime":Ljava/time/LocalDateTime;
    .end local v4    # "endTime":Ljava/time/LocalDateTime;
    :cond_45
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    instance-of v1, v0, Landroid/health/connect/TimeInstantRangeFilter;

    if-eqz v1, :cond_6a

    check-cast v0, Landroid/health/connect/TimeInstantRangeFilter;

    .line 221
    .local v0, "timeFilter":Landroid/health/connect/TimeInstantRangeFilter;
    invoke-virtual {v0}, Landroid/health/connect/TimeInstantRangeFilter;->getStartTime()Ljava/time/Instant;

    move-result-object v1

    .line 224
    .local v1, "startTime":Ljava/time/Instant;
    if-nez v1, :cond_55

    .line 225
    sget-object v1, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    .line 227
    :cond_55
    invoke-virtual {v0}, Landroid/health/connect/TimeInstantRangeFilter;->getEndTime()Ljava/time/Instant;

    move-result-object v4

    .line 230
    .local v4, "endTime":Ljava/time/Instant;
    if-nez v4, :cond_65

    .line 231
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v5

    sget-object v6, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {v5, v2, v3, v6}, Ljava/time/Instant;->plus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    move-result-object v4

    .line 233
    :cond_65
    invoke-direct {p0, v1, v4}, Landroid/health/connect/aidl/AggregateDataResponseParcel;->getAggregateDataResponseForInstantTimeGroupedByDuration(Ljava/time/Instant;Ljava/time/Instant;)Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 236
    .end local v0    # "timeFilter":Landroid/health/connect/TimeInstantRangeFilter;
    .end local v1    # "startTime":Ljava/time/Instant;
    .end local v4    # "endTime":Ljava/time/Instant;
    :cond_6a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid time filter object. Object should be either TimeInstantRangeFilter or LocalTimeRangeFilter."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getAggregateDataResponseGroupedByPeriod()Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse<",
            "*>;>;"
        }
    .end annotation

    .line 293
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mPeriod:Ljava/time/Period;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 299
    .local v0, "aggregateRecordsGroupedByPeriodResponses":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse<*>;>;"
    iget-object v1, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    check-cast v1, Landroid/health/connect/LocalTimeRangeFilter;

    invoke-virtual {v1}, Landroid/health/connect/LocalTimeRangeFilter;->getStartTime()Ljava/time/LocalDateTime;

    move-result-object v1

    .line 302
    .local v1, "startTime":Ljava/time/LocalDateTime;
    if-nez v1, :cond_21

    .line 303
    sget-object v2, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    sget-object v3, Ljava/time/ZoneOffset;->MIN:Ljava/time/ZoneOffset;

    invoke-static {v2, v3}, Ljava/time/LocalDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v1

    .line 305
    :cond_21
    move-object v2, v1

    .line 306
    .local v2, "groupBoundary":Ljava/time/LocalDateTime;
    iget-object v3, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_28
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/health/connect/AggregateRecordsResponse;

    .line 307
    .local v4, "aggregateRecordsResponse":Landroid/health/connect/AggregateRecordsResponse;, "Landroid/health/connect/AggregateRecordsResponse<*>;"
    new-instance v5, Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse;

    iget-object v6, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mPeriod:Ljava/time/Period;

    .line 310
    invoke-virtual {v2, v6}, Ljava/time/LocalDateTime;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/LocalDateTime;

    move-result-object v6

    .line 311
    invoke-virtual {v4}, Landroid/health/connect/AggregateRecordsResponse;->getAggregateResults()Ljava/util/Map;

    move-result-object v7

    invoke-direct {v5, v2, v6, v7}, Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse;-><init>(Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;Ljava/util/Map;)V

    .line 307
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 312
    iget-object v5, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mPeriod:Ljava/time/Period;

    invoke-virtual {v2, v5}, Ljava/time/LocalDateTime;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/LocalDateTime;

    move-result-object v2

    .line 313
    .end local v4    # "aggregateRecordsResponse":Landroid/health/connect/AggregateRecordsResponse;, "Landroid/health/connect/AggregateRecordsResponse<*>;"
    goto :goto_28

    .line 315
    :cond_4d
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_69

    .line 316
    nop

    .line 317
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse;

    iget-object v4, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    .line 318
    invoke-direct {p0, v4}, Landroid/health/connect/aidl/AggregateDataResponseParcel;->getPeriodEndLocalDateTime(Landroid/health/connect/TimeRangeFilter;)Ljava/time/LocalDateTime;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse;->setEndTime(Ljava/time/LocalDateTime;)Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse;

    .line 321
    :cond_69
    return-object v0
.end method

.method public blacklist setDuration(Ljava/time/Duration;Landroid/health/connect/TimeRangeFilter;)Landroid/health/connect/aidl/AggregateDataResponseParcel;
    .registers 3
    .param p1, "duration"    # Ljava/time/Duration;
    .param p2, "timeRangeFilter"    # Landroid/health/connect/TimeRangeFilter;

    .line 168
    iput-object p1, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mDuration:Ljava/time/Duration;

    .line 169
    iput-object p2, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    .line 171
    return-object p0
.end method

.method public blacklist setPeriod(Ljava/time/Period;Landroid/health/connect/TimeRangeFilter;)Landroid/health/connect/aidl/AggregateDataResponseParcel;
    .registers 3
    .param p1, "period"    # Ljava/time/Period;
    .param p2, "timeRangeFilter"    # Landroid/health/connect/TimeRangeFilter;

    .line 176
    iput-object p1, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mPeriod:Ljava/time/Period;

    .line 177
    iput-object p2, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    .line 179
    return-object p0
.end method

.method public blacklist toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/AggregateDataResponseParcel;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/aidl/AggregateDataResponseParcel;"
        }
    .end annotation

    .line 421
    .local p1, "packageMasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    .line 422
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/aidl/AggregateDataResponseParcel$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Landroid/health/connect/aidl/AggregateDataResponseParcel$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Function;)V

    .line 423
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 425
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    .line 427
    .local v0, "maskedAggregateRecordsResponses":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/AggregateRecordsResponse<*>;>;"
    new-instance v1, Landroid/health/connect/aidl/AggregateDataResponseParcel;

    iget-object v2, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mDuration:Ljava/time/Duration;

    iget-object v3, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mPeriod:Ljava/time/Period;

    iget-object v4, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/health/connect/aidl/AggregateDataResponseParcel;-><init>(Ljava/util/List;Ljava/time/Duration;Ljava/time/Period;Landroid/health/connect/TimeRangeFilter;)V

    return-object v1
.end method

.method public bridge synthetic blacklist toMasked(Ljava/util/function/Function;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 54
    invoke-virtual {p0, p1}, Landroid/health/connect/aidl/AggregateDataResponseParcel;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/AggregateDataResponseParcel;

    move-result-object p1

    return-object p1
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 8
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 331
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 332
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mAggregateRecordsResponses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/AggregateRecordsResponse;

    .line 333
    .local v1, "aggregateRecordsResponse":Landroid/health/connect/AggregateRecordsResponse;, "Landroid/health/connect/AggregateRecordsResponse<*>;"
    invoke-virtual {v1}, Landroid/health/connect/AggregateRecordsResponse;->getAggregateResults()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 334
    nop

    .line 335
    invoke-virtual {v1}, Landroid/health/connect/AggregateRecordsResponse;->getAggregateResults()Ljava/util/Map;

    move-result-object v2

    new-instance v3, Landroid/health/connect/aidl/AggregateDataResponseParcel$$ExternalSyntheticLambda0;

    invoke-direct {v3, p1}, Landroid/health/connect/aidl/AggregateDataResponseParcel$$ExternalSyntheticLambda0;-><init>(Landroid/os/Parcel;)V

    .line 336
    invoke-interface {v2, v3}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 357
    .end local v1    # "aggregateRecordsResponse":Landroid/health/connect/AggregateRecordsResponse;, "Landroid/health/connect/AggregateRecordsResponse<*>;"
    goto :goto_f

    .line 359
    :cond_34
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mPeriod:Ljava/time/Period;

    if-eqz v0, :cond_54

    .line 360
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mPeriod:Ljava/time/Period;

    invoke-virtual {v0}, Ljava/time/Period;->getDays()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 361
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mPeriod:Ljava/time/Period;

    invoke-virtual {v0}, Ljava/time/Period;->getMonths()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 362
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mPeriod:Ljava/time/Period;

    invoke-virtual {v0}, Ljava/time/Period;->getYears()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_58

    .line 364
    :cond_54
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 367
    :goto_58
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mDuration:Ljava/time/Duration;

    const-wide/16 v1, -0x1

    if-eqz v0, :cond_68

    .line 368
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mDuration:Ljava/time/Duration;

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Landroid/os/Parcel;->writeLong(J)V

    goto :goto_6b

    .line 370
    :cond_68
    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 373
    :goto_6b
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    if-eqz v0, :cond_8b

    .line 374
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    invoke-static {v0}, Landroid/health/connect/TimeRangeFilterHelper;->isLocalTimeFilter(Landroid/health/connect/TimeRangeFilter;)Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 375
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    invoke-static {v0}, Landroid/health/connect/TimeRangeFilterHelper;->getFilterStartTimeMillis(Landroid/health/connect/TimeRangeFilter;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 376
    iget-object v0, p0, Landroid/health/connect/aidl/AggregateDataResponseParcel;->mTimeRangeFilter:Landroid/health/connect/TimeRangeFilter;

    invoke-static {v0}, Landroid/health/connect/TimeRangeFilterHelper;->getFilterEndTimeMillis(Landroid/health/connect/TimeRangeFilter;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    goto :goto_95

    .line 378
    :cond_8b
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 379
    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 380
    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 382
    :goto_95
    return-void
.end method
