.class public final Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static extract(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)Ljava/util/List;
    .registers 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p3

    .line 6
    .line 7
    new-instance v3, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    .line 10
    .line 11
    .line 12
    move-result v4

    .line 13
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 14
    .line 15
    .line 16
    const/4 v5, 0x0

    .line 17
    :goto_10
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    .line 18
    .line 19
    .line 20
    move-result v6

    .line 21
    if-ge v5, v6, :cond_28

    .line 22
    .line 23
    move-object/from16 v6, p2

    .line 24
    .line 25
    :try_start_18
    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v7

    .line 29
    check-cast v7, Landroid/app/appsearch/GenericDocument;

    .line 30
    .line 31
    invoke-static {v7}, Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument;->create(Landroid/app/appsearch/GenericDocument;)Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument;

    .line 32
    .line 33
    .line 34
    move-result-object v7

    .line 35
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_18 .. :try_end_25} :catch_25

    .line 36
    .line 37
    .line 38
    :catch_25
    add-int/lit8 v5, v5, 0x1

    .line 39
    .line 40
    goto :goto_10

    .line 41
    :cond_28
    new-instance v5, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor$$ExternalSyntheticLambda0;

    .line 42
    .line 43
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 44
    .line 45
    .line 46
    invoke-static {v3, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 47
    .line 48
    .line 49
    new-instance v5, Ljava/util/ArrayList;

    .line 50
    .line 51
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 52
    .line 53
    .line 54
    const/4 v7, 0x0

    .line 55
    const/4 v8, 0x0

    .line 56
    const/4 v9, 0x0

    .line 57
    :goto_38
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 58
    .line 59
    .line 60
    move-result v10

    .line 61
    const/4 v11, 0x1

    .line 62
    if-ge v7, v10, :cond_299

    .line 63
    .line 64
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v10

    .line 68
    check-cast v10, Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument;

    .line 69
    .line 70
    const-string v12, "actionType"

    .line 71
    .line 72
    invoke-virtual {v10, v12}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 73
    .line 74
    .line 75
    move-result-wide v13

    .line 76
    long-to-int v10, v13

    .line 77
    if-eq v10, v11, :cond_51

    .line 78
    .line 79
    move-object v12, v5

    .line 80
    goto/16 :goto_291

    .line 81
    .line 82
    :cond_51
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v10

    .line 86
    check-cast v10, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument;

    .line 87
    .line 88
    new-instance v13, Ljava/util/ArrayList;

    .line 89
    .line 90
    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 91
    .line 92
    .line 93
    :goto_5c
    add-int/lit8 v14, v7, 0x1

    .line 94
    .line 95
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 96
    .line 97
    .line 98
    move-result v15

    .line 99
    const/4 v6, 0x2

    .line 100
    if-ge v14, v15, :cond_8e

    .line 101
    .line 102
    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v15

    .line 106
    check-cast v15, Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument;

    .line 107
    .line 108
    move-object/from16 v16, v5

    .line 109
    .line 110
    invoke-virtual {v15, v12}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 111
    .line 112
    .line 113
    move-result-wide v4

    .line 114
    long-to-int v4, v4

    .line 115
    if-eq v4, v11, :cond_90

    .line 116
    .line 117
    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v4

    .line 121
    check-cast v4, Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument;

    .line 122
    .line 123
    invoke-virtual {v4, v12}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 124
    .line 125
    .line 126
    move-result-wide v4

    .line 127
    long-to-int v4, v4

    .line 128
    if-ne v4, v6, :cond_8a

    .line 129
    .line 130
    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object v4

    .line 134
    check-cast v4, Lcom/android/server/appsearch/external/localstorage/usagereporting/ClickActionGenericDocument;

    .line 135
    .line 136
    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    :cond_8a
    move v7, v14

    .line 140
    move-object/from16 v5, v16

    .line 141
    .line 142
    goto :goto_5c

    .line 143
    :cond_8e
    move-object/from16 v16, v5

    .line 144
    .line 145
    :cond_90
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 146
    .line 147
    .line 148
    move-result v4

    .line 149
    if-ge v14, v4, :cond_aa

    .line 150
    .line 151
    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object v4

    .line 155
    check-cast v4, Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument;

    .line 156
    .line 157
    invoke-virtual {v4, v12}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 158
    .line 159
    .line 160
    move-result-wide v4

    .line 161
    long-to-int v4, v4

    .line 162
    if-ne v4, v11, :cond_aa

    .line 163
    .line 164
    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object v4

    .line 168
    check-cast v4, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument;

    .line 169
    .line 170
    goto :goto_ab

    .line 171
    :cond_aa
    const/4 v4, 0x0

    .line 172
    :goto_ab
    const-wide/32 v14, 0x927c0

    .line 173
    .line 174
    .line 175
    const-wide/16 v17, 0x7d0

    .line 176
    .line 177
    const-string v5, "query"

    .line 178
    .line 179
    if-eqz v9, :cond_db

    .line 180
    .line 181
    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    invoke-virtual {v10}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 185
    .line 186
    .line 187
    move-result-wide v19

    .line 188
    invoke-virtual {v9}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 189
    .line 190
    .line 191
    move-result-wide v21

    .line 192
    sub-long v19, v19, v21

    .line 193
    .line 194
    cmp-long v12, v19, v14

    .line 195
    .line 196
    if-lez v12, :cond_db

    .line 197
    .line 198
    if-eqz v8, :cond_d5

    .line 199
    .line 200
    iput-boolean v11, v8, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;->mBuilt:Z

    .line 201
    .line 202
    new-instance v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats;

    .line 203
    .line 204
    invoke-direct {v4, v8}, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;)V

    .line 205
    .line 206
    .line 207
    move-object/from16 v12, v16

    .line 208
    .line 209
    invoke-interface {v12, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    .line 211
    .line 212
    const/4 v8, 0x0

    .line 213
    goto :goto_d7

    .line 214
    :cond_d5
    move-object/from16 v12, v16

    .line 215
    .line 216
    :goto_d7
    move/from16 v16, v6

    .line 217
    .line 218
    const/4 v9, 0x0

    .line 219
    goto :goto_134

    .line 220
    :cond_db
    move-object/from16 v12, v16

    .line 221
    .line 222
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    .line 223
    .line 224
    .line 225
    move-result v16

    .line 226
    if-eqz v16, :cond_ea

    .line 227
    .line 228
    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    .line 230
    .line 231
    if-eqz v9, :cond_ea

    .line 232
    .line 233
    if-nez v4, :cond_ed

    .line 234
    .line 235
    :cond_ea
    move/from16 v16, v6

    .line 236
    .line 237
    goto :goto_134

    .line 238
    :cond_ed
    invoke-virtual {v4}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 239
    .line 240
    .line 241
    move-result-wide v19

    .line 242
    invoke-virtual {v10}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 243
    .line 244
    .line 245
    move-result-wide v21

    .line 246
    sub-long v19, v19, v21

    .line 247
    .line 248
    cmp-long v4, v19, v14

    .line 249
    .line 250
    if-lez v4, :cond_fd

    .line 251
    .line 252
    move v4, v11

    .line 253
    goto :goto_fe

    .line 254
    :cond_fd
    const/4 v4, 0x0

    .line 255
    :goto_fe
    invoke-virtual {v10}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 256
    .line 257
    .line 258
    move-result-wide v14

    .line 259
    invoke-virtual {v9}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 260
    .line 261
    .line 262
    move-result-wide v19

    .line 263
    sub-long v14, v14, v19

    .line 264
    .line 265
    cmp-long v14, v14, v17

    .line 266
    .line 267
    if-gtz v14, :cond_10e

    .line 268
    .line 269
    move v14, v11

    .line 270
    goto :goto_10f

    .line 271
    :cond_10e
    const/4 v14, 0x0

    .line 272
    :goto_10f
    invoke-virtual {v9, v5}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 273
    .line 274
    .line 275
    move-result-object v15

    .line 276
    move/from16 v16, v6

    .line 277
    .line 278
    invoke-virtual {v10, v5}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 279
    .line 280
    .line 281
    move-result-object v6

    .line 282
    if-eqz v15, :cond_12b

    .line 283
    .line 284
    if-eqz v6, :cond_12b

    .line 285
    .line 286
    invoke-virtual {v6, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 287
    .line 288
    .line 289
    move-result v19

    .line 290
    if-nez v19, :cond_129

    .line 291
    .line 292
    invoke-virtual {v15, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 293
    .line 294
    .line 295
    move-result v6

    .line 296
    if-eqz v6, :cond_12b

    .line 297
    .line 298
    :cond_129
    move v6, v11

    .line 299
    goto :goto_12c

    .line 300
    :cond_12b
    const/4 v6, 0x0

    .line 301
    :goto_12c
    if-nez v4, :cond_134

    .line 302
    .line 303
    if-eqz v14, :cond_134

    .line 304
    .line 305
    if-eqz v6, :cond_134

    .line 306
    .line 307
    goto/16 :goto_291

    .line 308
    .line 309
    :cond_134
    :goto_134
    if-nez v8, :cond_159

    .line 310
    .line 311
    new-instance v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;

    .line 312
    .line 313
    invoke-direct {v4}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 314
    .line 315
    .line 316
    new-instance v6, Ljava/util/ArrayList;

    .line 317
    .line 318
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 319
    .line 320
    .line 321
    iput-object v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;->mSearchIntentsStats:Ljava/util/List;

    .line 322
    .line 323
    const/4 v6, 0x0

    .line 324
    iput-boolean v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;->mBuilt:Z

    .line 325
    .line 326
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    iput-object v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;->mPackageName:Ljava/lang/String;

    .line 330
    .line 331
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 332
    .line 333
    .line 334
    invoke-virtual {v4}, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;->resetIfBuilt()V

    .line 335
    .line 336
    .line 337
    iput-object v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;->mDatabase:Ljava/lang/String;

    .line 338
    .line 339
    invoke-virtual {v4, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 340
    .line 341
    .line 342
    move-result-object v4

    .line 343
    check-cast v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;

    .line 344
    .line 345
    move-object v8, v4

    .line 346
    :cond_159
    new-instance v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;

    .line 347
    .line 348
    invoke-direct {v4}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 349
    .line 350
    .line 351
    const/4 v6, 0x0

    .line 352
    iput v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mQueryCorrectionType:I

    .line 353
    .line 354
    new-instance v14, Ljava/util/ArrayList;

    .line 355
    .line 356
    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 357
    .line 358
    .line 359
    iput-object v14, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mClicksStats:Ljava/util/List;

    .line 360
    .line 361
    iput-boolean v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mBuilt:Z

    .line 362
    .line 363
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    .line 365
    .line 366
    iput-object v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mPackageName:Ljava/lang/String;

    .line 367
    .line 368
    invoke-virtual {v4}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->resetIfBuilt()V

    .line 369
    .line 370
    .line 371
    iput-object v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mDatabase:Ljava/lang/String;

    .line 372
    .line 373
    invoke-virtual {v10}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 374
    .line 375
    .line 376
    move-result-wide v14

    .line 377
    invoke-virtual {v4}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->resetIfBuilt()V

    .line 378
    .line 379
    .line 380
    iput-wide v14, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mTimestampMillis:J

    .line 381
    .line 382
    invoke-virtual {v10, v5}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 383
    .line 384
    .line 385
    move-result-object v14

    .line 386
    invoke-virtual {v4}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->resetIfBuilt()V

    .line 387
    .line 388
    .line 389
    iput-object v14, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mCurrQuery:Ljava/lang/String;

    .line 390
    .line 391
    const-string v14, "fetchedResultCount"

    .line 392
    .line 393
    invoke-virtual {v10, v14}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 394
    .line 395
    .line 396
    move-result-wide v14

    .line 397
    long-to-int v14, v14

    .line 398
    invoke-virtual {v4}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->resetIfBuilt()V

    .line 399
    .line 400
    .line 401
    iput v14, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mNumResultsFetched:I

    .line 402
    .line 403
    invoke-virtual {v10, v5}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 404
    .line 405
    .line 406
    move-result-object v14

    .line 407
    if-nez v14, :cond_199

    .line 408
    .line 409
    goto :goto_1e1

    .line 410
    :cond_199
    if-nez v9, :cond_19d

    .line 411
    .line 412
    move v6, v11

    .line 413
    goto :goto_1e1

    .line 414
    :cond_19d
    invoke-virtual {v9, v5}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 415
    .line 416
    .line 417
    move-result-object v14

    .line 418
    if-nez v14, :cond_1a4

    .line 419
    .line 420
    goto :goto_1e1

    .line 421
    :cond_1a4
    invoke-virtual {v9, v5}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 422
    .line 423
    .line 424
    move-result-object v14

    .line 425
    invoke-virtual {v10, v5}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 426
    .line 427
    .line 428
    move-result-object v15

    .line 429
    if-eqz v14, :cond_1e0

    .line 430
    .line 431
    if-nez v15, :cond_1b1

    .line 432
    .line 433
    goto :goto_1e0

    .line 434
    :cond_1b1
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    .line 435
    .line 436
    .line 437
    move-result v6

    .line 438
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    .line 439
    .line 440
    .line 441
    move-result v11

    .line 442
    invoke-static {v6, v11}, Ljava/lang/Math;->min(II)I

    .line 443
    .line 444
    .line 445
    move-result v6

    .line 446
    const/4 v11, 0x0

    .line 447
    :goto_1be
    if-ge v11, v6, :cond_1d3

    .line 448
    .line 449
    invoke-virtual {v14, v11}, Ljava/lang/String;->charAt(I)C

    .line 450
    .line 451
    .line 452
    move-result v0

    .line 453
    invoke-virtual {v15, v11}, Ljava/lang/String;->charAt(I)C

    .line 454
    .line 455
    .line 456
    move-result v1

    .line 457
    if-eq v0, v1, :cond_1cc

    .line 458
    .line 459
    move v6, v11

    .line 460
    goto :goto_1d3

    .line 461
    :cond_1cc
    add-int/lit8 v11, v11, 0x1

    .line 462
    .line 463
    move-object/from16 v0, p0

    .line 464
    .line 465
    move-object/from16 v1, p1

    .line 466
    .line 467
    goto :goto_1be

    .line 468
    :cond_1d3
    :goto_1d3
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    .line 469
    .line 470
    .line 471
    move-result v0

    .line 472
    add-int/lit8 v0, v0, -0x2

    .line 473
    .line 474
    if-gt v6, v0, :cond_1dd

    .line 475
    .line 476
    const/4 v6, 0x3

    .line 477
    goto :goto_1e1

    .line 478
    :cond_1dd
    move/from16 v6, v16

    .line 479
    .line 480
    goto :goto_1e1

    .line 481
    :cond_1e0
    :goto_1e0
    const/4 v6, 0x0

    .line 482
    :goto_1e1
    invoke-virtual {v4}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->resetIfBuilt()V

    .line 483
    .line 484
    .line 485
    iput v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mQueryCorrectionType:I

    .line 486
    .line 487
    invoke-virtual {v4, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 488
    .line 489
    .line 490
    move-result-object v0

    .line 491
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;

    .line 492
    .line 493
    if-eqz v9, :cond_1f7

    .line 494
    .line 495
    invoke-virtual {v9, v5}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 496
    .line 497
    .line 498
    move-result-object v1

    .line 499
    invoke-virtual {v0}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->resetIfBuilt()V

    .line 500
    .line 501
    .line 502
    iput-object v1, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mPrevQuery:Ljava/lang/String;

    .line 503
    .line 504
    :cond_1f7
    const/4 v6, 0x0

    .line 505
    :goto_1f8
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    .line 506
    .line 507
    .line 508
    move-result v1

    .line 509
    if-ge v6, v1, :cond_26e

    .line 510
    .line 511
    invoke-virtual {v13, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 512
    .line 513
    .line 514
    move-result-object v1

    .line 515
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/usagereporting/ClickActionGenericDocument;

    .line 516
    .line 517
    const-string v4, "timeStayOnResultMillis"

    .line 518
    .line 519
    invoke-virtual {v1, v4}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 520
    .line 521
    .line 522
    move-result-wide v14

    .line 523
    const-wide/16 v20, 0x0

    .line 524
    .line 525
    cmp-long v5, v14, v20

    .line 526
    .line 527
    if-lez v5, :cond_21b

    .line 528
    .line 529
    invoke-virtual {v1, v4}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 530
    .line 531
    .line 532
    move-result-wide v14

    .line 533
    cmp-long v5, v14, v17

    .line 534
    .line 535
    if-ltz v5, :cond_219

    .line 536
    .line 537
    goto :goto_21b

    .line 538
    :cond_219
    const/4 v5, 0x0

    .line 539
    goto :goto_21c

    .line 540
    :cond_21b
    :goto_21b
    const/4 v5, 0x1

    .line 541
    :goto_21c
    new-instance v9, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;

    .line 542
    .line 543
    invoke-direct {v9}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 544
    .line 545
    .line 546
    const/4 v11, 0x1

    .line 547
    iput-boolean v11, v9, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;->mIsGoodClick:Z

    .line 548
    .line 549
    invoke-virtual {v1}, Landroid/app/appsearch/GenericDocument;->getCreationTimestampMillis()J

    .line 550
    .line 551
    .line 552
    move-result-wide v14

    .line 553
    iput-wide v14, v9, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;->mTimestampMillis:J

    .line 554
    .line 555
    const-string v11, "resultRankInBlock"

    .line 556
    .line 557
    invoke-virtual {v1, v11}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 558
    .line 559
    .line 560
    move-result-wide v14

    .line 561
    long-to-int v11, v14

    .line 562
    iput v11, v9, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;->mResultRankInBlock:I

    .line 563
    .line 564
    const-string v11, "resultRankGlobal"

    .line 565
    .line 566
    invoke-virtual {v1, v11}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 567
    .line 568
    .line 569
    move-result-wide v14

    .line 570
    long-to-int v11, v14

    .line 571
    iput v11, v9, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;->mResultRankGlobal:I

    .line 572
    .line 573
    invoke-virtual {v1, v4}, Landroid/app/appsearch/GenericDocument;->getPropertyLong(Ljava/lang/String;)J

    .line 574
    .line 575
    .line 576
    move-result-wide v14

    .line 577
    iput-wide v14, v9, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;->mTimeStayOnResultMillis:J

    .line 578
    .line 579
    iput-boolean v5, v9, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;->mIsGoodClick:Z

    .line 580
    .line 581
    invoke-virtual {v9, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 582
    .line 583
    .line 584
    move-result-object v1

    .line 585
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;

    .line 586
    .line 587
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 588
    .line 589
    .line 590
    new-instance v4, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;

    .line 591
    .line 592
    invoke-direct {v4, v1}, Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/ClickStats$Builder;)V

    .line 593
    .line 594
    .line 595
    filled-new-array {v4}, [Lcom/android/server/appsearch/external/localstorage/stats/ClickStats;

    .line 596
    .line 597
    .line 598
    move-result-object v1

    .line 599
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 600
    .line 601
    .line 602
    invoke-virtual {v0}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->resetIfBuilt()V

    .line 603
    .line 604
    .line 605
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 606
    .line 607
    .line 608
    move-result-object v1

    .line 609
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 610
    .line 611
    .line 612
    invoke-virtual {v0}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->resetIfBuilt()V

    .line 613
    .line 614
    .line 615
    iget-object v4, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mClicksStats:Ljava/util/List;

    .line 616
    .line 617
    invoke-interface {v4, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 618
    .line 619
    .line 620
    add-int/lit8 v6, v6, 0x1

    .line 621
    .line 622
    goto :goto_1f8

    .line 623
    :cond_26e
    const/4 v11, 0x1

    .line 624
    iput-boolean v11, v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mBuilt:Z

    .line 625
    .line 626
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;

    .line 627
    .line 628
    invoke-direct {v1, v0}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;)V

    .line 629
    .line 630
    .line 631
    filled-new-array {v1}, [Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;

    .line 632
    .line 633
    .line 634
    move-result-object v0

    .line 635
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 636
    .line 637
    .line 638
    invoke-virtual {v8}, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;->resetIfBuilt()V

    .line 639
    .line 640
    .line 641
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 642
    .line 643
    .line 644
    move-result-object v0

    .line 645
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 646
    .line 647
    .line 648
    invoke-virtual {v8}, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;->resetIfBuilt()V

    .line 649
    .line 650
    .line 651
    iget-object v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;->mSearchIntentsStats:Ljava/util/List;

    .line 652
    .line 653
    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 654
    .line 655
    .line 656
    move-object v9, v10

    .line 657
    const/4 v11, 0x1

    .line 658
    :goto_291
    add-int/2addr v7, v11

    .line 659
    move-object/from16 v0, p0

    .line 660
    .line 661
    move-object/from16 v1, p1

    .line 662
    .line 663
    move-object v5, v12

    .line 664
    goto/16 :goto_38

    .line 665
    .line 666
    :cond_299
    move-object v12, v5

    .line 667
    if-eqz v8, :cond_2a6

    .line 668
    .line 669
    iput-boolean v11, v8, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;->mBuilt:Z

    .line 670
    .line 671
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats;

    .line 672
    .line 673
    invoke-direct {v0, v8}, Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SearchSessionStats$Builder;)V

    .line 674
    .line 675
    .line 676
    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 677
    .line 678
    .line 679
    :cond_2a6
    return-object v12
.end method
