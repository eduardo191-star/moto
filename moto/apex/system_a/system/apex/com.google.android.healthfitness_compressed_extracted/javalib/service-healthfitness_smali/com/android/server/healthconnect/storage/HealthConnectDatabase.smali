.class public final Lcom/android/server/healthconnect/storage/HealthConnectDatabase;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final DEFAULT_DATABASE_NAME:Ljava/lang/String; = "healthconnect.db"


# instance fields
.field public final mContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/storage/HealthConnectContext;)V
    .registers 3

    .line 12
    const-string v0, "healthconnect.db"

    invoke-direct {p0, p1, v0}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;-><init>(Lcom/android/server/healthconnect/storage/HealthConnectContext;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/healthconnect/storage/HealthConnectContext;Ljava/lang/String;)V
    .registers 5

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->getDbVersion()I

    .line 3
    .line 4
    .line 5
    move-result v1

    .line 6
    invoke-direct {p0, p1, p2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->mContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 10
    .line 11
    return-void
.end method

.method public static createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V
    .registers 14

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "CREATE TABLE IF NOT EXISTS "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mTableName:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, " ("

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnInfo:Ljava/util/List;

    .line 19
    .line 20
    new-instance v2, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$$ExternalSyntheticLambda0;

    .line 21
    .line 22
    const/4 v3, 0x0

    .line 23
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$$ExternalSyntheticLambda0;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iput-object v0, v2, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StringBuilder;

    .line 27
    .line 28
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 29
    .line 30
    .line 31
    invoke-interface {v1, v2}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 32
    .line 33
    .line 34
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mGeneratedColumnInfo:Ljava/util/List;

    .line 35
    .line 36
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    :goto_27
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    if-eqz v2, :cond_52

    .line 45
    .line 46
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    check-cast v2, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;

    .line 51
    .line 52
    iget-object v4, v2, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;->columnName:Ljava/lang/String;

    .line 53
    .line 54
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    const-string v4, " "

    .line 58
    .line 59
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    const-string v4, "INTEGER"

    .line 63
    .line 64
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    const-string v4, " AS ("

    .line 68
    .line 69
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    iget-object v2, v2, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$GeneratedColumnInfo;->expression:Ljava/lang/String;

    .line 73
    .line 74
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    const-string v2, "), "

    .line 78
    .line 79
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    goto :goto_27

    .line 83
    :cond_52
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mForeignKeys:Ljava/util/List;

    .line 84
    .line 85
    const-string v2, "("

    .line 86
    .line 87
    const-string v4, ","

    .line 88
    .line 89
    if-eqz v1, :cond_a2

    .line 90
    .line 91
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    :goto_5e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 96
    .line 97
    .line 98
    move-result v5

    .line 99
    if-eqz v5, :cond_a2

    .line 100
    .line 101
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v5

    .line 105
    check-cast v5, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;

    .line 106
    .line 107
    new-instance v6, Ljava/lang/StringBuilder;

    .line 108
    .line 109
    const-string v7, " FOREIGN KEY ("

    .line 110
    .line 111
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    iget-object v7, v5, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mColumnNames:Ljava/util/List;

    .line 115
    .line 116
    invoke-static {v4, v7}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v7

    .line 120
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    const-string v7, ") REFERENCES "

    .line 124
    .line 125
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    iget-object v7, v5, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mReferencedTableName:Ljava/lang/String;

    .line 129
    .line 130
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    iget-object v5, v5, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mReferencedColumnNames:Ljava/util/List;

    .line 137
    .line 138
    invoke-static {v4, v5}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v5

    .line 142
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    const-string v5, ") ON DELETE CASCADE"

    .line 146
    .line 147
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v5

    .line 154
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    const-string v5, ", "

    .line 158
    .line 159
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    .line 161
    .line 162
    goto :goto_5e

    .line 163
    :cond_a2
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mUniqueColumns:Ljava/util/List;

    .line 164
    .line 165
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 166
    .line 167
    .line 168
    move-result v1

    .line 169
    if-nez v1, :cond_bc

    .line 170
    .line 171
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mUniqueColumns:Ljava/util/List;

    .line 172
    .line 173
    new-instance v5, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$$ExternalSyntheticLambda0;

    .line 174
    .line 175
    const/4 v6, 0x1

    .line 176
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$$ExternalSyntheticLambda0;-><init>(I)V

    .line 177
    .line 178
    .line 179
    iput-object v0, v5, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StringBuilder;

    .line 180
    .line 181
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 182
    .line 183
    .line 184
    check-cast v1, Ljava/util/ArrayList;

    .line 185
    .line 186
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    .line 187
    .line 188
    .line 189
    :cond_bc
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 190
    .line 191
    .line 192
    move-result v1

    .line 193
    const/4 v5, 0x2

    .line 194
    sub-int/2addr v1, v5

    .line 195
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 196
    .line 197
    .line 198
    const-string v1, ")"

    .line 199
    .line 200
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    .line 202
    .line 203
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object v0

    .line 207
    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 208
    .line 209
    .line 210
    new-instance v0, Ljava/util/ArrayList;

    .line 211
    .line 212
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 213
    .line 214
    .line 215
    iget-object v6, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mForeignKeys:Ljava/util/List;

    .line 216
    .line 217
    if-eqz v6, :cond_131

    .line 218
    .line 219
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 220
    .line 221
    .line 222
    move-result-object v6

    .line 223
    :goto_de
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 224
    .line 225
    .line 226
    move-result v7

    .line 227
    if-eqz v7, :cond_131

    .line 228
    .line 229
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 230
    .line 231
    .line 232
    move-result-object v7

    .line 233
    check-cast v7, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;

    .line 234
    .line 235
    add-int/lit8 v8, v3, 0x1

    .line 236
    .line 237
    iget-object v9, v7, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->this$0:Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 238
    .line 239
    iget-object v9, v9, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mTableName:Ljava/lang/String;

    .line 240
    .line 241
    new-instance v10, Ljava/lang/StringBuilder;

    .line 242
    .line 243
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 244
    .line 245
    .line 246
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    .line 248
    .line 249
    const-string v11, "_"

    .line 250
    .line 251
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    .line 253
    .line 254
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 255
    .line 256
    .line 257
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object v3

    .line 261
    iget-object v7, v7, Lcom/android/server/healthconnect/storage/request/CreateTableRequest$ForeignKey;->mColumnNames:Ljava/util/List;

    .line 262
    .line 263
    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    new-instance v10, Ljava/lang/StringBuilder;

    .line 267
    .line 268
    const-string v11, "CREATE INDEX IF NOT EXISTS idx_"

    .line 269
    .line 270
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 271
    .line 272
    .line 273
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    .line 275
    .line 276
    const-string v3, " ON "

    .line 277
    .line 278
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    .line 283
    .line 284
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    .line 286
    .line 287
    invoke-static {v4, v7}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 288
    .line 289
    .line 290
    move-result-object v3

    .line 291
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    .line 293
    .line 294
    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    .line 296
    .line 297
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 298
    .line 299
    .line 300
    move-result-object v3

    .line 301
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 302
    .line 303
    .line 304
    move v3, v8

    .line 305
    goto :goto_de

    .line 306
    :cond_131
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnsToIndex:Ljava/util/List;

    .line 307
    .line 308
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 309
    .line 310
    .line 311
    move-result v1

    .line 312
    if-nez v1, :cond_155

    .line 313
    .line 314
    iget-object v1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnsToIndex:Ljava/util/List;

    .line 315
    .line 316
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 317
    .line 318
    .line 319
    move-result-object v1

    .line 320
    :goto_13f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 321
    .line 322
    .line 323
    move-result v2

    .line 324
    if-eqz v2, :cond_155

    .line 325
    .line 326
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object v2

    .line 330
    check-cast v2, Ljava/lang/String;

    .line 331
    .line 332
    iget-object v3, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mTableName:Ljava/lang/String;

    .line 333
    .line 334
    invoke-static {v3, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->getCreateIndexCommand(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v2

    .line 338
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 339
    .line 340
    .line 341
    goto :goto_13f

    .line 342
    :cond_155
    new-instance v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;

    .line 343
    .line 344
    invoke-direct {v1, v5}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;-><init>(I)V

    .line 345
    .line 346
    .line 347
    iput-object p0, v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 348
    .line 349
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 350
    .line 351
    .line 352
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    .line 353
    .line 354
    .line 355
    iget-object p1, p1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 356
    .line 357
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 358
    .line 359
    .line 360
    move-result-object p1

    .line 361
    :goto_168
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 362
    .line 363
    .line 364
    move-result v0

    .line 365
    if-eqz v0, :cond_178

    .line 366
    .line 367
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 368
    .line 369
    .line 370
    move-result-object v0

    .line 371
    check-cast v0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 372
    .line 373
    invoke-static {p0, v0}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 374
    .line 375
    .line 376
    goto :goto_168

    .line 377
    :cond_178
    return-void
.end method


# virtual methods
.method public final onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2

    .line 1
    const/4 p0, 0x1

    .line 2
    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->setForeignKeyConstraintsEnabled(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public final onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3

    .line 1
    const/4 p0, 0x0

    .line 2
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->getDbVersion()I

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    invoke-static {p1, p0, v0}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4

    .line 1
    new-instance p0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string p1, "onDowngrade oldVersion = "

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string p1, " newVersion = "

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    const-string p1, "HealthConnectDatabase"

    .line 24
    .line 25
    invoke-static {p1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public final onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->isReadOnly()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    :try_start_7
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/DevelopmentDatabaseHelper;->dropDevelopmentSettingsTable(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_a
    .catch Landroid/database/SQLException; {:try_start_7 .. :try_end_a} :catch_b

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :catch_b
    move-exception p0

    .line 13
    const-string p1, "HealthConnectDevDb"

    .line 14
    .line 15
    const-string v0, "Unable to drop dev db settings table"

    .line 16
    .line 17
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public final onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4

    .line 1
    invoke-static {p1, p2, p3}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
