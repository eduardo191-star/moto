.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;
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

.field public synthetic f$4:I

.field public synthetic f$5:Ljava/lang/Object;

.field public synthetic f$6:Ljava/lang/Object;

.field public synthetic f$7:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->$r8$classId:I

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
    .registers 16

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_114

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$1:Landroid/os/UserHandle;

    .line 9
    .line 10
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$2:I

    .line 11
    .line 12
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$3:Landroid/content/AttributionSource;

    .line 13
    .line 14
    iget v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$4:I

    .line 15
    .line 16
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$5:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v4, Landroid/health/connect/aidl/RecordsParcel;

    .line 19
    .line 20
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$6:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v5, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 23
    .line 24
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$7:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p0, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 27
    .line 28
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1, v2, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 32
    .line 33
    .line 34
    const-string v0, "android.permission.MANAGE_HEALTH_DATA"

    .line 35
    .line 36
    invoke-virtual {v1, v0, v2, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    if-nez v0, :cond_76

    .line 41
    .line 42
    invoke-virtual {v4}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsSize()Ljava/util/List;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-virtual {v4}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsChunkSize()J

    .line 47
    .line 48
    .line 49
    move-result-wide v8

    .line 50
    invoke-virtual {v1, v0, v8, v9}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceMemoryRateLimit(Ljava/util/List;J)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v4}, Landroid/health/connect/aidl/RecordsParcel;->getRecords()Ljava/util/List;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    iput v3, v5, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 62
    .line 63
    invoke-virtual {v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 64
    .line 65
    .line 66
    iget-object v3, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 67
    .line 68
    invoke-interface {v3, v2}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 69
    .line 70
    .line 71
    move-result v3

    .line 72
    invoke-virtual {v4}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsChunkSize()J

    .line 73
    .line 74
    .line 75
    move-result-wide v8

    .line 76
    move-object v4, v5

    .line 77
    move-wide v5, v8

    .line 78
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;J)V

    .line 79
    .line 80
    .line 81
    iget-object v2, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 82
    .line 83
    invoke-virtual {v2, v0, v7}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceRecordsWritePermissions(Ljava/util/List;Landroid/content/AttributionSource;)V

    .line 84
    .line 85
    .line 86
    iget-object v2, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 87
    .line 88
    invoke-virtual {v7}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    iget-object v5, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 96
    .line 97
    invoke-virtual {v5, v0, v7}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->collectExtraWritePermissionStateMapping(Ljava/util/List;Landroid/content/AttributionSource;)Landroid/util/ArrayMap;

    .line 98
    .line 99
    .line 100
    move-result-object v5

    .line 101
    const/4 v6, 0x1

    .line 102
    invoke-virtual {v2, v3, v0, v5, v6}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->updateRecords(Ljava/lang/String;Ljava/util/List;Landroid/util/ArrayMap;Z)Ljava/util/List;

    .line 103
    .line 104
    .line 105
    invoke-static {p0, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndReturnResult(Landroid/health/connect/aidl/IEmptyResponseCallback;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v7}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    invoke-virtual {v1, p0, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->logRecordTypeSpecificUpsertMetrics(Ljava/lang/String;Ljava/util/List;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v4, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setDataTypesFromRecordInternals(Ljava/util/List;)V

    .line 116
    .line 117
    .line 118
    return-void

    .line 119
    :cond_76
    new-instance p0, Ljava/lang/SecurityException;

    .line 120
    .line 121
    const-string v0, "Apps with android.permission.MANAGE_HEALTH_DATA permission are not allowed to insert records"

    .line 122
    .line 123
    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    throw p0

    .line 127
    :pswitch_7e
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 128
    .line 129
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$1:Landroid/os/UserHandle;

    .line 130
    .line 131
    iget v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$2:I

    .line 132
    .line 133
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$3:Landroid/content/AttributionSource;

    .line 134
    .line 135
    iget v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$4:I

    .line 136
    .line 137
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$5:Ljava/lang/Object;

    .line 138
    .line 139
    move-object v6, v0

    .line 140
    check-cast v6, Ljava/lang/String;

    .line 141
    .line 142
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$6:Ljava/lang/Object;

    .line 143
    .line 144
    move-object v7, v0

    .line 145
    check-cast v7, Ljava/util/Map;

    .line 146
    .line 147
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$7:Ljava/lang/Object;

    .line 148
    .line 149
    move-object v8, p0

    .line 150
    check-cast v8, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 151
    .line 152
    invoke-virtual/range {v1 .. v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$recordMatchmakingDenial$58(Landroid/os/UserHandle;ILandroid/content/AttributionSource;ILjava/lang/String;Ljava/util/Map;Landroid/health/connect/aidl/IEmptyResponseCallback;)V

    .line 153
    .line 154
    .line 155
    return-void

    .line 156
    :pswitch_9b
    iget-object v9, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 157
    .line 158
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$1:Landroid/os/UserHandle;

    .line 159
    .line 160
    iget v10, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$2:I

    .line 161
    .line 162
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$3:Landroid/content/AttributionSource;

    .line 163
    .line 164
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$4:I

    .line 165
    .line 166
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$5:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast v3, Landroid/health/connect/aidl/RecordsParcel;

    .line 169
    .line 170
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$6:Ljava/lang/Object;

    .line 171
    .line 172
    move-object v12, v4

    .line 173
    check-cast v12, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 174
    .line 175
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$7:Ljava/lang/Object;

    .line 176
    .line 177
    check-cast p0, Landroid/health/connect/aidl/IInsertRecordsResponseCallback;

    .line 178
    .line 179
    invoke-virtual {v9, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 180
    .line 181
    .line 182
    invoke-virtual {v9, v10, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 183
    .line 184
    .line 185
    const-string v0, "android.permission.MANAGE_HEALTH_DATA"

    .line 186
    .line 187
    invoke-virtual {v9, v0, v10, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 188
    .line 189
    .line 190
    move-result v0

    .line 191
    if-nez v0, :cond_10c

    .line 192
    .line 193
    invoke-virtual {v3}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsSize()Ljava/util/List;

    .line 194
    .line 195
    .line 196
    move-result-object v0

    .line 197
    invoke-virtual {v3}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsChunkSize()J

    .line 198
    .line 199
    .line 200
    move-result-wide v4

    .line 201
    invoke-virtual {v9, v0, v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceMemoryRateLimit(Ljava/util/List;J)V

    .line 202
    .line 203
    .line 204
    invoke-virtual {v3}, Landroid/health/connect/aidl/RecordsParcel;->getRecords()Ljava/util/List;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 209
    .line 210
    .line 211
    move-result v2

    .line 212
    iput v2, v12, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 213
    .line 214
    invoke-virtual {v9}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 215
    .line 216
    .line 217
    iget-object v2, v9, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 218
    .line 219
    invoke-interface {v2, v10}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 220
    .line 221
    .line 222
    move-result v11

    .line 223
    invoke-virtual {v3}, Landroid/health/connect/aidl/RecordsParcel;->getRecordsChunkSize()J

    .line 224
    .line 225
    .line 226
    move-result-wide v13

    .line 227
    invoke-virtual/range {v9 .. v14}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;J)V

    .line 228
    .line 229
    .line 230
    iget-object v2, v9, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 231
    .line 232
    invoke-virtual {v2, v0, v1}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceRecordsWritePermissions(Ljava/util/List;Landroid/content/AttributionSource;)V

    .line 233
    .line 234
    .line 235
    iget-object v2, v9, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 236
    .line 237
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 238
    .line 239
    .line 240
    move-result-object v3

    .line 241
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    .line 243
    .line 244
    iget-object v4, v9, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 245
    .line 246
    invoke-virtual {v4, v0, v1}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->collectExtraWritePermissionStateMapping(Ljava/util/List;Landroid/content/AttributionSource;)Landroid/util/ArrayMap;

    .line 247
    .line 248
    .line 249
    move-result-object v4

    .line 250
    const/4 v5, 0x1

    .line 251
    invoke-virtual {v2, v3, v0, v4, v5}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->insertRecords(Ljava/lang/String;Ljava/util/List;Landroid/util/ArrayMap;Z)Ljava/util/List;

    .line 252
    .line 253
    .line 254
    move-result-object v2

    .line 255
    invoke-static {p0, v2, v12}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndReturnResult(Landroid/health/connect/aidl/IInsertRecordsResponseCallback;Ljava/util/List;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 256
    .line 257
    .line 258
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object p0

    .line 262
    invoke-virtual {v9, p0, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->logRecordTypeSpecificUpsertMetrics(Ljava/lang/String;Ljava/util/List;)V

    .line 263
    .line 264
    .line 265
    invoke-virtual {v12, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setDataTypesFromRecordInternals(Ljava/util/List;)V

    .line 266
    .line 267
    .line 268
    return-void

    .line 269
    :cond_10c
    new-instance p0, Ljava/lang/SecurityException;

    .line 270
    .line 271
    const-string v0, "Apps with android.permission.MANAGE_HEALTH_DATA permission are not allowed to insert records"

    .line 272
    .line 273
    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 274
    .line 275
    .line 276
    throw p0

    .line 277
    :pswitch_data_114
    .packed-switch 0x0
        :pswitch_9b
        :pswitch_7e
    .end packed-switch
.end method
