.class public final Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;
.super Lcom/android/server/healthconnect/storage/DatabaseHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final UNIQUE_COLUMN_INFO:Ljava/util/List;


# instance fields
.field public mCache:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;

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
    const-string v2, "source_package_name"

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
    sput-object v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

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
    iput-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mCache:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;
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

.method public final declared-synchronized clearData(Lcom/android/server/healthconnect/storage/TransactionManager;)V
    .registers 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 3
    .line 4
    .line 5
    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_e

    .line 6
    if-nez v0, :cond_9

    .line 7
    .line 8
    monitor-exit p0

    .line 9
    return-void

    .line 10
    :cond_9
    :try_start_9
    invoke-super {p0, p1}, Lcom/android/server/healthconnect/storage/DatabaseHelper;->clearData(Lcom/android/server/healthconnect/storage/TransactionManager;)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_e

    .line 11
    .line 12
    .line 13
    monitor-exit p0

    .line 14
    return-void

    .line 15
    :catchall_e
    move-exception p1

    .line 16
    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    .line 17
    throw p1
.end method

.method public final declared-synchronized getDeviceDataProviderMetadataId(Ljava/lang/String;)J
    .registers 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;

    .line 3
    .line 4
    invoke-direct {v0, p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;-><init>(Ljava/lang/String;)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->getDeviceDataProviderMetadataIdMap()Ljava/util/HashMap;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    const-wide/16 v1, -0x1

    .line 12
    .line 13
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    check-cast p1, Ljava/lang/Long;

    .line 22
    .line 23
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 24
    .line 25
    .line 26
    move-result-wide v0
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1c

    .line 27
    monitor-exit p0

    .line 28
    return-wide v0

    .line 29
    :catchall_1c
    move-exception p1

    .line 30
    :try_start_1d
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    .line 31
    throw p1
.end method

.method public declared-synchronized getDeviceDataProviderMetadataIdMap()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mCache:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;

    .line 3
    .line 4
    if-nez v0, :cond_10

    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->populateCache(Lcom/android/server/healthconnect/storage/TransactionManager;)Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    iput-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mCache:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;

    .line 13
    .line 14
    goto :goto_10

    .line 15
    :catchall_e
    move-exception v0

    .line 16
    goto :goto_16

    .line 17
    :cond_10
    :goto_10
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mCache:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;

    .line 18
    .line 19
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;->metadataToId:Ljava/util/HashMap;
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_e

    .line 20
    .line 21
    monitor-exit p0

    .line 22
    return-object v0

    .line 23
    :goto_16
    :try_start_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_e

    .line 24
    throw v0
.end method

.method public declared-synchronized getIdDeviceDataProviderMetadataMap()Ljava/util/HashMap;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;",
            ">;"
        }
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mCache:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;

    .line 3
    .line 4
    if-nez v0, :cond_10

    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->populateCache(Lcom/android/server/healthconnect/storage/TransactionManager;)Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    iput-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mCache:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;

    .line 13
    .line 14
    goto :goto_10

    .line 15
    :catchall_e
    move-exception v0

    .line 16
    goto :goto_16

    .line 17
    :cond_10
    :goto_10
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mCache:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;

    .line 18
    .line 19
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;->idToMetadata:Ljava/util/HashMap;
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_e

    .line 20
    .line 21
    monitor-exit p0

    .line 22
    return-object v0

    .line 23
    :goto_16
    :try_start_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_e

    .line 24
    throw v0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "device_data_provider_metadata_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final declared-synchronized insertIfNotPresent(Ljava/lang/String;)V
    .registers 8

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;

    .line 3
    .line 4
    invoke-direct {v0, p1}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;-><init>(Ljava/lang/String;)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->getDeviceDataProviderMetadataIdMap()Ljava/util/HashMap;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result p1
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_47

    .line 15
    if-eqz p1, :cond_12

    .line 16
    .line 17
    monitor-exit p0

    .line 18
    return-void

    .line 19
    :cond_12
    :try_start_12
    iget-object p1, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 20
    .line 21
    new-instance v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 22
    .line 23
    const-string v2, "device_data_provider_metadata_table"

    .line 24
    .line 25
    new-instance v3, Landroid/content/ContentValues;

    .line 26
    .line 27
    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 28
    .line 29
    .line 30
    const-string v4, "source_package_name"

    .line 31
    .line 32
    invoke-static {v0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;->-$$Nest$fgetsourcePackageName(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    sget-object v4, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 40
    .line 41
    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p1, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 45
    .line 46
    .line 47
    move-result-wide v1

    .line 48
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->getIdDeviceDataProviderMetadataMap()Ljava/util/HashMap;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->getDeviceDataProviderMetadataIdMap()Ljava/util/HashMap;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_45
    .catchall {:try_start_12 .. :try_end_45} :catchall_47

    .line 68
    .line 69
    .line 70
    monitor-exit p0

    .line 71
    return-void

    .line 72
    :catchall_47
    move-exception p1

    .line 73
    :try_start_48
    monitor-exit p0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    .line 74
    throw p1
.end method

.method public final declared-synchronized populateCache(Lcom/android/server/healthconnect/storage/TransactionManager;)Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;
    .registers 8

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mCache:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_62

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
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    .line 14
    .line 15
    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 16
    .line 17
    .line 18
    new-instance v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 19
    .line 20
    const-string v3, "device_data_provider_metadata_table"

    .line 21
    .line 22
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p1, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 26
    .line 27
    .line 28
    move-result-object p1
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_62

    .line 29
    :goto_1c
    :try_start_1c
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-eqz v2, :cond_4c

    .line 34
    .line 35
    const-string v2, "row_id"

    .line 36
    .line 37
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    .line 42
    .line 43
    .line 44
    move-result-wide v2

    .line 45
    const-string v4, "source_package_name"

    .line 46
    .line 47
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    new-instance v5, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;

    .line 56
    .line 57
    invoke-direct {v5, v4}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$DeviceDataProviderMetadata;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    invoke-virtual {v0, v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    invoke-virtual {v1, v5, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_49
    .catchall {:try_start_1c .. :try_end_49} :catchall_4a

    .line 72
    .line 73
    .line 74
    goto :goto_1c

    .line 75
    :catchall_4a
    move-exception v0

    .line 76
    goto :goto_64

    .line 77
    :cond_4c
    :try_start_4c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 78
    .line 79
    .line 80
    new-instance p1, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;

    .line 81
    .line 82
    new-instance v2, Ljava/util/HashMap;

    .line 83
    .line 84
    invoke-direct {v2, v0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 85
    .line 86
    .line 87
    new-instance v0, Ljava/util/HashMap;

    .line 88
    .line 89
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 90
    .line 91
    .line 92
    invoke-direct {p1, v2, v0}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;-><init>(Ljava/util/HashMap;Ljava/util/HashMap;)V

    .line 93
    .line 94
    .line 95
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mCache:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper$MetadataCache;
    :try_end_60
    .catchall {:try_start_4c .. :try_end_60} :catchall_62

    .line 96
    .line 97
    monitor-exit p0

    .line 98
    return-object p1

    .line 99
    :catchall_62
    move-exception p1

    .line 100
    goto :goto_6f

    .line 101
    :goto_64
    if-eqz p1, :cond_6e

    .line 102
    .line 103
    :try_start_66
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_6a

    .line 104
    .line 105
    .line 106
    goto :goto_6e

    .line 107
    :catchall_6a
    move-exception p1

    .line 108
    :try_start_6b
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 109
    .line 110
    .line 111
    :cond_6e
    :goto_6e
    throw v0

    .line 112
    :goto_6f
    monitor-exit p0
    :try_end_70
    .catchall {:try_start_6b .. :try_end_70} :catchall_62

    .line 113
    throw p1
.end method
