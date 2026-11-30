.class public final Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mClock:Ljava/time/Clock;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# virtual methods
.method public final readLastWeekSessions(Ljava/lang/String;)Ljava/util/List;
    .registers 10

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 7
    .line 8
    iget-object v2, p0, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;->mClock:Ljava/time/Clock;

    .line 9
    .line 10
    invoke-virtual {v2}, Ljava/time/Clock;->instant()Ljava/time/Instant;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-static {p1, v2}, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityUtils;->getReadLastWeekSessionsRequest(Ljava/lang/String;Ljava/time/Instant;)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    :catch_15
    :goto_15
    :try_start_15
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-eqz v1, :cond_4f

    .line 27
    .line 28
    const-string v1, "end_time"

    .line 29
    .line 30
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 35
    .line 36
    .line 37
    move-result-wide v1

    .line 38
    const-string v3, "last_modified_time"

    .line 39
    .line 40
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    .line 45
    .line 46
    .line 47
    move-result-wide v3

    .line 48
    const-string v5, "app_info_id"

    .line 49
    .line 50
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 51
    .line 52
    .line 53
    move-result v5

    .line 54
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getLong(I)J

    .line 55
    .line 56
    .line 57
    move-result-wide v5
    :try_end_39
    .catchall {:try_start_15 .. :try_end_39} :catchall_4d

    .line 58
    :try_start_39
    iget-object v7, p0, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 59
    .line 60
    invoke-virtual {v7, v5, v6}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageName(J)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v5
    :try_end_3f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_39 .. :try_end_3f} :catch_15
    .catchall {:try_start_39 .. :try_end_3f} :catchall_4d

    .line 64
    :try_start_3f
    new-instance v6, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector$LatencyMetricsData;

    .line 65
    .line 66
    sub-long/2addr v3, v1

    .line 67
    invoke-static {v3, v4}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    invoke-direct {v6, v5, v1}, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector$LatencyMetricsData;-><init>(Ljava/lang/String;Ljava/time/Duration;)V

    .line 72
    .line 73
    .line 74
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4c
    .catchall {:try_start_3f .. :try_end_4c} :catchall_4d

    .line 75
    .line 76
    .line 77
    goto :goto_15

    .line 78
    :catchall_4d
    move-exception p0

    .line 79
    goto :goto_53

    .line 80
    :cond_4f
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 81
    .line 82
    .line 83
    return-object v0

    .line 84
    :goto_53
    if-eqz p1, :cond_5d

    .line 85
    .line 86
    :try_start_55
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_59

    .line 87
    .line 88
    .line 89
    goto :goto_5d

    .line 90
    :catchall_59
    move-exception p1

    .line 91
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 92
    .line 93
    .line 94
    :cond_5d
    :goto_5d
    throw p0
.end method
