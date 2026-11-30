.class public final Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

.field public mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

.field public mReadAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;


# direct methods
.method public static populateInternalRecordsWithExtraData(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/util/List;Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;)V
    .registers 6

    .line 1
    iget-object v0, p2, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;->mReadTableRequest:Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mExtraReadRequests:Ljava/util/List;

    .line 4
    .line 5
    if-nez v0, :cond_7

    .line 6
    .line 7
    goto :goto_28

    .line 8
    :cond_7
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_28

    .line 17
    .line 18
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 23
    .line 24
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    iget-object v2, p2, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 29
    .line 30
    if-eqz v2, :cond_23

    .line 31
    .line 32
    invoke-virtual {v2, v1, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->readExtraData(Landroid/database/Cursor;Ljava/util/List;)V

    .line 33
    .line 34
    .line 35
    goto :goto_b

    .line 36
    :cond_23
    const-string p0, "Extra read request with no attached record helper."

    .line 37
    .line 38
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    :cond_28
    :goto_28
    return-void
.end method


# virtual methods
.method public final maybeRecordAccessLogs(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;Z)V
    .registers 6

    .line 1
    if-nez p5, :cond_3

    .line 2
    .line 3
    return-void

    .line 4
    :cond_3
    new-instance p5, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda2;

    .line 5
    .line 6
    invoke-direct {p5}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p0, p5, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 10
    .line 11
    iput-object p2, p5, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    .line 12
    .line 13
    iput-object p4, p5, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda2;->f$2:Ljava/util/List;

    .line 14
    .line 15
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 19
    .line 20
    .line 21
    move-result-object p4

    .line 22
    invoke-virtual {p5, p4}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda2;->run(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 30
    .line 31
    const/4 p4, 0x2

    .line 32
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->recordAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;I)V

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public final readRecords(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/util/Set;Ljava/util/Set;JZZZLjava/util/Map;)Landroid/util/Pair;
    .registers 23

    .line 1
    invoke-virtual {p3}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordType()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 6
    .line 7
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iget-object v2, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 12
    .line 13
    iget-object v8, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 14
    .line 15
    move-object v4, p2

    .line 16
    move-object v3, p3

    .line 17
    move-wide/from16 v6, p6

    .line 18
    .line 19
    move/from16 v5, p10

    .line 20
    .line 21
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getReadTableWhereClause(Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/lang/String;ZJLcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    move-object v4, v2

    .line 26
    move-object/from16 v2, p5

    .line 27
    .line 28
    invoke-virtual {v4, v1, v2, v5}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->addCustomReadTableWhereClauses(Lcom/android/server/healthconnect/storage/utils/WhereClauses;Ljava/util/Set;Z)V

    .line 29
    .line 30
    .line 31
    new-instance v10, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 32
    .line 33
    invoke-virtual {v4}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-direct {v10, v2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v4}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getJoinForReadRequest()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    iput-object v2, v10, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 45
    .line 46
    iput-object v1, v10, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 47
    .line 48
    invoke-virtual {v4, p3}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getOrderByClause(Landroid/health/connect/aidl/ReadRecordsRequestParcel;)Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    iput-object v1, v10, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 53
    .line 54
    invoke-virtual {p3}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordIdFiltersParcel()Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    if-nez v1, :cond_53

    .line 59
    .line 60
    invoke-virtual {p3}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPageToken()J

    .line 61
    .line 62
    .line 63
    move-result-wide v1

    .line 64
    invoke-virtual {p3}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->isAscending()Z

    .line 65
    .line 66
    .line 67
    move-result v5

    .line 68
    invoke-static {v1, v2, v5}, Landroid/health/connect/PageTokenWrapper;->from(JZ)Landroid/health/connect/PageTokenWrapper;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    invoke-virtual {v1}, Landroid/health/connect/PageTokenWrapper;->offset()I

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    invoke-virtual {p3}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPageSize()I

    .line 77
    .line 78
    .line 79
    move-result v2

    .line 80
    add-int/2addr v2, v1

    .line 81
    add-int/lit8 v2, v2, 0x1

    .line 82
    .line 83
    goto :goto_55

    .line 84
    :cond_53
    const/16 v2, 0x1388

    .line 85
    .line 86
    :goto_55
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    iput-object v1, v10, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 91
    .line 92
    move-object v3, p3

    .line 93
    move-object v7, p4

    .line 94
    move-wide/from16 v5, p6

    .line 95
    .line 96
    move-object v2, v4

    .line 97
    move-object v9, v8

    .line 98
    move-object v4, p2

    .line 99
    move/from16 v8, p8

    .line 100
    .line 101
    invoke-virtual/range {v2 .. v9}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getExtraDataReadRequests(Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/lang/String;JLjava/util/Set;ZLcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Ljava/util/List;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    move-object v8, v9

    .line 106
    new-instance v3, Ljava/util/ArrayList;

    .line 107
    .line 108
    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 109
    .line 110
    .line 111
    iput-object v3, v10, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mExtraReadRequests:Ljava/util/List;

    .line 112
    .line 113
    new-instance v1, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;

    .line 114
    .line 115
    invoke-direct {v1, v10, v2}, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;-><init>(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {p3}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordIdFiltersParcel()Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 119
    .line 120
    .line 121
    move-result-object v3

    .line 122
    if-eqz v3, :cond_9c

    .line 123
    .line 124
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 125
    .line 126
    .line 127
    move-result-object p3

    .line 128
    invoke-static {p3}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 129
    .line 130
    .line 131
    move-result-object p3

    .line 132
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    move-object p4, p1

    .line 137
    move-object/from16 p5, p2

    .line 138
    .line 139
    move-object/from16 p6, p3

    .line 140
    .line 141
    move/from16 p8, p9

    .line 142
    .line 143
    move-object/from16 p7, v0

    .line 144
    .line 145
    move-object p3, p0

    .line 146
    invoke-virtual/range {p3 .. p8}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecords(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;Z)Ljava/util/List;

    .line 147
    .line 148
    .line 149
    move-result-object p0

    .line 150
    sget-object p1, Landroid/health/connect/PageTokenWrapper;->EMPTY_PAGE_TOKEN:Landroid/health/connect/PageTokenWrapper;

    .line 151
    .line 152
    invoke-static {p0, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    return-object p0

    .line 157
    :cond_9c
    invoke-virtual {p3}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPageToken()J

    .line 158
    .line 159
    .line 160
    move-result-wide v3

    .line 161
    invoke-virtual {p3}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->isAscending()Z

    .line 162
    .line 163
    .line 164
    move-result v5

    .line 165
    invoke-static {v3, v4, v5}, Landroid/health/connect/PageTokenWrapper;->from(JZ)Landroid/health/connect/PageTokenWrapper;

    .line 166
    .line 167
    .line 168
    move-result-object v6

    .line 169
    invoke-virtual {p3}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPageSize()I

    .line 170
    .line 171
    .line 172
    move-result v5

    .line 173
    invoke-virtual {p1, v10}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 174
    .line 175
    .line 176
    move-result-object v4

    .line 177
    :try_start_b0
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 178
    .line 179
    move-object/from16 v7, p11

    .line 180
    .line 181
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getNextInternalRecordsPageAndToken(Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;Landroid/database/Cursor;ILandroid/health/connect/PageTokenWrapper;Ljava/util/Map;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Landroid/util/Pair;

    .line 182
    .line 183
    .line 184
    move-result-object v2

    .line 185
    iget-object p3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 186
    .line 187
    check-cast p3, Ljava/util/List;

    .line 188
    .line 189
    invoke-static {p1, p3, v1}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->populateInternalRecordsWithExtraData(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/util/List;Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;)V
    :try_end_bf
    .catchall {:try_start_b0 .. :try_end_bf} :catchall_dc

    .line 190
    .line 191
    .line 192
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 193
    .line 194
    .line 195
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 196
    .line 197
    .line 198
    move-result-object p3

    .line 199
    invoke-static {p3}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 200
    .line 201
    .line 202
    move-result-object p3

    .line 203
    iget-object v0, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 204
    .line 205
    check-cast v0, Ljava/util/List;

    .line 206
    .line 207
    move-object p4, p1

    .line 208
    move-object/from16 p5, p2

    .line 209
    .line 210
    move-object/from16 p6, p3

    .line 211
    .line 212
    move/from16 p8, p9

    .line 213
    .line 214
    move-object/from16 p7, v0

    .line 215
    .line 216
    move-object p3, p0

    .line 217
    invoke-virtual/range {p3 .. p8}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->maybeRecordAccessLogs(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;Z)V

    .line 218
    .line 219
    .line 220
    return-object v2

    .line 221
    :catchall_dc
    move-exception v0

    .line 222
    move-object p0, v0

    .line 223
    if-eqz v4, :cond_e9

    .line 224
    .line 225
    :try_start_e0
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_e3
    .catchall {:try_start_e0 .. :try_end_e3} :catchall_e4

    .line 226
    .line 227
    .line 228
    goto :goto_e9

    .line 229
    :catchall_e4
    move-exception v0

    .line 230
    move-object p1, v0

    .line 231
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 232
    .line 233
    .line 234
    :cond_e9
    :goto_e9
    throw p0
.end method

.method public final readRecords(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;JZZ)Ljava/util/List;
    .registers 12

    move-object v0, p4

    .line 235
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 236
    new-instance v1, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object p0, v1, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    iput-object p4, v1, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$1:Ljava/util/List;

    iput-object p2, v1, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iput-wide p6, v1, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$3:J

    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$4:Ljava/util/Set;

    iput-object p5, v1, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$5:Ljava/util/Set;

    iput-boolean p8, v1, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$6:Z

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-interface {p3, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 237
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p3

    move p5, p9

    .line 238
    invoke-virtual/range {p0 .. p5}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecords(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final readRecords(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;Z)Ljava/util/List;
    .registers 14

    move-object v0, p4

    .line 239
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 240
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_63

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;

    .line 241
    iget-object v2, v1, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 242
    iget-object v3, v1, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;->mReadTableRequest:Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 243
    invoke-virtual {p1, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    move-result-object v3

    .line 244
    :try_start_1e
    iget-object v4, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    iget-object v5, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 245
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 246
    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v6

    const v7, 0x186a0

    if-gt v6, v7, :cond_4f

    .line 247
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 248
    :goto_33
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_42

    const/4 v7, 0x0

    .line 249
    invoke-virtual {v2, v3, v7, v4, v5}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getRecord(Landroid/database/Cursor;Ljava/util/Map;Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v7

    .line 250
    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_33

    .line 251
    :cond_42
    invoke-static {p1, v6, v1}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->populateInternalRecordsWithExtraData(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/util/List;Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;)V

    .line 252
    invoke-interface {p4, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_48
    .catchall {:try_start_1e .. :try_end_48} :catchall_4c

    .line 253
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    goto :goto_a

    :catchall_4c
    move-exception v0

    move-object p0, v0

    goto :goto_57

    .line 254
    :cond_4f
    :try_start_4f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Too many records in the cursor. Max allowed: 100000"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_57
    .catchall {:try_start_4f .. :try_end_57} :catchall_4c

    :goto_57
    if-eqz v3, :cond_62

    .line 255
    :try_start_59
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_5d

    goto :goto_62

    :catchall_5d
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_62
    :goto_62
    throw p0

    .line 256
    :cond_63
    invoke-virtual/range {p0 .. p5}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->maybeRecordAccessLogs(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Ljava/util/Set;Ljava/util/List;Z)V

    return-object p4
.end method

.method public final readRecordsUnrestricted(Lcom/android/server/healthconnect/storage/TransactionManager;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/util/Map;)Landroid/util/Pair;
    .registers 16

    .line 107
    new-instance v4, Ljava/util/HashSet;

    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 108
    invoke-virtual {p2}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordType()I

    move-result v1

    .line 109
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    move-result-object v1

    .line 110
    iget-object v1, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 111
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getExtraReadPermissions()Ljava/util/List;

    move-result-object v1

    invoke-direct {v4, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 112
    new-instance v5, Ljava/util/HashSet;

    .line 113
    invoke-virtual {p2}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordType()I

    move-result v1

    .line 114
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    move-result-object v0

    .line 115
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 116
    invoke-virtual {v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getGranularReadPermissions()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 117
    const-string v2, ""

    const-wide/16 v6, -0x1

    const/4 v8, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v11, p3

    invoke-virtual/range {v0 .. v11}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecords(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/util/Set;Ljava/util/Set;JZZZLjava/util/Map;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public final readRecordsUnrestricted(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/util/Map;)Ljava/util/List;
    .registers 14

    .line 1
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 10
    .line 11
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 15
    .line 16
    const/4 v4, 0x3

    .line 17
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iput-object v2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;->f$0:Ljava/lang/Object;

    .line 21
    .line 22
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 23
    .line 24
    .line 25
    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    new-instance v3, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda0;

    .line 30
    .line 31
    const/4 v5, 0x0

    .line 32
    invoke-direct {v3, v5}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 33
    .line 34
    .line 35
    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    move-object v5, v0

    .line 48
    check-cast v5, Ljava/util/Set;

    .line 49
    .line 50
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 59
    .line 60
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;-><init>(I)V

    .line 61
    .line 62
    .line 63
    iput-object v2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;->f$0:Ljava/lang/Object;

    .line 64
    .line 65
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 66
    .line 67
    .line 68
    invoke-interface {v0, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    new-instance v2, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda0;

    .line 73
    .line 74
    const/4 v3, 0x1

    .line 75
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 76
    .line 77
    .line 78
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    move-object v6, v0

    .line 91
    check-cast v6, Ljava/util/Set;

    .line 92
    .line 93
    const/4 v9, 0x1

    .line 94
    const/4 v10, 0x0

    .line 95
    const-string v3, ""

    .line 96
    .line 97
    const-wide/16 v7, -0x1

    .line 98
    .line 99
    move-object v1, p0

    .line 100
    move-object v2, p1

    .line 101
    move-object v4, p2

    .line 102
    invoke-virtual/range {v1 .. v10}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecords(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;JZZ)Ljava/util/List;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    return-object v0
.end method
