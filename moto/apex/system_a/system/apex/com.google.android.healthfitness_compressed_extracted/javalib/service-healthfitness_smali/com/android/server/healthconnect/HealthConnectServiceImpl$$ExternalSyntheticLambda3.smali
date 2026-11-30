.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;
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

.field public synthetic f$4:Ljava/lang/String;

.field public synthetic f$5:I

.field public synthetic f$6:Ljava/lang/Object;

.field public synthetic f$7:Ljava/lang/Object;

.field public synthetic f$8:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->$r8$classId:I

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
    .registers 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->$r8$classId:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_322

    .line 6
    .line 7
    .line 8
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 9
    .line 10
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 11
    .line 12
    iget v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$2:I

    .line 13
    .line 14
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$3:Landroid/content/AttributionSource;

    .line 15
    .line 16
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 17
    .line 18
    iget v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$5:I

    .line 19
    .line 20
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$6:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v7, Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    .line 23
    .line 24
    iget-object v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$8:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 25
    .line 26
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$7:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v0, Landroid/health/connect/aidl/IReadRecordsResponseCallback;

    .line 29
    .line 30
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 31
    .line 32
    .line 33
    move-result v9

    .line 34
    if-eqz v9, :cond_132

    .line 35
    .line 36
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v1, v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 43
    .line 44
    .line 45
    iget-object v2, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 46
    .line 47
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v2, v5, v3, v6}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->isPermittedToProvideDeviceData(Ljava/lang/String;II)Z

    .line 51
    .line 52
    .line 53
    move-result v3

    .line 54
    if-eqz v3, :cond_12a

    .line 55
    .line 56
    iget-object v10, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 57
    .line 58
    invoke-virtual {v4}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v3

    .line 62
    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v7}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordIdFiltersParcel()Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 72
    .line 73
    .line 74
    move-result-object v4

    .line 75
    const/4 v6, 0x1

    .line 76
    if-nez v4, :cond_7e

    .line 77
    .line 78
    invoke-virtual {v7}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPackageFilters()Ljava/util/List;

    .line 79
    .line 80
    .line 81
    move-result-object v4

    .line 82
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 83
    .line 84
    .line 85
    move-result v4

    .line 86
    if-eqz v4, :cond_58

    .line 87
    .line 88
    goto :goto_7e

    .line 89
    :cond_58
    invoke-virtual {v7}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPackageFilters()Ljava/util/List;

    .line 90
    .line 91
    .line 92
    move-result-object v4

    .line 93
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 94
    .line 95
    .line 96
    move-result v4

    .line 97
    if-ne v4, v6, :cond_77

    .line 98
    .line 99
    invoke-virtual {v7}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPackageFilters()Ljava/util/List;

    .line 100
    .line 101
    .line 102
    move-result-object v4

    .line 103
    const/4 v9, 0x0

    .line 104
    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v4

    .line 108
    check-cast v4, Ljava/lang/String;

    .line 109
    .line 110
    invoke-virtual {v2, v3, v4}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowAppInfoId(Ljava/lang/String;Ljava/lang/String;)J

    .line 111
    .line 112
    .line 113
    move-result-wide v11

    .line 114
    invoke-virtual {v2, v11, v12}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowSyntheticPackageName(J)Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v4

    .line 118
    :goto_75
    move-object v11, v4

    .line 119
    goto :goto_81

    .line 120
    :cond_77
    const-string v0, "Read records request must contain exactly one package filter"

    .line 121
    .line 122
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    goto/16 :goto_129

    .line 126
    .line 127
    :cond_7e
    :goto_7e
    const-string v4, ""

    .line 128
    .line 129
    goto :goto_75

    .line 130
    :goto_81
    invoke-virtual {v7, v11}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->toDdpRequestParcel(Ljava/lang/String;)Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    .line 131
    .line 132
    .line 133
    move-result-object v12

    .line 134
    new-instance v4, Ljava/util/HashSet;

    .line 135
    .line 136
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 137
    .line 138
    .line 139
    move-result-object v9

    .line 140
    invoke-virtual {v12}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordType()I

    .line 141
    .line 142
    .line 143
    move-result v13

    .line 144
    invoke-virtual {v9, v13}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 145
    .line 146
    .line 147
    move-result-object v9

    .line 148
    iget-object v9, v9, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 149
    .line 150
    invoke-virtual {v9}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getExtraReadPermissions()Ljava/util/List;

    .line 151
    .line 152
    .line 153
    move-result-object v9

    .line 154
    invoke-direct {v4, v9}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 155
    .line 156
    .line 157
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 158
    .line 159
    .line 160
    move-result-object v9

    .line 161
    invoke-virtual {v12}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordType()I

    .line 162
    .line 163
    .line 164
    move-result v13

    .line 165
    invoke-virtual {v9, v13}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 166
    .line 167
    .line 168
    move-result-object v9

    .line 169
    iget-object v9, v9, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 170
    .line 171
    invoke-virtual {v9}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getGranularReadPermissions()Ljava/util/Set;

    .line 172
    .line 173
    .line 174
    move-result-object v9

    .line 175
    new-instance v13, Landroid/util/Pair;

    .line 176
    .line 177
    invoke-direct {v13, v4, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 178
    .line 179
    .line 180
    iget-object v9, v2, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 181
    .line 182
    iget-object v4, v13, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 183
    .line 184
    check-cast v4, Ljava/util/Set;

    .line 185
    .line 186
    iget-object v13, v13, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 187
    .line 188
    move-object v14, v13

    .line 189
    check-cast v14, Ljava/util/Set;

    .line 190
    .line 191
    invoke-virtual {v7}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPackageFilters()Ljava/util/List;

    .line 192
    .line 193
    .line 194
    move-result-object v7

    .line 195
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    .line 196
    .line 197
    .line 198
    move-result v7

    .line 199
    xor-int/lit8 v19, v7, 0x1

    .line 200
    .line 201
    const/16 v20, 0x0

    .line 202
    .line 203
    const-wide/16 v15, -0x1

    .line 204
    .line 205
    const/16 v17, 0x1

    .line 206
    .line 207
    const/16 v18, 0x0

    .line 208
    .line 209
    move-object v13, v4

    .line 210
    invoke-virtual/range {v9 .. v20}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecords(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/util/Set;Ljava/util/Set;JZZZLjava/util/Map;)Landroid/util/Pair;

    .line 211
    .line 212
    .line 213
    move-result-object v4

    .line 214
    iget-object v2, v2, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataProviderMetadataHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;

    .line 215
    .line 216
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->getDeviceDataProviderMetadataId(Ljava/lang/String;)J

    .line 217
    .line 218
    .line 219
    move-result-wide v2

    .line 220
    iget-object v7, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 221
    .line 222
    check-cast v7, Ljava/util/List;

    .line 223
    .line 224
    invoke-interface {v7}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 225
    .line 226
    .line 227
    move-result-object v7

    .line 228
    new-instance v9, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticLambda2;

    .line 229
    .line 230
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 231
    .line 232
    .line 233
    iput-wide v2, v9, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticLambda2;->f$0:J

    .line 234
    .line 235
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 236
    .line 237
    .line 238
    invoke-interface {v7, v9}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 239
    .line 240
    .line 241
    move-result-object v2

    .line 242
    invoke-interface {v2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 243
    .line 244
    .line 245
    move-result-object v2

    .line 246
    iget-object v3, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 247
    .line 248
    check-cast v3, Landroid/health/connect/PageTokenWrapper;

    .line 249
    .line 250
    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 251
    .line 252
    .line 253
    move-result-object v2

    .line 254
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 255
    .line 256
    check-cast v3, Ljava/util/List;

    .line 257
    .line 258
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 259
    .line 260
    check-cast v2, Landroid/health/connect/PageTokenWrapper;

    .line 261
    .line 262
    invoke-virtual {v2}, Landroid/health/connect/PageTokenWrapper;->encode()J

    .line 263
    .line 264
    .line 265
    move-result-wide v9

    .line 266
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 267
    .line 268
    .line 269
    move-result v2

    .line 270
    iput v2, v8, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 271
    .line 272
    new-instance v2, Landroid/health/connect/aidl/ReadRecordsResponseParcel;

    .line 273
    .line 274
    new-instance v4, Landroid/health/connect/aidl/RecordsParcel;

    .line 275
    .line 276
    invoke-direct {v4, v3}, Landroid/health/connect/aidl/RecordsParcel;-><init>(Ljava/util/List;)V

    .line 277
    .line 278
    .line 279
    invoke-direct {v2, v4, v9, v10}, Landroid/health/connect/aidl/ReadRecordsResponseParcel;-><init>(Landroid/health/connect/aidl/RecordsParcel;J)V

    .line 280
    .line 281
    .line 282
    invoke-virtual {v1, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getMaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 283
    .line 284
    .line 285
    move-result-object v1

    .line 286
    invoke-virtual {v2, v1}, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/ReadRecordsResponseParcel;

    .line 287
    .line 288
    .line 289
    move-result-object v1

    .line 290
    invoke-interface {v0, v1}, Landroid/health/connect/aidl/IReadRecordsResponseCallback;->onResult(Landroid/health/connect/aidl/ReadRecordsResponseParcel;)V

    .line 291
    .line 292
    .line 293
    invoke-virtual {v8, v3}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setDataTypesFromRecordInternals(Ljava/util/List;)V

    .line 294
    .line 295
    .line 296
    iput v6, v8, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 297
    .line 298
    :goto_129
    return-void

    .line 299
    :cond_12a
    new-instance v0, Ljava/lang/SecurityException;

    .line 300
    .line 301
    const-string v1, "Caller does not have permission to call readDeviceRecords."

    .line 302
    .line 303
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 304
    .line 305
    .line 306
    throw v0

    .line 307
    :cond_132
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 308
    .line 309
    const-string v1, "readDeviceRecords is not supported.Make sure to turn on the respective DDP flags."

    .line 310
    .line 311
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 312
    .line 313
    .line 314
    throw v0

    .line 315
    :pswitch_13a
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 316
    .line 317
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 318
    .line 319
    iget v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$2:I

    .line 320
    .line 321
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$3:Landroid/content/AttributionSource;

    .line 322
    .line 323
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$8:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 324
    .line 325
    iget v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$5:I

    .line 326
    .line 327
    iget-object v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 328
    .line 329
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$6:Ljava/lang/Object;

    .line 330
    .line 331
    move-object v9, v1

    .line 332
    check-cast v9, Landroid/health/connect/changelog/ChangeLogsRequest;

    .line 333
    .line 334
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$7:Ljava/lang/Object;

    .line 335
    .line 336
    move-object v10, v0

    .line 337
    check-cast v10, Landroid/health/connect/aidl/IChangeLogsResponseCallback;

    .line 338
    .line 339
    invoke-virtual/range {v2 .. v10}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$getChangeLogs$11(Landroid/os/UserHandle;ILandroid/content/AttributionSource;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;ILjava/lang/String;Landroid/health/connect/changelog/ChangeLogsRequest;Landroid/health/connect/aidl/IChangeLogsResponseCallback;)V

    .line 340
    .line 341
    .line 342
    return-void

    .line 343
    :pswitch_156
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 344
    .line 345
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 346
    .line 347
    iget v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$2:I

    .line 348
    .line 349
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$3:Landroid/content/AttributionSource;

    .line 350
    .line 351
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 352
    .line 353
    iget v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$5:I

    .line 354
    .line 355
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$6:Ljava/lang/Object;

    .line 356
    .line 357
    check-cast v7, Ljava/util/List;

    .line 358
    .line 359
    iget-object v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$7:Ljava/lang/Object;

    .line 360
    .line 361
    check-cast v8, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 362
    .line 363
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$8:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 364
    .line 365
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 366
    .line 367
    .line 368
    move-result v9

    .line 369
    if-eqz v9, :cond_319

    .line 370
    .line 371
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 372
    .line 373
    .line 374
    invoke-virtual {v1, v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 375
    .line 376
    .line 377
    iget-object v2, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 378
    .line 379
    invoke-virtual {v2, v5, v3, v6}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->isPermittedToProvideDeviceData(Ljava/lang/String;II)Z

    .line 380
    .line 381
    .line 382
    move-result v2

    .line 383
    if-eqz v2, :cond_311

    .line 384
    .line 385
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 386
    .line 387
    new-instance v2, Ljava/util/HashSet;

    .line 388
    .line 389
    invoke-direct {v2, v7}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 390
    .line 391
    .line 392
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 393
    .line 394
    .line 395
    iget-object v3, v1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 396
    .line 397
    invoke-virtual {v3, v5}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getAppInfoIds(Ljava/lang/String;)Ljava/util/List;

    .line 398
    .line 399
    .line 400
    move-result-object v3

    .line 401
    new-instance v4, Ljava/util/HashSet;

    .line 402
    .line 403
    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 404
    .line 405
    .line 406
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 407
    .line 408
    .line 409
    move-result-object v2

    .line 410
    :goto_199
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 411
    .line 412
    .line 413
    move-result v6

    .line 414
    if-eqz v6, :cond_2d2

    .line 415
    .line 416
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 417
    .line 418
    .line 419
    move-result-object v6

    .line 420
    check-cast v6, Landroid/health/connect/device/DeviceDataAdvertisement;

    .line 421
    .line 422
    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    .line 424
    .line 425
    invoke-virtual {v6}, Landroid/health/connect/device/DeviceDataAdvertisement;->getDevice()Landroid/health/connect/datatypes/Device;

    .line 426
    .line 427
    .line 428
    move-result-object v7

    .line 429
    invoke-virtual {v6}, Landroid/health/connect/device/DeviceDataAdvertisement;->getDeviceId()Ljava/lang/String;

    .line 430
    .line 431
    .line 432
    move-result-object v13

    .line 433
    invoke-virtual {v7}, Landroid/health/connect/datatypes/Device;->getType()I

    .line 434
    .line 435
    .line 436
    move-result v12

    .line 437
    iget-object v9, v1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 438
    .line 439
    iget-object v10, v9, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mDeviceInfoCache:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 440
    .line 441
    if-nez v10, :cond_1be

    .line 442
    .line 443
    invoke-virtual {v9}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->populateDeviceInfoCache()Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;

    .line 444
    .line 445
    .line 446
    move-result-object v10

    .line 447
    :cond_1be
    iget-object v9, v10, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfoCache;->deviceIdToDeviceType:Ljava/util/concurrent/ConcurrentHashMap;

    .line 448
    .line 449
    const/4 v10, 0x0

    .line 450
    invoke-virtual {v9, v13, v10}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    .line 452
    .line 453
    move-result-object v9

    .line 454
    check-cast v9, Ljava/lang/Integer;

    .line 455
    .line 456
    if-eqz v9, :cond_1e4

    .line 457
    .line 458
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 459
    .line 460
    .line 461
    move-result v9

    .line 462
    if-ne v9, v12, :cond_1d0

    .line 463
    .line 464
    goto :goto_1e4

    .line 465
    :cond_1d0
    invoke-static {v13}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->censoredDeviceMessage(Ljava/lang/String;)Ljava/lang/String;

    .line 466
    .line 467
    .line 468
    move-result-object v0

    .line 469
    const-string v1, " has already been used for a different device type."

    .line 470
    .line 471
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 472
    .line 473
    .line 474
    move-result-object v0

    .line 475
    const-string v1, "DeviceDataProviderManager"

    .line 476
    .line 477
    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    .line 479
    .line 480
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 481
    .line 482
    .line 483
    goto/16 :goto_310

    .line 484
    .line 485
    :cond_1e4
    :goto_1e4
    new-instance v9, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;

    .line 486
    .line 487
    invoke-virtual {v7}, Landroid/health/connect/datatypes/Device;->getManufacturer()Ljava/lang/String;

    .line 488
    .line 489
    .line 490
    move-result-object v10

    .line 491
    invoke-virtual {v7}, Landroid/health/connect/datatypes/Device;->getModel()Ljava/lang/String;

    .line 492
    .line 493
    .line 494
    move-result-object v11

    .line 495
    invoke-virtual {v7}, Landroid/health/connect/datatypes/Device;->getDisplayName()Ljava/lang/String;

    .line 496
    .line 497
    .line 498
    move-result-object v14

    .line 499
    invoke-direct/range {v9 .. v14}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 500
    .line 501
    .line 502
    iget-object v10, v1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 503
    .line 504
    invoke-virtual {v10, v9}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->insertIfNotPresent(Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;)J

    .line 505
    .line 506
    .line 507
    move-result-wide v9

    .line 508
    iget-object v11, v1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mSyntheticPackageNameCreator:Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;

    .line 509
    .line 510
    invoke-virtual {v7}, Landroid/health/connect/datatypes/Device;->getType()I

    .line 511
    .line 512
    .line 513
    move-result v7

    .line 514
    invoke-virtual {v11, v13, v7}, Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;->createCanonical(Ljava/lang/String;I)Ljava/lang/String;

    .line 515
    .line 516
    .line 517
    move-result-object v7

    .line 518
    iget-object v11, v1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 519
    .line 520
    monitor-enter v11

    .line 521
    :try_start_208
    invoke-virtual {v11}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 522
    .line 523
    .line 524
    move-result-object v12

    .line 525
    invoke-interface {v12, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 526
    .line 527
    .line 528
    move-result-object v12

    .line 529
    check-cast v12, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 530
    .line 531
    if-nez v12, :cond_233

    .line 532
    .line 533
    new-instance v14, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 534
    .line 535
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 536
    .line 537
    .line 538
    move-result-object v21

    .line 539
    const-wide/16 v15, -0x1

    .line 540
    .line 541
    const/16 v18, 0x0

    .line 542
    .line 543
    const/16 v19, 0x0

    .line 544
    .line 545
    const/16 v20, 0x0

    .line 546
    .line 547
    move-object/from16 v17, v7

    .line 548
    .line 549
    invoke-direct/range {v14 .. v21}, Landroid/health/connect/internal/datatypes/AppInfoInternal;-><init>(JLjava/lang/String;Ljava/lang/String;[BLjava/util/Set;Ljava/lang/Long;)V

    .line 550
    .line 551
    .line 552
    invoke-virtual {v11, v7, v14}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->insertIfNotPresent(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V

    .line 553
    .line 554
    .line 555
    invoke-virtual {v14}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 556
    .line 557
    .line 558
    move-result-wide v9
    :try_end_22e
    .catchall {:try_start_208 .. :try_end_22e} :catchall_230

    .line 559
    monitor-exit v11

    .line 560
    goto :goto_264

    .line 561
    :catchall_230
    move-exception v0

    .line 562
    goto/16 :goto_2d0

    .line 563
    .line 564
    :cond_233
    :try_start_233
    invoke-virtual {v12}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getDeviceInfoId()Ljava/lang/Long;

    .line 565
    .line 566
    .line 567
    move-result-object v13

    .line 568
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 569
    .line 570
    .line 571
    move-result-object v14

    .line 572
    invoke-static {v13, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 573
    .line 574
    .line 575
    move-result v13

    .line 576
    if-eqz v13, :cond_247

    .line 577
    .line 578
    invoke-virtual {v12}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 579
    .line 580
    .line 581
    move-result-wide v9
    :try_end_245
    .catchall {:try_start_233 .. :try_end_245} :catchall_230

    .line 582
    monitor-exit v11

    .line 583
    goto :goto_264

    .line 584
    :cond_247
    :try_start_247
    new-instance v14, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 585
    .line 586
    invoke-virtual {v12}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 587
    .line 588
    .line 589
    move-result-wide v15

    .line 590
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 591
    .line 592
    .line 593
    move-result-object v21

    .line 594
    const/16 v18, 0x0

    .line 595
    .line 596
    const/16 v19, 0x0

    .line 597
    .line 598
    const/16 v20, 0x0

    .line 599
    .line 600
    move-object/from16 v17, v7

    .line 601
    .line 602
    invoke-direct/range {v14 .. v21}, Landroid/health/connect/internal/datatypes/AppInfoInternal;-><init>(JLjava/lang/String;Ljava/lang/String;[BLjava/util/Set;Ljava/lang/Long;)V

    .line 603
    .line 604
    .line 605
    invoke-virtual {v11, v7, v14}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->updateIfPresent(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V

    .line 606
    .line 607
    .line 608
    invoke-virtual {v14}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 609
    .line 610
    .line 611
    move-result-wide v9
    :try_end_263
    .catchall {:try_start_247 .. :try_end_263} :catchall_230

    .line 612
    monitor-exit v11

    .line 613
    :goto_264
    iget-object v7, v1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 614
    .line 615
    monitor-enter v7

    .line 616
    :try_start_267
    invoke-virtual {v7, v5, v9, v10, v6}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->deleteObsoleteAdvertisements(Ljava/lang/String;JLandroid/health/connect/device/DeviceDataAdvertisement;)V

    .line 617
    .line 618
    .line 619
    invoke-virtual {v6}, Landroid/health/connect/device/DeviceDataAdvertisement;->getDeviceDataTypeAdvertisements()Ljava/util/Set;

    .line 620
    .line 621
    .line 622
    move-result-object v6

    .line 623
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 624
    .line 625
    .line 626
    move-result-object v6

    .line 627
    :cond_272
    :goto_272
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 628
    .line 629
    .line 630
    move-result v11

    .line 631
    if-eqz v11, :cond_2bf

    .line 632
    .line 633
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 634
    .line 635
    .line 636
    move-result-object v11

    .line 637
    check-cast v11, Landroid/health/connect/device/DeviceDataTypeAdvertisement;

    .line 638
    .line 639
    iget-object v12, v7, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 640
    .line 641
    invoke-virtual {v11}, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->getDataType()Ljava/lang/Class;

    .line 642
    .line 643
    .line 644
    move-result-object v13

    .line 645
    invoke-virtual {v12, v13}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordType(Ljava/lang/Class;)I

    .line 646
    .line 647
    .line 648
    move-result v12

    .line 649
    new-instance v13, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 650
    .line 651
    invoke-direct {v13, v12, v9, v10, v5}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;-><init>(IJLjava/lang/String;)V

    .line 652
    .line 653
    .line 654
    new-instance v12, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;

    .line 655
    .line 656
    invoke-virtual {v11}, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->isAvailable()Z

    .line 657
    .line 658
    .line 659
    move-result v14

    .line 660
    invoke-virtual {v11}, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->isUserEnabled()Z

    .line 661
    .line 662
    .line 663
    move-result v15

    .line 664
    invoke-virtual {v11}, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->isVisibleByDefaultInMatchmaking()Z

    .line 665
    .line 666
    .line 667
    move-result v11

    .line 668
    invoke-direct {v12, v13, v14, v15, v11}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;-><init>(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;ZZZ)V

    .line 669
    .line 670
    .line 671
    invoke-virtual {v7}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getDdpMap()Ljava/util/concurrent/ConcurrentHashMap;

    .line 672
    .line 673
    .line 674
    move-result-object v11

    .line 675
    invoke-virtual {v11, v13}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 676
    .line 677
    .line 678
    move-result v11

    .line 679
    if-eqz v11, :cond_2bb

    .line 680
    .line 681
    invoke-virtual {v7}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getDdpMap()Ljava/util/concurrent/ConcurrentHashMap;

    .line 682
    .line 683
    .line 684
    move-result-object v11

    .line 685
    invoke-virtual {v11, v13}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 686
    .line 687
    .line 688
    move-result-object v11

    .line 689
    check-cast v11, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;

    .line 690
    .line 691
    invoke-virtual {v11, v12}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->equals(Ljava/lang/Object;)Z

    .line 692
    .line 693
    .line 694
    move-result v11

    .line 695
    if-nez v11, :cond_272

    .line 696
    .line 697
    goto :goto_2bb

    .line 698
    :catchall_2b9
    move-exception v0

    .line 699
    goto :goto_2ce

    .line 700
    :cond_2bb
    :goto_2bb
    invoke-virtual {v7, v12}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->insertOrUpdate(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;)V
    :try_end_2be
    .catchall {:try_start_267 .. :try_end_2be} :catchall_2b9

    .line 701
    .line 702
    .line 703
    goto :goto_272

    .line 704
    :cond_2bf
    monitor-exit v7

    .line 705
    iget-object v6, v1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataProviderMetadataHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;

    .line 706
    .line 707
    invoke-virtual {v6, v5}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->insertIfNotPresent(Ljava/lang/String;)V

    .line 708
    .line 709
    .line 710
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 711
    .line 712
    .line 713
    move-result-object v6

    .line 714
    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 715
    .line 716
    .line 717
    goto/16 :goto_199

    .line 718
    .line 719
    :goto_2ce
    :try_start_2ce
    monitor-exit v7
    :try_end_2cf
    .catchall {:try_start_2ce .. :try_end_2cf} :catchall_2b9

    .line 720
    throw v0

    .line 721
    :goto_2d0
    :try_start_2d0
    monitor-exit v11
    :try_end_2d1
    .catchall {:try_start_2d0 .. :try_end_2d1} :catchall_230

    .line 722
    throw v0

    .line 723
    :cond_2d2
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 724
    .line 725
    .line 726
    move-result-object v2

    .line 727
    :cond_2d6
    :goto_2d6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 728
    .line 729
    .line 730
    move-result v3

    .line 731
    if-eqz v3, :cond_30d

    .line 732
    .line 733
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 734
    .line 735
    .line 736
    move-result-object v3

    .line 737
    check-cast v3, Ljava/lang/Long;

    .line 738
    .line 739
    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 740
    .line 741
    .line 742
    move-result v6

    .line 743
    if-nez v6, :cond_2d6

    .line 744
    .line 745
    iget-object v6, v1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 746
    .line 747
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 748
    .line 749
    .line 750
    move-result-wide v9

    .line 751
    monitor-enter v6

    .line 752
    :try_start_2ef
    invoke-virtual {v6, v5, v9, v10}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getExistingAdvertisements(Ljava/lang/String;J)Ljava/util/List;

    .line 753
    .line 754
    .line 755
    move-result-object v3

    .line 756
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 757
    .line 758
    .line 759
    move-result-object v3

    .line 760
    :goto_2f7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 761
    .line 762
    .line 763
    move-result v7

    .line 764
    if-eqz v7, :cond_309

    .line 765
    .line 766
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 767
    .line 768
    .line 769
    move-result-object v7

    .line 770
    check-cast v7, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 771
    .line 772
    invoke-virtual {v6, v7}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->delete(Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;)V
    :try_end_306
    .catchall {:try_start_2ef .. :try_end_306} :catchall_307

    .line 773
    .line 774
    .line 775
    goto :goto_2f7

    .line 776
    :catchall_307
    move-exception v0

    .line 777
    goto :goto_30b

    .line 778
    :cond_309
    monitor-exit v6

    .line 779
    goto :goto_2d6

    .line 780
    :goto_30b
    :try_start_30b
    monitor-exit v6
    :try_end_30c
    .catchall {:try_start_30b .. :try_end_30c} :catchall_307

    .line 781
    throw v0

    .line 782
    :cond_30d
    invoke-static {v8, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndReturnResult(Landroid/health/connect/aidl/IEmptyResponseCallback;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 783
    .line 784
    .line 785
    :goto_310
    return-void

    .line 786
    :cond_311
    new-instance v0, Ljava/lang/SecurityException;

    .line 787
    .line 788
    const-string v1, "Caller is not permitted to provide device data"

    .line 789
    .line 790
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 791
    .line 792
    .line 793
    throw v0

    .line 794
    :cond_319
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 795
    .line 796
    const-string v1, "advertiseDeviceDataSources is not supported"

    .line 797
    .line 798
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 799
    .line 800
    .line 801
    throw v0

    .line 802
    nop

    .line 803
    :pswitch_data_322
    .packed-switch 0x0
        :pswitch_156
        :pswitch_13a
    .end packed-switch
.end method
