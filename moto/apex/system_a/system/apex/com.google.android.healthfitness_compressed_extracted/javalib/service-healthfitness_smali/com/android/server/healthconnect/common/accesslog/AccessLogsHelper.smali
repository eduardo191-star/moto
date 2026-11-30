.class public final Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;
.super Lcom/android/server/healthconnect/storage/DatabaseHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final MAX_ACCESS_LOG_COUNT:I = 0x2710

.field static final MEDICAL_DATA_SOURCE_ACCESSED_COLUMN_NAME:Ljava/lang/String; = "medical_data_source_accessed"

.field static final MEDICAL_RESOURCE_TYPE_COLUMN_NAME:Ljava/lang/String; = "medical_resource_type"


# instance fields
.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mAppOpLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method public static populateCommonColumns(JLjava/util/List;I)Landroid/content/ContentValues;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I)",
            "Landroid/content/ContentValues;"
        }
    .end annotation

    .line 1
    const-wide/16 v0, -0x1

    .line 2
    .line 3
    cmp-long v0, p0, v0

    .line 4
    .line 5
    if-eqz v0, :cond_8

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    goto :goto_9

    .line 9
    :cond_8
    const/4 v0, 0x0

    .line 10
    :goto_9
    const-string v1, "unknown app id"

    .line 11
    .line 12
    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    new-instance v0, Landroid/content/ContentValues;

    .line 16
    .line 17
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 18
    .line 19
    .line 20
    const-string v1, "app_id"

    .line 21
    .line 22
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 27
    .line 28
    .line 29
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-virtual {p0}, Ljava/time/Instant;->toEpochMilli()J

    .line 34
    .line 35
    .line 36
    move-result-wide p0

    .line 37
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    const-string p1, "access_time"

    .line 42
    .line 43
    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 44
    .line 45
    .line 46
    const-string p0, "operation_type"

    .line 47
    .line 48
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 53
    .line 54
    .line 55
    new-instance p0, Ljava/util/HashSet;

    .line 56
    .line 57
    invoke-direct {p0, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 58
    .line 59
    .line 60
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    new-instance p1, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper$$ExternalSyntheticLambda0;

    .line 65
    .line 66
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 67
    .line 68
    .line 69
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    const-string p1, ","

    .line 74
    .line 75
    invoke-static {p1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    check-cast p0, Ljava/lang/String;

    .line 84
    .line 85
    const-string p1, "record_type"

    .line 86
    .line 87
    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    return-object v0
.end method


# virtual methods
.method public final addAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;IZ)V
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    const-wide/16 v1, -0x1

    .line 7
    .line 8
    :try_start_7
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 9
    .line 10
    .line 11
    move-result-object v3

    .line 12
    invoke-virtual {v0, v3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap(Ljava/util/Optional;)Ljava/util/Map;

    .line 13
    .line 14
    .line 15
    move-result-object v4

    .line 16
    invoke-interface {v4, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    check-cast v4, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 21
    .line 22
    if-nez v4, :cond_1e

    .line 23
    .line 24
    invoke-virtual {v0, p2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfo(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    invoke-virtual {v0, v3, p2, v4}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->insertIfNotPresent(Ljava/util/Optional;Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V

    .line 29
    .line 30
    .line 31
    :cond_1e
    invoke-virtual {v4}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 32
    .line 33
    .line 34
    move-result-wide v3
    :try_end_22
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7 .. :try_end_22} :catch_23

    .line 35
    goto :goto_24

    .line 36
    :catch_23
    move-wide v3, v1

    .line 37
    :goto_24
    cmp-long v0, v3, v1

    .line 38
    .line 39
    if-nez v0, :cond_41

    .line 40
    .line 41
    new-instance p0, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string p1, "invalid package name "

    .line 44
    .line 45
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    const-string p1, " used for access log"

    .line 52
    .line 53
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    const-string p1, "AccessLogHelper"

    .line 61
    .line 62
    invoke-static {p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :cond_41
    if-eqz v0, :cond_45

    .line 67
    .line 68
    const/4 p2, 0x1

    .line 69
    goto :goto_46

    .line 70
    :cond_45
    const/4 p2, 0x0

    .line 71
    :goto_46
    const-string v0, "unknown app id"

    .line 72
    .line 73
    invoke-static {p2, v0}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    sget-object p2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 77
    .line 78
    invoke-static {v3, v4, p2, p4}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->populateCommonColumns(JLjava/util/List;I)Landroid/content/ContentValues;

    .line 79
    .line 80
    .line 81
    move-result-object p2

    .line 82
    invoke-interface {p3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 83
    .line 84
    .line 85
    move-result-object p3

    .line 86
    new-instance p4, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper$$ExternalSyntheticLambda0;

    .line 87
    .line 88
    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    .line 89
    .line 90
    .line 91
    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 92
    .line 93
    .line 94
    move-result-object p3

    .line 95
    const-string p4, ","

    .line 96
    .line 97
    invoke-static {p4}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    .line 98
    .line 99
    .line 100
    move-result-object p4

    .line 101
    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object p3

    .line 105
    check-cast p3, Ljava/lang/String;

    .line 106
    .line 107
    const-string p4, "medical_resource_type"

    .line 108
    .line 109
    invoke-virtual {p2, p4, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    const-string p3, "medical_data_source_accessed"

    .line 113
    .line 114
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 115
    .line 116
    .line 117
    move-result-object p4

    .line 118
    invoke-virtual {p2, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 119
    .line 120
    .line 121
    new-instance p3, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 122
    .line 123
    const-string p4, "access_logs_table"

    .line 124
    .line 125
    invoke-direct {p3, p4, p2}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 126
    .line 127
    .line 128
    iget-object p0, p0, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 129
    .line 130
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 131
    .line 132
    .line 133
    invoke-static {p1, p3}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 134
    .line 135
    .line 136
    return-void
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "access_logs_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final queryAccessLogs(Landroid/os/UserHandle;)Ljava/util/List;
    .registers 18

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 4
    .line 5
    invoke-direct {v0}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 6
    .line 7
    .line 8
    const-string v2, "row_id"

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    invoke-virtual {v0, v2, v3}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 12
    .line 13
    .line 14
    new-instance v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 15
    .line 16
    const-string v4, "access_logs_table"

    .line 17
    .line 18
    invoke-direct {v2, v4}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    iput-object v0, v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 22
    .line 23
    const/16 v4, 0x2710

    .line 24
    .line 25
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    iput-object v0, v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 30
    .line 31
    new-instance v5, Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 34
    .line 35
    .line 36
    iget-object v0, v1, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 37
    .line 38
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    :try_start_29
    invoke-interface {v2}, Landroid/database/Cursor;->moveToLast()Z

    .line 43
    .line 44
    .line 45
    move-result v0
    :try_end_2d
    .catchall {:try_start_29 .. :try_end_2d} :catchall_6b

    .line 46
    const-string v6, "AccessLogHelper"

    .line 47
    .line 48
    if-eqz v0, :cond_a8

    .line 49
    .line 50
    :cond_31
    :try_start_31
    iget-object v0, v1, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 51
    .line 52
    const-string v7, "app_id"

    .line 53
    .line 54
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 55
    .line 56
    .line 57
    move-result v7

    .line 58
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getLong(I)J

    .line 59
    .line 60
    .line 61
    move-result-wide v7

    .line 62
    invoke-virtual {v0, v7, v8}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageName(J)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v10
    :try_end_41
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_31 .. :try_end_41} :catch_9c
    .catchall {:try_start_31 .. :try_end_41} :catchall_6b

    .line 66
    :try_start_41
    const-string v0, "record_type"

    .line 67
    .line 68
    invoke-static {v2, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorIntegerList(Landroid/database/Cursor;Ljava/lang/String;)Ljava/util/List;

    .line 69
    .line 70
    .line 71
    move-result-object v11

    .line 72
    const-string v0, "access_time"

    .line 73
    .line 74
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 79
    .line 80
    .line 81
    move-result-wide v12

    .line 82
    const-string v0, "operation_type"

    .line 83
    .line 84
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 85
    .line 86
    .line 87
    move-result v0

    .line 88
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 89
    .line 90
    .line 91
    move-result v14

    .line 92
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    .line 93
    .line 94
    .line 95
    move-result v0

    .line 96
    if-nez v0, :cond_6e

    .line 97
    .line 98
    new-instance v9, Landroid/health/connect/accesslog/AccessLog;

    .line 99
    .line 100
    invoke-direct/range {v9 .. v14}, Landroid/health/connect/accesslog/AccessLog;-><init>(Ljava/lang/String;Ljava/util/List;JI)V

    .line 101
    .line 102
    .line 103
    move-wide v11, v12

    .line 104
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    goto :goto_6f

    .line 108
    :catchall_6b
    move-exception v0

    .line 109
    move-object v1, v0

    .line 110
    goto :goto_ca

    .line 111
    :cond_6e
    move-wide v11, v12

    .line 112
    :goto_6f
    const-string v0, "medical_resource_type"

    .line 113
    .line 114
    invoke-static {v2, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorIntegerList(Landroid/database/Cursor;Ljava/lang/String;)Ljava/util/List;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    const-string v7, "medical_data_source_accessed"

    .line 119
    .line 120
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 121
    .line 122
    .line 123
    move-result v7

    .line 124
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getInt(I)I

    .line 125
    .line 126
    .line 127
    move-result v7

    .line 128
    const/4 v8, 0x1

    .line 129
    if-ne v7, v8, :cond_84

    .line 130
    .line 131
    move v15, v8

    .line 132
    goto :goto_85

    .line 133
    :cond_84
    move v15, v3

    .line 134
    :goto_85
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 135
    .line 136
    .line 137
    move-result v7

    .line 138
    if-eqz v7, :cond_8d

    .line 139
    .line 140
    if-eqz v15, :cond_a2

    .line 141
    .line 142
    :cond_8d
    new-instance v9, Landroid/health/connect/accesslog/AccessLog;

    .line 143
    .line 144
    move v13, v14

    .line 145
    new-instance v14, Ljava/util/HashSet;

    .line 146
    .line 147
    invoke-direct {v14, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 148
    .line 149
    .line 150
    invoke-direct/range {v9 .. v15}, Landroid/health/connect/accesslog/AccessLog;-><init>(Ljava/lang/String;JILjava/util/Set;Z)V

    .line 151
    .line 152
    .line 153
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    .line 155
    .line 156
    goto :goto_a2

    .line 157
    :catch_9c
    move-exception v0

    .line 158
    const-string v7, "Package name not found while query access logs"

    .line 159
    .line 160
    invoke-static {v6, v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 161
    .line 162
    .line 163
    :cond_a2
    :goto_a2
    invoke-interface {v2}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 164
    .line 165
    .line 166
    move-result v0
    :try_end_a6
    .catchall {:try_start_41 .. :try_end_a6} :catchall_6b

    .line 167
    if-nez v0, :cond_31

    .line 168
    .line 169
    :cond_a8
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 173
    .line 174
    .line 175
    move-result v0

    .line 176
    rsub-int v0, v0, 0x2710

    .line 177
    .line 178
    if-lez v0, :cond_be

    .line 179
    .line 180
    iget-object v1, v1, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mAppOpLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;

    .line 181
    .line 182
    move-object/from16 v2, p1

    .line 183
    .line 184
    invoke-virtual {v1, v0, v2}, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->getAccessLogsFromAppOps(ILandroid/os/UserHandle;)Ljava/util/List;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    invoke-interface {v5, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 189
    .line 190
    .line 191
    :cond_be
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 192
    .line 193
    .line 194
    move-result v0

    .line 195
    if-ne v0, v4, :cond_c9

    .line 196
    .line 197
    const-string v0, "Access logs count reaches the max log count."

    .line 198
    .line 199
    invoke-static {v6, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    .line 201
    .line 202
    :cond_c9
    return-object v5

    .line 203
    :goto_ca
    if-eqz v2, :cond_d4

    .line 204
    .line 205
    :try_start_cc
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_cf
    .catchall {:try_start_cc .. :try_end_cf} :catchall_d0

    .line 206
    .line 207
    .line 208
    goto :goto_d4

    .line 209
    :catchall_d0
    move-exception v0

    .line 210
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 211
    .line 212
    .line 213
    :cond_d4
    :goto_d4
    throw v1
.end method

.method public final recordAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;I)V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    const-wide/16 v1, -0x1

    .line 7
    .line 8
    :try_start_7
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 9
    .line 10
    .line 11
    move-result-object v3

    .line 12
    invoke-virtual {v0, v3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap(Ljava/util/Optional;)Ljava/util/Map;

    .line 13
    .line 14
    .line 15
    move-result-object v4

    .line 16
    invoke-interface {v4, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    check-cast v4, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 21
    .line 22
    if-nez v4, :cond_1e

    .line 23
    .line 24
    invoke-virtual {v0, p2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfo(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    invoke-virtual {v0, v3, p2, v4}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->insertIfNotPresent(Ljava/util/Optional;Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V

    .line 29
    .line 30
    .line 31
    :cond_1e
    invoke-virtual {v4}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 32
    .line 33
    .line 34
    move-result-wide v3
    :try_end_22
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7 .. :try_end_22} :catch_23

    .line 35
    goto :goto_24

    .line 36
    :catch_23
    move-wide v3, v1

    .line 37
    :goto_24
    cmp-long v0, v3, v1

    .line 38
    .line 39
    if-nez v0, :cond_41

    .line 40
    .line 41
    new-instance p0, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string p1, "invalid package name "

    .line 44
    .line 45
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    const-string p1, " used for access log"

    .line 52
    .line 53
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    const-string p1, "AccessLogHelper"

    .line 61
    .line 62
    invoke-static {p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :cond_41
    new-instance p2, Ljava/util/HashSet;

    .line 67
    .line 68
    invoke-direct {p2, p3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 69
    .line 70
    .line 71
    const/4 p3, 0x2

    .line 72
    if-ne p4, p3, :cond_68

    .line 73
    .line 74
    iget-object p3, p0, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mAppOpLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;

    .line 75
    .line 76
    iget-object p3, p3, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->mGranularHealthAppOps:Ljava/util/Set;

    .line 77
    .line 78
    invoke-interface {p3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 79
    .line 80
    .line 81
    move-result-object p3

    .line 82
    new-instance v0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper$$ExternalSyntheticLambda3;

    .line 83
    .line 84
    const/4 v1, 0x1

    .line 85
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 86
    .line 87
    .line 88
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 89
    .line 90
    .line 91
    move-result-object p3

    .line 92
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object p3

    .line 100
    check-cast p3, Ljava/util/Set;

    .line 101
    .line 102
    invoke-interface {p2, p3}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 103
    .line 104
    .line 105
    :cond_68
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    .line 106
    .line 107
    .line 108
    move-result p3

    .line 109
    if-eqz p3, :cond_6f

    .line 110
    .line 111
    return-void

    .line 112
    :cond_6f
    invoke-interface {p2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 113
    .line 114
    .line 115
    move-result-object p2

    .line 116
    invoke-interface {p2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 117
    .line 118
    .line 119
    move-result-object p2

    .line 120
    invoke-static {v3, v4, p2, p4}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->populateCommonColumns(JLjava/util/List;I)Landroid/content/ContentValues;

    .line 121
    .line 122
    .line 123
    move-result-object p2

    .line 124
    new-instance p3, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 125
    .line 126
    const-string p4, "access_logs_table"

    .line 127
    .line 128
    invoke-direct {p3, p4, p2}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 129
    .line 130
    .line 131
    iget-object p0, p0, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 132
    .line 133
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 134
    .line 135
    .line 136
    invoke-static {p1, p3}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 137
    .line 138
    .line 139
    return-void
.end method
