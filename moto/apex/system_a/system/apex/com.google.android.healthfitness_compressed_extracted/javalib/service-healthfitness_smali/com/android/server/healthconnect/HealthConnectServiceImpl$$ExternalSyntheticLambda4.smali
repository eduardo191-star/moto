.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;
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


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->$r8$classId:I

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
    .registers 15

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->$r8$classId:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x0

    .line 5
    const-string v3, "android.permission.MANAGE_HEALTH_DATA"

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_2d4

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 11
    .line 12
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 13
    .line 14
    iget v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 15
    .line 16
    iget v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 17
    .line 18
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Landroid/health/connect/aidl/IMedicalResourceTypeInfosCallback;

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 23
    .line 24
    .line 25
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 26
    .line 27
    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getPopulatedMedicalResourceTypeInfos()Ljava/util/List;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-interface {p0, v0}, Landroid/health/connect/aidl/IMedicalResourceTypeInfosCallback;->onResult(Ljava/util/List;)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :pswitch_28
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 42
    .line 43
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 44
    .line 45
    iget v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 46
    .line 47
    iget v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 48
    .line 49
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 50
    .line 51
    check-cast p0, Landroid/health/connect/aidl/IAccessLogsResponseCallback;

    .line 52
    .line 53
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 54
    .line 55
    .line 56
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 57
    .line 58
    invoke-virtual {v6, v3, v4, v5, v2}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 62
    .line 63
    .line 64
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 65
    .line 66
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->queryAccessLogs(Landroid/os/UserHandle;)Ljava/util/List;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    new-instance v1, Landroid/health/connect/accesslog/AccessLogsResponseParcel;

    .line 71
    .line 72
    invoke-direct {v1, v0}, Landroid/health/connect/accesslog/AccessLogsResponseParcel;-><init>(Ljava/util/List;)V

    .line 73
    .line 74
    .line 75
    invoke-interface {p0, v1}, Landroid/health/connect/aidl/IAccessLogsResponseCallback;->onResult(Landroid/health/connect/accesslog/AccessLogsResponseParcel;)V

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :pswitch_4e
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 80
    .line 81
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 82
    .line 83
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 84
    .line 85
    iget v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 86
    .line 87
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 88
    .line 89
    check-cast p0, Landroid/health/connect/aidl/IGetLatestMetadataForBackupResponseCallback;

    .line 90
    .line 91
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isCloudBackupRestoreEnabled()Z

    .line 92
    .line 93
    .line 94
    move-result v4

    .line 95
    if-eqz v4, :cond_142

    .line 96
    .line 97
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 98
    .line 99
    .line 100
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 101
    .line 102
    const-string v4, "android.permission.BACKUP_HEALTH_CONNECT_DATA_AND_SETTINGS"

    .line 103
    .line 104
    const-string v5, "Caller does not have permission to call getLatestMetadataForBackup."

    .line 105
    .line 106
    invoke-virtual {v1, v4, v2, v3, v5}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 107
    .line 108
    .line 109
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mCloudBackupManager:Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;

    .line 110
    .line 111
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 112
    .line 113
    .line 114
    const-string v1, "CloudBackupManager"

    .line 115
    .line 116
    const-string v2, "Formatting user settings for export."

    .line 117
    .line 118
    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    .line 120
    .line 121
    iget-object v0, v0, Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;->mCloudBackupSettingsHelper:Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;

    .line 122
    .line 123
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    .line 125
    .line 126
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$Builder;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    new-instance v2, Ljava/util/HashMap;

    .line 131
    .line 132
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 133
    .line 134
    .line 135
    iget-object v3, v0, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 136
    .line 137
    invoke-virtual {v3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 138
    .line 139
    .line 140
    move-result-object v3

    .line 141
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 142
    .line 143
    .line 144
    move-result-object v3

    .line 145
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 146
    .line 147
    .line 148
    move-result-object v3

    .line 149
    :goto_94
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 150
    .line 151
    .line 152
    move-result v4

    .line 153
    if-eqz v4, :cond_ca

    .line 154
    .line 155
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    move-result-object v4

    .line 159
    check-cast v4, Ljava/util/Map$Entry;

    .line 160
    .line 161
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object v5

    .line 165
    check-cast v5, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 166
    .line 167
    invoke-virtual {v5}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getName()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v5

    .line 171
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo;->newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo$Builder;

    .line 172
    .line 173
    .line 174
    move-result-object v6

    .line 175
    if-eqz v5, :cond_ba

    .line 176
    .line 177
    invoke-virtual {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 178
    .line 179
    .line 180
    iget-object v7, v6, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 181
    .line 182
    check-cast v7, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo;

    .line 183
    .line 184
    invoke-static {v7, v5}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo;->-$$Nest$msetAppName(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo;Ljava/lang/String;)V

    .line 185
    .line 186
    .line 187
    :cond_ba
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v4

    .line 191
    check-cast v4, Ljava/lang/String;

    .line 192
    .line 193
    invoke-virtual {v6}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 194
    .line 195
    .line 196
    move-result-object v5

    .line 197
    check-cast v5, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings$AppInfo;

    .line 198
    .line 199
    invoke-virtual {v2, v4, v5}, Ljava/util/HashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    goto :goto_94

    .line 203
    :cond_ca
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 204
    .line 205
    .line 206
    iget-object v3, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 207
    .line 208
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 209
    .line 210
    invoke-static {v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->-$$Nest$mgetMutableAppInfoMap(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;)Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 211
    .line 212
    .line 213
    move-result-object v3

    .line 214
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->putAll(Ljava/util/Map;)V

    .line 215
    .line 216
    .line 217
    iget-object v2, v0, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;->mPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 218
    .line 219
    invoke-virtual {v2}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getHealthDataCategoryToAppIdPriorityMap()Ljava/util/Map;

    .line 220
    .line 221
    .line 222
    move-result-object v2

    .line 223
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 224
    .line 225
    .line 226
    move-result-object v2

    .line 227
    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    .line 228
    .line 229
    .line 230
    move-result v3

    .line 231
    if-eqz v3, :cond_f2

    .line 232
    .line 233
    const-string v2, "CloudBackupSettingsHelper"

    .line 234
    .line 235
    const-string v3, "Priority list is empty."

    .line 236
    .line 237
    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    .line 239
    .line 240
    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 241
    .line 242
    goto :goto_107

    .line 243
    :cond_f2
    new-instance v3, Ljava/util/HashMap;

    .line 244
    .line 245
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 246
    .line 247
    .line 248
    new-instance v4, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper$$ExternalSyntheticLambda0;

    .line 249
    .line 250
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 251
    .line 252
    .line 253
    iput-object v0, v4, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;

    .line 254
    .line 255
    iput-object v3, v4, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper$$ExternalSyntheticLambda0;->f$1:Ljava/util/Map;

    .line 256
    .line 257
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 258
    .line 259
    .line 260
    invoke-interface {v2, v4}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 261
    .line 262
    .line 263
    move-object v2, v3

    .line 264
    :goto_107
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 265
    .line 266
    .line 267
    iget-object v3, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 268
    .line 269
    check-cast v3, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 270
    .line 271
    invoke-static {v3}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->-$$Nest$mgetMutablePriorityListMap(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;)Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 272
    .line 273
    .line 274
    move-result-object v3

    .line 275
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->putAll(Ljava/util/Map;)V

    .line 276
    .line 277
    .line 278
    iget-object v0, v0, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 279
    .line 280
    const-string v2, "auto_delete_duration_records_key"

    .line 281
    .line 282
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object v0

    .line 286
    if-eqz v0, :cond_129

    .line 287
    .line 288
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 289
    .line 290
    .line 291
    iget-object v2, v1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 292
    .line 293
    check-cast v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 294
    .line 295
    invoke-static {v2, v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;->-$$Nest$msetAutoDeleteFrequencyInDays(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;Ljava/lang/String;)V

    .line 296
    .line 297
    .line 298
    :cond_129
    invoke-virtual {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 299
    .line 300
    .line 301
    move-result-object v0

    .line 302
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Settings;

    .line 303
    .line 304
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 305
    .line 306
    .line 307
    move-result-object v0

    .line 308
    new-instance v1, Landroid/health/connect/backuprestore/GetLatestMetadataForBackupResponse;

    .line 309
    .line 310
    new-instance v2, Landroid/health/connect/backuprestore/BackupMetadata;

    .line 311
    .line 312
    invoke-direct {v2, v0}, Landroid/health/connect/backuprestore/BackupMetadata;-><init>([B)V

    .line 313
    .line 314
    .line 315
    const/4 v0, 0x4

    .line 316
    invoke-direct {v1, v0, v2}, Landroid/health/connect/backuprestore/GetLatestMetadataForBackupResponse;-><init>(ILandroid/health/connect/backuprestore/BackupMetadata;)V

    .line 317
    .line 318
    .line 319
    invoke-interface {p0, v1}, Landroid/health/connect/aidl/IGetLatestMetadataForBackupResponseCallback;->onResult(Landroid/health/connect/backuprestore/GetLatestMetadataForBackupResponse;)V

    .line 320
    .line 321
    .line 322
    return-void

    .line 323
    :cond_142
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 324
    .line 325
    const-string v0, "getLatestMetadataForBackup is not supported."

    .line 326
    .line 327
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 328
    .line 329
    .line 330
    throw p0

    .line 331
    :pswitch_14a
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 332
    .line 333
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 334
    .line 335
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 336
    .line 337
    iget v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 338
    .line 339
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 340
    .line 341
    check-cast p0, Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback;

    .line 342
    .line 343
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 344
    .line 345
    .line 346
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 347
    .line 348
    const-string v5, "Caller does not have android.permission.MANAGE_HEALTH_DATA"

    .line 349
    .line 350
    invoke-virtual {v1, v3, v2, v4, v5}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 351
    .line 352
    .line 353
    new-instance v1, Landroid/health/connect/HealthConnectOnboardingState;

    .line 354
    .line 355
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mOnboardingStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 356
    .line 357
    const/4 v2, 0x1

    .line 358
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->updateAndGetOnboardingState(Z)I

    .line 359
    .line 360
    .line 361
    move-result v0

    .line 362
    invoke-direct {v1, v0}, Landroid/health/connect/HealthConnectOnboardingState;-><init>(I)V

    .line 363
    .line 364
    .line 365
    invoke-interface {p0, v1}, Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback;->onResult(Landroid/health/connect/HealthConnectOnboardingState;)V

    .line 366
    .line 367
    .line 368
    return-void

    .line 369
    :pswitch_170
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 370
    .line 371
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 372
    .line 373
    iget v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 374
    .line 375
    iget v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 376
    .line 377
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 378
    .line 379
    check-cast p0, Landroid/health/connect/exportimport/IScheduledExportStatusCallback;

    .line 380
    .line 381
    invoke-virtual {v0, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 382
    .line 383
    .line 384
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 385
    .line 386
    invoke-virtual {v7, v3, v5, v6, v2}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 387
    .line 388
    .line 389
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 390
    .line 391
    invoke-virtual {v3, v4, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 392
    .line 393
    .line 394
    move-result-object v3

    .line 395
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 396
    .line 397
    iget-object v0, v0, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 398
    .line 399
    const-string v4, "last_successful_export_key"

    .line 400
    .line 401
    invoke-virtual {v0, v4}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 402
    .line 403
    .line 404
    move-result-object v4

    .line 405
    const-string v5, "last_failed_export_key"

    .line 406
    .line 407
    invoke-virtual {v0, v5}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 408
    .line 409
    .line 410
    move-result-object v5

    .line 411
    const-string v6, "last_export_error_key"

    .line 412
    .line 413
    invoke-virtual {v0, v6}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 414
    .line 415
    .line 416
    move-result-object v6

    .line 417
    const-string v7, "export_period_key"

    .line 418
    .line 419
    invoke-virtual {v0, v7}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 420
    .line 421
    .line 422
    move-result-object v7

    .line 423
    const-string v8, "next_export_sequential_number_key"

    .line 424
    .line 425
    invoke-virtual {v0, v8}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 426
    .line 427
    .line 428
    move-result-object v8

    .line 429
    const-string v9, "export_uri_key"

    .line 430
    .line 431
    invoke-virtual {v0, v9}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 432
    .line 433
    .line 434
    move-result-object v9

    .line 435
    if-eqz v9, :cond_1c1

    .line 436
    .line 437
    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 438
    .line 439
    .line 440
    move-result-object v9

    .line 441
    invoke-static {v3, v9}, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->getExportAppName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    .line 442
    .line 443
    .line 444
    move-result-object v10

    .line 445
    invoke-static {v3, v9}, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->getExportFileName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    .line 446
    .line 447
    .line 448
    move-result-object v9

    .line 449
    goto :goto_1c3

    .line 450
    :cond_1c1
    move-object v9, v2

    .line 451
    move-object v10, v9

    .line 452
    :goto_1c3
    const-string v11, "last_successful_export_uri_key"

    .line 453
    .line 454
    invoke-virtual {v0, v11}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 455
    .line 456
    .line 457
    move-result-object v0

    .line 458
    if-eqz v0, :cond_1d8

    .line 459
    .line 460
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 461
    .line 462
    .line 463
    move-result-object v0

    .line 464
    invoke-static {v3, v0}, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->getExportAppName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    .line 465
    .line 466
    .line 467
    move-result-object v11

    .line 468
    invoke-static {v3, v0}, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->getExportFileName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    .line 469
    .line 470
    .line 471
    move-result-object v0

    .line 472
    goto :goto_1da

    .line 473
    :cond_1d8
    move-object v0, v2

    .line 474
    move-object v11, v0

    .line 475
    :goto_1da
    new-instance v3, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;

    .line 476
    .line 477
    invoke-direct {v3}, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;-><init>()V

    .line 478
    .line 479
    .line 480
    if-nez v4, :cond_1e3

    .line 481
    .line 482
    move-object v4, v2

    .line 483
    goto :goto_1eb

    .line 484
    :cond_1e3
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 485
    .line 486
    .line 487
    move-result-wide v12

    .line 488
    invoke-static {v12, v13}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 489
    .line 490
    .line 491
    move-result-object v4

    .line 492
    :goto_1eb
    invoke-virtual {v3, v4}, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;->setLastSuccessfulExportTime(Ljava/time/Instant;)Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;

    .line 493
    .line 494
    .line 495
    move-result-object v3

    .line 496
    if-nez v5, :cond_1f2

    .line 497
    .line 498
    goto :goto_1fa

    .line 499
    :cond_1f2
    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 500
    .line 501
    .line 502
    move-result-wide v4

    .line 503
    invoke-static {v4, v5}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 504
    .line 505
    .line 506
    move-result-object v2

    .line 507
    :goto_1fa
    invoke-virtual {v3, v2}, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;->setLastFailedExportTime(Ljava/time/Instant;)Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;

    .line 508
    .line 509
    .line 510
    move-result-object v2

    .line 511
    if-nez v6, :cond_202

    .line 512
    .line 513
    move v3, v1

    .line 514
    goto :goto_206

    .line 515
    :cond_202
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 516
    .line 517
    .line 518
    move-result v3

    .line 519
    :goto_206
    invoke-virtual {v2, v3}, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;->setDataExportError(I)Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;

    .line 520
    .line 521
    .line 522
    move-result-object v2

    .line 523
    if-nez v8, :cond_20e

    .line 524
    .line 525
    move v3, v1

    .line 526
    goto :goto_212

    .line 527
    :cond_20e
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 528
    .line 529
    .line 530
    move-result v3

    .line 531
    :goto_212
    invoke-virtual {v2, v3}, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;->setNextExportSequentialNumber(I)Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;

    .line 532
    .line 533
    .line 534
    move-result-object v2

    .line 535
    if-nez v7, :cond_219

    .line 536
    .line 537
    goto :goto_21d

    .line 538
    :cond_219
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 539
    .line 540
    .line 541
    move-result v1

    .line 542
    :goto_21d
    invoke-virtual {v2, v1}, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;->setPeriodInDays(I)Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;

    .line 543
    .line 544
    .line 545
    move-result-object v1

    .line 546
    invoke-virtual {v1, v0}, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;->setLastExportFileName(Ljava/lang/String;)Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;

    .line 547
    .line 548
    .line 549
    move-result-object v0

    .line 550
    invoke-virtual {v0, v11}, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;->setLastExportAppName(Ljava/lang/String;)Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;

    .line 551
    .line 552
    .line 553
    move-result-object v0

    .line 554
    invoke-virtual {v0, v9}, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;->setNextExportFileName(Ljava/lang/String;)Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;

    .line 555
    .line 556
    .line 557
    move-result-object v0

    .line 558
    invoke-virtual {v0, v10}, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;->setNextExportAppName(Ljava/lang/String;)Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;

    .line 559
    .line 560
    .line 561
    move-result-object v0

    .line 562
    invoke-virtual {v0}, Landroid/health/connect/exportimport/ScheduledExportStatus$Builder;->build()Landroid/health/connect/exportimport/ScheduledExportStatus;

    .line 563
    .line 564
    .line 565
    move-result-object v0

    .line 566
    invoke-interface {p0, v0}, Landroid/health/connect/exportimport/IScheduledExportStatusCallback;->onResult(Landroid/health/connect/exportimport/ScheduledExportStatus;)V

    .line 567
    .line 568
    .line 569
    return-void

    .line 570
    :pswitch_239
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 571
    .line 572
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 573
    .line 574
    iget v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 575
    .line 576
    iget v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 577
    .line 578
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 579
    .line 580
    check-cast p0, Landroid/health/connect/exportimport/IQueryDocumentProvidersCallback;

    .line 581
    .line 582
    invoke-virtual {v0, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 583
    .line 584
    .line 585
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 586
    .line 587
    invoke-virtual {v7, v3, v5, v6, v2}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 588
    .line 589
    .line 590
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 591
    .line 592
    invoke-virtual {v0, v4, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 593
    .line 594
    .line 595
    move-result-object v0

    .line 596
    new-instance v2, Ljava/util/ArrayList;

    .line 597
    .line 598
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 599
    .line 600
    .line 601
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 602
    .line 603
    .line 604
    move-result-object v3

    .line 605
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 606
    .line 607
    .line 608
    move-result-object v0

    .line 609
    new-instance v4, Landroid/content/Intent;

    .line 610
    .line 611
    const-string v5, "android.content.action.DOCUMENTS_PROVIDER"

    .line 612
    .line 613
    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 614
    .line 615
    .line 616
    invoke-virtual {v3, v4, v1}, Landroid/content/pm/PackageManager;->queryIntentContentProviders(Landroid/content/Intent;I)Ljava/util/List;

    .line 617
    .line 618
    .line 619
    move-result-object v3

    .line 620
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 621
    .line 622
    .line 623
    move-result-object v3

    .line 624
    :cond_26f
    :goto_26f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 625
    .line 626
    .line 627
    move-result v4

    .line 628
    if-eqz v4, :cond_285

    .line 629
    .line 630
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 631
    .line 632
    .line 633
    move-result-object v4

    .line 634
    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 635
    .line 636
    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    .line 637
    .line 638
    iget-object v4, v4, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    .line 639
    .line 640
    if-eqz v4, :cond_26f

    .line 641
    .line 642
    invoke-static {v2, v0, v4, v1}, Lcom/android/server/healthconnect/exportimport/DocumentProvidersManager;->readDocumentProviders(Ljava/util/ArrayList;Landroid/content/ContentResolver;Ljava/lang/String;I)V

    .line 643
    .line 644
    .line 645
    goto :goto_26f

    .line 646
    :cond_285
    invoke-interface {p0, v2}, Landroid/health/connect/exportimport/IQueryDocumentProvidersCallback;->onResult(Ljava/util/List;)V

    .line 647
    .line 648
    .line 649
    return-void

    .line 650
    :pswitch_289
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 651
    .line 652
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 653
    .line 654
    iget v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 655
    .line 656
    iget v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 657
    .line 658
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 659
    .line 660
    check-cast p0, Landroid/health/connect/exportimport/IImportStatusCallback;

    .line 661
    .line 662
    invoke-virtual {v0, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 663
    .line 664
    .line 665
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 666
    .line 667
    invoke-virtual {v4, v3, v5, v6, v2}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 668
    .line 669
    .line 670
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 671
    .line 672
    iget-object v0, v0, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 673
    .line 674
    const-string v2, "import_state_key"

    .line 675
    .line 676
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 677
    .line 678
    .line 679
    move-result-object v0

    .line 680
    new-instance v2, Landroid/health/connect/exportimport/ImportStatus;

    .line 681
    .line 682
    if-nez v0, :cond_2ac

    .line 683
    .line 684
    goto :goto_2b0

    .line 685
    :cond_2ac
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 686
    .line 687
    .line 688
    move-result v1

    .line 689
    :goto_2b0
    invoke-direct {v2, v1}, Landroid/health/connect/exportimport/ImportStatus;-><init>(I)V

    .line 690
    .line 691
    .line 692
    invoke-interface {p0, v2}, Landroid/health/connect/exportimport/IImportStatusCallback;->onResult(Landroid/health/connect/exportimport/ImportStatus;)V

    .line 693
    .line 694
    .line 695
    return-void

    .line 696
    :pswitch_2b7
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 697
    .line 698
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 699
    .line 700
    iget v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 701
    .line 702
    iget v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 703
    .line 704
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 705
    .line 706
    check-cast p0, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 707
    .line 708
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 709
    .line 710
    .line 711
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 712
    .line 713
    invoke-virtual {v6, v3, v4, v5, v2}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 714
    .line 715
    .line 716
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mExportManager:Lcom/android/server/healthconnect/exportimport/ExportManager;

    .line 717
    .line 718
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->runExport(Landroid/os/UserHandle;)Z

    .line 719
    .line 720
    .line 721
    invoke-interface {p0}, Landroid/health/connect/aidl/IEmptyResponseCallback;->onResult()V

    .line 722
    .line 723
    .line 724
    return-void

    .line 725
    :pswitch_data_2d4
    .packed-switch 0x0
        :pswitch_2b7
        :pswitch_289
        :pswitch_239
        :pswitch_170
        :pswitch_14a
        :pswitch_4e
        :pswitch_28
    .end packed-switch
.end method
