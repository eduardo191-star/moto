.class public abstract Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final UNIQUE_COLUMNS_INFO:Ljava/util/List;


# instance fields
.field public final mRecordIdentifier:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 1
    new-instance v0, Landroid/util/Pair;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    const-string v2, "dedupe_hash"

    .line 9
    .line 10
    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    new-instance v2, Landroid/util/Pair;

    .line 14
    .line 15
    const-string v3, "uuid"

    .line 16
    .line 17
    invoke-direct {v2, v3, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    invoke-static {v0, v2}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    sput-object v0, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 25
    .line 26
    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 5
    .line 6
    return-void
.end method

.method public static populateWithTablesNames(Lcom/android/server/healthconnect/storage/request/CreateTableRequest;Ljava/util/List;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mTableName:Ljava/lang/String;

    .line 2
    .line 3
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 7
    .line 8
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_1b

    .line 17
    .line 18
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 23
    .line 24
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->populateWithTablesNames(Lcom/android/server/healthconnect/storage/request/CreateTableRequest;Ljava/util/List;)V

    .line 25
    .line 26
    .line 27
    goto :goto_b

    .line 28
    :cond_1b
    return-void
.end method


# virtual methods
.method public addAdditionalDeletionFilters(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;Ljava/util/Set;)V
    .registers 3

    .line 1
    return-void
.end method

.method public addCustomReadTableWhereClauses(Lcom/android/server/healthconnect/storage/utils/WhereClauses;Ljava/util/Set;Z)V
    .registers 4

    .line 1
    return-void
.end method

.method public abstract applyGeneratedLocalTimeUpgrade(Landroid/database/sqlite/SQLiteDatabase;)V
.end method

.method public deriveAggregate(Landroid/database/Cursor;Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;Lcom/android/server/healthconnect/storage/TransactionManager;)[D
    .registers 4

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public enforcePreUpsertChecks(Ljava/util/List;Lcom/android/server/healthconnect/storage/TransactionManager;)V
    .registers 3

    .line 1
    return-void
.end method

.method public getAggregateParams(Landroid/health/connect/datatypes/AggregationType;)Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;
    .registers 2

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public final getAggregateRecordRequest(Landroid/health/connect/datatypes/AggregationType;Ljava/lang/String;Ljava/util/List;Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;JZ)Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;
    .registers 26

    .line 1
    move-object/from16 v1, p5

    .line 2
    .line 3
    move-object/from16 v2, p6

    .line 4
    .line 5
    move-object/from16 v3, p8

    .line 6
    .line 7
    move/from16 v4, p11

    .line 8
    .line 9
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getAggregateParams(Landroid/health/connect/datatypes/AggregationType;)Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;

    .line 10
    .line 11
    .line 12
    move-result-object v5

    .line 13
    iget v6, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 14
    .line 15
    if-eqz v5, :cond_104

    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getStartTimeColumnName()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v7

    .line 21
    if-eqz v4, :cond_1f

    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getLocalStartTimeColumnName()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v8

    .line 27
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getLocalEndTimeColumnName()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v9

    .line 31
    goto :goto_3a

    .line 32
    :cond_1f
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getSampleTimestampsColumnName()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v8

    .line 36
    if-eqz v8, :cond_2a

    .line 37
    .line 38
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getSampleTimestampsColumnName()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v8

    .line 42
    goto :goto_2b

    .line 43
    :cond_2a
    move-object v8, v7

    .line 44
    :goto_2b
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getSampleTimestampsColumnName()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v9

    .line 48
    if-eqz v9, :cond_36

    .line 49
    .line 50
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getSampleTimestampsColumnName()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v9

    .line 54
    goto :goto_3a

    .line 55
    :cond_36
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getEndTimeColumnName()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v9

    .line 59
    :goto_3a
    iput-object v8, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mTimeColumnName:Ljava/lang/String;

    .line 60
    .line 61
    iput-object v9, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mExtraTimeColumnName:Ljava/lang/String;

    .line 62
    .line 63
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getZoneOffsetColumnName()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v10

    .line 67
    iput-object v10, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mTimeOffsetColumnName:Ljava/lang/String;

    .line 68
    .line 69
    invoke-virtual {p1}, Landroid/health/connect/datatypes/AggregationType;->getAggregateOperationType()I

    .line 70
    .line 71
    .line 72
    move-result v10

    .line 73
    invoke-virtual {v1, v6, v10}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->supportsPriority(II)Z

    .line 74
    .line 75
    .line 76
    move-result v10

    .line 77
    const-string v11, "app_info_id"

    .line 78
    .line 79
    if-eqz v10, :cond_61

    .line 80
    .line 81
    const-string v10, "end_time"

    .line 82
    .line 83
    const-string v12, "last_modified_time"

    .line 84
    .line 85
    filled-new-array {v7, v10, v11, v12}, [Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v10

    .line 89
    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 90
    .line 91
    .line 92
    move-result-object v10

    .line 93
    iget-object v12, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mColumnsToFetch:Ljava/util/List;

    .line 94
    .line 95
    invoke-interface {v12, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 96
    .line 97
    .line 98
    :cond_61
    invoke-virtual {v1, v6}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 99
    .line 100
    .line 101
    move-result-object v6

    .line 102
    iget-boolean v6, v6, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mIsDerived:Z

    .line 103
    .line 104
    if-eqz v6, :cond_72

    .line 105
    .line 106
    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 107
    .line 108
    .line 109
    move-result-object v6

    .line 110
    iget-object v7, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mColumnsToFetch:Ljava/util/List;

    .line 111
    .line 112
    invoke-interface {v7, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 113
    .line 114
    .line 115
    :cond_72
    new-instance v6, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 116
    .line 117
    sget-object v7, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 118
    .line 119
    invoke-direct {v6, v7}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 120
    .line 121
    .line 122
    move-object/from16 v7, p3

    .line 123
    .line 124
    invoke-virtual {v2, v7}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoIds(Ljava/util/List;)Ljava/util/List;

    .line 125
    .line 126
    .line 127
    move-result-object v7

    .line 128
    invoke-virtual {v6, v11, v7}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 129
    .line 130
    .line 131
    move-object/from16 v7, p2

    .line 132
    .line 133
    invoke-virtual {v2, v7}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 134
    .line 135
    .line 136
    move-result-wide v10

    .line 137
    move-wide/from16 v12, p9

    .line 138
    .line 139
    invoke-virtual {p0, v10, v11, v12, v13}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getFilterByStartAccessDateWhereClauses(JJ)Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 140
    .line 141
    .line 142
    move-result-object v7

    .line 143
    filled-new-array {v7}, [Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 144
    .line 145
    .line 146
    move-result-object v7

    .line 147
    invoke-virtual {v6, v7}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addNestedWhereClauses([Lcom/android/server/healthconnect/storage/utils/WhereClauses;)V

    .line 148
    .line 149
    .line 150
    iget-wide v10, v3, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mEndTime:J

    .line 151
    .line 152
    iget-object v7, v6, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->mClauses:Ljava/util/List;

    .line 153
    .line 154
    new-instance v12, Ljava/lang/StringBuilder;

    .line 155
    .line 156
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 157
    .line 158
    .line 159
    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    .line 161
    .line 162
    const-string v13, " < "

    .line 163
    .line 164
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    .line 166
    .line 167
    invoke-virtual {v12, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 168
    .line 169
    .line 170
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object v10

    .line 174
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    iget-wide v10, v3, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mStartTime:J

    .line 178
    .line 179
    if-eqz v9, :cond_b8

    .line 180
    .line 181
    invoke-virtual {v6, v9, v10, v11}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereGreaterThanOrEqualClause(Ljava/lang/String;J)V

    .line 182
    .line 183
    .line 184
    goto :goto_bb

    .line 185
    :cond_b8
    invoke-virtual {v6, v8, v10, v11}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereGreaterThanOrEqualClause(Ljava/lang/String;J)V

    .line 186
    .line 187
    .line 188
    :goto_bb
    new-instance v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;

    .line 189
    .line 190
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 191
    .line 192
    .line 193
    iget-object v8, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mTableName:Ljava/lang/String;

    .line 194
    .line 195
    iput-object v8, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTableName:Ljava/lang/String;

    .line 196
    .line 197
    iget-object v8, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mColumnsToFetch:Ljava/util/List;

    .line 198
    .line 199
    iput-object v8, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mColumnNamesToAggregate:Ljava/util/List;

    .line 200
    .line 201
    iget-object v8, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mTimeColumnName:Ljava/lang/String;

    .line 202
    .line 203
    iput-object v8, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTimeColumnName:Ljava/lang/String;

    .line 204
    .line 205
    iput-object p1, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAggregationType:Landroid/health/connect/datatypes/AggregationType;

    .line 206
    .line 207
    iput-object p0, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 208
    .line 209
    iget-object p0, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mJoin:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 210
    .line 211
    iput-object p0, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mSqlJoin:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 212
    .line 213
    iget-object p0, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mPriorityAggregationExtraParams:Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

    .line 214
    .line 215
    iput-object p0, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mPriorityParams:Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

    .line 216
    .line 217
    iput-object v6, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 218
    .line 219
    new-instance p0, Ljava/util/ArrayList;

    .line 220
    .line 221
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 222
    .line 223
    .line 224
    iput-object p0, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAdditionalColumnsToFetch:Ljava/util/List;

    .line 225
    .line 226
    iget-object v0, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mTimeOffsetColumnName:Ljava/lang/String;

    .line 227
    .line 228
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    .line 230
    .line 231
    invoke-interface {p0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 232
    .line 233
    .line 234
    iget-object v0, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mExtraTimeColumnName:Ljava/lang/String;

    .line 235
    .line 236
    if-eqz v0, :cond_f0

    .line 237
    .line 238
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    .line 240
    .line 241
    :cond_f0
    iput-boolean v4, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mUseLocalTime:Z

    .line 242
    .line 243
    move-object/from16 p0, p4

    .line 244
    .line 245
    iput-object p0, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 246
    .line 247
    iput-object v1, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 248
    .line 249
    iput-object v2, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 250
    .line 251
    move-object/from16 p0, p7

    .line 252
    .line 253
    iput-object p0, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 254
    .line 255
    iput-object v3, v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTimeSplits:Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;

    .line 256
    .line 257
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 258
    .line 259
    .line 260
    return-object v7

    .line 261
    :cond_104
    new-instance p0, Ljava/lang/NullPointerException;

    .line 262
    .line 263
    new-instance v1, Ljava/lang/StringBuilder;

    .line 264
    .line 265
    const-string v2, "Unsupported aggregation requested for "

    .line 266
    .line 267
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 271
    .line 272
    .line 273
    const-string v0, " from "

    .line 274
    .line 275
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    .line 277
    .line 278
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object v0

    .line 285
    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 286
    .line 287
    .line 288
    throw p0
.end method

.method public getAllGranularWritePermissionsForHelper()Ljava/util/Set;
    .registers 1

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 2
    .line 3
    return-object p0
.end method

.method public getChildTableCreateRequests()Ljava/util/List;
    .registers 1

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public getChildTableUpsertRequests(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;
    .registers 2

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public getChildTablesWithRowsToBeDeletedDuringUpdate(Landroid/util/ArrayMap;)Ljava/util/List;
    .registers 3

    .line 1
    new-instance p1, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getChildTableCreateRequests()Ljava/util/List;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_1d

    .line 19
    .line 20
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 25
    .line 26
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->populateWithTablesNames(Lcom/android/server/healthconnect/storage/request/CreateTableRequest;Ljava/util/List;)V

    .line 27
    .line 28
    .line 29
    goto :goto_d

    .line 30
    :cond_1d
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    new-instance p1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper$$ExternalSyntheticLambda1;

    .line 35
    .line 36
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 37
    .line 38
    .line 39
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0
.end method

.method public final getCreateTableRequest()Lcom/android/server/healthconnect/storage/request/CreateTableRequest;
    .registers 11

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    new-instance v2, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 10
    .line 11
    .line 12
    new-instance v3, Landroid/util/Pair;

    .line 13
    .line 14
    const-string v4, "INTEGER PRIMARY KEY AUTOINCREMENT"

    .line 15
    .line 16
    const-string v5, "row_id"

    .line 17
    .line 18
    invoke-direct {v3, v5, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    new-instance v3, Landroid/util/Pair;

    .line 25
    .line 26
    const-string v4, "uuid"

    .line 27
    .line 28
    const-string v6, "BLOB NOT NULL UNIQUE"

    .line 29
    .line 30
    invoke-direct {v3, v4, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    new-instance v3, Landroid/util/Pair;

    .line 37
    .line 38
    const-string v4, "last_modified_time"

    .line 39
    .line 40
    const-string v6, "INTEGER"

    .line 41
    .line 42
    invoke-direct {v3, v4, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    new-instance v3, Landroid/util/Pair;

    .line 49
    .line 50
    const-string v4, "client_record_id"

    .line 51
    .line 52
    const-string v7, "TEXT"

    .line 53
    .line 54
    invoke-direct {v3, v4, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    new-instance v3, Landroid/util/Pair;

    .line 61
    .line 62
    const-string v4, "client_record_version"

    .line 63
    .line 64
    invoke-direct {v3, v4, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    new-instance v3, Landroid/util/Pair;

    .line 71
    .line 72
    const-string v4, "device_info_id"

    .line 73
    .line 74
    invoke-direct {v3, v4, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    new-instance v3, Landroid/util/Pair;

    .line 81
    .line 82
    const-string v7, "app_info_id"

    .line 83
    .line 84
    invoke-direct {v3, v7, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    new-instance v3, Landroid/util/Pair;

    .line 91
    .line 92
    const-string v8, "recording_method"

    .line 93
    .line 94
    invoke-direct {v3, v8, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    new-instance v3, Landroid/util/Pair;

    .line 101
    .line 102
    const-string v8, "dedupe_hash"

    .line 103
    .line 104
    const-string v9, "BLOB UNIQUE"

    .line 105
    .line 106
    invoke-direct {v3, v8, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 113
    .line 114
    .line 115
    move-result v3

    .line 116
    const-string v8, "device_data_provider_id"

    .line 117
    .line 118
    if-eqz v3, :cond_7f

    .line 119
    .line 120
    new-instance v3, Landroid/util/Pair;

    .line 121
    .line 122
    invoke-direct {v3, v8, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    :cond_7f
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getSpecificColumnInfo()Ljava/util/List;

    .line 129
    .line 130
    .line 131
    move-result-object v3

    .line 132
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 133
    .line 134
    .line 135
    invoke-direct {v0, v1, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 136
    .line 137
    .line 138
    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 139
    .line 140
    .line 141
    move-result-object v1

    .line 142
    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 143
    .line 144
    .line 145
    move-result-object v2

    .line 146
    const-string v3, "device_info_table"

    .line 147
    .line 148
    invoke-virtual {v0, v3, v1, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 149
    .line 150
    .line 151
    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 152
    .line 153
    .line 154
    move-result-object v1

    .line 155
    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 156
    .line 157
    .line 158
    move-result-object v2

    .line 159
    const-string v3, "application_info_table"

    .line 160
    .line 161
    invoke-virtual {v0, v3, v1, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 162
    .line 163
    .line 164
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 165
    .line 166
    .line 167
    move-result v1

    .line 168
    if-eqz v1, :cond_b6

    .line 169
    .line 170
    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 171
    .line 172
    .line 173
    move-result-object v1

    .line 174
    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 175
    .line 176
    .line 177
    move-result-object v2

    .line 178
    const-string v3, "device_data_provider_metadata_table"

    .line 179
    .line 180
    invoke-virtual {v0, v3, v1, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 181
    .line 182
    .line 183
    :cond_b6
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getChildTableCreateRequests()Ljava/util/List;

    .line 184
    .line 185
    .line 186
    move-result-object v1

    .line 187
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 191
    .line 192
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getGeneratedColumnInfo()Ljava/util/List;

    .line 193
    .line 194
    .line 195
    move-result-object p0

    .line 196
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    .line 198
    .line 199
    iput-object p0, v0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mGeneratedColumnInfo:Ljava/util/List;

    .line 200
    .line 201
    return-object v0
.end method

.method public final getDeleteTableRequest(Ljava/util/List;JJZJLjava/util/Set;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;
    .registers 17

    .line 1
    if-eqz p6, :cond_8

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getLocalStartTimeColumnName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p6

    .line 7
    :goto_6
    move-object v1, p6

    .line 8
    goto :goto_d

    .line 9
    :cond_8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getStartTimeColumnName()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p6

    .line 13
    goto :goto_6

    .line 14
    :goto_d
    new-instance v0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 15
    .line 16
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p6

    .line 20
    invoke-direct {v0, p6}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    move-wide v2, p2

    .line 24
    move-wide v4, p4

    .line 25
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->setTimeFilter(Ljava/lang/String;JJ)V

    .line 26
    .line 27
    .line 28
    const-string p2, "uuid"

    .line 29
    .line 30
    iput-object p2, v0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIdColumnName:Ljava/lang/String;

    .line 31
    .line 32
    const-string p2, "app_info_id"

    .line 33
    .line 34
    if-nez p1, :cond_26

    .line 35
    .line 36
    iput-object p2, v0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mPackageColumnName:Ljava/lang/String;

    .line 37
    .line 38
    goto :goto_30

    .line 39
    :cond_26
    move-object/from16 p3, p10

    .line 40
    .line 41
    invoke-virtual {p3, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoIds(Ljava/util/List;)Ljava/util/List;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    iput-object p1, v0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mPackageFilters:Ljava/util/List;

    .line 46
    .line 47
    iput-object p2, v0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mPackageColumnName:Ljava/lang/String;

    .line 48
    .line 49
    :goto_30
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isSymptomsEnabled()Z

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    if-eqz p1, :cond_39

    .line 54
    .line 55
    invoke-virtual {p0, v0, p9}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->addAdditionalDeletionFilters(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;Ljava/util/Set;)V

    .line 56
    .line 57
    .line 58
    :cond_39
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    if-eqz p1, :cond_5e

    .line 63
    .line 64
    const-wide/16 p1, 0x0

    .line 65
    .line 66
    cmp-long p1, p7, p1

    .line 67
    .line 68
    if-lez p1, :cond_5e

    .line 69
    .line 70
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 71
    .line 72
    sget-object p2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 73
    .line 74
    invoke-direct {p1, p2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 75
    .line 76
    .line 77
    const-string p2, "device_data_provider_id"

    .line 78
    .line 79
    invoke-static {p7, p8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p3

    .line 83
    invoke-virtual {p1, p2, p3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    iget-object p2, v0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mExtraWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 87
    .line 88
    filled-new-array {p1}, [Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    invoke-virtual {p2, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addNestedWhereClauses([Lcom/android/server/healthconnect/storage/utils/WhereClauses;)V

    .line 93
    .line 94
    .line 95
    :cond_5e
    new-instance p1, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;

    .line 96
    .line 97
    iget p0, p0, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 98
    .line 99
    invoke-direct {p1, v0, p0}, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;-><init>(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;I)V

    .line 100
    .line 101
    .line 102
    return-object p1
.end method

.method public getDerivedAggregateResult(Landroid/database/Cursor;Landroid/health/connect/datatypes/AggregationType;DLjava/util/Set;)Landroid/health/connect/AggregateResult;
    .registers 6

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public getEndTimeColumnName()Ljava/lang/String;
    .registers 1

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public getExtraDataReadRequests(Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/lang/String;JLjava/util/Set;ZLcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Ljava/util/List;
    .registers 8

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public getExtraDataReadRequests(Ljava/lang/String;Ljava/util/List;JLjava/util/Set;ZLcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Ljava/util/List;
    .registers 8

    .line 4
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method public getExtraReadPermissions()Ljava/util/List;
    .registers 1

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public getExtraWritePermissions()Ljava/util/List;
    .registers 1

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getFilterByStartAccessDateWhereClauses(JJ)Lcom/android/server/healthconnect/storage/utils/WhereClauses;
    .registers 7

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 2
    .line 3
    sget-object v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->OR:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "app_info_id"

    .line 9
    .line 10
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-virtual {v0, v1, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getStartTimeColumnName()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-virtual {v0, p0, p3, p4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereGreaterThanOrEqualClause(Ljava/lang/String;J)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method public abstract getGeneratedColumnInfo()Ljava/util/List;
.end method

.method public getGranularReadPermissions()Ljava/util/Set;
    .registers 1

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 2
    .line 3
    return-object p0
.end method

.method public getGranularWritePermissions(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/Set;
    .registers 2

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 2
    .line 3
    return-object p0
.end method

.method public getJoinForReadRequest()Lcom/android/server/healthconnect/storage/utils/SqlJoin;
    .registers 1

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public getLocalEndTimeColumnName()Ljava/lang/String;
    .registers 1

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public abstract getLocalStartTimeColumnName()Ljava/lang/String;
.end method

.method public abstract getMainTableName()Ljava/lang/String;
.end method

.method public final getNextInternalRecordsPageAndToken(Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;Landroid/database/Cursor;ILandroid/health/connect/PageTokenWrapper;Ljava/util/Map;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Landroid/util/Pair;
    .registers 16

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "requestSize = "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    const-string v1, "HealthConnectRecordHelper"

    .line 16
    .line 17
    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    const-wide/16 v0, -0x1

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    move-wide v4, v0

    .line 24
    move v3, v2

    .line 25
    :goto_18
    invoke-virtual {p4}, Landroid/health/connect/PageTokenWrapper;->offset()I

    .line 26
    .line 27
    .line 28
    move-result v6

    .line 29
    if-ge v3, v6, :cond_41

    .line 30
    .line 31
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    .line 32
    .line 33
    .line 34
    move-result v6

    .line 35
    if-nez v6, :cond_25

    .line 36
    .line 37
    goto :goto_41

    .line 38
    :cond_25
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getStartTimeColumnName()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v6

    .line 42
    invoke-interface {p2, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    move-result v6

    .line 46
    invoke-interface {p2, v6}, Landroid/database/Cursor;->getLong(I)J

    .line 47
    .line 48
    .line 49
    move-result-wide v6

    .line 50
    cmp-long v8, v4, v0

    .line 51
    .line 52
    if-eqz v8, :cond_3d

    .line 53
    .line 54
    cmp-long v4, v4, v6

    .line 55
    .line 56
    if-eqz v4, :cond_3d

    .line 57
    .line 58
    invoke-interface {p2}, Landroid/database/Cursor;->moveToPrevious()Z

    .line 59
    .line 60
    .line 61
    goto :goto_41

    .line 62
    :cond_3d
    add-int/lit8 v3, v3, 0x1

    .line 63
    .line 64
    move-wide v4, v6

    .line 65
    goto :goto_18

    .line 66
    :cond_41
    :goto_41
    new-instance v3, Ljava/util/ArrayList;

    .line 67
    .line 68
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 69
    .line 70
    .line 71
    sget-object v4, Landroid/health/connect/PageTokenWrapper;->EMPTY_PAGE_TOKEN:Landroid/health/connect/PageTokenWrapper;

    .line 72
    .line 73
    move v5, v2

    .line 74
    :goto_49
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    .line 75
    .line 76
    .line 77
    move-result v6

    .line 78
    if-eqz v6, :cond_7a

    .line 79
    .line 80
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getStartTimeColumnName()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v6

    .line 84
    invoke-interface {p2, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 85
    .line 86
    .line 87
    move-result v6

    .line 88
    invoke-interface {p2, v6}, Landroid/database/Cursor;->getLong(I)J

    .line 89
    .line 90
    .line 91
    move-result-wide v6

    .line 92
    cmp-long v0, v6, v0

    .line 93
    .line 94
    if-eqz v0, :cond_60

    .line 95
    .line 96
    move v5, v2

    .line 97
    :cond_60
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 98
    .line 99
    .line 100
    move-result v0

    .line 101
    if-lt v0, p3, :cond_6f

    .line 102
    .line 103
    invoke-virtual {p4}, Landroid/health/connect/PageTokenWrapper;->isAscending()Z

    .line 104
    .line 105
    .line 106
    move-result p0

    .line 107
    invoke-static {p0, v6, v7, v5}, Landroid/health/connect/PageTokenWrapper;->of(ZJI)Landroid/health/connect/PageTokenWrapper;

    .line 108
    .line 109
    .line 110
    move-result-object v4

    .line 111
    goto :goto_7a

    .line 112
    :cond_6f
    invoke-virtual {p0, p2, p5, p1, p6}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getRecord(Landroid/database/Cursor;Ljava/util/Map;Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    .line 118
    .line 119
    add-int/lit8 v5, v5, 0x1

    .line 120
    .line 121
    move-wide v0, v6

    .line 122
    goto :goto_49

    .line 123
    :cond_7a
    :goto_7a
    invoke-static {v3, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    return-object p0
.end method

.method public getNoPriorityAggregateResult(Landroid/database/Cursor;Landroid/health/connect/datatypes/AggregationType;Ljava/util/Set;)Landroid/health/connect/AggregateResult;
    .registers 4

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public final getOrderByClause(Landroid/health/connect/aidl/ReadRecordsRequestParcel;)Lcom/android/server/healthconnect/storage/utils/OrderByClause;
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordIdFiltersParcel()Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_c

    .line 6
    .line 7
    new-instance p0, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 8
    .line 9
    invoke-direct {p0}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 10
    .line 11
    .line 12
    return-object p0

    .line 13
    :cond_c
    invoke-virtual {p1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPageToken()J

    .line 14
    .line 15
    .line 16
    move-result-wide v0

    .line 17
    invoke-virtual {p1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->isAscending()Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    invoke-static {v0, v1, p1}, Landroid/health/connect/PageTokenWrapper;->from(JZ)Landroid/health/connect/PageTokenWrapper;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 26
    .line 27
    invoke-direct {v0}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getStartTimeColumnName()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-virtual {p1}, Landroid/health/connect/PageTokenWrapper;->isAscending()Z

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    invoke-virtual {v0, p0, p1}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 39
    .line 40
    .line 41
    const-string p0, "row_id"

    .line 42
    .line 43
    const/4 p1, 0x1

    .line 44
    invoke-virtual {v0, p0, p1}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 45
    .line 46
    .line 47
    return-object v0
.end method

.method public getPostUpsertCommands(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;
    .registers 2

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public getReadRequestsForRecordsModifiedByDeletion(Ljava/util/UUID;)Ljava/util/List;
    .registers 2

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public getReadRequestsForRecordsModifiedByUpsertion(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;
    .registers 2

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getReadTableWhereClause(Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/lang/String;ZJLcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Lcom/android/server/healthconnect/storage/utils/WhereClauses;
    .registers 21

    .line 1
    move-object/from16 v0, p2

    .line 2
    .line 3
    move-wide/from16 v1, p4

    .line 4
    .line 5
    move-object/from16 v3, p6

    .line 6
    .line 7
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 8
    .line 9
    .line 10
    move-result-wide v4

    .line 11
    invoke-virtual {p1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getRecordIdFiltersParcel()Landroid/health/connect/aidl/RecordIdFiltersParcel;

    .line 12
    .line 13
    .line 14
    move-result-object v6

    .line 15
    const-string v7, "app_info_id"

    .line 16
    .line 17
    sget-object v8, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 18
    .line 19
    const-string v9, "package_name"

    .line 20
    .line 21
    const-wide/16 v10, -0x1

    .line 22
    .line 23
    if-nez v6, :cond_d2

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPackageFilters()Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoIds(Ljava/util/List;)Ljava/util/List;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-interface {v0}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    if-eqz p3, :cond_36

    .line 46
    .line 47
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    :cond_36
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 56
    .line 57
    .line 58
    move-result v3

    .line 59
    const/4 v6, 0x1

    .line 60
    if-ne v3, v6, :cond_58

    .line 61
    .line 62
    const/4 v3, 0x0

    .line 63
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v3

    .line 67
    check-cast v3, Ljava/lang/Long;

    .line 68
    .line 69
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 70
    .line 71
    .line 72
    move-result-wide v12

    .line 73
    cmp-long v3, v12, v10

    .line 74
    .line 75
    if-eqz v3, :cond_4d

    .line 76
    .line 77
    goto :goto_58

    .line 78
    :cond_4d
    new-instance p0, Ljava/lang/TypeNotPresentException;

    .line 79
    .line 80
    new-instance v0, Ljava/lang/Throwable;

    .line 81
    .line 82
    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    .line 83
    .line 84
    .line 85
    invoke-direct {p0, v9, v0}, Ljava/lang/TypeNotPresentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 86
    .line 87
    .line 88
    throw p0

    .line 89
    :cond_58
    :goto_58
    new-instance v3, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 90
    .line 91
    invoke-direct {v3, v8}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v3, v7, v0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getPageToken()J

    .line 98
    .line 99
    .line 100
    move-result-wide v6

    .line 101
    invoke-virtual {p1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->isAscending()Z

    .line 102
    .line 103
    .line 104
    move-result v0

    .line 105
    invoke-static {v6, v7, v0}, Landroid/health/connect/PageTokenWrapper;->from(JZ)Landroid/health/connect/PageTokenWrapper;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    invoke-virtual {v0}, Landroid/health/connect/PageTokenWrapper;->isTimestampSet()Z

    .line 110
    .line 111
    .line 112
    move-result v6

    .line 113
    if-eqz v6, :cond_8b

    .line 114
    .line 115
    invoke-virtual {v0}, Landroid/health/connect/PageTokenWrapper;->timeMillis()J

    .line 116
    .line 117
    .line 118
    move-result-wide v6

    .line 119
    invoke-virtual {v0}, Landroid/health/connect/PageTokenWrapper;->isAscending()Z

    .line 120
    .line 121
    .line 122
    move-result v0

    .line 123
    if-eqz v0, :cond_84

    .line 124
    .line 125
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getStartTimeColumnName()Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    invoke-virtual {v3, v0, v6, v7}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereGreaterThanOrEqualClause(Ljava/lang/String;J)V

    .line 130
    .line 131
    .line 132
    goto :goto_8b

    .line 133
    :cond_84
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getStartTimeColumnName()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    invoke-virtual {v3, v0, v6, v7}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereLessThanOrEqualClause(Ljava/lang/String;J)V

    .line 138
    .line 139
    .line 140
    :cond_8b
    :goto_8b
    invoke-virtual {p1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->usesLocalTimeFilter()Z

    .line 141
    .line 142
    .line 143
    move-result v0

    .line 144
    if-eqz v0, :cond_96

    .line 145
    .line 146
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getLocalStartTimeColumnName()Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v0

    .line 150
    goto :goto_9a

    .line 151
    :cond_96
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getStartTimeColumnName()Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    :goto_9a
    invoke-virtual {p1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getStartTime()J

    .line 156
    .line 157
    .line 158
    move-result-wide v6

    .line 159
    invoke-virtual {p1}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->getEndTime()J

    .line 160
    .line 161
    .line 162
    move-result-wide v8

    .line 163
    cmp-long v12, v6, v10

    .line 164
    .line 165
    if-eqz v12, :cond_a9

    .line 166
    .line 167
    invoke-virtual {v3, v0, v6, v7}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereGreaterThanOrEqualClause(Ljava/lang/String;J)V

    .line 168
    .line 169
    .line 170
    :cond_a9
    cmp-long v6, v8, v10

    .line 171
    .line 172
    if-eqz v6, :cond_c6

    .line 173
    .line 174
    iget-object v6, v3, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->mClauses:Ljava/util/List;

    .line 175
    .line 176
    new-instance v7, Ljava/lang/StringBuilder;

    .line 177
    .line 178
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 179
    .line 180
    .line 181
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    const-string v0, " < "

    .line 185
    .line 186
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    .line 188
    .line 189
    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v0

    .line 196
    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    .line 198
    .line 199
    :cond_c6
    invoke-virtual {p0, v4, v5, v1, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getFilterByStartAccessDateWhereClauses(JJ)Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 200
    .line 201
    .line 202
    move-result-object p0

    .line 203
    filled-new-array {p0}, [Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 204
    .line 205
    .line 206
    move-result-object p0

    .line 207
    invoke-virtual {v3, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addNestedWhereClauses([Lcom/android/server/healthconnect/storage/utils/WhereClauses;)V

    .line 208
    .line 209
    .line 210
    return-object v3

    .line 211
    :cond_d2
    invoke-virtual {v6}, Landroid/health/connect/aidl/RecordIdFiltersParcel;->getRecordIdFilters()Ljava/util/List;

    .line 212
    .line 213
    .line 214
    move-result-object v3

    .line 215
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 216
    .line 217
    .line 218
    move-result-object v3

    .line 219
    new-instance v6, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper$$ExternalSyntheticLambda0;

    .line 220
    .line 221
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 222
    .line 223
    .line 224
    iput-object v0, v6, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    .line 225
    .line 226
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 227
    .line 228
    .line 229
    invoke-interface {v3, v6}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 230
    .line 231
    .line 232
    move-result-object v0

    .line 233
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 234
    .line 235
    .line 236
    move-result-object v0

    .line 237
    new-instance v3, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 238
    .line 239
    invoke-direct {v3, v8}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 240
    .line 241
    .line 242
    const-string v6, "uuid"

    .line 243
    .line 244
    invoke-static {v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getListOfHexStrings(Ljava/util/List;)Ljava/util/List;

    .line 245
    .line 246
    .line 247
    move-result-object v0

    .line 248
    invoke-virtual {v3, v6, v0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClauseWithoutQuotes(Ljava/lang/String;Ljava/util/List;)V

    .line 249
    .line 250
    .line 251
    if-eqz p3, :cond_117

    .line 252
    .line 253
    cmp-long p0, v4, v10

    .line 254
    .line 255
    if-eqz p0, :cond_10c

    .line 256
    .line 257
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 258
    .line 259
    .line 260
    move-result-object p0

    .line 261
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 262
    .line 263
    .line 264
    move-result-object p0

    .line 265
    invoke-virtual {v3, v7, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 266
    .line 267
    .line 268
    return-object v3

    .line 269
    :cond_10c
    new-instance p0, Ljava/lang/TypeNotPresentException;

    .line 270
    .line 271
    new-instance v0, Ljava/lang/Throwable;

    .line 272
    .line 273
    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    .line 274
    .line 275
    .line 276
    invoke-direct {p0, v9, v0}, Ljava/lang/TypeNotPresentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 277
    .line 278
    .line 279
    throw p0

    .line 280
    :cond_117
    invoke-virtual {p0, v4, v5, v1, v2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getFilterByStartAccessDateWhereClauses(JJ)Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 281
    .line 282
    .line 283
    move-result-object p0

    .line 284
    filled-new-array {p0}, [Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 285
    .line 286
    .line 287
    move-result-object p0

    .line 288
    invoke-virtual {v3, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addNestedWhereClauses([Lcom/android/server/healthconnect/storage/utils/WhereClauses;)V

    .line 289
    .line 290
    .line 291
    return-object v3
.end method

.method public final getRecord(Landroid/database/Cursor;Ljava/util/Map;Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 7

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->populateRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorUUID(Landroid/database/Cursor;)Ljava/util/UUID;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setUuid(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 10
    .line 11
    .line 12
    const-string v0, "last_modified_time"

    .line 13
    .line 14
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 19
    .line 20
    .line 21
    move-result-wide v0

    .line 22
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setLastModifiedTime(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 23
    .line 24
    .line 25
    const-string v0, "client_record_id"

    .line 26
    .line 27
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setClientRecordId(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 36
    .line 37
    .line 38
    const-string v0, "client_record_version"

    .line 39
    .line 40
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 45
    .line 46
    .line 47
    move-result-wide v0

    .line 48
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setClientRecordVersion(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 49
    .line 50
    .line 51
    const-string v0, "recording_method"

    .line 52
    .line 53
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setRecordingMethod(I)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 62
    .line 63
    .line 64
    const-string v0, "row_id"

    .line 65
    .line 66
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setRowId(I)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 75
    .line 76
    .line 77
    const-string v0, "device_info_id"

    .line 78
    .line 79
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 80
    .line 81
    .line 82
    move-result v0

    .line 83
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 84
    .line 85
    .line 86
    move-result-wide v0

    .line 87
    invoke-virtual {p3, v0, v1, p0}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->populateRecordWithValue(JLandroid/health/connect/internal/datatypes/RecordInternal;)V

    .line 88
    .line 89
    .line 90
    const-string p3, "app_info_id"

    .line 91
    .line 92
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 93
    .line 94
    .line 95
    move-result p3

    .line 96
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    .line 97
    .line 98
    .line 99
    move-result-wide v0

    .line 100
    if-eqz p2, :cond_70

    .line 101
    .line 102
    :try_start_65
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 103
    .line 104
    .line 105
    move-result-object p3

    .line 106
    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object p2

    .line 110
    check-cast p2, Ljava/lang/String;

    .line 111
    .line 112
    goto :goto_74

    .line 113
    :cond_70
    invoke-virtual {p4, v0, v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageName(J)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p2

    .line 117
    :goto_74
    invoke-virtual {p0, p2}, Landroid/health/connect/internal/datatypes/RecordInternal;->setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;
    :try_end_77
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_65 .. :try_end_77} :catch_96

    .line 118
    .line 119
    .line 120
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setAppInfoId(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 121
    .line 122
    .line 123
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 124
    .line 125
    .line 126
    move-result p2

    .line 127
    if-eqz p2, :cond_95

    .line 128
    .line 129
    const-string p2, "device_data_provider_id"

    .line 130
    .line 131
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 132
    .line 133
    .line 134
    move-result p2

    .line 135
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    .line 136
    .line 137
    .line 138
    move-result-wide p1

    .line 139
    const-wide/16 p3, 0x1

    .line 140
    .line 141
    cmp-long p3, p1, p3

    .line 142
    .line 143
    if-gez p3, :cond_92

    .line 144
    .line 145
    const-wide/16 p1, -0x1

    .line 146
    .line 147
    :cond_92
    invoke-virtual {p0, p1, p2}, Landroid/health/connect/internal/datatypes/RecordInternal;->setDeviceDataProviderId(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 148
    .line 149
    .line 150
    :cond_95
    return-object p0

    .line 151
    :catch_96
    move-exception p0

    .line 152
    const-string p1, "HealthConnectRecordHelper"

    .line 153
    .line 154
    const-string p2, "Failed to read"

    .line 155
    .line 156
    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 157
    .line 158
    .line 159
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 160
    .line 161
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    .line 162
    .line 163
    .line 164
    throw p1
.end method

.method public getRequiredExtraWritePermissions(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;
    .registers 2

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public getSampleTimestampsColumnName()Ljava/lang/String;
    .registers 1

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public abstract getSpecificColumnInfo()Ljava/util/List;
.end method

.method public abstract getStartTimeColumnName()Ljava/lang/String;
.end method

.method public final getUpsertTableRequest(Landroid/health/connect/internal/datatypes/RecordInternal;Landroid/util/ArrayMap;)Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;
    .registers 8

    .line 1
    new-instance v0, Landroid/content/ContentValues;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-static {v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertUUIDToBytes(Ljava/util/UUID;)[B

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    const-string v2, "uuid"

    .line 15
    .line 16
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getLastModifiedTime()J

    .line 20
    .line 21
    .line 22
    move-result-wide v1

    .line 23
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    const-string v2, "last_modified_time"

    .line 28
    .line 29
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 30
    .line 31
    .line 32
    const-string v1, "client_record_id"

    .line 33
    .line 34
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getClientRecordId()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getClientRecordVersion()J

    .line 42
    .line 43
    .line 44
    move-result-wide v1

    .line 45
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    const-string v2, "client_record_version"

    .line 50
    .line 51
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordingMethod()I

    .line 55
    .line 56
    .line 57
    move-result v1

    .line 58
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    const-string v2, "recording_method"

    .line 63
    .line 64
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getDeviceInfoId()J

    .line 68
    .line 69
    .line 70
    move-result-wide v1

    .line 71
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    const-string v2, "device_info_id"

    .line 76
    .line 77
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getAppInfoId()J

    .line 81
    .line 82
    .line 83
    move-result-wide v1

    .line 84
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    const-string v2, "app_info_id"

    .line 89
    .line 90
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getClientRecordId()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 98
    .line 99
    .line 100
    move-result v1

    .line 101
    const/4 v2, 0x0

    .line 102
    if-nez v1, :cond_6d

    .line 103
    .line 104
    instance-of v1, p1, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 105
    .line 106
    if-nez v1, :cond_6d

    .line 107
    .line 108
    goto/16 :goto_f5

    .line 109
    .line 110
    :cond_6d
    instance-of v1, p1, Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 111
    .line 112
    if-eqz v1, :cond_97

    .line 113
    .line 114
    move-object v1, p1

    .line 115
    check-cast v1, Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 116
    .line 117
    const/16 v2, 0x18

    .line 118
    .line 119
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 120
    .line 121
    .line 122
    move-result-object v2

    .line 123
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;->getAppInfoId()J

    .line 124
    .line 125
    .line 126
    move-result-wide v3

    .line 127
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 128
    .line 129
    .line 130
    move-result-object v2

    .line 131
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;->getDeviceInfoId()J

    .line 132
    .line 133
    .line 134
    move-result-wide v3

    .line 135
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 136
    .line 137
    .line 138
    move-result-object v2

    .line 139
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;->getTimeInMillis()J

    .line 140
    .line 141
    .line 142
    move-result-wide v3

    .line 143
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    .line 148
    .line 149
    .line 150
    move-result-object v2

    .line 151
    goto :goto_f5

    .line 152
    :cond_97
    instance-of v1, p1, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 153
    .line 154
    if-eqz v1, :cond_14a

    .line 155
    .line 156
    move-object v1, p1

    .line 157
    check-cast v1, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 158
    .line 159
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getRecordType()I

    .line 160
    .line 161
    .line 162
    move-result v3

    .line 163
    const/4 v4, 0x3

    .line 164
    if-eq v3, v4, :cond_f5

    .line 165
    .line 166
    const/16 v4, 0x8

    .line 167
    .line 168
    if-eq v3, v4, :cond_f5

    .line 169
    .line 170
    packed-switch v3, :pswitch_data_15e

    .line 171
    .line 172
    .line 173
    const/16 v2, 0x20

    .line 174
    .line 175
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 176
    .line 177
    .line 178
    move-result-object v2

    .line 179
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getAppInfoId()J

    .line 180
    .line 181
    .line 182
    move-result-wide v3

    .line 183
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 184
    .line 185
    .line 186
    move-result-object v2

    .line 187
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getDeviceInfoId()J

    .line 188
    .line 189
    .line 190
    move-result-wide v3

    .line 191
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 192
    .line 193
    .line 194
    move-result-object v2

    .line 195
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getStartTimeInMillis()J

    .line 196
    .line 197
    .line 198
    move-result-wide v3

    .line 199
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 200
    .line 201
    .line 202
    move-result-object v2

    .line 203
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getEndTimeInMillis()J

    .line 204
    .line 205
    .line 206
    move-result-wide v3

    .line 207
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 208
    .line 209
    .line 210
    move-result-object v1

    .line 211
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    .line 212
    .line 213
    .line 214
    move-result-object v2

    .line 215
    goto :goto_f5

    .line 216
    :pswitch_d7
    const/16 v2, 0x10

    .line 217
    .line 218
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    .line 219
    .line 220
    .line 221
    move-result-object v2

    .line 222
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getAppInfoId()J

    .line 223
    .line 224
    .line 225
    move-result-wide v3

    .line 226
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 227
    .line 228
    .line 229
    move-result-object v2

    .line 230
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->getLocalDate()Ljava/time/LocalDate;

    .line 231
    .line 232
    .line 233
    move-result-object v1

    .line 234
    invoke-virtual {v1}, Ljava/time/LocalDate;->toEpochDay()J

    .line 235
    .line 236
    .line 237
    move-result-wide v3

    .line 238
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 239
    .line 240
    .line 241
    move-result-object v1

    .line 242
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    .line 243
    .line 244
    .line 245
    move-result-object v2

    .line 246
    :cond_f5
    :goto_f5
    :pswitch_f5
    const-string v1, "dedupe_hash"

    .line 247
    .line 248
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 249
    .line 250
    .line 251
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 252
    .line 253
    .line 254
    move-result v1

    .line 255
    if-eqz v1, :cond_117

    .line 256
    .line 257
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getDeviceDataProviderId()J

    .line 258
    .line 259
    .line 260
    move-result-wide v1

    .line 261
    const-wide/16 v3, 0x0

    .line 262
    .line 263
    cmp-long v1, v1, v3

    .line 264
    .line 265
    if-lez v1, :cond_117

    .line 266
    .line 267
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getDeviceDataProviderId()J

    .line 268
    .line 269
    .line 270
    move-result-wide v1

    .line 271
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 272
    .line 273
    .line 274
    move-result-object v1

    .line 275
    const-string v2, "device_data_provider_id"

    .line 276
    .line 277
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 278
    .line 279
    .line 280
    :cond_117
    invoke-virtual {p0, v0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->populateContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/RecordInternal;)V

    .line 281
    .line 282
    .line 283
    invoke-virtual {p0, v0, p2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->updateUpsertValuesIfRequired(Landroid/content/ContentValues;Landroid/util/ArrayMap;)V

    .line 284
    .line 285
    .line 286
    new-instance v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 287
    .line 288
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 289
    .line 290
    .line 291
    move-result-object v2

    .line 292
    sget-object v3, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 293
    .line 294
    invoke-direct {v1, v2, v0, v3}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 295
    .line 296
    .line 297
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper$1;

    .line 298
    .line 299
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 300
    .line 301
    .line 302
    iput-object p1, v0, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper$1;->val$recordInternal:Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 303
    .line 304
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 305
    .line 306
    .line 307
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mRequiresUpdate:Lcom/android/server/healthconnect/storage/request/UpsertTableRequest$IRequiresUpdate;

    .line 308
    .line 309
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getChildTableUpsertRequests(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;

    .line 310
    .line 311
    .line 312
    move-result-object v0

    .line 313
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    .line 315
    .line 316
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mChildTableRequests:Ljava/util/List;

    .line 317
    .line 318
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getChildTablesWithRowsToBeDeletedDuringUpdate(Landroid/util/ArrayMap;)Ljava/util/List;

    .line 319
    .line 320
    .line 321
    move-result-object p2

    .line 322
    iput-object p2, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mChildTableAndColumnPairsToDelete:Ljava/util/List;

    .line 323
    .line 324
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getPostUpsertCommands(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;

    .line 325
    .line 326
    .line 327
    move-result-object p0

    .line 328
    iput-object p0, v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;->mPostUpsertCommands:Ljava/util/List;

    .line 329
    .line 330
    return-object v1

    .line 331
    :cond_14a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 332
    .line 333
    new-instance p2, Ljava/lang/StringBuilder;

    .line 334
    .line 335
    const-string v0, "Unexpected record type: "

    .line 336
    .line 337
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 338
    .line 339
    .line 340
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 341
    .line 342
    .line 343
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 344
    .line 345
    .line 346
    move-result-object p1

    .line 347
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 348
    .line 349
    .line 350
    throw p0

    .line 351
    :pswitch_data_15e
    .packed-switch 0x2c
        :pswitch_f5
        :pswitch_f5
        :pswitch_d7
    .end packed-switch
.end method

.method public abstract getZoneOffsetColumnName()Ljava/lang/String;
.end method

.method public logReadMetrics(Landroid/health/HealthFitnessStatsLog;Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    .line 1
    return-void
.end method

.method public logUpsertMetrics(Landroid/health/HealthFitnessStatsLog;Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    .line 1
    return-void
.end method

.method public abstract populateContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/RecordInternal;)V
.end method

.method public abstract populateRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/RecordInternal;
.end method

.method public readExtraData(Landroid/database/Cursor;Ljava/util/List;)V
    .registers 3

    .line 1
    return-void
.end method

.method public updateUpsertValuesIfRequired(Landroid/content/ContentValues;Landroid/util/ArrayMap;)V
    .registers 3

    .line 1
    return-void
.end method
