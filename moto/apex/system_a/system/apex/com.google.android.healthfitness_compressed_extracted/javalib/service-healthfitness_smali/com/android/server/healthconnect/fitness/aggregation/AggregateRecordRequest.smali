.class public final Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAdditionalColumnsToFetch:Ljava/util/List;

.field public mAggregationType:Landroid/health/connect/datatypes/AggregationType;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mColumnNamesToAggregate:Ljava/util/List;

.field public mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field public mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

.field public mPriorityParams:Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

.field public mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

.field public mSqlJoin:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

.field public mTableName:Ljava/lang/String;

.field public mTimeColumnName:Ljava/lang/String;

.field public mTimeSplits:Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

.field public mUseLocalTime:Z

.field public mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;


# virtual methods
.method public final appendAggregateCommand(Ljava/lang/StringBuilder;Z)Ljava/lang/String;
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTimeColumnName:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTimeSplits:Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;

    .line 4
    .line 5
    iget-boolean v2, v1, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mShouldGroupBy:Z

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    const/4 v4, 0x1

    .line 9
    if-eqz v2, :cond_e

    .line 10
    .line 11
    if-nez p2, :cond_e

    .line 12
    .line 13
    move p2, v4

    .line 14
    goto :goto_f

    .line 15
    :cond_e
    move p2, v3

    .line 16
    :goto_f
    if-eqz p2, :cond_61

    .line 17
    .line 18
    const-string v2, " CASE "

    .line 19
    .line 20
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->getIntervals()Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    move v2, v3

    .line 32
    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 33
    .line 34
    .line 35
    move-result v5

    .line 36
    if-eqz v5, :cond_5b

    .line 37
    .line 38
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    check-cast v5, Landroid/util/Pair;

    .line 43
    .line 44
    const-string v6, " WHEN "

    .line 45
    .line 46
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    const-string v6, " >= "

    .line 53
    .line 54
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    iget-object v6, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 58
    .line 59
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    const-string v6, " AND "

    .line 63
    .line 64
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    const-string v6, " < "

    .line 71
    .line 72
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 76
    .line 77
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    const-string v5, " THEN "

    .line 81
    .line 82
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    add-int/lit8 v5, v2, 0x1

    .line 86
    .line 87
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    move v2, v5

    .line 91
    goto :goto_1f

    .line 92
    :cond_5b
    const-string v1, " END category "

    .line 93
    .line 94
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    goto :goto_6a

    .line 98
    :cond_61
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    .line 99
    .line 100
    .line 101
    move-result v1

    .line 102
    add-int/lit8 v1, v1, -0x2

    .line 103
    .line 104
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 105
    .line 106
    .line 107
    :goto_6a
    const-string v1, " FROM "

    .line 108
    .line 109
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTableName:Ljava/lang/String;

    .line 113
    .line 114
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mSqlJoin:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 118
    .line 119
    if-eqz v1, :cond_7f

    .line 120
    .line 121
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->getJoinCommand(Z)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v1

    .line 125
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    :cond_7f
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 129
    .line 130
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->get(Z)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    if-eqz p2, :cond_8f

    .line 138
    .line 139
    const-string p0, " GROUP BY category"

    .line 140
    .line 141
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    .line 143
    .line 144
    :cond_8f
    new-instance p0, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 145
    .line 146
    invoke-direct {p0}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 147
    .line 148
    .line 149
    invoke-virtual {p0, v0, v4}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 150
    .line 151
    .line 152
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->getOrderBy()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    .line 158
    .line 159
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object p0

    .line 163
    return-object p0
.end method

