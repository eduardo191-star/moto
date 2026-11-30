.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Lcom/android/server/healthconnect/common/RequestContext;

.field public synthetic f$2:I

.field public synthetic f$3:Landroid/content/AttributionSource;

.field public synthetic f$4:Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

.field public synthetic f$5:Z

.field public synthetic f$6:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

.field public synthetic f$7:Landroid/health/connect/aidl/IEmptyResponseCallback;


# virtual methods
.method public final execute()V
    .registers 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 4
    .line 5
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$1:Lcom/android/server/healthconnect/common/RequestContext;

    .line 6
    .line 7
    iget v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$2:I

    .line 8
    .line 9
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$3:Landroid/content/AttributionSource;

    .line 10
    .line 11
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$4:Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    .line 12
    .line 13
    iget-boolean v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$5:Z

    .line 14
    .line 15
    iget-object v12, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$6:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 16
    .line 17
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$7:Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 18
    .line 19
    iget-object v2, v2, Lcom/android/server/healthconnect/common/RequestContext;->mCallingUser:Landroid/os/UserHandle;

    .line 20
    .line 21
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1, v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v7}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getRecordTypeFilters()Ljava/util/List;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    if-nez v2, :cond_2c

    .line 39
    .line 40
    invoke-virtual {v7}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getRecordTypeFilters()Ljava/util/List;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    goto :goto_3b

    .line 45
    :cond_2c
    new-instance v2, Ljava/util/ArrayList;

    .line 46
    .line 47
    iget-object v6, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 48
    .line 49
    invoke-virtual {v6}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 50
    .line 51
    .line 52
    move-result-object v6

    .line 53
    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 54
    .line 55
    .line 56
    move-result-object v6

    .line 57
    invoke-direct {v2, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 58
    .line 59
    .line 60
    :goto_3b
    const/4 v6, 0x3

    .line 61
    const/4 v13, 0x1

    .line 62
    if-nez v5, :cond_8e

    .line 63
    .line 64
    iget-object v8, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 65
    .line 66
    invoke-interface {v8, v3}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 67
    .line 68
    .line 69
    move-result v8

    .line 70
    invoke-virtual {v1, v3, v6, v8, v12}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 71
    .line 72
    .line 73
    iget-object v3, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 74
    .line 75
    invoke-virtual {v3, v2, v4}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceRecordIdWritePermissionInternal(Ljava/util/Collection;Landroid/content/AttributionSource;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v7}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getRecordTypeFilters()Ljava/util/List;

    .line 79
    .line 80
    .line 81
    move-result-object v3

    .line 82
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 83
    .line 84
    .line 85
    move-result-object v3

    .line 86
    iget-object v8, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 87
    .line 88
    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    new-instance v9, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 92
    .line 93
    invoke-direct {v9, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;-><init>(I)V

    .line 94
    .line 95
    .line 96
    iput-object v8, v9, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;->f$0:Ljava/lang/Object;

    .line 97
    .line 98
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 99
    .line 100
    .line 101
    invoke-interface {v3, v9}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    new-instance v6, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 106
    .line 107
    const/4 v8, 0x2

    .line 108
    invoke-direct {v6, v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 109
    .line 110
    .line 111
    invoke-interface {v3, v6}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 112
    .line 113
    .line 114
    move-result-object v3

    .line 115
    new-instance v6, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;

    .line 116
    .line 117
    invoke-direct {v6, v13}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;-><init>(I)V

    .line 118
    .line 119
    .line 120
    iput-object v1, v6, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 121
    .line 122
    iput-object v4, v6, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;->f$1:Landroid/content/AttributionSource;

    .line 123
    .line 124
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 125
    .line 126
    .line 127
    invoke-interface {v3, v6}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 128
    .line 129
    .line 130
    move-result-object v3

    .line 131
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 132
    .line 133
    .line 134
    move-result-object v6

    .line 135
    invoke-interface {v3, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object v3

    .line 139
    check-cast v3, Ljava/util/Set;

    .line 140
    .line 141
    :goto_8c
    move-object v8, v3

    .line 142
    goto :goto_aa

    .line 143
    :cond_8e
    iget-object v3, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 144
    .line 145
    iget-object v3, v3, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 146
    .line 147
    invoke-interface {v3}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 148
    .line 149
    .line 150
    move-result-object v3

    .line 151
    new-instance v8, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 152
    .line 153
    invoke-direct {v8, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 154
    .line 155
    .line 156
    invoke-interface {v3, v8}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 157
    .line 158
    .line 159
    move-result-object v3

    .line 160
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 161
    .line 162
    .line 163
    move-result-object v6

    .line 164
    invoke-interface {v3, v6}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object v3

    .line 168
    check-cast v3, Ljava/util/Set;

    .line 169
    .line 170
    goto :goto_8c

    .line 171
    :goto_aa
    iget-object v14, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 172
    .line 173
    invoke-virtual {v4}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object v15

    .line 177
    invoke-static {v15}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    xor-int/lit8 v18, v5, 0x1

    .line 181
    .line 182
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 183
    .line 184
    .line 185
    invoke-virtual {v7}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->usesIdFilters()Z

    .line 186
    .line 187
    .line 188
    move-result v1

    .line 189
    if-eqz v1, :cond_cb

    .line 190
    .line 191
    invoke-virtual {v7}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->usesNonIdFilters()Z

    .line 192
    .line 193
    .line 194
    move-result v1

    .line 195
    if-nez v1, :cond_c5

    .line 196
    .line 197
    goto :goto_cb

    .line 198
    :cond_c5
    const-string v0, "Requests with both id and non-id filters are not supported"

    .line 199
    .line 200
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    return-void

    .line 204
    :cond_cb
    :goto_cb
    if-nez v5, :cond_d4

    .line 205
    .line 206
    invoke-static {v15}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 207
    .line 208
    .line 209
    move-result-object v1

    .line 210
    invoke-virtual {v7, v1}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->setPackageNameFilters(Ljava/util/List;)V

    .line 211
    .line 212
    .line 213
    :cond_d4
    invoke-virtual {v7}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->usesIdFilters()Z

    .line 214
    .line 215
    .line 216
    move-result v1

    .line 217
    if-eqz v1, :cond_180

    .line 218
    .line 219
    new-instance v1, Ljava/util/ArrayList;

    .line 220
    .line 221
    invoke-virtual {v7}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getRecordTypeFilters()Ljava/util/List;

    .line 222
    .line 223
    .line 224
    move-result-object v3

    .line 225
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 226
    .line 227
    .line 228
    move-result v3

    .line 229
    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 230
    .line 231
    .line 232
    new-instance v3, Ljava/util/HashSet;

    .line 233
    .line 234
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 235
    .line 236
    .line 237
    invoke-virtual {v7}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getRecordIdFiltersParcel()Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 238
    .line 239
    .line 240
    move-result-object v4

    .line 241
    invoke-virtual {v4}, Landroid/health/connect/aidl/RecordIdFiltersParcel;->getRecordIdFilters()Ljava/util/List;

    .line 242
    .line 243
    .line 244
    move-result-object v4

    .line 245
    new-instance v5, Landroid/util/ArraySet;

    .line 246
    .line 247
    invoke-direct {v5}, Landroid/util/ArraySet;-><init>()V

    .line 248
    .line 249
    .line 250
    new-instance v6, Landroid/util/ArrayMap;

    .line 251
    .line 252
    invoke-direct {v6}, Landroid/util/ArrayMap;-><init>()V

    .line 253
    .line 254
    .line 255
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 256
    .line 257
    .line 258
    move-result-object v4

    .line 259
    :goto_102
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 260
    .line 261
    .line 262
    move-result v9

    .line 263
    if-eqz v9, :cond_163

    .line 264
    .line 265
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    move-result-object v9

    .line 269
    check-cast v9, Landroid/health/connect/RecordIdFilter;

    .line 270
    .line 271
    iget-object v10, v14, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 272
    .line 273
    iget-object v11, v14, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 274
    .line 275
    invoke-virtual {v9}, Landroid/health/connect/RecordIdFilter;->getRecordType()Ljava/lang/Class;

    .line 276
    .line 277
    .line 278
    move-result-object v13

    .line 279
    invoke-virtual {v11, v13}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordType(Ljava/lang/Class;)I

    .line 280
    .line 281
    .line 282
    move-result v11

    .line 283
    invoke-virtual {v10, v11}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 284
    .line 285
    .line 286
    move-result-object v10

    .line 287
    iget-object v10, v10, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 288
    .line 289
    invoke-virtual {v9}, Landroid/health/connect/RecordIdFilter;->getClientRecordId()Ljava/lang/String;

    .line 290
    .line 291
    .line 292
    move-result-object v11

    .line 293
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 294
    .line 295
    .line 296
    move-result v13

    .line 297
    if-eqz v13, :cond_133

    .line 298
    .line 299
    invoke-virtual {v9}, Landroid/health/connect/RecordIdFilter;->getId()Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v9

    .line 303
    invoke-static {v9}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    .line 304
    .line 305
    .line 306
    move-result-object v9

    .line 307
    goto :goto_143

    .line 308
    :cond_133
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 309
    .line 310
    .line 311
    move-result-object v13

    .line 312
    invoke-virtual {v9}, Landroid/health/connect/RecordIdFilter;->getRecordType()Ljava/lang/Class;

    .line 313
    .line 314
    .line 315
    move-result-object v9

    .line 316
    invoke-virtual {v13, v9}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordType(Ljava/lang/Class;)I

    .line 317
    .line 318
    .line 319
    move-result v9

    .line 320
    invoke-static {v9, v15, v11}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getUUID(ILjava/lang/String;Ljava/lang/String;)Ljava/util/UUID;

    .line 321
    .line 322
    .line 323
    move-result-object v9

    .line 324
    :goto_143
    invoke-virtual {v5, v9}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 325
    .line 326
    .line 327
    move-result v11

    .line 328
    if-eqz v11, :cond_14b

    .line 329
    .line 330
    :goto_149
    const/4 v13, 0x1

    .line 331
    goto :goto_102

    .line 332
    :cond_14b
    new-instance v11, Ljava/util/ArrayList;

    .line 333
    .line 334
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 335
    .line 336
    .line 337
    invoke-interface {v6, v10, v11}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    .line 339
    .line 340
    invoke-virtual {v6, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    .line 342
    .line 343
    move-result-object v10

    .line 344
    check-cast v10, Ljava/util/List;

    .line 345
    .line 346
    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 350
    .line 351
    .line 352
    invoke-virtual {v5, v9}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 353
    .line 354
    .line 355
    goto :goto_149

    .line 356
    :cond_163
    new-instance v4, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda4;

    .line 357
    .line 358
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 359
    .line 360
    .line 361
    iput-object v1, v4, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda4;->f$0:Ljava/util/List;

    .line 362
    .line 363
    iput-object v8, v4, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda4;->f$1:Ljava/util/Set;

    .line 364
    .line 365
    iput-object v3, v4, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda4;->f$2:Ljava/util/Set;

    .line 366
    .line 367
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 368
    .line 369
    .line 370
    invoke-virtual {v6, v4}, Landroid/util/ArrayMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 371
    .line 372
    .line 373
    move/from16 v19, v18

    .line 374
    .line 375
    move-object/from16 v16, v1

    .line 376
    .line 377
    move-object/from16 v17, v3

    .line 378
    .line 379
    invoke-virtual/range {v14 .. v19}, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->delete(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;ZZ)I

    .line 380
    .line 381
    .line 382
    move-result v1

    .line 383
    move-object v5, v14

    .line 384
    goto :goto_18a

    .line 385
    :cond_180
    move-object v5, v14

    .line 386
    const-wide/16 v10, -0x1

    .line 387
    .line 388
    move-object v6, v15

    .line 389
    move/from16 v9, v18

    .line 390
    .line 391
    invoke-virtual/range {v5 .. v11}, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->deleteByNonIdFilter(Ljava/lang/String;Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;Ljava/util/Set;ZJ)I

    .line 392
    .line 393
    .line 394
    move-result v1

    .line 395
    :goto_18a
    if-lez v1, :cond_19e

    .line 396
    .line 397
    iget-object v3, v5, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 398
    .line 399
    new-instance v4, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda2;

    .line 400
    .line 401
    const/4 v6, 0x1

    .line 402
    invoke-direct {v4, v6}, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 403
    .line 404
    .line 405
    iput-object v5, v4, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 406
    .line 407
    iput-object v7, v4, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda2;->f$1:Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    .line 408
    .line 409
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 410
    .line 411
    .line 412
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 413
    .line 414
    .line 415
    :cond_19e
    invoke-static {v0, v12}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndReturnResult(Landroid/health/connect/aidl/IEmptyResponseCallback;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 416
    .line 417
    .line 418
    iput v1, v12, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 419
    .line 420
    invoke-virtual {v12, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setDataTypesFromRecordTypes(Ljava/util/List;)V

    .line 421
    .line 422
    .line 423
    return-void
.end method
