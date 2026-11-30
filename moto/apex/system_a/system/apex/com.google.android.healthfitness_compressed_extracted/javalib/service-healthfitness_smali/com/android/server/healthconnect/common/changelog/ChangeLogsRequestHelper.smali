.class public final Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;
.super Lcom/android/server/healthconnect/storage/DatabaseHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final DEFAULT_CHANGE_LOG_RETENTION:Ljava/time/Duration;

.field public static final NEW_CHANGE_LOG_RETENTION:Ljava/time/Duration;

.field public static final TIME_COLUMN_NAME:Ljava/lang/String; = "time"


# instance fields
.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-wide/16 v0, 0x20

    .line 2
    .line 3
    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->DEFAULT_CHANGE_LOG_RETENTION:Ljava/time/Duration;

    .line 8
    .line 9
    const-wide/16 v0, 0x5a

    .line 10
    .line 11
    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    sput-object v0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->NEW_CHANGE_LOG_RETENTION:Ljava/time/Duration;

    .line 16
    .line 17
    return-void
.end method


# virtual methods
.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "change_log_request_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getRequest(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;
    .registers 8

    .line 1
    const-string v0, ","

    .line 2
    .line 3
    invoke-virtual {p2}, Ljava/lang/String;->isBlank()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const-string v2, "Invalid token"

    .line 8
    .line 9
    if-nez v1, :cond_9f

    .line 10
    .line 11
    new-instance v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 12
    .line 13
    const-string v3, "change_log_request_table"

    .line 14
    .line 15
    invoke-direct {v1, v3}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    new-instance v3, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 19
    .line 20
    sget-object v4, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 21
    .line 22
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 23
    .line 24
    .line 25
    const-string v4, "row_id"

    .line 26
    .line 27
    invoke-virtual {v3, v4, p2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    const-string p2, "package_name"

    .line 31
    .line 32
    invoke-virtual {v3, p2, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    iput-object v3, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 36
    .line 37
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 38
    .line 39
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    :try_start_2a
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 44
    .line 45
    .line 46
    move-result p1

    .line 47
    if-eqz p1, :cond_8e

    .line 48
    .line 49
    new-instance p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;

    .line 50
    .line 51
    const-string v1, "packages_to_filter"

    .line 52
    .line 53
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    if-eqz v1, :cond_4e

    .line 62
    .line 63
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    if-eqz v2, :cond_45

    .line 68
    .line 69
    goto :goto_4e

    .line 70
    :cond_45
    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    goto :goto_50

    .line 79
    :cond_4e
    :goto_4e
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 80
    .line 81
    :goto_50
    const-string v1, "record_types"

    .line 82
    .line 83
    invoke-static {p0, v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorIntegerList(Landroid/database/Cursor;Ljava/lang/String;)Ljava/util/List;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    if-eqz v2, :cond_65

    .line 92
    .line 93
    const-string v2, "medical_resource_types"

    .line 94
    .line 95
    invoke-static {p0, v2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorIntegerList(Landroid/database/Cursor;Ljava/lang/String;)Ljava/util/List;

    .line 96
    .line 97
    .line 98
    move-result-object v2

    .line 99
    goto :goto_67

    .line 100
    :catchall_63
    move-exception p1

    .line 101
    goto :goto_94

    .line 102
    :cond_65
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 103
    .line 104
    :goto_67
    invoke-interface {p0, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 105
    .line 106
    .line 107
    move-result p2

    .line 108
    invoke-interface {p0, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object p2

    .line 112
    const-string v3, "row_id_change_logs_table"

    .line 113
    .line 114
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 115
    .line 116
    .line 117
    move-result v3

    .line 118
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getInt(I)I

    .line 119
    .line 120
    .line 121
    move-result v3

    .line 122
    int-to-long v3, v3

    .line 123
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 124
    .line 125
    .line 126
    iput-object v0, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mPackageNamesToFilter:Ljava/util/List;

    .line 127
    .line 128
    iput-object v1, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mRecordTypes:Ljava/util/List;

    .line 129
    .line 130
    iput-object v2, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mMedicalResourceTypes:Ljava/util/List;

    .line 131
    .line 132
    iput-object p2, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mRequestingPackageName:Ljava/lang/String;

    .line 133
    .line 134
    iput-wide v3, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mRowIdChangeLogs:J

    .line 135
    .line 136
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V
    :try_end_8a
    .catchall {:try_start_2a .. :try_end_8a} :catchall_63

    .line 137
    .line 138
    .line 139
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 140
    .line 141
    .line 142
    return-object p1

    .line 143
    :cond_8e
    :try_start_8e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 144
    .line 145
    invoke-direct {p1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    throw p1
    :try_end_94
    .catchall {:try_start_8e .. :try_end_94} :catchall_63

    .line 149
    :goto_94
    if-eqz p0, :cond_9e

    .line 150
    .line 151
    :try_start_96
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_99
    .catchall {:try_start_96 .. :try_end_99} :catchall_9a

    .line 152
    .line 153
    .line 154
    goto :goto_9e

    .line 155
    :catchall_9a
    move-exception p0

    .line 156
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 157
    .line 158
    .line 159
    :cond_9e
    :goto_9e
    throw p1

    .line 160
    :cond_9f
    invoke-static {v2}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    const/4 p0, 0x0

    .line 164
    return-object p0
.end method

.method public final getToken(JLjava/lang/String;Landroid/health/connect/changelog/ChangeLogTokenRequest;)Ljava/lang/String;
    .registers 8

    .line 1
    new-instance v0, Landroid/content/ContentValues;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, ","

    .line 7
    .line 8
    invoke-virtual {p4}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->getPackageNamesToFilter()Ljava/util/Set;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    invoke-static {v1, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    const-string v2, "packages_to_filter"

    .line 17
    .line 18
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p4}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->getRecordTypeIds()Ljava/util/Set;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->flattenIntCollection(Ljava/util/Collection;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    const-string v2, "record_types"

    .line 30
    .line 31
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    const-string v1, "package_name"

    .line 35
    .line 36
    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    const-string p3, "row_id_change_logs_table"

    .line 40
    .line 41
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    invoke-virtual {v0, p3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 46
    .line 47
    .line 48
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-virtual {p1}, Ljava/time/Instant;->toEpochMilli()J

    .line 53
    .line 54
    .line 55
    move-result-wide p1

    .line 56
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    const-string p2, "time"

    .line 61
    .line 62
    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 63
    .line 64
    .line 65
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 66
    .line 67
    .line 68
    move-result p1

    .line 69
    if-eqz p1, :cond_53

    .line 70
    .line 71
    invoke-virtual {p4}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->getMedicalResourceTypes()Ljava/util/Set;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->flattenIntCollection(Ljava/util/Collection;)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    const-string p2, "medical_resource_types"

    .line 80
    .line 81
    invoke-virtual {v0, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    :cond_53
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 85
    .line 86
    new-instance p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 87
    .line 88
    const-string p2, "change_log_request_table"

    .line 89
    .line 90
    invoke-direct {p1, p2, v0}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 94
    .line 95
    .line 96
    move-result-wide p0

    .line 97
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    return-object p0
.end method