.method public final getAggregationCommand()Ljava/lang/String;
    .registers 8

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "SELECT "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 11
    .line 12
    iget v3, v2, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 13
    .line 14
    iget-object v4, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAggregationType:Landroid/health/connect/datatypes/AggregationType;

    .line 15
    .line 16
    invoke-virtual {v4}, Landroid/health/connect/datatypes/AggregationType;->getAggregateOperationType()I

    .line 17
    .line 18
    .line 19
    move-result v4

    .line 20
    invoke-virtual {v1, v3, v4}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->supportsPriority(II)Z

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    const/4 v4, 0x1

    .line 25
    if-nez v3, :cond_27

    .line 26
    .line 27
    iget v2, v2, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 28
    .line 29
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    iget-boolean v1, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mIsDerived:Z

    .line 34
    .line 35
    if-eqz v1, :cond_25

    .line 36
    .line 37
    goto :goto_27

    .line 38
    :cond_25
    const/4 v1, 0x0

    .line 39
    goto :goto_28

    .line 40
    :cond_27
    :goto_27
    move v1, v4

    .line 41
    :goto_28
    const-string v2, ", "

    .line 42
    .line 43
    if-eqz v1, :cond_45

    .line 44
    .line 45
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mColumnNamesToAggregate:Ljava/util/List;

    .line 46
    .line 47
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    :goto_32
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 52
    .line 53
    .line 54
    move-result v4

    .line 55
    if-eqz v4, :cond_91

    .line 56
    .line 57
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    check-cast v4, Ljava/lang/String;

    .line 62
    .line 63
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    goto :goto_32

    .line 70
    :cond_45
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAggregationType:Landroid/health/connect/datatypes/AggregationType;

    .line 71
    .line 72
    invoke-virtual {v3}, Landroid/health/connect/datatypes/AggregationType;->getAggregateOperationType()I

    .line 73
    .line 74
    .line 75
    move-result v3

    .line 76
    if-eqz v3, :cond_66

    .line 77
    .line 78
    if-eq v3, v4, :cond_63

    .line 79
    .line 80
    const/4 v4, 0x2

    .line 81
    if-eq v3, v4, :cond_60

    .line 82
    .line 83
    const/4 v4, 0x3

    .line 84
    if-eq v3, v4, :cond_5d

    .line 85
    .line 86
    const/4 v4, 0x4

    .line 87
    if-eq v3, v4, :cond_5a

    .line 88
    .line 89
    const/4 v3, 0x0

    .line 90
    goto :goto_68

    .line 91
    :cond_5a
    const-string v3, "COUNT"

    .line 92
    .line 93
    goto :goto_68

    .line 94
    :cond_5d
    const-string v3, "SUM"

    .line 95
    .line 96
    goto :goto_68

    .line 97
    :cond_60
    const-string v3, "AVG"

    .line 98
    .line 99
    goto :goto_68

    .line 100
    :cond_63
    const-string v3, "MIN"

    .line 101
    .line 102
    goto :goto_68

    .line 103
    :cond_66
    const-string v3, "MAX"

    .line 104
    .line 105
    :goto_68
    iget-object v4, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mColumnNamesToAggregate:Ljava/util/List;

    .line 106
    .line 107
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 108
    .line 109
    .line 110
    move-result-object v4

    .line 111
    :goto_6e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 112
    .line 113
    .line 114
    move-result v5

    .line 115
    if-eqz v5, :cond_91

    .line 116
    .line 117
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v5

    .line 121
    check-cast v5, Ljava/lang/String;

    .line 122
    .line 123
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    const-string v6, "("

    .line 127
    .line 128
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    const-string v6, ") as "

    .line 135
    .line 136
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    .line 138
    .line 139
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    goto :goto_6e

    .line 146
    :cond_91
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAdditionalColumnsToFetch:Ljava/util/List;

    .line 147
    .line 148
    if-eqz v3, :cond_ac

    .line 149
    .line 150
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 151
    .line 152
    .line 153
    move-result-object v3

    .line 154
    :goto_99
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 155
    .line 156
    .line 157
    move-result v4

    .line 158
    if-eqz v4, :cond_ac

    .line 159
    .line 160
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object v4

    .line 164
    check-cast v4, Ljava/lang/String;

    .line 165
    .line 166
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    .line 168
    .line 169
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    .line 171
    .line 172
    goto :goto_99

    .line 173
    :cond_ac
    invoke-virtual {p0, v0, v1}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->appendAggregateCommand(Ljava/lang/StringBuilder;Z)Ljava/lang/String;

    .line 174
    .line 175
    .line 176
    move-result-object p0

    .line 177
    return-object p0
.end method

