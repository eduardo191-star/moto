.class public final synthetic Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

.field public synthetic f$1:Ljava/lang/String;

.field public synthetic f$2:Ljava/util/List;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 4
    .line 5
    iget-object v2, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda2;->f$2:Ljava/util/List;

    .line 8
    .line 9
    iget-object v1, v1, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mReadAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;

    .line 10
    .line 11
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    .line 16
    .line 17
    .line 18
    move-result-wide v11

    .line 19
    iget-object v3, v1, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 20
    .line 21
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 22
    .line 23
    .line 24
    move-result-wide v4

    .line 25
    const-wide/16 v6, -0x1

    .line 26
    .line 27
    cmp-long v3, v4, v6

    .line 28
    .line 29
    if-nez v3, :cond_37

    .line 30
    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    const-string v1, "invalid package name "

    .line 34
    .line 35
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    const-string v1, " used for read access log"

    .line 42
    .line 43
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    const-string v1, "HCReadAccessLogsHelper"

    .line 51
    .line 52
    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :cond_37
    new-instance v2, Ljava/util/HashMap;

    .line 57
    .line 58
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 59
    .line 60
    .line 61
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    :cond_40
    :goto_40
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 66
    .line 67
    .line 68
    move-result v3

    .line 69
    if-eqz v3, :cond_9d

    .line 70
    .line 71
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v3

    .line 75
    check-cast v3, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 76
    .line 77
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 78
    .line 79
    .line 80
    move-result v8

    .line 81
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/RecordInternal;->getAppInfoId()J

    .line 82
    .line 83
    .line 84
    move-result-wide v9

    .line 85
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordTime()J

    .line 86
    .line 87
    .line 88
    move-result-wide v13

    .line 89
    cmp-long v3, v9, v6

    .line 90
    .line 91
    if-eqz v3, :cond_40

    .line 92
    .line 93
    cmp-long v3, v13, v6

    .line 94
    .line 95
    if-eqz v3, :cond_40

    .line 96
    .line 97
    cmp-long v3, v9, v4

    .line 98
    .line 99
    if-nez v3, :cond_65

    .line 100
    .line 101
    goto :goto_40

    .line 102
    :cond_65
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 103
    .line 104
    .line 105
    move-result-object v3

    .line 106
    new-instance v15, Ljava/util/HashMap;

    .line 107
    .line 108
    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v2, v3, v15}, Ljava/util/HashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 115
    .line 116
    .line 117
    move-result-object v3

    .line 118
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object v3

    .line 122
    check-cast v3, Ljava/util/Map;

    .line 123
    .line 124
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 125
    .line 126
    .line 127
    move-result-object v8

    .line 128
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 129
    .line 130
    .line 131
    move-result-object v15

    .line 132
    invoke-interface {v3, v8, v15}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v8

    .line 136
    check-cast v8, Ljava/lang/Long;

    .line 137
    .line 138
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 139
    .line 140
    .line 141
    move-result-wide v15

    .line 142
    cmp-long v8, v13, v15

    .line 143
    .line 144
    if-lez v8, :cond_40

    .line 145
    .line 146
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 147
    .line 148
    .line 149
    move-result-object v8

    .line 150
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 151
    .line 152
    .line 153
    move-result-object v9

    .line 154
    invoke-interface {v3, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    goto :goto_40

    .line 158
    :cond_9d
    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    :goto_a5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 167
    .line 168
    .line 169
    move-result v2

    .line 170
    if-eqz v2, :cond_105

    .line 171
    .line 172
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object v2

    .line 176
    check-cast v2, Ljava/util/Map$Entry;

    .line 177
    .line 178
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    move-result-object v3

    .line 182
    check-cast v3, Ljava/util/Map;

    .line 183
    .line 184
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 185
    .line 186
    .line 187
    move-result-object v3

    .line 188
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 189
    .line 190
    .line 191
    move-result-object v3

    .line 192
    :goto_bf
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 193
    .line 194
    .line 195
    move-result v6

    .line 196
    if-eqz v6, :cond_102

    .line 197
    .line 198
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object v6

    .line 202
    check-cast v6, Ljava/util/Map$Entry;

    .line 203
    .line 204
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 205
    .line 206
    .line 207
    move-result-object v7

    .line 208
    check-cast v7, Ljava/lang/Integer;

    .line 209
    .line 210
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 211
    .line 212
    .line 213
    move-result v7

    .line 214
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 215
    .line 216
    .line 217
    move-result-object v8

    .line 218
    check-cast v8, Ljava/lang/Long;

    .line 219
    .line 220
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 221
    .line 222
    .line 223
    move-result-wide v8

    .line 224
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 225
    .line 226
    .line 227
    move-result-object v6

    .line 228
    check-cast v6, Ljava/lang/Long;

    .line 229
    .line 230
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 231
    .line 232
    .line 233
    move-result-wide v13

    .line 234
    move v6, v7

    .line 235
    move-wide v7, v8

    .line 236
    move-wide v9, v13

    .line 237
    invoke-static/range {v4 .. v12}, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;->populateCommonColumns(JIJJJ)Landroid/content/ContentValues;

    .line 238
    .line 239
    .line 240
    move-result-object v6

    .line 241
    new-instance v7, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 242
    .line 243
    const-string v8, "read_access_logs_table"

    .line 244
    .line 245
    invoke-direct {v7, v8, v6}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 246
    .line 247
    .line 248
    iget-object v6, v1, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 249
    .line 250
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 251
    .line 252
    .line 253
    move-object/from16 v6, p1

    .line 254
    .line 255
    invoke-static {v6, v7}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 256
    .line 257
    .line 258
    goto :goto_bf

    .line 259
    :cond_102
    move-object/from16 v6, p1

    .line 260
    .line 261
    goto :goto_a5

    .line 262
    :cond_105
    return-void
.end method
