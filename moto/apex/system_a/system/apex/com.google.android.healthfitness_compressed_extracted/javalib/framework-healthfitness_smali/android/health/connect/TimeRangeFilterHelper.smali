.class public final Landroid/health/connect/TimeRangeFilterHelper;
.super Ljava/lang/Object;
.source "TimeRangeFilterHelper.java"


# static fields
.field private static final blacklist LOCAL_TIME_ZERO_OFFSET:Ljava/time/ZoneOffset;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 34
    sget-object v0, Ljava/time/ZoneOffset;->UTC:Ljava/time/ZoneOffset;

    sput-object v0, Landroid/health/connect/TimeRangeFilterHelper;->LOCAL_TIME_ZERO_OFFSET:Ljava/time/ZoneOffset;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getFilterEndTimeMillis(Landroid/health/connect/TimeRangeFilter;)J
    .registers 7
    .param p0, "timeRangeFilter"    # Landroid/health/connect/TimeRangeFilter;

    .line 72
    instance-of v0, p0, Landroid/health/connect/LocalTimeRangeFilter;

    const-wide/16 v1, 0x1

    if-eqz v0, :cond_27

    move-object v0, p0

    check-cast v0, Landroid/health/connect/LocalTimeRangeFilter;

    .line 73
    .local v0, "localTimeRangeFilter":Landroid/health/connect/LocalTimeRangeFilter;
    invoke-virtual {v0}, Landroid/health/connect/LocalTimeRangeFilter;->getEndTime()Ljava/time/LocalDateTime;

    move-result-object v3

    .line 75
    .local v3, "endTime":Ljava/time/LocalDateTime;
    if-eqz v3, :cond_11

    .line 76
    move-object v1, v3

    goto :goto_21

    .line 78
    :cond_11
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v4

    sget-object v5, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {v4, v1, v2, v5}, Ljava/time/Instant;->plus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    move-result-object v1

    sget-object v2, Ljava/time/ZoneOffset;->MAX:Ljava/time/ZoneOffset;

    .line 77
    invoke-static {v1, v2}, Ljava/time/LocalDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v1

    :goto_21
    nop

    .line 79
    .end local v3    # "endTime":Ljava/time/LocalDateTime;
    .local v1, "endTime":Ljava/time/LocalDateTime;
    invoke-static {v1}, Landroid/health/connect/TimeRangeFilterHelper;->getMillisOfLocalTime(Ljava/time/LocalDateTime;)J

    move-result-wide v2

    return-wide v2

    .line 80
    .end local v0    # "localTimeRangeFilter":Landroid/health/connect/LocalTimeRangeFilter;
    .end local v1    # "endTime":Ljava/time/LocalDateTime;
    :cond_27
    instance-of v0, p0, Landroid/health/connect/TimeInstantRangeFilter;

    if-eqz v0, :cond_45

    move-object v0, p0

    check-cast v0, Landroid/health/connect/TimeInstantRangeFilter;

    .line 81
    .local v0, "timeInstantRangeFilter":Landroid/health/connect/TimeInstantRangeFilter;
    invoke-virtual {v0}, Landroid/health/connect/TimeInstantRangeFilter;->getEndTime()Ljava/time/Instant;

    move-result-object v3

    .line 82
    .local v3, "endTime":Ljava/time/Instant;
    if-eqz v3, :cond_36

    move-object v1, v3

    goto :goto_40

    :cond_36
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v4

    sget-object v5, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {v4, v1, v2, v5}, Ljava/time/Instant;->plus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    move-result-object v1

    .line 83
    .end local v3    # "endTime":Ljava/time/Instant;
    .local v1, "endTime":Ljava/time/Instant;
    :goto_40
    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    return-wide v2

    .line 85
    .end local v0    # "timeInstantRangeFilter":Landroid/health/connect/TimeInstantRangeFilter;
    .end local v1    # "endTime":Ljava/time/Instant;
    :cond_45
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid time filter object. Object should be either TimeInstantRangeFilter or LocalTimeRangeFilter."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist getFilterStartTimeMillis(Landroid/health/connect/TimeRangeFilter;)J
    .registers 6
    .param p0, "timeRangeFilter"    # Landroid/health/connect/TimeRangeFilter;

    .line 45
    instance-of v0, p0, Landroid/health/connect/LocalTimeRangeFilter;

    if-eqz v0, :cond_1d

    move-object v0, p0

    check-cast v0, Landroid/health/connect/LocalTimeRangeFilter;

    .line 46
    .local v0, "localTimeRangeFilter":Landroid/health/connect/LocalTimeRangeFilter;
    invoke-virtual {v0}, Landroid/health/connect/LocalTimeRangeFilter;->getStartTime()Ljava/time/LocalDateTime;

    move-result-object v1

    .line 50
    .local v1, "startTime":Ljava/time/LocalDateTime;
    if-eqz v1, :cond_f

    .line 51
    move-object v2, v1

    goto :goto_17

    .line 52
    :cond_f
    sget-object v2, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    sget-object v3, Ljava/time/ZoneOffset;->MIN:Ljava/time/ZoneOffset;

    invoke-static {v2, v3}, Ljava/time/LocalDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v2

    :goto_17
    nop

    .line 53
    .end local v1    # "startTime":Ljava/time/LocalDateTime;
    .local v2, "startTime":Ljava/time/LocalDateTime;
    invoke-static {v2}, Landroid/health/connect/TimeRangeFilterHelper;->getMillisOfLocalTime(Ljava/time/LocalDateTime;)J

    move-result-wide v3

    return-wide v3

    .line 54
    .end local v0    # "localTimeRangeFilter":Landroid/health/connect/LocalTimeRangeFilter;
    .end local v2    # "startTime":Ljava/time/LocalDateTime;
    :cond_1d
    instance-of v0, p0, Landroid/health/connect/TimeInstantRangeFilter;

    if-eqz v0, :cond_33

    move-object v0, p0

    check-cast v0, Landroid/health/connect/TimeInstantRangeFilter;

    .line 55
    .local v0, "timeInstantRangeFilter":Landroid/health/connect/TimeInstantRangeFilter;
    invoke-virtual {v0}, Landroid/health/connect/TimeInstantRangeFilter;->getStartTime()Ljava/time/Instant;

    move-result-object v1

    .line 58
    .local v1, "startTime":Ljava/time/Instant;
    if-eqz v1, :cond_2c

    move-object v2, v1

    goto :goto_2e

    :cond_2c
    sget-object v2, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    .line 59
    .end local v1    # "startTime":Ljava/time/Instant;
    .local v2, "startTime":Ljava/time/Instant;
    :goto_2e
    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v3

    return-wide v3

    .line 61
    .end local v0    # "timeInstantRangeFilter":Landroid/health/connect/TimeInstantRangeFilter;
    .end local v2    # "startTime":Ljava/time/Instant;
    :cond_33
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid time filter object. Object should be either TimeInstantRangeFilter or LocalTimeRangeFilter."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist getInstantFromLocalTime(Ljava/time/LocalDateTime;Ljava/time/ZoneOffset;)Ljava/time/Instant;
    .registers 3
    .param p0, "time"    # Ljava/time/LocalDateTime;
    .param p1, "zoneOffset"    # Ljava/time/ZoneOffset;

    .line 106
    if-eqz p1, :cond_7

    .line 107
    invoke-virtual {p0, p1}, Ljava/time/LocalDateTime;->toInstant(Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v0

    goto :goto_17

    .line 108
    :cond_7
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/LocalDateTime;)Ljava/time/ZoneOffset;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/time/LocalDateTime;->toInstant(Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v0

    .line 106
    :goto_17
    return-object v0
.end method

.method public static blacklist getLocalTimeFromMillis(Ljava/lang/Long;)Ljava/time/LocalDateTime;
    .registers 3
    .param p0, "localDateTimeMillis"    # Ljava/lang/Long;

    .line 92
    nop

    .line 93
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    sget-object v1, Landroid/health/connect/TimeRangeFilterHelper;->LOCAL_TIME_ZERO_OFFSET:Ljava/time/ZoneOffset;

    .line 92
    invoke-static {v0, v1}, Ljava/time/LocalDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getMillisOfLocalTime(Ljava/time/LocalDateTime;)J
    .registers 3
    .param p0, "time"    # Ljava/time/LocalDateTime;

    .line 97
    sget-object v0, Landroid/health/connect/TimeRangeFilterHelper;->LOCAL_TIME_ZERO_OFFSET:Ljava/time/ZoneOffset;

    invoke-virtual {p0, v0}, Ljava/time/LocalDateTime;->toInstant(Ljava/time/ZoneOffset;)Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist isLocalTimeFilter(Landroid/health/connect/TimeRangeFilter;)Z
    .registers 2
    .param p0, "timeRangeFilter"    # Landroid/health/connect/TimeRangeFilter;

    .line 37
    instance-of v0, p0, Landroid/health/connect/LocalTimeRangeFilter;

    return v0
.end method