.method public final getDataOriginPackageNames(Landroid/database/Cursor;)Ljava/util/List;
    .registers 8

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 7
    .line 8
    iget v2, v1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 9
    .line 10
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 11
    .line 12
    iget-object v4, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 13
    .line 14
    iget-object v5, v4, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mExternalMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 15
    .line 16
    invoke-virtual {v5, v2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordCategoryForRecordType(I)I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getAppIdPriorityOrder(I)Ljava/util/List;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    iget v1, v1, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 25
    .line 26
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAggregationType:Landroid/health/connect/datatypes/AggregationType;

    .line 27
    .line 28
    invoke-virtual {v3}, Landroid/health/connect/datatypes/AggregationType;->getAggregateOperationType()I

    .line 29
    .line 30
    .line 31
    move-result v3

    .line 32
    invoke-virtual {v4, v1, v3}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->supportsPriority(II)Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    :cond_23
    :goto_23
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    if-eqz v3, :cond_47

    .line 41
    .line 42
    const-string v3, "app_info_id"

    .line 43
    .line 44
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getLong(I)J

    .line 49
    .line 50
    .line 51
    move-result-wide v3

    .line 52
    if-eqz v1, :cond_3f

    .line 53
    .line 54
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 55
    .line 56
    .line 57
    move-result-object v5

    .line 58
    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v5

    .line 62
    if-eqz v5, :cond_23

    .line 63
    .line 64
    :cond_3f
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    goto :goto_23

    .line 72
    :cond_47
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 73
    .line 74
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageNames(Ljava/util/List;)Ljava/util/List;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    return-object p0
.end method

.method public final processPriorityRequest(Landroid/database/Cursor;Ljava/util/Set;)Landroid/util/ArrayMap;
    .registers 16

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 2
    .line 3
    iget v0, v0, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 4
    .line 5
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 6
    .line 7
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 8
    .line 9
    iget-object v2, v2, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mExternalMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 10
    .line 11
    invoke-virtual {v2, v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordCategoryForRecordType(I)I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getAppIdPriorityOrder(I)Ljava/util/List;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    new-instance v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;

    .line 20
    .line 21
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTimeSplits:Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;

    .line 22
    .line 23
    iget-object v3, v2, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mTimeSplits:Ljava/util/List;

    .line 24
    .line 25
    iget-object v4, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAggregationType:Landroid/health/connect/datatypes/AggregationType;

    .line 26
    .line 27
    invoke-virtual {v4}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    iget-object v5, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mPriorityParams:Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

    .line 32
    .line 33
    iget-boolean v6, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mUseLocalTime:Z

    .line 34
    .line 35
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 36
    .line 37
    .line 38
    const/4 v7, -0x1

    .line 39
    iput v7, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mCurrentGroup:I

    .line 40
    .line 41
    const-wide/high16 v7, -0x8000000000000000L

    .line 42
    .line 43
    iput-wide v7, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mLatestPopulatedStart:J

    .line 44
    .line 45
    iput-object v3, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupSplits:Ljava/util/List;

    .line 46
    .line 47
    iput v4, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mAggregationType:I

    .line 48
    .line 49
    iput-object v5, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mExtraParams:Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

    .line 50
    .line 51
    new-instance v3, Landroid/util/ArrayMap;

    .line 52
    .line 53
    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object v3, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mAppIdToPriority:Ljava/util/Map;

    .line 57
    .line 58
    const/4 v3, 0x0

    .line 59
    move v4, v3

    .line 60
    :goto_3b
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 61
    .line 62
    .line 63
    move-result v5

    .line 64
    if-ge v4, v5, :cond_5a

    .line 65
    .line 66
    iget-object v5, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mAppIdToPriority:Ljava/util/Map;

    .line 67
    .line 68
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v7

    .line 72
    check-cast v7, Ljava/lang/Long;

    .line 73
    .line 74
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 75
    .line 76
    .line 77
    move-result v8

    .line 78
    sub-int/2addr v8, v4

    .line 79
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 80
    .line 81
    .line 82
    move-result-object v8

    .line 83
    check-cast v5, Landroid/util/ArrayMap;

    .line 84
    .line 85
    invoke-virtual {v5, v7, v8}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    add-int/lit8 v4, v4, 0x1

    .line 89
    .line 90
    goto :goto_3b

    .line 91
    :cond_5a
    iput-boolean v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mUseLocalTime:Z

    .line 92
    .line 93
    new-instance v0, Ljava/util/TreeSet;

    .line 94
    .line 95
    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 96
    .line 97
    .line 98
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mTimestampsBuffer:Ljava/util/TreeSet;

    .line 99
    .line 100
    iget-object v0, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupSplits:Ljava/util/List;

    .line 101
    .line 102
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    const/4 v4, 0x1

    .line 107
    sub-int/2addr v0, v4

    .line 108
    iput v0, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mNumberOfGroups:I

    .line 109
    .line 110
    new-instance v5, Landroid/util/ArrayMap;

    .line 111
    .line 112
    invoke-direct {v5, v0}, Landroid/util/ArrayMap;-><init>(I)V

    .line 113
    .line 114
    .line 115
    iput-object v5, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupToFirstZoneOffset:Ljava/util/Map;

    .line 116
    .line 117
    new-instance v0, Ljava/util/TreeSet;

    .line 118
    .line 119
    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 120
    .line 121
    .line 122
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mOpenIntervals:Ljava/util/TreeSet;

    .line 123
    .line 124
    new-instance v0, Landroid/util/ArrayMap;

    .line 125
    .line 126
    iget-object v5, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupSplits:Ljava/util/List;

    .line 127
    .line 128
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 129
    .line 130
    .line 131
    move-result v5

    .line 132
    invoke-direct {v0, v5}, Landroid/util/ArrayMap;-><init>(I)V

    .line 133
    .line 134
    .line 135
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupToAggregationResult:Ljava/util/Map;

    .line 136
    .line 137
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 138
    .line 139
    .line 140
    iget-object v0, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupSplits:Ljava/util/List;

    .line 141
    .line 142
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    :goto_91
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 147
    .line 148
    .line 149
    move-result v5

    .line 150
    if-eqz v5, :cond_ac

    .line 151
    .line 152
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object v5

    .line 156
    check-cast v5, Ljava/lang/Long;

    .line 157
    .line 158
    iget-object v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mTimestampsBuffer:Ljava/util/TreeSet;

    .line 159
    .line 160
    new-instance v7, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;

    .line 161
    .line 162
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    .line 163
    .line 164
    .line 165
    move-result-wide v8

    .line 166
    invoke-direct {v7, v3, v8, v9}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;-><init>(IJ)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v6, v7}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    goto :goto_91

    .line 173
    :cond_ac
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 174
    .line 175
    .line 176
    move-result v0

    .line 177
    if-eqz v0, :cond_b8

    .line 178
    .line 179
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->readNewDataAndMaybeAddToBuffer(Landroid/database/Cursor;)Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    if-eqz v0, :cond_ac

    .line 184
    .line 185
    :cond_b8
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->populateTimestampBuffer(Landroid/database/Cursor;)V

    .line 186
    .line 187
    .line 188
    :goto_bb
    iget-object v0, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mTimestampsBuffer:Ljava/util/TreeSet;

    .line 189
    .line 190
    invoke-virtual {v0}, Ljava/util/TreeSet;->size()I

    .line 191
    .line 192
    .line 193
    move-result v0

    .line 194
    if-le v0, v4, :cond_1d0

    .line 195
    .line 196
    iget-object v0, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mTimestampsBuffer:Ljava/util/TreeSet;

    .line 197
    .line 198
    invoke-virtual {v0}, Ljava/util/TreeSet;->pollFirst()Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object v0

    .line 202
    check-cast v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;

    .line 203
    .line 204
    iget-object v5, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mTimestampsBuffer:Ljava/util/TreeSet;

    .line 205
    .line 206
    invoke-virtual {v5}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    .line 207
    .line 208
    .line 209
    move-result-object v5

    .line 210
    check-cast v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;

    .line 211
    .line 212
    iget v6, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mType:I

    .line 213
    .line 214
    const/4 v7, 0x2

    .line 215
    if-nez v6, :cond_de

    .line 216
    .line 217
    iget v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mCurrentGroup:I

    .line 218
    .line 219
    add-int/2addr v6, v4

    .line 220
    iput v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mCurrentGroup:I

    .line 221
    .line 222
    goto :goto_f1

    .line 223
    :cond_de
    if-ne v6, v4, :cond_e8

    .line 224
    .line 225
    iget-object v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mOpenIntervals:Ljava/util/TreeSet;

    .line 226
    .line 227
    iget-object v8, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 228
    .line 229
    invoke-virtual {v6, v8}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    goto :goto_f1

    .line 233
    :cond_e8
    if-ne v6, v7, :cond_1ba

    .line 234
    .line 235
    iget-object v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mOpenIntervals:Ljava/util/TreeSet;

    .line 236
    .line 237
    iget-object v8, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mParentRecord:Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 238
    .line 239
    invoke-virtual {v6, v8}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    .line 240
    .line 241
    .line 242
    :goto_f1
    iget-object v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mOpenIntervals:Ljava/util/TreeSet;

    .line 243
    .line 244
    invoke-virtual {v6}, Ljava/util/TreeSet;->isEmpty()Z

    .line 245
    .line 246
    .line 247
    move-result v6

    .line 248
    if-nez v6, :cond_1b5

    .line 249
    .line 250
    iget v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mCurrentGroup:I

    .line 251
    .line 252
    if-ltz v6, :cond_1b5

    .line 253
    .line 254
    iget v8, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mNumberOfGroups:I

    .line 255
    .line 256
    if-lt v6, v8, :cond_103

    .line 257
    .line 258
    goto/16 :goto_1b5

    .line 259
    .line 260
    :cond_103
    iget-wide v8, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 261
    .line 262
    iget-wide v10, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mTime:J

    .line 263
    .line 264
    cmp-long v8, v8, v10

    .line 265
    .line 266
    if-nez v8, :cond_115

    .line 267
    .line 268
    iget v8, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mType:I

    .line 269
    .line 270
    if-nez v8, :cond_115

    .line 271
    .line 272
    iget v8, v5, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mType:I

    .line 273
    .line 274
    if-ne v8, v7, :cond_115

    .line 275
    .line 276
    goto/16 :goto_1b5

    .line 277
    .line 278
    :cond_115
    iget-object v7, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupToAggregationResult:Ljava/util/Map;

    .line 279
    .line 280
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 281
    .line 282
    .line 283
    move-result-object v6

    .line 284
    check-cast v7, Landroid/util/ArrayMap;

    .line 285
    .line 286
    invoke-virtual {v7, v6}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    .line 287
    .line 288
    .line 289
    move-result v6

    .line 290
    if-nez v6, :cond_136

    .line 291
    .line 292
    iget-object v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupToAggregationResult:Ljava/util/Map;

    .line 293
    .line 294
    iget v7, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mCurrentGroup:I

    .line 295
    .line 296
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 297
    .line 298
    .line 299
    move-result-object v7

    .line 300
    const-wide/16 v8, 0x0

    .line 301
    .line 302
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 303
    .line 304
    .line 305
    move-result-object v8

    .line 306
    check-cast v6, Landroid/util/ArrayMap;

    .line 307
    .line 308
    invoke-virtual {v6, v7, v8}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    .line 310
    .line 311
    :cond_136
    iget-object v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupToAggregationResult:Ljava/util/Map;

    .line 312
    .line 313
    iget v7, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mCurrentGroup:I

    .line 314
    .line 315
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 316
    .line 317
    .line 318
    move-result-object v7

    .line 319
    iget-object v8, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupToAggregationResult:Ljava/util/Map;

    .line 320
    .line 321
    iget v9, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mCurrentGroup:I

    .line 322
    .line 323
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 324
    .line 325
    .line 326
    move-result-object v9

    .line 327
    check-cast v8, Landroid/util/ArrayMap;

    .line 328
    .line 329
    invoke-virtual {v8, v9}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    .line 331
    .line 332
    move-result-object v8

    .line 333
    check-cast v8, Ljava/lang/Double;

    .line 334
    .line 335
    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    .line 336
    .line 337
    .line 338
    move-result-wide v8

    .line 339
    iget-object v10, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mOpenIntervals:Ljava/util/TreeSet;

    .line 340
    .line 341
    invoke-virtual {v10}, Ljava/util/TreeSet;->last()Ljava/lang/Object;

    .line 342
    .line 343
    .line 344
    move-result-object v10

    .line 345
    check-cast v10, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 346
    .line 347
    invoke-virtual {v10, v0, v5}, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->getResultOnInterval(Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;)D

    .line 348
    .line 349
    .line 350
    move-result-wide v10

    .line 351
    add-double/2addr v10, v8

    .line 352
    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 353
    .line 354
    .line 355
    move-result-object v0

    .line 356
    check-cast v6, Landroid/util/ArrayMap;

    .line 357
    .line 358
    invoke-virtual {v6, v7, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 359
    .line 360
    .line 361
    iget v0, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mCurrentGroup:I

    .line 362
    .line 363
    if-ltz v0, :cond_1b5

    .line 364
    .line 365
    iget-object v5, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupToFirstZoneOffset:Ljava/util/Map;

    .line 366
    .line 367
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 368
    .line 369
    .line 370
    move-result-object v0

    .line 371
    check-cast v5, Landroid/util/ArrayMap;

    .line 372
    .line 373
    invoke-virtual {v5, v0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    .line 374
    .line 375
    .line 376
    move-result v0

    .line 377
    if-nez v0, :cond_1b5

    .line 378
    .line 379
    iget-object v0, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mOpenIntervals:Ljava/util/TreeSet;

    .line 380
    .line 381
    invoke-virtual {v0}, Ljava/util/TreeSet;->isEmpty()Z

    .line 382
    .line 383
    .line 384
    move-result v0

    .line 385
    if-nez v0, :cond_1b5

    .line 386
    .line 387
    iget-object v0, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupToFirstZoneOffset:Ljava/util/Map;

    .line 388
    .line 389
    iget v5, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mCurrentGroup:I

    .line 390
    .line 391
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 392
    .line 393
    .line 394
    move-result-object v5

    .line 395
    iget-object v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mOpenIntervals:Ljava/util/TreeSet;

    .line 396
    .line 397
    invoke-virtual {v6}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    .line 398
    .line 399
    .line 400
    move-result-object v6

    .line 401
    check-cast v6, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 402
    .line 403
    iget-object v7, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mOpenIntervals:Ljava/util/TreeSet;

    .line 404
    .line 405
    invoke-virtual {v7}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    .line 406
    .line 407
    .line 408
    move-result-object v7

    .line 409
    :cond_198
    :goto_198
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 410
    .line 411
    .line 412
    move-result v8

    .line 413
    if-eqz v8, :cond_1ae

    .line 414
    .line 415
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 416
    .line 417
    .line 418
    move-result-object v8

    .line 419
    check-cast v8, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;

    .line 420
    .line 421
    iget-wide v9, v8, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 422
    .line 423
    iget-wide v11, v6, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mRecordStartTime:J

    .line 424
    .line 425
    cmp-long v9, v9, v11

    .line 426
    .line 427
    if-gez v9, :cond_198

    .line 428
    .line 429
    move-object v6, v8

    .line 430
    goto :goto_198

    .line 431
    :cond_1ae
    iget-object v6, v6, Lcom/android/server/healthconnect/fitness/aggregation/AggregationRecordData;->mStartTimeZoneOffset:Ljava/time/ZoneOffset;

    .line 432
    .line 433
    check-cast v0, Landroid/util/ArrayMap;

    .line 434
    .line 435
    invoke-virtual {v0, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 436
    .line 437
    .line 438
    :cond_1b5
    :goto_1b5
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->populateTimestampBuffer(Landroid/database/Cursor;)V

    .line 439
    .line 440
    .line 441
    goto/16 :goto_bb

    .line 442
    .line 443
    :cond_1ba
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 444
    .line 445
    iget p1, v0, Lcom/android/server/healthconnect/fitness/aggregation/AggregationTimestamp;->mType:I

    .line 446
    .line 447
    new-instance p2, Ljava/lang/StringBuilder;

    .line 448
    .line 449
    const-string v0, "Unknown aggregation timestamp type: "

    .line 450
    .line 451
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 452
    .line 453
    .line 454
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 455
    .line 456
    .line 457
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 458
    .line 459
    .line 460
    move-result-object p1

    .line 461
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 462
    .line 463
    .line 464
    throw p0

    .line 465
    :cond_1d0
    new-instance p1, Landroid/util/ArrayMap;

    .line 466
    .line 467
    iget-object v0, v2, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mTimeSplits:Ljava/util/List;

    .line 468
    .line 469
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 470
    .line 471
    .line 472
    move-result v0

    .line 473
    sub-int/2addr v0, v4

    .line 474
    invoke-direct {p1, v0}, Landroid/util/ArrayMap;-><init>(I)V

    .line 475
    .line 476
    .line 477
    :goto_1dc
    iget-object v0, v2, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mTimeSplits:Ljava/util/List;

    .line 478
    .line 479
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 480
    .line 481
    .line 482
    move-result v0

    .line 483
    sub-int/2addr v0, v4

    .line 484
    if-ge v3, v0, :cond_236

    .line 485
    .line 486
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 487
    .line 488
    .line 489
    move-result-object v0

    .line 490
    iget-object v5, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupToAggregationResult:Ljava/util/Map;

    .line 491
    .line 492
    check-cast v5, Landroid/util/ArrayMap;

    .line 493
    .line 494
    invoke-virtual {v5, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 495
    .line 496
    .line 497
    move-result-object v0

    .line 498
    check-cast v0, Ljava/lang/Double;

    .line 499
    .line 500
    if-nez v0, :cond_1f6

    .line 501
    .line 502
    goto :goto_233

    .line 503
    :cond_1f6
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 504
    .line 505
    .line 506
    move-result-object v5

    .line 507
    iget-object v6, v1, Lcom/android/server/healthconnect/fitness/aggregation/PriorityRecordsAggregator;->mGroupToFirstZoneOffset:Ljava/util/Map;

    .line 508
    .line 509
    check-cast v6, Landroid/util/ArrayMap;

    .line 510
    .line 511
    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    .line 513
    .line 514
    move-result-object v5

    .line 515
    check-cast v5, Ljava/time/ZoneOffset;

    .line 516
    .line 517
    iget-object v6, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAggregationType:Landroid/health/connect/datatypes/AggregationType;

    .line 518
    .line 519
    invoke-virtual {v6}, Landroid/health/connect/datatypes/AggregationType;->getAggregateResultClass()Ljava/lang/Class;

    .line 520
    .line 521
    .line 522
    move-result-object v6

    .line 523
    const-class v7, Ljava/lang/Long;

    .line 524
    .line 525
    if-eq v6, v7, :cond_21f

    .line 526
    .line 527
    iget-object v6, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAggregationType:Landroid/health/connect/datatypes/AggregationType;

    .line 528
    .line 529
    invoke-virtual {v6}, Landroid/health/connect/datatypes/AggregationType;->getAggregateResultClass()Ljava/lang/Class;

    .line 530
    .line 531
    .line 532
    move-result-object v6

    .line 533
    const-class v7, Ljava/time/Duration;

    .line 534
    .line 535
    if-ne v6, v7, :cond_219

    .line 536
    .line 537
    goto :goto_21f

    .line 538
    :cond_219
    new-instance v6, Landroid/health/connect/AggregateResult;

    .line 539
    .line 540
    invoke-direct {v6, v0, v5, p2}, Landroid/health/connect/AggregateResult;-><init>(Ljava/lang/Object;Ljava/time/ZoneOffset;Ljava/util/Set;)V

    .line 541
    .line 542
    .line 543
    goto :goto_22c

    .line 544
    :cond_21f
    :goto_21f
    new-instance v6, Landroid/health/connect/AggregateResult;

    .line 545
    .line 546
    invoke-virtual {v0}, Ljava/lang/Double;->longValue()J

    .line 547
    .line 548
    .line 549
    move-result-wide v7

    .line 550
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 551
    .line 552
    .line 553
    move-result-object v0

    .line 554
    invoke-direct {v6, v0, v5, p2}, Landroid/health/connect/AggregateResult;-><init>(Ljava/lang/Object;Ljava/time/ZoneOffset;Ljava/util/Set;)V

    .line 555
    .line 556
    .line 557
    :goto_22c
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 558
    .line 559
    .line 560
    move-result-object v0

    .line 561
    invoke-virtual {p1, v0, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 562
    .line 563
    .line 564
    :goto_233
    add-int/lit8 v3, v3, 0x1

    .line 565
    .line 566
    goto :goto_1dc

    .line 567
    :cond_236
    return-object p1
.end method

.method public final processResults(Landroid/database/Cursor;Ljava/util/List;)Ljava/util/List;
    .registers 15

    .line 1
    invoke-static {p2}, Landroid/health/connect/AggregateResult;->convertDataOrigins(Ljava/util/List;)Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object v5

    .line 5
    iget-object p2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 8
    .line 9
    iget v1, v0, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 10
    .line 11
    invoke-virtual {p2, v1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    iget-boolean v1, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mIsDerived:Z

    .line 16
    .line 17
    const/4 v6, 0x0

    .line 18
    if-eqz v1, :cond_3e

    .line 19
    .line 20
    iget-object p2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 21
    .line 22
    invoke-virtual {v0, p1, p0, p2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->deriveAggregate(Landroid/database/Cursor;Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;Lcom/android/server/healthconnect/storage/TransactionManager;)[D

    .line 23
    .line 24
    .line 25
    move-result-object p2

    .line 26
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 27
    .line 28
    .line 29
    new-instance v7, Landroid/util/ArrayMap;

    .line 30
    .line 31
    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    .line 32
    .line 33
    .line 34
    array-length v8, p2

    .line 35
    move v9, v6

    .line 36
    move v10, v9

    .line 37
    :goto_24
    if-ge v9, v8, :cond_75

    .line 38
    .line 39
    aget-wide v3, p2, v9

    .line 40
    .line 41
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    move-result-object v11

    .line 45
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 46
    .line 47
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAggregationType:Landroid/health/connect/datatypes/AggregationType;

    .line 48
    .line 49
    move-object v1, p1

    .line 50
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getDerivedAggregateResult(Landroid/database/Cursor;Landroid/health/connect/datatypes/AggregationType;DLjava/util/Set;)Landroid/health/connect/AggregateResult;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    invoke-virtual {v7, v11, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    add-int/lit8 v10, v10, 0x1

    .line 58
    .line 59
    add-int/lit8 v9, v9, 0x1

    .line 60
    .line 61
    move-object p1, v1

    .line 62
    goto :goto_24

    .line 63
    :cond_3e
    move-object v1, p1

    .line 64
    iget p1, v0, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->mRecordIdentifier:I

    .line 65
    .line 66
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAggregationType:Landroid/health/connect/datatypes/AggregationType;

    .line 67
    .line 68
    invoke-virtual {v2}, Landroid/health/connect/datatypes/AggregationType;->getAggregateOperationType()I

    .line 69
    .line 70
    .line 71
    move-result v2

    .line 72
    invoke-virtual {p2, p1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->supportsPriority(II)Z

    .line 73
    .line 74
    .line 75
    move-result p1

    .line 76
    if-eqz p1, :cond_52

    .line 77
    .line 78
    invoke-virtual {p0, v1, v5}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->processPriorityRequest(Landroid/database/Cursor;Ljava/util/Set;)Landroid/util/ArrayMap;

    .line 79
    .line 80
    .line 81
    move-result-object v7

    .line 82
    goto :goto_75

    .line 83
    :cond_52
    new-instance v7, Landroid/util/ArrayMap;

    .line 84
    .line 85
    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    .line 86
    .line 87
    .line 88
    :goto_57
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    .line 89
    .line 90
    .line 91
    move-result p1

    .line 92
    if-eqz p1, :cond_75

    .line 93
    .line 94
    const-string p1, "category"

    .line 95
    .line 96
    invoke-interface {v1, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 97
    .line 98
    .line 99
    move-result p1

    .line 100
    invoke-interface {v1, p1}, Landroid/database/Cursor;->getInt(I)I

    .line 101
    .line 102
    .line 103
    move-result p1

    .line 104
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    iget-object p2, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mAggregationType:Landroid/health/connect/datatypes/AggregationType;

    .line 109
    .line 110
    invoke-virtual {v0, v1, p2, v5}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getNoPriorityAggregateResult(Landroid/database/Cursor;Landroid/health/connect/datatypes/AggregationType;Ljava/util/Set;)Landroid/health/connect/AggregateResult;

    .line 111
    .line 112
    .line 113
    move-result-object p2

    .line 114
    invoke-virtual {v7, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    goto :goto_57

    .line 118
    :cond_75
    :goto_75
    new-instance p1, Ljava/util/ArrayList;

    .line 119
    .line 120
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateRecordRequest;->mTimeSplits:Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;

    .line 121
    .line 122
    iget-object p2, p0, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mTimeSplits:Ljava/util/List;

    .line 123
    .line 124
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 125
    .line 126
    .line 127
    move-result p2

    .line 128
    add-int/lit8 p2, p2, -0x1

    .line 129
    .line 130
    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    .line 131
    .line 132
    .line 133
    :goto_84
    iget-object p2, p0, Lcom/android/server/healthconnect/fitness/aggregation/TimeSplits;->mTimeSplits:Ljava/util/List;

    .line 134
    .line 135
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 136
    .line 137
    .line 138
    move-result p2

    .line 139
    add-int/lit8 p2, p2, -0x1

    .line 140
    .line 141
    if-ge v6, p2, :cond_9e

    .line 142
    .line 143
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 144
    .line 145
    .line 146
    move-result-object p2

    .line 147
    invoke-virtual {v7, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object p2

    .line 151
    check-cast p2, Landroid/health/connect/AggregateResult;

    .line 152
    .line 153
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    .line 155
    .line 156
    add-int/lit8 v6, v6, 0x1

    .line 157
    .line 158
    goto :goto_84

    .line 159
    :cond_9e
    return-object p1
.end method
