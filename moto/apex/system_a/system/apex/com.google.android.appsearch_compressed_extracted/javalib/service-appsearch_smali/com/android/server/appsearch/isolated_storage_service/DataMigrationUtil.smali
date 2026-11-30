.class public abstract Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static deleteDirectoryRecursively(Ljava/io/File;)Z
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_20

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    if-eqz v0, :cond_20

    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    :goto_15
    array-length v2, v0

    .line 23
    if-ge v1, v2, :cond_20

    .line 24
    .line 25
    aget-object v2, v0, v1

    .line 26
    .line 27
    invoke-static {v2}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->deleteDirectoryRecursively(Ljava/io/File;)Z

    .line 28
    .line 29
    .line 30
    add-int/lit8 v1, v1, 0x1

    .line 31
    .line 32
    goto :goto_15

    .line 33
    :cond_20
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    return p0
.end method

.method public static deleteMigrationStatus(Landroid/os/UserHandle;Ljava/io/File;)V
    .registers 6

    .line 1
    const-string v0, "IcingDataMigration"

    .line 2
    .line 3
    const-string v1, "data migration was run before for "

    .line 4
    .line 5
    :try_start_4
    new-instance v2, Ljava/io/File;

    .line 6
    .line 7
    const-string v3, "data_migration_status"

    .line 8
    .line 9
    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    if-eqz p1, :cond_26

    .line 17
    .line 18
    new-instance p1, Ljava/lang/StringBuilder;

    .line 19
    .line 20
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_23} :catch_24

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :catch_24
    move-exception p1

    .line 38
    goto :goto_27

    .line 39
    :cond_26
    return-void

    .line 40
    :goto_27
    new-instance v1, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    const-string v2, "Exception thrown while checking migration status file for "

    .line 43
    .line 44
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public static migrationStatusFileExists(Landroid/os/UserHandle;Ljava/io/File;)Z
    .registers 4

    .line 1
    :try_start_0
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    const-string v1, "data_migration_status"

    .line 4
    .line 5
    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 9
    .line 10
    .line 11
    move-result p0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    .line 12
    return p0

    .line 13
    :catch_c
    move-exception p1

    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const-string v1, "Exception thrown while checking migration status file for "

    .line 17
    .line 18
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string v0, "IcingDataMigration"

    .line 29
    .line 30
    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 31
    .line 32
    .line 33
    const/4 p0, 0x0

    .line 34
    return p0
.end method

