.class public abstract Lcom/android/server/healthconnect/storage/DatabaseHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public clearCache()V
    .registers 1

    .line 1
    return-void
.end method

.method public declared-synchronized clearData(Lcom/android/server/healthconnect/storage/TransactionManager;)V
    .registers 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/DatabaseHelper;->getMainTableName()Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1, v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->delete(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/DatabaseHelper;->clearCache()V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 15
    .line 16
    .line 17
    monitor-exit p0

    .line 18
    return-void

    .line 19
    :catchall_12
    move-exception p1

    .line 20
    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    .line 21
    throw p1
.end method

.method public abstract getMainTableName()Ljava/lang/String;
.end method
