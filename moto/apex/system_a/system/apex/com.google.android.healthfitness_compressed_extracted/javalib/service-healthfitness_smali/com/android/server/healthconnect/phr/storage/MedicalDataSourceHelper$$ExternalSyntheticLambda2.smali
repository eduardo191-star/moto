.class public final synthetic Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

.field public synthetic f$1:Landroid/health/connect/CreateMedicalDataSourceRequest;

.field public synthetic f$2:J

.field public synthetic f$3:Ljava/lang/String;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Object;
    .registers 14

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda2;->f$1:Landroid/health/connect/CreateMedicalDataSourceRequest;

    .line 4
    .line 5
    iget-wide v2, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda2;->f$2:J

    .line 6
    .line 7
    iget-object v6, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    .line 8
    .line 9
    iget-object p0, v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 10
    .line 11
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    new-instance v4, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 16
    .line 17
    const-string v5, "medical_data_source_table"

    .line 18
    .line 19
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    new-instance v7, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 23
    .line 24
    const-string v8, "row_id"

    .line 25
    .line 26
    const-string v9, "application_info_table"

    .line 27
    .line 28
    const-string v10, "app_info_id"

    .line 29
    .line 30
    invoke-direct {v7, v5, v9, v10, v8}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    const-string v8, "INNER"

    .line 34
    .line 35
    iput-object v8, v7, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 36
    .line 37
    iput-object v7, v4, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 38
    .line 39
    new-instance v7, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 40
    .line 41
    sget-object v8, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 42
    .line 43
    invoke-direct {v7, v8}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 44
    .line 45
    .line 46
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 47
    .line 48
    .line 49
    move-result-object v8

    .line 50
    invoke-static {v8}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 51
    .line 52
    .line 53
    move-result-object v8

    .line 54
    invoke-virtual {v7, v10, v8}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 55
    .line 56
    .line 57
    iput-object v7, v4, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 58
    .line 59
    iget-object v7, v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 60
    .line 61
    invoke-virtual {v7}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 62
    .line 63
    .line 64
    move-result-object v7

    .line 65
    invoke-static {v7, v4}, Lcom/android/server/healthconnect/storage/TransactionManager;->count(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)I

    .line 66
    .line 67
    .line 68
    move-result v4

    .line 69
    const/16 v7, 0x14

    .line 70
    .line 71
    if-ge v4, v7, :cond_bf

    .line 72
    .line 73
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 74
    .line 75
    .line 76
    move-result-object v11

    .line 77
    new-instance v4, Landroid/content/ContentValues;

    .line 78
    .line 79
    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 80
    .line 81
    .line 82
    const-string v7, "data_source_uuid"

    .line 83
    .line 84
    invoke-static {v11}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertUUIDToBytes(Ljava/util/UUID;)[B

    .line 85
    .line 86
    .line 87
    move-result-object v8

    .line 88
    invoke-virtual {v4, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 89
    .line 90
    .line 91
    const-string v7, "display_name"

    .line 92
    .line 93
    invoke-virtual {v1}, Landroid/health/connect/CreateMedicalDataSourceRequest;->getDisplayName()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v8

    .line 97
    invoke-virtual {v4, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v1}, Landroid/health/connect/CreateMedicalDataSourceRequest;->getFhirBaseUri()Landroid/net/Uri;

    .line 101
    .line 102
    .line 103
    move-result-object v7

    .line 104
    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v7

    .line 108
    const-string v8, "fhir_base_uri"

    .line 109
    .line 110
    invoke-virtual {v4, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v1}, Landroid/health/connect/CreateMedicalDataSourceRequest;->getFhirVersion()Landroid/health/connect/datatypes/FhirVersion;

    .line 114
    .line 115
    .line 116
    move-result-object v7

    .line 117
    invoke-virtual {v7}, Landroid/health/connect/datatypes/FhirVersion;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v7

    .line 121
    const-string v8, "fhir_version"

    .line 122
    .line 123
    invoke-virtual {v4, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 127
    .line 128
    .line 129
    move-result-object v2

    .line 130
    invoke-virtual {v4, v10, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {p0}, Ljava/time/Instant;->toEpochMilli()J

    .line 134
    .line 135
    .line 136
    move-result-wide v2

    .line 137
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    const-string v2, "last_modified_time"

    .line 142
    .line 143
    invoke-virtual {v4, v2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 144
    .line 145
    .line 146
    new-instance p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 147
    .line 148
    sget-object v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 149
    .line 150
    invoke-direct {p0, v5, v4, v2}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 151
    .line 152
    .line 153
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 154
    .line 155
    .line 156
    iget-object v4, v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 157
    .line 158
    sget-object v7, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 159
    .line 160
    const/4 v8, 0x0

    .line 161
    const/4 v9, 0x1

    .line 162
    move-object v5, p1

    .line 163
    invoke-virtual/range {v4 .. v9}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->addAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;IZ)V

    .line 164
    .line 165
    .line 166
    new-instance v4, Landroid/health/connect/datatypes/MedicalDataSource$Builder;

    .line 167
    .line 168
    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object v5

    .line 172
    invoke-virtual {v1}, Landroid/health/connect/CreateMedicalDataSourceRequest;->getFhirBaseUri()Landroid/net/Uri;

    .line 173
    .line 174
    .line 175
    move-result-object v7

    .line 176
    invoke-virtual {v1}, Landroid/health/connect/CreateMedicalDataSourceRequest;->getDisplayName()Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object v8

    .line 180
    invoke-virtual {v1}, Landroid/health/connect/CreateMedicalDataSourceRequest;->getFhirVersion()Landroid/health/connect/datatypes/FhirVersion;

    .line 181
    .line 182
    .line 183
    move-result-object v9

    .line 184
    invoke-direct/range {v4 .. v9}, Landroid/health/connect/datatypes/MedicalDataSource$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Landroid/health/connect/datatypes/FhirVersion;)V

    .line 185
    .line 186
    .line 187
    invoke-virtual {v4}, Landroid/health/connect/datatypes/MedicalDataSource$Builder;->build()Landroid/health/connect/datatypes/MedicalDataSource;

    .line 188
    .line 189
    .line 190
    move-result-object p0

    .line 191
    return-object p0

    .line 192
    :cond_bf
    const-string p0, "The maximum number of data sources has been reached."

    .line 193
    .line 194
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 195
    .line 196
    .line 197
    const/4 p0, 0x0

    .line 198
    return-object p0
.end method
