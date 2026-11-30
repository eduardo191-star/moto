.class public final Lcom/android/server/appsearch/UserStorageInfo;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mPackageStorageSizeMap:Ljava/util/Map;

.field public mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

.field public mStorageInfoFile:Ljava/io/File;

.field public mTotalStorageSizeBytes:J


# virtual methods
.method public calculatePackageStorageInfoMap(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;)Ljava/util/Map;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/appsearch/icing/proto/StorageInfoProto;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance p0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->hasDocumentStorageInfo()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_8d

    .line 11
    .line 12
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getDocumentStorageInfo()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNamespaceStorageInfoList()Ljava/util/List;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    new-instance v1, Landroid/util/ArrayMap;

    .line 21
    .line 22
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 23
    .line 24
    .line 25
    const/4 v2, 0x0

    .line 26
    const-wide/16 v3, 0x0

    .line 27
    .line 28
    move v5, v2

    .line 29
    :goto_1c
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 30
    .line 31
    .line 32
    move-result v6

    .line 33
    if-ge v5, v6, :cond_54

    .line 34
    .line 35
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v6

    .line 39
    check-cast v6, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 40
    .line 41
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNamespace()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v7

    .line 45
    invoke-static {v7}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v7

    .line 49
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNumAliveDocuments()I

    .line 50
    .line 51
    .line 52
    move-result v8

    .line 53
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNumExpiredDocuments()I

    .line 54
    .line 55
    .line 56
    move-result v6

    .line 57
    add-int/2addr v6, v8

    .line 58
    int-to-long v8, v6

    .line 59
    add-long/2addr v3, v8

    .line 60
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v8

    .line 64
    invoke-interface {v1, v7, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v8

    .line 68
    check-cast v8, Ljava/lang/Integer;

    .line 69
    .line 70
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 71
    .line 72
    .line 73
    move-result v8

    .line 74
    add-int/2addr v8, v6

    .line 75
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 76
    .line 77
    .line 78
    move-result-object v6

    .line 79
    invoke-virtual {v1, v7, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    add-int/lit8 v5, v5, 0x1

    .line 83
    .line 84
    goto :goto_1c

    .line 85
    :cond_54
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getTotalStorageSize()J

    .line 86
    .line 87
    .line 88
    move-result-wide v5

    .line 89
    invoke-virtual {v1}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    :goto_60
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 98
    .line 99
    .line 100
    move-result v0

    .line 101
    if-eqz v0, :cond_8d

    .line 102
    .line 103
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    check-cast v0, Ljava/util/Map$Entry;

    .line 108
    .line 109
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v1

    .line 113
    check-cast v1, Ljava/lang/String;

    .line 114
    .line 115
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    check-cast v0, Ljava/lang/Integer;

    .line 120
    .line 121
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 122
    .line 123
    .line 124
    move-result v0

    .line 125
    int-to-double v7, v0

    .line 126
    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    .line 127
    .line 128
    mul-double/2addr v7, v9

    .line 129
    long-to-double v9, v3

    .line 130
    div-double/2addr v7, v9

    .line 131
    long-to-double v9, v5

    .line 132
    mul-double/2addr v7, v9

    .line 133
    double-to-long v7, v7

    .line 134
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    invoke-virtual {p0, v1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    goto :goto_60

    .line 142
    :cond_8d
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 143
    .line 144
    .line 145
    move-result-object p0

    .line 146
    return-object p0
.end method

.method public final dropStorageInfoCache()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 10
    .line 11
    .line 12
    const-wide/16 v0, 0x0

    .line 13
    .line 14
    :try_start_d
    iput-wide v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mTotalStorageSizeBytes:J

    .line 15
    .line 16
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 17
    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mPackageStorageSizeMap:Ljava/util/Map;
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_1f

    .line 19
    .line 20
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 21
    .line 22
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 23
    .line 24
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :catchall_1f
    move-exception v0

    .line 33
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 34
    .line 35
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 42
    .line 43
    .line 44
    throw v0
.end method

.method public final getSizeBytesForPackage(Ljava/lang/String;)J
    .registers 5

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 5
    .line 6
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 13
    .line 14
    .line 15
    :try_start_e
    iget-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mPackageStorageSizeMap:Ljava/util/Map;

    .line 16
    .line 17
    const-wide/16 v1, 0x0

    .line 18
    .line 19
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    check-cast p1, Ljava/lang/Long;

    .line 28
    .line 29
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 30
    .line 31
    .line 32
    move-result-wide v0
    :try_end_20
    .catchall {:try_start_e .. :try_end_20} :catchall_2c

    .line 33
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 34
    .line 35
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 42
    .line 43
    .line 44
    return-wide v0

    .line 45
    :catchall_2c
    move-exception p1

    .line 46
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 47
    .line 48
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 49
    .line 50
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 55
    .line 56
    .line 57
    throw p1
.end method

.method public final getTotalSizeBytes()J
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 10
    .line 11
    .line 12
    :try_start_b
    iget-wide v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mTotalStorageSizeBytes:J
    :try_end_d
    .catchall {:try_start_b .. :try_end_d} :catchall_19

    .line 13
    .line 14
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 15
    .line 16
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 23
    .line 24
    .line 25
    return-wide v0

    .line 26
    :catchall_19
    move-exception v0

    .line 27
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 28
    .line 29
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 30
    .line 31
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 36
    .line 37
    .line 38
    throw v0
.end method

.method public final isCacheEmpty()Z
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 10
    .line 11
    .line 12
    :try_start_b
    iget-wide v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mTotalStorageSizeBytes:J

    .line 13
    .line 14
    const-wide/16 v2, 0x0

    .line 15
    .line 16
    cmp-long v0, v0, v2

    .line 17
    .line 18
    if-nez v0, :cond_1f

    .line 19
    .line 20
    iget-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mPackageStorageSizeMap:Ljava/util/Map;

    .line 21
    .line 22
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 23
    .line 24
    .line 25
    move-result v0
    :try_end_19
    .catchall {:try_start_b .. :try_end_19} :catchall_1d

    .line 26
    if-eqz v0, :cond_1f

    .line 27
    .line 28
    const/4 v0, 0x1

    .line 29
    goto :goto_20

    .line 30
    :catchall_1d
    move-exception v0

    .line 31
    goto :goto_2c

    .line 32
    :cond_1f
    const/4 v0, 0x0

    .line 33
    :goto_20
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 34
    .line 35
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 42
    .line 43
    .line 44
    return v0

    .line 45
    :goto_2c
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 46
    .line 47
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 48
    .line 49
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 54
    .line 55
    .line 56
    throw v0
.end method

.method public readStorageInfoFromFile()V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mStorageInfoFile:Ljava/io/File;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_c

    .line 8
    .line 9
    invoke-virtual {p0}, Lcom/android/server/appsearch/UserStorageInfo;->dropStorageInfoCache()V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_c
    iget-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 14
    .line 15
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 22
    .line 23
    .line 24
    :try_start_17
    new-instance v0, Ljava/io/FileInputStream;

    .line 25
    .line 26
    iget-object v1, p0, Lcom/android/server/appsearch/UserStorageInfo;->mStorageInfoFile:Ljava/io/File;

    .line 27
    .line 28
    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1e} :catch_3f
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_1e} :catch_3f
    .catchall {:try_start_17 .. :try_end_1e} :catchall_3d

    .line 29
    .line 30
    .line 31
    :try_start_1e
    invoke-static {v0}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->parseFrom(Ljava/io/InputStream;)Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getTotalStorageSize()J

    .line 36
    .line 37
    .line 38
    move-result-wide v2

    .line 39
    iput-wide v2, p0, Lcom/android/server/appsearch/UserStorageInfo;->mTotalStorageSizeBytes:J

    .line 40
    .line 41
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/UserStorageInfo;->calculatePackageStorageInfoMap(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;)Ljava/util/Map;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    iput-object v1, p0, Lcom/android/server/appsearch/UserStorageInfo;->mPackageStorageSizeMap:Ljava/util/Map;
    :try_end_2e
    .catchall {:try_start_1e .. :try_end_2e} :catchall_41

    .line 46
    .line 47
    :try_start_2e
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_3f
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_31} :catch_3f
    .catchall {:try_start_2e .. :try_end_31} :catchall_3d

    .line 48
    .line 49
    .line 50
    :goto_31
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 51
    .line 52
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 53
    .line 54
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    :catchall_3d
    move-exception v0

    .line 63
    goto :goto_5e

    .line 64
    :catch_3f
    move-exception v0

    .line 65
    goto :goto_4b

    .line 66
    :catchall_41
    move-exception v1

    .line 67
    :try_start_42
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    .line 68
    .line 69
    .line 70
    goto :goto_4a

    .line 71
    :catchall_46
    move-exception v0

    .line 72
    :try_start_47
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 73
    .line 74
    .line 75
    :goto_4a
    throw v1
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_4b} :catch_3f
    .catch Ljava/lang/RuntimeException; {:try_start_47 .. :try_end_4b} :catch_3f
    .catchall {:try_start_47 .. :try_end_4b} :catchall_3d

    .line 76
    :goto_4b
    :try_start_4b
    const-string v1, "AppSearchUserStorage"

    .line 77
    .line 78
    const-string v2, "Failed to read storage info from file"

    .line 79
    .line 80
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    .line 82
    .line 83
    const-wide/16 v1, 0x0

    .line 84
    .line 85
    iput-wide v1, p0, Lcom/android/server/appsearch/UserStorageInfo;->mTotalStorageSizeBytes:J

    .line 86
    .line 87
    sget-object v1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 88
    .line 89
    iput-object v1, p0, Lcom/android/server/appsearch/UserStorageInfo;->mPackageStorageSizeMap:Ljava/util/Map;

    .line 90
    .line 91
    invoke-static {v0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V
    :try_end_5d
    .catchall {:try_start_4b .. :try_end_5d} :catchall_3d

    .line 92
    .line 93
    .line 94
    goto :goto_31

    .line 95
    :goto_5e
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 96
    .line 97
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 98
    .line 99
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 104
    .line 105
    .line 106
    throw v0
.end method

.method public final updateFileLocked(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;)V
    .registers 3

    .line 1
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mStorageInfoFile:Ljava/io/File;

    .line 4
    .line 5
    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_7} :catch_18
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_7} :catch_18

    .line 6
    .line 7
    .line 8
    :try_start_7
    invoke-virtual {p1, v0}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->writeTo(Ljava/io/OutputStream;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_e

    .line 9
    .line 10
    .line 11
    :try_start_a
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_d} :catch_18
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_d} :catch_18

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :catchall_e
    move-exception p0

    .line 16
    :try_start_f
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_13

    .line 17
    .line 18
    .line 19
    goto :goto_17

    .line 20
    :catchall_13
    move-exception p1

    .line 21
    :try_start_14
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 22
    .line 23
    .line 24
    :goto_17
    throw p0
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_18} :catch_18
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_18} :catch_18

    .line 25
    :catch_18
    move-exception p0

    .line 26
    const-string p1, "AppSearchUserStorage"

    .line 27
    .line 28
    const-string v0, "Failed to dump storage info into file"

    .line 29
    .line 30
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 31
    .line 32
    .line 33
    invoke-static {p0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public final updateStorageInfoCache(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;)V
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 5
    .line 6
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 13
    .line 14
    .line 15
    :try_start_e
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getTotalStorageSize()J

    .line 16
    .line 17
    .line 18
    move-result-wide v0

    .line 19
    iput-wide v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mTotalStorageSizeBytes:J

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/UserStorageInfo;->calculatePackageStorageInfoMap(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;)Ljava/util/Map;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    iput-object p1, p0, Lcom/android/server/appsearch/UserStorageInfo;->mPackageStorageSizeMap:Ljava/util/Map;
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_26

    .line 26
    .line 27
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 28
    .line 29
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 30
    .line 31
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :catchall_26
    move-exception p1

    .line 40
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 41
    .line 42
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 43
    .line 44
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 49
    .line 50
    .line 51
    throw p1
.end method

.method public final updateStorageInfoFile(Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 10
    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    :try_start_c
    invoke-virtual {p1, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getRawStorageInfoProto(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getTotalStorageSize()J

    .line 18
    .line 19
    .line 20
    move-result-wide v0

    .line 21
    iput-wide v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mTotalStorageSizeBytes:J

    .line 22
    .line 23
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/UserStorageInfo;->calculatePackageStorageInfoMap(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;)Ljava/util/Map;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    iput-object v0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mPackageStorageSizeMap:Ljava/util/Map;

    .line 28
    .line 29
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/UserStorageInfo;->updateFileLocked(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;)V
    :try_end_1f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_c .. :try_end_1f} :catch_2d
    .catchall {:try_start_c .. :try_end_1f} :catchall_2b

    .line 30
    .line 31
    .line 32
    :goto_1f
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 33
    .line 34
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 35
    .line 36
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :catchall_2b
    move-exception p1

    .line 45
    goto :goto_39

    .line 46
    :catch_2d
    move-exception p1

    .line 47
    :try_start_2e
    const-string v0, "AppSearchUserStorage"

    .line 48
    .line 49
    const-string v1, "Failed to get native storage info"

    .line 50
    .line 51
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 52
    .line 53
    .line 54
    invoke-static {p1}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V
    :try_end_38
    .catchall {:try_start_2e .. :try_end_38} :catchall_2b

    .line 55
    .line 56
    .line 57
    goto :goto_1f

    .line 58
    :goto_39
    iget-object p0, p0, Lcom/android/server/appsearch/UserStorageInfo;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 59
    .line 60
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 61
    .line 62
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 67
    .line 68
    .line 69
    throw p1
.end method
