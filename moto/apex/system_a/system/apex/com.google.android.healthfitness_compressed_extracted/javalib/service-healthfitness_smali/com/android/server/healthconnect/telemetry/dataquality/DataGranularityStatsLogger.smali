.class public final Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mDataGranularityStatsCollector:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

.field public mHealthFitnessStatsLog:Landroid/health/HealthFitnessStatsLog;


# virtual methods
.method public final logGranularityStat(Ljava/lang/String;IJZ)V
    .registers 15

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x1

    .line 3
    if-eqz p5, :cond_6

    .line 4
    .line 5
    move v8, v1

    .line 6
    goto :goto_7

    .line 7
    :cond_6
    move v8, v0

    .line 8
    :goto_7
    iget-object v2, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;->mHealthFitnessStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 9
    .line 10
    const/4 p0, 0x7

    .line 11
    if-eq p2, v1, :cond_51

    .line 12
    .line 13
    const/16 p5, 0x9

    .line 14
    .line 15
    if-eq p2, v0, :cond_4f

    .line 16
    .line 17
    const/4 v3, 0x4

    .line 18
    if-eq p2, v3, :cond_4c

    .line 19
    .line 20
    const/4 v4, 0x5

    .line 21
    if-eq p2, v4, :cond_49

    .line 22
    .line 23
    if-eq p2, p0, :cond_46

    .line 24
    .line 25
    if-eq p2, p5, :cond_43

    .line 26
    .line 27
    const/16 p0, 0x16

    .line 28
    .line 29
    if-eq p2, p0, :cond_40

    .line 30
    .line 31
    const/16 p0, 0x1f

    .line 32
    .line 33
    if-eq p2, p0, :cond_3d

    .line 34
    .line 35
    const/16 p0, 0x23

    .line 36
    .line 37
    if-eq p2, p0, :cond_3a

    .line 38
    .line 39
    const/16 p0, 0x27

    .line 40
    .line 41
    if-eq p2, p0, :cond_38

    .line 42
    .line 43
    packed-switch p2, :pswitch_data_5a

    .line 44
    .line 45
    .line 46
    const/4 v0, 0x0

    .line 47
    :goto_2e
    :pswitch_2e
    move v5, v0

    .line 48
    goto :goto_52

    .line 49
    :pswitch_30
    move v5, v3

    .line 50
    goto :goto_52

    .line 51
    :pswitch_32
    const/4 v0, 0x3

    .line 52
    goto :goto_2e

    .line 53
    :pswitch_34
    move v5, v4

    .line 54
    goto :goto_52

    .line 55
    :pswitch_36
    move v5, v1

    .line 56
    goto :goto_52

    .line 57
    :cond_38
    const/4 v0, 0x6

    .line 58
    goto :goto_2e

    .line 59
    :cond_3a
    const/16 v0, 0xc

    .line 60
    .line 61
    goto :goto_2e

    .line 62
    :cond_3d
    const/16 v0, 0xe

    .line 63
    .line 64
    goto :goto_2e

    .line 65
    :cond_40
    const/16 v0, 0xf

    .line 66
    .line 67
    goto :goto_2e

    .line 68
    :cond_43
    const/16 v0, 0xa

    .line 69
    .line 70
    goto :goto_2e

    .line 71
    :cond_46
    const/16 v0, 0x8

    .line 72
    .line 73
    goto :goto_2e

    .line 74
    :cond_49
    const/16 v0, 0xd

    .line 75
    .line 76
    goto :goto_2e

    .line 77
    :cond_4c
    const/16 v0, 0xb

    .line 78
    .line 79
    goto :goto_2e

    .line 80
    :cond_4f
    move v5, p5

    .line 81
    goto :goto_52

    .line 82
    :cond_51
    move v5, p0

    .line 83
    :goto_52
    const/16 v3, 0x48d

    .line 84
    .line 85
    move-object v4, p1

    .line 86
    move-wide v6, p3

    .line 87
    invoke-virtual/range {v2 .. v8}, Landroid/health/HealthFitnessStatsLog;->write(ILjava/lang/String;IJI)V

    .line 88
    .line 89
    .line 90
    return-void

    .line 91
    :pswitch_data_5a
    .packed-switch 0xb
        :pswitch_36
        :pswitch_34
        :pswitch_32
        :pswitch_2e
        :pswitch_30
    .end packed-switch
