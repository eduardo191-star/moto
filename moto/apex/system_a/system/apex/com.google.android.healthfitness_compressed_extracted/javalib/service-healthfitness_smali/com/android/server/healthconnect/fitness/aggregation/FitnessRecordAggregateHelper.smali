.class public final Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

.field public mAggregationTypeIdMapper:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field public mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

.field public mReadAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# virtual methods
.method public final aggregateRecords(Ljava/lang/String;Landroid/health/connect/aidl/AggregateDataRequestParcel;JZ)Landroid/health/connect/aidl/AggregateDataResponseParcel;
    .registers 38

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v8, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 4
    .line 5
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    .line 10
    .line 11
    .line 12
    move-result-wide v13

    .line 13
    new-instance v15, Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getAggregateIds()[I

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    array-length v1, v1

    .line 20
    invoke-direct {v15, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 21
    .line 22
    .line 23
    new-instance v1, Ljava/util/HashSet;

    .line 24
    .line 25
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 26
    .line 27
    .line 28
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getAggregateIds()[I

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    array-length v3, v2

    .line 33
    const/16 v16, 0x0

    .line 34
    .line 35
    move/from16 v4, v16

    .line 36
    .line 37
    :goto_24
    if-ge v4, v3, :cond_179

    .line 38
    .line 39
    aget v6, v2, v4

    .line 40
    .line 41
    iget-object v7, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mAggregationTypeIdMapper:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    .line 42
    .line 43
    invoke-virtual {v7, v6}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->getAggregationTypeFor(I)Landroid/health/connect/datatypes/AggregationType;

    .line 44
    .line 45
    .line 46
    move-result-object v6

    .line 47
    invoke-virtual {v6}, Landroid/health/connect/datatypes/AggregationType;->getApplicableRecordTypeId()I

    .line 48
    .line 49
    .line 50
    move-result v7

    .line 51
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object v9

    .line 55
    invoke-interface {v1, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    iget-object v9, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 59
    .line 60
    invoke-virtual {v9, v7}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 61
    .line 62
    .line 63
    move-result-object v7

    .line 64
    iget-object v7, v7, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 65
    .line 66
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getStartTime()J

    .line 67
    .line 68
    .line 69
    move-result-wide v9

    .line 70
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getEndTime()J

    .line 71
    .line 72
    .line 73
    move-result-wide v11

    .line 74
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getDuration()Ljava/time/Duration;

    .line 75
    .line 76
    .line 77
    move-result-object v17

    .line 78
    const/16 v18, 0x0

    .line 79
    .line 80
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getPeriod()Ljava/time/Period;

    .line 81
    .line 82
    .line 83
    move-result-object v5

    .line 84
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    .line 85
    .line 86
    .line 87
    move-result-object v19

    .line 88
    const/16 v20, 0x1

    .line 89
    .line 90
    if-eqz v5, :cond_d0

    .line 91
    .line 92
    check-cast v19, Landroid/health/connect/LocalTimeRangeFilter;

    .line 93
    .line 94
    move-object/from16 v21, v1

    .line 95
    .line 96
    invoke-virtual/range {v19 .. v19}, Landroid/health/connect/LocalTimeRangeFilter;->getStartTime()Ljava/time/LocalDateTime;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    move-object/from16 v22, v2

    .line 101
    .line 102
    invoke-virtual/range {v19 .. v19}, Landroid/health/connect/LocalTimeRangeFilter;->getEndTime()Ljava/time/LocalDateTime;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    move/from16 v23, v3

    .line 107
    .line 108
    new-instance v3, Ljava/util/ArrayList;

    .line 109
    .line 110
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 111
    .line 112
    .line 113
    invoke-static {v1}, Landroid/health/connect/TimeRangeFilterHelper;->getMillisOfLocalTime(Ljava/time/LocalDateTime;)J

    .line 114
    .line 115
    .line 116
    move-result-wide v24

    .line 117
    move/from16 v26, v4

    .line 118
    .line 119
    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 120
    .line 121
    .line 122
    move-result-object v4

    .line 123
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    invoke-virtual {v1, v5}, Ljava/time/LocalDateTime;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/LocalDateTime;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    :goto_81
    invoke-virtual {v1, v2}, Ljava/time/LocalDateTime;->isAfter(Ljava/time/chrono/ChronoLocalDateTime;)Z

    .line 131
    .line 132
    .line 133
    move-result v4

    .line 134
    if-nez v4, :cond_a9

    .line 135
    .line 136
    invoke-static {v1}, Landroid/health/connect/TimeRangeFilterHelper;->getMillisOfLocalTime(Ljava/time/LocalDateTime;)J

    .line 137
    .line 138
    .line 139
    move-result-wide v24

    .line 140
    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 141
    .line 142
    .line 143
    move-result-object v4

    .line 144
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    invoke-virtual {v1, v5}, Ljava/time/LocalDateTime;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/LocalDateTime;

    .line 148
    .line 149
    .line 150
    move-result-object v1

    .line 151
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 152
    .line 153
    .line 154
    move-result v4

    .line 155
    move-object/from16 v17, v1

    .line 156
    .line 157
    const/16 v1, 0x1388

    .line 158
    .line 159
    if-gt v4, v1, :cond_a3

    .line 160
    .line 161
    move-object/from16 v1, v17

    .line 162
    .line 163
    goto :goto_81

    .line 164
    :cond_a3
    const-string v0, "Number of groups must not exceed 5000"

    .line 165
    .line 166
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 167
    .line 168
    .line 169
    return-object v18

    .line 170
    :cond_a9
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 171
    .line 172
    .line 173
    move-result v1

    .line 174
    add-int/lit8 v1, v1, -0x1

    .line 175
    .line 176
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    move-result-object v1

    .line 180
    check-cast v1, Ljava/lang/Long;

    .line 181
    .line 182
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 183
    .line 184
    .line 185
    move-result-wide v4

    .line 186
    invoke-static {v2}, Landroid/health/connect/TimeRangeFilterHelper;->getMillisOfLocalTime(Ljava/time/LocalDateTime;)J

    .line 187
    .line 188
    .line 189
    move-result-wide v17

    .line 190
    cmp-long v1, v4, v17

    .line 191
    .line 192
    if-gez v1, :cond_cc

    .line 193
    .line 194
    invoke-static {v2}, Landroid/health/connect/TimeRangeFilterHelper;->getMillisOfLocalTime(Ljava/time/LocalDateTime;)J

    .line 195
    .line 196
    .line 197
    move-result-wide v1

    .line 198
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 199
    .line 200
    .line 201
    move-result-object v1

    .line 202
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    :cond_cc
    :goto_cc
    move/from16 v1, v20

    .line 206
    .line 207
    goto/16 :goto_141

    .line 208
    .line 209
    :cond_d0
    move-object/from16 v21, v1

    .line 210
    .line 211
    move-object/from16 v22, v2

    .line 212
    .line 213
    move/from16 v23, v3

    .line 214
    .line 215
    move/from16 v26, v4

    .line 216
    .line 217
    if-eqz v17, :cond_133

    .line 218
    .line 219
    invoke-static/range {v19 .. v19}, Landroid/health/connect/TimeRangeFilterHelper;->getFilterStartTimeMillis(Landroid/health/connect/TimeRangeFilter;)J

    .line 220
    .line 221
    .line 222
    move-result-wide v1

    .line 223
    invoke-static/range {v19 .. v19}, Landroid/health/connect/TimeRangeFilterHelper;->getFilterEndTimeMillis(Landroid/health/connect/TimeRangeFilter;)J

    .line 224
    .line 225
    .line 226
    move-result-wide v3

    .line 227
    invoke-virtual/range {v17 .. v17}, Ljava/time/Duration;->toMillis()J

    .line 228
    .line 229
    .line 230
    move-result-wide v24

    .line 231
    sub-long v27, v3, v1

    .line 232
    .line 233
    div-long v27, v27, v24

    .line 234
    .line 235
    const-wide/16 v29, 0x1388

    .line 236
    .line 237
    cmp-long v5, v27, v29

    .line 238
    .line 239
    if-gtz v5, :cond_12d

    .line 240
    .line 241
    new-instance v5, Ljava/util/ArrayList;

    .line 242
    .line 243
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 244
    .line 245
    .line 246
    move-wide/from16 v27, v1

    .line 247
    .line 248
    invoke-static/range {v27 .. v28}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 249
    .line 250
    .line 251
    move-result-object v1

    .line 252
    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 253
    .line 254
    .line 255
    add-long v1, v27, v24

    .line 256
    .line 257
    :goto_100
    cmp-long v17, v1, v3

    .line 258
    .line 259
    if-gtz v17, :cond_110

    .line 260
    .line 261
    move-wide/from16 v17, v1

    .line 262
    .line 263
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 264
    .line 265
    .line 266
    move-result-object v1

    .line 267
    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 268
    .line 269
    .line 270
    add-long v1, v17, v24

    .line 271
    .line 272
    goto :goto_100

    .line 273
    :cond_110
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 274
    .line 275
    .line 276
    move-result v1

    .line 277
    add-int/lit8 v1, v1, -0x1

    .line 278
    .line 279
    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 280
    .line 281
    .line 282
    move-result-object v1

    .line 283
    check-cast v1, Ljava/lang/Long;

    .line 284
    .line 285
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 286
    .line 287
    .line 288
    move-result-wide v1

    .line 289
    cmp-long v1, v1, v3

    .line 290
    .line 291
    if-gez v1, :cond_12b

    .line 292
    .line 293
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 294
    .line 295
    .line 296
    move-result-object v1

    .line 297
    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 298
    .line 299
    .line 300
    :cond_12b
    move-object v3, v5

    .line 301
    goto :goto_cc

    .line 302
    :cond_12d
    const-string v0, "Number of buckets must not exceed 5000"

    .line 303
    .line 304
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 305
    .line 306
    .line 307
    return-object v18

    .line 308
    :cond_133
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 309
    .line 310
    .line 311
    move-result-object v1

    .line 312
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 313
    .line 314
    .line 315
    move-result-object v2

    .line 316
    invoke-static {v1, v2}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 317
    .line 318
    .line 319
    move-result-object v3

    .line 320
    move/from16 v1, v16

    .line 321
    .line 322
    :goto_141
    new-instance v2, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;

    .line 323
    .line 324
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 325
    .line 326
    .line 327
    iput-wide v9, v2, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mStartTime:J

    .line 328
    .line 329
    iput-wide v11, v2, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mEndTime:J

    .line 330
    .line 331
    iput-boolean v1, v2, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mShouldGroupBy:Z

    .line 332
    .line 333
    iput-object v3, v2, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mTimeSplits:Ljava/util/List;

    .line 334
    .line 335
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 336
    .line 337
    .line 338
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getPackageFilters()Ljava/util/List;

    .line 339
    .line 340
    .line 341
    move-result-object v4

    .line 342
    iget-object v5, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 343
    .line 344
    move-object v9, v2

    .line 345
    move-object v2, v6

    .line 346
    iget-object v6, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 347
    .line 348
    move-object v1, v7

    .line 349
    iget-object v7, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 350
    .line 351
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->useLocalTimeFilter()Z

    .line 352
    .line 353
    .line 354
    move-result v12

    .line 355
    move-object/from16 v3, p1

    .line 356
    .line 357
    move-wide/from16 v10, p3

    .line 358
    .line 359
    move-object/from16 v31, v21

    .line 360
    .line 361
    invoke-virtual/range {v1 .. v12}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getAggregateRecordRequest(Landroid/health/connect/datatypes/AggregationType;Ljava/lang/String;Ljava/util/List;Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;JZ)Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;

    .line 362
    .line 363
    .line 364
    move-result-object v1

    .line 365
    invoke-interface {v15, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 366
    .line 367
    .line 368
    add-int/lit8 v4, v26, 0x1

    .line 369
    .line 370
    move-object/from16 v2, v22

    .line 371
    .line 372
    move/from16 v3, v23

    .line 373
    .line 374
    move-object/from16 v1, v31

    .line 375
    .line 376
    goto/16 :goto_24

    .line 377
    .line 378
    :cond_179
    move-object/from16 v31, v1

    .line 379
    .line 380
    const/16 v18, 0x0

    .line 381
    .line 382
    new-instance v1, Landroid/util/ArrayMap;

    .line 383
    .line 384
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 385
    .line 386
    .line 387
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    .line 388
    .line 389
    .line 390
    move-result v2

    .line 391
    move/from16 v3, v16

    .line 392
    .line 393
    move-object/from16 v5, v18

    .line 394
    .line 395
    :goto_18a
    if-ge v3, v2, :cond_1c9

    .line 396
    .line 397
    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 398
    .line 399
    .line 400
    move-result-object v4

    .line 401
    add-int/lit8 v3, v3, 0x1

    .line 402
    .line 403
    check-cast v4, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;

    .line 404
    .line 405
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    .line 406
    .line 407
    .line 408
    move-result-object v6

    .line 409
    new-instance v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;

    .line 410
    .line 411
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 412
    .line 413
    .line 414
    iput-object v0, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;

    .line 415
    .line 416
    iput-object v4, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;

    .line 417
    .line 418
    move/from16 v9, p5

    .line 419
    .line 420
    iput-boolean v9, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$2:Z

    .line 421
    .line 422
    move-object/from16 v10, p1

    .line 423
    .line 424
    iput-object v10, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    .line 425
    .line 426
    iput-wide v13, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$4:J

    .line 427
    .line 428
    iput-object v6, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$5:Landroid/health/connect/TimeRangeFilter;

    .line 429
    .line 430
    move-object/from16 v6, v31

    .line 431
    .line 432
    iput-object v6, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->f$6:Ljava/util/Set;

    .line 433
    .line 434
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 435
    .line 436
    .line 437
    invoke-virtual {v8}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 438
    .line 439
    .line 440
    move-result-object v11

    .line 441
    invoke-virtual {v7, v11}, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper$$ExternalSyntheticLambda0;->run(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Object;

    .line 442
    .line 443
    .line 444
    move-result-object v7

    .line 445
    check-cast v7, Ljava/util/List;

    .line 446
    .line 447
    if-nez v5, :cond_1c1

    .line 448
    .line 449
    move-object v5, v7

    .line 450
    :cond_1c1
    iget-object v4, v4, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAggregationType:Landroid/health/connect/datatypes/AggregationType;

    .line 451
    .line 452
    invoke-virtual {v1, v4, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    .line 454
    .line 455
    move-object/from16 v31, v6

    .line 456
    .line 457
    goto :goto_18a

    .line 458
    :cond_1c9
    if-nez v5, :cond_1ce

    .line 459
    .line 460
    move/from16 v2, v16

    .line 461
    .line 462
    goto :goto_1d2

    .line 463
    :cond_1ce
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 464
    .line 465
    .line 466
    move-result v2

    .line 467
    :goto_1d2
    new-instance v3, Ljava/util/ArrayList;

    .line 468
    .line 469
    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 470
    .line 471
    .line 472
    move/from16 v4, v16

    .line 473
    .line 474
    :goto_1d9
    if-ge v4, v2, :cond_21c

    .line 475
    .line 476
    new-instance v5, Landroid/util/ArrayMap;

    .line 477
    .line 478
    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    .line 479
    .line 480
    .line 481
    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 482
    .line 483
    .line 484
    move-result-object v6

    .line 485
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 486
    .line 487
    .line 488
    move-result-object v6

    .line 489
    :goto_1e8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 490
    .line 491
    .line 492
    move-result v7

    .line 493
    if-eqz v7, :cond_211

    .line 494
    .line 495
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 496
    .line 497
    .line 498
    move-result-object v7

    .line 499
    check-cast v7, Landroid/health/connect/datatypes/AggregationType;

    .line 500
    .line 501
    iget-object v8, v0, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mAggregationTypeIdMapper:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    .line 502
    .line 503
    invoke-virtual {v8, v7}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->getIdFor(Landroid/health/connect/datatypes/AggregationType;)I

    .line 504
    .line 505
    .line 506
    move-result v8

    .line 507
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 508
    .line 509
    .line 510
    move-result-object v8

    .line 511
    invoke-virtual {v1, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    .line 513
    .line 514
    move-result-object v7

    .line 515
    check-cast v7, Ljava/util/List;

    .line 516
    .line 517
    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 518
    .line 519
    .line 520
    invoke-interface {v7, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 521
    .line 522
    .line 523
    move-result-object v7

    .line 524
    check-cast v7, Landroid/health/connect/AggregateResult;

    .line 525
    .line 526
    invoke-virtual {v5, v8, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    .line 528
    .line 529
    goto :goto_1e8

    .line 530
    :cond_211
    new-instance v6, Landroid/health/connect/AggregateRecordsResponse;

    .line 531
    .line 532
    invoke-direct {v6, v5}, Landroid/health/connect/AggregateRecordsResponse;-><init>(Ljava/util/Map;)V

    .line 533
    .line 534
    .line 535
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 536
    .line 537
    .line 538
    add-int/lit8 v4, v4, 0x1

    .line 539
    .line 540
    goto :goto_1d9

    .line 541
    :cond_21c
    new-instance v0, Landroid/health/connect/aidl/AggregateDataResponseParcel;

    .line 542
    .line 543
    invoke-direct {v0, v3}, Landroid/health/connect/aidl/AggregateDataResponseParcel;-><init>(Ljava/util/List;)V

    .line 544
    .line 545
    .line 546
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getPeriod()Ljava/time/Period;

    .line 547
    .line 548
    .line 549
    move-result-object v1

    .line 550
    if-eqz v1, :cond_233

    .line 551
    .line 552
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getPeriod()Ljava/time/Period;

    .line 553
    .line 554
    .line 555
    move-result-object v1

    .line 556
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    .line 557
    .line 558
    .line 559
    move-result-object v2

    .line 560
    invoke-virtual {v0, v1, v2}, Landroid/health/connect/aidl/AggregateDataResponseParcel;->setPeriod(Ljava/time/Period;Landroid/health/connect/TimeRangeFilter;)Landroid/health/connect/aidl/AggregateDataResponseParcel;

    .line 561
    .line 562
    .line 563
    return-object v0

    .line 564
    :cond_233
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getDuration()Ljava/time/Duration;

    .line 565
    .line 566
    .line 567
    move-result-object v1

    .line 568
    if-eqz v1, :cond_244

    .line 569
    .line 570
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getDuration()Ljava/time/Duration;

    .line 571
    .line 572
    .line 573
    move-result-object v1

    .line 574
    invoke-virtual/range {p2 .. p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getTimeRangeFilter()Landroid/health/connect/TimeRangeFilter;

    .line 575
    .line 576
    .line 577
    move-result-object v2

    .line 578
    invoke-virtual {v0, v1, v2}, Landroid/health/connect/aidl/AggregateDataResponseParcel;->setDuration(Ljava/time/Duration;Landroid/health/connect/TimeRangeFilter;)Landroid/health/connect/aidl/AggregateDataResponseParcel;

    .line 579
    .line 580
    .line 581
    :cond_244
    return-object v0
.end method
