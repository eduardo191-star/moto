.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:I

.field public synthetic f$3:Landroid/content/AttributionSource;

.field public synthetic f$4:Ljava/lang/Object;

.field public synthetic f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

.field public synthetic f$6:Ljava/lang/String;

.field public synthetic f$7:I

.field public synthetic f$8:Ljava/lang/String;

.field public synthetic f$9:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->$r8$classId:I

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
    .registers 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->$r8$classId:I

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    packed-switch v1, :pswitch_data_1d2

    .line 7
    .line 8
    .line 9
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 10
    .line 11
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$1:Landroid/os/UserHandle;

    .line 12
    .line 13
    iget v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$2:I

    .line 14
    .line 15
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$3:Landroid/content/AttributionSource;

    .line 16
    .line 17
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$4:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v6, Landroid/health/connect/aidl/RecordsParcel;

    .line 20
    .line 21
    move-object v7, v6

    .line 22
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 23
    .line 24
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$6:Ljava/lang/String;

    .line 25
    .line 26
    iget v10, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$7:I

    .line 27
    .line 28
    iget-object v11, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$8:Ljava/lang/String;

    .line 29
    .line 30
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$9:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v0, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 33
    .line 34
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 35
    .line 36
    .line 37
    move-result v8

    .line 38
    if-eqz v8, :cond_80

    .line 39
    .line 40
    invoke-virtual {v3, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v3, v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v7}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsSize()Ljava/util/List;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    invoke-virtual {v7}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsChunkSize()J

    .line 54
    .line 55
    .line 56
    move-result-wide v12

    .line 57
    invoke-virtual {v3, v1, v12, v13}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceMemoryRateLimit(Ljava/util/List;J)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v7}, Landroid/health/connect/aidl/RecordsParcel;->getRecords()Ljava/util/List;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 65
    .line 66
    .line 67
    move-result v5

    .line 68
    iput v5, v6, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 69
    .line 70
    iget-object v5, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 71
    .line 72
    invoke-interface {v5, v4}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 73
    .line 74
    .line 75
    move-result v5

    .line 76
    invoke-virtual {v7}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsChunkSize()J

    .line 77
    .line 78
    .line 79
    move-result-wide v7

    .line 80
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;J)V

    .line 81
    .line 82
    .line 83
    iget-object v8, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 84
    .line 85
    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v8, v9, v4, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->isPermittedToProvideDeviceData(Ljava/lang/String;II)Z

    .line 89
    .line 90
    .line 91
    move-result v3

    .line 92
    if-eqz v3, :cond_78

    .line 93
    .line 94
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    invoke-virtual {v8, v9, v11}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowAppInfoId(Ljava/lang/String;Ljava/lang/String;)J

    .line 98
    .line 99
    .line 100
    move-result-wide v13

    .line 101
    invoke-virtual {v8, v13, v14}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowSyntheticPackageName(J)Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v12

    .line 105
    move-object v10, v11

    .line 106
    move-object v11, v1

    .line 107
    invoke-virtual/range {v8 .. v14}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->populateOrThrowRecords(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;J)V

    .line 108
    .line 109
    .line 110
    iget-object v1, v8, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 111
    .line 112
    sget-object v3, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->EMPTY_EXTRA_PERMISSION_MAPPING:Landroid/util/ArrayMap;

    .line 113
    .line 114
    invoke-virtual {v1, v12, v11, v3, v2}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->updateRecords(Ljava/lang/String;Ljava/util/List;Landroid/util/ArrayMap;Z)Ljava/util/List;

    .line 115
    .line 116
    .line 117
    invoke-static {v0, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndReturnResult(Landroid/health/connect/aidl/IEmptyResponseCallback;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 118
    .line 119
    .line 120
    return-void

    .line 121
    :cond_78
    new-instance v0, Ljava/lang/SecurityException;

    .line 122
    .line 123
    const-string v1, "Caller is not permitted to provide or update device data"

    .line 124
    .line 125
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    throw v0

    .line 129
    :cond_80
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 130
    .line 131
    const-string v1, "updateDeviceRecords is not supported"

    .line 132
    .line 133
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    throw v0

    .line 137
    :pswitch_88
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 138
    .line 139
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$1:Landroid/os/UserHandle;

    .line 140
    .line 141
    iget v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$2:I

    .line 142
    .line 143
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$3:Landroid/content/AttributionSource;

    .line 144
    .line 145
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$6:Ljava/lang/String;

    .line 146
    .line 147
    iget v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$7:I

    .line 148
    .line 149
    iget-object v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$8:Ljava/lang/String;

    .line 150
    .line 151
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$4:Ljava/lang/Object;

    .line 152
    .line 153
    move-object v12, v9

    .line 154
    check-cast v12, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    .line 155
    .line 156
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$9:Ljava/lang/Object;

    .line 157
    .line 158
    check-cast v9, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 159
    .line 160
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 161
    .line 162
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 163
    .line 164
    .line 165
    move-result v10

    .line 166
    if-eqz v10, :cond_149

    .line 167
    .line 168
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 169
    .line 170
    .line 171
    invoke-virtual {v1, v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 175
    .line 176
    .line 177
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 178
    .line 179
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    invoke-virtual {v1, v6, v4, v7}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->isPermittedToProvideDeviceData(Ljava/lang/String;II)Z

    .line 183
    .line 184
    .line 185
    move-result v3

    .line 186
    if-eqz v3, :cond_141

    .line 187
    .line 188
    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    invoke-static {v12}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    invoke-virtual {v12}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getPackageNameFilters()Ljava/util/List;

    .line 195
    .line 196
    .line 197
    move-result-object v3

    .line 198
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 199
    .line 200
    .line 201
    move-result v3

    .line 202
    if-eqz v3, :cond_13b

    .line 203
    .line 204
    invoke-virtual {v12}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->usesIdFilters()Z

    .line 205
    .line 206
    .line 207
    move-result v3

    .line 208
    if-nez v3, :cond_13b

    .line 209
    .line 210
    invoke-virtual {v1, v6, v8}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowAppInfoId(Ljava/lang/String;Ljava/lang/String;)J

    .line 211
    .line 212
    .line 213
    move-result-wide v3

    .line 214
    invoke-virtual {v1, v3, v4}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowSyntheticPackageName(J)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v11

    .line 218
    iget-object v3, v1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataProviderMetadataHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;

    .line 219
    .line 220
    invoke-virtual {v3, v6}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->getDeviceDataProviderMetadataId(Ljava/lang/String;)J

    .line 221
    .line 222
    .line 223
    move-result-wide v15

    .line 224
    iget-object v10, v1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 225
    .line 226
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 227
    .line 228
    .line 229
    move-result-object v1

    .line 230
    iget-object v1, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 231
    .line 232
    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 233
    .line 234
    .line 235
    move-result-object v1

    .line 236
    new-instance v3, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticLambda1;

    .line 237
    .line 238
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 239
    .line 240
    .line 241
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 242
    .line 243
    .line 244
    move-result-object v1

    .line 245
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 246
    .line 247
    .line 248
    move-result-object v3

    .line 249
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 250
    .line 251
    .line 252
    move-result-object v1

    .line 253
    move-object v13, v1

    .line 254
    check-cast v13, Ljava/util/Set;

    .line 255
    .line 256
    invoke-virtual {v12}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->usesIdFilters()Z

    .line 257
    .line 258
    .line 259
    move-result v1

    .line 260
    if-nez v1, :cond_135

    .line 261
    .line 262
    invoke-virtual {v12}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->getPackageNameFilters()Ljava/util/List;

    .line 263
    .line 264
    .line 265
    move-result-object v1

    .line 266
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 267
    .line 268
    .line 269
    move-result v1

    .line 270
    if-eqz v1, :cond_135

    .line 271
    .line 272
    invoke-static {v11}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 273
    .line 274
    .line 275
    move-result-object v1

    .line 276
    invoke-virtual {v12, v1}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->setPackageNameFilters(Ljava/util/List;)V

    .line 277
    .line 278
    .line 279
    const/4 v14, 0x0

    .line 280
    invoke-virtual/range {v10 .. v16}, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->deleteByNonIdFilter(Ljava/lang/String;Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;Ljava/util/Set;ZJ)I

    .line 281
    .line 282
    .line 283
    move-result v1

    .line 284
    if-lez v1, :cond_12e

    .line 285
    .line 286
    iget-object v1, v10, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 287
    .line 288
    new-instance v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda2;

    .line 289
    .line 290
    invoke-direct {v3, v2}, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 291
    .line 292
    .line 293
    iput-object v10, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 294
    .line 295
    iput-object v12, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper$$ExternalSyntheticLambda2;->f$1:Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    .line 296
    .line 297
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 298
    .line 299
    .line 300
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 301
    .line 302
    .line 303
    :cond_12e
    invoke-interface {v9}, Landroid/health/connect/aidl/IEmptyResponseCallback;->onResult()V

    .line 304
    .line 305
    .line 306
    const/4 v1, 0x1

    .line 307
    iput v1, v0, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 308
    .line 309
    goto :goto_140

    .line 310
    :cond_135
    const-string v0, "Requests with ID or package name filters are not supported for devices."

    .line 311
    .line 312
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 313
    .line 314
    .line 315
    goto :goto_140

    .line 316
    :cond_13b
    const-string v0, "Package name and ID filters must be empty for device delete requests."

    .line 317
    .line 318
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 319
    .line 320
    .line 321
    :goto_140
    return-void

    .line 322
    :cond_141
    new-instance v0, Ljava/lang/SecurityException;

    .line 323
    .line 324
    const-string v1, "Caller does not have permission to call deleteDeviceRecords."

    .line 325
    .line 326
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 327
    .line 328
    .line 329
    throw v0

    .line 330
    :cond_149
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 331
    .line 332
    const-string v1, "deleteDeviceRecords is not supported.Make sure to turn on the respective DDP flags."

    .line 333
    .line 334
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 335
    .line 336
    .line 337
    throw v0

    .line 338
    :pswitch_151
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 339
    .line 340
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$1:Landroid/os/UserHandle;

    .line 341
    .line 342
    iget v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$2:I

    .line 343
    .line 344
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$3:Landroid/content/AttributionSource;

    .line 345
    .line 346
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$4:Ljava/lang/Object;

    .line 347
    .line 348
    check-cast v6, Landroid/health/connect/aidl/RecordsParcel;

    .line 349
    .line 350
    move-object v7, v6

    .line 351
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 352
    .line 353
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$6:Ljava/lang/String;

    .line 354
    .line 355
    iget v10, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$7:I

    .line 356
    .line 357
    iget-object v11, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$8:Ljava/lang/String;

    .line 358
    .line 359
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$9:Ljava/lang/Object;

    .line 360
    .line 361
    check-cast v0, Landroid/health/connect/aidl/IInsertRecordsResponseCallback;

    .line 362
    .line 363
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 364
    .line 365
    .line 366
    move-result v8

    .line 367
    if-eqz v8, :cond_1ca

    .line 368
    .line 369
    invoke-virtual {v3, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 370
    .line 371
    .line 372
    invoke-virtual {v3, v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 373
    .line 374
    .line 375
    invoke-virtual {v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 376
    .line 377
    .line 378
    invoke-virtual {v7}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsSize()Ljava/util/List;

    .line 379
    .line 380
    .line 381
    move-result-object v1

    .line 382
    invoke-virtual {v7}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsChunkSize()J

    .line 383
    .line 384
    .line 385
    move-result-wide v12

    .line 386
    invoke-virtual {v3, v1, v12, v13}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceMemoryRateLimit(Ljava/util/List;J)V

    .line 387
    .line 388
    .line 389
    invoke-virtual {v7}, Landroid/health/connect/aidl/RecordsParcel;->getRecords()Ljava/util/List;

    .line 390
    .line 391
    .line 392
    move-result-object v1

    .line 393
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 394
    .line 395
    .line 396
    move-result v5

    .line 397
    iput v5, v6, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 398
    .line 399
    iget-object v5, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 400
    .line 401
    invoke-interface {v5, v4}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 402
    .line 403
    .line 404
    move-result v5

    .line 405
    invoke-virtual {v7}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsChunkSize()J

    .line 406
    .line 407
    .line 408
    move-result-wide v7

    .line 409
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;J)V

    .line 410
    .line 411
    .line 412
    iget-object v8, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 413
    .line 414
    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    .line 416
    .line 417
    invoke-virtual {v8, v9, v4, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->isPermittedToProvideDeviceData(Ljava/lang/String;II)Z

    .line 418
    .line 419
    .line 420
    move-result v3

    .line 421
    if-eqz v3, :cond_1c2

    .line 422
    .line 423
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    .line 425
    .line 426
    invoke-virtual {v8, v9, v11}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowAppInfoId(Ljava/lang/String;Ljava/lang/String;)J

    .line 427
    .line 428
    .line 429
    move-result-wide v13

    .line 430
    invoke-virtual {v8, v13, v14}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowSyntheticPackageName(J)Ljava/lang/String;

    .line 431
    .line 432
    .line 433
    move-result-object v12

    .line 434
    move-object v10, v11

    .line 435
    move-object v11, v1

    .line 436
    invoke-virtual/range {v8 .. v14}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->populateOrThrowRecords(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;J)V

    .line 437
    .line 438
    .line 439
    iget-object v1, v8, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 440
    .line 441
    sget-object v3, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->EMPTY_EXTRA_PERMISSION_MAPPING:Landroid/util/ArrayMap;

    .line 442
    .line 443
    invoke-virtual {v1, v12, v11, v3, v2}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->insertRecords(Ljava/lang/String;Ljava/util/List;Landroid/util/ArrayMap;Z)Ljava/util/List;

    .line 444
    .line 445
    .line 446
    move-result-object v1

    .line 447
    invoke-static {v0, v1, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndReturnResult(Landroid/health/connect/aidl/IInsertRecordsResponseCallback;Ljava/util/List;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 448
    .line 449
    .line 450
    return-void

    .line 451
    :cond_1c2
    new-instance v0, Ljava/lang/SecurityException;

    .line 452
    .line 453
    const-string v1, "Caller is not permitted to provide device data"

    .line 454
    .line 455
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 456
    .line 457
    .line 458
    throw v0

    .line 459
    :cond_1ca
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 460
    .line 461
    const-string v1, "insertDeviceRecords is not supported"

    .line 462
    .line 463
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 464
    .line 465
    .line 466
    throw v0

    .line 467
    :pswitch_data_1d2
    .packed-switch 0x0
        :pswitch_151
        :pswitch_88
    .end packed-switch
.end method
