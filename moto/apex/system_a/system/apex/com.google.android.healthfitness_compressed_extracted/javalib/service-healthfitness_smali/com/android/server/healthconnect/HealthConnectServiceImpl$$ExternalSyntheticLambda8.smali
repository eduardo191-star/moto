.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;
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

.field public synthetic f$6:Z

.field public synthetic f$7:I

.field public synthetic f$8:Ljava/lang/String;

.field public synthetic f$9:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->$r8$classId:I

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
    .registers 31

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->$r8$classId:I

    .line 4
    .line 5
    const-string v2, "android.permission.health.WRITE_MEDICAL_DATA"

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    const/4 v6, 0x1

    .line 9
    const/4 v7, 0x2

    .line 10
    const/4 v8, 0x0

    .line 11
    packed-switch v1, :pswitch_data_41e

    .line 12
    .line 13
    .line 14
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 15
    .line 16
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$1:Landroid/os/UserHandle;

    .line 17
    .line 18
    iget v10, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$2:I

    .line 19
    .line 20
    iget-object v11, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$3:Landroid/content/AttributionSource;

    .line 21
    .line 22
    iget-boolean v12, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$6:Z

    .line 23
    .line 24
    iget-object v13, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$4:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v13, Landroid/health/connect/GetMedicalDataSourcesRequest;

    .line 27
    .line 28
    iget-object v14, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 29
    .line 30
    iget v15, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$7:I

    .line 31
    .line 32
    const-wide/16 v16, -0x1

    .line 33
    .line 34
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$8:Ljava/lang/String;

    .line 35
    .line 36
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$9:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v0, Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;

    .line 39
    .line 40
    invoke-virtual {v1, v9}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1, v10, v11}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 47
    .line 48
    .line 49
    if-eqz v12, :cond_7d

    .line 50
    .line 51
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 52
    .line 53
    invoke-virtual {v13}, Landroid/health/connect/GetMedicalDataSourcesRequest;->getPackageNames()Ljava/util/Set;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    .line 59
    .line 60
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    if-eqz v4, :cond_46

    .line 65
    .line 66
    invoke-static {v3, v3, v3}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getReadQueryForDataSourcesFilterOnIdsAndAppIdsAndResourceTypes(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    goto :goto_5d

    .line 71
    :cond_46
    iget-object v4, v1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 72
    .line 73
    invoke-interface {v2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    invoke-interface {v2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    invoke-virtual {v4, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoIds(Ljava/util/List;)Ljava/util/List;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    new-instance v4, Ljava/util/HashSet;

    .line 86
    .line 87
    invoke-direct {v4, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 88
    .line 89
    .line 90
    invoke-static {v3, v4, v3}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getReadQueryForDataSourcesFilterOnIdsAndAppIdsAndResourceTypes(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    :goto_5d
    iget-object v1, v1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 95
    .line 96
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 101
    .line 102
    .line 103
    move-result-object v1

    .line 104
    :try_start_67
    invoke-static {v1}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getMedicalDataSources(Landroid/database/Cursor;)Ljava/util/List;

    .line 105
    .line 106
    .line 107
    move-result-object v2
    :try_end_6b
    .catchall {:try_start_67 .. :try_end_6b} :catchall_70

    .line 108
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 109
    .line 110
    .line 111
    goto/16 :goto_11f

    .line 112
    .line 113
    :catchall_70
    move-exception v0

    .line 114
    move-object v2, v0

    .line 115
    if-eqz v1, :cond_7c

    .line 116
    .line 117
    :try_start_74
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_77
    .catchall {:try_start_74 .. :try_end_77} :catchall_78

    .line 118
    .line 119
    .line 120
    goto :goto_7c

    .line 121
    :catchall_78
    move-exception v0

    .line 122
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 123
    .line 124
    .line 125
    :cond_7c
    :goto_7c
    throw v2

    .line 126
    :cond_7d
    iget-object v3, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 127
    .line 128
    invoke-interface {v3, v10}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 129
    .line 130
    .line 131
    move-result v3

    .line 132
    invoke-virtual {v14, v3}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setCallerForegroundState(Z)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v1, v10, v7, v3, v14}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 136
    .line 137
    .line 138
    iget-object v5, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 139
    .line 140
    invoke-virtual {v5, v11}, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;->getGrantedMedicalPermissionsForPreflight(Landroid/content/AttributionSource;)Ljava/util/Set;

    .line 141
    .line 142
    .line 143
    move-result-object v5

    .line 144
    move-object v9, v5

    .line 145
    check-cast v9, Landroid/util/ArraySet;

    .line 146
    .line 147
    invoke-virtual {v9}, Landroid/util/ArraySet;->isEmpty()Z

    .line 148
    .line 149
    .line 150
    move-result v12

    .line 151
    if-nez v12, :cond_137

    .line 152
    .line 153
    if-nez v3, :cond_a2

    .line 154
    .line 155
    invoke-virtual {v1, v10, v15, v11}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->shouldEnforceSelfRead(IILandroid/content/AttributionSource;)Z

    .line 156
    .line 157
    .line 158
    move-result v3

    .line 159
    if-eqz v3, :cond_a2

    .line 160
    .line 161
    move v3, v6

    .line 162
    goto :goto_a3

    .line 163
    :cond_a2
    move v3, v8

    .line 164
    :goto_a3
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 165
    .line 166
    invoke-virtual {v13}, Landroid/health/connect/GetMedicalDataSourcesRequest;->getPackageNames()Ljava/util/Set;

    .line 167
    .line 168
    .line 169
    move-result-object v10

    .line 170
    invoke-static {v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getPopulatedMedicalResourceTypesWithReadPermissions(Ljava/util/Set;)Ljava/util/Set;

    .line 171
    .line 172
    .line 173
    move-result-object v5

    .line 174
    invoke-virtual {v9, v2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    move-result v2

    .line 178
    iget-object v9, v1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 179
    .line 180
    invoke-virtual {v9, v4}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 181
    .line 182
    .line 183
    move-result-wide v11

    .line 184
    cmp-long v13, v11, v16

    .line 185
    .line 186
    if-nez v13, :cond_c9

    .line 187
    .line 188
    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    .line 189
    .line 190
    .line 191
    move-result v13

    .line 192
    if-nez v13, :cond_c2

    .line 193
    .line 194
    goto :goto_c9

    .line 195
    :cond_c2
    const-string v0, "app has not written any data and does not have any read permission"

    .line 196
    .line 197
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 198
    .line 199
    .line 200
    goto/16 :goto_136

    .line 201
    .line 202
    :cond_c9
    :goto_c9
    invoke-interface {v10}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 203
    .line 204
    .line 205
    move-result-object v13

    .line 206
    invoke-interface {v13}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 207
    .line 208
    .line 209
    move-result-object v13

    .line 210
    invoke-virtual {v9, v13}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoIds(Ljava/util/List;)Ljava/util/List;

    .line 211
    .line 212
    .line 213
    move-result-object v9

    .line 214
    invoke-interface {v10}, Ljava/util/Set;->isEmpty()Z

    .line 215
    .line 216
    .line 217
    move-result v13

    .line 218
    if-nez v13, :cond_e3

    .line 219
    .line 220
    invoke-interface {v10, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 221
    .line 222
    .line 223
    move-result v10

    .line 224
    if-nez v10, :cond_e3

    .line 225
    .line 226
    move v10, v6

    .line 227
    goto :goto_e4

    .line 228
    :cond_e3
    move v10, v8

    .line 229
    :goto_e4
    const-string v13, "app doesn\'t have permission to read based on the given packages"

    .line 230
    .line 231
    if-eqz v3, :cond_ef

    .line 232
    .line 233
    if-nez v10, :cond_eb

    .line 234
    .line 235
    goto :goto_ef

    .line 236
    :cond_eb
    invoke-static {v13}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 237
    .line 238
    .line 239
    goto :goto_136

    .line 240
    :cond_ef
    :goto_ef
    if-nez v3, :cond_100

    .line 241
    .line 242
    if-eqz v2, :cond_100

    .line 243
    .line 244
    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    .line 245
    .line 246
    .line 247
    move-result v15

    .line 248
    if-eqz v15, :cond_100

    .line 249
    .line 250
    if-nez v10, :cond_fc

    .line 251
    .line 252
    goto :goto_100

    .line 253
    :cond_fc
    invoke-static {v13}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 254
    .line 255
    .line 256
    goto :goto_136

    .line 257
    :cond_100
    :goto_100
    iget-object v10, v1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 258
    .line 259
    new-instance v13, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;

    .line 260
    .line 261
    invoke-direct {v13, v8}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 262
    .line 263
    .line 264
    iput-object v1, v13, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 265
    .line 266
    iput-object v9, v13, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 267
    .line 268
    iput-object v5, v13, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$2:Ljava/util/Set;

    .line 269
    .line 270
    iput-wide v11, v13, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$3:J

    .line 271
    .line 272
    iput-boolean v2, v13, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$4:Z

    .line 273
    .line 274
    iput-boolean v3, v13, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$5:Z

    .line 275
    .line 276
    iput-object v4, v13, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$6:Ljava/lang/String;

    .line 277
    .line 278
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 279
    .line 280
    .line 281
    invoke-virtual {v10, v13}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;)Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    move-result-object v1

    .line 285
    move-object v2, v1

    .line 286
    check-cast v2, Ljava/util/List;

    .line 287
    .line 288
    :goto_11f
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 289
    .line 290
    .line 291
    move-result v1

    .line 292
    iput v1, v14, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 293
    .line 294
    :try_start_125
    invoke-interface {v0, v2}, Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;->onResult(Ljava/util/List;)V

    .line 295
    .line 296
    .line 297
    iput v6, v14, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I
    :try_end_12a
    .catch Landroid/os/RemoteException; {:try_start_125 .. :try_end_12a} :catch_12b

    .line 298
    .line 299
    goto :goto_136

    .line 300
    :catch_12b
    move-exception v0

    .line 301
    const-string v1, "HealthConnectService"

    .line 302
    .line 303
    const-string v2, "Remote call failed when returning GetMedicalDataSources response"

    .line 304
    .line 305
    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 306
    .line 307
    .line 308
    invoke-virtual {v14, v7}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setHealthDataServiceApiStatusError(I)V

    .line 309
    .line 310
    .line 311
    :goto_136
    return-void

    .line 312
    :cond_137
    new-instance v0, Ljava/lang/SecurityException;

    .line 313
    .line 314
    const-string v1, "Caller doesn\'t have permission to read or write medical data"

    .line 315
    .line 316
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 317
    .line 318
    .line 319
    throw v0

    .line 320
    :pswitch_13f
    const-wide/16 v16, -0x1

    .line 321
    .line 322
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 323
    .line 324
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$1:Landroid/os/UserHandle;

    .line 325
    .line 326
    iget v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$2:I

    .line 327
    .line 328
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$3:Landroid/content/AttributionSource;

    .line 329
    .line 330
    iget-boolean v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$6:Z

    .line 331
    .line 332
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 333
    .line 334
    iget-object v10, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$4:Ljava/lang/Object;

    .line 335
    .line 336
    move-object/from16 v21, v10

    .line 337
    .line 338
    check-cast v21, Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    .line 339
    .line 340
    iget v10, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$7:I

    .line 341
    .line 342
    iget-object v11, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$8:Ljava/lang/String;

    .line 343
    .line 344
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$9:Ljava/lang/Object;

    .line 345
    .line 346
    move-object v12, v0

    .line 347
    check-cast v12, Landroid/health/connect/aidl/IReadRecordsResponseCallback;

    .line 348
    .line 349
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 350
    .line 351
    .line 352
    invoke-virtual {v1, v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 353
    .line 354
    .line 355
    invoke-virtual {v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 356
    .line 357
    .line 358
    iget-object v0, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 359
    .line 360
    invoke-interface {v0, v3}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 361
    .line 362
    .line 363
    move-result v0

    .line 364
    if-nez v5, :cond_1b9

    .line 365
    .line 366
    invoke-virtual {v9, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setCallerForegroundState(Z)V

    .line 367
    .line 368
    .line 369
    invoke-virtual {v1, v3, v7, v0, v9}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 370
    .line 371
    .line 372
    iget-object v7, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 373
    .line 374
    invoke-virtual/range {v21 .. v21}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordType()I

    .line 375
    .line 376
    .line 377
    move-result v13

    .line 378
    invoke-virtual {v7, v13, v4}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceReadAccessAndGetEnforceSelfRead(ILandroid/content/AttributionSource;)Z

    .line 379
    .line 380
    .line 381
    move-result v7

    .line 382
    if-eqz v7, :cond_181

    .line 383
    .line 384
    move v7, v6

    .line 385
    goto :goto_189

    .line 386
    :cond_181
    if-nez v0, :cond_188

    .line 387
    .line 388
    invoke-virtual {v1, v3, v10, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->shouldEnforceSelfRead(IILandroid/content/AttributionSource;)Z

    .line 389
    .line 390
    .line 391
    move-result v7

    .line 392
    goto :goto_189

    .line 393
    :cond_188
    move v7, v8

    .line 394
    :goto_189
    invoke-virtual/range {v21 .. v21}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordIdFiltersParcel()Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 395
    .line 396
    .line 397
    move-result-object v13

    .line 398
    if-nez v13, :cond_1b6

    .line 399
    .line 400
    invoke-virtual/range {v21 .. v21}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPackageFilters()Ljava/util/List;

    .line 401
    .line 402
    .line 403
    move-result-object v13

    .line 404
    new-instance v14, Ljava/lang/StringBuilder;

    .line 405
    .line 406
    const-string v15, "recordType: "

    .line 407
    .line 408
    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 409
    .line 410
    .line 411
    iget-object v15, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 412
    .line 413
    invoke-virtual {v15}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 414
    .line 415
    .line 416
    move-result-object v15

    .line 417
    invoke-virtual/range {v21 .. v21}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordType()I

    .line 418
    .line 419
    .line 420
    move-result v18

    .line 421
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 422
    .line 423
    .line 424
    move-result-object v8

    .line 425
    invoke-interface {v15, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    .line 427
    .line 428
    move-result-object v8

    .line 429
    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 430
    .line 431
    .line 432
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 433
    .line 434
    .line 435
    move-result-object v8

    .line 436
    invoke-static {v13, v11, v7, v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->maybeEnforceOnlyCallingPackageDataRequested(Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;)V

    .line 437
    .line 438
    .line 439
    :cond_1b6
    move/from16 v28, v7

    .line 440
    .line 441
    goto :goto_1bb

    .line 442
    :cond_1b9
    const/16 v28, 0x0

    .line 443
    .line 444
    :goto_1bb
    iget-object v7, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 445
    .line 446
    invoke-virtual/range {v21 .. v21}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordType()I

    .line 447
    .line 448
    .line 449
    move-result v8

    .line 450
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 451
    .line 452
    .line 453
    move-result-object v8

    .line 454
    invoke-static {v8}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 455
    .line 456
    .line 457
    move-result-object v8

    .line 458
    invoke-virtual {v7, v8, v4}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->collectGrantedExtraReadPermissions(Ljava/util/Set;Landroid/content/AttributionSource;)Ljava/util/Set;

    .line 459
    .line 460
    .line 461
    move-result-object v22

    .line 462
    iget-object v7, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 463
    .line 464
    invoke-virtual/range {v21 .. v21}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordType()I

    .line 465
    .line 466
    .line 467
    move-result v8

    .line 468
    invoke-virtual {v7, v8}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 469
    .line 470
    .line 471
    move-result-object v7

    .line 472
    iget-object v7, v7, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 473
    .line 474
    if-eqz v5, :cond_1e2

    .line 475
    .line 476
    invoke-virtual {v7}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getGranularReadPermissions()Ljava/util/Set;

    .line 477
    .line 478
    .line 479
    move-result-object v4

    .line 480
    move-object/from16 v23, v4

    .line 481
    .line 482
    goto :goto_22f

    .line 483
    :cond_1e2
    invoke-virtual {v7}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getGranularReadPermissions()Ljava/util/Set;

    .line 484
    .line 485
    .line 486
    move-result-object v8

    .line 487
    invoke-interface {v8}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 488
    .line 489
    .line 490
    move-result-object v8

    .line 491
    new-instance v13, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;

    .line 492
    .line 493
    const/4 v14, 0x3

    .line 494
    invoke-direct {v13, v14}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;-><init>(I)V

    .line 495
    .line 496
    .line 497
    iput-object v1, v13, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 498
    .line 499
    iput-object v4, v13, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;->f$1:Landroid/content/AttributionSource;

    .line 500
    .line 501
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 502
    .line 503
    .line 504
    invoke-interface {v8, v13}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 505
    .line 506
    .line 507
    move-result-object v8

    .line 508
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 509
    .line 510
    .line 511
    move-result-object v13

    .line 512
    invoke-interface {v8, v13}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 513
    .line 514
    .line 515
    move-result-object v8

    .line 516
    check-cast v8, Ljava/util/Set;

    .line 517
    .line 518
    if-eqz v28, :cond_22d

    .line 519
    .line 520
    invoke-virtual {v7}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getAllGranularWritePermissionsForHelper()Ljava/util/Set;

    .line 521
    .line 522
    .line 523
    move-result-object v7

    .line 524
    invoke-interface {v7}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 525
    .line 526
    .line 527
    move-result-object v7

    .line 528
    new-instance v13, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;

    .line 529
    .line 530
    const/4 v14, 0x4

    .line 531
    invoke-direct {v13, v14}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;-><init>(I)V

    .line 532
    .line 533
    .line 534
    iput-object v1, v13, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 535
    .line 536
    iput-object v4, v13, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;->f$1:Landroid/content/AttributionSource;

    .line 537
    .line 538
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 539
    .line 540
    .line 541
    invoke-interface {v7, v13}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 542
    .line 543
    .line 544
    move-result-object v4

    .line 545
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 546
    .line 547
    .line 548
    move-result-object v7

    .line 549
    invoke-interface {v4, v7}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 550
    .line 551
    .line 552
    move-result-object v4

    .line 553
    check-cast v4, Ljava/util/Collection;

    .line 554
    .line 555
    invoke-interface {v8, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 556
    .line 557
    .line 558
    :cond_22d
    move-object/from16 v23, v8

    .line 559
    .line 560
    :goto_22f
    :try_start_22f
    invoke-virtual/range {v21 .. v21}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getStartTime()J

    .line 561
    .line 562
    .line 563
    move-result-wide v7

    .line 564
    if-nez v5, :cond_258

    .line 565
    .line 566
    const-string v4, "android.permission.health.READ_HEALTH_DATA_HISTORY"

    .line 567
    .line 568
    invoke-virtual {v1, v4, v3, v10}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 569
    .line 570
    .line 571
    move-result v3

    .line 572
    if-nez v3, :cond_258

    .line 573
    .line 574
    iget-object v3, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 575
    .line 576
    invoke-virtual {v3, v11, v2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getHealthDataStartDateAccessOrThrow(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/time/Instant;

    .line 577
    .line 578
    .line 579
    move-result-object v2

    .line 580
    invoke-virtual/range {v21 .. v21}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->usesLocalTimeFilter()Z

    .line 581
    .line 582
    .line 583
    move-result v3

    .line 584
    if-nez v3, :cond_254

    .line 585
    .line 586
    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    .line 587
    .line 588
    .line 589
    move-result-wide v3

    .line 590
    cmp-long v3, v3, v7

    .line 591
    .line 592
    if-lez v3, :cond_258

    .line 593
    .line 594
    goto :goto_254

    .line 595
    :catch_252
    move-exception v0

    .line 596
    goto :goto_2a7

    .line 597
    :cond_254
    :goto_254
    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    .line 598
    .line 599
    .line 600
    move-result-wide v7

    .line 601
    :cond_258
    move-wide/from16 v24, v7

    .line 602
    .line 603
    if-nez v5, :cond_261

    .line 604
    .line 605
    if-nez v28, :cond_261

    .line 606
    .line 607
    move/from16 v27, v6

    .line 608
    .line 609
    goto :goto_263

    .line 610
    :cond_261
    const/16 v27, 0x0

    .line 611
    .line 612
    :goto_263
    iget-object v2, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 613
    .line 614
    iget-object v3, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 615
    .line 616
    const/16 v29, 0x0

    .line 617
    .line 618
    move/from16 v26, v0

    .line 619
    .line 620
    move-object/from16 v18, v2

    .line 621
    .line 622
    move-object/from16 v19, v3

    .line 623
    .line 624
    move-object/from16 v20, v11

    .line 625
    .line 626
    invoke-virtual/range {v18 .. v29}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecords(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/util/Set;Ljava/util/Set;JZZZLjava/util/Map;)Landroid/util/Pair;

    .line 627
    .line 628
    .line 629
    move-result-object v0

    .line 630
    move-object/from16 v2, v20

    .line 631
    .line 632
    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 633
    .line 634
    check-cast v3, Ljava/util/List;

    .line 635
    .line 636
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 637
    .line 638
    check-cast v0, Landroid/health/connect/PageTokenWrapper;

    .line 639
    .line 640
    invoke-virtual {v0}, Landroid/health/connect/PageTokenWrapper;->encode()J

    .line 641
    .line 642
    .line 643
    move-result-wide v4

    .line 644
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 645
    .line 646
    .line 647
    move-result v0

    .line 648
    iput v0, v9, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 649
    .line 650
    new-instance v0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;

    .line 651
    .line 652
    new-instance v7, Landroid/health/connect/aidl/RecordsParcel;

    .line 653
    .line 654
    invoke-direct {v7, v3}, Landroid/health/connect/aidl/RecordsParcel;-><init>(Ljava/util/List;)V

    .line 655
    .line 656
    .line 657
    invoke-direct {v0, v7, v4, v5}, Landroid/health/connect/aidl/ReadRecordsResponseParcel;-><init>(Landroid/health/connect/aidl/RecordsParcel;J)V

    .line 658
    .line 659
    .line 660
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getMaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 661
    .line 662
    .line 663
    move-result-object v4

    .line 664
    invoke-virtual {v0, v4}, Landroid/health/connect/aidl/ReadRecordsResponseParcel;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/ReadRecordsResponseParcel;

    .line 665
    .line 666
    .line 667
    move-result-object v0

    .line 668
    invoke-interface {v12, v0}, Landroid/health/connect/aidl/IReadRecordsResponseCallback;->onResult(Landroid/health/connect/aidl/ReadRecordsResponseParcel;)V

    .line 669
    .line 670
    .line 671
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->logRecordTypeSpecificReadMetrics(Ljava/lang/String;Ljava/util/List;)V

    .line 672
    .line 673
    .line 674
    invoke-virtual {v9, v3}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setDataTypesFromRecordInternals(Ljava/util/List;)V

    .line 675
    .line 676
    .line 677
    iput v6, v9, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I
    :try_end_2a6
    .catch Ljava/lang/TypeNotPresentException; {:try_start_22f .. :try_end_2a6} :catch_252

    .line 678
    .line 679
    goto :goto_2c9

    .line 680
    :goto_2a7
    const-string v1, "package_name"

    .line 681
    .line 682
    invoke-virtual {v0}, Ljava/lang/TypeNotPresentException;->typeName()Ljava/lang/String;

    .line 683
    .line 684
    .line 685
    move-result-object v2

    .line 686
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 687
    .line 688
    .line 689
    move-result v1

    .line 690
    if-eqz v1, :cond_2ca

    .line 691
    .line 692
    new-instance v0, Landroid/health/connect/aidl/ReadRecordsResponseParcel;

    .line 693
    .line 694
    new-instance v1, Landroid/health/connect/aidl/RecordsParcel;

    .line 695
    .line 696
    new-instance v2, Ljava/util/ArrayList;

    .line 697
    .line 698
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 699
    .line 700
    .line 701
    invoke-direct {v1, v2}, Landroid/health/connect/aidl/RecordsParcel;-><init>(Ljava/util/List;)V

    .line 702
    .line 703
    .line 704
    move-wide/from16 v2, v16

    .line 705
    .line 706
    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/aidl/ReadRecordsResponseParcel;-><init>(Landroid/health/connect/aidl/RecordsParcel;J)V

    .line 707
    .line 708
    .line 709
    invoke-interface {v12, v0}, Landroid/health/connect/aidl/IReadRecordsResponseCallback;->onResult(Landroid/health/connect/aidl/ReadRecordsResponseParcel;)V

    .line 710
    .line 711
    .line 712
    iput v6, v9, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 713
    .line 714
    :goto_2c9
    return-void

    .line 715
    :cond_2ca
    invoke-virtual {v9, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setHealthDataServiceApiStatusError(I)V

    .line 716
    .line 717
    .line 718
    throw v0

    .line 719
    :pswitch_2ce
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 720
    .line 721
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$1:Landroid/os/UserHandle;

    .line 722
    .line 723
    iget v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$2:I

    .line 724
    .line 725
    iget-object v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$3:Landroid/content/AttributionSource;

    .line 726
    .line 727
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$4:Ljava/lang/Object;

    .line 728
    .line 729
    check-cast v9, Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;

    .line 730
    .line 731
    iget-object v10, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 732
    .line 733
    iget-boolean v11, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$6:Z

    .line 734
    .line 735
    iget v12, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$7:I

    .line 736
    .line 737
    iget-object v13, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$8:Ljava/lang/String;

    .line 738
    .line 739
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$9:Ljava/lang/Object;

    .line 740
    .line 741
    check-cast v0, Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;

    .line 742
    .line 743
    iget-object v14, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 744
    .line 745
    iget-object v15, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 746
    .line 747
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 748
    .line 749
    .line 750
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 751
    .line 752
    .line 753
    move-result-object v15

    .line 754
    iget-object v14, v14, Lcom/android/server/healthconnect/common/preferences/PreferencesManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 755
    .line 756
    invoke-virtual {v15}, Ljava/time/Instant;->toEpochMilli()J

    .line 757
    .line 758
    .line 759
    move-result-wide v20

    .line 760
    invoke-static/range {v20 .. v21}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 761
    .line 762
    .line 763
    move-result-object v15

    .line 764
    const-string v6, "phr_last_read_medical_resources_api"

    .line 765
    .line 766
    invoke-virtual {v14, v6, v15}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 767
    .line 768
    .line 769
    invoke-virtual {v1, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 770
    .line 771
    .line 772
    invoke-virtual {v1, v5, v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 773
    .line 774
    .line 775
    invoke-virtual {v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 776
    .line 777
    .line 778
    sget-object v4, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->EMPTY_PAGE_TOKEN:Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 779
    .line 780
    invoke-virtual {v9}, Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;->getPageToken()Ljava/lang/String;

    .line 781
    .line 782
    .line 783
    move-result-object v4

    .line 784
    if-nez v4, :cond_332

    .line 785
    .line 786
    new-instance v4, Landroid/health/connect/ReadMedicalResourcesInitialRequest$Builder;

    .line 787
    .line 788
    invoke-virtual {v9}, Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;->getMedicalResourceType()I

    .line 789
    .line 790
    .line 791
    move-result v6

    .line 792
    invoke-direct {v4, v6}, Landroid/health/connect/ReadMedicalResourcesInitialRequest$Builder;-><init>(I)V

    .line 793
    .line 794
    .line 795
    invoke-virtual {v9}, Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;->getDataSourceIds()Ljava/util/Set;

    .line 796
    .line 797
    .line 798
    move-result-object v6

    .line 799
    invoke-virtual {v4, v6}, Landroid/health/connect/ReadMedicalResourcesInitialRequest$Builder;->addDataSourceIds(Ljava/util/Set;)Landroid/health/connect/ReadMedicalResourcesInitialRequest$Builder;

    .line 800
    .line 801
    .line 802
    move-result-object v4

    .line 803
    invoke-virtual {v4}, Landroid/health/connect/ReadMedicalResourcesInitialRequest$Builder;->build()Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 804
    .line 805
    .line 806
    move-result-object v4

    .line 807
    new-instance v6, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 808
    .line 809
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 810
    .line 811
    .line 812
    const-wide/16 v14, -0x1

    .line 813
    .line 814
    iput-wide v14, v6, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mLastRowId:J

    .line 815
    .line 816
    iput-object v4, v6, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 817
    .line 818
    goto :goto_33a

    .line 819
    :cond_332
    invoke-virtual {v9}, Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;->getPageToken()Ljava/lang/String;

    .line 820
    .line 821
    .line 822
    move-result-object v4

    .line 823
    invoke-static {v4}, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->from(Ljava/lang/String;)Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 824
    .line 825
    .line 826
    move-result-object v6

    .line 827
    :goto_33a
    iget-object v4, v6, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 828
    .line 829
    if-eqz v4, :cond_418

    .line 830
    .line 831
    invoke-virtual {v4}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getMedicalResourceType()I

    .line 832
    .line 833
    .line 834
    move-result v4

    .line 835
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 836
    .line 837
    .line 838
    move-result-object v4

    .line 839
    invoke-static {v4}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 840
    .line 841
    .line 842
    move-result-object v4

    .line 843
    new-instance v14, Ljava/util/HashSet;

    .line 844
    .line 845
    invoke-direct {v14, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 846
    .line 847
    .line 848
    iput-object v14, v10, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mMedicalResourceTypes:Ljava/util/Set;

    .line 849
    .line 850
    if-eqz v11, :cond_379

    .line 851
    .line 852
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 853
    .line 854
    invoke-virtual {v9}, Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;->getPageSize()I

    .line 855
    .line 856
    .line 857
    move-result v2

    .line 858
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 859
    .line 860
    .line 861
    invoke-static {v6, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getReadTableRequestUsingRequestFilters(Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;I)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 862
    .line 863
    .line 864
    move-result-object v3

    .line 865
    iget-object v1, v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 866
    .line 867
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 868
    .line 869
    .line 870
    move-result-object v1

    .line 871
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 872
    .line 873
    .line 874
    :try_start_369
    invoke-static {v1, v3, v6, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResources(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;I)Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;

    .line 875
    .line 876
    .line 877
    move-result-object v2

    .line 878
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_370
    .catchall {:try_start_369 .. :try_end_370} :catchall_374

    .line 879
    .line 880
    .line 881
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 882
    .line 883
    .line 884
    goto :goto_3d8

    .line 885
    :catchall_374
    move-exception v0

    .line 886
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 887
    .line 888
    .line 889
    throw v0

    .line 890
    :cond_379
    iget-object v4, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 891
    .line 892
    invoke-interface {v4, v5}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 893
    .line 894
    .line 895
    move-result v4

    .line 896
    invoke-virtual {v10, v4}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setCallerForegroundState(Z)V

    .line 897
    .line 898
    .line 899
    invoke-virtual {v1, v5, v7, v4, v10}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 900
    .line 901
    .line 902
    iget-object v7, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 903
    .line 904
    iget-object v11, v6, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 905
    .line 906
    invoke-virtual {v11}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getMedicalResourceType()I

    .line 907
    .line 908
    .line 909
    move-result v11

    .line 910
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 911
    .line 912
    .line 913
    invoke-static {v11}, Landroid/health/connect/internal/datatypes/utils/MedicalResourceTypePermissionMapper;->getMedicalReadPermission(I)Ljava/lang/String;

    .line 914
    .line 915
    .line 916
    move-result-object v11

    .line 917
    iget-object v14, v7, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 918
    .line 919
    invoke-virtual {v14, v11, v8, v3}, Landroid/permission/PermissionManager;->checkPermissionForDataDelivery(Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;)I

    .line 920
    .line 921
    .line 922
    move-result v14

    .line 923
    if-nez v14, :cond_3a5

    .line 924
    .line 925
    if-nez v4, :cond_3a3

    .line 926
    .line 927
    invoke-virtual {v1, v5, v12, v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->shouldEnforceSelfRead(IILandroid/content/AttributionSource;)Z

    .line 928
    .line 929
    .line 930
    move-result v8

    .line 931
    goto :goto_3ae

    .line 932
    :cond_3a3
    const/4 v8, 0x0

    .line 933
    goto :goto_3ae

    .line 934
    :cond_3a5
    iget-object v4, v7, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 935
    .line 936
    invoke-virtual {v4, v2, v8, v3}, Landroid/permission/PermissionManager;->checkPermissionForDataDelivery(Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;)I

    .line 937
    .line 938
    .line 939
    move-result v2

    .line 940
    if-nez v2, :cond_3f8

    .line 941
    .line 942
    const/4 v8, 0x1

    .line 943
    :goto_3ae
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 944
    .line 945
    invoke-virtual {v9}, Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;->getPageSize()I

    .line 946
    .line 947
    .line 948
    move-result v2

    .line 949
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 950
    .line 951
    .line 952
    iget-object v3, v6, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 953
    .line 954
    if-eqz v3, :cond_3f2

    .line 955
    .line 956
    iget-object v4, v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 957
    .line 958
    new-instance v5, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;

    .line 959
    .line 960
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 961
    .line 962
    .line 963
    iput-object v1, v5, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 964
    .line 965
    iput-object v6, v5, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$1:Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 966
    .line 967
    iput v2, v5, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$2:I

    .line 968
    .line 969
    iput-object v13, v5, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    .line 970
    .line 971
    iput-boolean v8, v5, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$4:Z

    .line 972
    .line 973
    iput-object v3, v5, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$5:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 974
    .line 975
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 976
    .line 977
    .line 978
    invoke-virtual {v4, v5}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;)Ljava/lang/Object;

    .line 979
    .line 980
    .line 981
    move-result-object v1

    .line 982
    move-object v2, v1

    .line 983
    check-cast v2, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;

    .line 984
    .line 985
    :goto_3d8
    iget-object v1, v2, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mMedicalResources:Ljava/util/List;

    .line 986
    .line 987
    check-cast v1, Ljava/util/ArrayList;

    .line 988
    .line 989
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 990
    .line 991
    .line 992
    move-result v3

    .line 993
    iput v3, v10, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 994
    .line 995
    new-instance v3, Landroid/health/connect/ReadMedicalResourcesResponse;

    .line 996
    .line 997
    iget-object v4, v2, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mPageToken:Ljava/lang/String;

    .line 998
    .line 999
    iget v2, v2, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mRemainingCount:I

    .line 1000
    .line 1001
    invoke-direct {v3, v1, v4, v2}, Landroid/health/connect/ReadMedicalResourcesResponse;-><init>(Ljava/util/List;Ljava/lang/String;I)V

    .line 1002
    .line 1003
    .line 1004
    invoke-interface {v0, v3}, Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;->onResult(Landroid/health/connect/ReadMedicalResourcesResponse;)V

    .line 1005
    .line 1006
    .line 1007
    const/4 v1, 0x1

    .line 1008
    iput v1, v10, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 1009
    .line 1010
    goto :goto_41d

    .line 1011
    :cond_3f2
    const-string v0, "The pageTokenWrapper\'s request can not be null."

    .line 1012
    .line 1013
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1014
    .line 1015
    .line 1016
    goto :goto_41d

    .line 1017
    :cond_3f8
    new-instance v0, Ljava/lang/SecurityException;

    .line 1018
    .line 1019
    invoke-virtual {v8}, Landroid/content/AttributionSource;->getUid()I

    .line 1020
    .line 1021
    .line 1022
    move-result v1

    .line 1023
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1024
    .line 1025
    const-string v3, "Calling uid "

    .line 1026
    .line 1027
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1028
    .line 1029
    .line 1030
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1031
    .line 1032
    .line 1033
    const-string v1, " does not have "

    .line 1034
    .line 1035
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1036
    .line 1037
    .line 1038
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1039
    .line 1040
    .line 1041
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1042
    .line 1043
    .line 1044
    move-result-object v1

    .line 1045
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 1046
    .line 1047
    .line 1048
    throw v0

    .line 1049
    :cond_418
    const-string v0, "The request can not be null."

    .line 1050
    .line 1051
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 1052
    .line 1053
    .line 1054
    :goto_41d
    return-void

    .line 1055
    :pswitch_data_41e
    .packed-switch 0x0
        :pswitch_2ce
        :pswitch_13f
    .end packed-switch
.end method
