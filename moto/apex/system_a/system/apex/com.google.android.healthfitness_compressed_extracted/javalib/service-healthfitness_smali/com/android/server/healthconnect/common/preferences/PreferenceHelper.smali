.class public final Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;
.super Lcom/android/server/healthconnect/storage/DatabaseHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final UNIQUE_COLUMN_INFO:Ljava/util/List;


# instance fields
.field public volatile mPreferences:Ljava/util/concurrent/ConcurrentHashMap;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Landroid/util/Pair;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    const-string v2, "key"

    .line 9
    .line 10
    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sput-object v0, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final declared-synchronized clearCache()V
    .registers 2

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x0

    .line 3
    :try_start_2
    iput-object v0, p0, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mPreferences:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 4
    .line 5
    monitor-exit p0

    .line 6
    return-void

    .line 7
    :catchall_6
    move-exception v0

    .line 8
    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    .line 9
    throw v0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "preference_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getPreference(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mPreferences:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    if-nez v0, :cond_8

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->populatePreferences()Ljava/util/concurrent/ConcurrentHashMap;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :cond_8
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    check-cast p0, Ljava/lang/String;

    .line 14
    .line 15
    return-object p0
.end method

.method public final declared-synchronized insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 3
    .line 4
    new-instance v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 5
    .line 6
    const-string v2, "preference_table"

    .line 7
    .line 8
    new-instance v3, Landroid/content/ContentValues;

    .line 9
    .line 10
    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 11
    .line 12
    .line 13
    const-string v4, "key"

    .line 14
    .line 15
    invoke-virtual {v3, v4, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    const-string v4, "value"

    .line 19
    .line 20
    invoke-virtual {v3, v4, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    sget-object v4, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 24
    .line 25
    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_38

    .line 33
    .line 34
    .line 35
    :try_start_22
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrReplaceOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_3a

    .line 39
    .line 40
    .line 41
    :try_start_28
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 42
    .line 43
    .line 44
    iget-object v0, p0, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mPreferences:Ljava/util/concurrent/ConcurrentHashMap;

    .line 45
    .line 46
    if-nez v0, :cond_33

    .line 47
    .line 48
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->populatePreferences()Ljava/util/concurrent/ConcurrentHashMap;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    :cond_33
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_36
    .catchall {:try_start_28 .. :try_end_36} :catchall_38

    .line 53
    .line 54
    .line 55
    monitor-exit p0

    .line 56
    return-void

    .line 57
    :catchall_38
    move-exception p1

    .line 58
    goto :goto_3f

    .line 59
    :catchall_3a
    move-exception p1

    .line 60
    :try_start_3b
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 61
    .line 62
    .line 63
    throw p1

    .line 64
    :goto_3f
    monitor-exit p0
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_38

    .line 65
    throw p1
.end method

.method public final declared-synchronized populatePreferences()Ljava/util/concurrent/ConcurrentHashMap;
    .registers 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mPreferences:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_40

    .line 3
    .line 4
    if-eqz v0, :cond_7

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-object v0

    .line 8
    :cond_7
    :try_start_7
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 11
    .line 12
    .line 13
    iget-object v1, p0, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 14
    .line 15
    new-instance v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 16
    .line 17
    const-string v3, "preference_table"

    .line 18
    .line 19
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 23
    .line 24
    .line 25
    move-result-object v1
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_40

    .line 26
    :goto_19
    :try_start_19
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    if-eqz v2, :cond_39

    .line 31
    .line 32
    const-string v2, "key"

    .line 33
    .line 34
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    const-string v3, "value"

    .line 43
    .line 44
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_36
    .catchall {:try_start_19 .. :try_end_36} :catchall_37

    .line 53
    .line 54
    .line 55
    goto :goto_19

    .line 56
    :catchall_37
    move-exception v0

    .line 57
    goto :goto_42

    .line 58
    :cond_39
    :try_start_39
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 59
    .line 60
    .line 61
    iput-object v0, p0, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mPreferences:Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_3e
    .catchall {:try_start_39 .. :try_end_3e} :catchall_40

    .line 62
    .line 63
    monitor-exit p0

    .line 64
    return-object v0

    .line 65
    :catchall_40
    move-exception v0

    .line 66
    goto :goto_4d

    .line 67
    :goto_42
    if-eqz v1, :cond_4c

    .line 68
    .line 69
    :try_start_44
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    .line 70
    .line 71
    .line 72
    goto :goto_4c

    .line 73
    :catchall_48
    move-exception v1

    .line 74
    :try_start_49
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 75
    .line 76
    .line 77
    :cond_4c
    :goto_4c
    throw v0

    .line 78
    :goto_4d
    monitor-exit p0
    :try_end_4e
    .catchall {:try_start_49 .. :try_end_4e} :catchall_40

    .line 79
    throw v0
.end method

.method public final declared-synchronized removeKey(Ljava/lang/String;)V
    .registers 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 3
    .line 4
    new-instance v1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 5
    .line 6
    const-string v2, "preference_table"

    .line 7
    .line 8
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const-string v2, "key"

    .line 12
    .line 13
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getNormalisedString(Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    iput-object v3, v1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIds:Ljava/util/List;

    .line 22
    .line 23
    iput-object v2, v1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIdColumnName:Ljava/lang/String;

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->delete(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;)V

    .line 26
    .line 27
    .line 28
    iget-object v0, p0, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mPreferences:Ljava/util/concurrent/ConcurrentHashMap;

    .line 29
    .line 30
    if-nez v0, :cond_23

    .line 31
    .line 32
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->populatePreferences()Ljava/util/concurrent/ConcurrentHashMap;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    :cond_23
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_28

    .line 37
    .line 38
    .line 39
    monitor-exit p0

    .line 40
    return-void

    .line 41
    :catchall_28
    move-exception p1

    .line 42
    :try_start_29
    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    .line 43
    throw p1
.end method
