.class public final Lcom/android/server/healthconnect/storage/TransactionManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public volatile mHealthConnectDatabase:Lcom/android/server/healthconnect/storage/HealthConnectDatabase;


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/storage/HealthConnectDatabase;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/TransactionManager;->mHealthConnectDatabase:Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 5
    .line 6
    return-void
.end method

.method public static count(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)I
    .registers 4

    .line 1
    const-string v0, "Bad count SQL:"

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {p1, v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-virtual {p0, p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    :try_start_c
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_1d

    .line 18
    .line 19
    const/4 p1, 0x0

    .line 20
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    .line 21
    .line 22
    .line 23
    move-result p1
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_1b

    .line 24
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 25
    .line 26
    .line 27
    return p1

    .line 28
    :catchall_1b
    move-exception p1

    .line 29
    goto :goto_27

    .line 30
    :cond_1d
    :try_start_1d
    new-instance v1, Ljava/lang/RuntimeException;

    .line 31
    .line 32
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    invoke-direct {v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    throw v1
    :try_end_27
    .catchall {:try_start_1d .. :try_end_27} :catchall_1b

    .line 40
    :goto_27
    if-eqz p0, :cond_31

    .line 41
    .line 42
    :try_start_29
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    .line 43
    .line 44
    .line 45
    goto :goto_31

    .line 46
    :catchall_2d
    move-exception p0

    .line 47
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 48
    .line 49
    .line 50
    :cond_31
    :goto_31
    throw p1
.end method

.method public static insertChildTableRequests(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;JLandroid/database/sqlite/SQLiteDatabase;)V
    .registers 8

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_23

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 18
    .line 19
    iget-object v1, v0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mTable:Ljava/lang/String;

    .line 20
    .line 21
    iput-wide p1, v0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mRowId:J

    .line 22
    .line 23
    invoke-virtual {v0}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getContentValues()Landroid/content/ContentValues;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    const/4 v3, 0x0

    .line 28
    invoke-virtual {p3, v1, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 29
    .line 30
    .line 31
    move-result-wide v1

    .line 32
    invoke-static {v0, v1, v2, p3}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertChildTableRequests(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;JLandroid/database/sqlite/SQLiteDatabase;)V

    .line 33
    .line 34
    .line 35
    goto :goto_6

    .line 36
    :cond_23
    return-void
.end method

.method public static insertOrIgnoreOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J
    .registers 6

    .line 1
    iget-object v0, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mTable:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getContentValues()Landroid/content/ContentValues;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const/4 v2, 0x4

    .line 8
    const/4 v3, 0x0

    .line 9
    invoke-virtual {p0, v0, v3, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 10
    .line 11
    .line 12
    move-result-wide v0

    .line 13
    const-wide/16 v2, -0x1

    .line 14
    .line 15
    cmp-long v2, v0, v2

    .line 16
    .line 17
    if-eqz v2, :cond_2b

    .line 18
    .line 19
    invoke-static {p1, v0, v1, p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertChildTableRequests(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;JLandroid/database/sqlite/SQLiteDatabase;)V

    .line 20
    .line 21
    .line 22
    iget-object p1, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mPostUpsertCommands:Ljava/util/List;

    .line 23
    .line 24
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    if-eqz v2, :cond_2b

    .line 33
    .line 34
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    check-cast v2, Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {p0, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    goto :goto_1b

    .line 44
    :cond_2b
    return-wide v0
.end method

.method public static insertOrReplaceOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)V
    .registers 6

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_1
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mUniqueColumns:Ljava/util/List;

    .line 3
    .line 4
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    if-eqz v1, :cond_30

    .line 9
    .line 10
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mTable:Ljava/lang/String;

    .line 11
    .line 12
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getContentValues()Landroid/content/ContentValues;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    const/4 v3, 0x3

    .line 17
    invoke-virtual {p0, v1, v0, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 18
    .line 19
    .line 20
    move-result-wide v1

    .line 21
    invoke-static {p1, v1, v2, p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertChildTableRequests(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;JLandroid/database/sqlite/SQLiteDatabase;)V

    .line 22
    .line 23
    .line 24
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mPostUpsertCommands:Ljava/util/List;

    .line 25
    .line 26
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    if-eqz v2, :cond_2f

    .line 35
    .line 36
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    check-cast v2, Ljava/lang/String;

    .line 41
    .line 42
    invoke-virtual {p0, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    goto :goto_1d

    .line 46
    :catch_2d
    move-exception v1

    .line 47
    goto :goto_38

    .line 48
    :cond_2f
    return-void

    .line 49
    :cond_30
    new-instance v1, Ljava/lang/RuntimeException;

    .line 50
    .line 51
    const-string v2, "insertOrReplaceRecord should only be called with unique columns set"

    .line 52
    .line 53
    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    throw v1
    :try_end_38
    .catch Landroid/database/sqlite/SQLiteConstraintException; {:try_start_1 .. :try_end_38} :catch_2d

    .line 57
    :goto_38
    new-instance v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 58
    .line 59
    iget-object v3, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mTable:Ljava/lang/String;

    .line 60
    .line 61
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getReadWhereClauses()Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    iput-object v3, v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 69
    .line 70
    const/4 v3, 0x0

    .line 71
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    invoke-virtual {p0, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    :try_start_4e
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 80
    .line 81
    .line 82
    move-result v2

    .line 83
    if-eqz v2, :cond_72

    .line 84
    .line 85
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mRequiresUpdate:Lcom/android/server/healthconnect/storage/request/UpsertTableRequest$IRequiresUpdate;

    .line 86
    .line 87
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getContentValues()Landroid/content/ContentValues;

    .line 88
    .line 89
    .line 90
    move-result-object v2

    .line 91
    invoke-interface {v1, v0, v2}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest$IRequiresUpdate;->requiresUpdate(Landroid/database/Cursor;Landroid/content/ContentValues;)Z

    .line 92
    .line 93
    .line 94
    move-result v1
    :try_end_5e
    .catchall {:try_start_4e .. :try_end_5e} :catchall_64

    .line 95
    if-eqz v1, :cond_6e

    .line 96
    .line 97
    :try_start_60
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->update(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)V
    :try_end_63
    .catch Ljava/lang/IllegalArgumentException; {:try_start_60 .. :try_end_63} :catch_66
    .catchall {:try_start_60 .. :try_end_63} :catchall_64

    .line 98
    .line 99
    .line 100
    goto :goto_6e

    .line 101
    :catchall_64
    move-exception p0

    .line 102
    goto :goto_7b

    .line 103
    :catch_66
    move-exception p0

    .line 104
    :try_start_67
    const-string p1, "HealthConnectTransactionMan"

    .line 105
    .line 106
    const-string v1, "Unexpected exception when trying to update"

    .line 107
    .line 108
    invoke-static {p1, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6e
    .catchall {:try_start_67 .. :try_end_6e} :catchall_64

    .line 109
    .line 110
    .line 111
    :cond_6e
    :goto_6e
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 112
    .line 113
    .line 114
    return-void

    .line 115
    :cond_72
    :try_start_72
    new-instance p0, Landroid/health/connect/HealthConnectException;

    .line 116
    .line 117
    const-string p1, "Conflict found, but couldn\'t read the entry."

    .line 118
    .line 119
    const/4 v2, 0x2

    .line 120
    invoke-direct {p0, v2, p1, v1}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 121
    .line 122
    .line 123
    throw p0
    :try_end_7b
    .catchall {:try_start_72 .. :try_end_7b} :catchall_64

    .line 124
    :goto_7b
    if-eqz v0, :cond_85

    .line 125
    .line 126
    :try_start_7d
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_80
    .catchall {:try_start_7d .. :try_end_80} :catchall_81

    .line 127
    .line 128
    .line 129
    goto :goto_85

    .line 130
    :catchall_81
    move-exception p1

    .line 131
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 132
    .line 133
    .line 134
    :cond_85
    :goto_85
    throw p0
.end method

.method public static insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J
    .registers 5

    .line 1
    iget-object v0, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mTable:Ljava/lang/String;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getContentValues()Landroid/content/ContentValues;

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    invoke-virtual {p0, v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 9
    .line 10
    .line 11
    move-result-wide v0

    .line 12
    invoke-static {p1, v0, v1, p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertChildTableRequests(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;JLandroid/database/sqlite/SQLiteDatabase;)V

    .line 13
    .line 14
    .line 15
    iget-object p1, p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mPostUpsertCommands:Ljava/util/List;

    .line 16
    .line 17
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_24

    .line 26
    .line 27
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    check-cast v2, Ljava/lang/String;

    .line 32
    .line 33
    invoke-virtual {p0, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    goto :goto_14

    .line 37
    :cond_24
    return-wide v0
.end method

.method public static update(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)V
    .registers 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    sget-object v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 6
    .line 7
    const-string v3, "row_id"

    .line 8
    .line 9
    const-string v4, "No record found for the following input : "

    .line 10
    .line 11
    const/4 v5, 0x0

    .line 12
    const/4 v6, 0x0

    .line 13
    :try_start_c
    iget-object v7, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mTable:Ljava/lang/String;

    .line 14
    .line 15
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getContentValues()Landroid/content/ContentValues;

    .line 16
    .line 17
    .line 18
    move-result-object v8

    .line 19
    iget-object v9, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mWhereClausesForUpdate:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 20
    .line 21
    if-nez v9, :cond_1a

    .line 22
    .line 23
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getReadWhereClauses()Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 24
    .line 25
    .line 26
    move-result-object v9

    .line 27
    :cond_1a
    invoke-virtual {v9, v6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->get(Z)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v9

    .line 31
    invoke-virtual {v0, v7, v8, v9, v5}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 32
    .line 33
    .line 34
    move-result v7

    .line 35
    int-to-long v7, v7

    .line 36
    const-wide/16 v9, 0x0

    .line 37
    .line 38
    cmp-long v7, v7, v9

    .line 39
    .line 40
    if-eqz v7, :cond_f4

    .line 41
    .line 42
    iget-object v4, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mPostUpsertCommands:Ljava/util/List;

    .line 43
    .line 44
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 45
    .line 46
    .line 47
    move-result-object v4

    .line 48
    :goto_2f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 49
    .line 50
    .line 51
    move-result v7

    .line 52
    if-eqz v7, :cond_3f

    .line 53
    .line 54
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v7

    .line 58
    check-cast v7, Ljava/lang/String;

    .line 59
    .line 60
    invoke-virtual {v0, v7}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_3e
    .catch Landroid/database/sqlite/SQLiteConstraintException; {:try_start_c .. :try_end_3e} :catch_126

    .line 61
    .line 62
    .line 63
    goto :goto_2f

    .line 64
    :cond_3f
    iget-object v4, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mChildTableAndColumnPairsToDelete:Ljava/util/List;

    .line 65
    .line 66
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 67
    .line 68
    .line 69
    move-result v4

    .line 70
    if-eqz v4, :cond_48

    .line 71
    .line 72
    return-void

    .line 73
    :cond_48
    new-instance v4, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 74
    .line 75
    iget-object v7, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mTable:Ljava/lang/String;

    .line 76
    .line 77
    invoke-direct {v4, v7}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    iget-object v7, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mWhereClausesForUpdate:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 81
    .line 82
    if-nez v7, :cond_57

    .line 83
    .line 84
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getReadWhereClauses()Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 85
    .line 86
    .line 87
    move-result-object v7

    .line 88
    :cond_57
    iput-object v7, v4, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 89
    .line 90
    invoke-virtual {v4, v6}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v4

    .line 94
    invoke-virtual {v0, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 95
    .line 96
    .line 97
    move-result-object v4

    .line 98
    :try_start_61
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    .line 99
    .line 100
    .line 101
    move-result v5

    .line 102
    if-eqz v5, :cond_e0

    .line 103
    .line 104
    invoke-interface {v4, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 105
    .line 106
    .line 107
    move-result v5

    .line 108
    const/4 v6, -0x1

    .line 109
    if-eq v5, v6, :cond_d8

    .line 110
    .line 111
    invoke-interface {v4, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 112
    .line 113
    .line 114
    move-result v3

    .line 115
    invoke-interface {v4, v3}, Landroid/database/Cursor;->getLong(I)J

    .line 116
    .line 117
    .line 118
    move-result-wide v5

    .line 119
    iget-object v3, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mChildTableAndColumnPairsToDelete:Ljava/util/List;

    .line 120
    .line 121
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 122
    .line 123
    .line 124
    move-result-object v3

    .line 125
    :goto_7c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 126
    .line 127
    .line 128
    move-result v7

    .line 129
    if-eqz v7, :cond_ce

    .line 130
    .line 131
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object v7

    .line 135
    check-cast v7, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;

    .line 136
    .line 137
    iget-object v8, v7, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;->mTableName:Ljava/lang/String;

    .line 138
    .line 139
    new-instance v9, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 140
    .line 141
    invoke-direct {v9, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 142
    .line 143
    .line 144
    iget-object v7, v7, Lcom/android/server/healthconnect/storage/utils/TableColumnPair;->mColumnName:Ljava/lang/String;

    .line 145
    .line 146
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v10

    .line 150
    invoke-static {v10}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getNormalisedString(Ljava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v10

    .line 154
    invoke-static {v10}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 155
    .line 156
    .line 157
    move-result-object v10

    .line 158
    new-instance v11, Ljava/lang/StringBuilder;

    .line 159
    .line 160
    const-string v12, "DELETE FROM "

    .line 161
    .line 162
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 163
    .line 164
    .line 165
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    .line 167
    .line 168
    new-instance v13, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 169
    .line 170
    invoke-direct {v13, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 171
    .line 172
    .line 173
    filled-new-array {v9}, [Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 174
    .line 175
    .line 176
    move-result-object v8

    .line 177
    invoke-virtual {v13, v8}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addNestedWhereClauses([Lcom/android/server/healthconnect/storage/utils/WhereClauses;)V

    .line 178
    .line 179
    .line 180
    const/4 v14, 0x0

    .line 181
    const-wide/16 v15, -0x1

    .line 182
    .line 183
    move-wide/from16 v17, v15

    .line 184
    .line 185
    invoke-virtual/range {v13 .. v18}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereBetweenTimeClause(Ljava/lang/String;JJ)V

    .line 186
    .line 187
    .line 188
    invoke-virtual {v13, v7, v10}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClauseWithoutQuotes(Ljava/lang/String;Ljava/util/List;)V

    .line 189
    .line 190
    .line 191
    const/4 v7, 0x1

    .line 192
    invoke-virtual {v13, v7}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->get(Z)Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v7

    .line 196
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    .line 199
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object v7

    .line 203
    invoke-virtual {v0, v7}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    goto :goto_7c

    .line 207
    :cond_ce
    invoke-static {v1, v5, v6, v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertChildTableRequests(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;JLandroid/database/sqlite/SQLiteDatabase;)V
    :try_end_d1
    .catchall {:try_start_61 .. :try_end_d1} :catchall_d5

    .line 208
    .line 209
    .line 210
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 211
    .line 212
    .line 213
    return-void

    .line 214
    :catchall_d5
    move-exception v0

    .line 215
    move-object v1, v0

    .line 216
    goto :goto_e9

    .line 217
    :cond_d8
    :try_start_d8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 218
    .line 219
    const-string v1, "row_id not found when trying to insert child tables"

    .line 220
    .line 221
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 222
    .line 223
    .line 224
    throw v0

    .line 225
    :cond_e0
    new-instance v0, Landroid/health/connect/HealthConnectException;

    .line 226
    .line 227
    const-string v1, "Expected to read an entry for update, but none found"

    .line 228
    .line 229
    const/4 v2, 0x2

    .line 230
    invoke-direct {v0, v2, v1}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 231
    .line 232
    .line 233
    throw v0
    :try_end_e9
    .catchall {:try_start_d8 .. :try_end_e9} :catchall_d5

    .line 234
    :goto_e9
    if-eqz v4, :cond_f3

    .line 235
    .line 236
    :try_start_eb
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_ee
    .catchall {:try_start_eb .. :try_end_ee} :catchall_ef

    .line 237
    .line 238
    .line 239
    goto :goto_f3

    .line 240
    :catchall_ef
    move-exception v0

    .line 241
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 242
    .line 243
    .line 244
    :cond_f3
    :goto_f3
    throw v1

    .line 245
    :cond_f4
    :try_start_f4
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 246
    .line 247
    new-instance v3, Ljava/lang/StringBuilder;

    .line 248
    .line 249
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 250
    .line 251
    .line 252
    new-instance v4, Lcom/android/server/healthconnect/storage/utils/StorageUtils$RecordIdentifierData;

    .line 253
    .line 254
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getContentValues()Landroid/content/ContentValues;

    .line 255
    .line 256
    .line 257
    move-result-object v7

    .line 258
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 259
    .line 260
    .line 261
    const-string v8, "client_record_id"

    .line 262
    .line 263
    invoke-virtual {v7, v8}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    .line 264
    .line 265
    .line 266
    move-result-object v8

    .line 267
    iput-object v8, v4, Lcom/android/server/healthconnect/storage/utils/StorageUtils$RecordIdentifierData;->mClientRecordId:Ljava/lang/String;

    .line 268
    .line 269
    const-string v8, "uuid"

    .line 270
    .line 271
    invoke-virtual {v7, v8}, Landroid/content/ContentValues;->getAsByteArray(Ljava/lang/String;)[B

    .line 272
    .line 273
    .line 274
    move-result-object v7

    .line 275
    invoke-static {v7}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 276
    .line 277
    .line 278
    move-result-object v7

    .line 279
    iput-object v7, v4, Lcom/android/server/healthconnect/storage/utils/StorageUtils$RecordIdentifierData;->mUuid:Ljava/util/UUID;

    .line 280
    .line 281
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 282
    .line 283
    .line 284
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 285
    .line 286
    .line 287
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 288
    .line 289
    .line 290
    move-result-object v3

    .line 291
    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    throw v2
    :try_end_126
    .catch Landroid/database/sqlite/SQLiteConstraintException; {:try_start_f4 .. :try_end_126} :catch_126

    .line 295
    :catch_126
    new-instance v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 296
    .line 297
    iget-object v3, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mTable:Ljava/lang/String;

    .line 298
    .line 299
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 300
    .line 301
    .line 302
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getReadWhereClauses()Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 303
    .line 304
    .line 305
    move-result-object v3

    .line 306
    iput-object v3, v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 307
    .line 308
    invoke-virtual {v2, v6}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    .line 309
    .line 310
    .line 311
    move-result-object v2

    .line 312
    invoke-virtual {v0, v2, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 313
    .line 314
    .line 315
    move-result-object v2

    .line 316
    :try_start_13b
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    .line 317
    .line 318
    .line 319
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 320
    .line 321
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->getContentValues()Landroid/content/ContentValues;

    .line 322
    .line 323
    .line 324
    move-result-object v1

    .line 325
    invoke-static {v2, v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getConflictErrorMessageForRecord(Landroid/database/Cursor;Landroid/content/ContentValues;)Ljava/lang/String;

    .line 326
    .line 327
    .line 328
    move-result-object v1

    .line 329
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 330
    .line 331
    .line 332
    throw v0
    :try_end_14c
    .catchall {:try_start_13b .. :try_end_14c} :catchall_14c

    .line 333
    :catchall_14c
    move-exception v0

    .line 334
    move-object v1, v0

    .line 335
    if-eqz v2, :cond_158

    .line 336
    .line 337
    :try_start_150
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_153
    .catchall {:try_start_150 .. :try_end_153} :catchall_154

    .line 338
    .line 339
    .line 340
    goto :goto_158

    .line 341
    :catchall_154
    move-exception v0

    .line 342
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 343
    .line 344
    .line 345
    :cond_158
    :goto_158
    throw v1
.end method


# virtual methods
.method public final delete(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 6
    .line 7
    .line 8
    :try_start_7
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->getDeleteCommand()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-virtual {p0, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_15

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :catchall_15
    move-exception p1

    .line 23
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 24
    .line 25
    .line 26
    throw p1
.end method

.method public final deleteAll(Ljava/util/List;)V
    .registers 5

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 6
    .line 7
    .line 8
    :try_start_7
    new-instance v1, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 12
    .line 13
    .line 14
    iput-object p0, v1, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 15
    .line 16
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$1:Landroid/database/sqlite/SQLiteDatabase;

    .line 17
    .line 18
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 19
    .line 20
    .line 21
    invoke-interface {p1, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_1e

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :catchall_1e
    move-exception p0

    .line 32
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 33
    .line 34
    .line 35
    throw p0
.end method

.method public final getReadableDb()Landroid/database/sqlite/SQLiteDatabase;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/TransactionManager;->mHealthConnectDatabase:Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_9

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_9
    new-instance p0, Ljava/lang/InternalError;

    .line 11
    .line 12
    const-string v0, "SQLite DB not found"

    .line 13
    .line 14
    invoke-direct {p0, v0}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    throw p0
.end method

.method public final getWritableDb()Landroid/database/sqlite/SQLiteDatabase;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/TransactionManager;->mHealthConnectDatabase:Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_9

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_9
    new-instance p0, Ljava/lang/InternalError;

    .line 11
    .line 12
    const-string v0, "SQLite DB not found"

    .line 13
    .line 14
    invoke-direct {p0, v0}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    throw p0
.end method

.method public final insertOrThrowOnConflict(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J
    .registers 4

    .line 38
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    .line 39
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 40
    :try_start_7
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    move-result-wide v0

    .line 41
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_12

    .line 42
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-wide v0

    :catchall_12
    move-exception p1

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 43
    throw p1
.end method

.method public final queryNumEntries(Ljava/lang/String;)J
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p0, p1}, Landroid/database/DatabaseUtils;->queryNumEntries(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)J

    .line 6
    .line 7
    .line 8
    move-result-wide p0

    .line 9
    return-wide p0
.end method

.method public final read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    const/4 v0, 0x0

    .line 10
    invoke-virtual {p0, p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public final runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;)Ljava/lang/Object;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 6
    .line 7
    .line 8
    :try_start_7
    invoke-interface {p1, p0}, Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;->run(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_12

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 16
    .line 17
    .line 18
    return-object p1

    .line 19
    :catchall_12
    move-exception p1

    .line 20
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 21
    .line 22
    .line 23
    throw p1
.end method

.method public final runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;)V
    .registers 2

    .line 24
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    .line 25
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 26
    :try_start_7
    invoke-interface {p1, p0}, Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;->run(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 27
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_11

    .line 28
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catchall_11
    move-exception p1

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 29
    throw p1
.end method
