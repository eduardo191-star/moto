.class public final synthetic Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 4
    .line 5
    iget-object v0, v0, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v1, :pswitch_data_3b6

    .line 8
    .line 9
    .line 10
    check-cast v0, Ljava/util/List;

    .line 11
    .line 12
    move-object/from16 v1, p1

    .line 13
    .line 14
    check-cast v1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 15
    .line 16
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getCreateTableRequest()Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :pswitch_17
    check-cast v0, Landroid/database/sqlite/SQLiteDatabase;

    .line 25
    .line 26
    move-object/from16 v1, p1

    .line 27
    .line 28
    check-cast v1, Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :pswitch_21
    check-cast v0, Landroid/database/sqlite/SQLiteDatabase;

    .line 35
    .line 36
    move-object/from16 v1, p1

    .line 37
    .line 38
    check-cast v1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 39
    .line 40
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->applyGeneratedLocalTimeUpgrade(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :pswitch_2b
    check-cast v0, Landroid/database/sqlite/SQLiteDatabase;

    .line 45
    .line 46
    move-object/from16 v1, p1

    .line 47
    .line 48
    check-cast v1, Ljava/util/Map$Entry;

    .line 49
    .line 50
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    check-cast v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 55
    .line 56
    iget v1, v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 57
    .line 58
    const-string v2, "application_info_table"

    .line 59
    .line 60
    const-string v3, "TEXT NOT NULL"

    .line 61
    .line 62
    const-string v4, "INTEGER PRIMARY KEY AUTOINCREMENT"

    .line 63
    .line 64
    const-string v5, "record_type"

    .line 65
    .line 66
    const-string v6, "INTEGER PRIMARY KEY"

    .line 67
    .line 68
    const-string v7, "medical_resource_type"

    .line 69
    .line 70
    const-string v8, "exercise_session_record_table"

    .line 71
    .line 72
    const-string v9, "INTEGER NOT NULL"

    .line 73
    .line 74
    const-string v10, "row_id"

    .line 75
    .line 76
    const-string v11, "TEXT"

    .line 77
    .line 78
    const-string v12, "INTEGER"

    .line 79
    .line 80
    packed-switch v1, :pswitch_data_3c0

    .line 81
    .line 82
    .line 83
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/MindfulnessSessionRecordHelper;

    .line 84
    .line 85
    invoke-direct {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/MindfulnessSessionRecordHelper;-><init>()V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getCreateTableRequest()Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 93
    .line 94
    .line 95
    goto/16 :goto_3b5

    .line 96
    .line 97
    :pswitch_60
    const-string v1, "planned_exercise_session_record_table"

    .line 98
    .line 99
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->checkTableExists(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Z

    .line 100
    .line 101
    .line 102
    move-result v2

    .line 103
    if-eqz v2, :cond_6a

    .line 104
    .line 105
    goto/16 :goto_3b5

    .line 106
    .line 107
    :cond_6a
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/PlannedExerciseSessionRecordHelper;

    .line 108
    .line 109
    invoke-direct {v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/PlannedExerciseSessionRecordHelper;-><init>()V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getCreateTableRequest()Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 113
    .line 114
    .line 115
    move-result-object v2

    .line 116
    invoke-static {v0, v2}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 117
    .line 118
    .line 119
    new-instance v2, Ljava/util/ArrayList;

    .line 120
    .line 121
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 122
    .line 123
    .line 124
    new-instance v3, Landroid/util/Pair;

    .line 125
    .line 126
    const-string v4, "completed_session_id"

    .line 127
    .line 128
    const-string v5, "BLOB NULL"

    .line 129
    .line 130
    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 131
    .line 132
    .line 133
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    new-instance v3, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;

    .line 137
    .line 138
    invoke-direct {v3, v1, v2}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 139
    .line 140
    .line 141
    iget-object v2, v3, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->mForeignKeyConstraints:Ljava/util/Map;

    .line 142
    .line 143
    new-instance v6, Landroid/util/Pair;

    .line 144
    .line 145
    const-string v7, "uuid"

    .line 146
    .line 147
    invoke-direct {v6, v8, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 148
    .line 149
    .line 150
    invoke-interface {v2, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    invoke-virtual {v3}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->getAddColumnsCommands()Ljava/util/List;

    .line 154
    .line 155
    .line 156
    move-result-object v2

    .line 157
    invoke-static {v0, v2}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->executeSqlStatements(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 158
    .line 159
    .line 160
    new-instance v2, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper;

    .line 161
    .line 162
    new-instance v2, Ljava/util/ArrayList;

    .line 163
    .line 164
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 165
    .line 166
    .line 167
    new-instance v3, Landroid/util/Pair;

    .line 168
    .line 169
    const-string v4, "planned_exercise_session_id"

    .line 170
    .line 171
    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 172
    .line 173
    .line 174
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    new-instance v3, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;

    .line 178
    .line 179
    invoke-direct {v3, v8, v2}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 180
    .line 181
    .line 182
    iget-object v2, v3, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->mForeignKeyConstraints:Ljava/util/Map;

    .line 183
    .line 184
    new-instance v5, Landroid/util/Pair;

    .line 185
    .line 186
    invoke-direct {v5, v1, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 187
    .line 188
    .line 189
    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    invoke-virtual {v3}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->getAddColumnsCommands()Ljava/util/List;

    .line 193
    .line 194
    .line 195
    move-result-object v1

    .line 196
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->executeSqlStatements(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 197
    .line 198
    .line 199
    goto/16 :goto_3b5

    .line 200
    .line 201
    :pswitch_c8
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/SkinTemperatureRecordHelper;

    .line 202
    .line 203
    invoke-direct {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/SkinTemperatureRecordHelper;-><init>()V

    .line 204
    .line 205
    .line 206
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getCreateTableRequest()Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 207
    .line 208
    .line 209
    move-result-object v1

    .line 210
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 211
    .line 212
    .line 213
    goto/16 :goto_3b5

    .line 214
    .line 215
    :pswitch_d6
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/MenstrualCyclePhaseRecordHelper;

    .line 216
    .line 217
    invoke-direct {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/MenstrualCyclePhaseRecordHelper;-><init>()V

    .line 218
    .line 219
    .line 220
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getCreateTableRequest()Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 221
    .line 222
    .line 223
    move-result-object v1

    .line 224
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 225
    .line 226
    .line 227
    goto/16 :goto_3b5

    .line 228
    .line 229
    :pswitch_e4
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/AlcoholConsumptionRecordHelper;

    .line 230
    .line 231
    invoke-direct {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/AlcoholConsumptionRecordHelper;-><init>()V

    .line 232
    .line 233
    .line 234
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getCreateTableRequest()Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 235
    .line 236
    .line 237
    move-result-object v1

    .line 238
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 239
    .line 240
    .line 241
    goto/16 :goto_3b5

    .line 242
    .line 243
    :pswitch_f2
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper;

    .line 244
    .line 245
    invoke-direct {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper;-><init>()V

    .line 246
    .line 247
    .line 248
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getCreateTableRequest()Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 249
    .line 250
    .line 251
    move-result-object v1

    .line 252
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 253
    .line 254
    .line 255
    goto/16 :goto_3b5

    .line 256
    .line 257
    :pswitch_100
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/NicotineIntakeRecordHelper;

    .line 258
    .line 259
    invoke-direct {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NicotineIntakeRecordHelper;-><init>()V

    .line 260
    .line 261
    .line 262
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getCreateTableRequest()Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 263
    .line 264
    .line 265
    move-result-object v1

    .line 266
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 267
    .line 268
    .line 269
    goto/16 :goto_3b5

    .line 270
    .line 271
    :pswitch_10e
    const-string v1, "change_log_request_table"

    .line 272
    .line 273
    const-string v2, "medical_resource_types"

    .line 274
    .line 275
    invoke-static {v0, v1, v2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->checkColumnExists(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Z

    .line 276
    .line 277
    .line 278
    move-result v3

    .line 279
    if-eqz v3, :cond_11a

    .line 280
    .line 281
    goto/16 :goto_3b5

    .line 282
    .line 283
    :cond_11a
    sget-object v3, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->DEFAULT_CHANGE_LOG_RETENTION:Ljava/time/Duration;

    .line 284
    .line 285
    new-instance v3, Landroid/util/Pair;

    .line 286
    .line 287
    invoke-direct {v3, v2, v11}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 288
    .line 289
    .line 290
    invoke-static {v3}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 291
    .line 292
    .line 293
    move-result-object v2

    .line 294
    new-instance v3, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;

    .line 295
    .line 296
    invoke-direct {v3, v1, v2}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 297
    .line 298
    .line 299
    invoke-virtual {v3}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->getAddColumnsCommands()Ljava/util/List;

    .line 300
    .line 301
    .line 302
    move-result-object v1

    .line 303
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->executeSqlStatements(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 304
    .line 305
    .line 306
    new-instance v1, Landroid/util/Pair;

    .line 307
    .line 308
    invoke-direct {v1, v7, v12}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 309
    .line 310
    .line 311
    new-instance v2, Landroid/util/Pair;

    .line 312
    .line 313
    const-string v3, "medical_data_source_id"

    .line 314
    .line 315
    invoke-direct {v2, v3, v12}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 316
    .line 317
    .line 318
    invoke-static {v1, v2}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 319
    .line 320
    .line 321
    move-result-object v1

    .line 322
    new-instance v2, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;

    .line 323
    .line 324
    const-string v4, "change_logs_table"

    .line 325
    .line 326
    invoke-direct {v2, v4, v1}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 327
    .line 328
    .line 329
    iget-object v1, v2, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->mColumnsToIndex:Ljava/util/List;

    .line 330
    .line 331
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 332
    .line 333
    .line 334
    iget-object v1, v2, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->mColumnsToIndex:Ljava/util/List;

    .line 335
    .line 336
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 337
    .line 338
    .line 339
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->getAddColumnsCommands()Ljava/util/List;

    .line 340
    .line 341
    .line 342
    move-result-object v1

    .line 343
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->executeSqlStatements(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 344
    .line 345
    .line 346
    goto/16 :goto_3b5

    .line 347
    .line 348
    :pswitch_15b
    const-string v1, "exercise_segments_table"

    .line 349
    .line 350
    const-string v2, "weight_grams"

    .line 351
    .line 352
    invoke-static {v0, v1, v2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->checkColumnExists(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Z

    .line 353
    .line 354
    .line 355
    move-result v3

    .line 356
    if-eqz v3, :cond_167

    .line 357
    .line 358
    goto/16 :goto_3b5

    .line 359
    .line 360
    :cond_167
    new-instance v3, Ljava/util/ArrayList;

    .line 361
    .line 362
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 363
    .line 364
    .line 365
    new-instance v4, Landroid/util/Pair;

    .line 366
    .line 367
    const-string v5, "REAL"

    .line 368
    .line 369
    invoke-direct {v4, v2, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 370
    .line 371
    .line 372
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 373
    .line 374
    .line 375
    new-instance v2, Landroid/util/Pair;

    .line 376
    .line 377
    const-string v4, "set_index"

    .line 378
    .line 379
    invoke-direct {v2, v4, v12}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 380
    .line 381
    .line 382
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 383
    .line 384
    .line 385
    new-instance v2, Landroid/util/Pair;

    .line 386
    .line 387
    const-string v4, "rate_of_perceived_exertion"

    .line 388
    .line 389
    invoke-direct {v2, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 390
    .line 391
    .line 392
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 393
    .line 394
    .line 395
    new-instance v2, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;

    .line 396
    .line 397
    invoke-direct {v2, v1, v3}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 398
    .line 399
    .line 400
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->getAddColumnsCommands()Ljava/util/List;

    .line 401
    .line 402
    .line 403
    move-result-object v1

    .line 404
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->executeSqlStatements(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 405
    .line 406
    .line 407
    sget v1, Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSessionRecordHelper;->$r8$clinit:I

    .line 408
    .line 409
    new-instance v1, Ljava/util/ArrayList;

    .line 410
    .line 411
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 412
    .line 413
    .line 414
    new-instance v2, Landroid/util/Pair;

    .line 415
    .line 416
    const-string v3, "session_rate_of_perceived_exertion"

    .line 417
    .line 418
    invoke-direct {v2, v3, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 419
    .line 420
    .line 421
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 422
    .line 423
    .line 424
    new-instance v2, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;

    .line 425
    .line 426
    invoke-direct {v2, v8, v1}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 427
    .line 428
    .line 429
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->getAddColumnsCommands()Ljava/util/List;

    .line 430
    .line 431
    .line 432
    move-result-object v1

    .line 433
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->executeSqlStatements(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 434
    .line 435
    .line 436
    goto/16 :goto_3b5

    .line 437
    .line 438
    :pswitch_1b5
    new-instance v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 439
    .line 440
    new-instance v2, Ljava/util/ArrayList;

    .line 441
    .line 442
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 443
    .line 444
    .line 445
    new-instance v3, Landroid/util/Pair;

    .line 446
    .line 447
    invoke-direct {v3, v10, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 448
    .line 449
    .line 450
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 451
    .line 452
    .line 453
    new-instance v3, Landroid/util/Pair;

    .line 454
    .line 455
    invoke-direct {v3, v5, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 456
    .line 457
    .line 458
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 459
    .line 460
    .line 461
    new-instance v3, Landroid/util/Pair;

    .line 462
    .line 463
    const-string v4, "data_table_page_token"

    .line 464
    .line 465
    invoke-direct {v3, v4, v12}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 466
    .line 467
    .line 468
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 469
    .line 470
    .line 471
    new-instance v3, Landroid/util/Pair;

    .line 472
    .line 473
    const-string v4, "change_logs_request_token"

    .line 474
    .line 475
    invoke-direct {v3, v4, v11}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 476
    .line 477
    .line 478
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 479
    .line 480
    .line 481
    const-string v3, "backup_change_token_table"

    .line 482
    .line 483
    invoke-direct {v1, v3, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 484
    .line 485
    .line 486
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 487
    .line 488
    .line 489
    goto/16 :goto_3b5

    .line 490
    .line 491
    :pswitch_1ea
    new-instance v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 492
    .line 493
    new-instance v6, Ljava/util/ArrayList;

    .line 494
    .line 495
    const/4 v7, 0x6

    .line 496
    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 497
    .line 498
    .line 499
    new-instance v7, Landroid/util/Pair;

    .line 500
    .line 501
    invoke-direct {v7, v10, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 502
    .line 503
    .line 504
    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 505
    .line 506
    .line 507
    new-instance v4, Landroid/util/Pair;

    .line 508
    .line 509
    const-string v7, "reader_app_id"

    .line 510
    .line 511
    invoke-direct {v4, v7, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 512
    .line 513
    .line 514
    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 515
    .line 516
    .line 517
    new-instance v4, Landroid/util/Pair;

    .line 518
    .line 519
    const-string v8, "writer_app_id"

    .line 520
    .line 521
    invoke-direct {v4, v8, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 522
    .line 523
    .line 524
    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 525
    .line 526
    .line 527
    new-instance v4, Landroid/util/Pair;

    .line 528
    .line 529
    invoke-direct {v4, v5, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 530
    .line 531
    .line 532
    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 533
    .line 534
    .line 535
    new-instance v3, Landroid/util/Pair;

    .line 536
    .line 537
    const-string v4, "read_time"

    .line 538
    .line 539
    invoke-direct {v3, v4, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 540
    .line 541
    .line 542
    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 543
    .line 544
    .line 545
    new-instance v3, Landroid/util/Pair;

    .line 546
    .line 547
    const-string v4, "write_time"

    .line 548
    .line 549
    invoke-direct {v3, v4, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 550
    .line 551
    .line 552
    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 553
    .line 554
    .line 555
    const-string v3, "read_access_logs_table"

    .line 556
    .line 557
    invoke-direct {v1, v3, v6}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 558
    .line 559
    .line 560
    invoke-static {v7}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 561
    .line 562
    .line 563
    move-result-object v3

    .line 564
    invoke-static {v10}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 565
    .line 566
    .line 567
    move-result-object v4

    .line 568
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 569
    .line 570
    .line 571
    invoke-static {v8}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 572
    .line 573
    .line 574
    move-result-object v3

    .line 575
    invoke-static {v10}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 576
    .line 577
    .line 578
    move-result-object v4

    .line 579
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 580
    .line 581
    .line 582
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 583
    .line 584
    .line 585
    goto/16 :goto_3b5

    .line 586
    .line 587
    :pswitch_24a
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/ActivityIntensityRecordHelper;

    .line 588
    .line 589
    invoke-direct {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/ActivityIntensityRecordHelper;-><init>()V

    .line 590
    .line 591
    .line 592
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getCreateTableRequest()Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 593
    .line 594
    .line 595
    move-result-object v1

    .line 596
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 597
    .line 598
    .line 599
    goto/16 :goto_3b5

    .line 600
    .line 601
    :pswitch_258
    sget-object v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 602
    .line 603
    const-string v1, "medical_resource_table"

    .line 604
    .line 605
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->checkTableExists(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Z

    .line 606
    .line 607
    .line 608
    move-result v5

    .line 609
    if-eqz v5, :cond_264

    .line 610
    .line 611
    goto/16 :goto_3b5

    .line 612
    .line 613
    :cond_264
    sget-object v5, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 614
    .line 615
    new-instance v5, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 616
    .line 617
    const-string v8, "medical_data_source_row_id"

    .line 618
    .line 619
    invoke-static {v8, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 620
    .line 621
    .line 622
    move-result-object v13

    .line 623
    const-string v6, "app_info_id"

    .line 624
    .line 625
    invoke-static {v6, v9}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 626
    .line 627
    .line 628
    move-result-object v14

    .line 629
    const-string v15, "display_name"

    .line 630
    .line 631
    move-object/from16 p0, v8

    .line 632
    .line 633
    move-object v8, v15

    .line 634
    invoke-static {v8, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 635
    .line 636
    .line 637
    move-result-object v15

    .line 638
    move-object/from16 v16, v8

    .line 639
    .line 640
    const-string v8, "fhir_base_uri"

    .line 641
    .line 642
    invoke-static {v8, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 643
    .line 644
    .line 645
    move-result-object v8

    .line 646
    move-object/from16 p1, v8

    .line 647
    .line 648
    const-string v8, "fhir_version"

    .line 649
    .line 650
    invoke-static {v8, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 651
    .line 652
    .line 653
    move-result-object v17

    .line 654
    const-string v8, "data_source_uuid"

    .line 655
    .line 656
    move-object/from16 v20, v10

    .line 657
    .line 658
    const-string v10, "BLOB NOT NULL UNIQUE"

    .line 659
    .line 660
    invoke-static {v8, v10}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 661
    .line 662
    .line 663
    move-result-object v18

    .line 664
    const-string v8, "last_modified_time"

    .line 665
    .line 666
    invoke-static {v8, v9}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 667
    .line 668
    .line 669
    move-result-object v19

    .line 670
    move-object/from16 v10, v16

    .line 671
    .line 672
    move-object/from16 v16, p1

    .line 673
    .line 674
    invoke-static/range {v13 .. v19}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 675
    .line 676
    .line 677
    move-result-object v13

    .line 678
    const-string v14, "medical_data_source_table"

    .line 679
    .line 680
    invoke-direct {v5, v14, v13}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 681
    .line 682
    .line 683
    invoke-static {v6}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 684
    .line 685
    .line 686
    move-result-object v13

    .line 687
    invoke-static/range {v20 .. v20}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 688
    .line 689
    .line 690
    move-result-object v15

    .line 691
    invoke-virtual {v5, v2, v13, v15}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 692
    .line 693
    .line 694
    invoke-static {v0, v5}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 695
    .line 696
    .line 697
    invoke-static {v10, v6}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 698
    .line 699
    .line 700
    move-result-object v2

    .line 701
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 702
    .line 703
    .line 704
    move-result v5

    .line 705
    const-string v6, "Index must have at least one column"

    .line 706
    .line 707
    if-nez v5, :cond_38e

    .line 708
    .line 709
    new-instance v5, Ljava/lang/StringBuilder;

    .line 710
    .line 711
    const-string v10, "CREATE UNIQUE INDEX medical_data_source_table_display_name_idx ON medical_data_source_table ("

    .line 712
    .line 713
    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 714
    .line 715
    .line 716
    const-string v10, ", "

    .line 717
    .line 718
    invoke-static {v10, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 719
    .line 720
    .line 721
    move-result-object v2

    .line 722
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 723
    .line 724
    .line 725
    const-string v2, ")"

    .line 726
    .line 727
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 728
    .line 729
    .line 730
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 731
    .line 732
    .line 733
    move-result-object v5

    .line 734
    invoke-virtual {v0, v5}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 735
    .line 736
    .line 737
    new-instance v5, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 738
    .line 739
    const-string v13, "medical_resource_row_id"

    .line 740
    .line 741
    invoke-static {v13, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 742
    .line 743
    .line 744
    move-result-object v15

    .line 745
    const-string v4, "fhir_resource_type"

    .line 746
    .line 747
    invoke-static {v4, v9}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 748
    .line 749
    .line 750
    move-result-object v16

    .line 751
    move-object/from16 p1, v6

    .line 752
    .line 753
    const-string v6, "fhir_resource_id"

    .line 754
    .line 755
    invoke-static {v6, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 756
    .line 757
    .line 758
    move-result-object v17

    .line 759
    move-object/from16 v21, v13

    .line 760
    .line 761
    const-string v13, "fhir_data"

    .line 762
    .line 763
    invoke-static {v13, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 764
    .line 765
    .line 766
    move-result-object v18

    .line 767
    const-string v3, "data_source_id"

    .line 768
    .line 769
    invoke-static {v3, v9}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 770
    .line 771
    .line 772
    move-result-object v19

    .line 773
    invoke-static {v8, v9}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 774
    .line 775
    .line 776
    move-result-object v20

    .line 777
    invoke-static/range {v15 .. v20}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 778
    .line 779
    .line 780
    move-result-object v13

    .line 781
    invoke-direct {v5, v1, v13}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 782
    .line 783
    .line 784
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 785
    .line 786
    .line 787
    move-result-object v13

    .line 788
    invoke-static/range {p0 .. p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 789
    .line 790
    .line 791
    move-result-object v15

    .line 792
    invoke-virtual {v5, v14, v13, v15}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 793
    .line 794
    .line 795
    iget-object v13, v5, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnsToIndex:Ljava/util/List;

    .line 796
    .line 797
    invoke-interface {v13, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 798
    .line 799
    .line 800
    new-instance v8, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 801
    .line 802
    const-string v13, "medical_resource_id"

    .line 803
    .line 804
    invoke-static {v13, v9}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 805
    .line 806
    .line 807
    move-result-object v14

    .line 808
    invoke-static {v7, v9}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 809
    .line 810
    .line 811
    move-result-object v9

    .line 812
    invoke-static {v14, v9}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 813
    .line 814
    .line 815
    move-result-object v9

    .line 816
    const-string v14, "medical_resource_indices_table"

    .line 817
    .line 818
    invoke-direct {v8, v14, v9}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 819
    .line 820
    .line 821
    invoke-static {v13}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 822
    .line 823
    .line 824
    move-result-object v9

    .line 825
    invoke-static/range {v21 .. v21}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 826
    .line 827
    .line 828
    move-result-object v13

    .line 829
    invoke-virtual {v8, v1, v9, v13}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 830
    .line 831
    .line 832
    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 833
    .line 834
    .line 835
    move-result-object v1

    .line 836
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 837
    .line 838
    .line 839
    iput-object v1, v5, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 840
    .line 841
    invoke-static {v0, v5}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 842
    .line 843
    .line 844
    invoke-static {v3, v4, v6}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 845
    .line 846
    .line 847
    move-result-object v1

    .line 848
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 849
    .line 850
    .line 851
    move-result v3

    .line 852
    if-nez v3, :cond_38a

    .line 853
    .line 854
    new-instance v3, Ljava/lang/StringBuilder;

    .line 855
    .line 856
    const-string v4, "CREATE UNIQUE INDEX medical_resource_table_fhir_idx ON medical_resource_table ("

    .line 857
    .line 858
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 859
    .line 860
    .line 861
    invoke-static {v10, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 862
    .line 863
    .line 864
    move-result-object v1

    .line 865
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 866
    .line 867
    .line 868
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 869
    .line 870
    .line 871
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 872
    .line 873
    .line 874
    move-result-object v1

    .line 875
    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 876
    .line 877
    .line 878
    new-instance v1, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;

    .line 879
    .line 880
    invoke-static {v7, v11}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 881
    .line 882
    .line 883
    move-result-object v2

    .line 884
    const-string v3, "medical_data_source_accessed"

    .line 885
    .line 886
    invoke-static {v3, v12}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 887
    .line 888
    .line 889
    move-result-object v3

    .line 890
    invoke-static {v2, v3}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 891
    .line 892
    .line 893
    move-result-object v2

    .line 894
    const-string v3, "access_logs_table"

    .line 895
    .line 896
    invoke-direct {v1, v3, v2}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 897
    .line 898
    .line 899
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/request/AlterTableRequest;->getAddColumnsCommands()Ljava/util/List;

    .line 900
    .line 901
    .line 902
    move-result-object v1

    .line 903
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->executeSqlStatements(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 904
    .line 905
    .line 906
    goto :goto_3b5

    .line 907
    :cond_38a
    invoke-static/range {p1 .. p1}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 908
    .line 909
    .line 910
    goto :goto_3b5

    .line 911
    :cond_38e
    move-object/from16 p1, v6

    .line 912
    .line 913
    invoke-static/range {p1 .. p1}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 914
    .line 915
    .line 916
    goto :goto_3b5

    .line 917
    :pswitch_394
    new-instance v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;

    .line 918
    .line 919
    const/4 v2, 0x1

    .line 920
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;-><init>(I)V

    .line 921
    .line 922
    .line 923
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 924
    .line 925
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 926
    .line 927
    .line 928
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 929
    .line 930
    .line 931
    move-result-object v0

    .line 932
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 933
    .line 934
    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 935
    .line 936
    .line 937
    move-result-object v0

    .line 938
    new-instance v2, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda19;

    .line 939
    .line 940
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 941
    .line 942
    .line 943
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 944
    .line 945
    .line 946
    move-result-object v0

    .line 947
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 948
    .line 949
    .line 950
    :goto_3b5
    return-void

    .line 951
    :pswitch_data_3b6
    .packed-switch 0x0
        :pswitch_2b
        :pswitch_21
        :pswitch_17
    .end packed-switch

    .line 952
    .line 953
    .line 954
    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    .line 960
    .line 961
    :pswitch_data_3c0
    .packed-switch 0x0
        :pswitch_394
        :pswitch_258
        :pswitch_24a
        :pswitch_1ea
        :pswitch_1b5
        :pswitch_15b
        :pswitch_10e
        :pswitch_100
        :pswitch_f2
        :pswitch_e4
        :pswitch_d6
        :pswitch_c8
        :pswitch_60
    .end packed-switch
.end method
