.class public abstract Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final UPGRADERS:Ljava/util/TreeMap;

.field public static final UPGRADE_TO_ACTIVITY_INTENSITY:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_ALCOHOL_CONSUMPTION:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_CLOUD_BACKUP_AND_RESTORE:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_ECOSYSTEM_METRICS:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_EXERCISE_SEGMENT_WEIGHT:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_GENERATED_LOCAL_TIME:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_MENSTRUAL_CYCLE_PHASE:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_MINDFULNESS_SESSION:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_NICOTINE_INTAKE:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_PERSONAL_HEALTH_RECORD:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_PHR_CHANGE_LOGS:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_PLANNED_EXERCISE_SESSIONS:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_SKIN_TEMPERATURE:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

.field public static final UPGRADE_TO_SYMPTOMS:Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;


# direct methods
.method static constructor <clinit>()V
    .registers 19

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 8
    .line 9
    const/16 v2, 0xb

    .line 10
    .line 11
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 12
    .line 13
    .line 14
    new-instance v2, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 15
    .line 16
    const/16 v3, 0xc

    .line 17
    .line 18
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 19
    .line 20
    .line 21
    new-instance v3, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 22
    .line 23
    const/16 v4, 0xd

    .line 24
    .line 25
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 26
    .line 27
    .line 28
    new-instance v4, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 29
    .line 30
    const/4 v5, 0x1

    .line 31
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 32
    .line 33
    .line 34
    new-instance v5, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 35
    .line 36
    const/4 v6, 0x2

    .line 37
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 38
    .line 39
    .line 40
    new-instance v6, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 41
    .line 42
    const/4 v7, 0x3

    .line 43
    invoke-direct {v6, v7}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 44
    .line 45
    .line 46
    new-instance v7, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 47
    .line 48
    const/4 v8, 0x4

    .line 49
    invoke-direct {v7, v8}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 50
    .line 51
    .line 52
    new-instance v8, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 53
    .line 54
    const/4 v9, 0x5

    .line 55
    invoke-direct {v8, v9}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 56
    .line 57
    .line 58
    new-instance v9, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 59
    .line 60
    const/4 v10, 0x6

    .line 61
    invoke-direct {v9, v10}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 62
    .line 63
    .line 64
    new-instance v10, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 65
    .line 66
    const/4 v11, 0x7

    .line 67
    invoke-direct {v10, v11}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 68
    .line 69
    .line 70
    new-instance v11, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 71
    .line 72
    const/16 v12, 0x8

    .line 73
    .line 74
    invoke-direct {v11, v12}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 75
    .line 76
    .line 77
    new-instance v12, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 78
    .line 79
    const/16 v13, 0x9

    .line 80
    .line 81
    invoke-direct {v12, v13}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 82
    .line 83
    .line 84
    new-instance v13, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;

    .line 85
    .line 86
    const/16 v14, 0xa

    .line 87
    .line 88
    invoke-direct {v13, v14}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda2;-><init>(I)V

    .line 89
    .line 90
    .line 91
    new-instance v14, Ljava/util/TreeMap;

    .line 92
    .line 93
    const/16 v15, 0xe

    .line 94
    .line 95
    move-object/from16 v16, v14

    .line 96
    .line 97
    new-array v14, v15, [Ljava/util/Map$Entry;

    .line 98
    .line 99
    const/16 v17, 0xa

    .line 100
    .line 101
    move/from16 v18, v15

    .line 102
    .line 103
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 104
    .line 105
    .line 106
    move-result-object v15

    .line 107
    invoke-static {v15, v0}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    const/4 v15, 0x0

    .line 112
    aput-object v0, v14, v15

    .line 113
    .line 114
    const/16 v0, 0xb

    .line 115
    .line 116
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 117
    .line 118
    .line 119
    move-result-object v15

    .line 120
    invoke-static {v15, v1}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 121
    .line 122
    .line 123
    move-result-object v1

    .line 124
    const/4 v15, 0x1

    .line 125
    aput-object v1, v14, v15

    .line 126
    .line 127
    const/16 v1, 0xc

    .line 128
    .line 129
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 130
    .line 131
    .line 132
    move-result-object v15

    .line 133
    invoke-static {v15, v2}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 134
    .line 135
    .line 136
    move-result-object v2

    .line 137
    const/4 v15, 0x2

    .line 138
    aput-object v2, v14, v15

    .line 139
    .line 140
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 141
    .line 142
    .line 143
    move-result-object v2

    .line 144
    invoke-static {v2, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 145
    .line 146
    .line 147
    move-result-object v2

    .line 148
    const/4 v3, 0x3

    .line 149
    aput-object v2, v14, v3

    .line 150
    .line 151
    const/16 v2, 0xf

    .line 152
    .line 153
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 154
    .line 155
    .line 156
    move-result-object v2

    .line 157
    invoke-static {v2, v4}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 158
    .line 159
    .line 160
    move-result-object v2

    .line 161
    const/4 v3, 0x4

    .line 162
    aput-object v2, v14, v3

    .line 163
    .line 164
    const/16 v2, 0x10

    .line 165
    .line 166
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 167
    .line 168
    .line 169
    move-result-object v2

    .line 170
    invoke-static {v2, v5}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 171
    .line 172
    .line 173
    move-result-object v2

    .line 174
    const/4 v3, 0x5

    .line 175
    aput-object v2, v14, v3

    .line 176
    .line 177
    const/16 v2, 0x11

    .line 178
    .line 179
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 180
    .line 181
    .line 182
    move-result-object v2

    .line 183
    invoke-static {v2, v6}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 184
    .line 185
    .line 186
    move-result-object v2

    .line 187
    const/4 v3, 0x6

    .line 188
    aput-object v2, v14, v3

    .line 189
    .line 190
    const/16 v2, 0x12

    .line 191
    .line 192
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 193
    .line 194
    .line 195
    move-result-object v2

    .line 196
    invoke-static {v2, v7}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 197
    .line 198
    .line 199
    move-result-object v2

    .line 200
    const/4 v3, 0x7

    .line 201
    aput-object v2, v14, v3

    .line 202
    .line 203
    const/16 v2, 0x13

    .line 204
    .line 205
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 206
    .line 207
    .line 208
    move-result-object v2

    .line 209
    invoke-static {v2, v8}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 210
    .line 211
    .line 212
    move-result-object v2

    .line 213
    const/16 v3, 0x8

    .line 214
    .line 215
    aput-object v2, v14, v3

    .line 216
    .line 217
    const/16 v2, 0x14

    .line 218
    .line 219
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 220
    .line 221
    .line 222
    move-result-object v2

    .line 223
    invoke-static {v2, v9}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 224
    .line 225
    .line 226
    move-result-object v2

    .line 227
    const/16 v3, 0x9

    .line 228
    .line 229
    aput-object v2, v14, v3

    .line 230
    .line 231
    const/16 v2, 0x15

    .line 232
    .line 233
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 234
    .line 235
    .line 236
    move-result-object v2

    .line 237
    invoke-static {v2, v10}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 238
    .line 239
    .line 240
    move-result-object v2

    .line 241
    aput-object v2, v14, v17

    .line 242
    .line 243
    const/16 v2, 0x16

    .line 244
    .line 245
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 246
    .line 247
    .line 248
    move-result-object v2

    .line 249
    invoke-static {v2, v11}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 250
    .line 251
    .line 252
    move-result-object v2

    .line 253
    aput-object v2, v14, v0

    .line 254
    .line 255
    const/16 v0, 0x17

    .line 256
    .line 257
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 258
    .line 259
    .line 260
    move-result-object v0

    .line 261
    invoke-static {v0, v12}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 262
    .line 263
    .line 264
    move-result-object v0

    .line 265
    aput-object v0, v14, v1

    .line 266
    .line 267
    const/16 v0, 0x19

    .line 268
    .line 269
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 270
    .line 271
    .line 272
    move-result-object v0

    .line 273
    invoke-static {v0, v13}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 274
    .line 275
    .line 276
    move-result-object v0

    .line 277
    const/16 v1, 0xd

    .line 278
    .line 279
    aput-object v0, v14, v1

    .line 280
    .line 281
    invoke-static {v14}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    .line 282
    .line 283
    .line 284
    move-result-object v0

    .line 285
    move-object/from16 v1, v16

    .line 286
    .line 287
    invoke-direct {v1, v0}, Ljava/util/TreeMap;-><init>(Ljava/util/Map;)V

    .line 288
    .line 289
    .line 290
    sput-object v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->UPGRADERS:Ljava/util/TreeMap;

    .line 291
    .line 292
    return-void
.end method

.method public static executeSqlStatements(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->isReadOnly()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    xor-int/lit8 v0, v0, 0x1

    .line 6
    .line 7
    const-string v1, "db is read only"

    .line 8
    .line 9
    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 13
    .line 14
    .line 15
    :try_start_e
    new-instance v0, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;

    .line 16
    .line 17
    const/4 v1, 0x2

    .line 18
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;-><init>(I)V

    .line 19
    .line 20
    .line 21
    iput-object p0, v0, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 22
    .line 23
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 24
    .line 25
    .line 26
    check-cast p1, Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_21
    .catchall {:try_start_e .. :try_end_21} :catchall_25

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :catchall_25
    move-exception p1

    .line 39
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 40
    .line 41
    .line 42
    throw p1
.end method

.method public static getInitialCreateTableRequests()Ljava/util/List;
    .registers 22

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;

    .line 7
    .line 8
    const/4 v2, 0x3

    .line 9
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;-><init>(I)V

    .line 10
    .line 11
    .line 12
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 13
    .line 14
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    iget-object v3, v3, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 22
    .line 23
    invoke-interface {v3}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    new-instance v4, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda19;

    .line 28
    .line 29
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 30
    .line 31
    .line 32
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    invoke-interface {v3, v1}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 37
    .line 38
    .line 39
    new-instance v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 40
    .line 41
    new-instance v3, Ljava/util/ArrayList;

    .line 42
    .line 43
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 44
    .line 45
    .line 46
    new-instance v4, Landroid/util/Pair;

    .line 47
    .line 48
    const-string v5, "row_id"

    .line 49
    .line 50
    const-string v6, "INTEGER PRIMARY KEY"

    .line 51
    .line 52
    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    new-instance v4, Landroid/util/Pair;

    .line 59
    .line 60
    const-string v7, "manufacturer"

    .line 61
    .line 62
    const-string v8, "TEXT"

    .line 63
    .line 64
    invoke-direct {v4, v7, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    new-instance v4, Landroid/util/Pair;

    .line 71
    .line 72
    const-string v7, "model"

    .line 73
    .line 74
    invoke-direct {v4, v7, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    new-instance v4, Landroid/util/Pair;

    .line 81
    .line 82
    const-string v7, "device_type"

    .line 83
    .line 84
    const-string v9, "INTEGER"

    .line 85
    .line 86
    invoke-direct {v4, v7, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    const-string v4, "device_info_table"

    .line 93
    .line 94
    invoke-direct {v1, v4, v3}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 95
    .line 96
    .line 97
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    sget-object v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 101
    .line 102
    new-instance v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 103
    .line 104
    new-instance v3, Ljava/util/ArrayList;

    .line 105
    .line 106
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 107
    .line 108
    .line 109
    new-instance v4, Landroid/util/Pair;

    .line 110
    .line 111
    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    new-instance v4, Landroid/util/Pair;

    .line 118
    .line 119
    const-string v7, "package_name"

    .line 120
    .line 121
    const-string v10, "TEXT NOT NULL UNIQUE"

    .line 122
    .line 123
    invoke-direct {v4, v7, v10}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    new-instance v4, Landroid/util/Pair;

    .line 130
    .line 131
    const-string v11, "app_name"

    .line 132
    .line 133
    invoke-direct {v4, v11, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    new-instance v4, Landroid/util/Pair;

    .line 140
    .line 141
    const-string v11, "app_icon"

    .line 142
    .line 143
    const-string v12, "BLOB"

    .line 144
    .line 145
    invoke-direct {v4, v11, v12}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    new-instance v4, Landroid/util/Pair;

    .line 152
    .line 153
    const-string v11, "record_types_used"

    .line 154
    .line 155
    invoke-direct {v4, v11, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 159
    .line 160
    .line 161
    const-string v4, "application_info_table"

    .line 162
    .line 163
    invoke-direct {v1, v4, v3}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 164
    .line 165
    .line 166
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    new-instance v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 170
    .line 171
    new-array v2, v2, [Landroid/util/Pair;

    .line 172
    .line 173
    new-instance v3, Landroid/util/Pair;

    .line 174
    .line 175
    const-string v4, "INTEGER PRIMARY KEY AUTOINCREMENT"

    .line 176
    .line 177
    invoke-direct {v3, v5, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 178
    .line 179
    .line 180
    const/4 v11, 0x0

    .line 181
    aput-object v3, v2, v11

    .line 182
    .line 183
    new-instance v3, Landroid/util/Pair;

    .line 184
    .line 185
    const-string v11, "epoch_days"

    .line 186
    .line 187
    const-string v12, "INTEGER NOT NULL"

    .line 188
    .line 189
    invoke-direct {v3, v11, v12}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 190
    .line 191
    .line 192
    const/4 v13, 0x1

    .line 193
    aput-object v3, v2, v13

    .line 194
    .line 195
    new-instance v3, Landroid/util/Pair;

    .line 196
    .line 197
    const-string v13, "record_type_id"

    .line 198
    .line 199
    invoke-direct {v3, v13, v12}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 200
    .line 201
    .line 202
    const/4 v14, 0x2

    .line 203
    aput-object v3, v2, v14

    .line 204
    .line 205
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 206
    .line 207
    .line 208
    move-result-object v2

    .line 209
    const-string v3, "activity_date_table"

    .line 210
    .line 211
    invoke-direct {v1, v3, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 212
    .line 213
    .line 214
    invoke-static {v11, v13}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 215
    .line 216
    .line 217
    move-result-object v2

    .line 218
    iget-object v3, v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mUniqueColumns:Ljava/util/List;

    .line 219
    .line 220
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 221
    .line 222
    .line 223
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 224
    .line 225
    .line 226
    new-instance v13, Landroid/util/Pair;

    .line 227
    .line 228
    invoke-direct {v13, v5, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 229
    .line 230
    .line 231
    new-instance v14, Landroid/util/Pair;

    .line 232
    .line 233
    const-string v1, "record_type"

    .line 234
    .line 235
    invoke-direct {v14, v1, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 236
    .line 237
    .line 238
    new-instance v15, Landroid/util/Pair;

    .line 239
    .line 240
    const-string v2, "app_id"

    .line 241
    .line 242
    invoke-direct {v15, v2, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 243
    .line 244
    .line 245
    new-instance v3, Landroid/util/Pair;

    .line 246
    .line 247
    const-string v11, "uuids"

    .line 248
    .line 249
    move-object/from16 v16, v13

    .line 250
    .line 251
    const-string v13, "BLOB NOT NULL"

    .line 252
    .line 253
    invoke-direct {v3, v11, v13}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 254
    .line 255
    .line 256
    new-instance v11, Landroid/util/Pair;

    .line 257
    .line 258
    const-string v13, "operation_type"

    .line 259
    .line 260
    invoke-direct {v11, v13, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 261
    .line 262
    .line 263
    move-object/from16 v17, v3

    .line 264
    .line 265
    new-instance v3, Landroid/util/Pair;

    .line 266
    .line 267
    move-object/from16 v18, v11

    .line 268
    .line 269
    const-string v11, "time"

    .line 270
    .line 271
    invoke-direct {v3, v11, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 272
    .line 273
    .line 274
    move-object/from16 v21, v18

    .line 275
    .line 276
    move-object/from16 v18, v3

    .line 277
    .line 278
    move-object v3, v13

    .line 279
    move-object/from16 v13, v16

    .line 280
    .line 281
    move-object/from16 v16, v17

    .line 282
    .line 283
    move-object/from16 v17, v21

    .line 284
    .line 285
    invoke-static/range {v13 .. v18}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 286
    .line 287
    .line 288
    move-result-object v13

    .line 289
    new-instance v14, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 290
    .line 291
    const-string v15, "change_logs_table"

    .line 292
    .line 293
    invoke-direct {v14, v15, v13}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 294
    .line 295
    .line 296
    iget-object v13, v14, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnsToIndex:Ljava/util/List;

    .line 297
    .line 298
    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 299
    .line 300
    .line 301
    iget-object v13, v14, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->mColumnsToIndex:Ljava/util/List;

    .line 302
    .line 303
    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 304
    .line 305
    .line 306
    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 307
    .line 308
    .line 309
    sget-object v13, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->DEFAULT_CHANGE_LOG_RETENTION:Ljava/time/Duration;

    .line 310
    .line 311
    new-instance v14, Landroid/util/Pair;

    .line 312
    .line 313
    invoke-direct {v14, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 314
    .line 315
    .line 316
    new-instance v15, Landroid/util/Pair;

    .line 317
    .line 318
    const-string v13, "packages_to_filter"

    .line 319
    .line 320
    move-object/from16 v20, v3

    .line 321
    .line 322
    const-string v3, "TEXT NOT NULL"

    .line 323
    .line 324
    invoke-direct {v15, v13, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 325
    .line 326
    .line 327
    new-instance v13, Landroid/util/Pair;

    .line 328
    .line 329
    invoke-direct {v13, v7, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 330
    .line 331
    .line 332
    new-instance v7, Landroid/util/Pair;

    .line 333
    .line 334
    move-object/from16 v16, v13

    .line 335
    .line 336
    const-string v13, "record_types"

    .line 337
    .line 338
    invoke-direct {v7, v13, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 339
    .line 340
    .line 341
    new-instance v13, Landroid/util/Pair;

    .line 342
    .line 343
    move-object/from16 v17, v7

    .line 344
    .line 345
    const-string v7, "row_id_change_logs_table"

    .line 346
    .line 347
    invoke-direct {v13, v7, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 348
    .line 349
    .line 350
    new-instance v7, Landroid/util/Pair;

    .line 351
    .line 352
    invoke-direct {v7, v11, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 353
    .line 354
    .line 355
    move-object/from16 v19, v7

    .line 356
    .line 357
    move-object/from16 v18, v13

    .line 358
    .line 359
    invoke-static/range {v14 .. v19}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 360
    .line 361
    .line 362
    move-result-object v7

    .line 363
    new-instance v9, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 364
    .line 365
    const-string v11, "change_log_request_table"

    .line 366
    .line 367
    invoke-direct {v9, v11, v7}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 368
    .line 369
    .line 370
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 371
    .line 372
    .line 373
    sget-object v7, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 374
    .line 375
    new-instance v7, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 376
    .line 377
    new-instance v9, Ljava/util/ArrayList;

    .line 378
    .line 379
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 380
    .line 381
    .line 382
    new-instance v11, Landroid/util/Pair;

    .line 383
    .line 384
    invoke-direct {v11, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 385
    .line 386
    .line 387
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 388
    .line 389
    .line 390
    new-instance v11, Landroid/util/Pair;

    .line 391
    .line 392
    const-string v13, "health_data_category"

    .line 393
    .line 394
    const-string v14, "INTEGER UNIQUE"

    .line 395
    .line 396
    invoke-direct {v11, v13, v14}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 397
    .line 398
    .line 399
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 400
    .line 401
    .line 402
    new-instance v11, Landroid/util/Pair;

    .line 403
    .line 404
    const-string v13, "app_id_priority_order"

    .line 405
    .line 406
    invoke-direct {v11, v13, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 407
    .line 408
    .line 409
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 410
    .line 411
    .line 412
    const-string v11, "health_data_category_priority_table"

    .line 413
    .line 414
    invoke-direct {v7, v11, v9}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 415
    .line 416
    .line 417
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 418
    .line 419
    .line 420
    sget-object v7, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 421
    .line 422
    new-instance v7, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 423
    .line 424
    new-instance v9, Ljava/util/ArrayList;

    .line 425
    .line 426
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 427
    .line 428
    .line 429
    new-instance v11, Landroid/util/Pair;

    .line 430
    .line 431
    const-string v13, "key"

    .line 432
    .line 433
    invoke-direct {v11, v13, v10}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 434
    .line 435
    .line 436
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 437
    .line 438
    .line 439
    new-instance v11, Landroid/util/Pair;

    .line 440
    .line 441
    const-string v13, "value"

    .line 442
    .line 443
    invoke-direct {v11, v13, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 444
    .line 445
    .line 446
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 447
    .line 448
    .line 449
    const-string v8, "preference_table"

    .line 450
    .line 451
    invoke-direct {v7, v8, v9}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 452
    .line 453
    .line 454
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 455
    .line 456
    .line 457
    new-instance v7, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 458
    .line 459
    new-instance v8, Ljava/util/ArrayList;

    .line 460
    .line 461
    const/4 v9, 0x5

    .line 462
    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 463
    .line 464
    .line 465
    new-instance v9, Landroid/util/Pair;

    .line 466
    .line 467
    invoke-direct {v9, v5, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 468
    .line 469
    .line 470
    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 471
    .line 472
    .line 473
    new-instance v4, Landroid/util/Pair;

    .line 474
    .line 475
    invoke-direct {v4, v2, v12}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 476
    .line 477
    .line 478
    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 479
    .line 480
    .line 481
    new-instance v2, Landroid/util/Pair;

    .line 482
    .line 483
    invoke-direct {v2, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 484
    .line 485
    .line 486
    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 487
    .line 488
    .line 489
    new-instance v1, Landroid/util/Pair;

    .line 490
    .line 491
    const-string v2, "access_time"

    .line 492
    .line 493
    invoke-direct {v1, v2, v12}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 494
    .line 495
    .line 496
    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 497
    .line 498
    .line 499
    new-instance v1, Landroid/util/Pair;

    .line 500
    .line 501
    move-object/from16 v2, v20

    .line 502
    .line 503
    invoke-direct {v1, v2, v12}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 504
    .line 505
    .line 506
    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 507
    .line 508
    .line 509
    const-string v1, "access_logs_table"

    .line 510
    .line 511
    invoke-direct {v7, v1, v8}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 512
    .line 513
    .line 514
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 515
    .line 516
    .line 517
    new-instance v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 518
    .line 519
    new-instance v2, Ljava/util/ArrayList;

    .line 520
    .line 521
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 522
    .line 523
    .line 524
    new-instance v4, Landroid/util/Pair;

    .line 525
    .line 526
    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 527
    .line 528
    .line 529
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 530
    .line 531
    .line 532
    new-instance v4, Landroid/util/Pair;

    .line 533
    .line 534
    const-string v5, "entity_id"

    .line 535
    .line 536
    invoke-direct {v4, v5, v10}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 537
    .line 538
    .line 539
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 540
    .line 541
    .line 542
    const-string v4, "migration_entity_table"

    .line 543
    .line 544
    invoke-direct {v1, v4, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 545
    .line 546
    .line 547
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 548
    .line 549
    .line 550
    sget-object v1, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;->PRE_MIGRATION_TABLE_NAME:Ljava/lang/String;

    .line 551
    .line 552
    new-instance v1, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 553
    .line 554
    new-instance v2, Ljava/util/ArrayList;

    .line 555
    .line 556
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 557
    .line 558
    .line 559
    new-instance v4, Landroid/util/Pair;

    .line 560
    .line 561
    const-string v5, "category"

    .line 562
    .line 563
    invoke-direct {v4, v5, v14}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 564
    .line 565
    .line 566
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 567
    .line 568
    .line 569
    new-instance v4, Landroid/util/Pair;

    .line 570
    .line 571
    const-string v5, "priority_order"

    .line 572
    .line 573
    invoke-direct {v4, v5, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 574
    .line 575
    .line 576
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 577
    .line 578
    .line 579
    const-string v3, "pre_migration_category_priority_table"

    .line 580
    .line 581
    invoke-direct {v1, v3, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 582
    .line 583
    .line 584
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 585
    .line 586
    .line 587
    return-object v0
.end method

.method public static onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 8

    .line 1
    const/16 v0, 0x9

    .line 2
    .line 3
    if-eqz p1, :cond_42

    .line 4
    .line 5
    if-ge p1, v0, :cond_42

    .line 6
    .line 7
    invoke-static {}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->getInitialCreateTableRequests()Ljava/util/List;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    new-instance v2, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda17;

    .line 16
    .line 17
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    if-eqz v2, :cond_42

    .line 37
    .line 38
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    check-cast v2, Ljava/lang/String;

    .line 43
    .line 44
    new-instance v3, Ljava/lang/StringBuilder;

    .line 45
    .line 46
    const-string v4, "DROP TABLE IF EXISTS "

    .line 47
    .line 48
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    const-string v2, ";"

    .line 55
    .line 56
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    invoke-virtual {p0, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    goto :goto_1f

    .line 67
    :cond_42
    if-ge p1, v0, :cond_5e

    .line 68
    .line 69
    invoke-static {}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->getInitialCreateTableRequests()Ljava/util/List;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    :goto_4c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    if-eqz v0, :cond_5c

    .line 82
    .line 83
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    check-cast v0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 88
    .line 89
    invoke-static {p0, v0}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->createTable(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/CreateTableRequest;)V

    .line 90
    .line 91
    .line 92
    goto :goto_4c

    .line 93
    :cond_5c
    const/16 p1, 0xa

    .line 94
    .line 95
    :cond_5e
    sget-object v0, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper;->UPGRADERS:Ljava/util/TreeMap;

    .line 96
    .line 97
    invoke-virtual {v0}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    new-instance v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda0;

    .line 106
    .line 107
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 108
    .line 109
    .line 110
    iput p1, v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda0;->f$0:I

    .line 111
    .line 112
    iput p2, v1, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda0;->f$1:I

    .line 113
    .line 114
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 115
    .line 116
    .line 117
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    new-instance p2, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;

    .line 122
    .line 123
    const/4 v0, 0x0

    .line 124
    invoke-direct {p2, v0}, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;-><init>(I)V

    .line 125
    .line 126
    .line 127
    iput-object p0, p2, Lcom/android/server/healthconnect/storage/DatabaseUpgradeHelper$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 128
    .line 129
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 130
    .line 131
    .line 132
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 133
    .line 134
    .line 135
    return-void
.end method
