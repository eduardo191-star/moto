.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/TotalCaloriesBurnedRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public final deriveAggregate(Landroid/database/Cursor;Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;Lcom/android/server/healthconnect/storage/TransactionManager;)[D
    .registers 32

    .line 1
    move-object/from16 v0, p2

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    iget-object v2, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTimeSplits:Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;

    .line 6
    .line 7
    invoke-virtual {v2}, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->getIntervals()Ljava/util/List;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    iget-object v3, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 12
    .line 13
    iget-object v4, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 14
    .line 15
    iget-object v4, v4, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mExternalMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 16
    .line 17
    const/16 v5, 0x9

    .line 18
    .line 19
    invoke-virtual {v4, v5}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordCategoryForRecordType(I)I

    .line 20
    .line 21
    .line 22
    move-result v4

    .line 23
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getAppIdPriorityOrder(I)Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    new-instance v4, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;

    .line 28
    .line 29
    iget-boolean v0, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mUseLocalTime:Z

    .line 30
    .line 31
    invoke-direct {v4, v3, v0}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;-><init>(Ljava/util/List;Z)V

    .line 32
    .line 33
    .line 34
    move-object v5, v2

    .line 35
    check-cast v5, Ljava/util/ArrayList;

    .line 36
    .line 37
    const/4 v10, 0x0

    .line 38
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v6

    .line 42
    check-cast v6, Landroid/util/Pair;

    .line 43
    .line 44
    iget-object v6, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v6, Ljava/lang/Long;

    .line 47
    .line 48
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 49
    .line 50
    .line 51
    move-result-wide v13

    .line 52
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 53
    .line 54
    .line 55
    move-result v6

    .line 56
    const/4 v7, 0x1

    .line 57
    sub-int/2addr v6, v7

    .line 58
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v6

    .line 62
    check-cast v6, Landroid/util/Pair;

    .line 63
    .line 64
    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast v6, Ljava/lang/Long;

    .line 67
    .line 68
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 69
    .line 70
    .line 71
    move-result-wide v15

    .line 72
    if-eqz v0, :cond_4f

    .line 73
    .line 74
    const-string v6, "local_date_time"

    .line 75
    .line 76
    const-string v8, "local_date_time_start_time"

    .line 77
    .line 78
    :goto_4d
    move-object v12, v8

    .line 79
    goto :goto_54

    .line 80
    :cond_4f
    const-string v6, "time"

    .line 81
    .line 82
    const-string v8, "start_time"

    .line 83
    .line 84
    goto :goto_4d

    .line 85
    :goto_54
    new-instance v8, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 86
    .line 87
    const-string v9, "active_calories_burned_record_table"

    .line 88
    .line 89
    invoke-direct {v8, v9}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    new-instance v11, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 93
    .line 94
    sget-object v9, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 95
    .line 96
    invoke-direct {v11, v9}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 97
    .line 98
    .line 99
    invoke-virtual/range {v11 .. v16}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereBetweenTimeClause(Ljava/lang/String;JJ)V

    .line 100
    .line 101
    .line 102
    iput-object v11, v8, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 103
    .line 104
    new-instance v11, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 105
    .line 106
    invoke-direct {v11}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v11, v12, v7}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 110
    .line 111
    .line 112
    iput-object v11, v8, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 113
    .line 114
    invoke-virtual {v1, v8}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 115
    .line 116
    .line 117
    move-result-object v18

    .line 118
    new-instance v8, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 119
    .line 120
    const-string v11, "basal_metabolic_rate_record_table"

    .line 121
    .line 122
    invoke-direct {v8, v11}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    new-instance v11, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 126
    .line 127
    invoke-direct {v11, v9}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 128
    .line 129
    .line 130
    move-object v12, v6

    .line 131
    invoke-virtual/range {v11 .. v16}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereBetweenTimeClause(Ljava/lang/String;JJ)V

    .line 132
    .line 133
    .line 134
    iput-object v11, v8, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 135
    .line 136
    new-instance v6, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 137
    .line 138
    invoke-direct {v6}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v6, v12, v7}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 142
    .line 143
    .line 144
    iput-object v6, v8, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 145
    .line 146
    invoke-virtual {v1, v8}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 147
    .line 148
    .line 149
    move-result-object v11

    .line 150
    new-instance v13, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;

    .line 151
    .line 152
    invoke-direct {v13, v3, v0}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;-><init>(Ljava/util/List;Z)V

    .line 153
    .line 154
    .line 155
    new-instance v0, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;

    .line 156
    .line 157
    invoke-direct {v0, v11, v12, v1}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;-><init>(Landroid/database/Cursor;Ljava/lang/String;Lcom/android/server/healthconnect/storage/TransactionManager;)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 161
    .line 162
    .line 163
    move-result v1

    .line 164
    new-array v1, v1, [D

    .line 165
    .line 166
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 167
    .line 168
    .line 169
    move-result-object v2

    .line 170
    move v3, v10

    .line 171
    :goto_aa
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 172
    .line 173
    .line 174
    move-result v5

    .line 175
    if-eqz v5, :cond_232

    .line 176
    .line 177
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v5

    .line 181
    check-cast v5, Landroid/util/Pair;

    .line 182
    .line 183
    iget-object v6, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 184
    .line 185
    check-cast v6, Ljava/lang/Long;

    .line 186
    .line 187
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 188
    .line 189
    .line 190
    move-result-wide v8

    .line 191
    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 192
    .line 193
    check-cast v5, Ljava/lang/Long;

    .line 194
    .line 195
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    .line 196
    .line 197
    .line 198
    move-result-wide v5

    .line 199
    move v12, v7

    .line 200
    move-wide/from16 v26, v5

    .line 201
    .line 202
    move-object/from16 v5, p1

    .line 203
    .line 204
    move-wide v6, v8

    .line 205
    move-wide/from16 v8, v26

    .line 206
    .line 207
    invoke-virtual/range {v4 .. v9}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->readCursor(Landroid/database/Cursor;JJ)Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;

    .line 208
    .line 209
    .line 210
    move-result-object v14

    .line 211
    iget-object v5, v14, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;->mRecordDataList:Ljava/util/List;

    .line 212
    .line 213
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 214
    .line 215
    .line 216
    move-result-object v5

    .line 217
    const-wide/16 v15, 0x0

    .line 218
    .line 219
    move-wide/from16 v23, v15

    .line 220
    .line 221
    :goto_dc
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 222
    .line 223
    .line 224
    move-result v17

    .line 225
    if-eqz v17, :cond_f8

    .line 226
    .line 227
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    move-result-object v17

    .line 231
    move/from16 p0, v12

    .line 232
    .line 233
    move-object/from16 v12, v17

    .line 234
    .line 235
    check-cast v12, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 236
    .line 237
    move-object/from16 v25, v11

    .line 238
    .line 239
    iget-wide v10, v12, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->value:D

    .line 240
    .line 241
    add-double v23, v23, v10

    .line 242
    .line 243
    move/from16 v12, p0

    .line 244
    .line 245
    move-object/from16 v11, v25

    .line 246
    .line 247
    const/4 v10, 0x0

    .line 248
    goto :goto_dc

    .line 249
    :cond_f8
    move-object/from16 v25, v11

    .line 250
    .line 251
    move/from16 p0, v12

    .line 252
    .line 253
    invoke-static {v6, v7}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 254
    .line 255
    .line 256
    move-result-object v5

    .line 257
    invoke-static {v8, v9}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 258
    .line 259
    .line 260
    move-result-object v6

    .line 261
    new-instance v7, Ljava/util/ArrayList;

    .line 262
    .line 263
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 264
    .line 265
    .line 266
    iget-object v8, v14, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;->mRecordDataList:Ljava/util/List;

    .line 267
    .line 268
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    .line 269
    .line 270
    .line 271
    move-result v8

    .line 272
    if-eqz v8, :cond_122

    .line 273
    .line 274
    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 275
    .line 276
    .line 277
    move-result v8

    .line 278
    if-nez v8, :cond_11f

    .line 279
    .line 280
    new-instance v8, Landroid/util/Pair;

    .line 281
    .line 282
    invoke-direct {v8, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 283
    .line 284
    .line 285
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 286
    .line 287
    .line 288
    :cond_11f
    const/4 v9, 0x0

    .line 289
    goto/16 :goto_1af

    .line 290
    .line 291
    :cond_122
    iget-object v8, v14, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;->mRecordDataList:Ljava/util/List;

    .line 292
    .line 293
    check-cast v8, Ljava/util/ArrayList;

    .line 294
    .line 295
    const/4 v9, 0x0

    .line 296
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 297
    .line 298
    .line 299
    move-result-object v8

    .line 300
    check-cast v8, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 301
    .line 302
    iget-object v8, v8, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 303
    .line 304
    invoke-virtual {v5, v8}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    .line 305
    .line 306
    .line 307
    move-result v8

    .line 308
    if-eqz v8, :cond_149

    .line 309
    .line 310
    new-instance v8, Landroid/util/Pair;

    .line 311
    .line 312
    iget-object v10, v14, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;->mRecordDataList:Ljava/util/List;

    .line 313
    .line 314
    check-cast v10, Ljava/util/ArrayList;

    .line 315
    .line 316
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 317
    .line 318
    .line 319
    move-result-object v10

    .line 320
    check-cast v10, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 321
    .line 322
    iget-object v10, v10, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 323
    .line 324
    invoke-direct {v8, v5, v10}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 325
    .line 326
    .line 327
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 328
    .line 329
    .line 330
    :cond_149
    move v5, v9

    .line 331
    :cond_14a
    :goto_14a
    iget-object v8, v14, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;->mRecordDataList:Ljava/util/List;

    .line 332
    .line 333
    check-cast v8, Ljava/util/ArrayList;

    .line 334
    .line 335
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 336
    .line 337
    .line 338
    move-result v8

    .line 339
    add-int/lit8 v8, v8, -0x1

    .line 340
    .line 341
    iget-object v10, v14, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;->mRecordDataList:Ljava/util/List;

    .line 342
    .line 343
    if-ge v5, v8, :cond_17f

    .line 344
    .line 345
    check-cast v10, Ljava/util/ArrayList;

    .line 346
    .line 347
    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 348
    .line 349
    .line 350
    move-result-object v8

    .line 351
    check-cast v8, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 352
    .line 353
    iget-object v8, v8, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 354
    .line 355
    iget-object v10, v14, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;->mRecordDataList:Ljava/util/List;

    .line 356
    .line 357
    add-int/lit8 v5, v5, 0x1

    .line 358
    .line 359
    check-cast v10, Ljava/util/ArrayList;

    .line 360
    .line 361
    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 362
    .line 363
    .line 364
    move-result-object v10

    .line 365
    check-cast v10, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 366
    .line 367
    iget-object v10, v10, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->startTime:Ljava/time/Instant;

    .line 368
    .line 369
    invoke-virtual {v10, v8}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 370
    .line 371
    .line 372
    move-result v11

    .line 373
    if-eqz v11, :cond_14a

    .line 374
    .line 375
    new-instance v11, Landroid/util/Pair;

    .line 376
    .line 377
    invoke-direct {v11, v8, v10}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 378
    .line 379
    .line 380
    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 381
    .line 382
    .line 383
    goto :goto_14a

    .line 384
    :cond_17f
    check-cast v10, Ljava/util/ArrayList;

    .line 385
    .line 386
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 387
    .line 388
    .line 389
    move-result v5

    .line 390
    add-int/lit8 v5, v5, -0x1

    .line 391
    .line 392
    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 393
    .line 394
    .line 395
    move-result-object v5

    .line 396
    check-cast v5, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 397
    .line 398
    iget-object v5, v5, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 399
    .line 400
    invoke-virtual {v6, v5}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 401
    .line 402
    .line 403
    move-result v5

    .line 404
    if-eqz v5, :cond_1af

    .line 405
    .line 406
    new-instance v5, Landroid/util/Pair;

    .line 407
    .line 408
    iget-object v8, v14, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;->mRecordDataList:Ljava/util/List;

    .line 409
    .line 410
    check-cast v8, Ljava/util/ArrayList;

    .line 411
    .line 412
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 413
    .line 414
    .line 415
    move-result v10

    .line 416
    add-int/lit8 v10, v10, -0x1

    .line 417
    .line 418
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 419
    .line 420
    .line 421
    move-result-object v8

    .line 422
    check-cast v8, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 423
    .line 424
    iget-object v8, v8, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->endTime:Ljava/time/Instant;

    .line 425
    .line 426
    invoke-direct {v5, v8, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 427
    .line 428
    .line 429
    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 430
    .line 431
    .line 432
    :cond_1af
    :goto_1af
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 433
    .line 434
    .line 435
    move-result v5

    .line 436
    if-lez v5, :cond_21c

    .line 437
    .line 438
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 439
    .line 440
    .line 441
    move-result v5

    .line 442
    move v6, v9

    .line 443
    move-wide v10, v15

    .line 444
    :goto_1bb
    if-ge v6, v5, :cond_212

    .line 445
    .line 446
    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 447
    .line 448
    .line 449
    move-result-object v8

    .line 450
    add-int/lit8 v6, v6, 0x1

    .line 451
    .line 452
    check-cast v8, Landroid/util/Pair;

    .line 453
    .line 454
    iget-object v12, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 455
    .line 456
    check-cast v12, Ljava/time/Instant;

    .line 457
    .line 458
    invoke-virtual {v12}, Ljava/time/Instant;->toEpochMilli()J

    .line 459
    .line 460
    .line 461
    move-result-wide v19

    .line 462
    iget-object v8, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 463
    .line 464
    check-cast v8, Ljava/time/Instant;

    .line 465
    .line 466
    invoke-virtual {v8}, Ljava/time/Instant;->toEpochMilli()J

    .line 467
    .line 468
    .line 469
    move-result-wide v21

    .line 470
    move-object/from16 v17, v13

    .line 471
    .line 472
    invoke-virtual/range {v17 .. v22}, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil;->readCursor(Landroid/database/Cursor;JJ)Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;

    .line 473
    .line 474
    .line 475
    move-result-object v8

    .line 476
    move-wide/from16 v12, v19

    .line 477
    .line 478
    move-wide/from16 v19, v10

    .line 479
    .line 480
    move-wide/from16 v9, v21

    .line 481
    .line 482
    iget-object v8, v8, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$MergeResult;->mRecordDataList:Ljava/util/List;

    .line 483
    .line 484
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 485
    .line 486
    .line 487
    move-result-object v8

    .line 488
    move-wide/from16 v21, v15

    .line 489
    .line 490
    :goto_1e9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 491
    .line 492
    .line 493
    move-result v11

    .line 494
    if-eqz v11, :cond_200

    .line 495
    .line 496
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 497
    .line 498
    .line 499
    move-result-object v11

    .line 500
    check-cast v11, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;

    .line 501
    .line 502
    move-object v14, v1

    .line 503
    move-object/from16 p3, v2

    .line 504
    .line 505
    iget-wide v1, v11, Lcom/android/server/healthconnect/fitness/utils/MergeDataUtil$RecordData;->value:D

    .line 506
    .line 507
    add-double v21, v21, v1

    .line 508
    .line 509
    move-object/from16 v2, p3

    .line 510
    .line 511
    move-object v1, v14

    .line 512
    goto :goto_1e9

    .line 513
    :cond_200
    move-object v14, v1

    .line 514
    move-object/from16 p3, v2

    .line 515
    .line 516
    invoke-virtual {v0, v12, v13, v9, v10}, Lcom/android/server/healthconnect/fitness/utils/DeriveBasalCaloriesBurnedUtil;->getBasalCaloriesBurned(JJ)D

    .line 517
    .line 518
    .line 519
    move-result-wide v1

    .line 520
    add-double v1, v1, v21

    .line 521
    .line 522
    add-double v10, v1, v19

    .line 523
    .line 524
    move-object/from16 v2, p3

    .line 525
    .line 526
    move-object v1, v14

    .line 527
    move-object/from16 v13, v17

    .line 528
    .line 529
    const/4 v9, 0x0

    .line 530
    goto :goto_1bb

    .line 531
    :cond_212
    move-object v14, v1

    .line 532
    move-object/from16 p3, v2

    .line 533
    .line 534
    move-wide/from16 v19, v10

    .line 535
    .line 536
    move-object/from16 v17, v13

    .line 537
    .line 538
    add-double v23, v23, v19

    .line 539
    .line 540
    goto :goto_221

    .line 541
    :cond_21c
    move-object v14, v1

    .line 542
    move-object/from16 p3, v2

    .line 543
    .line 544
    move-object/from16 v17, v13

    .line 545
    .line 546
    :goto_221
    add-int/lit8 v1, v3, 0x1

    .line 547
    .line 548
    aput-wide v23, v14, v3

    .line 549
    .line 550
    move/from16 v7, p0

    .line 551
    .line 552
    move-object/from16 v2, p3

    .line 553
    .line 554
    move v3, v1

    .line 555
    move-object v1, v14

    .line 556
    move-object/from16 v13, v17

    .line 557
    .line 558
    move-object/from16 v11, v25

    .line 559
    .line 560
    const/4 v10, 0x0

    .line 561
    goto/16 :goto_aa

    .line 562
    .line 563
    :cond_232
    move-object v14, v1

    .line 564
    move-object/from16 v25, v11

    .line 565
    .line 566
    if-eqz v18, :cond_23a

    .line 567
    .line 568
    invoke-interface/range {v18 .. v18}, Landroid/database/Cursor;->close()V

    .line 569
    .line 570
    .line 571
    :cond_23a
    invoke-interface/range {v25 .. v25}, Landroid/database/Cursor;->close()V

    .line 572
    .line 573
    .line 574
    return-object v14
.end method

.method public final getAggregateParams(Landroid/health/connect/datatypes/AggregationType;)Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const/16 p1, 0x3b

    .line 6
    .line 7
    if-eq p0, p1, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return-object p0

    .line 11
    :cond_a
    new-instance p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;

    .line 12
    .line 13
    new-instance p1, Ljava/util/ArrayList;

    .line 14
    .line 15
    const-string v0, "energy"

    .line 16
    .line 17
    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 22
    .line 23
    .line 24
    const/4 v0, 0x1

    .line 25
    const-string v1, "total_calories_burned_record_table"

    .line 26
    .line 27
    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    .line 28
    .line 29
    .line 30
    return-object p0
.end method

.method public final getDerivedAggregateResult(Landroid/database/Cursor;Landroid/health/connect/datatypes/AggregationType;DLjava/util/Set;)Landroid/health/connect/AggregateResult;
    .registers 7

    .line 1
    invoke-virtual {p2}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    const/16 v0, 0x3b

    .line 6
    .line 7
    if-eq p2, v0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return-object p0

    .line 11
    :cond_a
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;->getZoneOffset(Landroid/database/Cursor;)Ljava/time/ZoneOffset;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    new-instance p1, Landroid/health/connect/AggregateResult;

    .line 19
    .line 20
    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    invoke-direct {p1, p2, p0, p5}, Landroid/health/connect/AggregateResult;-><init>(Ljava/lang/Object;Ljava/time/ZoneOffset;Ljava/util/Set;)V

    .line 25
    .line 26
    .line 27
    return-object p1
.end method

.method public final getIntervalRecordColumnInfo()Ljava/util/List;
    .registers 3

    .line 1
    new-instance p0, Landroid/util/Pair;

    .line 2
    .line 3
    const-string v0, "energy"

    .line 4
    .line 5
    const-string v1, "REAL"

    .line 6
    .line 7
    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "total_calories_burned_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
    .registers 5

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->getEnergy()D

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const-string p2, "energy"

    .line 12
    .line 13
    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 4

    .line 1
    new-instance p0, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v0, "energy"

    .line 7
    .line 8
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorDouble(Landroid/database/Cursor;Ljava/lang/String;)D

    .line 9
    .line 10
    .line 11
    move-result-wide v0

    .line 12
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->setEnergy(D)Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method
