.class public abstract Lcom/android/server/appsearch/appsindexer/AppsUtil;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static buildAppsFromPackageInfos(Landroid/content/Context;Landroid/content/pm/PackageManager;Ljava/util/Map;)Ljava/util/List;
    .registers 23

    .line 1
    move-object/from16 v1, p1

    .line 2
    .line 3
    new-instance v2, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    move-object/from16 v0, p2

    .line 9
    .line 10
    check-cast v0, Landroid/util/ArrayMap;

    .line 11
    .line 12
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_21e

    .line 25
    .line 26
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Ljava/util/Map$Entry;

    .line 31
    .line 32
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    check-cast v4, Landroid/content/pm/PackageInfo;

    .line 37
    .line 38
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    check-cast v0, Lcom/android/server/appsearch/appsindexer/ResolveInfos;

    .line 43
    .line 44
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    invoke-static {v4}, Lcom/android/server/appsearch/appsindexer/AppsUtil;->getCertificate(Landroid/content/pm/PackageInfo;)[B

    .line 51
    .line 52
    .line 53
    move-result-object v5

    .line 54
    if-nez v5, :cond_3c

    .line 55
    .line 56
    move-object/from16 v16, v3

    .line 57
    .line 58
    const/4 v6, 0x0

    .line 59
    goto/16 :goto_215

    .line 60
    .line 61
    :cond_3c
    new-instance v7, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication$Builder;

    .line 62
    .line 63
    iget-object v8, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 64
    .line 65
    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    invoke-static {v8}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication;->getSchemaNameForPackage(Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v9

    .line 72
    const-string v10, "apps"

    .line 73
    .line 74
    invoke-direct {v7, v10, v8, v9}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    const-string v9, "packageName"

    .line 78
    .line 79
    filled-new-array {v8}, [Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v8

    .line 83
    invoke-virtual {v7, v9, v8}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 84
    .line 85
    .line 86
    const-string v8, "sha256Certificate"

    .line 87
    .line 88
    filled-new-array {v5}, [[B

    .line 89
    .line 90
    .line 91
    move-result-object v5

    .line 92
    invoke-virtual {v7, v8, v5}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBytes(Ljava/lang/String;[[B)Landroid/app/appsearch/GenericDocument$Builder;

    .line 93
    .line 94
    .line 95
    iget-wide v8, v4, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    .line 96
    .line 97
    invoke-virtual {v7, v8, v9}, Landroid/app/appsearch/GenericDocument$Builder;->setCreationTimestampMillis(J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 98
    .line 99
    .line 100
    move-result-object v5

    .line 101
    check-cast v5, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication$Builder;

    .line 102
    .line 103
    iget-wide v7, v4, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .line 104
    .line 105
    const/4 v9, 0x1

    .line 106
    new-array v10, v9, [J

    .line 107
    .line 108
    const/4 v11, 0x0

    .line 109
    aput-wide v7, v10, v11

    .line 110
    .line 111
    const-string v7, "updatedTimestamp"

    .line 112
    .line 113
    invoke-virtual {v5, v7, v10}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyLong(Ljava/lang/String;[J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 114
    .line 115
    .line 116
    iget-object v7, v0, Lcom/android/server/appsearch/appsindexer/ResolveInfos;->mAppFunctionServiceInfo:Landroid/content/pm/ResolveInfo;

    .line 117
    .line 118
    if-eqz v7, :cond_9d

    .line 119
    .line 120
    new-instance v8, Landroid/content/ComponentName;

    .line 121
    .line 122
    iget-object v10, v7, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 123
    .line 124
    iget-object v12, v10, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 125
    .line 126
    iget-object v10, v10, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    .line 127
    .line 128
    invoke-direct {v8, v12, v10}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v1, v8}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    .line 132
    .line 133
    .line 134
    move-result v8

    .line 135
    if-nez v8, :cond_8f

    .line 136
    .line 137
    iget-object v7, v7, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 138
    .line 139
    invoke-virtual {v7}, Landroid/content/pm/ServiceInfo;->isEnabled()Z

    .line 140
    .line 141
    .line 142
    move-result v7

    .line 143
    goto :goto_94

    .line 144
    :cond_8f
    if-ne v8, v9, :cond_93

    .line 145
    .line 146
    move v7, v9

    .line 147
    goto :goto_94

    .line 148
    :cond_93
    move v7, v11

    .line 149
    :goto_94
    new-array v8, v9, [Z

    .line 150
    .line 151
    aput-boolean v7, v8, v11

    .line 152
    .line 153
    const-string v7, "isAppFunctionServiceEnabled"

    .line 154
    .line 155
    invoke-virtual {v5, v7, v8}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBoolean(Ljava/lang/String;[Z)Landroid/app/appsearch/GenericDocument$Builder;

    .line 156
    .line 157
    .line 158
    :cond_9d
    iget-object v7, v0, Lcom/android/server/appsearch/appsindexer/ResolveInfos;->mLaunchActivityResolveInfo:Landroid/content/pm/ResolveInfo;

    .line 159
    .line 160
    if-nez v7, :cond_a9

    .line 161
    .line 162
    invoke-virtual {v5}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication$Builder;->build()Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication;

    .line 163
    .line 164
    .line 165
    move-result-object v6

    .line 166
    move-object/from16 v16, v3

    .line 167
    .line 168
    goto/16 :goto_215

    .line 169
    .line 170
    :cond_a9
    invoke-virtual {v7, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 179
    .line 180
    .line 181
    move-result v8

    .line 182
    if-eqz v8, :cond_bd

    .line 183
    .line 184
    iget-object v8, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 185
    .line 186
    if-eqz v8, :cond_bd

    .line 187
    .line 188
    iget-object v0, v8, Landroid/content/pm/ApplicationInfo;->className:Ljava/lang/String;

    .line 189
    .line 190
    :cond_bd
    move-object v8, v0

    .line 191
    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    filled-new-array {v8}, [Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    const-string v9, "displayName"

    .line 199
    .line 200
    invoke-virtual {v5, v9, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 201
    .line 202
    .line 203
    iget-object v0, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 204
    .line 205
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    .line 207
    .line 208
    invoke-virtual {v0}, Landroid/content/pm/ActivityInfo;->getIconResource()I

    .line 209
    .line 210
    .line 211
    move-result v9

    .line 212
    if-nez v9, :cond_d7

    .line 213
    .line 214
    :catch_d5
    const/4 v0, 0x0

    .line 215
    goto :goto_e1

    .line 216
    :cond_d7
    :try_start_d7
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 217
    .line 218
    invoke-static {v1, v0, v9}, Lcom/android/server/appsearch/appsindexer/AppsUtil;->getResourceUri(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;I)Landroid/net/Uri;

    .line 219
    .line 220
    .line 221
    move-result-object v0

    .line 222
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v0
    :try_end_e1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_d7 .. :try_end_e1} :catch_d5

    .line 226
    :goto_e1
    if-eqz v0, :cond_ec

    .line 227
    .line 228
    const-string v9, "iconUri"

    .line 229
    .line 230
    filled-new-array {v0}, [Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object v0

    .line 234
    invoke-virtual {v5, v9, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 235
    .line 236
    .line 237
    :cond_ec
    new-instance v9, Landroid/util/ArraySet;

    .line 238
    .line 239
    invoke-direct {v9}, Landroid/util/ArraySet;-><init>()V

    .line 240
    .line 241
    .line 242
    iget-object v10, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 243
    .line 244
    iget-object v0, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 245
    .line 246
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 247
    .line 248
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->labelRes:I

    .line 249
    .line 250
    const-string v12, "AppSearchAppsUtil"

    .line 251
    .line 252
    const-string v13, "Failed to create package context for "

    .line 253
    .line 254
    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    .line 256
    .line 257
    new-instance v14, Landroid/util/ArraySet;

    .line 258
    .line 259
    invoke-direct {v14}, Landroid/util/ArraySet;-><init>()V

    .line 260
    .line 261
    .line 262
    if-nez v0, :cond_10b

    .line 263
    .line 264
    :cond_107
    :goto_107
    move-object/from16 v16, v3

    .line 265
    .line 266
    goto/16 :goto_1a6

    .line 267
    .line 268
    :cond_10b
    const/4 v15, 0x4

    .line 269
    move-object/from16 v11, p0

    .line 270
    .line 271
    :try_start_10e
    invoke-virtual {v11, v10, v15}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    .line 272
    .line 273
    .line 274
    move-result-object v13
    :try_end_112
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_10e .. :try_end_112} :catch_196
    .catch Ljava/lang/Exception; {:try_start_10e .. :try_end_112} :catch_192

    .line 275
    :try_start_112
    invoke-virtual {v13}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 276
    .line 277
    .line 278
    move-result-object v15

    .line 279
    invoke-virtual {v15}, Landroid/content/res/AssetManager;->getLocales()[Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v15

    .line 283
    if-eqz v15, :cond_107

    .line 284
    .line 285
    array-length v6, v15

    .line 286
    if-nez v6, :cond_120

    .line 287
    .line 288
    goto :goto_107

    .line 289
    :cond_120
    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 290
    .line 291
    .line 292
    move-result-object v6

    .line 293
    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 294
    .line 295
    .line 296
    move-result-object v6
    :try_end_128
    .catch Ljava/lang/Exception; {:try_start_112 .. :try_end_128} :catch_192

    .line 297
    move-object/from16 v16, v3

    .line 298
    .line 299
    :try_start_12a
    array-length v3, v15

    .line 300
    const/4 v11, 0x0

    .line 301
    :goto_12c
    if-ge v11, v3, :cond_1a6

    .line 302
    .line 303
    move/from16 v17, v3

    .line 304
    .line 305
    aget-object v3, v15, v11

    .line 306
    .line 307
    if-eqz v3, :cond_13a

    .line 308
    .line 309
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 310
    .line 311
    .line 312
    move-result v18
    :try_end_138
    .catch Ljava/lang/Exception; {:try_start_12a .. :try_end_138} :catch_16d

    .line 313
    if-eqz v18, :cond_13f

    .line 314
    .line 315
    :cond_13a
    move/from16 v18, v11

    .line 316
    .line 317
    move-object/from16 v19, v15

    .line 318
    .line 319
    goto :goto_18b

    .line 320
    :cond_13f
    move/from16 v18, v11

    .line 321
    .line 322
    const/16 v11, 0x5f

    .line 323
    .line 324
    move-object/from16 v19, v15

    .line 325
    .line 326
    const/16 v15, 0x2d

    .line 327
    .line 328
    :try_start_147
    invoke-virtual {v3, v11, v15}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 329
    .line 330
    .line 331
    move-result-object v11

    .line 332
    invoke-static {v11}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    .line 333
    .line 334
    .line 335
    move-result-object v11

    .line 336
    new-instance v15, Landroid/content/res/Configuration;

    .line 337
    .line 338
    invoke-direct {v15, v6}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 339
    .line 340
    .line 341
    invoke-virtual {v15, v11}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 342
    .line 343
    .line 344
    invoke-virtual {v13, v15}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    .line 345
    .line 346
    .line 347
    move-result-object v11

    .line 348
    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 349
    .line 350
    .line 351
    move-result-object v11

    .line 352
    invoke-virtual {v11, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 353
    .line 354
    .line 355
    move-result-object v11

    .line 356
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 357
    .line 358
    .line 359
    move-result v15

    .line 360
    if-nez v15, :cond_18b

    .line 361
    .line 362
    invoke-virtual {v14, v11}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_16c
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_147 .. :try_end_16c} :catch_16f
    .catch Ljava/lang/Exception; {:try_start_147 .. :try_end_16c} :catch_16d

    .line 363
    .line 364
    .line 365
    goto :goto_18b

    .line 366
    :catch_16d
    move-exception v0

    .line 367
    goto :goto_1a1

    .line 368
    :catch_16f
    :try_start_16f
    new-instance v11, Ljava/lang/StringBuilder;

    .line 369
    .line 370
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 371
    .line 372
    .line 373
    const-string v15, "Resource not found for locale "

    .line 374
    .line 375
    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 376
    .line 377
    .line 378
    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    .line 380
    .line 381
    const-string v3, " in "

    .line 382
    .line 383
    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    .line 385
    .line 386
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 387
    .line 388
    .line 389
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 390
    .line 391
    .line 392
    move-result-object v3

    .line 393
    invoke-static {v12, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    .line 395
    .line 396
    :cond_18b
    :goto_18b
    add-int/lit8 v11, v18, 0x1

    .line 397
    .line 398
    move/from16 v3, v17

    .line 399
    .line 400
    move-object/from16 v15, v19

    .line 401
    .line 402
    goto :goto_12c

    .line 403
    :catch_192
    move-exception v0

    .line 404
    move-object/from16 v16, v3

    .line 405
    .line 406
    goto :goto_1a1

    .line 407
    :catch_196
    move-exception v0

    .line 408
    move-object/from16 v16, v3

    .line 409
    .line 410
    invoke-virtual {v13, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 411
    .line 412
    .line 413
    move-result-object v3

    .line 414
    invoke-static {v12, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1a0
    .catch Ljava/lang/Exception; {:try_start_16f .. :try_end_1a0} :catch_16d

    .line 415
    .line 416
    .line 417
    goto :goto_1a6

    .line 418
    :goto_1a1
    const-string v3, "An unexpected error getting multilingual names occurred."

    .line 419
    .line 420
    invoke-static {v12, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 421
    .line 422
    .line 423
    :cond_1a6
    :goto_1a6
    invoke-virtual {v9, v14}, Landroid/util/ArraySet;->addAll(Landroid/util/ArraySet;)V

    .line 424
    .line 425
    .line 426
    new-instance v0, Landroid/content/Intent;

    .line 427
    .line 428
    const-string v3, "android.intent.action.MAIN"

    .line 429
    .line 430
    const/4 v6, 0x0

    .line 431
    invoke-direct {v0, v3, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 432
    .line 433
    .line 434
    const-string v3, "android.intent.category.LAUNCHER"

    .line 435
    .line 436
    invoke-virtual {v0, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 437
    .line 438
    .line 439
    iget-object v3, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 440
    .line 441
    invoke-virtual {v0, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 442
    .line 443
    .line 444
    const/4 v3, 0x0

    .line 445
    invoke-virtual {v1, v0, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    .line 446
    .line 447
    .line 448
    move-result-object v0

    .line 449
    const/4 v3, 0x0

    .line 450
    :goto_1c1
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 451
    .line 452
    .line 453
    move-result v6

    .line 454
    if-ge v3, v6, :cond_1db

    .line 455
    .line 456
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 457
    .line 458
    .line 459
    move-result-object v6

    .line 460
    check-cast v6, Landroid/content/pm/ResolveInfo;

    .line 461
    .line 462
    invoke-virtual {v6, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    .line 463
    .line 464
    .line 465
    move-result-object v6

    .line 466
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 467
    .line 468
    .line 469
    move-result-object v6

    .line 470
    invoke-virtual {v9, v6}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 471
    .line 472
    .line 473
    add-int/lit8 v3, v3, 0x1

    .line 474
    .line 475
    goto :goto_1c1

    .line 476
    :cond_1db
    iget-object v0, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 477
    .line 478
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    .line 479
    .line 480
    .line 481
    move-result-object v0

    .line 482
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 483
    .line 484
    .line 485
    move-result-object v0

    .line 486
    invoke-virtual {v9, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 487
    .line 488
    .line 489
    invoke-virtual {v9, v8}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 490
    .line 491
    .line 492
    invoke-virtual {v9}, Landroid/util/ArraySet;->isEmpty()Z

    .line 493
    .line 494
    .line 495
    move-result v0

    .line 496
    if-nez v0, :cond_202

    .line 497
    .line 498
    const/4 v3, 0x0

    .line 499
    new-array v0, v3, [Ljava/lang/String;

    .line 500
    .line 501
    invoke-virtual {v9, v0}, Landroid/util/ArraySet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 502
    .line 503
    .line 504
    move-result-object v0

    .line 505
    check-cast v0, [Ljava/lang/String;

    .line 506
    .line 507
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 508
    .line 509
    .line 510
    const-string v3, "alternateNames"

    .line 511
    .line 512
    invoke-virtual {v5, v3, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 513
    .line 514
    .line 515
    :cond_202
    iget-object v0, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 516
    .line 517
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 518
    .line 519
    if-eqz v0, :cond_211

    .line 520
    .line 521
    const-string v3, "className"

    .line 522
    .line 523
    filled-new-array {v0}, [Ljava/lang/String;

    .line 524
    .line 525
    .line 526
    move-result-object v0

    .line 527
    invoke-virtual {v5, v3, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 528
    .line 529
    .line 530
    :cond_211
    invoke-virtual {v5}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication$Builder;->build()Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication;

    .line 531
    .line 532
    .line 533
    move-result-object v6

    .line 534
    :goto_215
    if-eqz v6, :cond_21a

    .line 535
    .line 536
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 537
    .line 538
    .line 539
    :cond_21a
    move-object/from16 v3, v16

    .line 540
    .line 541
    goto/16 :goto_13

    .line 542
    .line 543
    :cond_21e
    return-object v2
.end method

.method public static getAppOpenEvents(Landroid/app/usage/UsageStatsManager;JJ)Ljava/util/List;
    .registers 6

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :cond_9
    :goto_9
    invoke-virtual {p0}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-eqz p1, :cond_36

    .line 15
    .line 16
    new-instance p1, Landroid/app/usage/UsageEvents$Event;

    .line 17
    .line 18
    invoke-direct {p1}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, p1}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    .line 22
    .line 23
    .line 24
    invoke-virtual {p1}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    .line 25
    .line 26
    .line 27
    move-result p2

    .line 28
    const/4 p3, 0x1

    .line 29
    if-eq p2, p3, :cond_24

    .line 30
    .line 31
    invoke-virtual {p1}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    .line 32
    .line 33
    .line 34
    move-result p2

    .line 35
    if-ne p2, p3, :cond_9

    .line 36
    .line 37
    :cond_24
    invoke-virtual {p1}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p2

    .line 41
    invoke-virtual {p1}, Landroid/app/usage/UsageEvents$Event;->getTimeStamp()J

    .line 42
    .line 43
    .line 44
    move-result-wide p3

    .line 45
    const-string p1, "android"

    .line 46
    .line 47
    invoke-static {p2, p3, p4, p1}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppOpenEvent;->create(Ljava/lang/String;JLjava/lang/String;)Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppOpenEvent;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    goto :goto_9

    .line 55
    :cond_36
    return-object v0
.end method

.method public static getCertificate(Landroid/content/pm/PackageInfo;)[B
    .registers 4

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    if-nez v0, :cond_22

    .line 8
    .line 9
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 10
    .line 11
    if-eqz v0, :cond_21

    .line 12
    .line 13
    new-instance v0, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v2, "Signing info not found for package: "

    .line 16
    .line 17
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    const-string v0, "AppSearchAppsUtil"

    .line 30
    .line 31
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    .line 33
    .line 34
    :cond_21
    return-object v1

    .line 35
    :cond_22
    invoke-virtual {v0}, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    if-eqz p0, :cond_41

    .line 40
    .line 41
    array-length v0, p0

    .line 42
    if-nez v0, :cond_2c

    .line 43
    .line 44
    goto :goto_41

    .line 45
    :cond_2c
    :try_start_2c
    const-string v0, "SHA256"

    .line 46
    .line 47
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    const/4 v2, 0x0

    .line 52
    aget-object p0, p0, v2

    .line 53
    .line 54
    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    .line 62
    .line 63
    .line 64
    move-result-object p0
    :try_end_40
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2c .. :try_end_40} :catch_41

    .line 65
    return-object p0

    .line 66
    :catch_41
    :cond_41
    :goto_41
    return-object v1
.end method

.method public static getResourceUri(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;I)Landroid/net/Uri;
    .registers 6

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 17
    .line 18
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    new-instance v1, Landroid/net/Uri$Builder;

    .line 28
    .line 29
    invoke-direct {v1}, Landroid/net/Uri$Builder;-><init>()V

    .line 30
    .line 31
    .line 32
    const-string v2, "android.resource"

    .line 33
    .line 34
    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v1, p1}, Landroid/net/Uri$Builder;->encodedAuthority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1, p0}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    if-nez p0, :cond_48

    .line 48
    .line 49
    new-instance p0, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    const-string p1, ":"

    .line 58
    .line 59
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-virtual {v1, p0}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 70
    .line 71
    .line 72
    goto :goto_4f

    .line 73
    :cond_48
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    invoke-virtual {v1, p0}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 78
    .line 79
    .line 80
    :goto_4f
    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    return-object p0
.end method
