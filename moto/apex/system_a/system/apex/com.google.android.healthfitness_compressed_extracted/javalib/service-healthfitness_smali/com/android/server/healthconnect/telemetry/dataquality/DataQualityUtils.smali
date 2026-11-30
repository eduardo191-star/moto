.class public abstract Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityUtils;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# direct methods
.method public static getPackageName(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;J)Ljava/util/Optional;
    .registers 4

    .line 1
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageName(J)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0
    :try_end_4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_4} :catch_9

    .line 5
    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :catch_9
    new-instance p0, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v0, "Invalid app id "

    .line 13
    .line 14
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    const-string p1, "DataQualityUtils"

    .line 25
    .line 26
    invoke-static {p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    .line 28
    .line 29
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0
.end method

.method public static getReadLastWeekSessionsRequest(Ljava/lang/String;Ljava/time/Instant;)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;
    .registers 6

    .line 1
    const-wide/16 v0, 0x7

    .line 2
    .line 3
    sget-object v2, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 4
    .line 5
    invoke-virtual {p1, v0, v1, v2}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 10
    .line 11
    sget-object v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 12
    .line 13
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/time/Instant;->toEpochMilli()J

    .line 17
    .line 18
    .line 19
    move-result-wide v1

    .line 20
    const-string p1, "end_time"

    .line 21
    .line 22
    invoke-virtual {v0, p1, v1, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereLaterThanTimeClause(Ljava/lang/String;J)V

    .line 23
    .line 24
    .line 25
    new-instance v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 26
    .line 27
    invoke-direct {v1, p0}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    const-string p0, "start_time"

    .line 31
    .line 32
    const-string v2, "last_modified_time"

    .line 33
    .line 34
    const-string v3, "app_info_id"

    .line 35
    .line 36
    invoke-static {v3, p1, p0, v2}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    iput-object p0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 41
    .line 42
    const/16 p0, 0x1388

    .line 43
    .line 44
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    iput-object p0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 49
    .line 50
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 51
    .line 52
    return-object v1
.end method
