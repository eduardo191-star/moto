.class public final synthetic Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

.field public synthetic f$1:Ljava/lang/String;

.field public synthetic f$2:Ljava/lang/Long;

.field public synthetic f$3:Ljava/util/List;

.field public synthetic f$4:Ljava/util/Set;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 2
    .line 3
    iget-object v3, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v7, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Long;

    .line 6
    .line 7
    iget-object v8, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;->f$3:Ljava/util/List;

    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;->f$4:Ljava/util/Set;

    .line 10
    .line 11
    if-eqz v3, :cond_57

    .line 12
    .line 13
    if-eqz v7, :cond_57

    .line 14
    .line 15
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    .line 16
    .line 17
    .line 18
    move-result-wide v1

    .line 19
    invoke-static {v8, p0, v1, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getFilteredReadRequestForDistinctResourceTypes(Ljava/util/List;Ljava/util/Set;J)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    new-instance v4, Ljava/util/HashSet;

    .line 24
    .line 25
    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    const/4 v2, 0x0

    .line 33
    invoke-virtual {p1, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    :try_start_24
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-eqz v2, :cond_45

    .line 42
    .line 43
    :cond_2a
    const-string v2, "medical_resource_type"

    .line 44
    .line 45
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 46
    .line 47
    .line 48
    move-result v2

    .line 49
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 50
    .line 51
    .line 52
    move-result v2

    .line 53
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    .line 61
    .line 62
    .line 63
    move-result v2
    :try_end_3f
    .catchall {:try_start_24 .. :try_end_3f} :catchall_42

    .line 64
    if-nez v2, :cond_2a

    .line 65
    .line 66
    goto :goto_45

    .line 67
    :catchall_42
    move-exception v0

    .line 68
    move-object p0, v0

    .line 69
    goto :goto_59

    .line 70
    :cond_45
    :goto_45
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 71
    .line 72
    .line 73
    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    .line 74
    .line 75
    .line 76
    move-result v1

    .line 77
    if-nez v1, :cond_57

    .line 78
    .line 79
    iget-object v1, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 80
    .line 81
    const/4 v5, 0x1

    .line 82
    const/4 v6, 0x0

    .line 83
    move-object v2, p1

    .line 84
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->addAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;IZ)V

    .line 85
    .line 86
    .line 87
    goto :goto_65

    .line 88
    :cond_57
    move-object v2, p1

    .line 89
    goto :goto_65

    .line 90
    :goto_59
    if-eqz v1, :cond_64

    .line 91
    .line 92
    :try_start_5b
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_5f

    .line 93
    .line 94
    .line 95
    goto :goto_64

    .line 96
    :catchall_5f
    move-exception v0

    .line 97
    move-object p1, v0

    .line 98
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 99
    .line 100
    .line 101
    :cond_64
    :goto_64
    throw p0

    .line 102
    :goto_65
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 103
    .line 104
    .line 105
    move-result p1

    .line 106
    if-eqz p1, :cond_74

    .line 107
    .line 108
    invoke-static {v8, p0, v7}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getFilteredReadRequestForResources(Ljava/util/List;Ljava/util/Set;Ljava/lang/Long;)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 109
    .line 110
    .line 111
    move-result-object p1

    .line 112
    iget-object v0, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mMedicalChangeLogsHelper:Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;

    .line 113
    .line 114
    invoke-virtual {v0, v2, p1, v7}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;->generateDeletionChangeLogsForMedicalResources(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Ljava/lang/Long;)V

    .line 115
    .line 116
    .line 117
    :cond_74
    sget-object p1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 118
    .line 119
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    .line 120
    .line 121
    .line 122
    move-result p1

    .line 123
    sget-object v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 124
    .line 125
    if-eqz p1, :cond_84

    .line 126
    .line 127
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 128
    .line 129
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 130
    .line 131
    .line 132
    goto :goto_88

    .line 133
    :cond_84
    invoke-static {v8}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getReadTableWhereClause(Ljava/util/List;)Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    :goto_88
    if-eqz v7, :cond_93

    .line 138
    .line 139
    const-string v1, "app_info_id"

    .line 140
    .line 141
    invoke-static {v7}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 142
    .line 143
    .line 144
    move-result-object v3

    .line 145
    invoke-virtual {p1, v1, v3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 146
    .line 147
    .line 148
    :cond_93
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalDataSourceTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    iput-object p1, v1, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableToJoinWhereClause:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 153
    .line 154
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithIndicesTableFilterOnMedicalResourceTypes(Ljava/util/Set;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 155
    .line 156
    .line 157
    move-result-object p0

    .line 158
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 159
    .line 160
    .line 161
    new-instance p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 162
    .line 163
    const-string v1, "medical_resource_table"

    .line 164
    .line 165
    invoke-direct {p1, v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    iput-object p0, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 169
    .line 170
    const-string p0, "medical_resource_row_id"

    .line 171
    .line 172
    invoke-static {p0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 173
    .line 174
    .line 175
    move-result-object v3

    .line 176
    iput-object v3, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 177
    .line 178
    new-instance v3, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 179
    .line 180
    invoke-direct {v3, v0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 181
    .line 182
    .line 183
    new-instance v4, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 184
    .line 185
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 186
    .line 187
    .line 188
    invoke-virtual {v4, p0, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInSQLRequestClause(Ljava/lang/String;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)V

    .line 189
    .line 190
    .line 191
    filled-new-array {v4}, [Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 192
    .line 193
    .line 194
    move-result-object p0

    .line 195
    invoke-virtual {v3, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addNestedWhereClauses([Lcom/android/server/healthconnect/storage/utils/WhereClauses;)V

    .line 196
    .line 197
    .line 198
    new-instance p0, Ljava/lang/StringBuilder;

    .line 199
    .line 200
    const-string p1, "DELETE FROM "

    .line 201
    .line 202
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 203
    .line 204
    .line 205
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    new-instance v4, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 209
    .line 210
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 211
    .line 212
    .line 213
    filled-new-array {v3}, [Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 214
    .line 215
    .line 216
    move-result-object p1

    .line 217
    invoke-virtual {v4, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addNestedWhereClauses([Lcom/android/server/healthconnect/storage/utils/WhereClauses;)V

    .line 218
    .line 219
    .line 220
    const/4 v5, 0x0

    .line 221
    const-wide/16 v6, -0x1

    .line 222
    .line 223
    move-wide v8, v6

    .line 224
    invoke-virtual/range {v4 .. v9}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereBetweenTimeClause(Ljava/lang/String;JJ)V

    .line 225
    .line 226
    .line 227
    const/4 p1, 0x1

    .line 228
    invoke-virtual {v4, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->get(Z)Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object p1

    .line 232
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    .line 234
    .line 235
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object p0

    .line 239
    invoke-virtual {v2, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 240
    .line 241
    .line 242
    return-void
.end method
