.class public final Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final HEALTH_CONNECT_MAPPINGS:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

.field public static final INTERNAL_HEALTH_CONNECT_MAPPINGS:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;


# instance fields
.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mClock:Ljava/time/Clock;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sput-object v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->HEALTH_CONNECT_MAPPINGS:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 6
    .line 7
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sput-object v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->INTERNAL_HEALTH_CONNECT_MAPPINGS:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final readDeviceInfoStats()Ljava/util/Set;
    .registers 8

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->HEALTH_CONNECT_MAPPINGS:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getAllRecordTypeIdentifiers()Ljava/util/Set;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    new-instance v1, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda0;

    .line 12
    .line 13
    const/4 v2, 0x1

    .line 14
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda0;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p0, v1, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-eqz v1, :cond_26

    .line 35
    .line 36
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 37
    .line 38
    return-object p0

    .line 39
    :cond_26
    const/4 v1, 0x0

    .line 40
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v3

    .line 44
    check-cast v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 45
    .line 46
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    if-le v4, v2, :cond_3d

    .line 51
    .line 52
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 53
    .line 54
    .line 55
    move-result v4

    .line 56
    invoke-interface {v0, v2, v4}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    iput-object v0, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mUnionReadRequests:Ljava/util/List;

    .line 61
    .line 62
    :cond_3d
    new-instance v0, Ljava/util/HashSet;

    .line 63
    .line 64
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 65
    .line 66
    .line 67
    :try_start_42
    iget-object v4, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 68
    .line 69
    invoke-virtual {v4, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 70
    .line 71
    .line 72
    move-result-object v3
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_48} :catch_7d

    .line 73
    :goto_48
    :try_start_48
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    .line 74
    .line 75
    .line 76
    move-result v4

    .line 77
    if-eqz v4, :cond_79

    .line 78
    .line 79
    iget-object v4, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 80
    .line 81
    const-string v5, "app_info_id"

    .line 82
    .line 83
    invoke-static {v3, v5}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorInt(Landroid/database/Cursor;Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    move-result v5

    .line 87
    int-to-long v5, v5

    .line 88
    invoke-static {v4, v5, v6}, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityUtils;->getPackageName(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;J)Ljava/util/Optional;

    .line 89
    .line 90
    .line 91
    move-result-object v4

    .line 92
    new-instance v5, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda4;

    .line 93
    .line 94
    invoke-direct {v5, v1}, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda4;-><init>(I)V

    .line 95
    .line 96
    .line 97
    iput-object v3, v5, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda4;->f$0:Landroid/database/Cursor;

    .line 98
    .line 99
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v4, v5}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    .line 103
    .line 104
    .line 105
    move-result-object v4

    .line 106
    new-instance v5, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda1;

    .line 107
    .line 108
    invoke-direct {v5, v2}, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda1;-><init>(I)V

    .line 109
    .line 110
    .line 111
    iput-object v0, v5, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 112
    .line 113
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 114
    .line 115
    .line 116
    invoke-virtual {v4, v5}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V
    :try_end_76
    .catchall {:try_start_48 .. :try_end_76} :catchall_77

    .line 117
    .line 118
    .line 119
    goto :goto_48

    .line 120
    :catchall_77
    move-exception p0

    .line 121
    goto :goto_7f

    .line 122
    :cond_79
    :try_start_79
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_7c} :catch_7d

    .line 123
    .line 124
    .line 125
    return-object v0

    .line 126
    :catch_7d
    move-exception p0

    .line 127
    goto :goto_8a

    .line 128
    :goto_7f
    if-eqz v3, :cond_89

    .line 129
    .line 130
    :try_start_81
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_85

    .line 131
    .line 132
    .line 133
    goto :goto_89

    .line 134
    :catchall_85
    move-exception v1

    .line 135
    :try_start_86
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 136
    .line 137
    .line 138
    :cond_89
    :goto_89
    throw p0
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_8a} :catch_7d

    .line 139
    :goto_8a
    const-string v1, "CompletenessStatsCollector"

    .line 140
    .line 141
    const-string v2, "Failed to log device info stats."

    .line 142
    .line 143
    invoke-static {v1, v2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 144
    .line 145
    .line 146
    return-object v0
.end method

.method public final readRecordingMethodStats()Ljava/util/List;
    .registers 8

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->HEALTH_CONNECT_MAPPINGS:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getAllRecordTypeIdentifiers()Ljava/util/Set;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    new-instance v1, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda0;

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda0;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p0, v1, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-eqz v1, :cond_26

    .line 35
    .line 36
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 37
    .line 38
    return-object p0

    .line 39
    :cond_26
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    check-cast v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 44
    .line 45
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    const/4 v4, 0x1

    .line 50
    if-le v3, v4, :cond_3d

    .line 51
    .line 52
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 53
    .line 54
    .line 55
    move-result v3

    .line 56
    invoke-interface {v0, v4, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mUnionReadRequests:Ljava/util/List;

    .line 61
    .line 62
    :cond_3d
    new-instance v0, Ljava/util/ArrayList;

    .line 63
    .line 64
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 65
    .line 66
    .line 67
    :try_start_42
    iget-object v3, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 68
    .line 69
    invoke-virtual {v3, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 70
    .line 71
    .line 72
    move-result-object v1
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_48} :catch_7d

    .line 73
    :goto_48
    :try_start_48
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    .line 74
    .line 75
    .line 76
    move-result v3

    .line 77
    if-eqz v3, :cond_79

    .line 78
    .line 79
    iget-object v3, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 80
    .line 81
    const-string v5, "app_info_id"

    .line 82
    .line 83
    invoke-static {v1, v5}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorInt(Landroid/database/Cursor;Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    move-result v5

    .line 87
    int-to-long v5, v5

    .line 88
    invoke-static {v3, v5, v6}, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityUtils;->getPackageName(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;J)Ljava/util/Optional;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    new-instance v5, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda4;

    .line 93
    .line 94
    invoke-direct {v5, v4}, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda4;-><init>(I)V

    .line 95
    .line 96
    .line 97
    iput-object v1, v5, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda4;->f$0:Landroid/database/Cursor;

    .line 98
    .line 99
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v3, v5}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    .line 103
    .line 104
    .line 105
    move-result-object v3

    .line 106
    new-instance v5, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda1;

    .line 107
    .line 108
    invoke-direct {v5, v2}, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda1;-><init>(I)V

    .line 109
    .line 110
    .line 111
    iput-object v0, v5, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 112
    .line 113
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 114
    .line 115
    .line 116
    invoke-virtual {v3, v5}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V
    :try_end_76
    .catchall {:try_start_48 .. :try_end_76} :catchall_77

    .line 117
    .line 118
    .line 119
    goto :goto_48

    .line 120
    :catchall_77
    move-exception p0

    .line 121
    goto :goto_7f

    .line 122
    :cond_79
    :try_start_79
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_7c} :catch_7d

    .line 123
    .line 124
    .line 125
    return-object v0

    .line 126
    :catch_7d
    move-exception p0

    .line 127
    goto :goto_8a

    .line 128
    :goto_7f
    if-eqz v1, :cond_89

    .line 129
    .line 130
    :try_start_81
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_85

    .line 131
    .line 132
    .line 133
    goto :goto_89

    .line 134
    :catchall_85
    move-exception v1

    .line 135
    :try_start_86
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 136
    .line 137
    .line 138
    :cond_89
    :goto_89
    throw p0
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_8a} :catch_7d

    .line 139
    :goto_8a
    const-string v1, "CompletenessStatsCollector"

    .line 140
    .line 141
    const-string v2, "Failed to log recording method stats"

    .line 142
    .line 143
    invoke-static {v1, v2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 144
    .line 145
    .line 146
    return-object v0
.end method
