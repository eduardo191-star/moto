.class public abstract Lcom/android/server/healthconnect/exportimport/ExportImportJobs;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final IS_FIRST_EXPORT:Ljava/lang/String; = "is_first_export"

.field public static final MIN_JOB_ID:I

.field static final NAMESPACE:Ljava/lang/String; = "HEALTH_CONNECT_IMPORT_EXPORT_JOBS"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const-class v0, Lcom/android/server/healthconnect/exportimport/ExportImportJobs;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    sput v0, Lcom/android/server/healthconnect/exportimport/ExportImportJobs;->MIN_JOB_ID:I

    .line 8
    .line 9
    return-void
.end method

.method public static schedulePeriodicExportJob(Landroid/os/UserHandle;Landroid/content/Context;Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;Lcom/android/server/healthconnect/exportimport/ExportManager;)V
    .registers 15

    .line 1
    iget-object v0, p2, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 2
    .line 3
    iget-object p2, p2, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 4
    .line 5
    const-string v1, "export_period_key"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    if-nez v0, :cond_e

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    goto :goto_12

    .line 15
    :cond_e
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    :goto_12
    const-class v1, Landroid/app/job/JobScheduler;

    .line 20
    .line 21
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, Landroid/app/job/JobScheduler;

    .line 26
    .line 27
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    const-string v2, "HEALTH_CONNECT_IMPORT_EXPORT_JOBS"

    .line 31
    .line 32
    invoke-virtual {v1, v2}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-virtual {v1}, Landroid/app/job/JobScheduler;->cancelAll()V

    .line 37
    .line 38
    .line 39
    if-gtz v0, :cond_2b

    .line 40
    .line 41
    invoke-virtual {p3, p0}, Lcom/android/server/healthconnect/exportimport/ExportManager;->deleteLocalExportFiles(Landroid/os/UserHandle;)V

    .line 42
    .line 43
    .line 44
    :cond_2b
    if-gtz v0, :cond_2e

    .line 45
    .line 46
    return-void

    .line 47
    :cond_2e
    new-instance p3, Landroid/os/PersistableBundle;

    .line 48
    .line 49
    invoke-direct {p3}, Landroid/os/PersistableBundle;-><init>()V

    .line 50
    .line 51
    .line 52
    const-string v1, "user_id"

    .line 53
    .line 54
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    .line 55
    .line 56
    .line 57
    move-result v3

    .line 58
    invoke-virtual {p3, v1, v3}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 59
    .line 60
    .line 61
    const-string v1, "job_name"

    .line 62
    .line 63
    const-string v3, "periodic_export_job"

    .line 64
    .line 65
    invoke-virtual {p3, v1, v3}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    int-to-long v3, v0

    .line 69
    invoke-static {v3, v4}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    invoke-virtual {v1}, Ljava/time/Duration;->toMillis()J

    .line 74
    .line 75
    .line 76
    move-result-wide v3

    .line 77
    const-wide/16 v5, 0x6

    .line 78
    .line 79
    invoke-static {v5, v6}, Ljava/time/Duration;->ofHours(J)Ljava/time/Duration;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    invoke-virtual {v1}, Ljava/time/Duration;->toMillis()J

    .line 84
    .line 85
    .line 86
    move-result-wide v5

    .line 87
    const/4 v1, 0x7

    .line 88
    const-wide/16 v7, 0x1

    .line 89
    .line 90
    if-lt v0, v1, :cond_63

    .line 91
    .line 92
    invoke-static {v7, v8}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    .line 97
    .line 98
    .line 99
    move-result-wide v5

    .line 100
    :cond_63
    const-string v0, "last_successful_export_key"

    .line 101
    .line 102
    invoke-virtual {p2, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    const/4 v1, 0x0

    .line 107
    if-nez v0, :cond_6e

    .line 108
    .line 109
    move-object v0, v1

    .line 110
    goto :goto_76

    .line 111
    :cond_6e
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 112
    .line 113
    .line 114
    move-result-wide v9

    .line 115
    invoke-static {v9, v10}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    :goto_76
    const/4 v9, 0x1

    .line 120
    if-eqz v0, :cond_9f

    .line 121
    .line 122
    const-string v0, "export_uri_key"

    .line 123
    .line 124
    invoke-virtual {p2, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object v0

    .line 128
    if-eqz v0, :cond_99

    .line 129
    .line 130
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    const-string v10, "last_successful_export_uri_key"

    .line 135
    .line 136
    invoke-virtual {p2, v10}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object p2

    .line 140
    if-nez p2, :cond_8e

    .line 141
    .line 142
    goto :goto_92

    .line 143
    :cond_8e
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    :goto_92
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 148
    .line 149
    .line 150
    move-result p2

    .line 151
    if-nez p2, :cond_ad

    .line 152
    .line 153
    goto :goto_9f

    .line 154
    :cond_99
    const-string p0, "Export URI cannot be null."

    .line 155
    .line 156
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    return-void

    .line 160
    :cond_9f
    :goto_9f
    invoke-static {v7, v8}, Ljava/time/Duration;->ofHours(J)Ljava/time/Duration;

    .line 161
    .line 162
    .line 163
    move-result-object p2

    .line 164
    invoke-virtual {p2}, Ljava/time/Duration;->toMillis()J

    .line 165
    .line 166
    .line 167
    move-result-wide v3

    .line 168
    const-string p2, "is_first_export"

    .line 169
    .line 170
    invoke-virtual {p3, p2, v9}, Landroid/os/PersistableBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 171
    .line 172
    .line 173
    move-wide v5, v3

    .line 174
    :cond_ad
    new-instance p2, Ljava/lang/StringBuilder;

    .line 175
    .line 176
    const-string v0, "Scheduling export job with period (millis) = "

    .line 177
    .line 178
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {p2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    const-string v0, " flex = "

    .line 185
    .line 186
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    .line 188
    .line 189
    invoke-virtual {p2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 190
    .line 191
    .line 192
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object p2

    .line 196
    const-string v0, "HealthConnectExportJobs"

    .line 197
    .line 198
    invoke-static {v0, p2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    .line 200
    .line 201
    new-instance p2, Landroid/content/ComponentName;

    .line 202
    .line 203
    const-class v0, Lcom/android/server/healthconnect/HealthConnectDailyService;

    .line 204
    .line 205
    invoke-direct {p2, p1, v0}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 206
    .line 207
    .line 208
    new-instance v0, Landroid/app/job/JobInfo$Builder;

    .line 209
    .line 210
    sget v1, Lcom/android/server/healthconnect/exportimport/ExportImportJobs;->MIN_JOB_ID:I

    .line 211
    .line 212
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    .line 213
    .line 214
    .line 215
    move-result v7

    .line 216
    add-int/2addr v7, v1

    .line 217
    invoke-direct {v0, v7, p2}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 218
    .line 219
    .line 220
    invoke-virtual {v0, v9}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    .line 221
    .line 222
    .line 223
    move-result-object p2

    .line 224
    invoke-virtual {p2, v9}, Landroid/app/job/JobInfo$Builder;->setRequiresDeviceIdle(Z)Landroid/app/job/JobInfo$Builder;

    .line 225
    .line 226
    .line 227
    move-result-object p2

    .line 228
    invoke-virtual {p2, v3, v4, v5, v6}, Landroid/app/job/JobInfo$Builder;->setPeriodic(JJ)Landroid/app/job/JobInfo$Builder;

    .line 229
    .line 230
    .line 231
    move-result-object p2

    .line 232
    invoke-virtual {p2, p3}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 233
    .line 234
    .line 235
    move-result-object p2

    .line 236
    invoke-virtual {p2, v9}, Landroid/app/job/JobInfo$Builder;->setPersisted(Z)Landroid/app/job/JobInfo$Builder;

    .line 237
    .line 238
    .line 239
    move-result-object p2

    .line 240
    const-class p3, Landroid/app/job/JobScheduler;

    .line 241
    .line 242
    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    move-result-object p1

    .line 246
    check-cast p1, Landroid/app/job/JobScheduler;

    .line 247
    .line 248
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    invoke-virtual {p1, v2}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 252
    .line 253
    .line 254
    move-result-object p1

    .line 255
    invoke-virtual {p2}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 256
    .line 257
    .line 258
    move-result-object p2

    .line 259
    invoke-static {p1, p0, p2}, Lcom/android/server/healthconnect/HealthConnectDailyService;->schedule(Landroid/app/job/JobScheduler;Landroid/os/UserHandle;Landroid/app/job/JobInfo;)V

    .line 260
    .line 261
    .line 262
    return-void
.end method
