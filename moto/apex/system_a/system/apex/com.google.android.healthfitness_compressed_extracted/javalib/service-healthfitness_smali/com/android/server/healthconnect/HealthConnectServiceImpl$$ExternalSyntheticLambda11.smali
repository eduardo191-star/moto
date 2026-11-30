.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;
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


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->$r8$classId:I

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
    .registers 11

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->$r8$classId:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 5
    .line 6
    packed-switch v0, :pswitch_data_140

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 10
    .line 11
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$1:Landroid/os/UserHandle;

    .line 12
    .line 13
    iget v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$2:I

    .line 14
    .line 15
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$3:Landroid/content/AttributionSource;

    .line 16
    .line 17
    iget v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$4:I

    .line 18
    .line 19
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$5:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v7, Landroid/health/connect/aidl/UpdatePriorityRequestParcel;

    .line 22
    .line 23
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$6:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast p0, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 26
    .line 27
    invoke-virtual {v0, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 31
    .line 32
    .line 33
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 34
    .line 35
    invoke-virtual {v3, v2, v6, v4, v1}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 39
    .line 40
    .line 41
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 42
    .line 43
    invoke-virtual {v7}, Landroid/health/connect/aidl/UpdatePriorityRequestParcel;->getDataCategory()I

    .line 44
    .line 45
    .line 46
    move-result v1

    .line 47
    invoke-virtual {v7}, Landroid/health/connect/aidl/UpdatePriorityRequestParcel;->getPackagePriorityOrder()Ljava/util/List;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->setPriorityOrder(ILjava/util/List;)V

    .line 52
    .line 53
    .line 54
    invoke-interface {p0}, Landroid/health/connect/aidl/IEmptyResponseCallback;->onResult()V

    .line 55
    .line 56
    .line 57
    return-void

    .line 58
    :pswitch_39
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 59
    .line 60
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$1:Landroid/os/UserHandle;

    .line 61
    .line 62
    iget v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$2:I

    .line 63
    .line 64
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$3:Landroid/content/AttributionSource;

    .line 65
    .line 66
    iget v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$4:I

    .line 67
    .line 68
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$6:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast v7, Ljava/lang/String;

    .line 71
    .line 72
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$5:Ljava/lang/Object;

    .line 73
    .line 74
    check-cast p0, Landroid/health/connect/aidl/IApplicationInfoResponseCallback;

    .line 75
    .line 76
    invoke-virtual {v0, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v0, v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 80
    .line 81
    .line 82
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 83
    .line 84
    invoke-virtual {v3, v2, v6, v4, v1}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 88
    .line 89
    .line 90
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 91
    .line 92
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 93
    .line 94
    .line 95
    new-instance v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 96
    .line 97
    const-string v3, "medical_data_source_table"

    .line 98
    .line 99
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    const/4 v3, 0x1

    .line 103
    iput-boolean v3, v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 104
    .line 105
    const-string v4, "app_info_id"

    .line 106
    .line 107
    invoke-static {v4}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 108
    .line 109
    .line 110
    move-result-object v5

    .line 111
    iput-object v5, v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 112
    .line 113
    new-instance v5, Ljava/util/HashSet;

    .line 114
    .line 115
    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 116
    .line 117
    .line 118
    iget-object v1, v1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 119
    .line 120
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 121
    .line 122
    .line 123
    move-result-object v1

    .line 124
    :try_start_7b
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 125
    .line 126
    .line 127
    move-result v2

    .line 128
    if-eqz v2, :cond_99

    .line 129
    .line 130
    :cond_81
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 131
    .line 132
    .line 133
    move-result v2

    .line 134
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    .line 135
    .line 136
    .line 137
    move-result-wide v8

    .line 138
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 139
    .line 140
    .line 141
    move-result-object v2

    .line 142
    invoke-interface {v5, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 143
    .line 144
    .line 145
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    .line 146
    .line 147
    .line 148
    move-result v2
    :try_end_94
    .catchall {:try_start_7b .. :try_end_94} :catchall_97

    .line 149
    if-nez v2, :cond_81

    .line 150
    .line 151
    goto :goto_99

    .line 152
    :catchall_97
    move-exception p0

    .line 153
    goto :goto_dc

    .line 154
    :cond_99
    :goto_99
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 155
    .line 156
    .line 157
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 158
    .line 159
    invoke-virtual {v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 160
    .line 161
    .line 162
    move-result-object v1

    .line 163
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 164
    .line 165
    .line 166
    move-result-object v1

    .line 167
    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 168
    .line 169
    .line 170
    move-result-object v1

    .line 171
    new-instance v2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda9;

    .line 172
    .line 173
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 174
    .line 175
    .line 176
    iput-object v5, v2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda9;->f$0:Ljava/util/Set;

    .line 177
    .line 178
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 179
    .line 180
    .line 181
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 182
    .line 183
    .line 184
    move-result-object v1

    .line 185
    new-instance v2, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda8;

    .line 186
    .line 187
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda8;-><init>(I)V

    .line 188
    .line 189
    .line 190
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 191
    .line 192
    .line 193
    move-result-object v1

    .line 194
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 195
    .line 196
    .line 197
    move-result-object v2

    .line 198
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object v1

    .line 202
    check-cast v1, Ljava/util/List;

    .line 203
    .line 204
    new-instance v2, Landroid/health/connect/aidl/ApplicationInfoResponseParcel;

    .line 205
    .line 206
    invoke-direct {v2, v1}, Landroid/health/connect/aidl/ApplicationInfoResponseParcel;-><init>(Ljava/util/List;)V

    .line 207
    .line 208
    .line 209
    invoke-virtual {v0, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getMaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    invoke-virtual {v2, v0}, Landroid/health/connect/aidl/ApplicationInfoResponseParcel;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/ApplicationInfoResponseParcel;

    .line 214
    .line 215
    .line 216
    move-result-object v0

    .line 217
    invoke-interface {p0, v0}, Landroid/health/connect/aidl/IApplicationInfoResponseCallback;->onResult(Landroid/health/connect/aidl/ApplicationInfoResponseParcel;)V

    .line 218
    .line 219
    .line 220
    return-void

    .line 221
    :goto_dc
    if-eqz v1, :cond_e6

    .line 222
    .line 223
    :try_start_de
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_e1
    .catchall {:try_start_de .. :try_end_e1} :catchall_e2

    .line 224
    .line 225
    .line 226
    goto :goto_e6

    .line 227
    :catchall_e2
    move-exception v0

    .line 228
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 229
    .line 230
    .line 231
    :cond_e6
    :goto_e6
    throw p0

    .line 232
    :pswitch_e7
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 233
    .line 234
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$1:Landroid/os/UserHandle;

    .line 235
    .line 236
    iget v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$2:I

    .line 237
    .line 238
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$3:Landroid/content/AttributionSource;

    .line 239
    .line 240
    iget v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$4:I

    .line 241
    .line 242
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$5:Ljava/lang/Object;

    .line 243
    .line 244
    check-cast v7, Landroid/health/connect/aidl/IRecordTypeInfoResponseCallback;

    .line 245
    .line 246
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$6:Ljava/lang/Object;

    .line 247
    .line 248
    check-cast p0, Ljava/lang/String;

    .line 249
    .line 250
    invoke-virtual {v0, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 251
    .line 252
    .line 253
    invoke-virtual {v0, v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 254
    .line 255
    .line 256
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 257
    .line 258
    invoke-virtual {v3, v2, v6, v4, v1}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 259
    .line 260
    .line 261
    invoke-virtual {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 262
    .line 263
    .line 264
    new-instance v1, Landroid/health/connect/aidl/RecordTypeInfoResponseParcel;

    .line 265
    .line 266
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 267
    .line 268
    invoke-virtual {v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 269
    .line 270
    .line 271
    move-result-object v2

    .line 272
    new-instance v3, Landroid/util/ArrayMap;

    .line 273
    .line 274
    invoke-interface {v2}, Ljava/util/Map;->size()I

    .line 275
    .line 276
    .line 277
    move-result v4

    .line 278
    invoke-direct {v3, v4}, Landroid/util/ArrayMap;-><init>(I)V

    .line 279
    .line 280
    .line 281
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 282
    .line 283
    invoke-virtual {v4}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getRecordTypesToContributingPackagesMap()Ljava/util/Map;

    .line 284
    .line 285
    .line 286
    move-result-object v4

    .line 287
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 288
    .line 289
    .line 290
    move-result-object v2

    .line 291
    new-instance v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda98;

    .line 292
    .line 293
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 294
    .line 295
    .line 296
    iput-object v4, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda98;->f$0:Ljava/util/Map;

    .line 297
    .line 298
    iput-object v3, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda98;->f$1:Ljava/util/Map;

    .line 299
    .line 300
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 301
    .line 302
    .line 303
    invoke-interface {v2, v5}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    .line 304
    .line 305
    .line 306
    invoke-direct {v1, v3}, Landroid/health/connect/aidl/RecordTypeInfoResponseParcel;-><init>(Ljava/util/Map;)V

    .line 307
    .line 308
    .line 309
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getMaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 310
    .line 311
    .line 312
    move-result-object p0

    .line 313
    invoke-virtual {v1, p0}, Landroid/health/connect/aidl/RecordTypeInfoResponseParcel;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/RecordTypeInfoResponseParcel;

    .line 314
    .line 315
    .line 316
    move-result-object p0

    .line 317
    invoke-interface {v7, p0}, Landroid/health/connect/aidl/IRecordTypeInfoResponseCallback;->onResult(Landroid/health/connect/aidl/RecordTypeInfoResponseParcel;)V

    .line 318
    .line 319
    .line 320
    return-void

    .line 321
    :pswitch_data_140
    .packed-switch 0x0
        :pswitch_e7
        :pswitch_39
    .end packed-switch
.end method
