.class public final Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

.field public mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

.field public mContext:Landroid/content/Context;


# virtual methods
.method public final close()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->close()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final doUpdate(Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;)V
    .registers 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    const-string v3, "appsearch"

    .line 8
    .line 9
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    iget-object v4, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->mContext:Landroid/content/Context;

    .line 13
    .line 14
    const-class v5, Landroid/app/usage/UsageStatsManager;

    .line 15
    .line 16
    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    check-cast v4, Landroid/app/usage/UsageStatsManager;

    .line 21
    .line 22
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 23
    .line 24
    .line 25
    move-result-wide v5

    .line 26
    iput-wide v5, v2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUpdateStartTimestampMillis:J

    .line 27
    .line 28
    iget-wide v7, v1, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J

    .line 29
    .line 30
    const-wide/32 v9, 0x48190800

    .line 31
    .line 32
    .line 33
    sub-long v9, v5, v9

    .line 34
    .line 35
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    .line 36
    .line 37
    .line 38
    move-result-wide v7

    .line 39
    iget-wide v9, v1, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J

    .line 40
    .line 41
    iput-wide v9, v2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mLastAppUpdateTimestampMillis:J

    .line 42
    .line 43
    :try_start_2a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 44
    .line 45
    .line 46
    move-result-wide v9

    .line 47
    iget-object v11, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 48
    .line 49
    invoke-virtual {v11}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->setSchemaForAppOpenEvents()V

    .line 50
    .line 51
    .line 52
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 53
    .line 54
    .line 55
    move-result-wide v11

    .line 56
    sub-long/2addr v11, v9

    .line 57
    iput-wide v11, v2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mAppSearchSetSchemaLatencyMillis:J

    .line 58
    .line 59
    iget-object v11, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

    .line 60
    .line 61
    check-cast v11, Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerConfig;

    .line 62
    .line 63
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    const-string v11, "app_open_event_indexer_paginated_read_interval_millis"

    .line 67
    .line 68
    const-wide/32 v12, 0x36ee80

    .line 69
    .line 70
    .line 71
    invoke-static {v3, v11, v12, v13}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    .line 72
    .line 73
    .line 74
    move-result-wide v11

    .line 75
    iget-object v13, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

    .line 76
    .line 77
    check-cast v13, Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerConfig;

    .line 78
    .line 79
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 80
    .line 81
    .line 82
    const-string v13, "app_open_event_indexer_paginated_read_enabled"

    .line 83
    .line 84
    const/4 v14, 0x1

    .line 85
    invoke-static {v3, v13, v14}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 86
    .line 87
    .line 88
    move-result v3

    .line 89
    if-eqz v3, :cond_ac

    .line 90
    .line 91
    const-wide/32 v13, 0xea60

    .line 92
    .line 93
    .line 94
    cmp-long v3, v11, v13

    .line 95
    .line 96
    if-ltz v3, :cond_ac

    .line 97
    .line 98
    const-wide/16 v13, 0x0

    .line 99
    .line 100
    const/4 v3, 0x0

    .line 101
    move-wide v15, v9

    .line 102
    move-wide v9, v13

    .line 103
    :goto_66
    cmp-long v17, v7, v5

    .line 104
    .line 105
    if-gez v17, :cond_a5

    .line 106
    .line 107
    move-wide/from16 v17, v11

    .line 108
    .line 109
    add-long v11, v7, v17

    .line 110
    .line 111
    invoke-static {v11, v12, v5, v6}, Ljava/lang/Math;->min(JJ)J

    .line 112
    .line 113
    .line 114
    move-result-wide v11

    .line 115
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 116
    .line 117
    .line 118
    move-result-wide v19

    .line 119
    invoke-static {v4, v7, v8, v11, v12}, Lcom/android/server/appsearch/appsindexer/AppsUtil;->getAppOpenEvents(Landroid/app/usage/UsageStatsManager;JJ)Ljava/util/List;

    .line 120
    .line 121
    .line 122
    move-result-object v7

    .line 123
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 124
    .line 125
    .line 126
    move-result-wide v21

    .line 127
    sub-long v21, v21, v19

    .line 128
    .line 129
    add-long v9, v21, v9

    .line 130
    .line 131
    move-object v8, v7

    .line 132
    check-cast v8, Ljava/util/ArrayList;

    .line 133
    .line 134
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 135
    .line 136
    .line 137
    move-result v8

    .line 138
    add-int/2addr v3, v8

    .line 139
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    .line 140
    .line 141
    .line 142
    move-result v8

    .line 143
    if-nez v8, :cond_a1

    .line 144
    .line 145
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 146
    .line 147
    .line 148
    move-result-wide v19

    .line 149
    iget-object v8, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 150
    .line 151
    invoke-virtual {v8, v7, v2}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->indexAppOpenEvents(Ljava/util/List;Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;)V

    .line 152
    .line 153
    .line 154
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 155
    .line 156
    .line 157
    move-result-wide v7

    .line 158
    sub-long v7, v7, v19

    .line 159
    .line 160
    add-long/2addr v7, v13

    .line 161
    move-wide v13, v7

    .line 162
    :cond_a1
    move-wide v7, v11

    .line 163
    move-wide/from16 v11, v17

    .line 164
    .line 165
    goto :goto_66

    .line 166
    :cond_a5
    iput-wide v13, v2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mAppSearchPutLatencyMillis:J

    .line 167
    .line 168
    iput v3, v2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mNumberOfAppOpenEventsAdded:I

    .line 169
    .line 170
    iput-wide v9, v2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUsageStatsManagerReadLatencyMillis:J

    .line 171
    .line 172
    goto :goto_da

    .line 173
    :cond_ac
    move-wide v15, v9

    .line 174
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 175
    .line 176
    .line 177
    move-result-wide v9

    .line 178
    invoke-static {v4, v7, v8, v5, v6}, Lcom/android/server/appsearch/appsindexer/AppsUtil;->getAppOpenEvents(Landroid/app/usage/UsageStatsManager;JJ)Ljava/util/List;

    .line 179
    .line 180
    .line 181
    move-result-object v3

    .line 182
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 183
    .line 184
    .line 185
    move-result-wide v7

    .line 186
    sub-long/2addr v7, v9

    .line 187
    iput-wide v7, v2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUsageStatsManagerReadLatencyMillis:J

    .line 188
    .line 189
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 190
    .line 191
    .line 192
    move-result v4

    .line 193
    if-nez v4, :cond_da

    .line 194
    .line 195
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 196
    .line 197
    .line 198
    move-result-wide v7

    .line 199
    iget-object v0, v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/appsindexer/AppSearchHelper;

    .line 200
    .line 201
    invoke-virtual {v0, v3, v2}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->indexAppOpenEvents(Ljava/util/List;Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;)V

    .line 202
    .line 203
    .line 204
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 205
    .line 206
    .line 207
    move-result-wide v9

    .line 208
    sub-long/2addr v9, v7

    .line 209
    iput-wide v9, v2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mAppSearchPutLatencyMillis:J

    .line 210
    .line 211
    check-cast v3, Ljava/util/ArrayList;

    .line 212
    .line 213
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 214
    .line 215
    .line 216
    move-result v0

    .line 217
    iput v0, v2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mNumberOfAppOpenEventsAdded:I

    .line 218
    .line 219
    :cond_da
    :goto_da
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 220
    .line 221
    .line 222
    move-result-wide v3

    .line 223
    sub-long/2addr v3, v15

    .line 224
    iput-wide v3, v2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mTotalLatencyMillis:J

    .line 225
    .line 226
    iput-wide v5, v1, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J
    :try_end_e3
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2a .. :try_end_e3} :catch_f0
    .catch Ljava/lang/RuntimeException; {:try_start_2a .. :try_end_e3} :catch_e4

    .line 227
    .line 228
    return-void

    .line 229
    :catch_e4
    move-exception v0

    .line 230
    new-instance v1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 231
    .line 232
    const/4 v2, 0x2

    .line 233
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    move-result-object v3

    .line 237
    invoke-direct {v1, v2, v3, v0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 238
    .line 239
    .line 240
    throw v1

    .line 241
    :catch_f0
    move-exception v0

    .line 242
    throw v0
.end method
