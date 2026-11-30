.class public final Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

.field public mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

.field public mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

.field public mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

.field public mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

.field public mRecordProtoConverter:Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;

.field public mRecordTypes:Ljava/util/List;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# virtual methods
.method public final getChangesAndTokenFromDataTables(IJLjava/lang/String;)Landroid/health/connect/backuprestore/GetChangesForBackupResponse;
    .registers 15

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 4
    .line 5
    if-nez p4, :cond_5e

    .line 6
    .line 7
    iget-object p4, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    .line 8
    .line 9
    invoke-virtual {p4}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;->getLatestRowId()J

    .line 10
    .line 11
    .line 12
    move-result-wide v2

    .line 13
    sget-object p4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 14
    .line 15
    iget-object v4, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mRecordTypes:Ljava/util/List;

    .line 16
    .line 17
    iget-object v5, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

    .line 18
    .line 19
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    new-instance v6, Landroid/content/ContentValues;

    .line 23
    .line 24
    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 25
    .line 26
    .line 27
    const-string v7, ","

    .line 28
    .line 29
    invoke-static {v7, p4}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v7

    .line 33
    const-string v8, "packages_to_filter"

    .line 34
    .line 35
    invoke-virtual {v6, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    const-string v7, "record_types"

    .line 39
    .line 40
    invoke-static {v4}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->flattenIntCollection(Ljava/util/Collection;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    invoke-virtual {v6, v7, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const-string v4, "package_name"

    .line 48
    .line 49
    const-string v7, ""

    .line 50
    .line 51
    invoke-virtual {v6, v4, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    const-string v4, "row_id_change_logs_table"

    .line 55
    .line 56
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    invoke-virtual {v6, v4, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 61
    .line 62
    .line 63
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    if-eqz v2, :cond_4d

    .line 68
    .line 69
    const-string v2, "medical_resource_types"

    .line 70
    .line 71
    invoke-static {p4}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->flattenIntCollection(Ljava/util/Collection;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object p4

    .line 75
    invoke-virtual {v6, v2, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    :cond_4d
    iget-object p4, v5, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 79
    .line 80
    new-instance v2, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 81
    .line 82
    const-string v3, "change_log_request_table"

    .line 83
    .line 84
    invoke-direct {v2, v3, v6}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {p4, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 88
    .line 89
    .line 90
    move-result-wide v2

    .line 91
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p4

    .line 95
    :cond_5e
    new-instance v2, Ljava/util/ArrayList;

    .line 96
    .line 97
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 98
    .line 99
    .line 100
    iget-object v3, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mRecordTypes:Ljava/util/List;

    .line 101
    .line 102
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 103
    .line 104
    .line 105
    move-result-object v3

    .line 106
    const/16 v4, 0x3e8

    .line 107
    .line 108
    move v5, v4

    .line 109
    :cond_6c
    :goto_6c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 110
    .line 111
    .line 112
    move-result v6

    .line 113
    if-eqz v6, :cond_11b

    .line 114
    .line 115
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v6

    .line 119
    check-cast v6, Ljava/lang/Integer;

    .line 120
    .line 121
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 122
    .line 123
    .line 124
    move-result v7

    .line 125
    invoke-virtual {v1, v7}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 126
    .line 127
    .line 128
    move-result-object v7

    .line 129
    iget-object v7, v7, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 130
    .line 131
    if-eqz p1, :cond_8b

    .line 132
    .line 133
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 134
    .line 135
    .line 136
    move-result v8

    .line 137
    if-eq v8, p1, :cond_8b

    .line 138
    .line 139
    goto :goto_6c

    .line 140
    :cond_8b
    invoke-virtual {v7}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getExtraReadPermissions()Ljava/util/List;

    .line 141
    .line 142
    .line 143
    move-result-object v8

    .line 144
    invoke-static {v8}, Ljava/util/Set;->copyOf(Ljava/util/Collection;)Ljava/util/Set;

    .line 145
    .line 146
    .line 147
    :cond_92
    if-lez v5, :cond_119

    .line 148
    .line 149
    new-instance p1, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;

    .line 150
    .line 151
    iget-object v8, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 152
    .line 153
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 154
    .line 155
    .line 156
    move-result-object v8

    .line 157
    invoke-interface {v8, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    move-result-object v8

    .line 161
    check-cast v8, Ljava/lang/Class;

    .line 162
    .line 163
    invoke-direct {p1, v8}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;-><init>(Ljava/lang/Class;)V

    .line 164
    .line 165
    .line 166
    invoke-virtual {p1, v5}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;->setPageSize(I)Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;

    .line 167
    .line 168
    .line 169
    move-result-object p1

    .line 170
    invoke-virtual {p1, p2, p3}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;->setPageToken(J)Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;

    .line 171
    .line 172
    .line 173
    move-result-object p1

    .line 174
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;->build()Landroid/health/connect/ReadRecordsRequestUsingFilters;

    .line 175
    .line 176
    .line 177
    move-result-object p1

    .line 178
    iget-object p2, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 179
    .line 180
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->toReadRecordsRequestParcel()Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    .line 181
    .line 182
    .line 183
    move-result-object p1

    .line 184
    const/4 p3, 0x0

    .line 185
    invoke-virtual {p2, v0, p1, p3}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecordsUnrestricted(Lcom/android/server/healthconnect/storage/TransactionManager;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/util/Map;)Landroid/util/Pair;

    .line 186
    .line 187
    .line 188
    move-result-object p1

    .line 189
    iget-object p2, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 190
    .line 191
    check-cast p2, Ljava/util/List;

    .line 192
    .line 193
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 194
    .line 195
    .line 196
    move-result-object p2

    .line 197
    new-instance p3, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda2;

    .line 198
    .line 199
    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    .line 200
    .line 201
    .line 202
    iput-object p0, p3, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;

    .line 203
    .line 204
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 205
    .line 206
    .line 207
    invoke-interface {p2, p3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 208
    .line 209
    .line 210
    move-result-object p2

    .line 211
    invoke-interface {p2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 212
    .line 213
    .line 214
    move-result-object p2

    .line 215
    invoke-interface {v2, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 216
    .line 217
    .line 218
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 219
    .line 220
    check-cast p1, Landroid/health/connect/PageTokenWrapper;

    .line 221
    .line 222
    invoke-virtual {p1}, Landroid/health/connect/PageTokenWrapper;->encode()J

    .line 223
    .line 224
    .line 225
    move-result-wide p2

    .line 226
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 227
    .line 228
    .line 229
    move-result p1

    .line 230
    rsub-int v5, p1, 0x3e8

    .line 231
    .line 232
    iget p1, v7, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 233
    .line 234
    sget-object v8, Landroid/health/connect/PageTokenWrapper;->EMPTY_PAGE_TOKEN:Landroid/health/connect/PageTokenWrapper;

    .line 235
    .line 236
    invoke-virtual {v8}, Landroid/health/connect/PageTokenWrapper;->encode()J

    .line 237
    .line 238
    .line 239
    move-result-wide v8

    .line 240
    cmp-long v8, p2, v8

    .line 241
    .line 242
    if-nez v8, :cond_92

    .line 243
    .line 244
    iget-object p1, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mRecordTypes:Ljava/util/List;

    .line 245
    .line 246
    invoke-interface {p1, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 247
    .line 248
    .line 249
    move-result p1

    .line 250
    add-int/lit8 p1, p1, 0x1

    .line 251
    .line 252
    iget-object v6, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mRecordTypes:Ljava/util/List;

    .line 253
    .line 254
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 255
    .line 256
    .line 257
    move-result v6

    .line 258
    if-lt p1, v6, :cond_105

    .line 259
    .line 260
    const/4 p1, 0x0

    .line 261
    goto :goto_119

    .line 262
    :cond_105
    iget-object v6, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mRecordTypes:Ljava/util/List;

    .line 263
    .line 264
    invoke-interface {v6, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    move-result-object p1

    .line 268
    check-cast p1, Ljava/lang/Integer;

    .line 269
    .line 270
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 271
    .line 272
    .line 273
    move-result p1

    .line 274
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 275
    .line 276
    .line 277
    move-result-object p1

    .line 278
    iget-object p1, p1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 279
    .line 280
    iget p1, p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 281
    .line 282
    :cond_119
    :goto_119
    if-gtz v5, :cond_6c

    .line 283
    .line 284
    :cond_11b
    invoke-static {v0, p1, p2, p3, p4}, Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper;->getBackupChangeTokenRowId(Lcom/android/server/healthconnect/storage/TransactionManager;IJLjava/lang/String;)Ljava/lang/String;

    .line 285
    .line 286
    .line 287
    move-result-object p0

    .line 288
    new-instance p1, Landroid/health/connect/backuprestore/GetChangesForBackupResponse;

    .line 289
    .line 290
    const/4 p2, 0x4

    .line 291
    invoke-direct {p1, p2, v2, p0}, Landroid/health/connect/backuprestore/GetChangesForBackupResponse;-><init>(ILjava/util/List;Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    return-object p1
.end method

.method public final getIncrementalChanges(Ljava/lang/String;)Landroid/health/connect/backuprestore/GetChangesForBackupResponse;
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 6
    .line 7
    if-eqz p1, :cond_a0

    .line 8
    .line 9
    const-string v3, ""

    .line 10
    .line 11
    invoke-virtual {v1, v3, p1}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->getRequest(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    new-instance v4, Landroid/health/connect/changelog/ChangeLogsRequest$Builder;

    .line 16
    .line 17
    invoke-direct {v4, p1}, Landroid/health/connect/changelog/ChangeLogsRequest$Builder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v4}, Landroid/health/connect/changelog/ChangeLogsRequest$Builder;->build()Landroid/health/connect/changelog/ChangeLogsRequest;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    iget-object v4, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    .line 25
    .line 26
    iget-object v5, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 27
    .line 28
    invoke-virtual {v4, v5, v3, p1, v1}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;->getChangeLogs(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;Landroid/health/connect/changelog/ChangeLogsRequest;Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;)Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    iget-object v1, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mRecordTypeToUpsertedUuids:Ljava/util/Map;

    .line 33
    .line 34
    invoke-virtual {v0, v2, v1}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecordsUnrestricted(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/util/Map;)Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    new-instance v3, Ljava/util/ArrayList;

    .line 39
    .line 40
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 41
    .line 42
    .line 43
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    :cond_2e
    :goto_2e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 48
    .line 49
    .line 50
    move-result v5

    .line 51
    if-eqz v5, :cond_4a

    .line 52
    .line 53
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v5

    .line 57
    check-cast v5, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 58
    .line 59
    instance-of v6, v5, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 60
    .line 61
    if-eqz v6, :cond_2e

    .line 62
    .line 63
    check-cast v5, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 64
    .line 65
    invoke-virtual {v5}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->getCompletedExerciseSessionId()Ljava/util/UUID;

    .line 66
    .line 67
    .line 68
    move-result-object v5

    .line 69
    if-eqz v5, :cond_2e

    .line 70
    .line 71
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    goto :goto_2e

    .line 75
    :cond_4a
    const/16 v4, 0x25

    .line 76
    .line 77
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 78
    .line 79
    .line 80
    move-result-object v4

    .line 81
    invoke-static {v4, v3}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 82
    .line 83
    .line 84
    move-result-object v3

    .line 85
    invoke-virtual {v0, v2, v3}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecordsUnrestricted(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/util/Map;)Ljava/util/List;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 90
    .line 91
    .line 92
    new-instance v0, Ljava/util/ArrayList;

    .line 93
    .line 94
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda2;

    .line 99
    .line 100
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 101
    .line 102
    .line 103
    iput-object p0, v3, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;

    .line 104
    .line 105
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 106
    .line 107
    .line 108
    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 117
    .line 118
    .line 119
    iget-object p0, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mDeletedLogs:Ljava/util/List;

    .line 120
    .line 121
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    new-instance v1, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda0;

    .line 126
    .line 127
    const/4 v3, 0x0

    .line 128
    invoke-direct {v1, v3}, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 129
    .line 130
    .line 131
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 132
    .line 133
    .line 134
    move-result-object p0

    .line 135
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 140
    .line 141
    .line 142
    sget-object p0, Landroid/health/connect/PageTokenWrapper;->EMPTY_PAGE_TOKEN:Landroid/health/connect/PageTokenWrapper;

    .line 143
    .line 144
    invoke-virtual {p0}, Landroid/health/connect/PageTokenWrapper;->encode()J

    .line 145
    .line 146
    .line 147
    move-result-wide v4

    .line 148
    iget-object p0, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mNextPageToken:Ljava/lang/String;

    .line 149
    .line 150
    invoke-static {v2, v3, v4, v5, p0}, Lcom/android/server/healthconnect/backuprestore/BackupChangeTokenHelper;->getBackupChangeTokenRowId(Lcom/android/server/healthconnect/storage/TransactionManager;IJLjava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object p0

    .line 154
    new-instance p1, Landroid/health/connect/backuprestore/GetChangesForBackupResponse;

    .line 155
    .line 156
    const/4 v1, 0x4

    .line 157
    invoke-direct {p1, v1, v0, p0}, Landroid/health/connect/backuprestore/GetChangesForBackupResponse;-><init>(ILjava/util/List;Ljava/lang/String;)V

    .line 158
    .line 159
    .line 160
    return-object p1

    .line 161
    :cond_a0
    const-string p0, "No proper change logs token"

    .line 162
    .line 163
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    const/4 p0, 0x0

    .line 167
    return-object p0
.end method

.method public final isChangeLogsTokenValid(Ljava/lang/String;)Z
    .registers 12

    .line 1
    const-string v0, "The number of matched change logs is: "

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "CloudBackupRestoreDatabaseHelper"

    .line 5
    .line 6
    if-nez p1, :cond_d

    .line 7
    .line 8
    const-string p0, "No change logs token found."

    .line 9
    .line 10
    invoke-static {v2, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 11
    .line 12
    .line 13
    return v1

    .line 14
    :cond_d
    iget-object v3, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

    .line 15
    .line 16
    const-string v4, ""

    .line 17
    .line 18
    invoke-virtual {v3, v4, p1}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->getRequest(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    iget-wide v3, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mRowIdChangeLogs:J

    .line 23
    .line 24
    const-wide/16 v5, 0x0

    .line 25
    .line 26
    cmp-long p1, v3, v5

    .line 27
    .line 28
    const/4 v7, 0x1

    .line 29
    if-nez p1, :cond_29

    .line 30
    .line 31
    iget-object p1, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    .line 32
    .line 33
    invoke-virtual {p1}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;->getLatestRowId()J

    .line 34
    .line 35
    .line 36
    move-result-wide v8

    .line 37
    cmp-long p1, v8, v5

    .line 38
    .line 39
    if-nez p1, :cond_29

    .line 40
    .line 41
    return v7

    .line 42
    :cond_29
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 43
    .line 44
    sget-object v5, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->OR:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 45
    .line 46
    invoke-direct {p1, v5}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 47
    .line 48
    .line 49
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v5

    .line 53
    const-string v6, "row_id"

    .line 54
    .line 55
    invoke-virtual {p1, v6, v5}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    const-wide/16 v8, 0x1

    .line 59
    .line 60
    add-long/2addr v3, v8

    .line 61
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v3

    .line 65
    invoke-virtual {p1, v6, v3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    new-instance v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 69
    .line 70
    const-string v4, "change_logs_table"

    .line 71
    .line 72
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    iput-object p1, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 76
    .line 77
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 78
    .line 79
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    :try_start_52
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    .line 84
    .line 85
    .line 86
    move-result p1

    .line 87
    new-instance v3, Ljava/lang/StringBuilder;

    .line 88
    .line 89
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_65
    .catchall {:try_start_52 .. :try_end_65} :catchall_6c

    .line 100
    .line 101
    .line 102
    if-lt p1, v7, :cond_68

    .line 103
    .line 104
    move v1, v7

    .line 105
    :cond_68
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 106
    .line 107
    .line 108
    return v1

    .line 109
    :catchall_6c
    move-exception p1

    .line 110
    if-eqz p0, :cond_77

    .line 111
    .line 112
    :try_start_6f
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_72
    .catchall {:try_start_6f .. :try_end_72} :catchall_73

    .line 113
    .line 114
    .line 115
    goto :goto_77

    .line 116
    :catchall_73
    move-exception p0

    .line 117
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 118
    .line 119
    .line 120
    :cond_77
    :goto_77
    throw p1
.end method
