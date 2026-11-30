.class public final Lcom/android/server/healthconnect/common/logging/EcosystemStatsLogger;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mStatsLog:Landroid/health/HealthFitnessStatsLog;


# direct methods
.method public static convertRecordTypeIdSetToLoggableArray(Ljava/util/Set;)[I
    .registers 6

    .line 1
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    check-cast p0, Ljava/util/HashSet;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/util/HashSet;->size()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    new-array v1, v1, [I

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    const/4 v2, 0x0

    .line 18
    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    if-eqz v3, :cond_2d

    .line 23
    .line 24
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    check-cast v3, Ljava/lang/Integer;

    .line 29
    .line 30
    add-int/lit8 v4, v2, 0x1

    .line 31
    .line 32
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    invoke-virtual {v0, v3}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 37
    .line 38
    .line 39
    move-result-object v3

    .line 40
    iget v3, v3, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mLoggingEnum:I

    .line 41
    .line 42
    aput v3, v1, v2

    .line 43
    .line 44
    move v2, v4

    .line 45
    goto :goto_11

    .line 46
    :cond_2d
    return-object v1
.end method


# virtual methods
.method public final log(Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;)V
    .registers 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    sget-object v3, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 10
    .line 11
    const-wide/16 v4, 0x1e

    .line 12
    .line 13
    invoke-virtual {v2, v4, v5, v3}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    .line 18
    .line 19
    .line 20
    move-result-wide v6

    .line 21
    iget-object v2, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    .line 22
    .line 23
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    new-instance v8, Ljava/util/HashSet;

    .line 27
    .line 28
    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 29
    .line 30
    .line 31
    new-instance v9, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 32
    .line 33
    sget-object v10, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 34
    .line 35
    invoke-direct {v9, v10}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 36
    .line 37
    .line 38
    const/4 v11, 0x0

    .line 39
    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v12

    .line 43
    const-string v13, "operation_type"

    .line 44
    .line 45
    invoke-virtual {v9, v13, v12}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 49
    .line 50
    .line 51
    move-result-object v12

    .line 52
    invoke-virtual {v12, v4, v5, v3}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    .line 57
    .line 58
    .line 59
    move-result-wide v3

    .line 60
    const-string v5, "time"

    .line 61
    .line 62
    invoke-virtual {v9, v5, v3, v4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereGreaterThanOrEqualClause(Ljava/lang/String;J)V

    .line 63
    .line 64
    .line 65
    new-instance v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 66
    .line 67
    const-string v4, "change_logs_table"

    .line 68
    .line 69
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    const-string v4, "record_type"

    .line 73
    .line 74
    invoke-static {v4}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 75
    .line 76
    .line 77
    move-result-object v5

    .line 78
    iput-object v5, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 79
    .line 80
    iput-object v9, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 81
    .line 82
    const/4 v5, 0x1

    .line 83
    iput-boolean v5, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 84
    .line 85
    iget-object v2, v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 86
    .line 87
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 88
    .line 89
    .line 90
    move-result-object v2

    .line 91
    :goto_5a
    :try_start_5a
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    .line 92
    .line 93
    .line 94
    move-result v3

    .line 95
    if-eqz v3, :cond_74

    .line 96
    .line 97
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 98
    .line 99
    .line 100
    move-result v3

    .line 101
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    .line 102
    .line 103
    .line 104
    move-result v3

    .line 105
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 106
    .line 107
    .line 108
    move-result-object v3

    .line 109
    invoke-interface {v8, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_6f
    .catchall {:try_start_5a .. :try_end_6f} :catchall_70

    .line 110
    .line 111
    .line 112
    goto :goto_5a

    .line 113
    :catchall_70
    move-exception v0

    .line 114
    move-object v1, v0

    .line 115
    goto/16 :goto_2ed

    .line 116
    .line 117
    :cond_74
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 118
    .line 119
    .line 120
    iget-object v2, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypesReadOrWritten:Ljava/util/Set;

    .line 121
    .line 122
    invoke-interface {v2, v8}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 123
    .line 124
    .line 125
    iget-object v2, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypesWritten:Ljava/util/Set;

    .line 126
    .line 127
    invoke-interface {v2, v8}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 128
    .line 129
    .line 130
    move v2, v11

    .line 131
    :goto_82
    iget-object v3, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mReadAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;

    .line 132
    .line 133
    iget-object v8, v3, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 134
    .line 135
    new-instance v9, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 136
    .line 137
    invoke-direct {v9, v10}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 138
    .line 139
    .line 140
    int-to-long v12, v2

    .line 141
    const-string v2, "row_id"

    .line 142
    .line 143
    invoke-virtual {v9, v2, v12, v13}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereGreaterThanOrEqualClause(Ljava/lang/String;J)V

    .line 144
    .line 145
    .line 146
    new-instance v12, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 147
    .line 148
    invoke-direct {v12}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v12, v2, v5}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 152
    .line 153
    .line 154
    new-instance v13, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 155
    .line 156
    const-string v14, "read_access_logs_table"

    .line 157
    .line 158
    invoke-direct {v13, v14}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    iput-object v9, v13, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 162
    .line 163
    iput-object v12, v13, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 164
    .line 165
    const/16 v9, 0x3e9

    .line 166
    .line 167
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 168
    .line 169
    .line 170
    move-result-object v9

    .line 171
    iput-object v9, v13, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 172
    .line 173
    new-instance v9, Ljava/util/ArrayList;

    .line 174
    .line 175
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 176
    .line 177
    .line 178
    iget-object v3, v3, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 179
    .line 180
    invoke-virtual {v3, v13}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 181
    .line 182
    .line 183
    move-result-object v3

    .line 184
    const/4 v12, -0x1

    .line 185
    move v13, v11

    .line 186
    :goto_b9
    :try_start_b9
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    .line 187
    .line 188
    .line 189
    move-result v14
    :try_end_bd
    .catchall {:try_start_b9 .. :try_end_bd} :catchall_13f

    .line 190
    if-eqz v14, :cond_167

    .line 191
    .line 192
    const/16 v14, 0x3e8

    .line 193
    .line 194
    if-ne v13, v14, :cond_cb

    .line 195
    .line 196
    move/from16 v18, v5

    .line 197
    .line 198
    :goto_c5
    move-object/from16 v20, v4

    .line 199
    .line 200
    move-wide/from16 v16, v6

    .line 201
    .line 202
    goto/16 :goto_16c

    .line 203
    .line 204
    :cond_cb
    add-int/lit8 v13, v13, 0x1

    .line 205
    .line 206
    :try_start_cd
    const-string v14, "reader_app_id"

    .line 207
    .line 208
    invoke-interface {v3, v14}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 209
    .line 210
    .line 211
    move-result v14

    .line 212
    invoke-interface {v3, v14}, Landroid/database/Cursor;->getLong(I)J

    .line 213
    .line 214
    .line 215
    move-result-wide v14

    .line 216
    invoke-virtual {v8, v14, v15}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageName(J)Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object v14

    .line 220
    const-string v15, "writer_app_id"
    :try_end_dd
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_cd .. :try_end_dd} :catch_158
    .catchall {:try_start_cd .. :try_end_dd} :catchall_13f

    .line 221
    .line 222
    :try_start_dd
    invoke-interface {v3, v15}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 223
    .line 224
    .line 225
    move-result v15
    :try_end_e1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_dd .. :try_end_e1} :catch_153
    .catchall {:try_start_dd .. :try_end_e1} :catchall_13f

    .line 226
    move-wide/from16 v16, v6

    .line 227
    .line 228
    move v7, v5

    .line 229
    :try_start_e4
    invoke-interface {v3, v15}, Landroid/database/Cursor;->getLong(I)J

    .line 230
    .line 231
    .line 232
    move-result-wide v5
    :try_end_e8
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e4 .. :try_end_e8} :catch_14e
    .catchall {:try_start_e4 .. :try_end_e8} :catchall_13f

    .line 233
    :try_start_e8
    invoke-virtual {v8, v5, v6}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageName(J)Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    move-result-object v5

    .line 237
    const-string v6, "read_time"
    :try_end_ee
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e8 .. :try_end_ee} :catch_148
    .catchall {:try_start_e8 .. :try_end_ee} :catchall_13f

    .line 238
    .line 239
    :try_start_ee
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 240
    .line 241
    .line 242
    move-result v6
    :try_end_f2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_ee .. :try_end_f2} :catch_144
    .catchall {:try_start_ee .. :try_end_f2} :catchall_13f

    .line 243
    move/from16 v18, v7

    .line 244
    .line 245
    move-object v15, v8

    .line 246
    :try_start_f5
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getLong(I)J

    .line 247
    .line 248
    .line 249
    move-result-wide v7

    .line 250
    const-string v6, "write_time"

    .line 251
    .line 252
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 253
    .line 254
    .line 255
    move-result v6

    .line 256
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    .line 257
    .line 258
    .line 259
    move-result v6

    .line 260
    if-lez v6, :cond_108

    .line 261
    .line 262
    move/from16 v6, v18

    .line 263
    .line 264
    goto :goto_109

    .line 265
    :cond_108
    move v6, v11

    .line 266
    :goto_109
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 267
    .line 268
    .line 269
    move-result v11

    .line 270
    invoke-interface {v3, v11}, Landroid/database/Cursor;->getInt(I)I

    .line 271
    .line 272
    .line 273
    move-result v11
    :try_end_111
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_f5 .. :try_end_111} :catch_141
    .catchall {:try_start_f5 .. :try_end_111} :catchall_13f

    .line 274
    move-object/from16 v20, v4

    .line 275
    .line 276
    :try_start_113
    new-instance v4, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;

    .line 277
    .line 278
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 279
    .line 280
    .line 281
    iput-object v14, v4, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mReaderPackage:Ljava/lang/String;

    .line 282
    .line 283
    iput-object v5, v4, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mWriterPackage:Ljava/lang/String;

    .line 284
    .line 285
    iput v11, v4, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mDataType:I

    .line 286
    .line 287
    iput-wide v7, v4, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mReadTimeStamp:J

    .line 288
    .line 289
    iput-boolean v6, v4, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mIsRecordWithinPast30Days:Z

    .line 290
    .line 291
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 292
    .line 293
    .line 294
    invoke-interface {v9, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 295
    .line 296
    .line 297
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 298
    .line 299
    .line 300
    move-result v4

    .line 301
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 302
    .line 303
    .line 304
    move-result v4
    :try_end_130
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_113 .. :try_end_130} :catch_15f
    .catchall {:try_start_113 .. :try_end_130} :catchall_13f

    .line 305
    add-int/lit8 v12, v4, 0x1

    .line 306
    .line 307
    :goto_132
    move-object v8, v15

    .line 308
    move-wide/from16 v6, v16

    .line 309
    .line 310
    move/from16 v5, v18

    .line 311
    .line 312
    move-object/from16 v4, v20

    .line 313
    .line 314
    const/4 v11, 0x0

    .line 315
    goto/16 :goto_b9

    .line 316
    .line 317
    :goto_13c
    move-object v1, v0

    .line 318
    goto/16 :goto_2e2

    .line 319
    .line 320
    :catchall_13f
    move-exception v0

    .line 321
    goto :goto_13c

    .line 322
    :catch_141
    :goto_141
    move-object/from16 v20, v4

    .line 323
    .line 324
    goto :goto_15f

    .line 325
    :catch_144
    move/from16 v18, v7

    .line 326
    .line 327
    move-object v15, v8

    .line 328
    goto :goto_141

    .line 329
    :catch_148
    move-object/from16 v20, v4

    .line 330
    .line 331
    move/from16 v18, v7

    .line 332
    .line 333
    :goto_14c
    move-object v15, v8

    .line 334
    goto :goto_15f

    .line 335
    :catch_14e
    move/from16 v18, v7

    .line 336
    .line 337
    :goto_150
    move-object/from16 v20, v4

    .line 338
    .line 339
    goto :goto_14c

    .line 340
    :catch_153
    move/from16 v18, v5

    .line 341
    .line 342
    move-wide/from16 v16, v6

    .line 343
    .line 344
    goto :goto_150

    .line 345
    :catch_158
    move-object/from16 v20, v4

    .line 346
    .line 347
    move/from16 v18, v5

    .line 348
    .line 349
    move-wide/from16 v16, v6

    .line 350
    .line 351
    goto :goto_14c

    .line 352
    :catch_15f
    :goto_15f
    :try_start_15f
    const-string v4, "HCReadAccessLogsHelper"

    .line 353
    .line 354
    const-string v5, "encounter null package name while query access logs"

    .line 355
    .line 356
    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_166
    .catchall {:try_start_15f .. :try_end_166} :catchall_13f

    .line 357
    .line 358
    .line 359
    goto :goto_132

    .line 360
    :cond_167
    move/from16 v18, v5

    .line 361
    .line 362
    const/4 v5, 0x0

    .line 363
    goto/16 :goto_c5

    .line 364
    .line 365
    :goto_16c
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 366
    .line 367
    .line 368
    invoke-static {v9}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 369
    .line 370
    .line 371
    move-result-object v2

    .line 372
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 373
    .line 374
    .line 375
    move-result-object v2

    .line 376
    :goto_177
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 377
    .line 378
    .line 379
    move-result v3

    .line 380
    if-eqz v3, :cond_1e8

    .line 381
    .line 382
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 383
    .line 384
    .line 385
    move-result-object v3

    .line 386
    check-cast v3, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;

    .line 387
    .line 388
    iget-object v4, v3, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mReaderPackage:Ljava/lang/String;

    .line 389
    .line 390
    iget v6, v3, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mDataType:I

    .line 391
    .line 392
    iget-object v7, v3, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mWriterPackage:Ljava/lang/String;

    .line 393
    .line 394
    iget-wide v8, v3, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mReadTimeStamp:J

    .line 395
    .line 396
    cmp-long v8, v16, v8

    .line 397
    .line 398
    if-ltz v8, :cond_190

    .line 399
    .line 400
    goto :goto_177

    .line 401
    :cond_190
    iget-object v8, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypesReadOrWritten:Ljava/util/Set;

    .line 402
    .line 403
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 404
    .line 405
    .line 406
    move-result-object v9

    .line 407
    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 408
    .line 409
    .line 410
    iget-object v8, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypesRead:Ljava/util/Set;

    .line 411
    .line 412
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 413
    .line 414
    .line 415
    move-result-object v9

    .line 416
    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 417
    .line 418
    .line 419
    iget-boolean v3, v3, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper$ReadAccessLog;->mIsRecordWithinPast30Days:Z

    .line 420
    .line 421
    if-nez v3, :cond_1a7

    .line 422
    .line 423
    goto :goto_177

    .line 424
    :cond_1a7
    iget-object v3, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypeShared:Ljava/util/Set;

    .line 425
    .line 426
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 427
    .line 428
    .line 429
    move-result-object v8

    .line 430
    invoke-interface {v3, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 431
    .line 432
    .line 433
    iget-object v3, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mReaderPackageToWriterPackages:Ljava/util/Map;

    .line 434
    .line 435
    new-instance v8, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector$$ExternalSyntheticLambda0;

    .line 436
    .line 437
    const/4 v9, 0x0

    .line 438
    invoke-direct {v8, v9}, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector$$ExternalSyntheticLambda0;-><init>(I)V

    .line 439
    .line 440
    .line 441
    check-cast v3, Ljava/util/HashMap;

    .line 442
    .line 443
    invoke-virtual {v3, v4, v8}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 444
    .line 445
    .line 446
    move-result-object v3

    .line 447
    check-cast v3, Ljava/util/Set;

    .line 448
    .line 449
    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 450
    .line 451
    .line 452
    iget-object v3, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mReaderPackageToWriterPackagesPerDataType:Ljava/util/Map;

    .line 453
    .line 454
    new-instance v8, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector$$ExternalSyntheticLambda0;

    .line 455
    .line 456
    move/from16 v11, v18

    .line 457
    .line 458
    invoke-direct {v8, v11}, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector$$ExternalSyntheticLambda0;-><init>(I)V

    .line 459
    .line 460
    .line 461
    check-cast v3, Ljava/util/HashMap;

    .line 462
    .line 463
    invoke-virtual {v3, v4, v8}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 464
    .line 465
    .line 466
    move-result-object v3

    .line 467
    check-cast v3, Ljava/util/Map;

    .line 468
    .line 469
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 470
    .line 471
    .line 472
    move-result-object v4

    .line 473
    new-instance v6, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector$$ExternalSyntheticLambda0;

    .line 474
    .line 475
    const/4 v8, 0x2

    .line 476
    invoke-direct {v6, v8}, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector$$ExternalSyntheticLambda0;-><init>(I)V

    .line 477
    .line 478
    .line 479
    invoke-interface {v3, v4, v6}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 480
    .line 481
    .line 482
    move-result-object v3

    .line 483
    check-cast v3, Ljava/util/Set;

    .line 484
    .line 485
    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 486
    .line 487
    .line 488
    goto :goto_177

    .line 489
    :cond_1e8
    move/from16 v11, v18

    .line 490
    .line 491
    const/4 v9, 0x0

    .line 492
    if-nez v5, :cond_2d9

    .line 493
    .line 494
    iget-object v2, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mReaderPackageToWriterPackages:Ljava/util/Map;

    .line 495
    .line 496
    check-cast v2, Ljava/util/HashMap;

    .line 497
    .line 498
    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 499
    .line 500
    .line 501
    move-result-object v2

    .line 502
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 503
    .line 504
    .line 505
    move-result-object v2

    .line 506
    :cond_1f9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 507
    .line 508
    .line 509
    move-result v3

    .line 510
    if-eqz v3, :cond_22d

    .line 511
    .line 512
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 513
    .line 514
    .line 515
    move-result-object v3

    .line 516
    check-cast v3, Ljava/util/Map$Entry;

    .line 517
    .line 518
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 519
    .line 520
    .line 521
    move-result-object v4

    .line 522
    move-object v12, v4

    .line 523
    check-cast v12, Ljava/lang/String;

    .line 524
    .line 525
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 526
    .line 527
    .line 528
    move-result-object v3

    .line 529
    check-cast v3, Ljava/util/Set;

    .line 530
    .line 531
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 532
    .line 533
    .line 534
    move-result-object v3

    .line 535
    :goto_216
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 536
    .line 537
    .line 538
    move-result v4

    .line 539
    if-eqz v4, :cond_1f9

    .line 540
    .line 541
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 542
    .line 543
    .line 544
    move-result-object v4

    .line 545
    move-object v13, v4

    .line 546
    check-cast v13, Ljava/lang/String;

    .line 547
    .line 548
    iget-object v10, v0, Lcom/android/server/healthconnect/common/logging/EcosystemStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 549
    .line 550
    const/4 v14, 0x0

    .line 551
    const/4 v15, 0x1

    .line 552
    const/16 v11, 0x3d9

    .line 553
    .line 554
    invoke-virtual/range {v10 .. v15}, Landroid/health/HealthFitnessStatsLog;->write(ILjava/lang/String;Ljava/lang/String;II)V

    .line 555
    .line 556
    .line 557
    goto :goto_216

    .line 558
    :cond_22d
    iget-object v2, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mReaderPackageToWriterPackagesPerDataType:Ljava/util/Map;

    .line 559
    .line 560
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 561
    .line 562
    .line 563
    move-result-object v3

    .line 564
    check-cast v2, Ljava/util/HashMap;

    .line 565
    .line 566
    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 567
    .line 568
    .line 569
    move-result-object v2

    .line 570
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 571
    .line 572
    .line 573
    move-result-object v2

    .line 574
    :cond_23d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 575
    .line 576
    .line 577
    move-result v4

    .line 578
    if-eqz v4, :cond_29a

    .line 579
    .line 580
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 581
    .line 582
    .line 583
    move-result-object v4

    .line 584
    check-cast v4, Ljava/util/Map$Entry;

    .line 585
    .line 586
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 587
    .line 588
    .line 589
    move-result-object v5

    .line 590
    move-object v12, v5

    .line 591
    check-cast v12, Ljava/lang/String;

    .line 592
    .line 593
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 594
    .line 595
    .line 596
    move-result-object v4

    .line 597
    check-cast v4, Ljava/util/Map;

    .line 598
    .line 599
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 600
    .line 601
    .line 602
    move-result-object v4

    .line 603
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 604
    .line 605
    .line 606
    move-result-object v4

    .line 607
    :cond_25e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 608
    .line 609
    .line 610
    move-result v5

    .line 611
    if-eqz v5, :cond_23d

    .line 612
    .line 613
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 614
    .line 615
    .line 616
    move-result-object v5

    .line 617
    check-cast v5, Ljava/util/Map$Entry;

    .line 618
    .line 619
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 620
    .line 621
    .line 622
    move-result-object v6

    .line 623
    check-cast v6, Ljava/lang/Integer;

    .line 624
    .line 625
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 626
    .line 627
    .line 628
    move-result v6

    .line 629
    invoke-virtual {v3, v6}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 630
    .line 631
    .line 632
    move-result-object v6

    .line 633
    iget v14, v6, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mLoggingEnum:I

    .line 634
    .line 635
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 636
    .line 637
    .line 638
    move-result-object v5

    .line 639
    check-cast v5, Ljava/util/Set;

    .line 640
    .line 641
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 642
    .line 643
    .line 644
    move-result-object v5

    .line 645
    :goto_284
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 646
    .line 647
    .line 648
    move-result v6

    .line 649
    if-eqz v6, :cond_25e

    .line 650
    .line 651
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 652
    .line 653
    .line 654
    move-result-object v6

    .line 655
    move-object v13, v6

    .line 656
    check-cast v13, Ljava/lang/String;

    .line 657
    .line 658
    iget-object v10, v0, Lcom/android/server/healthconnect/common/logging/EcosystemStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 659
    .line 660
    const/16 v11, 0x3d9

    .line 661
    .line 662
    const/4 v15, 0x0

    .line 663
    invoke-virtual/range {v10 .. v15}, Landroid/health/HealthFitnessStatsLog;->write(ILjava/lang/String;Ljava/lang/String;II)V

    .line 664
    .line 665
    .line 666
    goto :goto_284

    .line 667
    :cond_29a
    iget-object v15, v0, Lcom/android/server/healthconnect/common/logging/EcosystemStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 668
    .line 669
    iget-object v0, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypesReadOrWritten:Ljava/util/Set;

    .line 670
    .line 671
    invoke-static {v0}, Lcom/android/server/healthconnect/common/logging/EcosystemStatsLogger;->convertRecordTypeIdSetToLoggableArray(Ljava/util/Set;)[I

    .line 672
    .line 673
    .line 674
    move-result-object v17

    .line 675
    iget-object v0, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypesRead:Ljava/util/Set;

    .line 676
    .line 677
    invoke-static {v0}, Lcom/android/server/healthconnect/common/logging/EcosystemStatsLogger;->convertRecordTypeIdSetToLoggableArray(Ljava/util/Set;)[I

    .line 678
    .line 679
    .line 680
    move-result-object v18

    .line 681
    iget-object v0, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypesWritten:Ljava/util/Set;

    .line 682
    .line 683
    invoke-static {v0}, Lcom/android/server/healthconnect/common/logging/EcosystemStatsLogger;->convertRecordTypeIdSetToLoggableArray(Ljava/util/Set;)[I

    .line 684
    .line 685
    .line 686
    move-result-object v19

    .line 687
    iget-object v0, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mDataTypeShared:Ljava/util/Set;

    .line 688
    .line 689
    invoke-static {v0}, Lcom/android/server/healthconnect/common/logging/EcosystemStatsLogger;->convertRecordTypeIdSetToLoggableArray(Ljava/util/Set;)[I

    .line 690
    .line 691
    .line 692
    move-result-object v20

    .line 693
    iget-object v0, v1, Lcom/android/server/healthconnect/common/logging/EcosystemStatsCollector;->mReaderPackageToWriterPackages:Ljava/util/Map;

    .line 694
    .line 695
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 696
    .line 697
    .line 698
    move-result-object v0

    .line 699
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 700
    .line 701
    .line 702
    move-result-object v0

    .line 703
    move/from16 v21, v9

    .line 704
    .line 705
    :goto_2c0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 706
    .line 707
    .line 708
    move-result v1

    .line 709
    if-eqz v1, :cond_2d3

    .line 710
    .line 711
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 712
    .line 713
    .line 714
    move-result-object v1

    .line 715
    check-cast v1, Ljava/util/Set;

    .line 716
    .line 717
    invoke-interface {v1}, Ljava/util/Set;->size()I

    .line 718
    .line 719
    .line 720
    move-result v1

    .line 721
    add-int v21, v1, v21

    .line 722
    .line 723
    goto :goto_2c0

    .line 724
    :cond_2d3
    const/16 v16, 0x3da

    .line 725
    .line 726
    invoke-virtual/range {v15 .. v21}, Landroid/health/HealthFitnessStatsLog;->write(I[I[I[I[II)V

    .line 727
    .line 728
    .line 729
    return-void

    .line 730
    :cond_2d9
    move v5, v11

    .line 731
    move v2, v12

    .line 732
    move-wide/from16 v6, v16

    .line 733
    .line 734
    move-object/from16 v4, v20

    .line 735
    .line 736
    move v11, v9

    .line 737
    goto/16 :goto_82

    .line 738
    .line 739
    :goto_2e2
    if-eqz v3, :cond_2ec

    .line 740
    .line 741
    :try_start_2e4
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_2e7
    .catchall {:try_start_2e4 .. :try_end_2e7} :catchall_2e8

    .line 742
    .line 743
    .line 744
    goto :goto_2ec

    .line 745
    :catchall_2e8
    move-exception v0

    .line 746
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 747
    .line 748
    .line 749
    :cond_2ec
    :goto_2ec
    throw v1

    .line 750
    :goto_2ed
    if-eqz v2, :cond_2f7

    .line 751
    .line 752
    :try_start_2ef
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2f2
    .catchall {:try_start_2ef .. :try_end_2f2} :catchall_2f3

    .line 753
    .line 754
    .line 755
    goto :goto_2f7

    .line 756
    :catchall_2f3
    move-exception v0

    .line 757
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 758
    .line 759
    .line 760
    :cond_2f7
    :goto_2f7
    throw v1
.end method
