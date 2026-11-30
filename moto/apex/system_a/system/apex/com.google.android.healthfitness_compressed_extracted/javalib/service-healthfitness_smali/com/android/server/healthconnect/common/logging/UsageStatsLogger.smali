.class public final Lcom/android/server/healthconnect/common/logging/UsageStatsLogger;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mStatsLog:Landroid/health/HealthFitnessStatsLog;


# virtual methods
.method public final log(Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;)V
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v1, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 6
    .line 7
    iget-object v3, v1, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 8
    .line 9
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    new-instance v4, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 13
    .line 14
    const-string v5, "access_logs_table"

    .line 15
    .line 16
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    new-instance v5, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 20
    .line 21
    sget-object v6, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 22
    .line 23
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 24
    .line 25
    .line 26
    const/4 v6, 0x2

    .line 27
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 28
    .line 29
    .line 30
    move-result-object v6

    .line 31
    const/4 v7, 0x0

    .line 32
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 33
    .line 34
    .line 35
    move-result-object v8

    .line 36
    invoke-static {v6, v8}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 37
    .line 38
    .line 39
    move-result-object v6

    .line 40
    const-string v8, "operation_type"

    .line 41
    .line 42
    invoke-virtual {v5, v8, v6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInIntsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 43
    .line 44
    .line 45
    iput-object v5, v4, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 46
    .line 47
    new-instance v5, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 48
    .line 49
    invoke-direct {v5}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 50
    .line 51
    .line 52
    const-string v6, "access_time"

    .line 53
    .line 54
    invoke-virtual {v5, v6, v7}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 55
    .line 56
    .line 57
    iput-object v5, v4, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 58
    .line 59
    const/4 v5, 0x1

    .line 60
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 61
    .line 62
    .line 63
    move-result-object v8

    .line 64
    iput-object v8, v4, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 65
    .line 66
    iget-object v2, v2, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 67
    .line 68
    invoke-virtual {v2, v4}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 69
    .line 70
    .line 71
    move-result-object v2

    .line 72
    const-wide/high16 v8, -0x8000000000000000L

    .line 73
    .line 74
    move-wide v10, v8

    .line 75
    :goto_4a
    :try_start_4a
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    .line 76
    .line 77
    .line 78
    move-result v4

    .line 79
    if-eqz v4, :cond_61

    .line 80
    .line 81
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 82
    .line 83
    .line 84
    move-result v4

    .line 85
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 86
    .line 87
    .line 88
    move-result-wide v12

    .line 89
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(JJ)J

    .line 90
    .line 91
    .line 92
    move-result-wide v10
    :try_end_5c
    .catchall {:try_start_4a .. :try_end_5c} :catchall_5d

    .line 93
    goto :goto_4a

    .line 94
    :catchall_5d
    move-exception v0

    .line 95
    move-object v1, v0

    .line 96
    goto/16 :goto_188

    .line 97
    .line 98
    :cond_61
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 99
    .line 100
    .line 101
    cmp-long v2, v10, v8

    .line 102
    .line 103
    const-string v4, "USER_MOST_RECENT_ACCESS_LOG_TIME"

    .line 104
    .line 105
    if-eqz v2, :cond_71

    .line 106
    .line 107
    invoke-static {v10, v11}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v2

    .line 111
    invoke-virtual {v3, v4, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    :cond_71
    invoke-virtual {v1}, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->getPackagesHoldingHealthPermissions()Ljava/util/Map;

    .line 115
    .line 116
    .line 117
    move-result-object v2

    .line 118
    invoke-interface {v2}, Ljava/util/Map;->size()I

    .line 119
    .line 120
    .line 121
    move-result v6

    .line 122
    iget-object v8, v1, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 123
    .line 124
    iget-object v9, v1, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mHcContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 125
    .line 126
    invoke-virtual {v9}, Landroid/content/ContextWrapper;->getUser()Landroid/os/UserHandle;

    .line 127
    .line 128
    .line 129
    move-result-object v10

    .line 130
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 131
    .line 132
    .line 133
    invoke-static {v9, v10}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackagesCompatibleWithHealthConnect(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/util/List;

    .line 134
    .line 135
    .line 136
    move-result-object v8

    .line 137
    check-cast v8, Ljava/util/ArrayList;

    .line 138
    .line 139
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 140
    .line 141
    .line 142
    move-result v8

    .line 143
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v4

    .line 147
    const-wide/16 v9, 0x1e

    .line 148
    .line 149
    if-eqz v4, :cond_ae

    .line 150
    .line 151
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 152
    .line 153
    .line 154
    move-result-object v11

    .line 155
    sget-object v12, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 156
    .line 157
    invoke-virtual {v11, v9, v10, v12}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    .line 158
    .line 159
    .line 160
    move-result-object v11

    .line 161
    invoke-virtual {v11}, Ljava/time/Instant;->toEpochMilli()J

    .line 162
    .line 163
    .line 164
    move-result-wide v11

    .line 165
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 166
    .line 167
    .line 168
    move-result-wide v13

    .line 169
    cmp-long v4, v11, v13

    .line 170
    .line 171
    if-gtz v4, :cond_ae

    .line 172
    .line 173
    move v4, v5

    .line 174
    goto :goto_af

    .line 175
    :cond_ae
    move v4, v7

    .line 176
    :goto_af
    if-nez v6, :cond_b6

    .line 177
    .line 178
    if-nez v8, :cond_b6

    .line 179
    .line 180
    if-nez v4, :cond_b6

    .line 181
    .line 182
    return-void

    .line 183
    :cond_b6
    const-string v11, "export_period_key"

    .line 184
    .line 185
    invoke-virtual {v3, v11}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object v3

    .line 189
    if-nez v3, :cond_c0

    .line 190
    .line 191
    move v3, v7

    .line 192
    goto :goto_c4

    .line 193
    :cond_c0
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 194
    .line 195
    .line 196
    move-result v3

    .line 197
    :goto_c4
    iget-object v11, v0, Lcom/android/server/healthconnect/common/logging/UsageStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 198
    .line 199
    const/16 v12, 0x397

    .line 200
    .line 201
    invoke-virtual {v11, v12, v3}, Landroid/health/HealthFitnessStatsLog;->write(II)V

    .line 202
    .line 203
    .line 204
    check-cast v2, Ljava/util/HashMap;

    .line 205
    .line 206
    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 207
    .line 208
    .line 209
    move-result-object v2

    .line 210
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 211
    .line 212
    .line 213
    move-result-object v2

    .line 214
    :goto_d5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 215
    .line 216
    .line 217
    move-result v3

    .line 218
    if-eqz v3, :cond_118

    .line 219
    .line 220
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    move-result-object v3

    .line 224
    check-cast v3, Ljava/util/Map$Entry;

    .line 225
    .line 226
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 227
    .line 228
    .line 229
    move-result-object v11

    .line 230
    check-cast v11, Ljava/util/List;

    .line 231
    .line 232
    invoke-interface {v11}, Ljava/util/List;->size()I

    .line 233
    .line 234
    .line 235
    move-result v12

    .line 236
    new-array v12, v12, [Ljava/lang/String;

    .line 237
    .line 238
    move v13, v7

    .line 239
    :goto_ee
    invoke-interface {v11}, Ljava/util/List;->size()I

    .line 240
    .line 241
    .line 242
    move-result v14

    .line 243
    if-ge v13, v14, :cond_10a

    .line 244
    .line 245
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object v14

    .line 249
    check-cast v14, Ljava/lang/String;

    .line 250
    .line 251
    const/16 v15, 0x2e

    .line 252
    .line 253
    invoke-virtual {v14, v15}, Ljava/lang/String;->lastIndexOf(I)I

    .line 254
    .line 255
    .line 256
    move-result v15

    .line 257
    add-int/2addr v15, v5

    .line 258
    invoke-virtual {v14, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v14

    .line 262
    aput-object v14, v12, v13

    .line 263
    .line 264
    add-int/lit8 v13, v13, 0x1

    .line 265
    .line 266
    goto :goto_ee

    .line 267
    :cond_10a
    iget-object v11, v0, Lcom/android/server/healthconnect/common/logging/UsageStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 268
    .line 269
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    move-result-object v3

    .line 273
    check-cast v3, Ljava/lang/String;

    .line 274
    .line 275
    const/16 v13, 0x3c3

    .line 276
    .line 277
    invoke-virtual {v11, v13, v3, v12}, Landroid/health/HealthFitnessStatsLog;->write(ILjava/lang/String;[Ljava/lang/String;)V

    .line 278
    .line 279
    .line 280
    goto :goto_d5

    .line 281
    :cond_118
    iget-object v2, v1, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 282
    .line 283
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 284
    .line 285
    .line 286
    new-instance v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 287
    .line 288
    const-string v5, "medical_data_source_table"

    .line 289
    .line 290
    invoke-direct {v3, v5}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 291
    .line 292
    .line 293
    iget-object v2, v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 294
    .line 295
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 296
    .line 297
    .line 298
    move-result-object v2

    .line 299
    invoke-static {v2, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->count(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)I

    .line 300
    .line 301
    .line 302
    move-result v13

    .line 303
    iget-object v2, v1, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 304
    .line 305
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 306
    .line 307
    .line 308
    new-instance v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 309
    .line 310
    const-string v5, "medical_resource_table"

    .line 311
    .line 312
    invoke-direct {v3, v5}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 313
    .line 314
    .line 315
    iget-object v2, v2, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 316
    .line 317
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 318
    .line 319
    .line 320
    move-result-object v2

    .line 321
    invoke-static {v2, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->count(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)I

    .line 322
    .line 323
    .line 324
    move-result v14

    .line 325
    iget-object v11, v0, Lcom/android/server/healthconnect/common/logging/UsageStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 326
    .line 327
    iget-object v2, v1, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 328
    .line 329
    iget-object v2, v2, Lcom/android/server/healthconnect/common/preferences/PreferencesManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 330
    .line 331
    const-string v3, "phr_last_read_medical_resources_api"

    .line 332
    .line 333
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 334
    .line 335
    .line 336
    move-result-object v2

    .line 337
    const/4 v3, 0x0

    .line 338
    if-nez v2, :cond_154

    .line 339
    .line 340
    goto :goto_15c

    .line 341
    :cond_154
    :try_start_154
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 342
    .line 343
    .line 344
    move-result-wide v15

    .line 345
    invoke-static/range {v15 .. v16}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 346
    .line 347
    .line 348
    move-result-object v3
    :try_end_15c
    .catch Ljava/lang/Exception; {:try_start_154 .. :try_end_15c} :catch_15c

    .line 349
    :catch_15c
    :goto_15c
    if-nez v3, :cond_160

    .line 350
    .line 351
    :goto_15e
    move v15, v7

    .line 352
    goto :goto_174

    .line 353
    :cond_160
    iget-object v2, v1, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 354
    .line 355
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 356
    .line 357
    .line 358
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 359
    .line 360
    .line 361
    move-result-object v2

    .line 362
    sget-object v5, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 363
    .line 364
    invoke-virtual {v2, v9, v10, v5}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    .line 365
    .line 366
    .line 367
    move-result-object v2

    .line 368
    invoke-virtual {v2, v3}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    .line 369
    .line 370
    .line 371
    move-result v7

    .line 372
    goto :goto_15e

    .line 373
    :goto_174
    invoke-virtual {v1}, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->getGrantedPhrAppsCount()J

    .line 374
    .line 375
    .line 376
    move-result-wide v1

    .line 377
    long-to-int v1, v1

    .line 378
    const/16 v12, 0x3d5

    .line 379
    .line 380
    move/from16 v16, v1

    .line 381
    .line 382
    invoke-virtual/range {v11 .. v16}, Landroid/health/HealthFitnessStatsLog;->write(IIIZI)V

    .line 383
    .line 384
    .line 385
    iget-object v0, v0, Lcom/android/server/healthconnect/common/logging/UsageStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 386
    .line 387
    const/16 v1, 0x269

    .line 388
    .line 389
    invoke-virtual {v0, v1, v6, v8, v4}, Landroid/health/HealthFitnessStatsLog;->write(IIIZ)V

    .line 390
    .line 391
    .line 392
    return-void

    .line 393
    :goto_188
    if-eqz v2, :cond_192

    .line 394
    .line 395
    :try_start_18a
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_18d
    .catchall {:try_start_18a .. :try_end_18d} :catchall_18e

    .line 396
    .line 397
    .line 398
    goto :goto_192

    .line 399
    :catchall_18e
    move-exception v0

    .line 400
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 401
    .line 402
    .line 403
    :cond_192
    :goto_192
    throw v1
.end method
