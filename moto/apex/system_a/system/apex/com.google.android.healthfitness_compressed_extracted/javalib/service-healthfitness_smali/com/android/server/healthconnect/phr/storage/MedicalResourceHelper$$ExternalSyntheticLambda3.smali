.class public final synthetic Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

.field public synthetic f$1:Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

.field public synthetic f$2:I

.field public synthetic f$3:Ljava/lang/String;

.field public synthetic f$4:Z

.field public synthetic f$5:Landroid/health/connect/ReadMedicalResourcesInitialRequest;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Object;
    .registers 15

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$1:Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$2:I

    .line 6
    .line 7
    iget-object v5, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    .line 8
    .line 9
    iget-boolean v3, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$4:Z

    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda3;->f$5:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 12
    .line 13
    if-eqz v3, :cond_98

    .line 14
    .line 15
    iget-object v4, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 16
    .line 17
    invoke-virtual {v4, v5}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 18
    .line 19
    .line 20
    move-result-wide v6

    .line 21
    iget-object v4, v1, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 22
    .line 23
    if-eqz v4, :cond_91

    .line 24
    .line 25
    new-instance v8, Ljava/util/ArrayList;

    .line 26
    .line 27
    sget-object v9, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sMedicalResourceColumns:Ljava/util/List;

    .line 28
    .line 29
    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 30
    .line 31
    .line 32
    sget-object v9, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 33
    .line 34
    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    iget-wide v9, v1, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mLastRowId:J

    .line 38
    .line 39
    invoke-static {v2, v9, v10}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getReadTableRequestUsingPageSizeAndLastRowId(IJ)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 40
    .line 41
    .line 42
    move-result-object v9

    .line 43
    iput-object v8, v9, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 44
    .line 45
    invoke-virtual {v4}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getDataSourceIds()Ljava/util/Set;

    .line 46
    .line 47
    .line 48
    move-result-object v8

    .line 49
    invoke-interface {v8}, Ljava/util/Set;->isEmpty()Z

    .line 50
    .line 51
    .line 52
    move-result v8

    .line 53
    const-string v10, "app_info_id"

    .line 54
    .line 55
    if-eqz v8, :cond_62

    .line 56
    .line 57
    invoke-virtual {v4}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getMedicalResourceType()I

    .line 58
    .line 59
    .line 60
    move-result v4

    .line 61
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    invoke-static {v4}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    invoke-static {v4}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithIndicesTableFilterOnMedicalResourceTypes(Ljava/util/Set;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalDataSourceTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 74
    .line 75
    .line 76
    move-result-object v8

    .line 77
    new-instance v11, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 78
    .line 79
    sget-object v12, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 80
    .line 81
    invoke-direct {v11, v12}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 82
    .line 83
    .line 84
    sget-object v12, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 85
    .line 86
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v6

    .line 90
    invoke-virtual {v11, v10, v6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    iput-object v11, v8, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableToJoinWhereClause:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 94
    .line 95
    invoke-virtual {v4, v8}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 96
    .line 97
    .line 98
    goto :goto_8e

    .line 99
    :cond_62
    invoke-virtual {v4}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getDataSourceIds()Ljava/util/Set;

    .line 100
    .line 101
    .line 102
    move-result-object v8

    .line 103
    invoke-static {v8}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->toUuids(Ljava/util/Collection;)Ljava/util/List;

    .line 104
    .line 105
    .line 106
    move-result-object v8

    .line 107
    invoke-virtual {v4}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getMedicalResourceType()I

    .line 108
    .line 109
    .line 110
    move-result v4

    .line 111
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 112
    .line 113
    .line 114
    move-result-object v4

    .line 115
    invoke-static {v4}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 116
    .line 117
    .line 118
    move-result-object v4

    .line 119
    invoke-static {v4}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithIndicesTableFilterOnMedicalResourceTypes(Ljava/util/Set;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 120
    .line 121
    .line 122
    move-result-object v4

    .line 123
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalDataSourceTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 124
    .line 125
    .line 126
    move-result-object v11

    .line 127
    invoke-static {v8}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getReadTableWhereClause(Ljava/util/List;)Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 128
    .line 129
    .line 130
    move-result-object v8

    .line 131
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v6

    .line 135
    invoke-virtual {v8, v10, v6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    iput-object v8, v11, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableToJoinWhereClause:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 139
    .line 140
    invoke-virtual {v4, v11}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 141
    .line 142
    .line 143
    :goto_8e
    iput-object v4, v9, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 144
    .line 145
    goto :goto_9f

    .line 146
    :cond_91
    const-string p0, "Request can\'t be null when doing a filtered read."

    .line 147
    .line 148
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    const/4 p0, 0x0

    .line 152
    return-object p0

    .line 153
    :cond_98
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 154
    .line 155
    .line 156
    invoke-static {v1, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getReadTableRequestUsingRequestFilters(Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;I)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 157
    .line 158
    .line 159
    move-result-object v9

    .line 160
    :goto_9f
    invoke-static {p1, v9, v1, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResources(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;I)Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;

    .line 161
    .line 162
    .line 163
    move-result-object v1

    .line 164
    if-nez v3, :cond_b9

    .line 165
    .line 166
    iget-object v3, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 167
    .line 168
    invoke-virtual {p0}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getMedicalResourceType()I

    .line 169
    .line 170
    .line 171
    move-result p0

    .line 172
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 173
    .line 174
    .line 175
    move-result-object p0

    .line 176
    invoke-static {p0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 177
    .line 178
    .line 179
    move-result-object v6

    .line 180
    const/4 v7, 0x2

    .line 181
    const/4 v8, 0x0

    .line 182
    move-object v4, p1

    .line 183
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->addAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;IZ)V

    .line 184
    .line 185
    .line 186
    :cond_b9
    return-object v1
.end method
