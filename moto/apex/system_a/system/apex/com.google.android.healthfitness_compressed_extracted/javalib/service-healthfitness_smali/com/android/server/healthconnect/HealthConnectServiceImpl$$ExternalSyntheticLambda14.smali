.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Ljava/lang/Object;

.field public synthetic f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

.field public synthetic f$3:Ljava/lang/Object;

.field public synthetic f$4:Landroid/os/UserHandle;

.field public synthetic f$5:I

.field public synthetic f$6:Landroid/content/AttributionSource;

.field public synthetic f$7:Z

.field public synthetic f$8:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final execute()V
    .registers 34

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->$r8$classId:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_614

    .line 6
    .line 7
    .line 8
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 9
    .line 10
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v1, Landroid/health/connect/aidl/UpsertMedicalResourceRequestsParcel;

    .line 13
    .line 14
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 15
    .line 16
    move-object v10, v5

    .line 17
    check-cast v10, Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback;

    .line 18
    .line 19
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 20
    .line 21
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 22
    .line 23
    iget v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 24
    .line 25
    iget-object v11, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 26
    .line 27
    iget-boolean v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 28
    .line 29
    iget-object v12, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 30
    .line 31
    invoke-virtual {v1}, Landroid/health/connect/aidl/UpsertMedicalResourceRequestsParcel;->getUpsertRequests()Ljava/util/List;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    const/4 v13, 0x1

    .line 40
    const-string v14, "Remote call to return UpsertMedicalResourcesResponse failed"

    .line 41
    .line 42
    const-string v15, "HealthConnectService"

    .line 43
    .line 44
    const/4 v9, 0x2

    .line 45
    if-eqz v0, :cond_45

    .line 46
    .line 47
    new-instance v0, Landroid/health/connect/aidl/MedicalResourceListParcel;

    .line 48
    .line 49
    const/16 v16, 0x3

    .line 50
    .line 51
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 52
    .line 53
    invoke-direct {v0, v2}, Landroid/health/connect/aidl/MedicalResourceListParcel;-><init>(Ljava/util/List;)V

    .line 54
    .line 55
    .line 56
    :try_start_37
    invoke-interface {v10, v0}, Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback;->onResult(Landroid/health/connect/aidl/MedicalResourceListParcel;)V

    .line 57
    .line 58
    .line 59
    iput v13, v7, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_3c} :catch_3d

    .line 60
    .line 61
    goto :goto_47

    .line 62
    :catch_3d
    move-exception v0

    .line 63
    invoke-static {v15, v14, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    .line 65
    .line 66
    invoke-virtual {v7, v9}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setHealthDataServiceApiStatusError(I)V

    .line 67
    .line 68
    .line 69
    goto :goto_47

    .line 70
    :cond_45
    const/16 v16, 0x3

    .line 71
    .line 72
    :goto_47
    invoke-virtual {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v4, v6, v11}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 76
    .line 77
    .line 78
    if-nez v8, :cond_4d9

    .line 79
    .line 80
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 85
    .line 86
    const/16 v5, 0xc

    .line 87
    .line 88
    invoke-direct {v2, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 89
    .line 90
    .line 91
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 100
    .line 101
    .line 102
    move-result-object v2

    .line 103
    new-instance v8, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda100;

    .line 104
    .line 105
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 106
    .line 107
    .line 108
    invoke-interface {v2, v8}, Ljava/util/stream/Stream;->mapToLong(Ljava/util/function/ToLongFunction;)Ljava/util/stream/LongStream;

    .line 109
    .line 110
    .line 111
    move-result-object v2

    .line 112
    move-object/from16 v17, v10

    .line 113
    .line 114
    invoke-interface {v2}, Ljava/util/stream/LongStream;->sum()J

    .line 115
    .line 116
    .line 117
    move-result-wide v9

    .line 118
    invoke-virtual {v4, v0, v9, v10}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceMemoryRateLimit(Ljava/util/List;J)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 122
    .line 123
    .line 124
    iget-object v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 125
    .line 126
    invoke-interface {v0, v6}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 127
    .line 128
    .line 129
    move-result v0

    .line 130
    move v2, v6

    .line 131
    move v6, v0

    .line 132
    move v0, v5

    .line 133
    move v5, v2

    .line 134
    move-wide v8, v9

    .line 135
    const/4 v2, 0x2

    .line 136
    invoke-virtual/range {v4 .. v9}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;J)V

    .line 137
    .line 138
    .line 139
    iget-object v5, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 140
    .line 141
    invoke-virtual {v5, v11}, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;->enforceWriteMedicalDataPermission(Landroid/content/AttributionSource;)V

    .line 142
    .line 143
    .line 144
    new-instance v5, Ljava/util/ArrayList;

    .line 145
    .line 146
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 147
    .line 148
    .line 149
    iget-object v6, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFhirResourceValidatorWeakReference:Ljava/lang/ref/WeakReference;

    .line 150
    .line 151
    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object v6

    .line 155
    check-cast v6, Lcom/android/server/healthconnect/phr/validations/FhirResourceValidator;

    .line 156
    .line 157
    const/4 v8, 0x4

    .line 158
    if-nez v6, :cond_10b

    .line 159
    .line 160
    new-instance v6, Lcom/android/server/healthconnect/phr/validations/FhirResourceValidator;

    .line 161
    .line 162
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 163
    .line 164
    .line 165
    new-instance v9, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;

    .line 166
    .line 167
    const-string v10, "4.0.1"

    .line 168
    .line 169
    invoke-static {v10}, Landroid/health/connect/datatypes/FhirVersion;->parseFhirVersion(Ljava/lang/String;)Landroid/health/connect/datatypes/FhirVersion;

    .line 170
    .line 171
    .line 172
    move-result-object v10

    .line 173
    invoke-virtual {v10}, Landroid/health/connect/datatypes/FhirVersion;->isSupportedFhirVersion()Z

    .line 174
    .line 175
    .line 176
    move-result v11

    .line 177
    if-eqz v11, :cond_104

    .line 178
    .line 179
    invoke-virtual {v10}, Landroid/health/connect/datatypes/FhirVersion;->getMajor()I

    .line 180
    .line 181
    .line 182
    move-result v10

    .line 183
    if-ne v10, v8, :cond_104

    .line 184
    .line 185
    :try_start_b8
    const-class v10, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;

    .line 186
    .line 187
    invoke-virtual {v10}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 188
    .line 189
    .line 190
    move-result-object v10

    .line 191
    const-string v11, "fhirspec-r4.binarypb"

    .line 192
    .line 193
    invoke-virtual {v10, v11}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    .line 194
    .line 195
    .line 196
    move-result-object v10
    :try_end_c4
    .catch Ljava/io/IOException; {:try_start_b8 .. :try_end_c4} :catch_fd

    .line 197
    if-eqz v10, :cond_ea

    .line 198
    .line 199
    :try_start_c6
    invoke-static {v10}, Lcom/android/server/healthconnect/proto/FhirResourceSpec;->parseFrom(Ljava/io/InputStream;)Lcom/android/server/healthconnect/proto/FhirResourceSpec;

    .line 200
    .line 201
    .line 202
    move-result-object v11
    :try_end_ca
    .catchall {:try_start_c6 .. :try_end_ca} :catchall_e7

    .line 203
    :try_start_ca
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_cd
    .catch Ljava/io/IOException; {:try_start_ca .. :try_end_cd} :catch_fd

    .line 204
    .line 205
    .line 206
    invoke-direct {v9, v11}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;-><init>(Lcom/android/server/healthconnect/proto/FhirResourceSpec;)V

    .line 207
    .line 208
    .line 209
    new-instance v10, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;

    .line 210
    .line 211
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 212
    .line 213
    .line 214
    iput-object v9, v10, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->mFhirSpec:Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;

    .line 215
    .line 216
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 217
    .line 218
    .line 219
    iput-object v10, v6, Lcom/android/server/healthconnect/phr/validations/FhirResourceValidator;->mFhirObjectTypeValidator:Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;

    .line 220
    .line 221
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 222
    .line 223
    .line 224
    new-instance v9, Ljava/lang/ref/WeakReference;

    .line 225
    .line 226
    invoke-direct {v9, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 227
    .line 228
    .line 229
    iput-object v9, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFhirResourceValidatorWeakReference:Ljava/lang/ref/WeakReference;

    .line 230
    .line 231
    goto :goto_10b

    .line 232
    :catchall_e7
    move-exception v0

    .line 233
    move-object v1, v0

    .line 234
    goto :goto_f2

    .line 235
    :cond_ea
    :try_start_ea
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 236
    .line 237
    const-string v1, "fhirspec-r4.binarypb not found."

    .line 238
    .line 239
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 240
    .line 241
    .line 242
    throw v0
    :try_end_f2
    .catchall {:try_start_ea .. :try_end_f2} :catchall_e7

    .line 243
    :goto_f2
    if-eqz v10, :cond_fc

    .line 244
    .line 245
    :try_start_f4
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_f7
    .catchall {:try_start_f4 .. :try_end_f7} :catchall_f8

    .line 246
    .line 247
    .line 248
    goto :goto_fc

    .line 249
    :catchall_f8
    move-exception v0

    .line 250
    :try_start_f9
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 251
    .line 252
    .line 253
    :cond_fc
    :goto_fc
    throw v1
    :try_end_fd
    .catch Ljava/io/IOException; {:try_start_f9 .. :try_end_fd} :catch_fd

    .line 254
    :catch_fd
    const-string v0, "Could not parse file"

    .line 255
    .line 256
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 257
    .line 258
    .line 259
    goto/16 :goto_4d8

    .line 260
    .line 261
    :cond_104
    const-string v0, "Fhir version not supported in validator."

    .line 262
    .line 263
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 264
    .line 265
    .line 266
    goto/16 :goto_4d8

    .line 267
    .line 268
    :cond_10b
    :goto_10b
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 269
    .line 270
    .line 271
    move-result-object v1

    .line 272
    :goto_10f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 273
    .line 274
    .line 275
    move-result v9

    .line 276
    if-eqz v9, :cond_447

    .line 277
    .line 278
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 279
    .line 280
    .line 281
    move-result-object v9

    .line 282
    check-cast v9, Landroid/health/connect/UpsertMedicalResourceRequest;

    .line 283
    .line 284
    new-instance v11, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;

    .line 285
    .line 286
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 287
    .line 288
    .line 289
    invoke-virtual {v9}, Landroid/health/connect/UpsertMedicalResourceRequest;->getData()Ljava/lang/String;

    .line 290
    .line 291
    .line 292
    move-result-object v0

    .line 293
    move/from16 v18, v8

    .line 294
    .line 295
    invoke-virtual {v9}, Landroid/health/connect/UpsertMedicalResourceRequest;->getFhirVersion()Landroid/health/connect/datatypes/FhirVersion;

    .line 296
    .line 297
    .line 298
    move-result-object v8

    .line 299
    iput-object v8, v11, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->mFhirVersion:Landroid/health/connect/datatypes/FhirVersion;

    .line 300
    .line 301
    invoke-virtual {v9}, Landroid/health/connect/UpsertMedicalResourceRequest;->getDataSourceId()Ljava/lang/String;

    .line 302
    .line 303
    .line 304
    move-result-object v9

    .line 305
    iput-object v9, v11, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->mDataSourceId:Ljava/lang/String;

    .line 306
    .line 307
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 308
    .line 309
    .line 310
    :try_start_135
    new-instance v9, Lorg/json/JSONObject;

    .line 311
    .line 312
    invoke-direct {v9, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_13a
    .catch Lorg/json/JSONException; {:try_start_135 .. :try_end_13a} :catch_440

    .line 313
    .line 314
    .line 315
    :try_start_13a
    const-string v3, "id"

    .line 316
    .line 317
    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 318
    .line 319
    .line 320
    move-result-object v3
    :try_end_140
    .catch Lorg/json/JSONException; {:try_start_13a .. :try_end_140} :catch_439

    .line 321
    instance-of v2, v3, Ljava/lang/String;

    .line 322
    .line 323
    if-eqz v2, :cond_432

    .line 324
    .line 325
    check-cast v3, Ljava/lang/String;

    .line 326
    .line 327
    :try_start_146
    const-string v2, "resourceType"

    .line 328
    .line 329
    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object v2
    :try_end_14c
    .catch Lorg/json/JSONException; {:try_start_146 .. :try_end_14c} :catch_427

    .line 333
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 334
    .line 335
    .line 336
    move-result v20

    .line 337
    if-nez v20, :cond_420

    .line 338
    .line 339
    invoke-virtual {v8}, Landroid/health/connect/datatypes/FhirVersion;->isSupportedFhirVersion()Z

    .line 340
    .line 341
    .line 342
    move-result v20

    .line 343
    const-string v10, " for resource with id "

    .line 344
    .line 345
    if-eqz v20, :cond_415

    .line 346
    .line 347
    const-string v13, "contained"

    .line 348
    .line 349
    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 350
    .line 351
    .line 352
    move-result v21

    .line 353
    if-nez v21, :cond_163

    .line 354
    .line 355
    goto :goto_16d

    .line 356
    :cond_163
    :try_start_163
    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 357
    .line 358
    .line 359
    move-result-object v13
    :try_end_167
    .catch Lorg/json/JSONException; {:try_start_163 .. :try_end_167} :catch_40a

    .line 360
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    .line 361
    .line 362
    .line 363
    move-result v13

    .line 364
    if-nez v13, :cond_3ff

    .line 365
    .line 366
    :goto_16d
    :try_start_16d
    invoke-static {v2}, Landroid/health/connect/internal/datatypes/utils/FhirResourceTypeStringToIntMapper;->getFhirResourceTypeInt(Ljava/lang/String;)I

    .line 367
    .line 368
    .line 369
    move-result v10
    :try_end_171
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16d .. :try_end_171} :catch_3f8

    .line 370
    iget-object v13, v6, Lcom/android/server/healthconnect/phr/validations/FhirResourceValidator;->mFhirObjectTypeValidator:Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;

    .line 371
    .line 372
    move-object/from16 v21, v1

    .line 373
    .line 374
    iget-object v1, v13, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->mFhirSpec:Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;

    .line 375
    .line 376
    move-object/from16 v22, v6

    .line 377
    .line 378
    invoke-virtual {v1, v10}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->getFhirResourceTypeConfig(I)Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 379
    .line 380
    .line 381
    move-result-object v6

    .line 382
    move-object/from16 v23, v14

    .line 383
    .line 384
    const-string v14, ""

    .line 385
    .line 386
    move-object/from16 v24, v15

    .line 387
    .line 388
    const/4 v15, 0x0

    .line 389
    invoke-virtual {v13, v9, v6, v14, v15}, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->validateTopLevelFieldsAndGetNestedObjects(Lorg/json/JSONObject;Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;Ljava/lang/String;I)Ljava/util/List;

    .line 390
    .line 391
    .line 392
    move-result-object v6

    .line 393
    invoke-static {v6}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 394
    .line 395
    .line 396
    new-instance v15, Ljava/util/ArrayDeque;

    .line 397
    .line 398
    invoke-direct {v15, v6}, Ljava/util/ArrayDeque;-><init>(Ljava/util/Collection;)V

    .line 399
    .line 400
    .line 401
    :goto_190
    invoke-virtual {v15}, Ljava/util/ArrayDeque;->isEmpty()Z

    .line 402
    .line 403
    .line 404
    move-result v6

    .line 405
    if-nez v6, :cond_2e3

    .line 406
    .line 407
    invoke-virtual {v15}, Ljava/util/ArrayDeque;->removeLast()Ljava/lang/Object;

    .line 408
    .line 409
    .line 410
    move-result-object v6

    .line 411
    check-cast v6, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator$FhirComplexTypeJsonObject;

    .line 412
    .line 413
    move-object/from16 v25, v7

    .line 414
    .line 415
    iget v7, v6, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator$FhirComplexTypeJsonObject;->mNestingLevel:I

    .line 416
    .line 417
    move-object/from16 v26, v12

    .line 418
    .line 419
    const/16 v12, 0x14

    .line 420
    .line 421
    if-gt v7, v12, :cond_2dc

    .line 422
    .line 423
    iget-object v7, v6, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator$FhirComplexTypeJsonObject;->mR4FhirType:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 424
    .line 425
    sget-object v12, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->FHIR_COMPLEX_TYPES_WITHOUT_CONFIG:Ljava/util/Set;

    .line 426
    .line 427
    invoke-interface {v12, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 428
    .line 429
    .line 430
    move-result v12

    .line 431
    if-eqz v12, :cond_1bd

    .line 432
    .line 433
    move-object/from16 v32, v0

    .line 434
    .line 435
    move-object/from16 v27, v1

    .line 436
    .line 437
    move-object/from16 v28, v4

    .line 438
    .line 439
    move-object/from16 v31, v5

    .line 440
    .line 441
    move-object/from16 v30, v8

    .line 442
    .line 443
    const/4 v0, 0x0

    .line 444
    goto/16 :goto_2ae

    .line 445
    .line 446
    :cond_1bd
    iget-object v12, v1, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mFhirComplexTypeToFhirSpecMap:Ljava/util/Map;

    .line 447
    .line 448
    check-cast v12, Landroid/util/ArrayMap;

    .line 449
    .line 450
    invoke-virtual {v12, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    .line 452
    .line 453
    move-result-object v12

    .line 454
    check-cast v12, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 455
    .line 456
    if-eqz v12, :cond_2d1

    .line 457
    .line 458
    move-object/from16 v27, v1

    .line 459
    .line 460
    sget-object v1, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_EXTENSION:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 461
    .line 462
    invoke-virtual {v7, v1}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    .line 463
    .line 464
    .line 465
    move-result v1

    .line 466
    if-eqz v1, :cond_2a2

    .line 467
    .line 468
    sget-object v1, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->FHIR_VERSION_R4B:Landroid/health/connect/datatypes/FhirVersion;

    .line 469
    .line 470
    invoke-virtual {v8, v1}, Landroid/health/connect/datatypes/FhirVersion;->equals(Ljava/lang/Object;)Z

    .line 471
    .line 472
    .line 473
    move-result v1

    .line 474
    if-eqz v1, :cond_2a2

    .line 475
    .line 476
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 477
    .line 478
    invoke-virtual {v12, v1}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    .line 479
    .line 480
    .line 481
    move-result-object v7

    .line 482
    check-cast v7, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 483
    .line 484
    move-object/from16 v28, v4

    .line 485
    .line 486
    iget-object v4, v7, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 487
    .line 488
    invoke-virtual {v4, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->equals(Ljava/lang/Object;)Z

    .line 489
    .line 490
    .line 491
    move-result v4

    .line 492
    if-eqz v4, :cond_1f2

    .line 493
    .line 494
    move-object/from16 v29, v7

    .line 495
    .line 496
    move-object/from16 v30, v8

    .line 497
    .line 498
    goto :goto_20b

    .line 499
    :cond_1f2
    invoke-virtual {v7}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 500
    .line 501
    .line 502
    iget-object v4, v7, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 503
    .line 504
    move-object/from16 v29, v7

    .line 505
    .line 506
    sget-object v7, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 507
    .line 508
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 509
    .line 510
    .line 511
    move-object/from16 v30, v8

    .line 512
    .line 513
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 514
    .line 515
    .line 516
    move-result-object v8

    .line 517
    invoke-virtual {v7, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 518
    .line 519
    .line 520
    move-result-object v7

    .line 521
    invoke-interface {v7, v4, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 522
    .line 523
    .line 524
    :goto_20b
    move-object/from16 v7, v29

    .line 525
    .line 526
    check-cast v7, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;

    .line 527
    .line 528
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;

    .line 529
    .line 530
    .line 531
    move-result-object v4

    .line 532
    const/4 v8, 0x0

    .line 533
    invoke-virtual {v4, v8}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setIsArray(Z)V

    .line 534
    .line 535
    .line 536
    sget-object v8, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_CODEABLE_REFERENCE:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 537
    .line 538
    invoke-virtual {v4, v8}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setR4Type(Lcom/android/server/healthconnect/proto/R4FhirType;)V

    .line 539
    .line 540
    .line 541
    invoke-virtual {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 542
    .line 543
    .line 544
    move-result-object v4

    .line 545
    check-cast v4, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 546
    .line 547
    const-string v8, "valueCodeableReference"

    .line 548
    .line 549
    invoke-virtual {v7, v8, v4}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;->putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V

    .line 550
    .line 551
    .line 552
    invoke-static {}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->newBuilder()Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;

    .line 553
    .line 554
    .line 555
    move-result-object v4

    .line 556
    move-object/from16 v29, v12

    .line 557
    .line 558
    const/4 v12, 0x0

    .line 559
    invoke-virtual {v4, v12}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setIsArray(Z)V

    .line 560
    .line 561
    .line 562
    sget-object v12, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_RATIO_RANGE:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 563
    .line 564
    invoke-virtual {v4, v12}, Lcom/android/server/healthconnect/proto/FhirFieldConfig$Builder;->setR4Type(Lcom/android/server/healthconnect/proto/R4FhirType;)V

    .line 565
    .line 566
    .line 567
    invoke-virtual {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 568
    .line 569
    .line 570
    move-result-object v4

    .line 571
    check-cast v4, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 572
    .line 573
    const-string v12, "valueRatioRange"

    .line 574
    .line 575
    invoke-virtual {v7, v12, v4}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;->putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V

    .line 576
    .line 577
    .line 578
    invoke-virtual/range {v29 .. v29}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->getMultiTypeFields()Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;

    .line 579
    .line 580
    .line 581
    move-result-object v4

    .line 582
    invoke-virtual {v4, v1}, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;->dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    .line 583
    .line 584
    .line 585
    move-result-object v1

    .line 586
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 587
    .line 588
    move-object/from16 v31, v5

    .line 589
    .line 590
    iget-object v5, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 591
    .line 592
    invoke-virtual {v5, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->equals(Ljava/lang/Object;)Z

    .line 593
    .line 594
    .line 595
    move-result v5

    .line 596
    if-eqz v5, :cond_25a

    .line 597
    .line 598
    move-object/from16 v32, v0

    .line 599
    .line 600
    move-object/from16 v29, v1

    .line 601
    .line 602
    goto :goto_273

    .line 603
    :cond_25a
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 604
    .line 605
    .line 606
    iget-object v5, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 607
    .line 608
    move-object/from16 v29, v1

    .line 609
    .line 610
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 611
    .line 612
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 613
    .line 614
    .line 615
    move-object/from16 v32, v0

    .line 616
    .line 617
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 618
    .line 619
    .line 620
    move-result-object v0

    .line 621
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 622
    .line 623
    .line 624
    move-result-object v0

    .line 625
    invoke-interface {v0, v5, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 626
    .line 627
    .line 628
    :goto_273
    move-object/from16 v1, v29

    .line 629
    .line 630
    check-cast v1, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig$Builder;

    .line 631
    .line 632
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 633
    .line 634
    .line 635
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 636
    .line 637
    check-cast v0, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;

    .line 638
    .line 639
    invoke-static {v0, v8}, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;->-$$Nest$maddTypedFieldNames(Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;Ljava/lang/String;)V

    .line 640
    .line 641
    .line 642
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 643
    .line 644
    .line 645
    iget-object v0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 646
    .line 647
    check-cast v0, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;

    .line 648
    .line 649
    invoke-static {v0, v12}, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;->-$$Nest$maddTypedFieldNames(Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;Ljava/lang/String;)V

    .line 650
    .line 651
    .line 652
    invoke-virtual {v7}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 653
    .line 654
    .line 655
    iget-object v0, v7, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 656
    .line 657
    check-cast v0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 658
    .line 659
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 660
    .line 661
    .line 662
    move-result-object v1

    .line 663
    check-cast v1, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;

    .line 664
    .line 665
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->-$$Nest$msetMultiTypeFields(Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;)V

    .line 666
    .line 667
    .line 668
    invoke-virtual {v7}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 669
    .line 670
    .line 671
    move-result-object v0

    .line 672
    check-cast v0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 673
    .line 674
    goto :goto_2ae

    .line 675
    :cond_2a2
    move-object/from16 v32, v0

    .line 676
    .line 677
    move-object/from16 v28, v4

    .line 678
    .line 679
    move-object/from16 v31, v5

    .line 680
    .line 681
    move-object/from16 v30, v8

    .line 682
    .line 683
    move-object/from16 v29, v12

    .line 684
    .line 685
    move-object/from16 v0, v29

    .line 686
    .line 687
    :goto_2ae
    if-nez v0, :cond_2c0

    .line 688
    .line 689
    :goto_2b0
    move-object/from16 v7, v25

    .line 690
    .line 691
    move-object/from16 v12, v26

    .line 692
    .line 693
    move-object/from16 v1, v27

    .line 694
    .line 695
    move-object/from16 v4, v28

    .line 696
    .line 697
    move-object/from16 v8, v30

    .line 698
    .line 699
    move-object/from16 v5, v31

    .line 700
    .line 701
    move-object/from16 v0, v32

    .line 702
    .line 703
    goto/16 :goto_190

    .line 704
    .line 705
    :cond_2c0
    iget-object v1, v6, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator$FhirComplexTypeJsonObject;->mJsonObject:Lorg/json/JSONObject;

    .line 706
    .line 707
    iget-object v4, v6, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator$FhirComplexTypeJsonObject;->mObjectPath:Ljava/lang/String;

    .line 708
    .line 709
    iget v5, v6, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator$FhirComplexTypeJsonObject;->mNestingLevel:I

    .line 710
    .line 711
    invoke-virtual {v13, v1, v0, v4, v5}, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->validateTopLevelFieldsAndGetNestedObjects(Lorg/json/JSONObject;Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;Ljava/lang/String;I)Ljava/util/List;

    .line 712
    .line 713
    .line 714
    move-result-object v0

    .line 715
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 716
    .line 717
    .line 718
    invoke-virtual {v15, v0}, Ljava/util/ArrayDeque;->addAll(Ljava/util/Collection;)Z

    .line 719
    .line 720
    .line 721
    goto :goto_2b0

    .line 722
    :cond_2d1
    const-string v0, "Could not find config for fhir type "

    .line 723
    .line 724
    invoke-virtual {v7}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 725
    .line 726
    .line 727
    move-result-object v1

    .line 728
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 729
    .line 730
    .line 731
    goto/16 :goto_4d8

    .line 732
    .line 733
    :cond_2dc
    const-string v0, "Found data nested deeper than the max allowed nesting level: 20"

    .line 734
    .line 735
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 736
    .line 737
    .line 738
    goto/16 :goto_4d8

    .line 739
    .line 740
    :cond_2e3
    move-object/from16 v32, v0

    .line 741
    .line 742
    move-object/from16 v28, v4

    .line 743
    .line 744
    move-object/from16 v31, v5

    .line 745
    .line 746
    move-object/from16 v25, v7

    .line 747
    .line 748
    move-object/from16 v26, v12

    .line 749
    .line 750
    packed-switch v10, :pswitch_data_622

    .line 751
    .line 752
    .line 753
    goto/16 :goto_38e

    .line 754
    .line 755
    :pswitch_2f2
    const/16 v9, 0xd

    .line 756
    .line 757
    goto/16 :goto_3b2

    .line 758
    .line 759
    :pswitch_2f6
    const/16 v9, 0xc

    .line 760
    .line 761
    goto/16 :goto_3b2

    .line 762
    .line 763
    :pswitch_2fa
    const/16 v9, 0xb

    .line 764
    .line 765
    goto/16 :goto_3b2

    .line 766
    .line 767
    :pswitch_2fe
    const/16 v9, 0xa

    .line 768
    .line 769
    goto/16 :goto_3b2

    .line 770
    .line 771
    :pswitch_302
    const/16 v9, 0x9

    .line 772
    .line 773
    goto/16 :goto_3b2

    .line 774
    .line 775
    :pswitch_306
    const/16 v9, 0x8

    .line 776
    .line 777
    goto/16 :goto_3b2

    .line 778
    .line 779
    :pswitch_30a
    const/4 v9, 0x7

    .line 780
    goto/16 :goto_3b2

    .line 781
    .line 782
    :pswitch_30d
    :try_start_30d
    const-string v0, "code"

    .line 783
    .line 784
    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 785
    .line 786
    .line 787
    move-result-object v0

    .line 788
    const-string v1, "http://loinc.org"

    .line 789
    .line 790
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->getCodesOfType(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    .line 791
    .line 792
    .line 793
    move-result-object v0
    :try_end_319
    .catch Lorg/json/JSONException; {:try_start_30d .. :try_end_319} :catch_31a

    .line 794
    goto :goto_31c

    .line 795
    :catch_31a
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 796
    .line 797
    :goto_31c
    new-instance v1, Ljava/util/HashSet;

    .line 798
    .line 799
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 800
    .line 801
    .line 802
    :try_start_321
    const-string v4, "category"

    .line 803
    .line 804
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 805
    .line 806
    .line 807
    move-result-object v4

    .line 808
    const/4 v15, 0x0

    .line 809
    :goto_328
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    .line 810
    .line 811
    .line 812
    move-result v5

    .line 813
    if-ge v15, v5, :cond_33e

    .line 814
    .line 815
    invoke-virtual {v4, v15}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 816
    .line 817
    .line 818
    move-result-object v5

    .line 819
    const-string v6, "http://terminology.hl7.org/CodeSystem/observation-category"

    .line 820
    .line 821
    invoke-static {v5, v6}, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->getCodesOfType(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/Set;

    .line 822
    .line 823
    .line 824
    move-result-object v5

    .line 825
    invoke-interface {v1, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_33b
    .catch Lorg/json/JSONException; {:try_start_321 .. :try_end_33b} :catch_33e

    .line 826
    .line 827
    .line 828
    add-int/lit8 v15, v15, 0x1

    .line 829
    .line 830
    goto :goto_328

    .line 831
    :catch_33e
    :cond_33e
    sget-object v4, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->PREGNANCY_LOINC_CODES:Ljava/util/Set;

    .line 832
    .line 833
    invoke-static {v4, v0}, Ljava/util/Collections;->disjoint(Ljava/util/Collection;Ljava/util/Collection;)Z

    .line 834
    .line 835
    .line 836
    move-result v4

    .line 837
    if-nez v4, :cond_34b

    .line 838
    .line 839
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 840
    .line 841
    .line 842
    move-result-object v0

    .line 843
    goto :goto_387

    .line 844
    :cond_34b
    sget-object v4, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->SOCIAL_HISTORY_LOINC_CODES:Ljava/util/Set;

    .line 845
    .line 846
    invoke-static {v4, v0}, Ljava/util/Collections;->disjoint(Ljava/util/Collection;Ljava/util/Collection;)Z

    .line 847
    .line 848
    .line 849
    move-result v4

    .line 850
    if-eqz v4, :cond_383

    .line 851
    .line 852
    const-string v4, "social-history"

    .line 853
    .line 854
    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 855
    .line 856
    .line 857
    move-result v4

    .line 858
    if-eqz v4, :cond_35c

    .line 859
    .line 860
    goto :goto_383

    .line 861
    :cond_35c
    sget-object v4, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->VITAL_SIGNS_LOINC_CODES:Ljava/util/Set;

    .line 862
    .line 863
    invoke-static {v4, v0}, Ljava/util/Collections;->disjoint(Ljava/util/Collection;Ljava/util/Collection;)Z

    .line 864
    .line 865
    .line 866
    move-result v0

    .line 867
    if-eqz v0, :cond_37d

    .line 868
    .line 869
    const-string v0, "vital-signs"

    .line 870
    .line 871
    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 872
    .line 873
    .line 874
    move-result v0

    .line 875
    if-eqz v0, :cond_36d

    .line 876
    .line 877
    goto :goto_37d

    .line 878
    :cond_36d
    const-string v0, "laboratory"

    .line 879
    .line 880
    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 881
    .line 882
    .line 883
    move-result v0

    .line 884
    if-eqz v0, :cond_37b

    .line 885
    .line 886
    const/4 v0, 0x6

    .line 887
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 888
    .line 889
    .line 890
    move-result-object v0

    .line 891
    goto :goto_387

    .line 892
    :cond_37b
    const/4 v0, 0x0

    .line 893
    goto :goto_387

    .line 894
    :cond_37d
    :goto_37d
    const/4 v0, 0x5

    .line 895
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 896
    .line 897
    .line 898
    move-result-object v0

    .line 899
    goto :goto_387

    .line 900
    :cond_383
    :goto_383
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 901
    .line 902
    .line 903
    move-result-object v0

    .line 904
    :goto_387
    if-eqz v0, :cond_38e

    .line 905
    .line 906
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 907
    .line 908
    .line 909
    move-result v9

    .line 910
    goto :goto_3b2

    .line 911
    :cond_38e
    :goto_38e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 912
    .line 913
    new-instance v1, Ljava/lang/StringBuilder;

    .line 914
    .line 915
    const-string v4, "Resource with type "

    .line 916
    .line 917
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 918
    .line 919
    .line 920
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 921
    .line 922
    .line 923
    const-string v2, " and id "

    .line 924
    .line 925
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 926
    .line 927
    .line 928
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 929
    .line 930
    .line 931
    const-string v2, " could not be mapped to a permissions category."

    .line 932
    .line 933
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 934
    .line 935
    .line 936
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 937
    .line 938
    .line 939
    move-result-object v1

    .line 940
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 941
    .line 942
    .line 943
    throw v0

    .line 944
    :pswitch_3af
    const/4 v9, 0x2

    .line 945
    goto :goto_3b2

    .line 946
    :pswitch_3b1
    const/4 v9, 0x1

    .line 947
    :goto_3b2
    new-instance v0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;

    .line 948
    .line 949
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 950
    .line 951
    .line 952
    iput-object v14, v0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mDataSourceId:Ljava/lang/String;

    .line 953
    .line 954
    iput-object v14, v0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mData:Ljava/lang/String;

    .line 955
    .line 956
    iput-object v14, v0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirVersion:Ljava/lang/String;

    .line 957
    .line 958
    iput v9, v0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mMedicalResourceType:I

    .line 959
    .line 960
    iput-object v3, v0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceId:Ljava/lang/String;

    .line 961
    .line 962
    iput v10, v0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceType:I

    .line 963
    .line 964
    iget-object v1, v11, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->mDataSourceId:Ljava/lang/String;

    .line 965
    .line 966
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 967
    .line 968
    .line 969
    iput-object v1, v0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mDataSourceId:Ljava/lang/String;

    .line 970
    .line 971
    iget-object v1, v11, Lcom/android/server/healthconnect/phr/validations/MedicalResourceValidator;->mFhirVersion:Landroid/health/connect/datatypes/FhirVersion;

    .line 972
    .line 973
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 974
    .line 975
    .line 976
    invoke-virtual {v1}, Landroid/health/connect/datatypes/FhirVersion;->toString()Ljava/lang/String;

    .line 977
    .line 978
    .line 979
    move-result-object v1

    .line 980
    iput-object v1, v0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirVersion:Ljava/lang/String;

    .line 981
    .line 982
    invoke-static/range {v32 .. v32}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 983
    .line 984
    .line 985
    move-object/from16 v1, v32

    .line 986
    .line 987
    iput-object v1, v0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mData:Ljava/lang/String;

    .line 988
    .line 989
    move-object/from16 v1, v31

    .line 990
    .line 991
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 992
    .line 993
    .line 994
    move-object v5, v1

    .line 995
    move/from16 v8, v18

    .line 996
    .line 997
    move-object/from16 v1, v21

    .line 998
    .line 999
    move-object/from16 v6, v22

    .line 1000
    .line 1001
    move-object/from16 v14, v23

    .line 1002
    .line 1003
    move-object/from16 v15, v24

    .line 1004
    .line 1005
    move-object/from16 v7, v25

    .line 1006
    .line 1007
    move-object/from16 v12, v26

    .line 1008
    .line 1009
    move-object/from16 v4, v28

    .line 1010
    .line 1011
    const/16 v0, 0xc

    .line 1012
    .line 1013
    const/4 v2, 0x2

    .line 1014
    const/4 v13, 0x1

    .line 1015
    goto/16 :goto_10f

    .line 1016
    .line 1017
    :catch_3f8
    const-string v0, "Unsupported FHIR resource type "

    .line 1018
    .line 1019
    invoke-static {v0, v2, v10, v3}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1020
    .line 1021
    .line 1022
    goto/16 :goto_4d8

    .line 1023
    .line 1024
    :cond_3ff
    const-string v0, "Contained resources are not supported. Found contained resource for resource with id "

    .line 1025
    .line 1026
    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1027
    .line 1028
    .line 1029
    move-result-object v0

    .line 1030
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1031
    .line 1032
    .line 1033
    goto/16 :goto_4d8

    .line 1034
    .line 1035
    :catch_40a
    const-string v0, "Contained resources are not supported. Found contained field for resource with id "

    .line 1036
    .line 1037
    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1038
    .line 1039
    .line 1040
    move-result-object v0

    .line 1041
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1042
    .line 1043
    .line 1044
    goto/16 :goto_4d8

    .line 1045
    .line 1046
    :cond_415
    move-object/from16 v30, v8

    .line 1047
    .line 1048
    const-string v0, "Unsupported FHIR version "

    .line 1049
    .line 1050
    move-object/from16 v1, v30

    .line 1051
    .line 1052
    invoke-static {v0, v1, v10, v3}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1053
    .line 1054
    .line 1055
    goto/16 :goto_4d8

    .line 1056
    .line 1057
    :cond_420
    const-string v0, "Resource id cannot be empty"

    .line 1058
    .line 1059
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1060
    .line 1061
    .line 1062
    goto/16 :goto_4d8

    .line 1063
    .line 1064
    :catch_427
    const-string v0, "Missing resourceType field for resource with id "

    .line 1065
    .line 1066
    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1067
    .line 1068
    .line 1069
    move-result-object v0

    .line 1070
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1071
    .line 1072
    .line 1073
    goto/16 :goto_4d8

    .line 1074
    .line 1075
    :cond_432
    const-string v0, "Resource id should be a string"

    .line 1076
    .line 1077
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1078
    .line 1079
    .line 1080
    goto/16 :goto_4d8

    .line 1081
    .line 1082
    :catch_439
    const-string v0, "Resource is missing id field"

    .line 1083
    .line 1084
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1085
    .line 1086
    .line 1087
    goto/16 :goto_4d8

    .line 1088
    .line 1089
    :catch_440
    const-string v0, "FHIR data is invalid json"

    .line 1090
    .line 1091
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1092
    .line 1093
    .line 1094
    goto/16 :goto_4d8

    .line 1095
    .line 1096
    :cond_447
    move-object/from16 v28, v4

    .line 1097
    .line 1098
    move-object v1, v5

    .line 1099
    move-object/from16 v25, v7

    .line 1100
    .line 1101
    move-object/from16 v26, v12

    .line 1102
    .line 1103
    move-object/from16 v23, v14

    .line 1104
    .line 1105
    move-object/from16 v24, v15

    .line 1106
    .line 1107
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 1108
    .line 1109
    .line 1110
    move-result-object v0

    .line 1111
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 1112
    .line 1113
    const/4 v3, 0x1

    .line 1114
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 1115
    .line 1116
    .line 1117
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1118
    .line 1119
    .line 1120
    move-result-object v0

    .line 1121
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 1122
    .line 1123
    .line 1124
    move-result-object v2

    .line 1125
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 1126
    .line 1127
    .line 1128
    move-result-object v0

    .line 1129
    check-cast v0, Ljava/util/Set;

    .line 1130
    .line 1131
    invoke-interface {v0}, Ljava/util/Set;->size()I

    .line 1132
    .line 1133
    .line 1134
    move-result v0

    .line 1135
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 1136
    .line 1137
    .line 1138
    move-result v2

    .line 1139
    if-ne v0, v2, :cond_4d3

    .line 1140
    .line 1141
    move-object/from16 v4, v28

    .line 1142
    .line 1143
    iget-object v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 1144
    .line 1145
    iget-object v2, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1146
    .line 1147
    new-instance v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda4;

    .line 1148
    .line 1149
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 1150
    .line 1151
    .line 1152
    iput-object v0, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 1153
    .line 1154
    move-object/from16 v4, v26

    .line 1155
    .line 1156
    iput-object v4, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    .line 1157
    .line 1158
    iput-object v1, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda4;->f$2:Ljava/util/List;

    .line 1159
    .line 1160
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1161
    .line 1162
    .line 1163
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;)Ljava/lang/Object;

    .line 1164
    .line 1165
    .line 1166
    move-result-object v0

    .line 1167
    check-cast v0, Ljava/util/List;

    .line 1168
    .line 1169
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 1170
    .line 1171
    .line 1172
    move-result-object v1

    .line 1173
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 1174
    .line 1175
    const/16 v3, 0xa

    .line 1176
    .line 1177
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 1178
    .line 1179
    .line 1180
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1181
    .line 1182
    .line 1183
    move-result-object v1

    .line 1184
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 1185
    .line 1186
    .line 1187
    move-result-object v2

    .line 1188
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 1189
    .line 1190
    .line 1191
    move-result-object v1

    .line 1192
    check-cast v1, Ljava/util/Set;

    .line 1193
    .line 1194
    new-instance v2, Ljava/util/HashSet;

    .line 1195
    .line 1196
    invoke-direct {v2, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 1197
    .line 1198
    .line 1199
    move-object/from16 v7, v25

    .line 1200
    .line 1201
    iput-object v2, v7, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mMedicalResourceTypes:Ljava/util/Set;

    .line 1202
    .line 1203
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 1204
    .line 1205
    .line 1206
    move-result v1

    .line 1207
    iput v1, v7, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 1208
    .line 1209
    new-instance v1, Landroid/health/connect/aidl/MedicalResourceListParcel;

    .line 1210
    .line 1211
    invoke-direct {v1, v0}, Landroid/health/connect/aidl/MedicalResourceListParcel;-><init>(Ljava/util/List;)V

    .line 1212
    .line 1213
    .line 1214
    move-object/from16 v5, v17

    .line 1215
    .line 1216
    :try_start_4bf
    invoke-interface {v5, v1}, Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback;->onResult(Landroid/health/connect/aidl/MedicalResourceListParcel;)V

    .line 1217
    .line 1218
    .line 1219
    const/4 v3, 0x1

    .line 1220
    iput v3, v7, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I
    :try_end_4c5
    .catch Landroid/os/RemoteException; {:try_start_4bf .. :try_end_4c5} :catch_4c6

    .line 1221
    .line 1222
    goto :goto_4d8

    .line 1223
    :catch_4c6
    move-exception v0

    .line 1224
    move-object/from16 v1, v23

    .line 1225
    .line 1226
    move-object/from16 v2, v24

    .line 1227
    .line 1228
    invoke-static {v2, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1229
    .line 1230
    .line 1231
    const/4 v2, 0x2

    .line 1232
    invoke-virtual {v7, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setHealthDataServiceApiStatusError(I)V

    .line 1233
    .line 1234
    .line 1235
    goto :goto_4d8

    .line 1236
    :cond_4d3
    const-string v0, "Found multiple upsert requests with the same FHIR resource id, type and data source id."

    .line 1237
    .line 1238
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1239
    .line 1240
    .line 1241
    :goto_4d8
    return-void

    .line 1242
    :cond_4d9
    new-instance v0, Ljava/lang/SecurityException;

    .line 1243
    .line 1244
    const-string v1, "Apps with android.permission.MANAGE_HEALTH_DATA permission are not allowed to insert data"

    .line 1245
    .line 1246
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 1247
    .line 1248
    .line 1249
    throw v0

    .line 1250
    :pswitch_4e1
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 1251
    .line 1252
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 1253
    .line 1254
    iget v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 1255
    .line 1256
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 1257
    .line 1258
    iget-boolean v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 1259
    .line 1260
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 1261
    .line 1262
    move-object v7, v1

    .line 1263
    check-cast v7, Landroid/health/connect/CreateMedicalDataSourceRequest;

    .line 1264
    .line 1265
    iget-object v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 1266
    .line 1267
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 1268
    .line 1269
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 1270
    .line 1271
    move-object v10, v0

    .line 1272
    check-cast v10, Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;

    .line 1273
    .line 1274
    invoke-virtual/range {v2 .. v10}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$createMedicalDataSource$40(Landroid/os/UserHandle;ILandroid/content/AttributionSource;ZLandroid/health/connect/CreateMedicalDataSourceRequest;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Ljava/lang/String;Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;)V

    .line 1275
    .line 1276
    .line 1277
    return-void

    .line 1278
    :pswitch_4fd
    iget-object v11, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 1279
    .line 1280
    iget-object v12, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 1281
    .line 1282
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 1283
    .line 1284
    move-object v13, v1

    .line 1285
    check-cast v13, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 1286
    .line 1287
    iget-object v14, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 1288
    .line 1289
    iget v15, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 1290
    .line 1291
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 1292
    .line 1293
    iget-boolean v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 1294
    .line 1295
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 1296
    .line 1297
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 1298
    .line 1299
    move-object/from16 v19, v0

    .line 1300
    .line 1301
    check-cast v19, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 1302
    .line 1303
    move-object/from16 v16, v1

    .line 1304
    .line 1305
    move/from16 v17, v2

    .line 1306
    .line 1307
    move-object/from16 v18, v3

    .line 1308
    .line 1309
    invoke-virtual/range {v11 .. v19}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$deleteMedicalDataSourceWithData$43(Ljava/lang/String;Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;Landroid/os/UserHandle;ILandroid/content/AttributionSource;ZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 1310
    .line 1311
    .line 1312
    return-void

    .line 1313
    :pswitch_520
    const/16 v16, 0x3

    .line 1314
    .line 1315
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 1316
    .line 1317
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 1318
    .line 1319
    check-cast v2, Ljava/util/List;

    .line 1320
    .line 1321
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 1322
    .line 1323
    check-cast v3, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 1324
    .line 1325
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 1326
    .line 1327
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 1328
    .line 1329
    iget v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 1330
    .line 1331
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 1332
    .line 1333
    iget-boolean v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 1334
    .line 1335
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 1336
    .line 1337
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 1338
    .line 1339
    .line 1340
    move-result v9

    .line 1341
    if-eqz v9, :cond_549

    .line 1342
    .line 1343
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndReturnResult(Landroid/health/connect/aidl/IEmptyResponseCallback;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 1344
    .line 1345
    .line 1346
    invoke-virtual {v4}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->build()Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;

    .line 1347
    .line 1348
    .line 1349
    move-result-object v0

    .line 1350
    invoke-virtual {v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger;->log()V

    .line 1351
    .line 1352
    .line 1353
    goto :goto_576

    .line 1354
    :cond_549
    invoke-virtual {v1, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 1355
    .line 1356
    .line 1357
    invoke-virtual {v1, v6, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 1358
    .line 1359
    .line 1360
    invoke-virtual {v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 1361
    .line 1362
    .line 1363
    if-eqz v8, :cond_55b

    .line 1364
    .line 1365
    iget-object v0, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 1366
    .line 1367
    const/4 v1, 0x0

    .line 1368
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->deleteMedicalResourcesByIds(Ljava/lang/String;Ljava/util/List;)V

    .line 1369
    .line 1370
    .line 1371
    goto :goto_573

    .line 1372
    :cond_55b
    iget-object v5, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 1373
    .line 1374
    invoke-interface {v5, v6}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 1375
    .line 1376
    .line 1377
    move-result v5

    .line 1378
    move/from16 v8, v16

    .line 1379
    .line 1380
    invoke-virtual {v1, v6, v8, v5, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 1381
    .line 1382
    .line 1383
    iget-object v5, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 1384
    .line 1385
    invoke-virtual {v5, v7}, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;->enforceWriteMedicalDataPermission(Landroid/content/AttributionSource;)V

    .line 1386
    .line 1387
    .line 1388
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 1389
    .line 1390
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1391
    .line 1392
    .line 1393
    invoke-virtual {v1, v0, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->deleteMedicalResourcesByIds(Ljava/lang/String;Ljava/util/List;)V

    .line 1394
    .line 1395
    .line 1396
    :goto_573
    invoke-static {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndReturnResult(Landroid/health/connect/aidl/IEmptyResponseCallback;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 1397
    .line 1398
    .line 1399
    :goto_576
    return-void

    .line 1400
    :pswitch_577
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 1401
    .line 1402
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 1403
    .line 1404
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 1405
    .line 1406
    move-object v7, v1

    .line 1407
    check-cast v7, Landroid/health/connect/MatchmakingRequest;

    .line 1408
    .line 1409
    iget-boolean v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 1410
    .line 1411
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 1412
    .line 1413
    iget v10, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 1414
    .line 1415
    iget-object v11, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 1416
    .line 1417
    iget-object v12, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 1418
    .line 1419
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 1420
    .line 1421
    move-object v13, v0

    .line 1422
    check-cast v13, Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;

    .line 1423
    .line 1424
    invoke-virtual/range {v5 .. v13}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$getMatchingDataSources$56(Landroid/os/UserHandle;Landroid/health/connect/MatchmakingRequest;ZLjava/lang/String;ILandroid/content/AttributionSource;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;)V

    .line 1425
    .line 1426
    .line 1427
    return-void

    .line 1428
    :pswitch_593
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 1429
    .line 1430
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 1431
    .line 1432
    check-cast v2, Landroid/health/connect/DeleteMedicalResourcesRequest;

    .line 1433
    .line 1434
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 1435
    .line 1436
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 1437
    .line 1438
    check-cast v4, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 1439
    .line 1440
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 1441
    .line 1442
    iget v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 1443
    .line 1444
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 1445
    .line 1446
    iget-boolean v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 1447
    .line 1448
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 1449
    .line 1450
    invoke-virtual {v2}, Landroid/health/connect/DeleteMedicalResourcesRequest;->getMedicalResourceTypes()Ljava/util/Set;

    .line 1451
    .line 1452
    .line 1453
    move-result-object v9

    .line 1454
    new-instance v10, Ljava/util/HashSet;

    .line 1455
    .line 1456
    invoke-direct {v10, v9}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 1457
    .line 1458
    .line 1459
    iput-object v10, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mMedicalResourceTypes:Ljava/util/Set;

    .line 1460
    .line 1461
    invoke-virtual {v2}, Landroid/health/connect/DeleteMedicalResourcesRequest;->getDataSourceIds()Ljava/util/Set;

    .line 1462
    .line 1463
    .line 1464
    move-result-object v10

    .line 1465
    invoke-interface {v10}, Ljava/util/Set;->isEmpty()Z

    .line 1466
    .line 1467
    .line 1468
    move-result v10

    .line 1469
    if-eqz v10, :cond_5c8

    .line 1470
    .line 1471
    invoke-interface {v9}, Ljava/util/Set;->isEmpty()Z

    .line 1472
    .line 1473
    .line 1474
    move-result v9

    .line 1475
    if-eqz v9, :cond_5c8

    .line 1476
    .line 1477
    invoke-static {v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndReturnResult(Landroid/health/connect/aidl/IEmptyResponseCallback;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 1478
    .line 1479
    .line 1480
    goto :goto_613

    .line 1481
    :cond_5c8
    invoke-virtual {v2}, Landroid/health/connect/DeleteMedicalResourcesRequest;->getDataSourceIds()Ljava/util/Set;

    .line 1482
    .line 1483
    .line 1484
    move-result-object v9

    .line 1485
    invoke-static {v9}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->toUuids(Ljava/util/Collection;)Ljava/util/List;

    .line 1486
    .line 1487
    .line 1488
    move-result-object v9

    .line 1489
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    .line 1490
    .line 1491
    .line 1492
    move-result v9

    .line 1493
    if-eqz v9, :cond_5e7

    .line 1494
    .line 1495
    invoke-virtual {v2}, Landroid/health/connect/DeleteMedicalResourcesRequest;->getDataSourceIds()Ljava/util/Set;

    .line 1496
    .line 1497
    .line 1498
    move-result-object v9

    .line 1499
    invoke-interface {v9}, Ljava/util/Set;->isEmpty()Z

    .line 1500
    .line 1501
    .line 1502
    move-result v9

    .line 1503
    if-eqz v9, :cond_5e1

    .line 1504
    .line 1505
    goto :goto_5e7

    .line 1506
    :cond_5e1
    const-string v0, "Invalid data source id used"

    .line 1507
    .line 1508
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1509
    .line 1510
    .line 1511
    goto :goto_613

    .line 1512
    :cond_5e7
    :goto_5e7
    invoke-virtual {v1, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 1513
    .line 1514
    .line 1515
    invoke-virtual {v1, v6, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 1516
    .line 1517
    .line 1518
    invoke-virtual {v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 1519
    .line 1520
    .line 1521
    if-eqz v8, :cond_5f9

    .line 1522
    .line 1523
    iget-object v0, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 1524
    .line 1525
    const/4 v1, 0x0

    .line 1526
    invoke-virtual {v0, v2, v1}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->deleteMedicalResourcesByRequest(Landroid/health/connect/DeleteMedicalResourcesRequest;Ljava/lang/String;)V

    .line 1527
    .line 1528
    .line 1529
    goto :goto_610

    .line 1530
    :cond_5f9
    iget-object v5, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 1531
    .line 1532
    invoke-interface {v5, v6}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 1533
    .line 1534
    .line 1535
    move-result v5

    .line 1536
    const/4 v8, 0x3

    .line 1537
    invoke-virtual {v1, v6, v8, v5, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 1538
    .line 1539
    .line 1540
    iget-object v5, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 1541
    .line 1542
    invoke-virtual {v5, v7}, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;->enforceWriteMedicalDataPermission(Landroid/content/AttributionSource;)V

    .line 1543
    .line 1544
    .line 1545
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 1546
    .line 1547
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1548
    .line 1549
    .line 1550
    invoke-virtual {v1, v2, v0}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->deleteMedicalResourcesByRequest(Landroid/health/connect/DeleteMedicalResourcesRequest;Ljava/lang/String;)V

    .line 1551
    .line 1552
    .line 1553
    :goto_610
    invoke-static {v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndReturnResult(Landroid/health/connect/aidl/IEmptyResponseCallback;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 1554
    .line 1555
    .line 1556
    :goto_613
    return-void

    .line 1557
    :pswitch_data_614
    .packed-switch 0x0
        :pswitch_593
        :pswitch_577
        :pswitch_520
        :pswitch_4fd
        :pswitch_4e1
    .end packed-switch

    .line 1558
    .line 1559
    .line 1560
    .line 1561
    .line 1562
    .line 1563
    .line 1564
    .line 1565
    .line 1566
    .line 1567
    .line 1568
    .line 1569
    .line 1570
    .line 1571
    :pswitch_data_622
    .packed-switch 0x1
        :pswitch_3b1
        :pswitch_3af
        :pswitch_30d
        :pswitch_30a
        :pswitch_306
        :pswitch_302
        :pswitch_302
        :pswitch_302
        :pswitch_2fe
        :pswitch_2fa
        :pswitch_2fa
        :pswitch_2f6
        :pswitch_2f6
        :pswitch_2f6
        :pswitch_2f2
    .end packed-switch
.end method
