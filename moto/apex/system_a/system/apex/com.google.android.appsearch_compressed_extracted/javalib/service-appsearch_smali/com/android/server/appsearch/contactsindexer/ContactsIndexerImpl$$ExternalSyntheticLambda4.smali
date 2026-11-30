.class public final synthetic Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

.field public synthetic f$1:Landroid/database/Cursor;

.field public synthetic f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

.field public synthetic f$3:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

.field public synthetic f$4:Z


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

    .line 4
    .line 5
    iget-object v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;->f$1:Landroid/database/Cursor;

    .line 6
    .line 7
    iget-object v3, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 8
    .line 9
    iget-object v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;->f$3:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 10
    .line 11
    iget-boolean v5, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;->f$4:Z

    .line 12
    .line 13
    move-object/from16 v0, p1

    .line 14
    .line 15
    check-cast v0, Ljava/lang/Void;

    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    :try_start_16
    const-string v0, "contact_id"

    .line 24
    .line 25
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    const-string v7, "lookup"

    .line 30
    .line 31
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 32
    .line 33
    .line 34
    move-result v7

    .line 35
    const-string v8, "photo_thumb_uri"

    .line 36
    .line 37
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    move-result v8

    .line 41
    const-string v9, "display_name"

    .line 42
    .line 43
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 44
    .line 45
    .line 46
    move-result v9

    .line 47
    const-string v10, "starred"

    .line 48
    .line 49
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 50
    .line 51
    .line 52
    move-result v10

    .line 53
    const-string v11, "phonetic_name"

    .line 54
    .line 55
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    move-result v11

    .line 59
    const/4 v12, 0x0

    .line 60
    const-wide/16 v15, -0x1

    .line 61
    .line 62
    :goto_3d
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    .line 63
    .line 64
    .line 65
    move-result v17

    .line 66
    if-eqz v17, :cond_149

    .line 67
    .line 68
    const-wide/16 v17, -0x1

    .line 69
    .line 70
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 71
    .line 72
    .line 73
    move-result-wide v13

    .line 74
    cmp-long v19, v13, v15

    .line 75
    .line 76
    if-eqz v19, :cond_119

    .line 77
    .line 78
    cmp-long v15, v15, v17

    .line 79
    .line 80
    if-eqz v15, :cond_5a

    .line 81
    .line 82
    invoke-virtual {v4, v12, v3}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->add(Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)V

    .line 83
    .line 84
    .line 85
    goto :goto_5a

    .line 86
    :catch_55
    move-exception v0

    .line 87
    move/from16 v22, v5

    .line 88
    .line 89
    goto/16 :goto_15d

    .line 90
    .line 91
    :cond_5a
    :goto_5a
    const/4 v12, -0x1

    .line 92
    if-eq v9, v12, :cond_62

    .line 93
    .line 94
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v15
    :try_end_61
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_61} :catch_55

    .line 98
    goto :goto_63

    .line 99
    :cond_62
    const/4 v15, 0x0

    .line 100
    :goto_63
    if-nez v15, :cond_67

    .line 101
    .line 102
    const-string v15, ""

    .line 103
    .line 104
    :cond_67
    :try_start_67
    new-instance v6, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;

    .line 105
    .line 106
    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v12

    .line 110
    invoke-direct {v6, v12, v15}, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    const/4 v12, -0x1

    .line 114
    if-eq v8, v12, :cond_78

    .line 115
    .line 116
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v15

    .line 120
    goto :goto_79

    .line 121
    :cond_78
    const/4 v15, 0x0

    .line 122
    :goto_79
    if-eq v7, v12, :cond_84

    .line 123
    .line 124
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object v16

    .line 128
    move/from16 v19, v0

    .line 129
    .line 130
    move-object/from16 v0, v16

    .line 131
    .line 132
    goto :goto_87

    .line 133
    :cond_84
    move/from16 v19, v0

    .line 134
    .line 135
    const/4 v0, 0x0

    .line 136
    :goto_87
    const/16 v20, 0x0

    .line 137
    .line 138
    if-eq v10, v12, :cond_93

    .line 139
    .line 140
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    .line 141
    .line 142
    .line 143
    move-result v12

    .line 144
    if-eqz v12, :cond_93

    .line 145
    .line 146
    const/4 v12, 0x1

    .line 147
    goto :goto_95

    .line 148
    :cond_93
    move/from16 v12, v20

    .line 149
    .line 150
    :goto_95
    if-eqz v0, :cond_9e

    .line 151
    .line 152
    invoke-static {v13, v14, v0}, Landroid/provider/ContactsContract$Contacts;->getLookupUri(JLjava/lang/String;)Landroid/net/Uri;

    .line 153
    .line 154
    .line 155
    move-result-object v0

    .line 156
    move-object/from16 v21, v0

    .line 157
    .line 158
    goto :goto_a0

    .line 159
    :cond_9e
    const/16 v21, 0x0

    .line 160
    .line 161
    :goto_a0
    const-string v0, "isImportant"
    :try_end_a2
    .catch Ljava/lang/RuntimeException; {:try_start_67 .. :try_end_a2} :catch_55

    .line 162
    .line 163
    move/from16 v22, v5

    .line 164
    .line 165
    move/from16 v23, v7

    .line 166
    .line 167
    const/4 v5, 0x1

    .line 168
    :try_start_a7
    new-array v7, v5, [Z

    .line 169
    .line 170
    aput-boolean v12, v7, v20

    .line 171
    .line 172
    invoke-virtual {v6, v0, v7}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBoolean(Ljava/lang/String;[Z)Landroid/app/appsearch/GenericDocument$Builder;

    .line 173
    .line 174
    .line 175
    if-eqz v21, :cond_bd

    .line 176
    .line 177
    const-string v0, "externalUri"

    .line 178
    .line 179
    invoke-virtual/range {v21 .. v21}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v5

    .line 183
    filled-new-array {v5}, [Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object v5

    .line 187
    invoke-virtual {v6, v0, v5}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 188
    .line 189
    .line 190
    :cond_bd
    if-eqz v15, :cond_d3

    .line 191
    .line 192
    invoke-static {v15}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 193
    .line 194
    .line 195
    move-result-object v0

    .line 196
    const-string v5, "imageUri"

    .line 197
    .line 198
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v0

    .line 205
    filled-new-array {v0}, [Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v0

    .line 209
    invoke-virtual {v6, v5, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 210
    .line 211
    .line 212
    :cond_d3
    const/4 v12, -0x1

    .line 213
    goto :goto_d8

    .line 214
    :catch_d5
    move-exception v0

    .line 215
    goto/16 :goto_15d

    .line 216
    .line 217
    :goto_d8
    if-eq v11, v12, :cond_df

    .line 218
    .line 219
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    goto :goto_e0

    .line 224
    :cond_df
    const/4 v0, 0x0

    .line 225
    :goto_e0
    if-eqz v0, :cond_f2

    .line 226
    .line 227
    iget-object v5, v6, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNameTypes:Ljava/util/List;

    .line 228
    .line 229
    const-wide/16 v15, 0x2

    .line 230
    .line 231
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 232
    .line 233
    .line 234
    move-result-object v7

    .line 235
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 236
    .line 237
    .line 238
    iget-object v5, v6, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;->mAdditionalNames:Ljava/util/List;

    .line 239
    .line 240
    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    .line 242
    .line 243
    :cond_f2
    new-instance v12, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;

    .line 244
    .line 245
    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v0

    .line 249
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 250
    .line 251
    .line 252
    move v5, v8

    .line 253
    move-wide/from16 v7, v17

    .line 254
    .line 255
    iput-wide v7, v12, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mCreationTimestampMillis:J

    .line 256
    .line 257
    new-instance v7, Landroid/util/ArrayMap;

    .line 258
    .line 259
    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    .line 260
    .line 261
    .line 262
    iput-object v7, v12, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mContactPointBuilderHelpers:Ljava/util/Map;

    .line 263
    .line 264
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    iput-object v0, v12, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mId:Ljava/lang/String;

    .line 268
    .line 269
    iput-object v6, v12, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/Person$Builder;

    .line 270
    .line 271
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 272
    .line 273
    .line 274
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 275
    .line 276
    .line 277
    move-result-wide v6

    .line 278
    iput-wide v6, v12, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->mCreationTimestampMillis:J

    .line 279
    .line 280
    move-wide v15, v13

    .line 281
    goto :goto_120

    .line 282
    :cond_119
    move/from16 v19, v0

    .line 283
    .line 284
    move/from16 v22, v5

    .line 285
    .line 286
    move/from16 v23, v7

    .line 287
    .line 288
    move v5, v8

    .line 289
    :goto_120
    if-eqz v12, :cond_140

    .line 290
    .line 291
    iget-object v0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->mContactDataHandler:Lcom/android/server/appsearch/contactsindexer/ContactDataHandler;

    .line 292
    .line 293
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 294
    .line 295
    .line 296
    const-string v6, "mimetype"

    .line 297
    .line 298
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 299
    .line 300
    .line 301
    move-result v6

    .line 302
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 303
    .line 304
    .line 305
    move-result-object v6

    .line 306
    iget-object v0, v0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler;->mHandlers:Ljava/util/Map;

    .line 307
    .line 308
    check-cast v0, Landroid/util/ArrayMap;

    .line 309
    .line 310
    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    .line 312
    .line 313
    move-result-object v0

    .line 314
    check-cast v0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;

    .line 315
    .line 316
    if-eqz v0, :cond_140

    .line 317
    .line 318
    invoke-virtual {v0, v12, v2}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->addData(Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;Landroid/database/Cursor;)V

    .line 319
    .line 320
    .line 321
    :cond_140
    move v8, v5

    .line 322
    move/from16 v0, v19

    .line 323
    .line 324
    move/from16 v5, v22

    .line 325
    .line 326
    move/from16 v7, v23

    .line 327
    .line 328
    goto/16 :goto_3d

    .line 329
    .line 330
    :cond_149
    move/from16 v22, v5

    .line 331
    .line 332
    invoke-interface {v2}, Landroid/database/Cursor;->isAfterLast()Z

    .line 333
    .line 334
    .line 335
    move-result v0

    .line 336
    if-eqz v0, :cond_187

    .line 337
    .line 338
    const-wide/16 v17, -0x1

    .line 339
    .line 340
    cmp-long v0, v15, v17

    .line 341
    .line 342
    if-eqz v0, :cond_187

    .line 343
    .line 344
    if-eqz v12, :cond_187

    .line 345
    .line 346
    invoke-virtual {v4, v12, v3}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->add(Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)V
    :try_end_15c
    .catch Ljava/lang/RuntimeException; {:try_start_a7 .. :try_end_15c} :catch_d5

    .line 347
    .line 348
    .line 349
    goto :goto_187

    .line 350
    :goto_15d
    iget-object v1, v3, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 351
    .line 352
    const/16 v2, 0x2710

    .line 353
    .line 354
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 355
    .line 356
    .line 357
    move-result-object v2

    .line 358
    check-cast v1, Landroid/util/ArraySet;

    .line 359
    .line 360
    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 361
    .line 362
    .line 363
    const-string v1, "ContactsIndexerImpl"

    .line 364
    .line 365
    const-string v2, "Error while indexing documents from the cursor"

    .line 366
    .line 367
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 368
    .line 369
    .line 370
    if-nez v22, :cond_187

    .line 371
    .line 372
    invoke-virtual {v4, v3}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->flushAsync(Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;

    .line 373
    .line 374
    .line 375
    move-result-object v1

    .line 376
    new-instance v2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda6;

    .line 377
    .line 378
    const/4 v5, 0x1

    .line 379
    invoke-direct {v2, v5}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda6;-><init>(I)V

    .line 380
    .line 381
    .line 382
    iput-object v0, v2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda6;->f$0:Ljava/lang/RuntimeException;

    .line 383
    .line 384
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 385
    .line 386
    .line 387
    invoke-virtual {v1, v2}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 388
    .line 389
    .line 390
    move-result-object v0

    .line 391
    goto :goto_18b

    .line 392
    :cond_187
    :goto_187
    invoke-virtual {v4, v3}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->flushAsync(Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;

    .line 393
    .line 394
    .line 395
    move-result-object v0

    .line 396
    :goto_18b
    return-object v0
.end method
