.class public final synthetic Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

.field public synthetic f$1:Ljava/lang/String;

.field public synthetic f$2:Ljava/util/List;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Object;
    .registers 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 6
    .line 7
    iget-object v3, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    .line 8
    .line 9
    iget-object v0, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda4;->f$2:Ljava/util/List;

    .line 10
    .line 11
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    new-instance v5, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda6;

    .line 19
    .line 20
    const/4 v6, 0x1

    .line 21
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda6;-><init>(I)V

    .line 22
    .line 23
    .line 24
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    invoke-interface {v4}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object v4

    .line 32
    iget-object v5, v2, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 33
    .line 34
    invoke-virtual {v5, v3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 35
    .line 36
    .line 37
    move-result-wide v5

    .line 38
    invoke-static {v4}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->toUuids(Ljava/util/Collection;)Ljava/util/List;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    new-instance v7, Ljava/util/HashMap;

    .line 43
    .line 44
    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 45
    .line 46
    .line 47
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 48
    .line 49
    .line 50
    move-result-object v8

    .line 51
    new-instance v9, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 52
    .line 53
    const-string v10, "medical_data_source_table"

    .line 54
    .line 55
    invoke-direct {v9, v10}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 59
    .line 60
    .line 61
    move-result v10

    .line 62
    if-eqz v10, :cond_47

    .line 63
    .line 64
    new-instance v4, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 65
    .line 66
    sget-object v10, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 67
    .line 68
    invoke-direct {v4, v10}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 69
    .line 70
    .line 71
    goto :goto_4b

    .line 72
    :cond_47
    invoke-static {v4}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getReadTableWhereClause(Ljava/util/List;)Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 73
    .line 74
    .line 75
    move-result-object v4

    .line 76
    :goto_4b
    const-string v10, "app_info_id"

    .line 77
    .line 78
    invoke-static {v8}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 79
    .line 80
    .line 81
    move-result-object v8

    .line 82
    invoke-virtual {v4, v10, v8}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 83
    .line 84
    .line 85
    iput-object v4, v9, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 86
    .line 87
    const/4 v4, 0x0

    .line 88
    invoke-virtual {v9, v4}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v8

    .line 92
    const/4 v9, 0x0

    .line 93
    invoke-virtual {v1, v8, v9}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 94
    .line 95
    .line 96
    move-result-object v8

    .line 97
    :try_start_60
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    .line 98
    .line 99
    .line 100
    move-result v10

    .line 101
    if-eqz v10, :cond_a7

    .line 102
    .line 103
    :cond_66
    const-string v10, "data_source_uuid"

    .line 104
    .line 105
    invoke-interface {v8, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    move-result v10

    .line 109
    invoke-interface {v8, v10}, Landroid/database/Cursor;->getBlob(I)[B

    .line 110
    .line 111
    .line 112
    move-result-object v10

    .line 113
    invoke-static {v10}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 114
    .line 115
    .line 116
    move-result-object v10

    .line 117
    const-string v11, "medical_data_source_row_id"

    .line 118
    .line 119
    invoke-interface {v8, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 120
    .line 121
    .line 122
    move-result v11

    .line 123
    invoke-interface {v8, v11}, Landroid/database/Cursor;->getLong(I)J

    .line 124
    .line 125
    .line 126
    move-result-wide v11

    .line 127
    const-string v13, "fhir_version"

    .line 128
    .line 129
    invoke-interface {v8, v13}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 130
    .line 131
    .line 132
    move-result v13

    .line 133
    invoke-interface {v8, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v13

    .line 137
    invoke-static {v13}, Landroid/health/connect/datatypes/FhirVersion;->parseFhirVersion(Ljava/lang/String;)Landroid/health/connect/datatypes/FhirVersion;

    .line 138
    .line 139
    .line 140
    move-result-object v13

    .line 141
    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v10

    .line 145
    new-instance v14, Landroid/util/Pair;

    .line 146
    .line 147
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 148
    .line 149
    .line 150
    move-result-object v11

    .line 151
    invoke-direct {v14, v11, v13}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 152
    .line 153
    .line 154
    invoke-interface {v7, v10, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    .line 158
    .line 159
    .line 160
    move-result v10
    :try_end_a0
    .catchall {:try_start_60 .. :try_end_a0} :catchall_a3

    .line 161
    if-nez v10, :cond_66

    .line 162
    .line 163
    goto :goto_a7

    .line 164
    :catchall_a3
    move-exception v0

    .line 165
    move-object v1, v0

    .line 166
    goto/16 :goto_1c2

    .line 167
    .line 168
    :cond_a7
    :goto_a7
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 169
    .line 170
    .line 171
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 172
    .line 173
    .line 174
    move-result-object v8

    .line 175
    new-instance v10, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 176
    .line 177
    invoke-direct {v10, v4, v8}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;-><init>(ILjava/time/Instant;)V

    .line 178
    .line 179
    .line 180
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 181
    .line 182
    .line 183
    move-result-object v4

    .line 184
    :goto_b7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 185
    .line 186
    .line 187
    move-result v8

    .line 188
    if-eqz v8, :cond_14f

    .line 189
    .line 190
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    move-result-object v8

    .line 194
    check-cast v8, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;

    .line 195
    .line 196
    iget-object v11, v8, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mDataSourceId:Ljava/lang/String;

    .line 197
    .line 198
    invoke-interface {v7, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object v11

    .line 202
    check-cast v11, Landroid/util/Pair;

    .line 203
    .line 204
    if-eqz v11, :cond_146

    .line 205
    .line 206
    iget-object v12, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 207
    .line 208
    check-cast v12, Ljava/lang/Long;

    .line 209
    .line 210
    iget-object v11, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 211
    .line 212
    check-cast v11, Landroid/health/connect/datatypes/FhirVersion;

    .line 213
    .line 214
    invoke-virtual {v11}, Landroid/health/connect/datatypes/FhirVersion;->toString()Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v11

    .line 218
    iget-object v13, v8, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirVersion:Ljava/lang/String;

    .line 219
    .line 220
    invoke-virtual {v13, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 221
    .line 222
    .line 223
    move-result v11

    .line 224
    if-eqz v11, :cond_12b

    .line 225
    .line 226
    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    .line 227
    .line 228
    .line 229
    move-result-wide v11

    .line 230
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 231
    .line 232
    .line 233
    move-result-object v13

    .line 234
    invoke-static {v11, v12, v8, v13}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getContentValues(JLcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;Ljava/time/Instant;)Landroid/content/ContentValues;

    .line 235
    .line 236
    .line 237
    move-result-object v11

    .line 238
    const-string v12, "medical_resource_table"

    .line 239
    .line 240
    const/4 v13, 0x5

    .line 241
    invoke-virtual {v1, v12, v9, v11, v13}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 242
    .line 243
    .line 244
    move-result-wide v11

    .line 245
    iget v14, v8, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mMedicalResourceType:I

    .line 246
    .line 247
    new-instance v15, Landroid/content/ContentValues;

    .line 248
    .line 249
    invoke-direct {v15}, Landroid/content/ContentValues;-><init>()V

    .line 250
    .line 251
    .line 252
    const-string v9, "medical_resource_type"

    .line 253
    .line 254
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 255
    .line 256
    .line 257
    move-result-object v14

    .line 258
    invoke-virtual {v15, v9, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 259
    .line 260
    .line 261
    const-string v9, "medical_resource_id"

    .line 262
    .line 263
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 264
    .line 265
    .line 266
    move-result-object v11

    .line 267
    invoke-virtual {v15, v9, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 268
    .line 269
    .line 270
    const-string v9, "medical_resource_indices_table"

    .line 271
    .line 272
    const/4 v11, 0x0

    .line 273
    invoke-virtual {v1, v9, v11, v15, v13}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 274
    .line 275
    .line 276
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 277
    .line 278
    .line 279
    move-result v9

    .line 280
    if-eqz v9, :cond_129

    .line 281
    .line 282
    iget v9, v8, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mMedicalResourceType:I

    .line 283
    .line 284
    new-instance v12, Landroid/health/connect/MedicalResourceId;

    .line 285
    .line 286
    iget-object v13, v8, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mDataSourceId:Ljava/lang/String;

    .line 287
    .line 288
    iget v14, v8, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceType:I

    .line 289
    .line 290
    iget-object v8, v8, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceId:Ljava/lang/String;

    .line 291
    .line 292
    invoke-direct {v12, v13, v14, v8}, Landroid/health/connect/MedicalResourceId;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 293
    .line 294
    .line 295
    invoke-virtual {v10, v9, v5, v6, v12}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->addMedicalResourceInfo(IJLandroid/health/connect/MedicalResourceId;)V

    .line 296
    .line 297
    .line 298
    :cond_129
    move-object v9, v11

    .line 299
    goto :goto_b7

    .line 300
    :cond_12b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 301
    .line 302
    iget-object v1, v8, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirVersion:Ljava/lang/String;

    .line 303
    .line 304
    new-instance v2, Ljava/lang/StringBuilder;

    .line 305
    .line 306
    const-string v3, "Invalid fhir version: "

    .line 307
    .line 308
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 309
    .line 310
    .line 311
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    .line 313
    .line 314
    const-string v1, ". It did not match the data source\'s fhir version"

    .line 315
    .line 316
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    .line 318
    .line 319
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 320
    .line 321
    .line 322
    move-result-object v1

    .line 323
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 324
    .line 325
    .line 326
    throw v0

    .line 327
    :cond_146
    const-string v0, "Invalid data source id: "

    .line 328
    .line 329
    iget-object v1, v8, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mDataSourceId:Ljava/lang/String;

    .line 330
    .line 331
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 332
    .line 333
    .line 334
    const/4 v0, 0x0

    .line 335
    return-object v0

    .line 336
    :cond_14f
    new-instance v6, Ljava/util/ArrayList;

    .line 337
    .line 338
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 339
    .line 340
    .line 341
    move-object v4, v3

    .line 342
    new-instance v3, Ljava/util/HashSet;

    .line 343
    .line 344
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 345
    .line 346
    .line 347
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 348
    .line 349
    .line 350
    move-result-object v0

    .line 351
    :goto_15e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 352
    .line 353
    .line 354
    move-result v5

    .line 355
    if-eqz v5, :cond_19b

    .line 356
    .line 357
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 358
    .line 359
    .line 360
    move-result-object v5

    .line 361
    check-cast v5, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;

    .line 362
    .line 363
    new-instance v7, Landroid/health/connect/datatypes/FhirResource$Builder;

    .line 364
    .line 365
    iget v8, v5, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceType:I

    .line 366
    .line 367
    iget-object v9, v5, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceId:Ljava/lang/String;

    .line 368
    .line 369
    iget-object v11, v5, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mData:Ljava/lang/String;

    .line 370
    .line 371
    invoke-direct {v7, v8, v9, v11}, Landroid/health/connect/datatypes/FhirResource$Builder;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    invoke-virtual {v7}, Landroid/health/connect/datatypes/FhirResource$Builder;->build()Landroid/health/connect/datatypes/FhirResource;

    .line 375
    .line 376
    .line 377
    move-result-object v7

    .line 378
    new-instance v8, Landroid/health/connect/datatypes/MedicalResource$Builder;

    .line 379
    .line 380
    iget v9, v5, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mMedicalResourceType:I

    .line 381
    .line 382
    iget-object v11, v5, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mDataSourceId:Ljava/lang/String;

    .line 383
    .line 384
    iget-object v5, v5, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirVersion:Ljava/lang/String;

    .line 385
    .line 386
    invoke-static {v5}, Landroid/health/connect/datatypes/FhirVersion;->parseFhirVersion(Ljava/lang/String;)Landroid/health/connect/datatypes/FhirVersion;

    .line 387
    .line 388
    .line 389
    move-result-object v5

    .line 390
    invoke-direct {v8, v9, v11, v5, v7}, Landroid/health/connect/datatypes/MedicalResource$Builder;-><init>(ILjava/lang/String;Landroid/health/connect/datatypes/FhirVersion;Landroid/health/connect/datatypes/FhirResource;)V

    .line 391
    .line 392
    .line 393
    invoke-virtual {v8}, Landroid/health/connect/datatypes/MedicalResource$Builder;->build()Landroid/health/connect/datatypes/MedicalResource;

    .line 394
    .line 395
    .line 396
    move-result-object v5

    .line 397
    invoke-virtual {v5}, Landroid/health/connect/datatypes/MedicalResource;->getType()I

    .line 398
    .line 399
    .line 400
    move-result v7

    .line 401
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 402
    .line 403
    .line 404
    move-result-object v7

    .line 405
    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 406
    .line 407
    .line 408
    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 409
    .line 410
    .line 411
    goto :goto_15e

    .line 412
    :cond_19b
    iget-object v0, v2, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 413
    .line 414
    move-object v2, v4

    .line 415
    const/4 v4, 0x0

    .line 416
    const/4 v5, 0x0

    .line 417
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->addAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;IZ)V

    .line 418
    .line 419
    .line 420
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 421
    .line 422
    .line 423
    move-result v0

    .line 424
    if-eqz v0, :cond_1c1

    .line 425
    .line 426
    invoke-virtual {v10}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->getUpsertTableRequests()Ljava/util/List;

    .line 427
    .line 428
    .line 429
    move-result-object v0

    .line 430
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 431
    .line 432
    .line 433
    move-result-object v0

    .line 434
    :goto_1b1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 435
    .line 436
    .line 437
    move-result v2

    .line 438
    if-eqz v2, :cond_1c1

    .line 439
    .line 440
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 441
    .line 442
    .line 443
    move-result-object v2

    .line 444
    check-cast v2, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 445
    .line 446
    invoke-static {v1, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 447
    .line 448
    .line 449
    goto :goto_1b1

    .line 450
    :cond_1c1
    return-object v6

    .line 451
    :goto_1c2
    if-eqz v8, :cond_1cc

    .line 452
    .line 453
    :try_start_1c4
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_1c7
    .catchall {:try_start_1c4 .. :try_end_1c7} :catchall_1c8

    .line 454
    .line 455
    .line 456
    goto :goto_1cc

    .line 457
    :catchall_1c8
    move-exception v0

    .line 458
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 459
    .line 460
    .line 461
    :cond_1cc
    :goto_1cc
    throw v1
.end method
