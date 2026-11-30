.class public final synthetic Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

.field public synthetic f$1:Ljava/util/List;

.field public synthetic f$10:Ljava/util/Set;

.field public synthetic f$2:Z

.field public synthetic f$3:Landroid/util/ArrayMap;

.field public synthetic f$4:Z

.field public synthetic f$5:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

.field public synthetic f$6:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

.field public synthetic f$7:Z

.field public synthetic f$8:Z

.field public synthetic f$9:Ljava/lang/String;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Object;
    .registers 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 6
    .line 7
    iget-object v3, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$1:Ljava/util/List;

    .line 8
    .line 9
    iget-boolean v4, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$2:Z

    .line 10
    .line 11
    iget-object v5, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$3:Landroid/util/ArrayMap;

    .line 12
    .line 13
    iget-boolean v6, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$4:Z

    .line 14
    .line 15
    iget-object v7, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$5:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 16
    .line 17
    iget-object v8, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$6:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 18
    .line 19
    iget-boolean v9, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$7:Z

    .line 20
    .line 21
    iget-boolean v10, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$8:Z

    .line 22
    .line 23
    iget-object v11, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$9:Ljava/lang/String;

    .line 24
    .line 25
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda4;->f$10:Ljava/util/Set;

    .line 26
    .line 27
    iget-object v12, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 28
    .line 29
    iget-object v13, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 30
    .line 31
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 32
    .line 33
    .line 34
    move-result-object v14

    .line 35
    :goto_22
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    .line 36
    .line 37
    .line 38
    move-result v15

    .line 39
    if-eqz v15, :cond_12f

    .line 40
    .line 41
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v15

    .line 45
    check-cast v15, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 46
    .line 47
    move-object/from16 v16, v3

    .line 48
    .line 49
    invoke-virtual {v15}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    invoke-virtual {v12, v3}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    iget-object v3, v3, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 58
    .line 59
    invoke-virtual {v3, v15, v5}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getUpsertTableRequest(Landroid/health/connect/internal/datatypes/RecordInternal;Landroid/util/ArrayMap;)Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    move/from16 v17, v4

    .line 64
    .line 65
    const-string v4, "app_info_id"

    .line 66
    .line 67
    move-object/from16 v18, v5

    .line 68
    .line 69
    const-string v5, "uuid"

    .line 70
    .line 71
    if-nez v17, :cond_8e

    .line 72
    .line 73
    move/from16 v19, v6

    .line 74
    .line 75
    new-instance v6, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 76
    .line 77
    move/from16 v20, v9

    .line 78
    .line 79
    sget-object v9, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 80
    .line 81
    invoke-direct {v6, v9}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v15}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 85
    .line 86
    .line 87
    move-result-object v9

    .line 88
    invoke-static {v9}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getHexString(Ljava/util/UUID;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v9

    .line 92
    invoke-virtual {v6, v5, v9}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {v15}, Landroid/health/connect/internal/datatypes/RecordInternal;->getAppInfoId()J

    .line 96
    .line 97
    .line 98
    move-result-wide v21

    .line 99
    invoke-static/range {v21 .. v22}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v9

    .line 103
    invoke-virtual {v6, v4, v9}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 107
    .line 108
    .line 109
    move-result v9

    .line 110
    if-eqz v9, :cond_89

    .line 111
    .line 112
    invoke-virtual {v15}, Landroid/health/connect/internal/datatypes/RecordInternal;->getDeviceDataProviderId()J

    .line 113
    .line 114
    .line 115
    move-result-wide v21

    .line 116
    const-wide/16 v23, 0x0

    .line 117
    .line 118
    cmp-long v9, v21, v23

    .line 119
    .line 120
    if-lez v9, :cond_89

    .line 121
    .line 122
    invoke-virtual {v15}, Landroid/health/connect/internal/datatypes/RecordInternal;->getDeviceDataProviderId()J

    .line 123
    .line 124
    .line 125
    move-result-wide v21

    .line 126
    invoke-static/range {v21 .. v22}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v9

    .line 130
    move/from16 v21, v10

    .line 131
    .line 132
    const-string v10, "device_data_provider_id"

    .line 133
    .line 134
    invoke-virtual {v6, v10, v9}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    goto :goto_8b

    .line 138
    :cond_89
    move/from16 v21, v10

    .line 139
    .line 140
    :goto_8b
    iput-object v6, v3, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mWhereClausesForUpdate:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 141
    .line 142
    goto :goto_94

    .line 143
    :cond_8e
    move/from16 v19, v6

    .line 144
    .line 145
    move/from16 v20, v9

    .line 146
    .line 147
    move/from16 v21, v10

    .line 148
    .line 149
    :goto_94
    if-eqz v19, :cond_f9

    .line 150
    .line 151
    invoke-virtual {v15}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 152
    .line 153
    .line 154
    move-result v6

    .line 155
    invoke-virtual {v12, v6}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 156
    .line 157
    .line 158
    move-result-object v6

    .line 159
    iget-object v6, v6, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 160
    .line 161
    invoke-virtual {v6, v15}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getReadRequestsForRecordsModifiedByUpsertion(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;

    .line 162
    .line 163
    .line 164
    move-result-object v6

    .line 165
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 166
    .line 167
    .line 168
    move-result-object v6

    .line 169
    :goto_a8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 170
    .line 171
    .line 172
    move-result v9

    .line 173
    if-eqz v9, :cond_f9

    .line 174
    .line 175
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 176
    .line 177
    .line 178
    move-result-object v9

    .line 179
    check-cast v9, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;

    .line 180
    .line 181
    iget-object v10, v9, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;->mReadTableRequest:Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 182
    .line 183
    invoke-virtual {v13, v10}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 184
    .line 185
    .line 186
    move-result-object v10

    .line 187
    :goto_ba
    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z

    .line 188
    .line 189
    .line 190
    move-result v22

    .line 191
    if-eqz v22, :cond_ef

    .line 192
    .line 193
    move-object/from16 p0, v6

    .line 194
    .line 195
    iget-object v6, v9, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 196
    .line 197
    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    iget v6, v6, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 201
    .line 202
    move-object/from16 v22, v9

    .line 203
    .line 204
    invoke-interface {v10, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 205
    .line 206
    .line 207
    move-result v9

    .line 208
    move-object/from16 v23, v12

    .line 209
    .line 210
    move-object/from16 v24, v13

    .line 211
    .line 212
    invoke-interface {v10, v9}, Landroid/database/Cursor;->getLong(I)J

    .line 213
    .line 214
    .line 215
    move-result-wide v12

    .line 216
    invoke-interface {v10, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 217
    .line 218
    .line 219
    move-result v9

    .line 220
    invoke-interface {v10, v9}, Landroid/database/Cursor;->getBlob(I)[B

    .line 221
    .line 222
    .line 223
    move-result-object v9

    .line 224
    invoke-static {v9}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 225
    .line 226
    .line 227
    move-result-object v9

    .line 228
    invoke-virtual {v8, v6, v12, v13, v9}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->addRecordInfo(IJLjava/util/UUID;)V

    .line 229
    .line 230
    .line 231
    move-object/from16 v6, p0

    .line 232
    .line 233
    move-object/from16 v9, v22

    .line 234
    .line 235
    move-object/from16 v12, v23

    .line 236
    .line 237
    move-object/from16 v13, v24

    .line 238
    .line 239
    goto :goto_ba

    .line 240
    :cond_ef
    move-object/from16 p0, v6

    .line 241
    .line 242
    move-object/from16 v23, v12

    .line 243
    .line 244
    move-object/from16 v24, v13

    .line 245
    .line 246
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 247
    .line 248
    .line 249
    goto :goto_a8

    .line 250
    :cond_f9
    move-object/from16 v23, v12

    .line 251
    .line 252
    move-object/from16 v24, v13

    .line 253
    .line 254
    if-eqz v17, :cond_109

    .line 255
    .line 256
    if-eqz v20, :cond_105

    .line 257
    .line 258
    invoke-static {v1, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrReplaceOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)V

    .line 259
    .line 260
    .line 261
    goto :goto_10c

    .line 262
    :cond_105
    invoke-static {v1, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrIgnoreOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 263
    .line 264
    .line 265
    goto :goto_10c

    .line 266
    :cond_109
    invoke-static {v1, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->update(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)V

    .line 267
    .line 268
    .line 269
    :goto_10c
    if-eqz v19, :cond_11d

    .line 270
    .line 271
    invoke-virtual {v15}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 272
    .line 273
    .line 274
    move-result v3

    .line 275
    invoke-virtual {v15}, Landroid/health/connect/internal/datatypes/RecordInternal;->getAppInfoId()J

    .line 276
    .line 277
    .line 278
    move-result-wide v4

    .line 279
    invoke-virtual {v15}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 280
    .line 281
    .line 282
    move-result-object v6

    .line 283
    invoke-virtual {v7, v3, v4, v5, v6}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->addRecordInfo(IJLjava/util/UUID;)V

    .line 284
    .line 285
    .line 286
    :cond_11d
    move-object/from16 v3, v16

    .line 287
    .line 288
    move/from16 v4, v17

    .line 289
    .line 290
    move-object/from16 v5, v18

    .line 291
    .line 292
    move/from16 v6, v19

    .line 293
    .line 294
    move/from16 v9, v20

    .line 295
    .line 296
    move/from16 v10, v21

    .line 297
    .line 298
    move-object/from16 v12, v23

    .line 299
    .line 300
    move-object/from16 v13, v24

    .line 301
    .line 302
    goto/16 :goto_22

    .line 303
    .line 304
    :cond_12f
    move-object/from16 v16, v3

    .line 305
    .line 306
    move/from16 v19, v6

    .line 307
    .line 308
    move/from16 v21, v10

    .line 309
    .line 310
    if-eqz v19, :cond_167

    .line 311
    .line 312
    invoke-virtual {v7}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->getUpsertTableRequests()Ljava/util/List;

    .line 313
    .line 314
    .line 315
    move-result-object v3

    .line 316
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 317
    .line 318
    .line 319
    move-result-object v3

    .line 320
    :goto_13f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 321
    .line 322
    .line 323
    move-result v4

    .line 324
    if-eqz v4, :cond_14f

    .line 325
    .line 326
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object v4

    .line 330
    check-cast v4, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 331
    .line 332
    invoke-static {v1, v4}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 333
    .line 334
    .line 335
    goto :goto_13f

    .line 336
    :cond_14f
    invoke-virtual {v8}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->getUpsertTableRequests()Ljava/util/List;

    .line 337
    .line 338
    .line 339
    move-result-object v3

    .line 340
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 341
    .line 342
    .line 343
    move-result-object v3

    .line 344
    :goto_157
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 345
    .line 346
    .line 347
    move-result v4

    .line 348
    if-eqz v4, :cond_167

    .line 349
    .line 350
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 351
    .line 352
    .line 353
    move-result-object v4

    .line 354
    check-cast v4, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 355
    .line 356
    invoke-static {v1, v4}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 357
    .line 358
    .line 359
    goto :goto_157

    .line 360
    :cond_167
    if-eqz v21, :cond_172

    .line 361
    .line 362
    iget-object v2, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 363
    .line 364
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    .line 366
    .line 367
    const/4 v3, 0x0

    .line 368
    invoke-virtual {v2, v1, v11, v0, v3}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->recordAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;I)V

    .line 369
    .line 370
    .line 371
    :cond_172
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 372
    .line 373
    .line 374
    move-result-object v0

    .line 375
    new-instance v1, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda0;

    .line 376
    .line 377
    const/4 v2, 0x2

    .line 378
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 379
    .line 380
    .line 381
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 382
    .line 383
    .line 384
    move-result-object v0

    .line 385
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 386
    .line 387
    .line 388
    move-result-object v1

    .line 389
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 390
    .line 391
    .line 392
    move-result-object v0

    .line 393
    check-cast v0, Ljava/util/List;

    .line 394
    .line 395
    return-object v0
.end method
