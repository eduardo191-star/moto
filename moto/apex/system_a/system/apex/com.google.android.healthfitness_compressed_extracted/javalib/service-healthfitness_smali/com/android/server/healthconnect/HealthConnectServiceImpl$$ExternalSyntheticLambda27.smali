.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:I

.field public synthetic f$3:I

.field public synthetic f$4:Ljava/lang/Object;

.field public synthetic f$5:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->$r8$classId:I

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
    .registers 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->$r8$classId:I

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    const/4 v3, 0x0

    .line 7
    const/4 v4, 0x0

    .line 8
    const/4 v5, 0x1

    .line 9
    packed-switch v1, :pswitch_data_634

    .line 10
    .line 11
    .line 12
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 13
    .line 14
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 15
    .line 16
    iget v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 17
    .line 18
    iget v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 19
    .line 20
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v7, Landroid/health/connect/aidl/ActivityDatesRequestParcel;

    .line 23
    .line 24
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v0, Landroid/health/connect/aidl/IActivityDatesResponseCallback;

    .line 27
    .line 28
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 29
    .line 30
    .line 31
    iget-object v2, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 32
    .line 33
    const-string v8, "android.permission.MANAGE_HEALTH_DATA"

    .line 34
    .line 35
    invoke-virtual {v2, v8, v4, v6, v3}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 39
    .line 40
    .line 41
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    .line 42
    .line 43
    invoke-virtual {v7}, Landroid/health/connect/aidl/ActivityDatesRequestParcel;->getRecordTypes()Ljava/util/List;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    new-instance v4, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda0;

    .line 62
    .line 63
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 64
    .line 65
    .line 66
    iput-object v3, v4, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda0;->f$0:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 67
    .line 68
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 69
    .line 70
    .line 71
    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 76
    .line 77
    .line 78
    move-result-object v3

    .line 79
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v2

    .line 83
    check-cast v2, Ljava/util/List;

    .line 84
    .line 85
    new-instance v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 86
    .line 87
    const-string v4, "activity_date_table"

    .line 88
    .line 89
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    new-instance v4, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 93
    .line 94
    sget-object v6, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 95
    .line 96
    invoke-direct {v4, v6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 97
    .line 98
    .line 99
    const-string v6, "record_type_id"

    .line 100
    .line 101
    invoke-virtual {v4, v6, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInIntsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 102
    .line 103
    .line 104
    iput-object v4, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 105
    .line 106
    const-string v2, "epoch_days"

    .line 107
    .line 108
    invoke-static {v2}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 109
    .line 110
    .line 111
    move-result-object v4

    .line 112
    iput-object v4, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 113
    .line 114
    iput-boolean v5, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 115
    .line 116
    iget-object v1, v1, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 117
    .line 118
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 119
    .line 120
    .line 121
    move-result-object v1

    .line 122
    :try_start_79
    new-instance v3, Ljava/util/ArrayList;

    .line 123
    .line 124
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 125
    .line 126
    .line 127
    :goto_7e
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    .line 128
    .line 129
    .line 130
    move-result v4

    .line 131
    if-eqz v4, :cond_97

    .line 132
    .line 133
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 134
    .line 135
    .line 136
    move-result v4

    .line 137
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 138
    .line 139
    .line 140
    move-result-wide v4

    .line 141
    invoke-static {v4, v5}, Ljava/time/LocalDate;->ofEpochDay(J)Ljava/time/LocalDate;

    .line 142
    .line 143
    .line 144
    move-result-object v4

    .line 145
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_93
    .catchall {:try_start_79 .. :try_end_93} :catchall_94

    .line 146
    .line 147
    .line 148
    goto :goto_7e

    .line 149
    :catchall_94
    move-exception v0

    .line 150
    move-object v2, v0

    .line 151
    goto :goto_a3

    .line 152
    :cond_97
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 153
    .line 154
    .line 155
    new-instance v1, Landroid/health/connect/aidl/ActivityDatesResponseParcel;

    .line 156
    .line 157
    invoke-direct {v1, v3}, Landroid/health/connect/aidl/ActivityDatesResponseParcel;-><init>(Ljava/util/List;)V

    .line 158
    .line 159
    .line 160
    invoke-interface {v0, v1}, Landroid/health/connect/aidl/IActivityDatesResponseCallback;->onResult(Landroid/health/connect/aidl/ActivityDatesResponseParcel;)V

    .line 161
    .line 162
    .line 163
    return-void

    .line 164
    :goto_a3
    if-eqz v1, :cond_ad

    .line 165
    .line 166
    :try_start_a5
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_a8
    .catchall {:try_start_a5 .. :try_end_a8} :catchall_a9

    .line 167
    .line 168
    .line 169
    goto :goto_ad

    .line 170
    :catchall_a9
    move-exception v0

    .line 171
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 172
    .line 173
    .line 174
    :cond_ad
    :goto_ad
    throw v2

    .line 175
    :pswitch_ae
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 176
    .line 177
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 178
    .line 179
    iget v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 180
    .line 181
    iget v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 182
    .line 183
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 184
    .line 185
    check-cast v6, Landroid/health/connect/backuprestore/BackupMetadata;

    .line 186
    .line 187
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 188
    .line 189
    check-cast v0, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 190
    .line 191
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isCloudBackupRestoreEnabled()Z

    .line 192
    .line 193
    .line 194
    move-result v7

    .line 195
    if-eqz v7, :cond_18f

    .line 196
    .line 197
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 198
    .line 199
    .line 200
    iget-object v2, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 201
    .line 202
    const-string v7, "android.permission.RESTORE_HEALTH_CONNECT_DATA_AND_SETTINGS"

    .line 203
    .line 204
    const-string v8, "Caller does not have permission to call restoreSettings."

    .line 205
    .line 206
    invoke-virtual {v2, v7, v4, v5, v8}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 207
    .line 208
    .line 209
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mCloudRestoreManager:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    .line 210
    .line 211
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 212
    .line 213
    .line 214
    const-string v2, "CloudRestoreManager"

    .line 215
    .line 216
    const-string v4, "Restoring user settings."

    .line 217
    .line 218
    invoke-static {v2, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    .line 220
    .line 221
    invoke-virtual {v6}, Landroid/health/connect/backuprestore/BackupMetadata;->getData()[B

    .line 222
    .line 223
    .line 224
    move-result-object v2

    .line 225
    :try_start_e0
    invoke-static {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->parseFrom([B)Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 226
    .line 227
    .line 228
    move-result-object v2
    :try_end_e4
    .catch Ljava/lang/Exception; {:try_start_e0 .. :try_end_e4} :catch_182

    .line 229
    iget-object v1, v1, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mCloudBackupSettingsHelper:Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;

    .line 230
    .line 231
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 232
    .line 233
    .line 234
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->getAppInfoMap()Ljava/util/Map;

    .line 235
    .line 236
    .line 237
    move-result-object v4

    .line 238
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 239
    .line 240
    .line 241
    move-result-object v4

    .line 242
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 243
    .line 244
    .line 245
    move-result-object v4

    .line 246
    :goto_f5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 247
    .line 248
    .line 249
    move-result v5

    .line 250
    if-eqz v5, :cond_166

    .line 251
    .line 252
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    move-result-object v5

    .line 256
    check-cast v5, Ljava/util/Map$Entry;

    .line 257
    .line 258
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 259
    .line 260
    .line 261
    move-result-object v6

    .line 262
    check-cast v6, Ljava/lang/String;

    .line 263
    .line 264
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    move-result-object v5

    .line 268
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo;

    .line 269
    .line 270
    invoke-virtual {v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo;->hasAppName()Z

    .line 271
    .line 272
    .line 273
    move-result v7

    .line 274
    if-eqz v7, :cond_119

    .line 275
    .line 276
    invoke-virtual {v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo;->getAppName()Ljava/lang/String;

    .line 277
    .line 278
    .line 279
    move-result-object v5

    .line 280
    move-object v11, v5

    .line 281
    goto :goto_11a

    .line 282
    :cond_119
    move-object v11, v3

    .line 283
    :goto_11a
    iget-object v5, v1, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 284
    .line 285
    invoke-virtual {v5}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 286
    .line 287
    .line 288
    move-result-object v7

    .line 289
    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    .line 291
    .line 292
    move-result-object v7

    .line 293
    check-cast v7, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 294
    .line 295
    if-nez v7, :cond_12c

    .line 296
    .line 297
    invoke-virtual {v5, v6, v11}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->addAppInfoIfNoAppInfoEntryExists(Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    .line 299
    .line 300
    goto :goto_f5

    .line 301
    :cond_12c
    :try_start_12c
    iget-object v8, v5, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 302
    .line 303
    invoke-virtual {v8}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 304
    .line 305
    .line 306
    move-result-object v8

    .line 307
    const-wide/16 v9, 0x0

    .line 308
    .line 309
    invoke-static {v9, v10}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    .line 310
    .line 311
    .line 312
    move-result-object v9

    .line 313
    invoke-virtual {v8, v6, v9}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Landroid/content/pm/ApplicationInfo;
    :try_end_13b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_12c .. :try_end_13b} :catch_13c

    .line 314
    .line 315
    .line 316
    goto :goto_f5

    .line 317
    :catch_13c
    move-object v8, v7

    .line 318
    new-instance v7, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 319
    .line 320
    move-object v10, v8

    .line 321
    invoke-virtual {v10}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getId()J

    .line 322
    .line 323
    .line 324
    move-result-wide v8

    .line 325
    move-object v12, v10

    .line 326
    invoke-virtual {v12}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getPackageName()Ljava/lang/String;

    .line 327
    .line 328
    .line 329
    move-result-object v10

    .line 330
    move-object v13, v12

    .line 331
    invoke-virtual {v13}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getIcon()[B

    .line 332
    .line 333
    .line 334
    move-result-object v12

    .line 335
    move-object v14, v13

    .line 336
    invoke-virtual {v14}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 337
    .line 338
    .line 339
    move-result-object v13

    .line 340
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 341
    .line 342
    .line 343
    move-result v15

    .line 344
    if-eqz v15, :cond_15e

    .line 345
    .line 346
    invoke-virtual {v14}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getDeviceInfoId()Ljava/lang/Long;

    .line 347
    .line 348
    .line 349
    move-result-object v14

    .line 350
    goto :goto_15f

    .line 351
    :cond_15e
    move-object v14, v3

    .line 352
    :goto_15f
    invoke-direct/range {v7 .. v14}, Landroid/health/connect/internal/datatypes/AppInfoInternal;-><init>(JLjava/lang/String;Ljava/lang/String;[BLjava/util/Set;Ljava/lang/Long;)V

    .line 353
    .line 354
    .line 355
    invoke-virtual {v5, v6, v7}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->updateIfPresent(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V

    .line 356
    .line 357
    .line 358
    goto :goto_f5

    .line 359
    :cond_166
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->getPriorityListMap()Ljava/util/Map;

    .line 360
    .line 361
    .line 362
    move-result-object v3

    .line 363
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;->mergePriorityLists(Ljava/util/Map;)V

    .line 364
    .line 365
    .line 366
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->hasAutoDeleteFrequencyInDays()Z

    .line 367
    .line 368
    .line 369
    move-result v3

    .line 370
    if-eqz v3, :cond_17e

    .line 371
    .line 372
    iget-object v1, v1, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 373
    .line 374
    const-string v3, "auto_delete_duration_records_key"

    .line 375
    .line 376
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->getAutoDeleteFrequencyInDays()Ljava/lang/String;

    .line 377
    .line 378
    .line 379
    move-result-object v2

    .line 380
    invoke-virtual {v1, v3, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    .line 382
    .line 383
    :cond_17e
    invoke-interface {v0}, Landroid/health/connect/aidl/IEmptyResponseCallback;->onResult()V

    .line 384
    .line 385
    .line 386
    return-void

    .line 387
    :catch_182
    move-exception v0

    .line 388
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 389
    .line 390
    const-string v2, "Unable to parse BackupSettings object back intoSettings Record. Details: "

    .line 391
    .line 392
    invoke-virtual {v0}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    .line 393
    .line 394
    .line 395
    move-result-object v0

    .line 396
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 397
    .line 398
    .line 399
    throw v1

    .line 400
    :cond_18f
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 401
    .line 402
    const-string v1, "restoreSettings is not supported."

    .line 403
    .line 404
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 405
    .line 406
    .line 407
    throw v0

    .line 408
    :pswitch_197
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 409
    .line 410
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 411
    .line 412
    iget v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 413
    .line 414
    iget v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 415
    .line 416
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 417
    .line 418
    check-cast v7, Landroid/health/connect/aidl/IGetChangesForBackupResponseCallback;

    .line 419
    .line 420
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 421
    .line 422
    check-cast v0, Ljava/lang/String;

    .line 423
    .line 424
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isCloudBackupRestoreEnabled()Z

    .line 425
    .line 426
    .line 427
    move-result v8

    .line 428
    if-eqz v8, :cond_208

    .line 429
    .line 430
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 431
    .line 432
    .line 433
    iget-object v2, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 434
    .line 435
    const-string v8, "android.permission.BACKUP_HEALTH_CONNECT_DATA_AND_SETTINGS"

    .line 436
    .line 437
    const-string v9, "Caller does not have permission to call getChangesForBackup."

    .line 438
    .line 439
    invoke-virtual {v2, v8, v5, v6, v9}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 440
    .line 441
    .line 442
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mCloudBackupManager:Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;

    .line 443
    .line 444
    const-string v2, "CloudBackupManager"

    .line 445
    .line 446
    iget-object v5, v1, Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;->mDatabaseHelper:Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;

    .line 447
    .line 448
    if-nez v0, :cond_1cf

    .line 449
    .line 450
    :try_start_1c1
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 451
    .line 452
    .line 453
    sget-object v0, Landroid/health/connect/PageTokenWrapper;->EMPTY_PAGE_TOKEN:Landroid/health/connect/PageTokenWrapper;

    .line 454
    .line 455
    invoke-virtual {v0}, Landroid/health/connect/PageTokenWrapper;->encode()J

    .line 456
    .line 457
    .line 458
    move-result-wide v0

    .line 459
    invoke-virtual {v5, v4, v0, v1, v3}, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->getChangesAndTokenFromDataTables(IJLjava/lang/String;)Landroid/health/connect/backuprestore/GetChangesForBackupResponse;

    .line 460
    .line 461
    .line 462
    move-result-object v0

    .line 463
    goto :goto_1f0

    .line 464
    :cond_1cf
    iget-object v1, v1, Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 465
    .line 466
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper;->getBackupChangeToken(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;)Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper$BackupChangeToken;

    .line 467
    .line 468
    .line 469
    move-result-object v0

    .line 470
    iget-object v1, v0, Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper$BackupChangeToken;->mChangeLogsRequestToken:Ljava/lang/String;

    .line 471
    .line 472
    invoke-virtual {v5, v1}, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->isChangeLogsTokenValid(Ljava/lang/String;)Z

    .line 473
    .line 474
    .line 475
    move-result v3

    .line 476
    if-eqz v3, :cond_1f4

    .line 477
    .line 478
    iget v3, v0, Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper$BackupChangeToken;->mRecordType:I

    .line 479
    .line 480
    if-eqz v3, :cond_1ec

    .line 481
    .line 482
    iget-wide v8, v0, Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper$BackupChangeToken;->mDataTablePageToken:J

    .line 483
    .line 484
    invoke-virtual {v5, v3, v8, v9, v1}, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->getChangesAndTokenFromDataTables(IJLjava/lang/String;)Landroid/health/connect/backuprestore/GetChangesForBackupResponse;

    .line 485
    .line 486
    .line 487
    move-result-object v0

    .line 488
    goto :goto_1f0

    .line 489
    :catch_1e8
    move-exception v0

    .line 490
    goto :goto_1fc

    .line 491
    :catch_1ea
    move-exception v0

    .line 492
    goto :goto_202

    .line 493
    :cond_1ec
    invoke-virtual {v5, v1}, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->getIncrementalChanges(Ljava/lang/String;)Landroid/health/connect/backuprestore/GetChangesForBackupResponse;

    .line 494
    .line 495
    .line 496
    move-result-object v0
    :try_end_1f0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1c1 .. :try_end_1f0} :catch_1ea
    .catch Ljava/lang/IllegalStateException; {:try_start_1c1 .. :try_end_1f0} :catch_1e8

    .line 497
    :goto_1f0
    invoke-interface {v7, v0}, Landroid/health/connect/aidl/IGetChangesForBackupResponseCallback;->onResult(Landroid/health/connect/backuprestore/GetChangesForBackupResponse;)V

    .line 498
    .line 499
    .line 500
    return-void

    .line 501
    :cond_1f4
    :try_start_1f4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 502
    .line 503
    const-string v1, "Change token invalid"

    .line 504
    .line 505
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 506
    .line 507
    .line 508
    throw v0
    :try_end_1fc
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1f4 .. :try_end_1fc} :catch_1ea
    .catch Ljava/lang/IllegalStateException; {:try_start_1f4 .. :try_end_1fc} :catch_1e8

    .line 509
    :goto_1fc
    const-string v1, "Missing uuid for record"

    .line 510
    .line 511
    invoke-static {v2, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 512
    .line 513
    .line 514
    throw v0

    .line 515
    :goto_202
    const-string v1, "Failed to read or write to database"

    .line 516
    .line 517
    invoke-static {v2, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 518
    .line 519
    .line 520
    throw v0

    .line 521
    :cond_208
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 522
    .line 523
    const-string v1, "getChangesForBackup is not supported."

    .line 524
    .line 525
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 526
    .line 527
    .line 528
    throw v0

    .line 529
    :pswitch_210
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 530
    .line 531
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 532
    .line 533
    iget v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 534
    .line 535
    iget v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 536
    .line 537
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 538
    .line 539
    move-object v6, v1

    .line 540
    check-cast v6, Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;

    .line 541
    .line 542
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 543
    .line 544
    move-object v7, v0

    .line 545
    check-cast v7, Landroid/content/AttributionSource;

    .line 546
    .line 547
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$getDeviceDataSourceInfos$32(Landroid/os/UserHandle;IILandroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;Landroid/content/AttributionSource;)V

    .line 548
    .line 549
    .line 550
    return-void

    .line 551
    :pswitch_226
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 552
    .line 553
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 554
    .line 555
    iget v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 556
    .line 557
    iget v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 558
    .line 559
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 560
    .line 561
    check-cast v9, Ljava/util/List;

    .line 562
    .line 563
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 564
    .line 565
    check-cast v0, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 566
    .line 567
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isCloudBackupRestoreEnabled()Z

    .line 568
    .line 569
    .line 570
    move-result v10

    .line 571
    if-eqz v10, :cond_3d5

    .line 572
    .line 573
    invoke-virtual {v1, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 574
    .line 575
    .line 576
    iget-object v6, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 577
    .line 578
    const-string v10, "android.permission.RESTORE_HEALTH_CONNECT_DATA_AND_SETTINGS"

    .line 579
    .line 580
    const-string v11, "Caller does not have permission to call restoreChanges."

    .line 581
    .line 582
    invoke-virtual {v6, v10, v7, v8, v11}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 583
    .line 584
    .line 585
    iget-object v1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mCloudRestoreManager:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    .line 586
    .line 587
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 588
    .line 589
    .line 590
    invoke-interface {v9}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 591
    .line 592
    .line 593
    move-result-object v6

    .line 594
    new-instance v7, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;

    .line 595
    .line 596
    invoke-direct {v7, v4}, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 597
    .line 598
    .line 599
    iput-object v1, v7, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 600
    .line 601
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 602
    .line 603
    .line 604
    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 605
    .line 606
    .line 607
    move-result-object v6

    .line 608
    new-instance v7, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda1;

    .line 609
    .line 610
    invoke-direct {v7, v4}, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda1;-><init>(I)V

    .line 611
    .line 612
    .line 613
    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 614
    .line 615
    .line 616
    move-result-object v6

    .line 617
    invoke-interface {v6}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 618
    .line 619
    .line 620
    move-result-object v6

    .line 621
    const-string v7, "CloudRestoreManager"

    .line 622
    .line 623
    const-string v8, "Creating app info"

    .line 624
    .line 625
    invoke-static {v7, v8}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    .line 627
    .line 628
    invoke-interface {v6}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 629
    .line 630
    .line 631
    move-result-object v8

    .line 632
    new-instance v10, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda2;

    .line 633
    .line 634
    invoke-direct {v10, v4}, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda2;-><init>(I)V

    .line 635
    .line 636
    .line 637
    invoke-interface {v8, v10}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 638
    .line 639
    .line 640
    move-result-object v8

    .line 641
    invoke-interface {v8}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    .line 642
    .line 643
    .line 644
    move-result-object v8

    .line 645
    new-instance v10, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda3;

    .line 646
    .line 647
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 648
    .line 649
    .line 650
    iput-object v1, v10, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    .line 651
    .line 652
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 653
    .line 654
    .line 655
    invoke-interface {v8, v10}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 656
    .line 657
    .line 658
    const-string v8, "Created app info"

    .line 659
    .line 660
    invoke-static {v7, v8}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    .line 662
    .line 663
    new-instance v8, Ljava/lang/StringBuilder;

    .line 664
    .line 665
    const-string v10, "Restoring "

    .line 666
    .line 667
    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 668
    .line 669
    .line 670
    invoke-interface {v9}, Ljava/util/List;->size()I

    .line 671
    .line 672
    .line 673
    move-result v10

    .line 674
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 675
    .line 676
    .line 677
    const-string v10, " changes"

    .line 678
    .line 679
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 680
    .line 681
    .line 682
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 683
    .line 684
    .line 685
    move-result-object v8

    .line 686
    invoke-static {v7, v8}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 687
    .line 688
    .line 689
    invoke-interface {v6}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 690
    .line 691
    .line 692
    move-result-object v8

    .line 693
    new-instance v10, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;

    .line 694
    .line 695
    invoke-direct {v10, v5}, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 696
    .line 697
    .line 698
    iput-object v1, v10, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 699
    .line 700
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 701
    .line 702
    .line 703
    invoke-interface {v8, v10}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 704
    .line 705
    .line 706
    move-result-object v8

    .line 707
    new-instance v10, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda1;

    .line 708
    .line 709
    invoke-direct {v10, v2}, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda1;-><init>(I)V

    .line 710
    .line 711
    .line 712
    invoke-interface {v8, v10}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 713
    .line 714
    .line 715
    move-result-object v8

    .line 716
    invoke-interface {v8}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 717
    .line 718
    .line 719
    move-result-object v8

    .line 720
    new-instance v10, Ljava/util/HashSet;

    .line 721
    .line 722
    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 723
    .line 724
    .line 725
    new-instance v11, Ljava/util/HashSet;

    .line 726
    .line 727
    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    .line 728
    .line 729
    .line 730
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 731
    .line 732
    .line 733
    move-result-object v12

    .line 734
    :cond_2dd
    :goto_2dd
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 735
    .line 736
    .line 737
    move-result v13

    .line 738
    if-eqz v13, :cond_30d

    .line 739
    .line 740
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 741
    .line 742
    .line 743
    move-result-object v13

    .line 744
    check-cast v13, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 745
    .line 746
    instance-of v14, v13, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 747
    .line 748
    if-eqz v14, :cond_2f7

    .line 749
    .line 750
    check-cast v13, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 751
    .line 752
    invoke-virtual {v13}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getUuid()Ljava/util/UUID;

    .line 753
    .line 754
    .line 755
    move-result-object v13

    .line 756
    invoke-interface {v10, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 757
    .line 758
    .line 759
    goto :goto_2dd

    .line 760
    :cond_2f7
    instance-of v14, v13, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 761
    .line 762
    if-eqz v14, :cond_2dd

    .line 763
    .line 764
    check-cast v13, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 765
    .line 766
    invoke-virtual {v13}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 767
    .line 768
    .line 769
    move-result-object v14

    .line 770
    if-eqz v14, :cond_2dd

    .line 771
    .line 772
    invoke-interface {v10, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 773
    .line 774
    .line 775
    move-result v14

    .line 776
    if-nez v14, :cond_2dd

    .line 777
    .line 778
    invoke-interface {v11, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 779
    .line 780
    .line 781
    goto :goto_2dd

    .line 782
    :cond_30d
    iget-object v10, v1, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 783
    .line 784
    iget-object v12, v1, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 785
    .line 786
    const/16 v13, 0x28

    .line 787
    .line 788
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 789
    .line 790
    .line 791
    move-result-object v13

    .line 792
    invoke-interface {v11}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 793
    .line 794
    .line 795
    move-result-object v14

    .line 796
    new-instance v15, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda2;

    .line 797
    .line 798
    invoke-direct {v15, v2}, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda2;-><init>(I)V

    .line 799
    .line 800
    .line 801
    invoke-interface {v14, v15}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 802
    .line 803
    .line 804
    move-result-object v14

    .line 805
    new-instance v15, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda1;

    .line 806
    .line 807
    invoke-direct {v15, v5}, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda1;-><init>(I)V

    .line 808
    .line 809
    .line 810
    invoke-interface {v14, v15}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 811
    .line 812
    .line 813
    move-result-object v14

    .line 814
    invoke-interface {v14}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 815
    .line 816
    .line 817
    move-result-object v14

    .line 818
    invoke-static {v13, v14}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 819
    .line 820
    .line 821
    move-result-object v13

    .line 822
    invoke-virtual {v10, v12, v13}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecordsUnrestricted(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/util/Map;)Ljava/util/List;

    .line 823
    .line 824
    .line 825
    move-result-object v10

    .line 826
    invoke-interface {v10}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 827
    .line 828
    .line 829
    move-result-object v10

    .line 830
    new-instance v12, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda2;

    .line 831
    .line 832
    invoke-direct {v12, v5}, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda2;-><init>(I)V

    .line 833
    .line 834
    .line 835
    invoke-interface {v10, v12}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 836
    .line 837
    .line 838
    move-result-object v10

    .line 839
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 840
    .line 841
    .line 842
    move-result-object v12

    .line 843
    invoke-interface {v10, v12}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 844
    .line 845
    .line 846
    move-result-object v10

    .line 847
    check-cast v10, Ljava/util/Set;

    .line 848
    .line 849
    invoke-virtual {v11}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 850
    .line 851
    .line 852
    move-result-object v11

    .line 853
    :cond_354
    :goto_354
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    .line 854
    .line 855
    .line 856
    move-result v12

    .line 857
    if-eqz v12, :cond_36e

    .line 858
    .line 859
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 860
    .line 861
    .line 862
    move-result-object v12

    .line 863
    check-cast v12, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 864
    .line 865
    invoke-virtual {v12}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->getPlannedExerciseSessionId()Ljava/util/UUID;

    .line 866
    .line 867
    .line 868
    move-result-object v13

    .line 869
    invoke-interface {v10, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 870
    .line 871
    .line 872
    move-result v13

    .line 873
    if-nez v13, :cond_354

    .line 874
    .line 875
    invoke-virtual {v12, v3}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setPlannedExerciseSessionId(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 876
    .line 877
    .line 878
    goto :goto_354

    .line 879
    :cond_36e
    iget-object v3, v1, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 880
    .line 881
    invoke-virtual {v3, v8, v5}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->insertRecordsUnrestricted(Ljava/util/List;Z)Ljava/util/List;

    .line 882
    .line 883
    .line 884
    move-result-object v3

    .line 885
    invoke-interface {v6}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 886
    .line 887
    .line 888
    move-result-object v5

    .line 889
    new-instance v6, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda2;

    .line 890
    .line 891
    invoke-direct {v6, v4}, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda2;-><init>(I)V

    .line 892
    .line 893
    .line 894
    new-instance v4, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda6;

    .line 895
    .line 896
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 897
    .line 898
    .line 899
    iget-object v8, v1, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mRecordProtoConverter:Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;

    .line 900
    .line 901
    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 902
    .line 903
    .line 904
    new-instance v10, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;

    .line 905
    .line 906
    invoke-direct {v10, v2}, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 907
    .line 908
    .line 909
    iput-object v8, v10, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 910
    .line 911
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 912
    .line 913
    .line 914
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 915
    .line 916
    .line 917
    move-result-object v2

    .line 918
    invoke-static {v10, v2}, Ljava/util/stream/Collectors;->mapping(Ljava/util/function/Function;Ljava/util/stream/Collector;)Ljava/util/stream/Collector;

    .line 919
    .line 920
    .line 921
    move-result-object v2

    .line 922
    invoke-static {v6, v4, v2}, Ljava/util/stream/Collectors;->groupingBy(Ljava/util/function/Function;Ljava/util/function/Supplier;Ljava/util/stream/Collector;)Ljava/util/stream/Collector;

    .line 923
    .line 924
    .line 925
    move-result-object v2

    .line 926
    invoke-interface {v5, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 927
    .line 928
    .line 929
    move-result-object v2

    .line 930
    check-cast v2, Ljava/util/LinkedHashMap;

    .line 931
    .line 932
    new-instance v4, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda8;

    .line 933
    .line 934
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 935
    .line 936
    .line 937
    iput-object v1, v4, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    .line 938
    .line 939
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 940
    .line 941
    .line 942
    invoke-virtual {v2, v4}, Ljava/util/LinkedHashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 943
    .line 944
    .line 945
    new-instance v1, Ljava/lang/StringBuilder;

    .line 946
    .line 947
    const-string v2, "Restored "

    .line 948
    .line 949
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 950
    .line 951
    .line 952
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 953
    .line 954
    .line 955
    move-result v2

    .line 956
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 957
    .line 958
    .line 959
    const-string v2, " records out of "

    .line 960
    .line 961
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 962
    .line 963
    .line 964
    invoke-interface {v9}, Ljava/util/List;->size()I

    .line 965
    .line 966
    .line 967
    move-result v2

    .line 968
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 969
    .line 970
    .line 971
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 972
    .line 973
    .line 974
    move-result-object v1

    .line 975
    invoke-static {v7, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 976
    .line 977
    .line 978
    invoke-interface {v0}, Landroid/health/connect/aidl/IEmptyResponseCallback;->onResult()V

    .line 979
    .line 980
    .line 981
    return-void

    .line 982
    :cond_3d5
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 983
    .line 984
    const-string v1, "restoreChanges is not supported."

    .line 985
    .line 986
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 987
    .line 988
    .line 989
    throw v0

    .line 990
    :pswitch_3dd
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 991
    .line 992
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 993
    .line 994
    iget v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 995
    .line 996
    iget v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 997
    .line 998
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 999
    .line 1000
    check-cast v9, Landroid/net/Uri;

    .line 1001
    .line 1002
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 1003
    .line 1004
    move-object v10, v0

    .line 1005
    check-cast v10, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 1006
    .line 1007
    invoke-virtual {v1, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 1008
    .line 1009
    .line 1010
    iget-object v0, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 1011
    .line 1012
    const-string v11, "android.permission.MANAGE_HEALTH_DATA"

    .line 1013
    .line 1014
    invoke-virtual {v0, v11, v7, v8, v3}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 1015
    .line 1016
    .line 1017
    iget-object v12, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mImportManager:Lcom/android/server/healthconnect/exportimport/ImportManager;

    .line 1018
    .line 1019
    const-string v1, "Failed to decompress zip file. Was unable to get a copy to the destination: "

    .line 1020
    .line 1021
    const-string v3, "Import file unzipped: "

    .line 1022
    .line 1023
    const-string v7, "Starting to unzip file: "

    .line 1024
    .line 1025
    monitor-enter v12

    .line 1026
    :try_start_401
    const-string v0, "HealthConnectImportManager"

    .line 1027
    .line 1028
    const-string v8, "Import started."

    .line 1029
    .line 1030
    invoke-static {v0, v8}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1031
    .line 1032
    .line 1033
    iget-object v0, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mClock:Ljava/time/Clock;

    .line 1034
    .line 1035
    if-eqz v0, :cond_415

    .line 1036
    .line 1037
    invoke-virtual {v0}, Ljava/time/Clock;->millis()J

    .line 1038
    .line 1039
    .line 1040
    move-result-wide v13

    .line 1041
    :goto_410
    move-wide v14, v13

    .line 1042
    goto :goto_418

    .line 1043
    :catchall_412
    move-exception v0

    .line 1044
    goto/16 :goto_631

    .line 1045
    .line 1046
    :cond_415
    const-wide/16 v13, -0x1

    .line 1047
    .line 1048
    goto :goto_410

    .line 1049
    :goto_418
    iget-object v0, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 1050
    .line 1051
    iget-object v0, v0, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 1052
    .line 1053
    const-string v8, "import_state_key"

    .line 1054
    .line 1055
    const/4 v11, 0x4

    .line 1056
    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1057
    .line 1058
    .line 1059
    move-result-object v13

    .line 1060
    invoke-virtual {v0, v8, v13}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 1061
    .line 1062
    .line 1063
    iget-object v0, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 1064
    .line 1065
    iget-object v8, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mNotificationFactory:Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;

    .line 1066
    .line 1067
    invoke-virtual {v8, v4}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotification(I)Landroid/app/Notification;

    .line 1068
    .line 1069
    .line 1070
    move-result-object v8

    .line 1071
    invoke-virtual {v0, v8, v6}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->sendNotificationAsUser(Landroid/app/Notification;Landroid/os/UserHandle;)Z

    .line 1072
    .line 1073
    .line 1074
    iget-object v0, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

    .line 1075
    .line 1076
    iget-object v0, v0, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 1077
    .line 1078
    sget-object v8, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->IMPORT_STATUS_LOG_TAGS:Landroid/util/SparseIntArray;

    .line 1079
    .line 1080
    invoke-virtual {v8, v11}, Landroid/util/SparseIntArray;->get(I)I

    .line 1081
    .line 1082
    .line 1083
    move-result v18

    .line 1084
    const/16 v19, -0x1

    .line 1085
    .line 1086
    const/16 v17, 0x396

    .line 1087
    .line 1088
    move/from16 v20, v19

    .line 1089
    .line 1090
    move/from16 v21, v19

    .line 1091
    .line 1092
    move-object/from16 v16, v0

    .line 1093
    .line 1094
    invoke-virtual/range {v16 .. v21}, Landroid/health/HealthFitnessStatsLog;->write(IIIII)V

    .line 1095
    .line 1096
    .line 1097
    iget-object v0, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mContext:Landroid/content/Context;

    .line 1098
    .line 1099
    invoke-virtual {v0, v6, v4}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 1100
    .line 1101
    .line 1102
    move-result-object v8

    .line 1103
    iget-object v0, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mContext:Landroid/content/Context;

    .line 1104
    .line 1105
    const-string v11, "export_import"

    .line 1106
    .line 1107
    iget-object v13, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 1108
    .line 1109
    invoke-static {v0, v6, v11, v13}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 1110
    .line 1111
    .line 1112
    move-result-object v11

    .line 1113
    const-string v0, "health_connect_import.db"

    .line 1114
    .line 1115
    invoke-virtual {v11, v0}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    .line 1116
    .line 1117
    .line 1118
    move-result-object v13

    .line 1119
    move/from16 v18, v4

    .line 1120
    .line 1121
    const-string v4, "HealthConnectImportManager"
    :try_end_462
    .catchall {:try_start_401 .. :try_end_462} :catchall_412

    .line 1122
    .line 1123
    :try_start_462
    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 1124
    .line 1125
    .line 1126
    move-result-object v0

    .line 1127
    invoke-virtual {v12, v0, v9}, Lcom/android/server/healthconnect/exportimport/ImportManager;->getFileSizeInKb(Landroid/content/ContentResolver;Landroid/net/Uri;)I

    .line 1128
    .line 1129
    .line 1130
    move-result v0
    :try_end_46a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_462 .. :try_end_46a} :catch_46f
    .catch Ljava/lang/Exception; {:try_start_462 .. :try_end_46a} :catch_46d
    .catchall {:try_start_462 .. :try_end_46a} :catchall_412

    .line 1131
    move/from16 v17, v0

    .line 1132
    .line 1133
    goto :goto_47f

    .line 1134
    :catch_46d
    move-exception v0

    .line 1135
    goto :goto_471

    .line 1136
    :catch_46f
    move-exception v0

    .line 1137
    goto :goto_479

    .line 1138
    :goto_471
    :try_start_471
    const-string v5, "Unable to get the file size of the zip file due to an unknown error. Setting to -1 as currently only used for logging. Details: "

    .line 1139
    .line 1140
    invoke-static {v4, v5, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1141
    .line 1142
    .line 1143
    :goto_476
    move/from16 v17, v19

    .line 1144
    .line 1145
    goto :goto_47f

    .line 1146
    :goto_479
    const-string v5, "Unable to get the file size of the zip file due to a null-value cursor being found. File may be corrupted. Setting to -1 as currently only used for logging. Details: "

    .line 1147
    .line 1148
    invoke-static {v4, v5, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_47e
    .catchall {:try_start_471 .. :try_end_47e} :catchall_412

    .line 1149
    .line 1150
    .line 1151
    goto :goto_476

    .line 1152
    :goto_47f
    const/4 v4, 0x3

    .line 1153
    const-wide/high16 v21, 0x4090000000000000L    # 1024.0

    .line 1154
    .line 1155
    :try_start_482
    const-string v0, "HealthConnectImportManager"

    .line 1156
    .line 1157
    new-instance v5, Ljava/lang/StringBuilder;

    .line 1158
    .line 1159
    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1160
    .line 1161
    .line 1162
    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 1163
    .line 1164
    .line 1165
    move-result-object v7

    .line 1166
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1167
    .line 1168
    .line 1169
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1170
    .line 1171
    .line 1172
    move-result-object v5

    .line 1173
    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1174
    .line 1175
    .line 1176
    iget-object v0, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mCompressor:Lcom/android/server/healthconnect/exportimport/Compressor;

    .line 1177
    .line 1178
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1179
    .line 1180
    .line 1181
    invoke-static {v9, v13, v8}, Lcom/android/server/healthconnect/exportimport/Compressor;->decompress(Landroid/net/Uri;Ljava/io/File;Landroid/content/Context;)V

    .line 1182
    .line 1183
    .line 1184
    const-string v0, "HealthConnectImportManager"

    .line 1185
    .line 1186
    new-instance v5, Ljava/lang/StringBuilder;

    .line 1187
    .line 1188
    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1189
    .line 1190
    .line 1191
    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 1192
    .line 1193
    .line 1194
    move-result-object v3

    .line 1195
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1196
    .line 1197
    .line 1198
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1199
    .line 1200
    .line 1201
    move-result-object v3

    .line 1202
    invoke-static {v0, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4b4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_482 .. :try_end_4b4} :catch_4c3
    .catch Ljava/util/zip/ZipException; {:try_start_482 .. :try_end_4b4} :catch_4c0
    .catch Ljava/io/IOException; {:try_start_482 .. :try_end_4b4} :catch_4bd
    .catch Ljava/lang/Exception; {:try_start_482 .. :try_end_4b4} :catch_4bb
    .catchall {:try_start_482 .. :try_end_4b4} :catchall_4b7

    .line 1203
    .line 1204
    .line 1205
    move-object v1, v13

    .line 1206
    goto/16 :goto_523

    .line 1207
    .line 1208
    :catchall_4b7
    move-exception v0

    .line 1209
    move-object v1, v13

    .line 1210
    goto/16 :goto_626

    .line 1211
    .line 1212
    :catch_4bb
    move-exception v0

    .line 1213
    goto :goto_4c7

    .line 1214
    :catch_4bd
    move-exception v0

    .line 1215
    move-object v1, v13

    .line 1216
    goto :goto_4ef

    .line 1217
    :catch_4c0
    move-exception v0

    .line 1218
    move-object v1, v13

    .line 1219
    goto :goto_50b

    .line 1220
    :catch_4c3
    move-exception v0

    .line 1221
    move-object v1, v13

    .line 1222
    goto/16 :goto_5ff

    .line 1223
    .line 1224
    :goto_4c7
    :try_start_4c7
    const-string v3, "HealthConnectImportManager"

    .line 1225
    .line 1226
    new-instance v5, Ljava/lang/StringBuilder;

    .line 1227
    .line 1228
    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1229
    .line 1230
    .line 1231
    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 1232
    .line 1233
    .line 1234
    move-result-object v1

    .line 1235
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1236
    .line 1237
    .line 1238
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1239
    .line 1240
    .line 1241
    move-result-object v1

    .line 1242
    invoke-static {v3, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1243
    .line 1244
    .line 1245
    invoke-virtual {v13}, Ljava/io/File;->length()J

    .line 1246
    .line 1247
    .line 1248
    move-result-wide v0

    .line 1249
    long-to-double v0, v0

    .line 1250
    div-double v0, v0, v21

    .line 1251
    .line 1252
    double-to-int v0, v0

    .line 1253
    invoke-virtual {v12, v2, v6}, Lcom/android/server/healthconnect/exportimport/ImportManager;->sendNotificationAsUser(ILandroid/os/UserHandle;)V
    :try_end_4e7
    .catchall {:try_start_4c7 .. :try_end_4e7} :catchall_4b7

    .line 1254
    .line 1255
    .line 1256
    move-object v1, v13

    .line 1257
    const/4 v13, 0x1

    .line 1258
    move/from16 v16, v0

    .line 1259
    .line 1260
    :try_start_4eb
    invoke-virtual/range {v12 .. v17}, Lcom/android/server/healthconnect/exportimport/ImportManager;->recordError(IJII)V

    .line 1261
    .line 1262
    .line 1263
    goto :goto_523

    .line 1264
    :goto_4ef
    const-string v3, "HealthConnectImportManager"

    .line 1265
    .line 1266
    const-string v5, "Failed to decompress zip file due to an unknown IO error occurring whilst attempting to process the input/output streams. The file may be corrupted. Details: "

    .line 1267
    .line 1268
    invoke-static {v3, v5, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1269
    .line 1270
    .line 1271
    invoke-virtual {v1}, Ljava/io/File;->length()J

    .line 1272
    .line 1273
    .line 1274
    move-result-wide v7

    .line 1275
    long-to-double v7, v7

    .line 1276
    div-double v7, v7, v21

    .line 1277
    .line 1278
    double-to-int v0, v7

    .line 1279
    invoke-virtual {v12, v4, v6}, Lcom/android/server/healthconnect/exportimport/ImportManager;->sendNotificationAsUser(ILandroid/os/UserHandle;)V

    .line 1280
    .line 1281
    .line 1282
    const/4 v13, 0x2

    .line 1283
    move/from16 v16, v0

    .line 1284
    .line 1285
    invoke-virtual/range {v12 .. v17}, Lcom/android/server/healthconnect/exportimport/ImportManager;->recordError(IJII)V

    .line 1286
    .line 1287
    .line 1288
    goto :goto_523

    .line 1289
    :catchall_508
    move-exception v0

    .line 1290
    goto/16 :goto_626

    .line 1291
    .line 1292
    :goto_50b
    const-string v3, "HealthConnectImportManager"

    .line 1293
    .line 1294
    const-string v5, "Failed to decompress zip file due to a zip file format error occurring whilst attempting to process the input/output streams. The file may be corrupted. Details: "

    .line 1295
    .line 1296
    invoke-static {v3, v5, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1297
    .line 1298
    .line 1299
    invoke-virtual {v1}, Ljava/io/File;->length()J

    .line 1300
    .line 1301
    .line 1302
    move-result-wide v7

    .line 1303
    long-to-double v7, v7

    .line 1304
    div-double v7, v7, v21

    .line 1305
    .line 1306
    double-to-int v0, v7

    .line 1307
    invoke-virtual {v12, v4, v6}, Lcom/android/server/healthconnect/exportimport/ImportManager;->sendNotificationAsUser(ILandroid/os/UserHandle;)V

    .line 1308
    .line 1309
    .line 1310
    const/4 v13, 0x2

    .line 1311
    move/from16 v16, v0

    .line 1312
    .line 1313
    invoke-virtual/range {v12 .. v17}, Lcom/android/server/healthconnect/exportimport/ImportManager;->recordError(IJII)V
    :try_end_523
    .catchall {:try_start_4eb .. :try_end_523} :catchall_508

    .line 1314
    .line 1315
    .line 1316
    :goto_523
    :try_start_523
    const-string v0, "HealthConnectImportManager"

    .line 1317
    .line 1318
    const-string v3, "Starting to merge database"

    .line 1319
    .line 1320
    invoke-static {v0, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1321
    .line 1322
    .line 1323
    invoke-virtual {v12, v1}, Lcom/android/server/healthconnect/exportimport/ImportManager;->canMerge(Ljava/io/File;)V

    .line 1324
    .line 1325
    .line 1326
    new-instance v0, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 1327
    .line 1328
    const-string v3, "health_connect_import.db"

    .line 1329
    .line 1330
    invoke-direct {v0, v11, v3}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;-><init>(Lcom/android/server/healthconnect/storage/HealthConnectContext;Ljava/lang/String;)V

    .line 1331
    .line 1332
    .line 1333
    iget-object v3, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mDatabaseMerger:Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

    .line 1334
    .line 1335
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->merge(Lcom/android/server/healthconnect/storage/HealthConnectDatabase;)V
    :try_end_539
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_523 .. :try_end_539} :catch_590
    .catch Ljava/lang/IllegalStateException; {:try_start_523 .. :try_end_539} :catch_58e
    .catch Ljava/lang/Exception; {:try_start_523 .. :try_end_539} :catch_58c
    .catchall {:try_start_523 .. :try_end_539} :catchall_508

    .line 1336
    .line 1337
    .line 1338
    :try_start_539
    const-string v0, "HealthConnectImportManager"

    .line 1339
    .line 1340
    const-string v2, "Import completed"

    .line 1341
    .line 1342
    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1343
    .line 1344
    .line 1345
    const/4 v2, 0x1

    .line 1346
    invoke-virtual {v12, v2, v6}, Lcom/android/server/healthconnect/exportimport/ImportManager;->sendNotificationAsUser(ILandroid/os/UserHandle;)V

    .line 1347
    .line 1348
    .line 1349
    invoke-virtual {v1}, Ljava/io/File;->length()J

    .line 1350
    .line 1351
    .line 1352
    move-result-wide v2

    .line 1353
    long-to-double v2, v2

    .line 1354
    div-double v2, v2, v21

    .line 1355
    .line 1356
    double-to-int v0, v2

    .line 1357
    iget-object v2, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 1358
    .line 1359
    iget-object v2, v2, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 1360
    .line 1361
    const-string v3, "import_state_key"

    .line 1362
    .line 1363
    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 1364
    .line 1365
    .line 1366
    move-result-object v4

    .line 1367
    invoke-virtual {v2, v3, v4}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 1368
    .line 1369
    .line 1370
    iget-object v2, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mClock:Ljava/time/Clock;

    .line 1371
    .line 1372
    if-eqz v2, :cond_566

    .line 1373
    .line 1374
    invoke-virtual {v2}, Ljava/time/Clock;->millis()J

    .line 1375
    .line 1376
    .line 1377
    move-result-wide v2

    .line 1378
    sub-long/2addr v2, v14

    .line 1379
    long-to-int v2, v2

    .line 1380
    move/from16 v24, v2

    .line 1381
    .line 1382
    goto :goto_568

    .line 1383
    :cond_566
    move/from16 v24, v19

    .line 1384
    .line 1385
    :goto_568
    iget-object v2, v12, Lcom/android/server/healthconnect/exportimport/ImportManager;->mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

    .line 1386
    .line 1387
    iget-object v2, v2, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 1388
    .line 1389
    sget-object v3, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->IMPORT_STATUS_LOG_TAGS:Landroid/util/SparseIntArray;

    .line 1390
    .line 1391
    move/from16 v4, v18

    .line 1392
    .line 1393
    invoke-virtual {v3, v4}, Landroid/util/SparseIntArray;->get(I)I

    .line 1394
    .line 1395
    .line 1396
    move-result v23

    .line 1397
    const/16 v22, 0x396

    .line 1398
    .line 1399
    move/from16 v25, v0

    .line 1400
    .line 1401
    move-object/from16 v21, v2

    .line 1402
    .line 1403
    move/from16 v26, v17

    .line 1404
    .line 1405
    invoke-virtual/range {v21 .. v26}, Landroid/health/HealthFitnessStatsLog;->write(IIIII)V
    :try_end_57f
    .catchall {:try_start_539 .. :try_end_57f} :catchall_508

    .line 1406
    .line 1407
    .line 1408
    :try_start_57f
    const-string v0, "HealthConnectImportManager"

    .line 1409
    .line 1410
    const-string v2, "Deleting staged db after merging"

    .line 1411
    .line 1412
    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1413
    .line 1414
    .line 1415
    invoke-static {v1}, Landroid/database/sqlite/SQLiteDatabase;->deleteDatabase(Ljava/io/File;)Z
    :try_end_589
    .catchall {:try_start_57f .. :try_end_589} :catchall_412

    .line 1416
    .line 1417
    .line 1418
    monitor-exit v12

    .line 1419
    goto/16 :goto_622

    .line 1420
    .line 1421
    :catch_58c
    move-exception v0

    .line 1422
    goto :goto_592

    .line 1423
    :catch_58e
    move-exception v0

    .line 1424
    goto :goto_5b6

    .line 1425
    :catch_590
    move-exception v0

    .line 1426
    goto :goto_5db

    .line 1427
    :goto_592
    :try_start_592
    const-string v3, "HealthConnectImportManager"

    .line 1428
    .line 1429
    const-string v4, "Import failed during database merge due to an unknown error. Details: "

    .line 1430
    .line 1431
    invoke-static {v3, v4, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1432
    .line 1433
    .line 1434
    invoke-virtual {v1}, Ljava/io/File;->length()J

    .line 1435
    .line 1436
    .line 1437
    move-result-wide v3

    .line 1438
    long-to-double v3, v3

    .line 1439
    div-double v3, v3, v21

    .line 1440
    .line 1441
    double-to-int v0, v3

    .line 1442
    invoke-virtual {v12, v2, v6}, Lcom/android/server/healthconnect/exportimport/ImportManager;->sendNotificationAsUser(ILandroid/os/UserHandle;)V

    .line 1443
    .line 1444
    .line 1445
    const/4 v13, 0x1

    .line 1446
    move/from16 v16, v0

    .line 1447
    .line 1448
    invoke-virtual/range {v12 .. v17}, Lcom/android/server/healthconnect/exportimport/ImportManager;->recordError(IJII)V
    :try_end_5aa
    .catchall {:try_start_592 .. :try_end_5aa} :catchall_508

    .line 1449
    .line 1450
    .line 1451
    :try_start_5aa
    const-string v0, "HealthConnectImportManager"

    .line 1452
    .line 1453
    const-string v2, "Deleting staged db after merging"

    .line 1454
    .line 1455
    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1456
    .line 1457
    .line 1458
    invoke-static {v1}, Landroid/database/sqlite/SQLiteDatabase;->deleteDatabase(Ljava/io/File;)Z
    :try_end_5b4
    .catchall {:try_start_5aa .. :try_end_5b4} :catchall_412

    .line 1459
    .line 1460
    .line 1461
    monitor-exit v12

    .line 1462
    goto :goto_622

    .line 1463
    :goto_5b6
    :try_start_5b6
    const-string v2, "HealthConnectImportManager"

    .line 1464
    .line 1465
    const-string v3, "Import failed during database merge. Existing database has a smaller version number than the database being imported. Details: "

    .line 1466
    .line 1467
    invoke-static {v2, v3, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1468
    .line 1469
    .line 1470
    const/4 v0, 0x5

    .line 1471
    invoke-virtual {v12, v0, v6}, Lcom/android/server/healthconnect/exportimport/ImportManager;->sendNotificationAsUser(ILandroid/os/UserHandle;)V

    .line 1472
    .line 1473
    .line 1474
    invoke-virtual {v1}, Ljava/io/File;->length()J

    .line 1475
    .line 1476
    .line 1477
    move-result-wide v2

    .line 1478
    long-to-double v2, v2

    .line 1479
    div-double v2, v2, v21

    .line 1480
    .line 1481
    double-to-int v0, v2

    .line 1482
    const/4 v13, 0x3

    .line 1483
    move/from16 v16, v0

    .line 1484
    .line 1485
    invoke-virtual/range {v12 .. v17}, Lcom/android/server/healthconnect/exportimport/ImportManager;->recordError(IJII)V
    :try_end_5cf
    .catchall {:try_start_5b6 .. :try_end_5cf} :catchall_508

    .line 1486
    .line 1487
    .line 1488
    :try_start_5cf
    const-string v0, "HealthConnectImportManager"

    .line 1489
    .line 1490
    const-string v2, "Deleting staged db after merging"

    .line 1491
    .line 1492
    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1493
    .line 1494
    .line 1495
    invoke-static {v1}, Landroid/database/sqlite/SQLiteDatabase;->deleteDatabase(Ljava/io/File;)Z
    :try_end_5d9
    .catchall {:try_start_5cf .. :try_end_5d9} :catchall_412

    .line 1496
    .line 1497
    .line 1498
    monitor-exit v12

    .line 1499
    goto :goto_622

    .line 1500
    :goto_5db
    :try_start_5db
    const-string v2, "HealthConnectImportManager"

    .line 1501
    .line 1502
    const-string v3, "Import failed during database merge. Selected import file is nota database. Details: "

    .line 1503
    .line 1504
    invoke-static {v2, v3, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1505
    .line 1506
    .line 1507
    invoke-virtual {v1}, Ljava/io/File;->length()J

    .line 1508
    .line 1509
    .line 1510
    move-result-wide v2

    .line 1511
    long-to-double v2, v2

    .line 1512
    div-double v2, v2, v21

    .line 1513
    .line 1514
    double-to-int v0, v2

    .line 1515
    invoke-virtual {v12, v4, v6}, Lcom/android/server/healthconnect/exportimport/ImportManager;->sendNotificationAsUser(ILandroid/os/UserHandle;)V

    .line 1516
    .line 1517
    .line 1518
    const/4 v13, 0x2

    .line 1519
    move/from16 v16, v0

    .line 1520
    .line 1521
    invoke-virtual/range {v12 .. v17}, Lcom/android/server/healthconnect/exportimport/ImportManager;->recordError(IJII)V
    :try_end_5f3
    .catchall {:try_start_5db .. :try_end_5f3} :catchall_508

    .line 1522
    .line 1523
    .line 1524
    :try_start_5f3
    const-string v0, "HealthConnectImportManager"

    .line 1525
    .line 1526
    const-string v2, "Deleting staged db after merging"

    .line 1527
    .line 1528
    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1529
    .line 1530
    .line 1531
    invoke-static {v1}, Landroid/database/sqlite/SQLiteDatabase;->deleteDatabase(Ljava/io/File;)Z
    :try_end_5fd
    .catchall {:try_start_5f3 .. :try_end_5fd} :catchall_412

    .line 1532
    .line 1533
    .line 1534
    monitor-exit v12

    .line 1535
    goto :goto_622

    .line 1536
    :goto_5ff
    :try_start_5ff
    const-string v2, "HealthConnectImportManager"

    .line 1537
    .line 1538
    const-string v3, "Failed to decompress zip file as a null-value entry was found and could not be processed. The file may be corrupted. Details: "

    .line 1539
    .line 1540
    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1541
    .line 1542
    .line 1543
    invoke-virtual {v1}, Ljava/io/File;->length()J

    .line 1544
    .line 1545
    .line 1546
    move-result-wide v2

    .line 1547
    long-to-double v2, v2

    .line 1548
    div-double v2, v2, v21

    .line 1549
    .line 1550
    double-to-int v0, v2

    .line 1551
    invoke-virtual {v12, v4, v6}, Lcom/android/server/healthconnect/exportimport/ImportManager;->sendNotificationAsUser(ILandroid/os/UserHandle;)V

    .line 1552
    .line 1553
    .line 1554
    const/4 v13, 0x2

    .line 1555
    move/from16 v16, v0

    .line 1556
    .line 1557
    invoke-virtual/range {v12 .. v17}, Lcom/android/server/healthconnect/exportimport/ImportManager;->recordError(IJII)V
    :try_end_617
    .catchall {:try_start_5ff .. :try_end_617} :catchall_508

    .line 1558
    .line 1559
    .line 1560
    :try_start_617
    const-string v0, "HealthConnectImportManager"

    .line 1561
    .line 1562
    const-string v2, "Deleting staged db after merging"

    .line 1563
    .line 1564
    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1565
    .line 1566
    .line 1567
    invoke-static {v1}, Landroid/database/sqlite/SQLiteDatabase;->deleteDatabase(Ljava/io/File;)Z
    :try_end_621
    .catchall {:try_start_617 .. :try_end_621} :catchall_412

    .line 1568
    .line 1569
    .line 1570
    monitor-exit v12

    .line 1571
    :goto_622
    invoke-interface {v10}, Landroid/health/connect/aidl/IEmptyResponseCallback;->onResult()V

    .line 1572
    .line 1573
    .line 1574
    return-void

    .line 1575
    :goto_626
    :try_start_626
    const-string v2, "HealthConnectImportManager"

    .line 1576
    .line 1577
    const-string v3, "Deleting staged db after merging"

    .line 1578
    .line 1579
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1580
    .line 1581
    .line 1582
    invoke-static {v1}, Landroid/database/sqlite/SQLiteDatabase;->deleteDatabase(Ljava/io/File;)Z

    .line 1583
    .line 1584
    .line 1585
    throw v0

    .line 1586
    :goto_631
    monitor-exit v12
    :try_end_632
    .catchall {:try_start_626 .. :try_end_632} :catchall_412

    .line 1587
    throw v0

    .line 1588
    nop

    :pswitch_data_634
    .packed-switch 0x0
        :pswitch_3dd
        :pswitch_226
        :pswitch_210
        :pswitch_197
        :pswitch_ae
    .end packed-switch
.end method
