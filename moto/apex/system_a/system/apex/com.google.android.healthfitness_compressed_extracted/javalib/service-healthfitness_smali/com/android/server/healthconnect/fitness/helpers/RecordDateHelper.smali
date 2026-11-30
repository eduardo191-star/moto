.class public final Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;
.super Lcom/android/server/healthconnect/storage/DatabaseHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method public static getUpsertTableRequest(IJ)Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;
    .registers 6

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 2
    .line 3
    new-instance v1, Landroid/content/ContentValues;

    .line 4
    .line 5
    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 6
    .line 7
    .line 8
    const-string v2, "epoch_days"

    .line 9
    .line 10
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 15
    .line 16
    .line 17
    const-string p1, "record_type_id"

    .line 18
    .line 19
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-virtual {v1, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 24
    .line 25
    .line 26
    const-string p0, "activity_date_table"

    .line 27
    .line 28
    invoke-direct {v0, p0, v1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 29
    .line 30
    .line 31
    return-object v0
.end method


# virtual methods
.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "activity_date_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final reSyncByRecordTypeIds(Ljava/util/List;)V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 2
    .line 3
    new-instance v1, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    new-instance v2, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 9
    .line 10
    const-string v3, "activity_date_table"

    .line 11
    .line 12
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    new-instance v4, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper$$ExternalSyntheticLambda0;

    .line 20
    .line 21
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    invoke-interface {v3}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    const-string v4, "record_type_id"

    .line 33
    .line 34
    invoke-virtual {v2, v4, v3}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->setIds(Ljava/lang/String;Ljava/util/List;)V

    .line 35
    .line 36
    .line 37
    new-instance v3, Ljava/util/HashMap;

    .line 38
    .line 39
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    :goto_2d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    const/4 v5, 0x1

    .line 51
    if-eqz v4, :cond_8c

    .line 52
    .line 53
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    check-cast v4, Ljava/lang/Integer;

    .line 58
    .line 59
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 60
    .line 61
    .line 62
    move-result v6

    .line 63
    iget-object v7, p0, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 64
    .line 65
    invoke-virtual {v7, v6}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 66
    .line 67
    .line 68
    move-result-object v6

    .line 69
    iget-object v6, v6, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 70
    .line 71
    new-instance v7, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 72
    .line 73
    invoke-virtual {v6}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v6

    .line 77
    invoke-direct {v7, v6}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    const-string v6, "local_date"

    .line 81
    .line 82
    invoke-static {v6}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 83
    .line 84
    .line 85
    move-result-object v8

    .line 86
    iput-object v8, v7, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 87
    .line 88
    iput-boolean v5, v7, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 89
    .line 90
    invoke-virtual {v0, v7}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 91
    .line 92
    .line 93
    move-result-object v5

    .line 94
    :try_start_5d
    new-instance v7, Ljava/util/ArrayList;

    .line 95
    .line 96
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 97
    .line 98
    .line 99
    :goto_62
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    .line 100
    .line 101
    .line 102
    move-result v8

    .line 103
    if-eqz v8, :cond_7a

    .line 104
    .line 105
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    move-result v8

    .line 109
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getLong(I)J

    .line 110
    .line 111
    .line 112
    move-result-wide v8

    .line 113
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 114
    .line 115
    .line 116
    move-result-object v8

    .line 117
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    goto :goto_62

    .line 121
    :catchall_78
    move-exception p0

    .line 122
    goto :goto_81

    .line 123
    :cond_7a
    invoke-virtual {v3, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7d
    .catchall {:try_start_5d .. :try_end_7d} :catchall_78

    .line 124
    .line 125
    .line 126
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 127
    .line 128
    .line 129
    goto :goto_2d

    .line 130
    :goto_81
    if-eqz v5, :cond_8b

    .line 131
    .line 132
    :try_start_83
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_86
    .catchall {:try_start_83 .. :try_end_86} :catchall_87

    .line 133
    .line 134
    .line 135
    goto :goto_8b

    .line 136
    :catchall_87
    move-exception p1

    .line 137
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 138
    .line 139
    .line 140
    :cond_8b
    :goto_8b
    throw p0

    .line 141
    :cond_8c
    new-instance p1, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda1;

    .line 142
    .line 143
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 144
    .line 145
    .line 146
    iput-object v1, p1, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda1;->f$0:Ljava/util/List;

    .line 147
    .line 148
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v3, p1}, Ljava/util/HashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 152
    .line 153
    .line 154
    invoke-virtual {v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getWritableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 155
    .line 156
    .line 157
    move-result-object p1

    .line 158
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 159
    .line 160
    .line 161
    :try_start_a0
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->getDeleteCommand()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v0

    .line 165
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    new-instance v0, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda2;

    .line 169
    .line 170
    invoke-direct {v0, v5}, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 171
    .line 172
    .line 173
    iput-object p0, v0, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 174
    .line 175
    iput-object p1, v0, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Object;

    .line 176
    .line 177
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 178
    .line 179
    .line 180
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    .line 181
    .line 182
    .line 183
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_b9
    .catchall {:try_start_a0 .. :try_end_b9} :catchall_bd

    .line 184
    .line 185
    .line 186
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 187
    .line 188
    .line 189
    return-void

    .line 190
    :catchall_bd
    move-exception p0

    .line 191
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 192
    .line 193
    .line 194
    throw p0
.end method
