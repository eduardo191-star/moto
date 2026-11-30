.class public final synthetic Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

.field public synthetic f$1:Ljava/util/List;

.field public synthetic f$2:Z

.field public synthetic f$3:Ljava/lang/String;

.field public synthetic f$4:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

.field public synthetic f$5:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

.field public synthetic f$6:Z

.field public synthetic f$7:Ljava/util/Set;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Object;
    .registers 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 6
    .line 7
    iget-object v3, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    .line 8
    .line 9
    iget-boolean v4, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$2:Z

    .line 10
    .line 11
    iget-object v5, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    .line 12
    .line 13
    iget-object v6, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$4:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 14
    .line 15
    iget-object v7, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$5:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 16
    .line 17
    iget-boolean v8, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$6:Z

    .line 18
    .line 19
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda1;->f$7:Ljava/util/Set;

    .line 20
    .line 21
    iget-object v9, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 22
    .line 23
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    const/4 v10, 0x0

    .line 28
    :goto_1b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v11

    .line 32
    if-eqz v11, :cond_159

    .line 33
    .line 34
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v11

    .line 38
    check-cast v11, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;

    .line 39
    .line 40
    iget-object v12, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 41
    .line 42
    iget v13, v11, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;->mRecordType:I

    .line 43
    .line 44
    iget-object v14, v11, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;->mDeleteTableRequest:Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 45
    .line 46
    invoke-virtual {v12, v13}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 47
    .line 48
    .line 49
    move-result-object v12

    .line 50
    iget-object v12, v12, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 51
    .line 52
    new-instance v13, Ljava/lang/StringBuilder;

    .line 53
    .line 54
    const-string v15, "SELECT "

    .line 55
    .line 56
    invoke-direct {v13, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    iget-object v15, v14, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIdColumnName:Ljava/lang/String;

    .line 60
    .line 61
    invoke-static {v15}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    const-string v15, ", "

    .line 68
    .line 69
    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    iget-object v15, v14, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mPackageColumnName:Ljava/lang/String;

    .line 73
    .line 74
    invoke-static {v15}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    const-string v15, " FROM "

    .line 81
    .line 82
    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    iget-object v15, v14, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mTableName:Ljava/lang/String;

    .line 86
    .line 87
    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {v14}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->getWhereCommand()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v15

    .line 94
    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v13

    .line 101
    const/4 v15, 0x0

    .line 102
    invoke-virtual {v1, v13, v15}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 103
    .line 104
    .line 105
    move-result-object v13

    .line 106
    :goto_69
    :try_start_69
    invoke-interface {v13}, Landroid/database/Cursor;->moveToNext()Z

    .line 107
    .line 108
    .line 109
    move-result v15

    .line 110
    if-eqz v15, :cond_134

    .line 111
    .line 112
    iget-object v15, v14, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mPackageColumnName:Ljava/lang/String;

    .line 113
    .line 114
    invoke-static {v15}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-object/from16 p0, v3

    .line 118
    .line 119
    iget-object v3, v14, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIdColumnName:Ljava/lang/String;

    .line 120
    .line 121
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    add-int/lit8 v10, v10, 0x1

    .line 125
    .line 126
    invoke-interface {v13, v15}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 127
    .line 128
    .line 129
    move-result v15

    .line 130
    move-object/from16 v16, v14

    .line 131
    .line 132
    invoke-interface {v13, v15}, Landroid/database/Cursor;->getLong(I)J

    .line 133
    .line 134
    .line 135
    move-result-wide v14

    .line 136
    if-eqz v4, :cond_c8

    .line 137
    .line 138
    move/from16 v17, v4

    .line 139
    .line 140
    invoke-interface {v13, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 141
    .line 142
    .line 143
    move-result v4

    .line 144
    invoke-interface {v13, v4}, Landroid/database/Cursor;->getBlob(I)[B

    .line 145
    .line 146
    .line 147
    move-result-object v4

    .line 148
    invoke-static {v4}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 149
    .line 150
    .line 151
    move-result-object v4

    .line 152
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move/from16 v18, v8

    .line 156
    .line 157
    iget-object v8, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 158
    .line 159
    move-object/from16 v19, v0

    .line 160
    .line 161
    invoke-virtual {v8, v5}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 162
    .line 163
    .line 164
    move-result-wide v0

    .line 165
    cmp-long v8, v0, v14

    .line 166
    .line 167
    if-nez v8, :cond_a9

    .line 168
    .line 169
    goto :goto_ce

    .line 170
    :cond_a9
    new-instance v2, Ljava/lang/IllegalArgumentException;

    .line 171
    .line 172
    new-instance v3, Ljava/lang/StringBuilder;

    .line 173
    .line 174
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    const-string v0, " is not the owner for "

    .line 181
    .line 182
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    .line 184
    .line 185
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 186
    .line 187
    .line 188
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    throw v2

    .line 196
    :goto_c3
    move-object v1, v0

    .line 197
    goto/16 :goto_14e

    .line 198
    .line 199
    :catchall_c6
    move-exception v0

    .line 200
    goto :goto_c3

    .line 201
    :cond_c8
    move-object/from16 v19, v0

    .line 202
    .line 203
    move/from16 v17, v4

    .line 204
    .line 205
    move/from16 v18, v8

    .line 206
    .line 207
    :goto_ce
    invoke-interface {v13, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 208
    .line 209
    .line 210
    move-result v0

    .line 211
    invoke-interface {v13, v0}, Landroid/database/Cursor;->getBlob(I)[B

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    invoke-static {v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 216
    .line 217
    .line 218
    move-result-object v0

    .line 219
    iget v1, v11, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;->mRecordType:I

    .line 220
    .line 221
    invoke-virtual {v6, v1, v14, v15, v0}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->addRecordInfo(IJLjava/util/UUID;)V

    .line 222
    .line 223
    .line 224
    invoke-virtual {v12, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getReadRequestsForRecordsModifiedByDeletion(Ljava/util/UUID;)Ljava/util/List;

    .line 225
    .line 226
    .line 227
    move-result-object v0

    .line 228
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 229
    .line 230
    .line 231
    move-result-object v0

    .line 232
    :goto_e7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 233
    .line 234
    .line 235
    move-result v1

    .line 236
    if-eqz v1, :cond_126

    .line 237
    .line 238
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    move-result-object v1

    .line 242
    check-cast v1, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;

    .line 243
    .line 244
    iget-object v3, v1, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;->mReadTableRequest:Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 245
    .line 246
    invoke-virtual {v9, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 247
    .line 248
    .line 249
    move-result-object v3

    .line 250
    :goto_f9
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    .line 251
    .line 252
    .line 253
    move-result v4

    .line 254
    if-eqz v4, :cond_122

    .line 255
    .line 256
    iget-object v4, v1, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 257
    .line 258
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    .line 260
    .line 261
    iget v4, v4, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 262
    .line 263
    const-string v8, "app_info_id"

    .line 264
    .line 265
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 266
    .line 267
    .line 268
    move-result v8

    .line 269
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getLong(I)J

    .line 270
    .line 271
    .line 272
    move-result-wide v14

    .line 273
    const-string v8, "uuid"

    .line 274
    .line 275
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 276
    .line 277
    .line 278
    move-result v8

    .line 279
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getBlob(I)[B

    .line 280
    .line 281
    .line 282
    move-result-object v8

    .line 283
    invoke-static {v8}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 284
    .line 285
    .line 286
    move-result-object v8

    .line 287
    invoke-virtual {v7, v4, v14, v15, v8}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->addRecordInfo(IJLjava/util/UUID;)V

    .line 288
    .line 289
    .line 290
    goto :goto_f9

    .line 291
    :cond_122
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_125
    .catchall {:try_start_69 .. :try_end_125} :catchall_c6

    .line 292
    .line 293
    .line 294
    goto :goto_e7

    .line 295
    :cond_126
    move-object/from16 v3, p0

    .line 296
    .line 297
    move-object/from16 v1, p1

    .line 298
    .line 299
    move-object/from16 v14, v16

    .line 300
    .line 301
    move/from16 v4, v17

    .line 302
    .line 303
    move/from16 v8, v18

    .line 304
    .line 305
    move-object/from16 v0, v19

    .line 306
    .line 307
    goto/16 :goto_69

    .line 308
    .line 309
    :cond_134
    move-object/from16 v19, v0

    .line 310
    .line 311
    move-object/from16 p0, v3

    .line 312
    .line 313
    move/from16 v17, v4

    .line 314
    .line 315
    move/from16 v18, v8

    .line 316
    .line 317
    move-object/from16 v16, v14

    .line 318
    .line 319
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    .line 320
    .line 321
    .line 322
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->getDeleteCommand()Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object v0

    .line 326
    move-object/from16 v1, p1

    .line 327
    .line 328
    invoke-virtual {v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 329
    .line 330
    .line 331
    move-object/from16 v0, v19

    .line 332
    .line 333
    goto/16 :goto_1b

    .line 334
    .line 335
    :goto_14e
    if-eqz v13, :cond_158

    .line 336
    .line 337
    :try_start_150
    invoke-interface {v13}, Landroid/database/Cursor;->close()V
    :try_end_153
    .catchall {:try_start_150 .. :try_end_153} :catchall_154

    .line 338
    .line 339
    .line 340
    goto :goto_158

    .line 341
    :catchall_154
    move-exception v0

    .line 342
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 343
    .line 344
    .line 345
    :cond_158
    :goto_158
    throw v1

    .line 346
    :cond_159
    move-object/from16 v19, v0

    .line 347
    .line 348
    move/from16 v18, v8

    .line 349
    .line 350
    invoke-virtual {v6}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->getUpsertTableRequests()Ljava/util/List;

    .line 351
    .line 352
    .line 353
    move-result-object v0

    .line 354
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 355
    .line 356
    .line 357
    move-result-object v0

    .line 358
    :goto_165
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 359
    .line 360
    .line 361
    move-result v3

    .line 362
    if-eqz v3, :cond_175

    .line 363
    .line 364
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 365
    .line 366
    .line 367
    move-result-object v3

    .line 368
    check-cast v3, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 369
    .line 370
    invoke-static {v1, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 371
    .line 372
    .line 373
    goto :goto_165

    .line 374
    :cond_175
    invoke-virtual {v7}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->getUpsertTableRequests()Ljava/util/List;

    .line 375
    .line 376
    .line 377
    move-result-object v0

    .line 378
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 379
    .line 380
    .line 381
    move-result-object v0

    .line 382
    :goto_17d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 383
    .line 384
    .line 385
    move-result v3

    .line 386
    if-eqz v3, :cond_18d

    .line 387
    .line 388
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 389
    .line 390
    .line 391
    move-result-object v3

    .line 392
    check-cast v3, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 393
    .line 394
    invoke-static {v1, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 395
    .line 396
    .line 397
    goto :goto_17d

    .line 398
    :cond_18d
    if-eqz v18, :cond_19d

    .line 399
    .line 400
    iget-object v0, v2, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 401
    .line 402
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 403
    .line 404
    .line 405
    invoke-static/range {v19 .. v19}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    .line 407
    .line 408
    const/4 v2, 0x1

    .line 409
    move-object/from16 v3, v19

    .line 410
    .line 411
    invoke-virtual {v0, v1, v5, v3, v2}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->recordAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;I)V

    .line 412
    .line 413
    .line 414
    :cond_19d
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 415
    .line 416
    .line 417
    move-result-object v0

    .line 418
    return-object v0
.end method
