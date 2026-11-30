.class public final Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;
.super Lcom/android/server/healthconnect/storage/DatabaseHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final APP_ID_COLUMN_NAME:Ljava/lang/String; = "app_id"

.field public static final MEDICAL_DATA_SOURCE_ID_COLUMN_NAME:Ljava/lang/String; = "medical_data_source_id"

.field public static final MEDICAL_RESOURCE_TYPE_COLUMN_NAME:Ljava/lang/String; = "medical_resource_type"

.field public static final OPERATION_TYPE_COLUMN_NAME:Ljava/lang/String; = "operation_type"

.field public static final RECORD_TYPE_COLUMN_NAME:Ljava/lang/String; = "record_type"

.field public static final TIME_COLUMN_NAME:Ljava/lang/String; = "time"

.field public static final UUIDS_COLUMN_NAME:Ljava/lang/String; = "uuids"


# instance fields
.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method public static toByteArray(Ljava/util/List;)[B
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/MedicalResourceId;",
            ">;)[B"
        }
    .end annotation

    .line 1
    invoke-static {}, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceIdList;->newBuilder()Lcom/android/server/healthconnect/proto/serialization/MedicalResourceIdList$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    new-instance v1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 13
    .line 14
    .line 15
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 24
    .line 25
    .line 26
    iget-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 27
    .line 28
    check-cast v1, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceIdList;

    .line 29
    .line 30
    invoke-static {v1, p0}, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceIdList;->-$$Nest$maddAllMedicalResourceId(Lcom/android/server/healthconnect/proto/serialization/MedicalResourceIdList;Ljava/lang/Iterable;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    check-cast p0, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceIdList;

    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0
.end method

.method public static toMedicalResourceIdList([B)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Landroid/health/connect/MedicalResourceId;",
            ">;"
        }
    .end annotation

    .line 1
    :try_start_0
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceIdList;->parseFrom([B)Lcom/android/server/healthconnect/proto/serialization/MedicalResourceIdList;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/serialization/MedicalResourceIdList;->getMedicalResourceIdList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    new-instance v0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 17
    .line 18
    .line 19
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object p0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1b

    .line 27
    return-object p0

    .line 28
    :catch_1b
    move-exception p0

    .line 29
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 30
    .line 31
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    .line 32
    .line 33
    .line 34
    throw v0
.end method


# virtual methods
.method public final getChangeLogs(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;Landroid/health/connect/changelog/ChangeLogsRequest;Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;)Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;
    .registers 15

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 2
    .line 3
    sget-object v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 6
    .line 7
    .line 8
    iget-wide v1, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mRowIdChangeLogs:J

    .line 9
    .line 10
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    iget-object v2, v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->mClauses:Ljava/util/List;

    .line 15
    .line 16
    new-instance v3, Ljava/lang/StringBuilder;

    .line 17
    .line 18
    const-string v4, "row_id > \'"

    .line 19
    .line 20
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    const-string v1, "\'"

    .line 27
    .line 28
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    new-instance v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 39
    .line 40
    sget-object v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->OR:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 41
    .line 42
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 43
    .line 44
    .line 45
    iget-object v2, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mRecordTypes:Ljava/util/List;

    .line 46
    .line 47
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    if-nez v2, :cond_3b

    .line 52
    .line 53
    const-string v2, "record_type"

    .line 54
    .line 55
    iget-object v3, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mRecordTypes:Ljava/util/List;

    .line 56
    .line 57
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInIntsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 58
    .line 59
    .line 60
    :cond_3b
    iget-object v2, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mMedicalResourceTypes:Ljava/util/List;

    .line 61
    .line 62
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 63
    .line 64
    .line 65
    move-result v2

    .line 66
    if-nez v2, :cond_4a

    .line 67
    .line 68
    const-string v2, "medical_resource_type"

    .line 69
    .line 70
    iget-object v3, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mMedicalResourceTypes:Ljava/util/List;

    .line 71
    .line 72
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInIntsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 73
    .line 74
    .line 75
    :cond_4a
    filled-new-array {v1}, [Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addNestedWhereClauses([Lcom/android/server/healthconnect/storage/utils/WhereClauses;)V

    .line 80
    .line 81
    .line 82
    iget-object v1, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mPackageNamesToFilter:Ljava/util/List;

    .line 83
    .line 84
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 85
    .line 86
    .line 87
    move-result v1

    .line 88
    if-nez v1, :cond_64

    .line 89
    .line 90
    iget-object v1, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mPackageNamesToFilter:Ljava/util/List;

    .line 91
    .line 92
    invoke-virtual {p1, v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoIds(Ljava/util/List;)Ljava/util/List;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    const-string v1, "app_id"

    .line 97
    .line 98
    invoke-virtual {v0, v1, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 99
    .line 100
    .line 101
    :cond_64
    invoke-virtual {p3}, Landroid/health/connect/changelog/ChangeLogsRequest;->getPageSize()I

    .line 102
    .line 103
    .line 104
    move-result p1

    .line 105
    new-instance v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 106
    .line 107
    const-string v2, "change_logs_table"

    .line 108
    .line 109
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 113
    .line 114
    add-int/lit8 v0, p1, 0x1

    .line 115
    .line 116
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mLimit:Ljava/lang/Integer;

    .line 121
    .line 122
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 123
    .line 124
    invoke-direct {v0}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 125
    .line 126
    .line 127
    const-string v2, "row_id"

    .line 128
    .line 129
    const/4 v3, 0x1

    .line 130
    invoke-virtual {v0, v2, v3}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 131
    .line 132
    .line 133
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 134
    .line 135
    new-instance v0, Ljava/util/ArrayList;

    .line 136
    .line 137
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 138
    .line 139
    .line 140
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 141
    .line 142
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 143
    .line 144
    .line 145
    move-result-object p0

    .line 146
    const/4 v1, 0x0

    .line 147
    const-wide/16 v4, -0x1

    .line 148
    .line 149
    move v6, v1

    .line 150
    move-wide v7, v4

    .line 151
    :goto_96
    :try_start_96
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    .line 152
    .line 153
    .line 154
    move-result v9

    .line 155
    if-eqz v9, :cond_b9

    .line 156
    .line 157
    if-lt v6, p1, :cond_a0

    .line 158
    .line 159
    move p1, v3

    .line 160
    goto :goto_ba

    .line 161
    :cond_a0
    invoke-static {p0}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRow;->-$$Nest$smreadFromCursor(Landroid/database/Cursor;)Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRow;

    .line 162
    .line 163
    .line 164
    move-result-object v7

    .line 165
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    .line 167
    .line 168
    invoke-interface {v7}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRow;->count()I

    .line 169
    .line 170
    .line 171
    move-result v7

    .line 172
    add-int/2addr v6, v7

    .line 173
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 174
    .line 175
    .line 176
    move-result v7

    .line 177
    invoke-interface {p0, v7}, Landroid/database/Cursor;->getInt(I)I

    .line 178
    .line 179
    .line 180
    move-result v7
    :try_end_b4
    .catchall {:try_start_96 .. :try_end_b4} :catchall_b6

    .line 181
    int-to-long v7, v7

    .line 182
    goto :goto_96

    .line 183
    :catchall_b6
    move-exception p1

    .line 184
    goto/16 :goto_229

    .line 185
    .line 186
    :cond_b9
    move p1, v1

    .line 187
    :goto_ba
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 188
    .line 189
    .line 190
    cmp-long p0, v7, v4

    .line 191
    .line 192
    if-eqz p0, :cond_114

    .line 193
    .line 194
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 195
    .line 196
    .line 197
    new-instance p0, Landroid/content/ContentValues;

    .line 198
    .line 199
    invoke-direct {p0}, Landroid/content/ContentValues;-><init>()V

    .line 200
    .line 201
    .line 202
    const-string p3, ","

    .line 203
    .line 204
    iget-object v2, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mPackageNamesToFilter:Ljava/util/List;

    .line 205
    .line 206
    invoke-static {p3, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object p3

    .line 210
    const-string v2, "packages_to_filter"

    .line 211
    .line 212
    invoke-virtual {p0, v2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    iget-object p3, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mRecordTypes:Ljava/util/List;

    .line 216
    .line 217
    invoke-static {p3}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->flattenIntCollection(Ljava/util/Collection;)Ljava/lang/String;

    .line 218
    .line 219
    .line 220
    move-result-object p3

    .line 221
    const-string v2, "record_types"

    .line 222
    .line 223
    invoke-virtual {p0, v2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    .line 225
    .line 226
    const-string p3, "package_name"

    .line 227
    .line 228
    iget-object v2, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mRequestingPackageName:Ljava/lang/String;

    .line 229
    .line 230
    invoke-virtual {p0, p3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    const-string p3, "row_id_change_logs_table"

    .line 234
    .line 235
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 236
    .line 237
    .line 238
    move-result-object v2

    .line 239
    invoke-virtual {p0, p3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 240
    .line 241
    .line 242
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 243
    .line 244
    .line 245
    move-result p3

    .line 246
    if-eqz p3, :cond_102

    .line 247
    .line 248
    iget-object p2, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mMedicalResourceTypes:Ljava/util/List;

    .line 249
    .line 250
    invoke-static {p2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->flattenIntCollection(Ljava/util/Collection;)Ljava/lang/String;

    .line 251
    .line 252
    .line 253
    move-result-object p2

    .line 254
    const-string p3, "medical_resource_types"

    .line 255
    .line 256
    invoke-virtual {p0, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    .line 258
    .line 259
    :cond_102
    iget-object p2, p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 260
    .line 261
    new-instance p3, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 262
    .line 263
    const-string p4, "change_log_request_table"

    .line 264
    .line 265
    invoke-direct {p3, p4, p0}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 266
    .line 267
    .line 268
    invoke-virtual {p2, p3}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 269
    .line 270
    .line 271
    move-result-wide p2

    .line 272
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 273
    .line 274
    .line 275
    move-result-object p0

    .line 276
    goto :goto_118

    .line 277
    :cond_114
    invoke-virtual {p3}, Landroid/health/connect/changelog/ChangeLogsRequest;->getToken()Ljava/lang/String;

    .line 278
    .line 279
    .line 280
    move-result-object p0

    .line 281
    :goto_118
    new-instance p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;

    .line 282
    .line 283
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 284
    .line 285
    .line 286
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 287
    .line 288
    .line 289
    move-result-object p3

    .line 290
    new-instance p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda0;

    .line 291
    .line 292
    invoke-direct {p4, v3}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda0;-><init>(I)V

    .line 293
    .line 294
    .line 295
    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 296
    .line 297
    .line 298
    move-result-object p3

    .line 299
    const-class p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;

    .line 300
    .line 301
    new-instance v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda1;

    .line 302
    .line 303
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 304
    .line 305
    .line 306
    iput-object p4, v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Class;

    .line 307
    .line 308
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 309
    .line 310
    .line 311
    invoke-interface {p3, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 312
    .line 313
    .line 314
    move-result-object p3

    .line 315
    const-class p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;

    .line 316
    .line 317
    new-instance v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;

    .line 318
    .line 319
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;-><init>(I)V

    .line 320
    .line 321
    .line 322
    iput-object p4, v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Class;

    .line 323
    .line 324
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 325
    .line 326
    .line 327
    invoke-interface {p3, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 328
    .line 329
    .line 330
    move-result-object p3

    .line 331
    new-instance p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 332
    .line 333
    const/4 v2, 0x2

    .line 334
    invoke-direct {p4, v2}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 335
    .line 336
    .line 337
    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 338
    .line 339
    .line 340
    move-result-object p3

    .line 341
    invoke-interface {p3}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 342
    .line 343
    .line 344
    move-result-object p3

    .line 345
    iput-object p3, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mDeletedLogs:Ljava/util/List;

    .line 346
    .line 347
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 348
    .line 349
    .line 350
    move-result-object p3

    .line 351
    new-instance p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda0;

    .line 352
    .line 353
    invoke-direct {p4, v2}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda0;-><init>(I)V

    .line 354
    .line 355
    .line 356
    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 357
    .line 358
    .line 359
    move-result-object p3

    .line 360
    const-class p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;

    .line 361
    .line 362
    new-instance v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda1;

    .line 363
    .line 364
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 365
    .line 366
    .line 367
    iput-object p4, v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Class;

    .line 368
    .line 369
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 370
    .line 371
    .line 372
    invoke-interface {p3, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 373
    .line 374
    .line 375
    move-result-object p3

    .line 376
    const-class p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogRecordRow;

    .line 377
    .line 378
    new-instance v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;

    .line 379
    .line 380
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;-><init>(I)V

    .line 381
    .line 382
    .line 383
    iput-object p4, v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Class;

    .line 384
    .line 385
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 386
    .line 387
    .line 388
    invoke-interface {p3, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 389
    .line 390
    .line 391
    move-result-object p3

    .line 392
    new-instance p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 393
    .line 394
    const/4 v2, 0x4

    .line 395
    invoke-direct {p4, v2}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 396
    .line 397
    .line 398
    new-instance v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 399
    .line 400
    const/4 v3, 0x5

    .line 401
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 402
    .line 403
    .line 404
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 405
    .line 406
    .line 407
    move-result-object v3

    .line 408
    invoke-static {v2, v3}, Ljava/util/stream/Collectors;->flatMapping(Ljava/util/function/Function;Ljava/util/stream/Collector;)Ljava/util/stream/Collector;

    .line 409
    .line 410
    .line 411
    move-result-object v2

    .line 412
    invoke-static {p4, v2}, Ljava/util/stream/Collectors;->groupingBy(Ljava/util/function/Function;Ljava/util/stream/Collector;)Ljava/util/stream/Collector;

    .line 413
    .line 414
    .line 415
    move-result-object p4

    .line 416
    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 417
    .line 418
    .line 419
    move-result-object p3

    .line 420
    check-cast p3, Ljava/util/Map;

    .line 421
    .line 422
    iput-object p3, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mRecordTypeToUpsertedUuids:Ljava/util/Map;

    .line 423
    .line 424
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 425
    .line 426
    .line 427
    move-result-object p3

    .line 428
    new-instance p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda0;

    .line 429
    .line 430
    invoke-direct {p4, v1}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda0;-><init>(I)V

    .line 431
    .line 432
    .line 433
    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 434
    .line 435
    .line 436
    move-result-object p3

    .line 437
    const-class p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogMedicalResourceRow;

    .line 438
    .line 439
    new-instance v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda1;

    .line 440
    .line 441
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 442
    .line 443
    .line 444
    iput-object p4, v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Class;

    .line 445
    .line 446
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 447
    .line 448
    .line 449
    invoke-interface {p3, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 450
    .line 451
    .line 452
    move-result-object p3

    .line 453
    const-class p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogMedicalResourceRow;

    .line 454
    .line 455
    new-instance v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;

    .line 456
    .line 457
    invoke-direct {v2, v1}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;-><init>(I)V

    .line 458
    .line 459
    .line 460
    iput-object p4, v2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Class;

    .line 461
    .line 462
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 463
    .line 464
    .line 465
    invoke-interface {p3, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 466
    .line 467
    .line 468
    move-result-object p3

    .line 469
    new-instance p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 470
    .line 471
    const/4 v2, 0x3

    .line 472
    invoke-direct {p4, v2}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 473
    .line 474
    .line 475
    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 476
    .line 477
    .line 478
    move-result-object p3

    .line 479
    invoke-interface {p3}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 480
    .line 481
    .line 482
    move-result-object p3

    .line 483
    iput-object p3, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mDeletedMedicalResources:Ljava/util/List;

    .line 484
    .line 485
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 486
    .line 487
    .line 488
    move-result-object p3

    .line 489
    new-instance p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda0;

    .line 490
    .line 491
    invoke-direct {p4, v2}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda0;-><init>(I)V

    .line 492
    .line 493
    .line 494
    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 495
    .line 496
    .line 497
    move-result-object p3

    .line 498
    const-class p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogMedicalResourceRow;

    .line 499
    .line 500
    new-instance v0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda1;

    .line 501
    .line 502
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 503
    .line 504
    .line 505
    iput-object p4, v0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Class;

    .line 506
    .line 507
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 508
    .line 509
    .line 510
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 511
    .line 512
    .line 513
    move-result-object p3

    .line 514
    const-class p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$ChangeLogMedicalResourceRow;

    .line 515
    .line 516
    new-instance v0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;

    .line 517
    .line 518
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;-><init>(I)V

    .line 519
    .line 520
    .line 521
    iput-object p4, v0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Class;

    .line 522
    .line 523
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 524
    .line 525
    .line 526
    invoke-interface {p3, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 527
    .line 528
    .line 529
    move-result-object p3

    .line 530
    new-instance p4, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 531
    .line 532
    const/4 v0, 0x6

    .line 533
    invoke-direct {p4, v0}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 534
    .line 535
    .line 536
    invoke-interface {p3, p4}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 537
    .line 538
    .line 539
    move-result-object p3

    .line 540
    invoke-interface {p3}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 541
    .line 542
    .line 543
    move-result-object p3

    .line 544
    iput-object p3, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mUpsertedMedicalResourceIds:Ljava/util/List;

    .line 545
    .line 546
    iput-object p0, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mNextPageToken:Ljava/lang/String;

    .line 547
    .line 548
    iput-boolean p1, p2, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mHasMorePages:Z

    .line 549
    .line 550
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 551
    .line 552
    .line 553
    return-object p2

    .line 554
    :goto_229
    if-eqz p0, :cond_233

    .line 555
    .line 556
    :try_start_22b
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_22e
    .catchall {:try_start_22b .. :try_end_22e} :catchall_22f

    .line 557
    .line 558
    .line 559
    goto :goto_233

    .line 560
    :catchall_22f
    move-exception p0

    .line 561
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 562
    .line 563
    .line 564
    :cond_233
    :goto_233
    throw p1
.end method

.method public final getLatestRowId()J
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "SELECT MAX(row_id) as row_id FROM change_logs_table"

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-virtual {p0, v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    :try_start_d
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 15
    .line 16
    .line 17
    const-string v0, "row_id"

    .line 18
    .line 19
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 24
    .line 25
    .line 26
    move-result-wide v0
    :try_end_1a
    .catchall {:try_start_d .. :try_end_1a} :catchall_1e

    .line 27
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 28
    .line 29
    .line 30
    return-wide v0

    .line 31
    :catchall_1e
    move-exception v0

    .line 32
    if-eqz p0, :cond_29

    .line 33
    .line 34
    :try_start_21
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_25

    .line 35
    .line 36
    .line 37
    goto :goto_29

    .line 38
    :catchall_25
    move-exception p0

    .line 39
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 40
    .line 41
    .line 42
    :cond_29
    :goto_29
    throw v0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "change_logs_table"

    .line 2
    .line 3
    return-object p0
.end method
