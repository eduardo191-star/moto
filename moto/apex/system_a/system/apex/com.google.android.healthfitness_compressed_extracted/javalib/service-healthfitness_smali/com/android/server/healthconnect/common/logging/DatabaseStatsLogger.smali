.class public final Lcom/android/server/healthconnect/common/logging/DatabaseStatsLogger;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mStatsLog:Landroid/health/HealthFitnessStatsLog;


# virtual methods
.method public final log(Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector;Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;)V
    .registers 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    iget-object v3, v1, Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 8
    .line 9
    iget-object v1, v1, Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 10
    .line 11
    iget-object v4, v3, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 12
    .line 13
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object v4

    .line 17
    const-wide/16 v5, 0x0

    .line 18
    .line 19
    move-wide v11, v5

    .line 20
    :cond_13
    :goto_13
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v7

    .line 24
    if-eqz v7, :cond_2d

    .line 25
    .line 26
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v7

    .line 30
    check-cast v7, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 31
    .line 32
    instance-of v8, v7, Lcom/android/server/healthconnect/fitness/recordhelpers/InstantRecordHelper;

    .line 33
    .line 34
    if-eqz v8, :cond_13

    .line 35
    .line 36
    invoke-virtual {v7}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v7

    .line 40
    invoke-virtual {v1, v7}, Lcom/android/server/healthconnect/storage/TransactionManager;->queryNumEntries(Ljava/lang/String;)J

    .line 41
    .line 42
    .line 43
    move-result-wide v7

    .line 44
    add-long/2addr v11, v7

    .line 45
    goto :goto_13

    .line 46
    :cond_2d
    iget-object v4, v3, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 47
    .line 48
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    move-wide v13, v5

    .line 53
    :cond_34
    :goto_34
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 54
    .line 55
    .line 56
    move-result v7

    .line 57
    if-eqz v7, :cond_52

    .line 58
    .line 59
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v7

    .line 63
    check-cast v7, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 64
    .line 65
    instance-of v8, v7, Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;

    .line 66
    .line 67
    if-eqz v8, :cond_34

    .line 68
    .line 69
    instance-of v8, v7, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;

    .line 70
    .line 71
    if-nez v8, :cond_34

    .line 72
    .line 73
    invoke-virtual {v7}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v7

    .line 77
    invoke-virtual {v1, v7}, Lcom/android/server/healthconnect/storage/TransactionManager;->queryNumEntries(Ljava/lang/String;)J

    .line 78
    .line 79
    .line 80
    move-result-wide v7

    .line 81
    add-long/2addr v13, v7

    .line 82
    goto :goto_34

    .line 83
    :cond_52
    iget-object v3, v3, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 84
    .line 85
    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 86
    .line 87
    .line 88
    move-result-object v3

    .line 89
    move-wide v15, v5

    .line 90
    :cond_59
    :goto_59
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 91
    .line 92
    .line 93
    move-result v4

    .line 94
    if-eqz v4, :cond_73

    .line 95
    .line 96
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v4

    .line 100
    check-cast v4, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 101
    .line 102
    instance-of v7, v4, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;

    .line 103
    .line 104
    if-eqz v7, :cond_59

    .line 105
    .line 106
    invoke-virtual {v4}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v4

    .line 110
    invoke-virtual {v1, v4}, Lcom/android/server/healthconnect/storage/TransactionManager;->queryNumEntries(Ljava/lang/String;)J

    .line 111
    .line 112
    .line 113
    move-result-wide v7

    .line 114
    add-long/2addr v15, v7

    .line 115
    goto :goto_59

    .line 116
    :cond_73
    const-string v3, "change_logs_table"

    .line 117
    .line 118
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->queryNumEntries(Ljava/lang/String;)J

    .line 119
    .line 120
    .line 121
    move-result-wide v17

    .line 122
    cmp-long v3, v11, v5

    .line 123
    .line 124
    if-nez v3, :cond_8a

    .line 125
    .line 126
    cmp-long v3, v13, v5

    .line 127
    .line 128
    if-nez v3, :cond_8a

    .line 129
    .line 130
    cmp-long v3, v15, v5

    .line 131
    .line 132
    if-nez v3, :cond_8a

    .line 133
    .line 134
    cmp-long v3, v17, v5

    .line 135
    .line 136
    if-nez v3, :cond_8a

    .line 137
    .line 138
    goto :goto_a1

    .line 139
    :cond_8a
    iget-object v7, v0, Lcom/android/server/healthconnect/common/logging/DatabaseStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 140
    .line 141
    iget-object v3, v1, Lcom/android/server/healthconnect/storage/TransactionManager;->mHealthConnectDatabase:Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 142
    .line 143
    iget-object v4, v3, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->mContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 144
    .line 145
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteOpenHelper;->getDatabaseName()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v3

    .line 149
    invoke-virtual {v4, v3}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    .line 150
    .line 151
    .line 152
    move-result-object v3

    .line 153
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 154
    .line 155
    .line 156
    move-result-wide v9

    .line 157
    const/16 v8, 0x26a

    .line 158
    .line 159
    invoke-virtual/range {v7 .. v18}, Landroid/health/HealthFitnessStatsLog;->write(IJJJJJ)V

    .line 160
    .line 161
    .line 162
    :goto_a1
    iget-object v3, v2, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 163
    .line 164
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 165
    .line 166
    .line 167
    new-instance v4, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 168
    .line 169
    const-string v7, "medical_resource_table"

    .line 170
    .line 171
    invoke-direct {v4, v7}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    iget-object v3, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 175
    .line 176
    invoke-virtual {v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 177
    .line 178
    .line 179
    move-result-object v3

    .line 180
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/storage/TransactionManager;->count(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)I

    .line 181
    .line 182
    .line 183
    move-result v3

    .line 184
    const-string v4, "medical_data_source_table"

    .line 185
    .line 186
    if-nez v3, :cond_d3

    .line 187
    .line 188
    iget-object v2, v2, Lcom/android/server/healthconnect/common/logging/UsageStatsCollector;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 189
    .line 190
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 191
    .line 192
    .line 193
    new-instance v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 194
    .line 195
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 196
    .line 197
    .line 198
    iget-object v2, v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 199
    .line 200
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 201
    .line 202
    .line 203
    move-result-object v2

    .line 204
    invoke-static {v2, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->count(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)I

    .line 205
    .line 206
    .line 207
    move-result v2

    .line 208
    if-nez v2, :cond_d3

    .line 209
    .line 210
    goto/16 :goto_147

    .line 211
    .line 212
    :cond_d3
    sget-object v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 213
    .line 214
    sget-object v2, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 215
    .line 216
    const-string v2, "medical_resource_indices_table"

    .line 217
    .line 218
    invoke-static {v4, v7, v2}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    .line 219
    .line 220
    .line 221
    move-result-object v2

    .line 222
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    .line 223
    .line 224
    .line 225
    move-result v3

    .line 226
    if-eqz v3, :cond_e8

    .line 227
    .line 228
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 229
    .line 230
    .line 231
    move-result-object v1

    .line 232
    goto :goto_13a

    .line 233
    :cond_e8
    new-instance v3, Ljava/lang/StringBuilder;

    .line 234
    .line 235
    const-string v4, "SELECT SUM(pgsize) FROM dbstat WHERE name IN ("

    .line 236
    .line 237
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 238
    .line 239
    .line 240
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    .line 241
    .line 242
    .line 243
    move-result v4

    .line 244
    new-array v4, v4, [Ljava/lang/String;

    .line 245
    .line 246
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 247
    .line 248
    .line 249
    move-result-object v2

    .line 250
    const/4 v5, 0x0

    .line 251
    :goto_fa
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 252
    .line 253
    .line 254
    move-result v6

    .line 255
    if-eqz v6, :cond_111

    .line 256
    .line 257
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 258
    .line 259
    .line 260
    move-result-object v6

    .line 261
    check-cast v6, Ljava/lang/String;

    .line 262
    .line 263
    const-string v7, "?,"

    .line 264
    .line 265
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    .line 267
    .line 268
    add-int/lit8 v7, v5, 0x1

    .line 269
    .line 270
    aput-object v6, v4, v5

    .line 271
    .line 272
    move v5, v7

    .line 273
    goto :goto_fa

    .line 274
    :cond_111
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    .line 275
    .line 276
    .line 277
    move-result v2

    .line 278
    add-int/lit8 v2, v2, -0x1

    .line 279
    .line 280
    const/16 v5, 0x29

    .line 281
    .line 282
    invoke-virtual {v3, v2, v5}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 283
    .line 284
    .line 285
    const/4 v2, 0x0

    .line 286
    :try_start_11d
    new-instance v5, Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector$$ExternalSyntheticLambda0;

    .line 287
    .line 288
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 289
    .line 290
    .line 291
    iput-object v3, v5, Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StringBuilder;

    .line 292
    .line 293
    iput-object v4, v5, Lcom/android/server/healthconnect/common/logging/DatabaseStatsCollector$$ExternalSyntheticLambda0;->f$1:[Ljava/lang/String;

    .line 294
    .line 295
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 296
    .line 297
    .line 298
    invoke-virtual {v1, v5}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;)Ljava/lang/Object;

    .line 299
    .line 300
    .line 301
    move-result-object v1

    .line 302
    check-cast v1, Ljava/lang/Long;

    .line 303
    .line 304
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 305
    .line 306
    .line 307
    move-result-wide v3
    :try_end_133
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_11d .. :try_end_133} :catch_139

    .line 308
    const-wide/16 v5, -0x1

    .line 309
    .line 310
    cmp-long v3, v3, v5

    .line 311
    .line 312
    if-nez v3, :cond_13a

    .line 313
    .line 314
    :catch_139
    move-object v1, v2

    .line 315
    :cond_13a
    :goto_13a
    if-eqz v1, :cond_147

    .line 316
    .line 317
    iget-object v0, v0, Lcom/android/server/healthconnect/common/logging/DatabaseStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 318
    .line 319
    const/16 v2, 0x3d8

    .line 320
    .line 321
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 322
    .line 323
    .line 324
    move-result-wide v3

    .line 325
    invoke-virtual {v0, v2, v3, v4}, Landroid/health/HealthFitnessStatsLog;->write(IJ)V

    .line 326
    .line 327
    .line 328
    :cond_147
    :goto_147
    return-void
.end method
