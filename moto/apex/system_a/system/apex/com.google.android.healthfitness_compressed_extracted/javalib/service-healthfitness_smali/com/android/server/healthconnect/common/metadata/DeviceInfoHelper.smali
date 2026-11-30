.class public final Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;
.super Lcom/android/server/healthconnect/storage/DatabaseHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public volatile mDeviceInfoCache:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# virtual methods
.method public final declared-synchronized clearCache()V
    .registers 2

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x0

    .line 3
    :try_start_2
    iput-object v0, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mDeviceInfoCache:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;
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

.method public getIdDeviceInfoMap()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mDeviceInfoCache:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 2
    .line 3
    if-nez v0, :cond_8

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->populateDeviceInfoCache()Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :cond_8
    iget-object p0, v0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->idToDevice:Ljava/util/concurrent/ConcurrentHashMap;

    .line 10
    .line 11
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "device_info_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final declared-synchronized insertIfNotPresent(Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;)J
    .registers 12

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mDeviceInfoCache:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 3
    .line 4
    if-nez v0, :cond_9

    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->populateDeviceInfoCache()Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    :cond_9
    iget-object v0, v0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceToRowId:Ljava/util/concurrent/ConcurrentHashMap;

    .line 11
    .line 12
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Ljava/lang/Long;

    .line 17
    .line 18
    if-eqz v0, :cond_1c

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 21
    .line 22
    .line 23
    move-result-wide v0
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_19

    .line 24
    monitor-exit p0

    .line 25
    return-wide v0

    .line 26
    :catchall_19
    move-exception p1

    .line 27
    goto/16 :goto_98

    .line 28
    .line 29
    :cond_1c
    :try_start_1c
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 30
    .line 31
    new-instance v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 32
    .line 33
    const-string v2, "device_info_table"

    .line 34
    .line 35
    iget-object v3, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mManufacturer:Ljava/lang/String;

    .line 36
    .line 37
    iget-object v4, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mModel:Ljava/lang/String;

    .line 38
    .line 39
    iget v5, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceType:I

    .line 40
    .line 41
    iget-object v6, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceId:Ljava/lang/String;

    .line 42
    .line 43
    iget-object v7, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDisplayName:Ljava/lang/String;

    .line 44
    .line 45
    new-instance v8, Landroid/content/ContentValues;

    .line 46
    .line 47
    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    .line 48
    .line 49
    .line 50
    const-string v9, "manufacturer"

    .line 51
    .line 52
    invoke-virtual {v8, v9, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    const-string v3, "model"

    .line 56
    .line 57
    invoke-virtual {v8, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    const-string v3, "device_type"

    .line 61
    .line 62
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    invoke-virtual {v8, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 67
    .line 68
    .line 69
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-eqz v3, :cond_54

    .line 74
    .line 75
    const-string v3, "device_id"

    .line 76
    .line 77
    invoke-virtual {v8, v3, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    const-string v3, "display_name"

    .line 81
    .line 82
    invoke-virtual {v8, v3, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    :cond_54
    invoke-direct {v1, v2, v8}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 89
    .line 90
    .line 91
    move-result-wide v0

    .line 92
    iget-object v2, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mDeviceInfoCache:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 93
    .line 94
    if-nez v2, :cond_63

    .line 95
    .line 96
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->populateDeviceInfoCache()Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 97
    .line 98
    .line 99
    move-result-object v2

    .line 100
    :cond_63
    iget-object v2, v2, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceToRowId:Ljava/util/concurrent/ConcurrentHashMap;

    .line 101
    .line 102
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 103
    .line 104
    .line 105
    move-result-object v3

    .line 106
    invoke-interface {v2, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->getIdDeviceInfoMap()Ljava/util/Map;

    .line 110
    .line 111
    .line 112
    move-result-object v2

    .line 113
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 114
    .line 115
    .line 116
    move-result-object v3

    .line 117
    invoke-interface {v2, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 121
    .line 122
    .line 123
    move-result v2

    .line 124
    if-eqz v2, :cond_96

    .line 125
    .line 126
    iget-object v2, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceId:Ljava/lang/String;

    .line 127
    .line 128
    if-eqz v2, :cond_96

    .line 129
    .line 130
    iget-object v2, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mDeviceInfoCache:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 131
    .line 132
    if-nez v2, :cond_89

    .line 133
    .line 134
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->populateDeviceInfoCache()Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 135
    .line 136
    .line 137
    move-result-object v2

    .line 138
    :cond_89
    iget-object v2, v2, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceIdToDeviceType:Ljava/util/concurrent/ConcurrentHashMap;

    .line 139
    .line 140
    iget-object v3, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceId:Ljava/lang/String;

    .line 141
    .line 142
    iget p1, p1, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceType:I

    .line 143
    .line 144
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    invoke-interface {v2, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_96
    .catchall {:try_start_1c .. :try_end_96} :catchall_19

    .line 149
    .line 150
    .line 151
    :cond_96
    monitor-exit p0

    .line 152
    return-wide v0

    .line 153
    :goto_98
    :try_start_98
    monitor-exit p0
    :try_end_99
    .catchall {:try_start_98 .. :try_end_99} :catchall_19

    .line 154
    throw p1
.end method

.method public final declared-synchronized populateDeviceInfoCache()Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;
    .registers 14

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mDeviceInfoCache:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_9e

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
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    .line 19
    .line 20
    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 21
    .line 22
    .line 23
    iget-object v3, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 24
    .line 25
    new-instance v4, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 26
    .line 27
    const-string v5, "device_info_table"

    .line 28
    .line 29
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 33
    .line 34
    .line 35
    move-result-object v3
    :try_end_23
    .catchall {:try_start_7 .. :try_end_23} :catchall_9e

    .line 36
    :goto_23
    :try_start_23
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    .line 37
    .line 38
    .line 39
    move-result v4

    .line 40
    if-eqz v4, :cond_92

    .line 41
    .line 42
    const-string v4, "row_id"

    .line 43
    .line 44
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    move-result v4

    .line 48
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 49
    .line 50
    .line 51
    move-result-wide v4

    .line 52
    const-string v6, "manufacturer"

    .line 53
    .line 54
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 55
    .line 56
    .line 57
    move-result v6

    .line 58
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v8

    .line 62
    const-string v6, "model"

    .line 63
    .line 64
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 65
    .line 66
    .line 67
    move-result v6

    .line 68
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v9

    .line 72
    const-string v6, "device_type"

    .line 73
    .line 74
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    move-result v6

    .line 78
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    .line 79
    .line 80
    .line 81
    move-result v10

    .line 82
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 83
    .line 84
    .line 85
    move-result v6

    .line 86
    if-eqz v6, :cond_7b

    .line 87
    .line 88
    const-string v6, "device_id"

    .line 89
    .line 90
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 91
    .line 92
    .line 93
    move-result v6

    .line 94
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v6

    .line 98
    const-string v7, "display_name"

    .line 99
    .line 100
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 101
    .line 102
    .line 103
    move-result v7

    .line 104
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v7

    .line 108
    if-eqz v6, :cond_78

    .line 109
    .line 110
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 111
    .line 112
    .line 113
    move-result-object v11

    .line 114
    invoke-virtual {v2, v6, v11}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    goto :goto_78

    .line 118
    :catchall_75
    move-exception v0

    .line 119
    move-object v1, v0

    .line 120
    goto :goto_a0

    .line 121
    :cond_78
    :goto_78
    move-object v11, v6

    .line 122
    move-object v12, v7

    .line 123
    goto :goto_7e

    .line 124
    :cond_7b
    const/4 v6, 0x0

    .line 125
    move-object v11, v6

    .line 126
    move-object v12, v11

    .line 127
    :goto_7e
    new-instance v7, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;

    .line 128
    .line 129
    invoke-direct/range {v7 .. v12}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 133
    .line 134
    .line 135
    move-result-object v6

    .line 136
    invoke-virtual {v0, v7, v6}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 140
    .line 141
    .line 142
    move-result-object v4

    .line 143
    invoke-virtual {v1, v4, v7}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_91
    .catchall {:try_start_23 .. :try_end_91} :catchall_75

    .line 144
    .line 145
    .line 146
    goto :goto_23

    .line 147
    :cond_92
    :try_start_92
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 148
    .line 149
    .line 150
    new-instance v3, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 151
    .line 152
    invoke-direct {v3, v1, v0, v2}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;-><init>(Ljava/util/concurrent/ConcurrentHashMap;Ljava/util/concurrent/ConcurrentHashMap;Ljava/util/concurrent/ConcurrentHashMap;)V

    .line 153
    .line 154
    .line 155
    iput-object v3, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mDeviceInfoCache:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;
    :try_end_9c
    .catchall {:try_start_92 .. :try_end_9c} :catchall_9e

    .line 156
    .line 157
    monitor-exit p0

    .line 158
    return-object v3

    .line 159
    :catchall_9e
    move-exception v0

    .line 160
    goto :goto_ab

    .line 161
    :goto_a0
    if-eqz v3, :cond_aa

    .line 162
    .line 163
    :try_start_a2
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_a5
    .catchall {:try_start_a2 .. :try_end_a5} :catchall_a6

    .line 164
    .line 165
    .line 166
    goto :goto_aa

    .line 167
    :catchall_a6
    move-exception v0

    .line 168
    :try_start_a7
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 169
    .line 170
    .line 171
    :cond_aa
    :goto_aa
    throw v1

    .line 172
    :goto_ab
    monitor-exit p0
    :try_end_ac
    .catchall {:try_start_a7 .. :try_end_ac} :catchall_9e

    .line 173
    throw v0
.end method

.method public final populateDeviceInfoId(Landroid/health/connect/internal/datatypes/RecordInternal;)V
    .registers 11

    .line 1
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getPackageName()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-wide/16 v1, -0x1

    .line 6
    .line 7
    if-eqz v0, :cond_21

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getPackageName()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    sget-object v3, Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;->SPN_PATTERN:Ljava/util/regex/Pattern;

    .line 14
    .line 15
    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_21

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getDeviceInfoId()J

    .line 26
    .line 27
    .line 28
    move-result-wide v3

    .line 29
    cmp-long v0, v3, v1

    .line 30
    .line 31
    if-eqz v0, :cond_21

    .line 32
    .line 33
    return-void

    .line 34
    :cond_21
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getManufacturer()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v4

    .line 38
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getModel()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getDeviceType()I

    .line 43
    .line 44
    .line 45
    move-result v6

    .line 46
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    if-eqz v0, :cond_39

    .line 51
    .line 52
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getDisplayName()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    :goto_37
    move-object v8, v0

    .line 57
    goto :goto_3b

    .line 58
    :cond_39
    const/4 v0, 0x0

    .line 59
    goto :goto_37

    .line 60
    :goto_3b
    new-instance v3, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;

    .line 61
    .line 62
    const/4 v7, 0x0

    .line 63
    invoke-direct/range {v3 .. v8}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mDeviceInfoCache:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 67
    .line 68
    if-nez v0, :cond_49

    .line 69
    .line 70
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->populateDeviceInfoCache()Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    :cond_49
    iget-object v0, v0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceToRowId:Ljava/util/concurrent/ConcurrentHashMap;

    .line 75
    .line 76
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 77
    .line 78
    .line 79
    move-result-object v4

    .line 80
    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    check-cast v0, Ljava/lang/Long;

    .line 85
    .line 86
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    .line 87
    .line 88
    .line 89
    move-result-wide v4

    .line 90
    cmp-long v0, v4, v1

    .line 91
    .line 92
    if-nez v0, :cond_61

    .line 93
    .line 94
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->insertIfNotPresent(Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;)J

    .line 95
    .line 96
    .line 97
    move-result-wide v4

    .line 98
    :cond_61
    invoke-virtual {p1, v4, v5}, Landroid/health/connect/internal/datatypes/RecordInternal;->setDeviceInfoId(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 99
    .line 100
    .line 101
    return-void
.end method

.method public final populateRecordWithValue(JLandroid/health/connect/internal/datatypes/RecordInternal;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->getIdDeviceInfoMap()Ljava/util/Map;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    check-cast p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;

    .line 14
    .line 15
    if-eqz p0, :cond_2a

    .line 16
    .line 17
    iget p1, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceType:I

    .line 18
    .line 19
    invoke-virtual {p3, p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setDeviceType(I)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 20
    .line 21
    .line 22
    iget-object p1, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mManufacturer:Ljava/lang/String;

    .line 23
    .line 24
    invoke-virtual {p3, p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setManufacturer(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 25
    .line 26
    .line 27
    iget-object p1, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mModel:Ljava/lang/String;

    .line 28
    .line 29
    invoke-virtual {p3, p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setModel(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 30
    .line 31
    .line 32
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    if-eqz p1, :cond_2a

    .line 37
    .line 38
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDisplayName:Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {p3, p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setDisplayName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 41
    .line 42
    .line 43
    :cond_2a
    return-void
.end method