.method public static runDataMigrationForUser(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;Lcom/google/android/icing/IcingSearchEngineInterface;ZLcom/android/server/appsearch/InternalAppSearchLogger;)V
    .registers 23

    .line 1
    const-string v7, "data_migration_status"

    .line 2
    .line 3
    const-string v8, "data_migration_number_of_docs_failed"

    .line 4
    .line 5
    const-string v9, "data_migration_number_of_docs_succeeded"

    .line 6
    .line 7
    const-string v10, "IcingDataMigration"

    .line 8
    .line 9
    const-string v1, "data_migration_run_counter"

    .line 10
    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 12
    .line 13
    .line 14
    move-result-wide v11

    .line 15
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    move-object/from16 v2, p0

    .line 20
    .line 21
    move-object/from16 v3, p1

    .line 22
    .line 23
    invoke-interface {v0, v2, v3}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    .line 24
    .line 25
    .line 26
    move-result-object v13

    .line 27
    new-instance v6, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;

    .line 28
    .line 29
    invoke-direct {v6}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;-><init>()V

    .line 30
    .line 31
    .line 32
    const/4 v5, 0x0

    .line 33
    :try_start_20
    new-instance v0, Ljava/io/File;

    .line 34
    .line 35
    invoke-direct {v0, v13, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    new-instance v4, Landroid/os/PersistableBundle;

    .line 39
    .line 40
    invoke-direct {v4}, Landroid/os/PersistableBundle;-><init>()V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v4, v1, v5}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 47
    .line 48
    .line 49
    move-result v16
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_31} :catch_e2
    .catchall {:try_start_20 .. :try_end_31} :catchall_db

    .line 50
    if-eqz v16, :cond_5a

    .line 51
    .line 52
    :try_start_33
    invoke-static {v0}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->readBundle(Ljava/io/File;)Landroid/os/PersistableBundle;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-virtual {v0}, Landroid/os/PersistableBundle;->isEmpty()Z

    .line 57
    .line 58
    .line 59
    move-result v16
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_3b} :catch_46
    .catchall {:try_start_33 .. :try_end_3b} :catchall_3f

    .line 60
    if-nez v16, :cond_5a

    .line 61
    .line 62
    move-object v4, v0

    .line 63
    goto :goto_5a

    .line 64
    :catchall_3f
    move-exception v0

    .line 65
    move-object/from16 v3, p2

    .line 66
    .line 67
    :goto_42
    const/16 v14, 0x27

    .line 68
    .line 69
    goto/16 :goto_133

    .line 70
    .line 71
    :catch_46
    move-exception v0

    .line 72
    :try_start_47
    const-string v5, "Fail to read previous data migration stats."

    .line 73
    .line 74
    invoke-static {v10, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_4c} :catch_52
    .catchall {:try_start_47 .. :try_end_4c} :catchall_4d

    .line 75
    .line 76
    .line 77
    goto :goto_5a

    .line 78
    :catchall_4d
    move-exception v0

    .line 79
    move-object/from16 v3, p2

    .line 80
    .line 81
    const/4 v5, 0x0

    .line 82
    goto :goto_42

    .line 83
    :catch_52
    move-exception v0

    .line 84
    move-object/from16 v3, p2

    .line 85
    .line 86
    const/4 v5, 0x0

    .line 87
    const/16 v14, 0x27

    .line 88
    .line 89
    goto/16 :goto_e8

    .line 90
    .line 91
    :cond_5a
    :goto_5a
    const/4 v0, -0x1

    .line 92
    :try_start_5b
    invoke-virtual {v4, v1, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 93
    .line 94
    .line 95
    move-result v4
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_5f} :catch_e2
    .catchall {:try_start_5b .. :try_end_5f} :catchall_db

    .line 96
    add-int/lit8 v5, v4, 0x1

    .line 97
    .line 98
    :try_start_61
    iget-object v14, v6, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 99
    .line 100
    invoke-virtual {v14, v1, v5}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V
    :try_end_66
    .catch Ljava/lang/Exception; {:try_start_61 .. :try_end_66} :catch_d4
    .catchall {:try_start_61 .. :try_end_66} :catchall_cd

    .line 101
    .line 102
    .line 103
    move/from16 v5, p4

    .line 104
    .line 105
    move-object v1, v2

    .line 106
    move-object v2, v3

    .line 107
    move v15, v4

    .line 108
    const/16 v14, 0x27

    .line 109
    .line 110
    move-object/from16 v3, p2

    .line 111
    .line 112
    move-object/from16 v4, p3

    .line 113
    .line 114
    :try_start_71
    invoke-static/range {v1 .. v6}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->runDataMigrationForUserImpl(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;Lcom/google/android/icing/IcingSearchEngineInterface;ZLcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;)V

    .line 115
    .line 116
    .line 117
    iget-object v1, v6, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 118
    .line 119
    invoke-virtual {v1, v7, v0}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    .line 120
    .line 121
    .line 122
    move-result v0

    .line 123
    invoke-static {v0}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/converter/ResultCodeToProtoConverter;->toResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)I

    .line 128
    .line 129
    .line 130
    move-result v0
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_82} :catch_ca
    .catchall {:try_start_71 .. :try_end_82} :catchall_c6

    .line 131
    invoke-static {v13, v6}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->writeMigrationStatus(Ljava/io/File;Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;)V

    .line 132
    .line 133
    .line 134
    if-eqz p5, :cond_131

    .line 135
    .line 136
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 137
    .line 138
    .line 139
    move-result-wide v1

    .line 140
    sub-long/2addr v1, v11

    .line 141
    long-to-int v1, v1

    .line 142
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 143
    .line 144
    invoke-direct {v2}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 145
    .line 146
    .line 147
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 148
    .line 149
    iput-wide v11, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 150
    .line 151
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 152
    .line 153
    iput v15, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 154
    .line 155
    iput v14, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 156
    .line 157
    iget-boolean v0, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 158
    .line 159
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 160
    .line 161
    .line 162
    move-result-object v0

    .line 163
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 164
    .line 165
    iget-object v1, v6, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 166
    .line 167
    const-wide/16 v2, 0x0

    .line 168
    .line 169
    invoke-virtual {v1, v9, v2, v3}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 170
    .line 171
    .line 172
    move-result-wide v4

    .line 173
    long-to-int v1, v4

    .line 174
    iput v1, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 175
    .line 176
    iget-object v1, v6, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 177
    .line 178
    invoke-virtual {v1, v8, v2, v3}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 179
    .line 180
    .line 181
    move-result-wide v1

    .line 182
    long-to-int v1, v1

    .line 183
    iput v1, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 184
    .line 185
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 186
    .line 187
    invoke-direct {v1, v0}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 188
    .line 189
    .line 190
    :goto_bd
    move-object/from16 v0, p5

    .line 191
    .line 192
    check-cast v0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 193
    .line 194
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 195
    .line 196
    .line 197
    goto/16 :goto_131

    .line 198
    .line 199
    :catchall_c6
    move-exception v0

    .line 200
    :goto_c7
    move v5, v15

    .line 201
    goto/16 :goto_133

    .line 202
    .line 203
    :catch_ca
    move-exception v0

    .line 204
    :goto_cb
    move v5, v15

    .line 205
    goto :goto_e8

    .line 206
    :catchall_cd
    move-exception v0

    .line 207
    move-object/from16 v3, p2

    .line 208
    .line 209
    move v15, v4

    .line 210
    const/16 v14, 0x27

    .line 211
    .line 212
    goto :goto_c7

    .line 213
    :catch_d4
    move-exception v0

    .line 214
    move-object/from16 v3, p2

    .line 215
    .line 216
    move v15, v4

    .line 217
    const/16 v14, 0x27

    .line 218
    .line 219
    goto :goto_cb

    .line 220
    :catchall_db
    move-exception v0

    .line 221
    move-object/from16 v3, p2

    .line 222
    .line 223
    const/16 v14, 0x27

    .line 224
    .line 225
    const/4 v5, 0x0

    .line 226
    goto :goto_133

    .line 227
    :catch_e2
    move-exception v0

    .line 228
    move-object/from16 v3, p2

    .line 229
    .line 230
    const/16 v14, 0x27

    .line 231
    .line 232
    const/4 v5, 0x0

    .line 233
    :goto_e8
    :try_start_e8
    const-string v1, "Fail to migrate the data."

    .line 234
    .line 235
    invoke-static {v10, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 236
    .line 237
    .line 238
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 239
    .line 240
    .line 241
    move-result-object v0

    .line 242
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 243
    .line 244
    .line 245
    move-result v0
    :try_end_f5
    .catchall {:try_start_e8 .. :try_end_f5} :catchall_132

    .line 246
    invoke-static {v13, v6}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->writeMigrationStatus(Ljava/io/File;Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;)V

    .line 247
    .line 248
    .line 249
    if-eqz p5, :cond_131

    .line 250
    .line 251
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 252
    .line 253
    .line 254
    move-result-wide v1

    .line 255
    sub-long/2addr v1, v11

    .line 256
    long-to-int v1, v1

    .line 257
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 258
    .line 259
    invoke-direct {v2}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 260
    .line 261
    .line 262
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 263
    .line 264
    iput-wide v11, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 265
    .line 266
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 267
    .line 268
    iput v5, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 269
    .line 270
    iput v14, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 271
    .line 272
    iget-boolean v0, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 273
    .line 274
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 275
    .line 276
    .line 277
    move-result-object v0

    .line 278
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 279
    .line 280
    iget-object v1, v6, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 281
    .line 282
    const-wide/16 v2, 0x0

    .line 283
    .line 284
    invoke-virtual {v1, v9, v2, v3}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 285
    .line 286
    .line 287
    move-result-wide v4

    .line 288
    long-to-int v1, v4

    .line 289
    iput v1, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 290
    .line 291
    iget-object v1, v6, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 292
    .line 293
    invoke-virtual {v1, v8, v2, v3}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 294
    .line 295
    .line 296
    move-result-wide v1

    .line 297
    long-to-int v1, v1

    .line 298
    iput v1, v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 299
    .line 300
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 301
    .line 302
    invoke-direct {v1, v0}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 303
    .line 304
    .line 305
    goto :goto_bd

    .line 306
    :cond_131
    :goto_131
    return-void

    .line 307
    :catchall_132
    move-exception v0

    .line 308
    :goto_133
    invoke-static {v13, v6}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->writeMigrationStatus(Ljava/io/File;Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;)V

    .line 309
    .line 310
    .line 311
    if-eqz p5, :cond_176

    .line 312
    .line 313
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 314
    .line 315
    .line 316
    move-result-wide v1

    .line 317
    sub-long/2addr v1, v11

    .line 318
    long-to-int v1, v1

    .line 319
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 320
    .line 321
    invoke-direct {v2}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 322
    .line 323
    .line 324
    const/4 v4, 0x0

    .line 325
    iput v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 326
    .line 327
    iput-wide v11, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 328
    .line 329
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 330
    .line 331
    iput v5, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 332
    .line 333
    iput v14, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 334
    .line 335
    iget-boolean v1, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 336
    .line 337
    invoke-virtual {v2, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 338
    .line 339
    .line 340
    move-result-object v1

    .line 341
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 342
    .line 343
    iget-object v2, v6, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 344
    .line 345
    const-wide/16 v3, 0x0

    .line 346
    .line 347
    invoke-virtual {v2, v9, v3, v4}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 348
    .line 349
    .line 350
    move-result-wide v9

    .line 351
    long-to-int v2, v9

    .line 352
    iput v2, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 353
    .line 354
    iget-object v2, v6, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 355
    .line 356
    invoke-virtual {v2, v8, v3, v4}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;J)J

    .line 357
    .line 358
    .line 359
    move-result-wide v2

    .line 360
    long-to-int v2, v2

    .line 361
    iput v2, v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 362
    .line 363
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 364
    .line 365
    invoke-direct {v2, v1}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 366
    .line 367
    .line 368
    move-object/from16 v1, p5

    .line 369
    .line 370
    check-cast v1, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 371
    .line 372
    invoke-virtual {v1, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 373
    .line 374
    .line 375
    :cond_176
    throw v0
.end method

.method public static runDataMigrationForUserImpl(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;Lcom/google/android/icing/IcingSearchEngineInterface;ZLcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;)V
    .registers 29

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p5

    .line 1
    invoke-interface {v1}, Lcom/google/android/icing/IcingSearchEngineInterface;->initialize()Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    move-result-object v3

    .line 2
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v4

    .line 3
    iget-object v5, v2, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 4
    const-string v6, "data_migration_vm_init_status"

    invoke-virtual {v5, v6, v4}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 5
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    const-string v5, "IcingDataMigration"

    sget-object v6, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->OK:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    if-eq v4, v6, :cond_49

    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to initialize Isolated Storage Icing! Status code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8
    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 9
    :cond_49
    invoke-interface {v1}, Lcom/google/android/icing/IcingSearchEngineInterface;->reset()Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    move-result-object v3

    .line 10
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v4

    .line 11
    iget-object v7, v2, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 12
    const-string v8, "data_migration_reset_status"

    invoke-virtual {v7, v8, v4}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 13
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    const-string v7, "data_migration_status"

    const/4 v9, 0x1

    if-eq v4, v6, :cond_73

    .line 14
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v3

    goto/16 :goto_323

    .line 15
    :cond_73
    const-string v3, "Destination reset during data migration successful"

    invoke-static {v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    invoke-virtual {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->rawGetSchema()Lcom/android/server/appsearch/icing/proto/SchemaProto;

    move-result-object v3

    .line 17
    iget-boolean v4, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsIcingSchemaDatabaseEnabled:Z

    .line 18
    const-string v10, ""

    if-nez v4, :cond_e0

    .line 19
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SchemaProto$Builder;

    move-result-object v4

    const/4 v11, 0x0

    .line 20
    :goto_87
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesList()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-ge v11, v12, :cond_da

    .line 21
    invoke-virtual {v3, v11}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypes(I)Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    move-result-object v12

    .line 22
    :try_start_95
    invoke-virtual {v12}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13
    :try_end_9d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_95 .. :try_end_9d} :catch_9e

    goto :goto_b9

    .line 23
    :catch_9e
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "No database prefix found in schema type: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    invoke-virtual {v12}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ". This should never happen."

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 25
    invoke-static {v5, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v13, v10

    .line 26
    :goto_b9
    invoke-static {v12}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->newBuilder(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;)Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;

    move-result-object v12

    .line 27
    invoke-virtual {v12}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 28
    iget-object v14, v12, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v14, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    invoke-static {v14, v13}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetDatabase(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V

    .line 29
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 30
    iget-object v13, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v13, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    invoke-virtual {v12}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v12

    check-cast v12, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    invoke-static {v13, v12}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->-$$Nest$maddTypes(Lcom/android/server/appsearch/icing/proto/SchemaProto;Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_87

    .line 31
    :cond_da
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v3

    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 32
    :cond_e0
    invoke-interface {v1, v3, v9}, Lcom/google/android/icing/IcingSearchEngineInterface;->setSchema(Lcom/android/server/appsearch/icing/proto/SchemaProto;Z)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    move-result-object v3

    .line 33
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v4

    .line 34
    iget-object v11, v2, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 35
    const-string v12, "data_migration_set_schema_status"

    invoke-virtual {v11, v12, v4}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 36
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    if-eq v4, v6, :cond_107

    .line 37
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v3

    goto/16 :goto_323

    .line 38
    :cond_107
    const-string v3, "Set Schema during data migration successful"

    invoke-static {v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchSpecProto$Builder;

    move-result-object v3

    .line 40
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 41
    iget-object v4, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v4, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    invoke-static {v4, v10}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$msetQuery(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/lang/String;)V

    .line 42
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 43
    iget-object v4, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v4, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    sget-object v10, Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;->PREFIX:Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;

    invoke-static {v4, v10}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->-$$Nest$msetTermMatchType(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;)V

    .line 44
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v3

    check-cast v3, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 45
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v4

    check-cast v4, Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 46
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResultSpecProto$Builder;

    move-result-object v10

    .line 47
    invoke-virtual {v10}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 48
    iget-object v11, v10, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v11, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    const/high16 v12, 0x80000

    invoke-static {v11, v12}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$msetNumTotalBytesPerPageThreshold(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;I)V

    .line 49
    invoke-virtual {v10}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 50
    iget-object v11, v10, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v11, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    const/16 v12, 0x5f

    invoke-static {v11, v12}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$msetNumPerPage(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;I)V

    .line 51
    invoke-virtual {v10}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 52
    iget-object v11, v10, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v11, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    invoke-static {v11}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->-$$Nest$msetNumToScore(Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)V

    .line 53
    invoke-virtual {v10}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v10

    check-cast v10, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 54
    invoke-virtual {v0, v3, v4, v10}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->rawSearch(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    move-result-object v3

    .line 55
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v4

    .line 56
    iget-object v10, v2, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    const-string v11, "data_migration_query_status"

    invoke-virtual {v10, v11, v4}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 57
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    if-eq v4, v6, :cond_189

    .line 58
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v3

    goto/16 :goto_323

    .line 59
    :cond_189
    const-string v4, "Querying documents from source for data migration successful"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getNextPageToken()J

    move-result-wide v10

    .line 61
    new-instance v4, Landroid/util/ArraySet;

    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    const-wide/16 v12, 0x0

    move-object v8, v6

    move-wide v14, v12

    :goto_19b
    if-eqz v3, :cond_24d

    .line 62
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    move-result v16

    if-lez v16, :cond_24d

    .line 63
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;->newBuilder()Lcom/android/server/appsearch/icing/proto/PutDocumentRequest$Builder;

    move-result-object v9

    move-object/from16 v17, v7

    move-object/from16 v18, v8

    const/4 v7, 0x0

    .line 64
    :goto_1ac
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    move-result v8

    if-ge v7, v8, :cond_1cb

    .line 65
    invoke-virtual {v3, v7}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResults(I)Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$ResultProto;->getDocument()Lcom/android/server/appsearch/icing/proto/DocumentProto;

    move-result-object v8

    .line 66
    invoke-virtual {v9}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    move-object/from16 v19, v3

    .line 67
    iget-object v3, v9, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    check-cast v3, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;

    invoke-static {v3, v8}, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;->-$$Nest$maddDocuments(Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;Lcom/android/server/appsearch/icing/proto/DocumentProto;)V

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v3, v19

    goto :goto_1ac

    .line 68
    :cond_1cb
    invoke-virtual {v9}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v3

    check-cast v3, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;

    invoke-interface {v1, v3}, Lcom/google/android/icing/IcingSearchEngineInterface;->batchPut(Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;)Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    move-result-object v3

    .line 69
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v7

    if-eq v7, v6, :cond_20c

    .line 70
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v8

    .line 71
    invoke-virtual {v8}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 72
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "Error calling batchPut during data migration "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 73
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 74
    invoke-static {v5, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_20e

    :cond_20c
    move-object/from16 v8, v18

    .line 75
    :goto_20e
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->getPutResultProtosCount()I

    move-result v7

    const/4 v9, 0x0

    :goto_213
    if-ge v9, v7, :cond_244

    .line 76
    invoke-virtual {v3, v9}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->getPutResultProtos(I)Lcom/android/server/appsearch/icing/proto/PutResultProto;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v18

    .line 77
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v19

    move-object/from16 v20, v3

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 78
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v3

    const-wide/16 v21, 0x1

    if-eq v3, v6, :cond_23d

    .line 79
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v8

    add-long v14, v14, v21

    goto :goto_23f

    :cond_23d
    add-long v12, v12, v21

    :goto_23f
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v3, v20

    goto :goto_213

    .line 80
    :cond_244
    invoke-virtual {v0, v10, v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->rawGetNextPage(J)Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    move-result-object v3

    move-object/from16 v7, v17

    const/4 v9, 0x1

    goto/16 :goto_19b

    :cond_24d
    move-object/from16 v17, v7

    move-object/from16 v18, v8

    .line 81
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "Successfully migrated "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " documents"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v8, "Failed to migrate "

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    invoke-virtual {v4}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2a9

    .line 84
    invoke-virtual {v4}, Landroid/util/ArraySet;->size()I

    move-result v3

    new-array v3, v3, [I

    .line 85
    invoke-virtual {v4}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v7, 0x0

    :goto_28c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2a2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    add-int/lit8 v9, v7, 0x1

    .line 86
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aput v8, v3, v7

    move v7, v9

    goto :goto_28c

    .line 87
    :cond_2a2
    iget-object v4, v2, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    const-string v7, "data_migration_put_status"

    invoke-virtual {v4, v7, v3}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 88
    :cond_2a9
    iget-object v3, v2, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    const-string v4, "data_migration_number_of_docs_succeeded"

    invoke-virtual {v3, v4, v12, v13}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 89
    iget-object v3, v2, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    const-string v4, "data_migration_number_of_docs_failed"

    invoke-virtual {v3, v4, v14, v15}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 90
    invoke-virtual {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->rawGetAllBlobInfos()Lcom/android/server/appsearch/icing/proto/BlobProto;

    move-result-object v3

    invoke-interface {v1, v3}, Lcom/google/android/icing/IcingSearchEngineInterface;->putBlobInfos(Lcom/android/server/appsearch/icing/proto/BlobProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 91
    iget-object v3, v2, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    const-string v4, "data_migration_run_counter"

    const/4 v7, -0x1

    invoke-virtual {v3, v4, v7}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    move-object/from16 v8, v18

    if-eq v8, v6, :cond_2de

    const/4 v4, 0x3

    if-ge v3, v4, :cond_2de

    .line 92
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    move-result-object v3

    invoke-virtual {v3, v8}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v3

    check-cast v3, Lcom/android/server/appsearch/icing/proto/StatusProto;

    :goto_2db
    move-object/from16 v7, v17

    goto :goto_323

    .line 93
    :cond_2de
    sget-object v3, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->FULL:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    invoke-interface {v1, v3}, Lcom/google/android/icing/IcingSearchEngineInterface;->persistToDisk(Lcom/android/server/appsearch/icing/proto/PersistType$Code;)Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    move-result-object v3

    .line 94
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v4

    .line 95
    iget-object v7, v2, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    const-string v8, "data_migration_flush_status"

    invoke-virtual {v7, v8, v4}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 96
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    if-eq v4, v6, :cond_30b

    .line 97
    const-string v4, "PersistToDisk Full failed"

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v3

    goto :goto_2db

    .line 99
    :cond_30b
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v3

    .line 100
    iget-object v4, v2, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    move-object/from16 v7, v17

    invoke-virtual {v4, v7, v3}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 101
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    move-result-object v3

    invoke-virtual {v3, v6}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v3

    check-cast v3, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 102
    :goto_323
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v4

    .line 103
    iget-object v2, v2, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    invoke-virtual {v2, v7, v4}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 104
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Data migration status: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v2

    if-eq v2, v6, :cond_36d

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Data migration: failed with status code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status message: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 109
    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 110
    :cond_36d
    invoke-virtual/range {p2 .. p4}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->swapIcingSearchEngineLocked(Lcom/google/android/icing/IcingSearchEngineInterface;Z)Lcom/google/android/icing/IcingSearchEngineInterface;

    move-result-object v0

    .line 111
    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    .line 112
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    if-eqz v0, :cond_37d

    .line 113
    const-string v0, "Data migration: wiping source directory."

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_37d
    if-eqz p4, :cond_3dc

    .line 114
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    move-result-object v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 115
    invoke-interface {v0, v1, v2}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object v0

    .line 116
    new-instance v1, Ljava/io/File;

    const-string v2, "icing"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 117
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3dc

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3dc

    .line 118
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_3d6

    const/4 v2, 0x0

    const/4 v9, 0x1

    .line 119
    :goto_3a6
    array-length v3, v0

    if-ge v2, v3, :cond_3d7

    .line 120
    aget-object v3, v0, v2

    .line 121
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v6, "blob_dir"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3d2

    .line 122
    invoke-static {v3}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->deleteDirectoryRecursively(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_3d3

    .line 123
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Data migration: failed to delete "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3d2
    const/4 v9, 0x0

    :cond_3d3
    add-int/lit8 v2, v2, 0x1

    goto :goto_3a6

    :cond_3d6
    const/4 v9, 0x1

    :cond_3d7
    if-eqz v9, :cond_3dc

    .line 124
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_3dc
    return-void
.end method

.method public static writeMigrationStatus(Ljava/io/File;Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;)V
    .registers 4

    .line 1
    :try_start_0
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    const-string v1, "data_migration_status"

    .line 4
    .line 5
    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    .line 9
    .line 10
    .line 11
    if-eqz p1, :cond_11

    .line 12
    .line 13
    iget-object p0, p1, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 14
    .line 15
    invoke-static {v0, p0}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->writeBundle(Ljava/io/File;Landroid/os/PersistableBundle;)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_11} :catch_12

    .line 16
    .line 17
    .line 18
    :cond_11
    return-void

    .line 19
    :catch_12
    move-exception p0

    .line 20
    const-string p1, "IcingDataMigration"

    .line 21
    .line 22
    const-string v0, "Failed to write migration status file"

    .line 23
    .line 24
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 25
    .line 26
    .line 27
    return-void
.end method
