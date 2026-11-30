.class public final synthetic Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectDailyService;

.field public synthetic f$1:Landroid/content/Context;

.field public synthetic f$2:Ljava/lang/Object;

.field public synthetic f$3:Ljava/lang/Object;

.field public synthetic f$4:Landroid/app/job/JobParameters;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    const/4 v3, 0x4

    .line 6
    const/4 v4, 0x3

    .line 7
    packed-switch v0, :pswitch_data_10c

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 11
    .line 12
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    .line 13
    .line 14
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$4:Landroid/app/job/JobParameters;

    .line 15
    .line 16
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v3, Lcom/android/server/healthconnect/exportimport/ExportManager;

    .line 19
    .line 20
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 23
    .line 24
    invoke-static {v0, v1, v2, v3, p0}, Lcom/android/server/healthconnect/HealthConnectDailyService;->$r8$lambda$br15GBBHnNFdP4ByD6jXCocrZE4(Lcom/android/server/healthconnect/HealthConnectDailyService;Landroid/content/Context;Landroid/app/job/JobParameters;Lcom/android/server/healthconnect/exportimport/ExportManager;Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :pswitch_1b
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 29
    .line 30
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    .line 31
    .line 32
    iget-object v6, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast v6, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 35
    .line 36
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v7, Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 39
    .line 40
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$4:Landroid/app/job/JobParameters;

    .line 41
    .line 42
    sget v8, Lcom/android/server/healthconnect/HealthConnectDailyService;->$r8$clinit:I

    .line 43
    .line 44
    sget v8, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->MIN_JOB_ID:I

    .line 45
    .line 46
    const-string v8, "current_state_start_time"

    .line 47
    .line 48
    invoke-virtual {v7}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 49
    .line 50
    .line 51
    move-result v9

    .line 52
    if-eq v9, v4, :cond_36

    .line 53
    .line 54
    goto :goto_75

    .line 55
    :cond_36
    invoke-virtual {v6, v8}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    if-nez v4, :cond_48

    .line 60
    .line 61
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    invoke-virtual {v6, v8, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    goto :goto_75

    .line 73
    :cond_48
    invoke-static {v4}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    .line 74
    .line 75
    .line 76
    move-result-object v4

    .line 77
    sget-object v6, Lcom/android/server/healthconnect/migration/MigrationConstants;->IN_PROGRESS_STATE_TIMEOUT_HOURS:Ljava/time/Duration;

    .line 78
    .line 79
    invoke-virtual {v6}, Ljava/time/Duration;->toMillis()J

    .line 80
    .line 81
    .line 82
    move-result-wide v8

    .line 83
    invoke-virtual {v4, v8, v9}, Ljava/time/Instant;->plusMillis(J)Ljava/time/Instant;

    .line 84
    .line 85
    .line 86
    move-result-object v4

    .line 87
    sget-object v6, Lcom/android/server/healthconnect/migration/MigrationConstants;->EXECUTION_TIME_BUFFER_MINUTES:Ljava/time/Duration;

    .line 88
    .line 89
    invoke-virtual {v6}, Ljava/time/Duration;->toMillis()J

    .line 90
    .line 91
    .line 92
    move-result-wide v8

    .line 93
    invoke-virtual {v4, v8, v9}, Ljava/time/Instant;->minusMillis(J)Ljava/time/Instant;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 98
    .line 99
    .line 100
    move-result-object v6

    .line 101
    invoke-virtual {v6, v4}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 102
    .line 103
    .line 104
    move-result v4

    .line 105
    if-eqz v4, :cond_75

    .line 106
    .line 107
    iget-object v4, v7, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 108
    .line 109
    monitor-enter v4

    .line 110
    :try_start_6d
    invoke-virtual {v7, v5, v3, v2}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationStateGuarded(Landroid/content/Context;IZ)V

    .line 111
    .line 112
    .line 113
    monitor-exit v4

    .line 114
    goto :goto_75

    .line 115
    :catchall_72
    move-exception p0

    .line 116
    monitor-exit v4
    :try_end_74
    .catchall {:try_start_6d .. :try_end_74} :catchall_72

    .line 117
    throw p0

    .line 118
    :cond_75
    :goto_75
    invoke-virtual {v0, p0, v1}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 119
    .line 120
    .line 121
    return-void

    .line 122
    :pswitch_79
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 123
    .line 124
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    .line 125
    .line 126
    iget-object v6, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Object;

    .line 127
    .line 128
    check-cast v6, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 129
    .line 130
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Object;

    .line 131
    .line 132
    check-cast v7, Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 133
    .line 134
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectDailyService$$ExternalSyntheticLambda1;->f$4:Landroid/app/job/JobParameters;

    .line 135
    .line 136
    sget v8, Lcom/android/server/healthconnect/HealthConnectDailyService;->$r8$clinit:I

    .line 137
    .line 138
    sget v8, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->MIN_JOB_ID:I

    .line 139
    .line 140
    const-string v8, "current_state_start_time"

    .line 141
    .line 142
    invoke-virtual {v7}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 143
    .line 144
    .line 145
    move-result v9

    .line 146
    const/4 v10, 0x5

    .line 147
    if-ne v9, v10, :cond_96

    .line 148
    .line 149
    goto/16 :goto_107

    .line 150
    .line 151
    :cond_96
    invoke-virtual {v6, v8}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v9

    .line 155
    if-nez v9, :cond_a8

    .line 156
    .line 157
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 158
    .line 159
    .line 160
    move-result-object v2

    .line 161
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v2

    .line 165
    invoke-virtual {v6, v8, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    goto :goto_107

    .line 169
    :cond_a8
    invoke-static {v9}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    .line 170
    .line 171
    .line 172
    move-result-object v6

    .line 173
    invoke-virtual {v7}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 174
    .line 175
    .line 176
    move-result v8

    .line 177
    if-nez v8, :cond_b9

    .line 178
    .line 179
    sget-object v8, Lcom/android/server/healthconnect/migration/MigrationConstants;->IDLE_STATE_TIMEOUT_DAYS:Ljava/time/Duration;

    .line 180
    .line 181
    invoke-virtual {v8}, Ljava/time/Duration;->toMillis()J

    .line 182
    .line 183
    .line 184
    move-result-wide v8

    .line 185
    goto :goto_bf

    .line 186
    :cond_b9
    sget-object v8, Lcom/android/server/healthconnect/migration/MigrationConstants;->NON_IDLE_STATE_TIMEOUT_DAYS:Ljava/time/Duration;

    .line 187
    .line 188
    invoke-virtual {v8}, Ljava/time/Duration;->toMillis()J

    .line 189
    .line 190
    .line 191
    move-result-wide v8

    .line 192
    :goto_bf
    invoke-virtual {v6, v8, v9}, Ljava/time/Instant;->plusMillis(J)Ljava/time/Instant;

    .line 193
    .line 194
    .line 195
    move-result-object v6

    .line 196
    sget-object v8, Lcom/android/server/healthconnect/migration/MigrationConstants;->EXECUTION_TIME_BUFFER_MINUTES:Ljava/time/Duration;

    .line 197
    .line 198
    invoke-virtual {v8}, Ljava/time/Duration;->toMillis()J

    .line 199
    .line 200
    .line 201
    move-result-wide v11

    .line 202
    invoke-virtual {v6, v11, v12}, Ljava/time/Instant;->minusMillis(J)Ljava/time/Instant;

    .line 203
    .line 204
    .line 205
    move-result-object v6

    .line 206
    invoke-virtual {v7}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 207
    .line 208
    .line 209
    move-result v9

    .line 210
    if-eq v9, v3, :cond_d9

    .line 211
    .line 212
    invoke-virtual {v7}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 213
    .line 214
    .line 215
    move-result v3

    .line 216
    if-ne v3, v4, :cond_f2

    .line 217
    .line 218
    :cond_d9
    invoke-virtual {v7}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getAllowedStateTimeout()Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v3

    .line 222
    if-eqz v3, :cond_f2

    .line 223
    .line 224
    invoke-static {v3}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    .line 225
    .line 226
    .line 227
    move-result-object v3

    .line 228
    invoke-virtual {v8}, Ljava/time/Duration;->toMillis()J

    .line 229
    .line 230
    .line 231
    move-result-wide v8

    .line 232
    invoke-virtual {v3, v8, v9}, Ljava/time/Instant;->minusMillis(J)Ljava/time/Instant;

    .line 233
    .line 234
    .line 235
    move-result-object v3

    .line 236
    invoke-virtual {v6, v3}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 237
    .line 238
    .line 239
    move-result v4

    .line 240
    if-eqz v4, :cond_f2

    .line 241
    .line 242
    move-object v6, v3

    .line 243
    :cond_f2
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 244
    .line 245
    .line 246
    move-result-object v3

    .line 247
    invoke-virtual {v3, v6}, Ljava/time/Instant;->isAfter(Ljava/time/Instant;)Z

    .line 248
    .line 249
    .line 250
    move-result v3

    .line 251
    if-eqz v3, :cond_107

    .line 252
    .line 253
    iget-object v3, v7, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 254
    .line 255
    monitor-enter v3

    .line 256
    :try_start_ff
    invoke-virtual {v7, v5, v10, v2}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationStateGuarded(Landroid/content/Context;IZ)V

    .line 257
    .line 258
    .line 259
    monitor-exit v3

    .line 260
    goto :goto_107

    .line 261
    :catchall_104
    move-exception p0

    .line 262
    monitor-exit v3
    :try_end_106
    .catchall {:try_start_ff .. :try_end_106} :catchall_104

    .line 263
    throw p0

    .line 264
    :cond_107
    :goto_107
    invoke-virtual {v0, p0, v1}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 265
    .line 266
    .line 267
    return-void

    .line 268
    nop

    .line 269
    :pswitch_data_10c
    .packed-switch 0x0
        :pswitch_79
        :pswitch_1b
    .end packed-switch
.end method