.end method

.method public final logGranularityStats()V
    .registers 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;->mDataGranularityStatsCollector:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

    .line 4
    .line 5
    iget-object v2, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mActiveStats:Ljava/util/List;

    .line 6
    .line 7
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 8
    .line 9
    .line 10
    iget-object v2, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mPassiveStats:Ljava/util/List;

    .line 11
    .line 12
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 13
    .line 14
    .line 15
    iget-object v2, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mClock:Ljava/time/Clock;

    .line 16
    .line 17
    invoke-virtual {v2}, Ljava/time/Clock;->instant()Ljava/time/Instant;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    const-wide/16 v3, 0x7

    .line 22
    .line 23
    sget-object v5, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 24
    .line 25
    invoke-virtual {v2, v3, v4, v5}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    .line 30
    .line 31
    .line 32
    move-result-wide v2

    .line 33
    iput-wide v2, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mSevenDaysAgoMillis:J

    .line 34
    .line 35
    iget-object v2, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mClock:Ljava/time/Clock;

    .line 36
    .line 37
    invoke-virtual {v2}, Ljava/time/Clock;->instant()Ljava/time/Instant;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    const-string v3, "exercise_session_record_table"

    .line 42
    .line 43
    invoke-static {v3, v2}, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityUtils;->getReadLastWeekSessionsRequest(Ljava/lang/String;Ljava/time/Instant;)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    iget-object v3, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 48
    .line 49
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    :goto_34
    :try_start_34
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    .line 54
    .line 55
    .line 56
    move-result v4
    :try_end_38
    .catchall {:try_start_34 .. :try_end_38} :catchall_5d

    .line 57
    const/4 v5, 0x2

    .line 58
    const-string v6, "end_time"

    .line 59
    .line 60
    const-string v7, "start_time"

    .line 61
    .line 62
    const-string v8, "DataGranularityStatsCollector"

    .line 63
    .line 64
    const-string v9, "app_info_id"

    .line 65
    .line 66
    if-eqz v4, :cond_8d

    .line 67
    .line 68
    :try_start_43
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 69
    .line 70
    .line 71
    move-result v4

    .line 72
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 73
    .line 74
    .line 75
    move-result-wide v9

    .line 76
    iget-object v4, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 77
    .line 78
    invoke-static {v4, v9, v10}, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityUtils;->getPackageName(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;J)Ljava/util/Optional;

    .line 79
    .line 80
    .line 81
    move-result-object v4

    .line 82
    invoke-virtual {v4}, Ljava/util/Optional;->isEmpty()Z

    .line 83
    .line 84
    .line 85
    move-result v4

    .line 86
    if-eqz v4, :cond_61

    .line 87
    .line 88
    const-string v4, "Package name not found while retrieving session"

    .line 89
    .line 90
    invoke-static {v8, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    .line 92
    .line 93
    goto :goto_34

    .line 94
    :catchall_5d
    move-exception v0

    .line 95
    move-object v1, v0

    .line 96
    goto/16 :goto_3ab

    .line 97
    .line 98
    :cond_61
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 99
    .line 100
    .line 101
    move-result v4

    .line 102
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 103
    .line 104
    .line 105
    move-result-wide v7

    .line 106
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 107
    .line 108
    .line 109
    move-result v4

    .line 110
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 111
    .line 112
    .line 113
    move-result-wide v11

    .line 114
    iget-object v4, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mAppToSessionTimeMap:Ljava/util/Map;

    .line 115
    .line 116
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 117
    .line 118
    .line 119
    move-result-object v6

    .line 120
    new-instance v9, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;

    .line 121
    .line 122
    invoke-direct {v9, v5}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;-><init>(I)V

    .line 123
    .line 124
    .line 125
    check-cast v4, Ljava/util/HashMap;

    .line 126
    .line 127
    invoke-virtual {v4, v6, v9}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object v4

    .line 131
    check-cast v4, Ljava/util/List;

    .line 132
    .line 133
    new-instance v5, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;

    .line 134
    .line 135
    invoke-direct {v5, v7, v8, v11, v12}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;-><init>(JJ)V

    .line 136
    .line 137
    .line 138
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8c
    .catchall {:try_start_43 .. :try_end_8c} :catchall_5d

    .line 139
    .line 140
    .line 141
    goto :goto_34

    .line 142
    :cond_8d
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 143
    .line 144
    .line 145
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    iget-object v2, v2, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 150
    .line 151
    invoke-interface {v2}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 152
    .line 153
    .line 154
    move-result-object v2

    .line 155
    new-instance v4, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;

    .line 156
    .line 157
    const/4 v10, 0x0

    .line 158
    invoke-direct {v4, v10}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;-><init>(I)V

    .line 159
    .line 160
    .line 161
    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 162
    .line 163
    .line 164
    move-result-object v2

    .line 165
    new-instance v4, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;

    .line 166
    .line 167
    const/4 v11, 0x3

    .line 168
    invoke-direct {v4, v11}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;-><init>(I)V

    .line 169
    .line 170
    .line 171
    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 172
    .line 173
    .line 174
    move-result-object v2

    .line 175
    new-instance v4, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;

    .line 176
    .line 177
    const/4 v12, 0x4

    .line 178
    invoke-direct {v4, v12}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;-><init>(I)V

    .line 179
    .line 180
    .line 181
    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 182
    .line 183
    .line 184
    move-result-object v2

    .line 185
    new-instance v4, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;

    .line 186
    .line 187
    invoke-direct {v4, v12}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;-><init>(I)V

    .line 188
    .line 189
    .line 190
    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 191
    .line 192
    .line 193
    move-result-object v2

    .line 194
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 195
    .line 196
    .line 197
    move-result-object v4

    .line 198
    invoke-interface {v2, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object v2

    .line 202
    check-cast v2, Ljava/util/List;

    .line 203
    .line 204
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 205
    .line 206
    .line 207
    move-result-object v2

    .line 208
    :goto_cf
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 209
    .line 210
    .line 211
    move-result v4

    .line 212
    sget-object v14, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 213
    .line 214
    if-eqz v4, :cond_1cf

    .line 215
    .line 216
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v4

    .line 220
    check-cast v4, Ljava/lang/Integer;

    .line 221
    .line 222
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 223
    .line 224
    .line 225
    move-result v4

    .line 226
    new-instance v15, Ljava/util/HashMap;

    .line 227
    .line 228
    invoke-direct {v15}, Ljava/util/HashMap;-><init>()V

    .line 229
    .line 230
    .line 231
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 232
    .line 233
    .line 234
    move-result-object v5

    .line 235
    invoke-virtual {v5, v4}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 236
    .line 237
    .line 238
    move-result-object v5

    .line 239
    iget-object v5, v5, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 240
    .line 241
    invoke-virtual {v5}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v5

    .line 245
    invoke-static {v9, v7, v6}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 246
    .line 247
    .line 248
    move-result-object v12

    .line 249
    new-instance v13, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 250
    .line 251
    invoke-direct {v13, v14}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 252
    .line 253
    .line 254
    iget-wide v10, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mSevenDaysAgoMillis:J

    .line 255
    .line 256
    invoke-virtual {v13, v7, v10, v11}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereLaterThanTimeClause(Ljava/lang/String;J)V

    .line 257
    .line 258
    .line 259
    new-instance v10, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 260
    .line 261
    invoke-direct {v10, v5}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 262
    .line 263
    .line 264
    iput-object v12, v10, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 265
    .line 266
    iput-object v13, v10, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 267
    .line 268
    invoke-virtual {v3, v10}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 269
    .line 270
    .line 271
    move-result-object v5

    .line 272
    :goto_10f
    :try_start_10f
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    .line 273
    .line 274
    .line 275
    move-result v10

    .line 276
    if-eqz v10, :cond_19e

    .line 277
    .line 278
    invoke-interface {v5, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 279
    .line 280
    .line 281
    move-result v10

    .line 282
    invoke-interface {v5, v10}, Landroid/database/Cursor;->getLong(I)J

    .line 283
    .line 284
    .line 285
    move-result-wide v10

    .line 286
    invoke-interface {v5, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 287
    .line 288
    .line 289
    move-result v12

    .line 290
    invoke-interface {v5, v12}, Landroid/database/Cursor;->getLong(I)J

    .line 291
    .line 292
    .line 293
    move-result-wide v12

    .line 294
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 295
    .line 296
    .line 297
    move-result v14

    .line 298
    invoke-interface {v5, v14}, Landroid/database/Cursor;->getLong(I)J

    .line 299
    .line 300
    .line 301
    move-result-wide v19

    .line 302
    iget-object v14, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mAppToSessionTimeMap:Ljava/util/Map;

    .line 303
    .line 304
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 305
    .line 306
    .line 307
    move-result-object v0

    .line 308
    invoke-interface {v14, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 309
    .line 310
    .line 311
    move-result v0

    .line 312
    if-nez v0, :cond_13f

    .line 313
    .line 314
    :cond_139
    move-object/from16 v22, v5

    .line 315
    .line 316
    move-object/from16 v21, v6

    .line 317
    .line 318
    const/4 v0, 0x0

    .line 319
    goto :goto_172

    .line 320
    :cond_13f
    iget-object v0, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mAppToSessionTimeMap:Ljava/util/Map;

    .line 321
    .line 322
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 323
    .line 324
    .line 325
    move-result-object v14

    .line 326
    invoke-interface {v0, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object v0

    .line 330
    check-cast v0, Ljava/util/List;

    .line 331
    .line 332
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 333
    .line 334
    .line 335
    move-result-object v0

    .line 336
    :goto_14f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 337
    .line 338
    .line 339
    move-result v14

    .line 340
    if-eqz v14, :cond_139

    .line 341
    .line 342
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 343
    .line 344
    .line 345
    move-result-object v14

    .line 346
    check-cast v14, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;
    :try_end_15b
    .catchall {:try_start_10f .. :try_end_15b} :catchall_1c0

    .line 347
    .line 348
    move-object/from16 v22, v5

    .line 349
    .line 350
    move-object/from16 v21, v6

    .line 351
    .line 352
    :try_start_15f
    iget-wide v5, v14, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->startTime:J

    .line 353
    .line 354
    cmp-long v5, v12, v5

    .line 355
    .line 356
    if-ltz v5, :cond_16d

    .line 357
    .line 358
    iget-wide v5, v14, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->endTime:J

    .line 359
    .line 360
    cmp-long v5, v19, v5

    .line 361
    .line 362
    if-gtz v5, :cond_16d

    .line 363
    .line 364
    const/4 v0, 0x1

    .line 365
    goto :goto_172

    .line 366
    :cond_16d
    move-object/from16 v6, v21

    .line 367
    .line 368
    move-object/from16 v5, v22

    .line 369
    .line 370
    goto :goto_14f

    .line 371
    :goto_172
    new-instance v5, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;

    .line 372
    .line 373
    invoke-direct {v5, v10, v11, v0}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;-><init>(JZ)V

    .line 374
    .line 375
    .line 376
    new-instance v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;

    .line 377
    .line 378
    const/4 v6, 0x3

    .line 379
    invoke-direct {v0, v6}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;-><init>(I)V

    .line 380
    .line 381
    .line 382
    invoke-virtual {v15, v5, v0}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 383
    .line 384
    .line 385
    move-result-object v0

    .line 386
    check-cast v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;

    .line 387
    .line 388
    iget-wide v10, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;->mTotalDuration:J

    .line 389
    .line 390
    sub-long v19, v19, v12

    .line 391
    .line 392
    add-long v10, v19, v10

    .line 393
    .line 394
    iput-wide v10, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;->mTotalDuration:J

    .line 395
    .line 396
    iget-wide v10, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;->mRecordCount:J

    .line 397
    .line 398
    const-wide/16 v12, 0x1

    .line 399
    .line 400
    add-long/2addr v10, v12

    .line 401
    iput-wide v10, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;->mRecordCount:J
    :try_end_192
    .catchall {:try_start_15f .. :try_end_192} :catchall_19c

    .line 402
    .line 403
    move-object/from16 v0, p0

    .line 404
    .line 405
    move-object/from16 v6, v21

    .line 406
    .line 407
    move-object/from16 v5, v22

    .line 408
    .line 409
    goto/16 :goto_10f

    .line 410
    .line 411
    :goto_19a
    move-object v1, v0

    .line 412
    goto :goto_1c4

    .line 413
    :catchall_19c
    move-exception v0

    .line 414
    goto :goto_19a

    .line 415
    :cond_19e
    move-object/from16 v22, v5

    .line 416
    .line 417
    move-object/from16 v21, v6

    .line 418
    .line 419
    const/4 v6, 0x3

    .line 420
    invoke-interface/range {v22 .. v22}, Landroid/database/Cursor;->close()V

    .line 421
    .line 422
    .line 423
    new-instance v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;

    .line 424
    .line 425
    const/4 v5, 0x0

    .line 426
    invoke-direct {v0, v5}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;-><init>(I)V

    .line 427
    .line 428
    .line 429
    iput-object v1, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

    .line 430
    .line 431
    iput v4, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$1:I

    .line 432
    .line 433
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 434
    .line 435
    .line 436
    invoke-virtual {v15, v0}, Ljava/util/HashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 437
    .line 438
    .line 439
    move v11, v6

    .line 440
    move-object/from16 v6, v21

    .line 441
    .line 442
    const/4 v5, 0x2

    .line 443
    const/4 v10, 0x0

    .line 444
    const/4 v12, 0x4

    .line 445
    move-object/from16 v0, p0

    .line 446
    .line 447
    goto/16 :goto_cf

    .line 448
    .line 449
    :catchall_1c0
    move-exception v0

    .line 450
    move-object/from16 v22, v5

    .line 451
    .line 452
    goto :goto_19a

    .line 453
    :goto_1c4
    if-eqz v22, :cond_1ce

    .line 454
    .line 455
    :try_start_1c6
    invoke-interface/range {v22 .. v22}, Landroid/database/Cursor;->close()V
    :try_end_1c9
    .catchall {:try_start_1c6 .. :try_end_1c9} :catchall_1ca

    .line 456
    .line 457
    .line 458
    goto :goto_1ce

    .line 459
    :catchall_1ca
    move-exception v0

    .line 460
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 461
    .line 462
    .line 463
    :cond_1ce
    :goto_1ce
    throw v1

    .line 464
    :cond_1cf
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 465
    .line 466
    .line 467
    move-result-object v0

    .line 468
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mAllRecordHelpers:Ljava/util/List;

    .line 469
    .line 470
    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    .line 471
    .line 472
    .line 473
    move-result-object v0

    .line 474
    new-instance v2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;

    .line 475
    .line 476
    const/4 v4, 0x1

    .line 477
    invoke-direct {v2, v4}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;-><init>(I)V

    .line 478
    .line 479
    .line 480
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 481
    .line 482
    .line 483
    move-result-object v0

    .line 484
    new-instance v2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;

    .line 485
    .line 486
    const/4 v4, 0x4

    .line 487
    invoke-direct {v2, v4}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;-><init>(I)V

    .line 488
    .line 489
    .line 490
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 491
    .line 492
    .line 493
    move-result-object v0

    .line 494
    new-instance v2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;

    .line 495
    .line 496
    const/4 v4, 0x2

    .line 497
    invoke-direct {v2, v4}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda5;-><init>(I)V

    .line 498
    .line 499
    .line 500
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 501
    .line 502
    .line 503
    move-result-object v0

    .line 504
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 505
    .line 506
    .line 507
    move-result-object v2

    .line 508
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 509
    .line 510
    .line 511
    move-result-object v0

    .line 512
    check-cast v0, Ljava/util/List;

    .line 513
    .line 514
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 515
    .line 516
    .line 517
    move-result-object v0

    .line 518
    :goto_205
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 519
    .line 520
    .line 521
    move-result v2

    .line 522
    if-eqz v2, :cond_35d

    .line 523
    .line 524
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 525
    .line 526
    .line 527
    move-result-object v2

    .line 528
    check-cast v2, Ljava/lang/Integer;

    .line 529
    .line 530
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 531
    .line 532
    .line 533
    move-result v2

    .line 534
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 535
    .line 536
    .line 537
    move-result-object v4

    .line 538
    invoke-virtual {v4, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 539
    .line 540
    .line 541
    move-result-object v4

    .line 542
    iget-object v4, v4, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 543
    .line 544
    check-cast v4, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;

    .line 545
    .line 546
    invoke-virtual {v4}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 547
    .line 548
    .line 549
    move-result-object v5

    .line 550
    invoke-virtual {v4}, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;->getSeriesDataTableName()Ljava/lang/String;

    .line 551
    .line 552
    .line 553
    move-result-object v4

    .line 554
    new-instance v6, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 555
    .line 556
    invoke-direct {v6, v4}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 557
    .line 558
    .line 559
    const-string v7, ".app_info_id"

    .line 560
    .line 561
    invoke-virtual {v5, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 562
    .line 563
    .line 564
    move-result-object v7

    .line 565
    const-string v10, "epoch_millis"

    .line 566
    .line 567
    invoke-static {v7, v10}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 568
    .line 569
    .line 570
    move-result-object v7

    .line 571
    iput-object v7, v6, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 572
    .line 573
    new-instance v7, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 574
    .line 575
    invoke-direct {v7, v14}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 576
    .line 577
    .line 578
    iget-wide v11, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mSevenDaysAgoMillis:J

    .line 579
    .line 580
    invoke-virtual {v7, v10, v11, v12}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereGreaterThanOrEqualClause(Ljava/lang/String;J)V

    .line 581
    .line 582
    .line 583
    iput-object v7, v6, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 584
    .line 585
    new-instance v7, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 586
    .line 587
    const-string v11, "parent_key"

    .line 588
    .line 589
    const-string v12, "row_id"

    .line 590
    .line 591
    invoke-direct {v7, v4, v5, v11, v12}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 592
    .line 593
    .line 594
    iput-object v7, v6, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 595
    .line 596
    new-instance v4, Ljava/util/HashMap;

    .line 597
    .line 598
    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 599
    .line 600
    .line 601
    new-instance v5, Ljava/util/HashMap;

    .line 602
    .line 603
    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 604
    .line 605
    .line 606
    invoke-virtual {v3, v6}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 607
    .line 608
    .line 609
    move-result-object v6

    .line 610
    :try_start_261
    new-instance v7, Ljava/lang/StringBuilder;

    .line 611
    .line 612
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 613
    .line 614
    .line 615
    const-string v11, "Number of series samples for type "

    .line 616
    .line 617
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 618
    .line 619
    .line 620
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 621
    .line 622
    .line 623
    const-string v11, ": "

    .line 624
    .line 625
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 626
    .line 627
    .line 628
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    .line 629
    .line 630
    .line 631
    move-result v11

    .line 632
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 633
    .line 634
    .line 635
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 636
    .line 637
    .line 638
    move-result-object v7

    .line 639
    invoke-static {v8, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 640
    .line 641
    .line 642
    :goto_281
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    .line 643
    .line 644
    .line 645
    move-result v7

    .line 646
    if-eqz v7, :cond_321

    .line 647
    .line 648
    invoke-interface {v6, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 649
    .line 650
    .line 651
    move-result v7

    .line 652
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getLong(I)J

    .line 653
    .line 654
    .line 655
    move-result-wide v11

    .line 656
    invoke-interface {v6, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 657
    .line 658
    .line 659
    move-result v7

    .line 660
    move-object v13, v8

    .line 661
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getLong(I)J

    .line 662
    .line 663
    .line 664
    move-result-wide v7

    .line 665
    invoke-virtual {v1, v7, v8, v11, v12}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->getActiveSessionTimeRanges(JJ)Ljava/util/List;

    .line 666
    .line 667
    .line 668
    move-result-object v15

    .line 669
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 670
    .line 671
    .line 672
    move-result-object v16

    .line 673
    :goto_2a0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    .line 674
    .line 675
    .line 676
    move-result v18
    :try_end_2a4
    .catchall {:try_start_261 .. :try_end_2a4} :catchall_31e

    .line 677
    if-eqz v18, :cond_2d2

    .line 678
    .line 679
    :try_start_2a6
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 680
    .line 681
    .line 682
    move-result-object v18

    .line 683
    move-object/from16 v19, v0

    .line 684
    .line 685
    move-object/from16 v0, v18

    .line 686
    .line 687
    check-cast v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;

    .line 688
    .line 689
    move-object/from16 v18, v3

    .line 690
    .line 691
    new-instance v3, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;

    .line 692
    .line 693
    invoke-direct {v3, v11, v12, v0}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;-><init>(JLcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;)V

    .line 694
    .line 695
    .line 696
    const/16 v17, 0x0

    .line 697
    .line 698
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 699
    .line 700
    .line 701
    move-result-object v0

    .line 702
    invoke-virtual {v4, v3, v0}, Ljava/util/HashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 703
    .line 704
    .line 705
    new-instance v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda0;

    .line 706
    .line 707
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 708
    .line 709
    .line 710
    invoke-virtual {v4, v3, v0}, Ljava/util/HashMap;->computeIfPresent(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;
    :try_end_2c8
    .catchall {:try_start_2a6 .. :try_end_2c8} :catchall_2cd

    .line 711
    .line 712
    .line 713
    move-object/from16 v3, v18

    .line 714
    .line 715
    move-object/from16 v0, v19

    .line 716
    .line 717
    goto :goto_2a0

    .line 718
    :catchall_2cd
    move-exception v0

    .line 719
    move-object v1, v0

    .line 720
    move-object v3, v6

    .line 721
    goto/16 :goto_352

    .line 722
    .line 723
    :cond_2d2
    move-object/from16 v19, v0

    .line 724
    .line 725
    move-object/from16 v18, v3

    .line 726
    .line 727
    :try_start_2d6
    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    .line 728
    .line 729
    .line 730
    move-result v0
    :try_end_2da
    .catchall {:try_start_2d6 .. :try_end_2da} :catchall_31e

    .line 731
    if-eqz v0, :cond_314

    .line 732
    .line 733
    move-object v3, v6

    .line 734
    move-wide/from16 v20, v7

    .line 735
    .line 736
    :try_start_2df
    iget-wide v6, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mSevenDaysAgoMillis:J

    .line 737
    .line 738
    sub-long v7, v20, v6

    .line 739
    .line 740
    const-wide/32 v22, 0x5265c00

    .line 741
    .line 742
    .line 743
    div-long v7, v7, v22

    .line 744
    .line 745
    long-to-int v0, v7

    .line 746
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 747
    .line 748
    .line 749
    move-result-object v6

    .line 750
    new-instance v7, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;

    .line 751
    .line 752
    const/4 v8, 0x0

    .line 753
    invoke-direct {v7, v8}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;-><init>(I)V

    .line 754
    .line 755
    .line 756
    invoke-virtual {v5, v6, v7}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 757
    .line 758
    .line 759
    move-result-object v6

    .line 760
    check-cast v6, Ljava/util/Map;

    .line 761
    .line 762
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 763
    .line 764
    .line 765
    move-result-object v0

    .line 766
    new-instance v7, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;

    .line 767
    .line 768
    const/4 v11, 0x1

    .line 769
    invoke-direct {v7, v11}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda1;-><init>(I)V

    .line 770
    .line 771
    .line 772
    invoke-interface {v6, v0, v7}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 773
    .line 774
    .line 775
    move-result-object v0

    .line 776
    check-cast v0, Ljava/util/List;

    .line 777
    .line 778
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 779
    .line 780
    .line 781
    move-result-object v6

    .line 782
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_310
    .catchall {:try_start_2df .. :try_end_310} :catchall_311

    .line 783
    .line 784
    .line 785
    goto :goto_316

    .line 786
    :catchall_311
    move-exception v0

    .line 787
    :goto_312
    move-object v1, v0

    .line 788
    goto :goto_352

    .line 789
    :cond_314
    move-object v3, v6

    .line 790
    const/4 v8, 0x0

    .line 791
    :goto_316
    move-object v6, v3

    .line 792
    move-object v8, v13

    .line 793
    move-object/from16 v3, v18

    .line 794
    .line 795
    move-object/from16 v0, v19

    .line 796
    .line 797
    goto/16 :goto_281

    .line 798
    .line 799
    :catchall_31e
    move-exception v0

    .line 800
    move-object v3, v6

    .line 801
    goto :goto_312

    .line 802
    :cond_321
    move-object/from16 v19, v0

    .line 803
    .line 804
    move-object/from16 v18, v3

    .line 805
    .line 806
    move-object v3, v6

    .line 807
    move-object v13, v8

    .line 808
    const/4 v8, 0x0

    .line 809
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 810
    .line 811
    .line 812
    new-instance v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;

    .line 813
    .line 814
    const/4 v11, 0x1

    .line 815
    invoke-direct {v0, v11}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;-><init>(I)V

    .line 816
    .line 817
    .line 818
    iput-object v1, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

    .line 819
    .line 820
    iput v2, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$1:I

    .line 821
    .line 822
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 823
    .line 824
    .line 825
    invoke-virtual {v4, v0}, Ljava/util/HashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 826
    .line 827
    .line 828
    new-instance v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;

    .line 829
    .line 830
    const/4 v4, 0x2

    .line 831
    invoke-direct {v0, v4}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;-><init>(I)V

    .line 832
    .line 833
    .line 834
    iput-object v1, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

    .line 835
    .line 836
    iput v2, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$1:I

    .line 837
    .line 838
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 839
    .line 840
    .line 841
    invoke-virtual {v5, v0}, Ljava/util/HashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 842
    .line 843
    .line 844
    move-object v8, v13

    .line 845
    move-object/from16 v3, v18

    .line 846
    .line 847
    move-object/from16 v0, v19

    .line 848
    .line 849
    goto/16 :goto_205

    .line 850
    .line 851
    :goto_352
    if-eqz v3, :cond_35c

    .line 852
    .line 853
    :try_start_354
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_357
    .catchall {:try_start_354 .. :try_end_357} :catchall_358

    .line 854
    .line 855
    .line 856
    goto :goto_35c

    .line 857
    :catchall_358
    move-exception v0

    .line 858
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 859
    .line 860
    .line 861
    :cond_35c
    :goto_35c
    throw v1

    .line 862
    :cond_35d
    new-instance v6, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;

    .line 863
    .line 864
    iget-object v0, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mActiveStats:Ljava/util/List;

    .line 865
    .line 866
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 867
    .line 868
    .line 869
    move-result-object v0

    .line 870
    iget-object v1, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mPassiveStats:Ljava/util/List;

    .line 871
    .line 872
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 873
    .line 874
    .line 875
    move-result-object v1

    .line 876
    invoke-direct {v6, v0, v1}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;-><init>(Ljava/util/List;Ljava/util/List;)V

    .line 877
    .line 878
    .line 879
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 880
    .line 881
    .line 882
    move-result-object v7

    .line 883
    :goto_372
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 884
    .line 885
    .line 886
    move-result v0

    .line 887
    if-eqz v0, :cond_38b

    .line 888
    .line 889
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 890
    .line 891
    .line 892
    move-result-object v0

    .line 893
    check-cast v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;

    .line 894
    .line 895
    iget-object v1, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->packageName:Ljava/lang/String;

    .line 896
    .line 897
    iget v2, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->recordIdentifier:I

    .line 898
    .line 899
    iget-wide v3, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->granularity:J

    .line 900
    .line 901
    const/4 v5, 0x1

    .line 902
    move-object/from16 v0, p0

    .line 903
    .line 904
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;->logGranularityStat(Ljava/lang/String;IJZ)V

    .line 905
    .line 906
    .line 907
    goto :goto_372

    .line 908
    :cond_38b
    iget-object v0, v6, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$AllGranularityStats;->passiveStats:Ljava/util/List;

    .line 909
    .line 910
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 911
    .line 912
    .line 913
    move-result-object v6

    .line 914
    :goto_391
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 915
    .line 916
    .line 917
    move-result v0

    .line 918
    if-eqz v0, :cond_3aa

    .line 919
    .line 920
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 921
    .line 922
    .line 923
    move-result-object v0

    .line 924
    check-cast v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;

    .line 925
    .line 926
    iget-object v1, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->packageName:Ljava/lang/String;

    .line 927
    .line 928
    iget v2, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->recordIdentifier:I

    .line 929
    .line 930
    iget-wide v3, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;->granularity:J

    .line 931
    .line 932
    const/4 v5, 0x0

    .line 933
    move-object/from16 v0, p0

    .line 934
    .line 935
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;->logGranularityStat(Ljava/lang/String;IJZ)V

    .line 936
    .line 937
    .line 938
    goto :goto_391

    .line 939
    :cond_3aa
    return-void

    .line 940
    :goto_3ab
    if-eqz v2, :cond_3b5

    .line 941
    .line 942
    :try_start_3ad
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3b0
    .catchall {:try_start_3ad .. :try_end_3b0} :catchall_3b1

    .line 943
    .line 944
    .line 945
    goto :goto_3b5

    .line 946
    :catchall_3b1
    move-exception v0

    .line 947
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 948
    .line 949
    .line 950
    :cond_3b5
    :goto_3b5
    throw v1
.end method
