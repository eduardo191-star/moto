.class public final synthetic Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

.field public synthetic f$1:Ljava/util/UUID;

.field public synthetic f$2:Ljava/lang/Long;

.field public synthetic f$3:Ljava/lang/String;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 13

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda1;->f$1:Ljava/util/UUID;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Long;

    .line 6
    .line 7
    iget-object v5, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {v1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    new-instance v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 14
    .line 15
    const-string v9, "medical_data_source_table"

    .line 16
    .line 17
    invoke-direct {v3, v9}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 21
    .line 22
    .line 23
    move-result v4

    .line 24
    if-eqz v4, :cond_21

    .line 25
    .line 26
    new-instance p0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 27
    .line 28
    sget-object v4, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 29
    .line 30
    invoke-direct {p0, v4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 31
    .line 32
    .line 33
    goto :goto_25

    .line 34
    :cond_21
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getReadTableWhereClause(Ljava/util/List;)Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    :goto_25
    const-string v10, "app_info_id"

    .line 39
    .line 40
    if-eqz v2, :cond_30

    .line 41
    .line 42
    invoke-static {v2}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    invoke-virtual {p0, v10, v4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 47
    .line 48
    .line 49
    :cond_30
    iput-object p0, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 50
    .line 51
    const/4 p0, 0x0

    .line 52
    invoke-virtual {v3, p0}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    const/4 v3, 0x0

    .line 57
    invoke-virtual {p1, p0, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    :try_start_3c
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    const/4 v4, 0x1

    .line 66
    if-eq v3, v4, :cond_74

    .line 67
    .line 68
    new-instance p1, Ljava/lang/IllegalArgumentException;
    :try_end_45
    .catchall {:try_start_3c .. :try_end_45} :catchall_5b

    .line 69
    .line 70
    const-string v0, "Id "

    .line 71
    .line 72
    if-nez v2, :cond_5f

    .line 73
    .line 74
    :try_start_49
    new-instance v2, Ljava/lang/StringBuilder;

    .line 75
    .line 76
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    const-string v0, " does not exist"

    .line 83
    .line 84
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    goto :goto_70

    .line 92
    :catchall_5b
    move-exception v0

    .line 93
    move-object p1, v0

    .line 94
    goto/16 :goto_f1

    .line 95
    .line 96
    :cond_5f
    new-instance v2, Ljava/lang/StringBuilder;

    .line 97
    .line 98
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    const-string v0, " does not exist or is owned by another app"

    .line 105
    .line 106
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    :goto_70
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    throw p1
    :try_end_74
    .catchall {:try_start_49 .. :try_end_74} :catchall_5b

    .line 117
    :cond_74
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 118
    .line 119
    .line 120
    if-eqz v5, :cond_8c

    .line 121
    .line 122
    if-eqz v2, :cond_8c

    .line 123
    .line 124
    invoke-static {v1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getMedicalResourceTypesBelongingToDataSourceIds(Ljava/util/List;)Ljava/util/Set;

    .line 129
    .line 130
    .line 131
    move-result-object v6

    .line 132
    iget-object v3, v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 133
    .line 134
    const/4 v7, 0x1

    .line 135
    const/4 v8, 0x1

    .line 136
    move-object v4, p1

    .line 137
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->addAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;IZ)V

    .line 138
    .line 139
    .line 140
    goto :goto_8d

    .line 141
    :cond_8c
    move-object v4, p1

    .line 142
    :goto_8d
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 143
    .line 144
    .line 145
    move-result p0

    .line 146
    if-eqz p0, :cond_cc

    .line 147
    .line 148
    invoke-static {v1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 149
    .line 150
    .line 151
    move-result-object p0

    .line 152
    sget-object p1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 153
    .line 154
    new-instance p1, Ljava/util/ArrayList;

    .line 155
    .line 156
    sget-object v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sMedicalResourceColumns:Ljava/util/List;

    .line 157
    .line 158
    invoke-direct {p1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 159
    .line 160
    .line 161
    sget-object v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 162
    .line 163
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    .line 165
    .line 166
    new-instance v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 167
    .line 168
    const-string v5, "medical_resource_table"

    .line 169
    .line 170
    invoke-direct {v3, v5}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    iput-object p1, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 174
    .line 175
    if-nez v2, :cond_b9

    .line 176
    .line 177
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalResourceIndicesTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 178
    .line 179
    .line 180
    move-result-object p1

    .line 181
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithMedicalDataSourceFilterOnDataSourceIds(Ljava/util/List;Lcom/android/server/healthconnect/storage/utils/SqlJoin;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 182
    .line 183
    .line 184
    move-result-object p0

    .line 185
    goto :goto_c5

    .line 186
    :cond_b9
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 187
    .line 188
    .line 189
    move-result-wide v5

    .line 190
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalResourceIndicesTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 191
    .line 192
    .line 193
    move-result-object p1

    .line 194
    invoke-static {p0, v5, v6, p1}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithMedicalDataSourceFilterOnDataSourceIdsAndAppId(Ljava/util/List;JLcom/android/server/healthconnect/storage/utils/SqlJoin;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 195
    .line 196
    .line 197
    move-result-object p0

    .line 198
    :goto_c5
    iput-object p0, v3, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 199
    .line 200
    iget-object p0, v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mMedicalChangeLogsHelper:Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;

    .line 201
    .line 202
    invoke-virtual {p0, v4, v3, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;->generateDeletionChangeLogsForMedicalResources(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Ljava/lang/Long;)V

    .line 203
    .line 204
    .line 205
    :cond_cc
    new-instance p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 206
    .line 207
    invoke-direct {p0, v9}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 208
    .line 209
    .line 210
    invoke-static {v1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 211
    .line 212
    .line 213
    move-result-object p1

    .line 214
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getListOfHexStrings(Ljava/util/List;)Ljava/util/List;

    .line 215
    .line 216
    .line 217
    move-result-object p1

    .line 218
    const-string v0, "data_source_uuid"

    .line 219
    .line 220
    invoke-virtual {p0, v0, p1}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->setIds(Ljava/lang/String;Ljava/util/List;)V

    .line 221
    .line 222
    .line 223
    if-nez v2, :cond_e1

    .line 224
    .line 225
    goto :goto_e9

    .line 226
    :cond_e1
    invoke-static {v2}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 227
    .line 228
    .line 229
    move-result-object p1

    .line 230
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mPackageFilters:Ljava/util/List;

    .line 231
    .line 232
    iput-object v10, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mPackageColumnName:Ljava/lang/String;

    .line 233
    .line 234
    :goto_e9
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->getDeleteCommand()Ljava/lang/String;

    .line 235
    .line 236
    .line 237
    move-result-object p0

    .line 238
    invoke-virtual {v4, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 239
    .line 240
    .line 241
    return-void

    .line 242
    :goto_f1
    if-eqz p0, :cond_fc

    .line 243
    .line 244
    :try_start_f3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_f6
    .catchall {:try_start_f3 .. :try_end_f6} :catchall_f7

    .line 245
    .line 246
    .line 247
    goto :goto_fc

    .line 248
    :catchall_f7
    move-exception v0

    .line 249
    move-object p0, v0

    .line 250
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 251
    .line 252
    .line 253
    :cond_fc
    :goto_fc
    throw p1
.end method
