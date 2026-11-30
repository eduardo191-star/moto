.class public final synthetic Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

.field public synthetic f$1:Landroid/database/sqlite/SQLiteDatabase;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda1;->f$1:Landroid/database/sqlite/SQLiteDatabase;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    invoke-static {v3, v3, v3}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getReadQueryForDataSourcesFilterOnIdsAndAppIdsAndResourceTypes(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v4

    .line 14
    invoke-virtual {v2, v0, v4}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->read(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Landroid/database/Cursor;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    :try_start_11
    invoke-static {v4}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getMedicalDataSourcesWithTimestamps(Landroid/database/Cursor;)Ljava/util/List;

    .line 19
    .line 20
    .line 21
    move-result-object v5
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_125

    .line 22
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 23
    .line 24
    .line 25
    new-instance v4, Landroid/util/ArrayMap;

    .line 26
    .line 27
    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    .line 28
    .line 29
    .line 30
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 31
    .line 32
    .line 33
    move-result-object v5

    .line 34
    :goto_21
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 35
    .line 36
    .line 37
    move-result v6

    .line 38
    if-eqz v6, :cond_121

    .line 39
    .line 40
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v6

    .line 44
    check-cast v6, Landroid/util/Pair;

    .line 45
    .line 46
    iget-object v7, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 47
    .line 48
    check-cast v7, Landroid/health/connect/datatypes/MedicalDataSource;

    .line 49
    .line 50
    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast v6, Ljava/lang/Long;

    .line 53
    .line 54
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    .line 56
    .line 57
    iget-object v8, v2, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 58
    .line 59
    invoke-virtual {v7}, Landroid/health/connect/datatypes/MedicalDataSource;->getPackageName()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v9

    .line 63
    invoke-virtual {v8, v9}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 64
    .line 65
    .line 66
    move-result-wide v8

    .line 67
    const-wide/16 v10, -0x1

    .line 68
    .line 69
    cmp-long v12, v8, v10

    .line 70
    .line 71
    if-eqz v12, :cond_11b

    .line 72
    .line 73
    sget-object v12, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 74
    .line 75
    new-instance v12, Landroid/content/ContentValues;

    .line 76
    .line 77
    invoke-direct {v12}, Landroid/content/ContentValues;-><init>()V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v7}, Landroid/health/connect/datatypes/MedicalDataSource;->getId()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v13

    .line 84
    invoke-static {v13}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    .line 85
    .line 86
    .line 87
    move-result-object v13

    .line 88
    invoke-static {v13}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertUUIDToBytes(Ljava/util/UUID;)[B

    .line 89
    .line 90
    .line 91
    move-result-object v13

    .line 92
    const-string v14, "data_source_uuid"

    .line 93
    .line 94
    invoke-virtual {v12, v14, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v7}, Landroid/health/connect/datatypes/MedicalDataSource;->getDisplayName()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v13

    .line 101
    const-string v14, "display_name"

    .line 102
    .line 103
    invoke-virtual {v12, v14, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v7}, Landroid/health/connect/datatypes/MedicalDataSource;->getFhirBaseUri()Landroid/net/Uri;

    .line 107
    .line 108
    .line 109
    move-result-object v13

    .line 110
    invoke-virtual {v13}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v13

    .line 114
    const-string v15, "fhir_base_uri"

    .line 115
    .line 116
    invoke-virtual {v12, v15, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v7}, Landroid/health/connect/datatypes/MedicalDataSource;->getFhirVersion()Landroid/health/connect/datatypes/FhirVersion;

    .line 120
    .line 121
    .line 122
    move-result-object v13

    .line 123
    invoke-virtual {v13}, Landroid/health/connect/datatypes/FhirVersion;->toString()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v13

    .line 127
    const-string v15, "fhir_version"

    .line 128
    .line 129
    invoke-virtual {v12, v15, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 133
    .line 134
    .line 135
    move-result-object v13

    .line 136
    const-string v15, "app_info_id"

    .line 137
    .line 138
    invoke-virtual {v12, v15, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 139
    .line 140
    .line 141
    const-string v13, "last_modified_time"

    .line 142
    .line 143
    invoke-virtual {v12, v13, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 144
    .line 145
    .line 146
    const/4 v6, 0x4

    .line 147
    const-string v13, "medical_data_source_table"

    .line 148
    .line 149
    invoke-virtual {v1, v13, v3, v12, v6}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 150
    .line 151
    .line 152
    move-result-wide v16

    .line 153
    cmp-long v6, v16, v10

    .line 154
    .line 155
    if-nez v6, :cond_10e

    .line 156
    .line 157
    invoke-virtual {v7}, Landroid/health/connect/datatypes/MedicalDataSource;->getDisplayName()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v6

    .line 161
    iget-object v10, v2, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 162
    .line 163
    new-instance v11, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 164
    .line 165
    invoke-direct {v11, v13}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    new-instance v12, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 169
    .line 170
    sget-object v13, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 171
    .line 172
    invoke-direct {v12, v13}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 173
    .line 174
    .line 175
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 176
    .line 177
    .line 178
    move-result-object v8

    .line 179
    invoke-static {v8}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 180
    .line 181
    .line 182
    move-result-object v8

    .line 183
    invoke-virtual {v12, v15, v8}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 184
    .line 185
    .line 186
    invoke-static {v6}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 187
    .line 188
    .line 189
    move-result-object v6

    .line 190
    invoke-virtual {v12, v14, v6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClause(Ljava/lang/String;Ljava/util/List;)V

    .line 191
    .line 192
    .line 193
    iput-object v12, v11, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 194
    .line 195
    const-string v6, "medical_data_source_row_id"

    .line 196
    .line 197
    invoke-static {v6}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 198
    .line 199
    .line 200
    move-result-object v8

    .line 201
    iput-object v8, v11, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 202
    .line 203
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 204
    .line 205
    .line 206
    const/4 v8, 0x0

    .line 207
    invoke-virtual {v11, v8}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v8

    .line 211
    invoke-virtual {v1, v8, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 212
    .line 213
    .line 214
    move-result-object v8

    .line 215
    :try_start_d6
    invoke-interface {v8}, Landroid/database/Cursor;->getCount()I

    .line 216
    .line 217
    .line 218
    move-result v9

    .line 219
    const/4 v10, 0x1

    .line 220
    if-ne v9, v10, :cond_f7

    .line 221
    .line 222
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    .line 223
    .line 224
    .line 225
    move-result v9

    .line 226
    if-eqz v9, :cond_ef

    .line 227
    .line 228
    invoke-interface {v8, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 229
    .line 230
    .line 231
    move-result v6

    .line 232
    invoke-interface {v8, v6}, Landroid/database/Cursor;->getLong(I)J

    .line 233
    .line 234
    .line 235
    move-result-wide v16
    :try_end_eb
    .catchall {:try_start_d6 .. :try_end_eb} :catchall_101

    .line 236
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 237
    .line 238
    .line 239
    goto :goto_10e

    .line 240
    :cond_ef
    :try_start_ef
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 241
    .line 242
    const-string v1, "No dataSources with the displayName and appId exists."

    .line 243
    .line 244
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 245
    .line 246
    .line 247
    throw v0

    .line 248
    :cond_f7
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 249
    .line 250
    const-string v1, "There should only exist one dataSource row with the given displayName and appId."

    .line 251
    .line 252
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 253
    .line 254
    .line 255
    throw v0
    :try_end_ff
    .catchall {:try_start_ef .. :try_end_ff} :catchall_101

    .line 256
    :goto_ff
    move-object v1, v0

    .line 257
    goto :goto_103

    .line 258
    :catchall_101
    move-exception v0

    .line 259
    goto :goto_ff

    .line 260
    :goto_103
    if-eqz v8, :cond_10d

    .line 261
    .line 262
    :try_start_105
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_108
    .catchall {:try_start_105 .. :try_end_108} :catchall_109

    .line 263
    .line 264
    .line 265
    goto :goto_10d

    .line 266
    :catchall_109
    move-exception v0

    .line 267
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 268
    .line 269
    .line 270
    :cond_10d
    :goto_10d
    throw v1

    .line 271
    :cond_10e
    :goto_10e
    invoke-virtual {v7}, Landroid/health/connect/datatypes/MedicalDataSource;->getId()Ljava/lang/String;

    .line 272
    .line 273
    .line 274
    move-result-object v6

    .line 275
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 276
    .line 277
    .line 278
    move-result-object v7

    .line 279
    invoke-virtual {v4, v6, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    .line 281
    .line 282
    goto/16 :goto_21

    .line 283
    .line 284
    :cond_11b
    const-string v0, "App id does not exist."

    .line 285
    .line 286
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 287
    .line 288
    .line 289
    return-void

    .line 290
    :cond_121
    invoke-static {v0, v1, v4}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mergeMedicalResourceAndIndices(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Map;)V

    .line 291
    .line 292
    .line 293
    return-void

    .line 294
    :catchall_125
    move-exception v0

    .line 295
    move-object v1, v0

    .line 296
    :try_start_127
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_12a
    .catchall {:try_start_127 .. :try_end_12a} :catchall_12b

    .line 297
    .line 298
    .line 299
    goto :goto_12f

    .line 300
    :catchall_12b
    move-exception v0

    .line 301
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 302
    .line 303
    .line 304
    :goto_12f
    throw v1
.end method
