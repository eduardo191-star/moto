.class public abstract Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# direct methods
.method public static getBackupChangeToken(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;)Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper$BackupChangeToken;
    .registers 6

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 2
    .line 3
    const-string v1, "backup_change_token_table"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 9
    .line 10
    sget-object v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 11
    .line 12
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 13
    .line 14
    .line 15
    const-string v2, "row_id"

    .line 16
    .line 17
    invoke-virtual {v1, v2, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 21
    .line 22
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    :try_start_19
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    if-eqz p1, :cond_51

    .line 31
    .line 32
    new-instance p1, Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper$BackupChangeToken;

    .line 33
    .line 34
    const-string v0, "record_type"

    .line 35
    .line 36
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    const-string v1, "data_table_page_token"

    .line 45
    .line 46
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 51
    .line 52
    .line 53
    move-result-wide v1

    .line 54
    const-string v3, "change_logs_request_token"

    .line 55
    .line 56
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 57
    .line 58
    .line 59
    move-result v3

    .line 60
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 65
    .line 66
    .line 67
    iput v0, p1, Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper$BackupChangeToken;->mRecordType:I

    .line 68
    .line 69
    iput-wide v1, p1, Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper$BackupChangeToken;->mDataTablePageToken:J

    .line 70
    .line 71
    iput-object v3, p1, Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper$BackupChangeToken;->mChangeLogsRequestToken:Ljava/lang/String;

    .line 72
    .line 73
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V
    :try_end_4b
    .catchall {:try_start_19 .. :try_end_4b} :catchall_4f

    .line 74
    .line 75
    .line 76
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 77
    .line 78
    .line 79
    return-object p1

    .line 80
    :catchall_4f
    move-exception p1

    .line 81
    goto :goto_59

    .line 82
    :cond_51
    :try_start_51
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 83
    .line 84
    const-string v0, "Invalid backup change token"

    .line 85
    .line 86
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    throw p1
    :try_end_59
    .catchall {:try_start_51 .. :try_end_59} :catchall_4f

    .line 90
    :goto_59
    if-eqz p0, :cond_63

    .line 91
    .line 92
    :try_start_5b
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_5f

    .line 93
    .line 94
    .line 95
    goto :goto_63

    .line 96
    :catchall_5f
    move-exception p0

    .line 97
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 98
    .line 99
    .line 100
    :cond_63
    :goto_63
    throw p1
.end method

.method public static getBackupChangeTokenRowId(Lcom/android/server/healthconnect/storage/TransactionManager;IJLjava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 1
    new-instance v0, Landroid/content/ContentValues;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "record_type"

    .line 7
    .line 8
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 13
    .line 14
    .line 15
    const-string p1, "data_table_page_token"

    .line 16
    .line 17
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 18
    .line 19
    .line 20
    move-result-object p2

    .line 21
    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 22
    .line 23
    .line 24
    const-string p1, "change_logs_request_token"

    .line 25
    .line 26
    invoke-virtual {v0, p1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    new-instance p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 30
    .line 31
    const-string p2, "backup_change_token_table"

    .line 32
    .line 33
    invoke-direct {p1, p2, v0}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 37
    .line 38
    .line 39
    move-result-wide p0

    .line 40
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    return-object p0
.end method
