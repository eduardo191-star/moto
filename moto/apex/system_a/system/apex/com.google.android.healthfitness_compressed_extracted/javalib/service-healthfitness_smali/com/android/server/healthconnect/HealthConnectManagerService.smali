.class public Lcom/android/server/healthconnect/HealthConnectManagerService;
.super Lcom/android/server/SystemService;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field private static final TAG:Ljava/lang/String; = "HealthConnectManagerService"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mCurrentForegroundUser:Landroid/os/UserHandle;

.field private final mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

.field private final mHealthConnectPermissionsChangedListener:Lcom/android/server/healthconnect/permission/HealthConnectPermissionsChangedListener;

.field private final mHealthConnectService:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field private final mRateLimiter:Landroid/health/connect/ratelimiter/RateLimiter;

.field private final mUserManager:Landroid/os/UserManager;


# direct methods
.method public static synthetic $r8$lambda$ChiXjCwy5hqZdHcFi_nwG-UQuWM(Lcom/android/server/healthconnect/HealthConnectManagerService;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/HealthConnectManagerService;->lambda$setupForCurrentForegroundUser$3()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$DB4ShrCTDK5MOqUprs8fAHVqob4(Lcom/android/server/healthconnect/HealthConnectManagerService;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/HealthConnectManagerService;->lambda$setupForCurrentForegroundUser$6()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$NCTRs74KghU2nWvBK9i5Axboq10(Lcom/android/server/healthconnect/HealthConnectManagerService;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/HealthConnectManagerService;->lambda$setupForCurrentForegroundUser$7()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$ZMOQS4AsfoL6nJWpeUuH5DUMQCk(Lcom/android/server/healthconnect/HealthConnectManagerService;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/HealthConnectManagerService;->lambda$setupForCurrentForegroundUser$5()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$chRZtaNVnD-OSuUdSQEz1sOjeEk(Lcom/android/server/healthconnect/HealthConnectManagerService;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/HealthConnectManagerService;->lambda$setupForCurrentForegroundUser$9()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$dAiMoC2JX61bhAfu5NItwtMv4cg(Lcom/android/server/healthconnect/HealthConnectManagerService;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/HealthConnectManagerService;->lambda$setupForCurrentForegroundUser$2()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$e5irGz3bdu92BQ4rHma4al2zxZQ(Lcom/android/server/healthconnect/HealthConnectManagerService;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/HealthConnectManagerService;->lambda$setupForCurrentForegroundUser$0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$iZvjaYzwpxWsEnBZ0aWyfw7PBno(Lcom/android/server/healthconnect/HealthConnectManagerService;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/HealthConnectManagerService;->lambda$setupForCurrentForegroundUser$4()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$m36hofviH8aWPR8H6At_2yLXvqA(Lcom/android/server/healthconnect/HealthConnectManagerService;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/HealthConnectManagerService;->lambda$setupForCurrentForegroundUser$1()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 58

    .line 1
    move-object/from16 v1, p1

    .line 2
    .line 3
    new-instance v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 4
    .line 5
    new-instance v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl$Builder;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v1, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl$Builder;->mContext:Landroid/content/Context;

    .line 11
    .line 12
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 13
    .line 14
    .line 15
    move-result-object v11

    .line 16
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 17
    .line 18
    .line 19
    invoke-direct {v15}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mBuilder:Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl$Builder;

    .line 23
    .line 24
    invoke-static {}, Ljava/time/Clock;->systemUTC()Ljava/time/Clock;

    .line 25
    .line 26
    .line 27
    move-result-object v12

    .line 28
    iput-object v12, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mClock:Ljava/time/Clock;

    .line 29
    .line 30
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    .line 31
    .line 32
    .line 33
    move-result-object v6

    .line 34
    iput-object v6, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 35
    .line 36
    new-instance v13, Landroid/health/HealthFitnessStatsLog;

    .line 37
    .line 38
    invoke-direct {v13}, Landroid/health/HealthFitnessStatsLog;-><init>()V

    .line 39
    .line 40
    .line 41
    iput-object v13, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mHealthFitnesssStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 42
    .line 43
    new-instance v7, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

    .line 44
    .line 45
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 46
    .line 47
    .line 48
    iput-object v13, v7, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 49
    .line 50
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 51
    .line 52
    .line 53
    iput-object v7, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

    .line 54
    .line 55
    new-instance v14, Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;

    .line 56
    .line 57
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    .line 58
    .line 59
    .line 60
    iput-object v13, v14, Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 61
    .line 62
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 63
    .line 64
    .line 65
    iput-object v14, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mNotificationStatsLogger:Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;

    .line 66
    .line 67
    new-instance v0, Lcom/android/server/healthconnect/backuprestore/BackupRestoreLogger;

    .line 68
    .line 69
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 70
    .line 71
    .line 72
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mBackupRestoreLogger:Lcom/android/server/healthconnect/backuprestore/BackupRestoreLogger;

    .line 73
    .line 74
    new-instance v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;

    .line 75
    .line 76
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 77
    .line 78
    .line 79
    iput-object v13, v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;->mHealthFitnessStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 80
    .line 81
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 82
    .line 83
    .line 84
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mCompletenessStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;

    .line 85
    .line 86
    const/4 v0, 0x0

    .line 87
    invoke-static {v1, v11, v0, v6}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    new-instance v2, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 92
    .line 93
    const-string v3, "android.health.connect.action.HEALTH_HOME_SETTINGS"

    .line 94
    .line 95
    sget-object v4, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->APEX_MODULE_PATH:Ljava/lang/String;

    .line 96
    .line 97
    invoke-direct {v2, v1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    .line 98
    .line 99
    .line 100
    iput-object v3, v2, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkAction:Ljava/lang/String;

    .line 101
    .line 102
    iput-object v4, v2, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mResourcesApkPath:Ljava/lang/String;

    .line 103
    .line 104
    const/high16 v3, 0x100000

    .line 105
    .line 106
    iput v3, v2, Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;->mFlags:I

    .line 107
    .line 108
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 109
    .line 110
    .line 111
    new-instance v3, Lcom/android/server/healthconnect/storage/DatabaseHelper$DatabaseHelpers;

    .line 112
    .line 113
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 114
    .line 115
    .line 116
    new-instance v4, Ljava/util/ArrayList;

    .line 117
    .line 118
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 119
    .line 120
    .line 121
    iput-object v4, v3, Lcom/android/server/healthconnect/storage/DatabaseHelper$DatabaseHelpers;->mDatabaseHelpers:Ljava/util/List;

    .line 122
    .line 123
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 124
    .line 125
    .line 126
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDatabaseHelpers:Lcom/android/server/healthconnect/storage/DatabaseHelper$DatabaseHelpers;

    .line 127
    .line 128
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 129
    .line 130
    .line 131
    move-result-object v3

    .line 132
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 133
    .line 134
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 135
    .line 136
    .line 137
    move-result-object v5

    .line 138
    const-class v8, Landroid/os/UserManager;

    .line 139
    .line 140
    invoke-virtual {v1, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v8

    .line 144
    check-cast v8, Landroid/os/UserManager;

    .line 145
    .line 146
    new-instance v9, Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 147
    .line 148
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 149
    .line 150
    .line 151
    iput-object v9, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 152
    .line 153
    new-instance v10, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 154
    .line 155
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 156
    .line 157
    .line 158
    move-object/from16 v16, v6

    .line 159
    .line 160
    new-instance v6, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;

    .line 161
    .line 162
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 163
    .line 164
    .line 165
    move-object/from16 v17, v7

    .line 166
    .line 167
    new-instance v7, Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 168
    .line 169
    invoke-direct {v7}, Ljava/util/concurrent/ConcurrentSkipListMap;-><init>()V

    .line 170
    .line 171
    .line 172
    iput-object v7, v6, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 173
    .line 174
    new-instance v7, Ljava/lang/Object;

    .line 175
    .line 176
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 177
    .line 178
    .line 179
    iput-object v7, v6, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mLock:Ljava/lang/Object;

    .line 180
    .line 181
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 182
    .line 183
    .line 184
    iput-object v6, v10, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mRoundRobinScheduler:Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;

    .line 185
    .line 186
    new-instance v18, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 187
    .line 188
    sget-object v24, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 189
    .line 190
    move-object/from16 v23, v24

    .line 191
    .line 192
    new-instance v24, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 193
    .line 194
    invoke-direct/range {v24 .. v24}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 195
    .line 196
    .line 197
    new-instance v6, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;

    .line 198
    .line 199
    const-string v7, "hc-bg-"

    .line 200
    .line 201
    invoke-direct {v6, v7}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;-><init>(Ljava/lang/String;)V

    .line 202
    .line 203
    .line 204
    const/16 v19, 0x1

    .line 205
    .line 206
    const/16 v20, 0x1

    .line 207
    .line 208
    const-wide/16 v21, 0x3c

    .line 209
    .line 210
    move-object/from16 v25, v6

    .line 211
    .line 212
    invoke-direct/range {v18 .. v25}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 213
    .line 214
    .line 215
    move-object/from16 v6, v18

    .line 216
    .line 217
    move-object/from16 v24, v23

    .line 218
    .line 219
    iput-object v6, v10, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mBackgroundThreadExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 220
    .line 221
    new-instance v19, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 222
    .line 223
    new-instance v25, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 224
    .line 225
    invoke-direct/range {v25 .. v25}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 226
    .line 227
    .line 228
    new-instance v6, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;

    .line 229
    .line 230
    const-string v7, "hc-int-bg-"

    .line 231
    .line 232
    invoke-direct {v6, v7}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;-><init>(Ljava/lang/String;)V

    .line 233
    .line 234
    .line 235
    const/16 v21, 0x1

    .line 236
    .line 237
    const-wide/16 v22, 0x3c

    .line 238
    .line 239
    move-object/from16 v26, v6

    .line 240
    .line 241
    invoke-direct/range {v19 .. v26}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 242
    .line 243
    .line 244
    move-object/from16 v6, v19

    .line 245
    .line 246
    iput-object v6, v10, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mInternalBackgroundExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 247
    .line 248
    new-instance v19, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 249
    .line 250
    new-instance v25, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 251
    .line 252
    invoke-direct/range {v25 .. v25}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 253
    .line 254
    .line 255
    new-instance v6, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;

    .line 256
    .line 257
    const-string v7, "hc-fg-"

    .line 258
    .line 259
    invoke-direct {v6, v7}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;-><init>(Ljava/lang/String;)V

    .line 260
    .line 261
    .line 262
    move-object/from16 v26, v6

    .line 263
    .line 264
    invoke-direct/range {v19 .. v26}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 265
    .line 266
    .line 267
    move-object/from16 v6, v19

    .line 268
    .line 269
    iput-object v6, v10, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mForegroundExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 270
    .line 271
    new-instance v19, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 272
    .line 273
    new-instance v25, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 274
    .line 275
    invoke-direct/range {v25 .. v25}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 276
    .line 277
    .line 278
    new-instance v6, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;

    .line 279
    .line 280
    const-string v7, "hc-ctrl-"

    .line 281
    .line 282
    invoke-direct {v6, v7}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;-><init>(Ljava/lang/String;)V

    .line 283
    .line 284
    .line 285
    const/16 v20, 0x2

    .line 286
    .line 287
    const/16 v21, 0x2

    .line 288
    .line 289
    move-object/from16 v26, v6

    .line 290
    .line 291
    invoke-direct/range {v19 .. v26}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 292
    .line 293
    .line 294
    move-object/from16 v6, v19

    .line 295
    .line 296
    iput-object v6, v10, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mControllerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 297
    .line 298
    new-instance v6, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 299
    .line 300
    new-instance v7, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;

    .line 301
    .line 302
    move-object/from16 v18, v9

    .line 303
    .line 304
    const-string v9, "hc-pt-"

    .line 305
    .line 306
    invoke-direct {v7, v9}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;-><init>(Ljava/lang/String;)V

    .line 307
    .line 308
    .line 309
    const/4 v9, 0x1

    .line 310
    invoke-direct {v6, v9, v7}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    .line 311
    .line 312
    .line 313
    iput-object v6, v10, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mPassiveTrackerExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 314
    .line 315
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 316
    .line 317
    .line 318
    iput-object v10, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 319
    .line 320
    new-instance v6, Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;

    .line 321
    .line 322
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 323
    .line 324
    .line 325
    new-instance v7, Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

    .line 326
    .line 327
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 328
    .line 329
    .line 330
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    .line 332
    .line 333
    iput-object v7, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationEntityHelper:Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

    .line 334
    .line 335
    new-instance v9, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;

    .line 336
    .line 337
    invoke-direct {v9}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;-><init>()V

    .line 338
    .line 339
    .line 340
    iput-object v1, v9, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mContext:Landroid/content/Context;

    .line 341
    .line 342
    iput-object v2, v9, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mResourcesContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 343
    .line 344
    move-object/from16 v20, v7

    .line 345
    .line 346
    const-string v7, "healthconnect-channel-group"

    .line 347
    .line 348
    iput-object v7, v9, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelGroupId:Ljava/lang/String;

    .line 349
    .line 350
    const-string v7, "health_connect_notification_channel_name"

    .line 351
    .line 352
    iput-object v7, v9, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelNameResource:Ljava/lang/String;

    .line 353
    .line 354
    const-string v7, "app_label"

    .line 355
    .line 356
    iput-object v7, v9, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelGroupNameResource:Ljava/lang/String;

    .line 357
    .line 358
    const-string v7, "healthconnect-channel"

    .line 359
    .line 360
    iput-object v7, v9, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelId:Ljava/lang/String;

    .line 361
    .line 362
    const/16 v7, 0x2695

    .line 363
    .line 364
    iput v7, v9, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mFixedNotificationId:I

    .line 365
    .line 366
    const-string v7, "HealthConnectTag"

    .line 367
    .line 368
    iput-object v7, v9, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mNotificationTag:Ljava/lang/String;

    .line 369
    .line 370
    const/4 v7, 0x1

    .line 371
    iput-boolean v7, v9, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mIsEnabled:Z

    .line 372
    .line 373
    invoke-virtual {v9}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->build()Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 374
    .line 375
    .line 376
    move-result-object v9

    .line 377
    iput-object v9, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportImportNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 378
    .line 379
    new-instance v7, Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 380
    .line 381
    move-object/from16 v21, v9

    .line 382
    .line 383
    new-instance v9, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 384
    .line 385
    invoke-direct {v9, v0}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;-><init>(Lcom/android/server/healthconnect/storage/HealthConnectContext;)V

    .line 386
    .line 387
    .line 388
    invoke-direct {v7, v9}, Lcom/android/server/healthconnect/storage/TransactionManager;-><init>(Lcom/android/server/healthconnect/storage/HealthConnectDatabase;)V

    .line 389
    .line 390
    .line 391
    iput-object v7, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 392
    .line 393
    new-instance v9, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 394
    .line 395
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 396
    .line 397
    .line 398
    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 399
    .line 400
    .line 401
    iput-object v0, v9, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 402
    .line 403
    iput-object v7, v9, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 404
    .line 405
    iput-object v3, v9, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 406
    .line 407
    iput-object v6, v9, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mDeviceDataSourceHelper:Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;

    .line 408
    .line 409
    move-object/from16 v22, v6

    .line 410
    .line 411
    iget-object v6, v3, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mExternalMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 412
    .line 413
    iput-object v6, v9, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 414
    .line 415
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 416
    .line 417
    .line 418
    iput-object v9, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 419
    .line 420
    new-instance v6, Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 421
    .line 422
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 423
    .line 424
    .line 425
    iput-object v6, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 426
    .line 427
    move-object/from16 v23, v12

    .line 428
    .line 429
    new-instance v12, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 430
    .line 431
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 432
    .line 433
    .line 434
    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 435
    .line 436
    .line 437
    iput-object v7, v12, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 438
    .line 439
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 440
    .line 441
    .line 442
    iput-object v12, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 443
    .line 444
    move-object/from16 v24, v13

    .line 445
    .line 446
    new-instance v13, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 447
    .line 448
    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    .line 449
    .line 450
    .line 451
    invoke-interface {v4, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 452
    .line 453
    .line 454
    iput-object v0, v13, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 455
    .line 456
    iput-object v9, v13, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 457
    .line 458
    iput-object v6, v13, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 459
    .line 460
    iput-object v7, v13, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 461
    .line 462
    iput-object v12, v13, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 463
    .line 464
    iput-object v5, v13, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 465
    .line 466
    iput-object v10, v13, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 467
    .line 468
    iput-object v8, v13, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mUserManager:Landroid/os/UserManager;

    .line 469
    .line 470
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 471
    .line 472
    .line 473
    iput-object v13, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 474
    .line 475
    move-object/from16 v25, v14

    .line 476
    .line 477
    new-instance v14, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

    .line 478
    .line 479
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    .line 480
    .line 481
    .line 482
    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 483
    .line 484
    .line 485
    iput-object v13, v14, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 486
    .line 487
    iput-object v7, v14, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 488
    .line 489
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 490
    .line 491
    .line 492
    iput-object v14, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

    .line 493
    .line 494
    move-object/from16 v26, v3

    .line 495
    .line 496
    new-instance v3, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 497
    .line 498
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 499
    .line 500
    .line 501
    iput-object v12, v3, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 502
    .line 503
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 504
    .line 505
    .line 506
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 507
    .line 508
    move-object/from16 v27, v10

    .line 509
    .line 510
    new-instance v10, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;

    .line 511
    .line 512
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 513
    .line 514
    .line 515
    move-object/from16 v28, v0

    .line 516
    .line 517
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 518
    .line 519
    .line 520
    move-result-object v0

    .line 521
    iput-object v0, v10, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mAppIcon:Ljava/util/Optional;

    .line 522
    .line 523
    iput-object v1, v10, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mContext:Landroid/content/Context;

    .line 524
    .line 525
    iput-object v2, v10, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 526
    .line 527
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 528
    .line 529
    .line 530
    iput-object v10, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportImportNotificationFactory:Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;

    .line 531
    .line 532
    new-instance v0, Lcom/android/server/healthconnect/exportimport/ExportManager;

    .line 533
    .line 534
    move-object/from16 v29, v2

    .line 535
    .line 536
    invoke-static {}, Ljava/time/Clock;->systemUTC()Ljava/time/Clock;

    .line 537
    .line 538
    .line 539
    move-result-object v2

    .line 540
    move-object/from16 v30, v8

    .line 541
    .line 542
    new-instance v8, Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;

    .line 543
    .line 544
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 545
    .line 546
    .line 547
    move-object/from16 v31, v9

    .line 548
    .line 549
    new-instance v9, Lcom/android/server/healthconnect/exportimport/Compressor;

    .line 550
    .line 551
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 552
    .line 553
    .line 554
    move-object/from16 v34, v5

    .line 555
    .line 556
    move-object/from16 v38, v6

    .line 557
    .line 558
    move-object/from16 v6, v16

    .line 559
    .line 560
    move-object/from16 v35, v18

    .line 561
    .line 562
    move-object/from16 v36, v20

    .line 563
    .line 564
    move-object/from16 v5, v21

    .line 565
    .line 566
    move-object/from16 v32, v28

    .line 567
    .line 568
    move-object/from16 v33, v29

    .line 569
    .line 570
    move-object/from16 v37, v31

    .line 571
    .line 572
    move-object/from16 v16, v14

    .line 573
    .line 574
    move-object v14, v4

    .line 575
    move-object v4, v7

    .line 576
    move-object/from16 v7, v17

    .line 577
    .line 578
    move-object/from16 v17, v13

    .line 579
    .line 580
    move-object/from16 v13, v27

    .line 581
    .line 582
    invoke-direct/range {v0 .. v10}, Lcom/android/server/healthconnect/exportimport/ExportManager;-><init>(Landroid/content/Context;Ljava/time/Clock;Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;Ljava/io/File;Lcom/android/server/healthconnect/exportimport/ExportImportLogger;Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;Lcom/android/server/healthconnect/exportimport/Compressor;Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;)V

    .line 583
    .line 584
    .line 585
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportManager:Lcom/android/server/healthconnect/exportimport/ExportManager;

    .line 586
    .line 587
    new-instance v0, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;

    .line 588
    .line 589
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 590
    .line 591
    .line 592
    new-instance v2, Ljava/lang/Object;

    .line 593
    .line 594
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 595
    .line 596
    .line 597
    iput-object v2, v0, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->mLock:Ljava/lang/Object;

    .line 598
    .line 599
    iput-object v11, v0, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->mUserHandle:Landroid/os/UserHandle;

    .line 600
    .line 601
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 602
    .line 603
    .line 604
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationBroadcastScheduler:Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;

    .line 605
    .line 606
    new-instance v2, Lcom/android/server/healthconnect/migration/MigrationUtils;

    .line 607
    .line 608
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 609
    .line 610
    .line 611
    new-instance v3, Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 612
    .line 613
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 614
    .line 615
    .line 616
    new-instance v5, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 617
    .line 618
    invoke-direct {v5}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    .line 619
    .line 620
    .line 621
    iput-object v5, v3, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mStateChangedListeners:Ljava/util/Set;

    .line 622
    .line 623
    new-instance v5, Ljava/lang/Object;

    .line 624
    .line 625
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 626
    .line 627
    .line 628
    iput-object v5, v3, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 629
    .line 630
    iput-object v11, v3, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 631
    .line 632
    iput-object v12, v3, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 633
    .line 634
    iput-object v0, v3, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mMigrationBroadcastScheduler:Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;

    .line 635
    .line 636
    iput-object v13, v3, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 637
    .line 638
    iput-object v2, v3, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mMigrationUtils:Lcom/android/server/healthconnect/migration/MigrationUtils;

    .line 639
    .line 640
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 641
    .line 642
    .line 643
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 644
    .line 645
    new-instance v9, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 646
    .line 647
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 648
    .line 649
    .line 650
    invoke-interface {v14, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 651
    .line 652
    .line 653
    iput-object v4, v9, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 654
    .line 655
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 656
    .line 657
    .line 658
    iput-object v9, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 659
    .line 660
    new-instance v0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;

    .line 661
    .line 662
    const-class v2, Landroid/app/AppOpsManager;

    .line 663
    .line 664
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 665
    .line 666
    .line 667
    move-result-object v2

    .line 668
    check-cast v2, Landroid/app/AppOpsManager;

    .line 669
    .line 670
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 671
    .line 672
    .line 673
    move-result-object v5

    .line 674
    invoke-static {v1}, Landroid/health/connect/HealthConnectManager;->getHealthPermissions(Landroid/content/Context;)Ljava/util/Set;

    .line 675
    .line 676
    .line 677
    move-result-object v7

    .line 678
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 679
    .line 680
    .line 681
    iput-object v2, v0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 682
    .line 683
    iput-object v5, v0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 684
    .line 685
    invoke-interface {v7}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 686
    .line 687
    .line 688
    move-result-object v2

    .line 689
    new-instance v5, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper$$ExternalSyntheticLambda2;

    .line 690
    .line 691
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 692
    .line 693
    .line 694
    invoke-interface {v2, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 695
    .line 696
    .line 697
    move-result-object v2

    .line 698
    new-instance v5, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper$$ExternalSyntheticLambda3;

    .line 699
    .line 700
    const/4 v7, 0x0

    .line 701
    invoke-direct {v5, v7}, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 702
    .line 703
    .line 704
    invoke-interface {v2, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 705
    .line 706
    .line 707
    move-result-object v2

    .line 708
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 709
    .line 710
    .line 711
    move-result-object v5

    .line 712
    invoke-interface {v2, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 713
    .line 714
    .line 715
    move-result-object v2

    .line 716
    check-cast v2, Ljava/util/Set;

    .line 717
    .line 718
    iput-object v2, v0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->mGranularHealthAppOps:Ljava/util/Set;

    .line 719
    .line 720
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 721
    .line 722
    .line 723
    new-instance v2, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 724
    .line 725
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 726
    .line 727
    .line 728
    invoke-interface {v14, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 729
    .line 730
    .line 731
    iput-object v4, v2, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 732
    .line 733
    move-object/from16 v5, v37

    .line 734
    .line 735
    iput-object v5, v2, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 736
    .line 737
    iput-object v0, v2, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->mAppOpLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;

    .line 738
    .line 739
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 740
    .line 741
    .line 742
    iput-object v2, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 743
    .line 744
    new-instance v0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;

    .line 745
    .line 746
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 747
    .line 748
    .line 749
    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 750
    .line 751
    .line 752
    iput-object v5, v0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 753
    .line 754
    iput-object v4, v0, Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 755
    .line 756
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 757
    .line 758
    .line 759
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mReadAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;

    .line 760
    .line 761
    new-instance v7, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    .line 762
    .line 763
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 764
    .line 765
    .line 766
    invoke-interface {v14, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 767
    .line 768
    .line 769
    iput-object v4, v7, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 770
    .line 771
    move-object/from16 v8, v26

    .line 772
    .line 773
    iput-object v8, v7, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 774
    .line 775
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 776
    .line 777
    .line 778
    iput-object v7, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    .line 779
    .line 780
    new-instance v10, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    .line 781
    .line 782
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 783
    .line 784
    .line 785
    invoke-interface {v14, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 786
    .line 787
    .line 788
    iput-object v4, v10, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 789
    .line 790
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 791
    .line 792
    .line 793
    iput-object v10, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    .line 794
    .line 795
    move-object/from16 v18, v10

    .line 796
    .line 797
    new-instance v10, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

    .line 798
    .line 799
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 800
    .line 801
    .line 802
    invoke-interface {v14, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 803
    .line 804
    .line 805
    iput-object v4, v10, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 806
    .line 807
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 808
    .line 809
    .line 810
    iput-object v10, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

    .line 811
    .line 812
    move-object/from16 v19, v10

    .line 813
    .line 814
    new-instance v10, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

    .line 815
    .line 816
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 817
    .line 818
    .line 819
    move-object/from16 v20, v12

    .line 820
    .line 821
    new-instance v12, Ljava/lang/Object;

    .line 822
    .line 823
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 824
    .line 825
    .line 826
    iput-object v12, v10, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mLock:Ljava/lang/Object;

    .line 827
    .line 828
    move-object/from16 v21, v14

    .line 829
    .line 830
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 831
    .line 832
    .line 833
    move-result-object v14

    .line 834
    iput-object v14, v10, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 835
    .line 836
    monitor-enter v12

    .line 837
    :try_start_344
    new-instance v14, Ljava/util/HashMap;

    .line 838
    .line 839
    invoke-direct {v14}, Ljava/util/HashMap;-><init>()V

    .line 840
    .line 841
    .line 842
    iput-object v14, v10, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mUserToHealthPackageNamesMap:Ljava/util/Map;

    .line 843
    .line 844
    monitor-exit v12

    .line 845
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V
    :try_end_34f
    .catchall {:try_start_344 .. :try_end_34f} :catchall_795

    .line 846
    .line 847
    .line 848
    iput-object v10, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPermissionIntentAppsTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

    .line 849
    .line 850
    new-instance v12, Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;

    .line 851
    .line 852
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 853
    .line 854
    .line 855
    new-instance v14, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;

    .line 856
    .line 857
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    .line 858
    .line 859
    .line 860
    iput-object v6, v14, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 861
    .line 862
    iput-object v12, v14, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->mGrantTimeXmlHelper:Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;

    .line 863
    .line 864
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 865
    .line 866
    .line 867
    move-object/from16 v26, v6

    .line 868
    .line 869
    new-instance v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 870
    .line 871
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 872
    .line 873
    .line 874
    move-object/from16 v27, v12

    .line 875
    .line 876
    new-instance v12, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 877
    .line 878
    invoke-direct {v12}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    .line 879
    .line 880
    .line 881
    iput-object v12, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 882
    .line 883
    new-instance v12, Landroid/util/ArraySet;

    .line 884
    .line 885
    invoke-direct {v12}, Landroid/util/ArraySet;-><init>()V

    .line 886
    .line 887
    .line 888
    iput-object v12, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mRestoredAndValidatedUsers:Ljava/util/Set;

    .line 889
    .line 890
    iput-object v1, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 891
    .line 892
    iput-object v10, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

    .line 893
    .line 894
    iput-object v14, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mDatastore:Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;

    .line 895
    .line 896
    move-object/from16 v12, v38

    .line 897
    .line 898
    iput-object v12, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 899
    .line 900
    move-object/from16 v14, v17

    .line 901
    .line 902
    iput-object v14, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 903
    .line 904
    iput-object v3, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 905
    .line 906
    new-instance v12, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;

    .line 907
    .line 908
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 909
    .line 910
    .line 911
    iput-object v6, v12, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->this$0:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 912
    .line 913
    move-object/from16 v17, v3

    .line 914
    .line 915
    new-instance v3, Landroid/util/ArrayMap;

    .line 916
    .line 917
    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    .line 918
    .line 919
    .line 920
    iput-object v3, v12, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 921
    .line 922
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 923
    .line 924
    .line 925
    iput-object v12, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUidToGrantTimeCache:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;

    .line 926
    .line 927
    const-class v3, Landroid/os/UserManager;

    .line 928
    .line 929
    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 930
    .line 931
    .line 932
    move-result-object v3

    .line 933
    check-cast v3, Landroid/os/UserManager;

    .line 934
    .line 935
    iput-object v3, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUserManager:Landroid/os/UserManager;

    .line 936
    .line 937
    iput-object v13, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 938
    .line 939
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 940
    .line 941
    .line 942
    iput-object v6, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 943
    .line 944
    new-instance v3, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 945
    .line 946
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 947
    .line 948
    .line 949
    move-result-object v12

    .line 950
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 951
    .line 952
    .line 953
    iput-object v1, v3, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 954
    .line 955
    iput-object v12, v3, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 956
    .line 957
    iput-object v10, v3, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPermissionIntentAppsTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

    .line 958
    .line 959
    iput-object v6, v3, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 960
    .line 961
    iput-object v14, v3, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 962
    .line 963
    iput-object v5, v3, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 964
    .line 965
    move-object/from16 v12, v34

    .line 966
    .line 967
    iput-object v12, v3, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 968
    .line 969
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 970
    .line 971
    .line 972
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 973
    .line 974
    move-object/from16 v28, v3

    .line 975
    .line 976
    new-instance v3, Lcom/android/server/healthconnect/migration/MigrationCleaner;

    .line 977
    .line 978
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 979
    .line 980
    .line 981
    move-object/from16 v29, v6

    .line 982
    .line 983
    move-object/from16 v6, v36

    .line 984
    .line 985
    iput-object v6, v3, Lcom/android/server/healthconnect/migration/MigrationCleaner;->mMigrationEntityHelper:Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

    .line 986
    .line 987
    iput-object v4, v3, Lcom/android/server/healthconnect/migration/MigrationCleaner;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 988
    .line 989
    move-object/from16 v6, v16

    .line 990
    .line 991
    iput-object v6, v3, Lcom/android/server/healthconnect/migration/MigrationCleaner;->mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

    .line 992
    .line 993
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 994
    .line 995
    .line 996
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationCleaner:Lcom/android/server/healthconnect/migration/MigrationCleaner;

    .line 997
    .line 998
    new-instance v6, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 999
    .line 1000
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 1001
    .line 1002
    .line 1003
    iput-object v4, v6, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1004
    .line 1005
    iput-object v9, v6, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 1006
    .line 1007
    iput-object v5, v6, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1008
    .line 1009
    iput-object v2, v6, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 1010
    .line 1011
    iput-object v7, v6, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    .line 1012
    .line 1013
    iput-object v13, v6, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 1014
    .line 1015
    iput-object v8, v6, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 1016
    .line 1017
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1018
    .line 1019
    .line 1020
    iput-object v6, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 1021
    .line 1022
    new-instance v3, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 1023
    .line 1024
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 1025
    .line 1026
    .line 1027
    iput-object v9, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 1028
    .line 1029
    iput-object v5, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1030
    .line 1031
    iput-object v2, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 1032
    .line 1033
    iput-object v0, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mReadAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;

    .line 1034
    .line 1035
    iput-object v8, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 1036
    .line 1037
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1038
    .line 1039
    .line 1040
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 1041
    .line 1042
    move-object/from16 v16, v3

    .line 1043
    .line 1044
    new-instance v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 1045
    .line 1046
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 1047
    .line 1048
    .line 1049
    iput-object v4, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1050
    .line 1051
    iput-object v5, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1052
    .line 1053
    iput-object v2, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 1054
    .line 1055
    iput-object v7, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    .line 1056
    .line 1057
    iput-object v13, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 1058
    .line 1059
    iget-object v7, v8, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mExternalMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 1060
    .line 1061
    iput-object v7, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 1062
    .line 1063
    iput-object v8, v3, Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 1064
    .line 1065
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1066
    .line 1067
    .line 1068
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 1069
    .line 1070
    new-instance v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;

    .line 1071
    .line 1072
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 1073
    .line 1074
    .line 1075
    iput-object v4, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1076
    .line 1077
    iput-object v5, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1078
    .line 1079
    iput-object v14, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 1080
    .line 1081
    iput-object v2, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 1082
    .line 1083
    iput-object v0, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mReadAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;

    .line 1084
    .line 1085
    iput-object v8, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 1086
    .line 1087
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->getInstance()Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    .line 1088
    .line 1089
    .line 1090
    move-result-object v0

    .line 1091
    iput-object v0, v7, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->mAggregationTypeIdMapper:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    .line 1092
    .line 1093
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1094
    .line 1095
    .line 1096
    iput-object v7, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFitnessRecordAggregateHelper:Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;

    .line 1097
    .line 1098
    new-instance v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 1099
    .line 1100
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1101
    .line 1102
    .line 1103
    iput-object v4, v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1104
    .line 1105
    iput-object v5, v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1106
    .line 1107
    move-object/from16 v7, v35

    .line 1108
    .line 1109
    iput-object v7, v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 1110
    .line 1111
    iput-object v2, v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 1112
    .line 1113
    move-object/from16 v31, v3

    .line 1114
    .line 1115
    new-instance v3, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;

    .line 1116
    .line 1117
    invoke-direct {v3, v4, v5, v0}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;-><init>(Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;)V

    .line 1118
    .line 1119
    .line 1120
    iput-object v3, v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mMedicalChangeLogsHelper:Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;

    .line 1121
    .line 1122
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1123
    .line 1124
    .line 1125
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 1126
    .line 1127
    new-instance v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 1128
    .line 1129
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 1130
    .line 1131
    .line 1132
    iput-object v4, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1133
    .line 1134
    iput-object v5, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1135
    .line 1136
    iput-object v0, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 1137
    .line 1138
    iput-object v7, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 1139
    .line 1140
    iput-object v2, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 1141
    .line 1142
    new-instance v7, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;

    .line 1143
    .line 1144
    invoke-direct {v7, v4, v5, v0}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;-><init>(Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;)V

    .line 1145
    .line 1146
    .line 1147
    iput-object v7, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mMedicalChangeLogsHelper:Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;

    .line 1148
    .line 1149
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1150
    .line 1151
    .line 1152
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 1153
    .line 1154
    new-instance v0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;

    .line 1155
    .line 1156
    new-instance v3, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;

    .line 1157
    .line 1158
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 1159
    .line 1160
    .line 1161
    iput-object v1, v3, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;->mContext:Landroid/content/Context;

    .line 1162
    .line 1163
    new-instance v7, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;

    .line 1164
    .line 1165
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 1166
    .line 1167
    .line 1168
    iput-object v1, v7, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mContext:Landroid/content/Context;

    .line 1169
    .line 1170
    move-object/from16 v34, v2

    .line 1171
    .line 1172
    move-object/from16 v2, v33

    .line 1173
    .line 1174
    iput-object v2, v7, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 1175
    .line 1176
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1177
    .line 1178
    .line 1179
    iput-object v7, v3, Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;->mNotificationFactory:Lcom/android/server/healthconnect/migration/notification/MigrationNotificationFactory;

    .line 1180
    .line 1181
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1182
    .line 1183
    .line 1184
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1185
    .line 1186
    .line 1187
    iput-object v1, v0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mContext:Landroid/content/Context;

    .line 1188
    .line 1189
    iput-object v11, v0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 1190
    .line 1191
    iput-object v3, v0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mMigrationNotificationSender:Lcom/android/server/healthconnect/migration/notification/MigrationNotificationSender;

    .line 1192
    .line 1193
    move-object/from16 v3, v17

    .line 1194
    .line 1195
    iput-object v3, v0, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 1196
    .line 1197
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1198
    .line 1199
    .line 1200
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationUiStateManager:Lcom/android/server/healthconnect/migration/MigrationUiStateManager;

    .line 1201
    .line 1202
    new-instance v0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 1203
    .line 1204
    move-object/from16 v17, v14

    .line 1205
    .line 1206
    new-instance v14, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;

    .line 1207
    .line 1208
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    .line 1209
    .line 1210
    .line 1211
    move-object/from16 v43, v2

    .line 1212
    .line 1213
    move-object/from16 v45, v8

    .line 1214
    .line 1215
    move-object/from16 v51, v10

    .line 1216
    .line 1217
    move-object/from16 v39, v11

    .line 1218
    .line 1219
    move-object/from16 v46, v12

    .line 1220
    .line 1221
    move-object v11, v13

    .line 1222
    move-object/from16 v7, v16

    .line 1223
    .line 1224
    move-object/from16 v10, v17

    .line 1225
    .line 1226
    move-object/from16 v49, v18

    .line 1227
    .line 1228
    move-object/from16 v50, v19

    .line 1229
    .line 1230
    move-object/from16 v44, v21

    .line 1231
    .line 1232
    move-object/from16 v40, v23

    .line 1233
    .line 1234
    move-object/from16 v41, v24

    .line 1235
    .line 1236
    move-object/from16 v42, v25

    .line 1237
    .line 1238
    move-object/from16 v12, v26

    .line 1239
    .line 1240
    move-object/from16 v13, v27

    .line 1241
    .line 1242
    move-object/from16 v52, v28

    .line 1243
    .line 1244
    move-object/from16 v2, v29

    .line 1245
    .line 1246
    move-object/from16 v53, v31

    .line 1247
    .line 1248
    move-object/from16 v48, v34

    .line 1249
    .line 1250
    move-object/from16 v47, v38

    .line 1251
    .line 1252
    move-object v8, v1

    .line 1253
    move-object v1, v5

    .line 1254
    move-object v5, v4

    .line 1255
    move-object/from16 v4, v20

    .line 1256
    .line 1257
    invoke-direct/range {v0 .. v14}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;-><init>(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;Lcom/android/server/healthconnect/migration/MigrationStateManager;Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;Landroid/content/Context;Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Lcom/android/server/healthconnect/HealthConnectThreadScheduler;Ljava/io/File;Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;)V

    .line 1258
    .line 1259
    .line 1260
    move-object v3, v0

    .line 1261
    move-object v12, v1

    .line 1262
    move-object v14, v2

    .line 1263
    move-object v0, v6

    .line 1264
    move-object v1, v8

    .line 1265
    move-object v13, v9

    .line 1266
    move-object v2, v11

    .line 1267
    move-object v11, v5

    .line 1268
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 1269
    .line 1270
    new-instance v3, Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 1271
    .line 1272
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 1273
    .line 1274
    .line 1275
    iput-object v4, v3, Lcom/android/server/healthconnect/common/preferences/PreferencesManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 1276
    .line 1277
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1278
    .line 1279
    .line 1280
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 1281
    .line 1282
    const-class v3, Lcom/android/server/appop/AppOpsManagerLocal;

    .line 1283
    .line 1284
    invoke-static {v3}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    .line 1285
    .line 1286
    .line 1287
    move-result-object v3

    .line 1288
    check-cast v3, Lcom/android/server/appop/AppOpsManagerLocal;

    .line 1289
    .line 1290
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 1291
    .line 1292
    new-instance v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 1293
    .line 1294
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 1295
    .line 1296
    .line 1297
    new-instance v5, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 1298
    .line 1299
    const/4 v6, 0x1

    .line 1300
    invoke-direct {v5, v6}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>(Z)V

    .line 1301
    .line 1302
    .line 1303
    iput-object v5, v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 1304
    .line 1305
    new-instance v5, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 1306
    .line 1307
    invoke-direct {v5}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    .line 1308
    .line 1309
    .line 1310
    iput-object v5, v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStateChangedListeners:Ljava/util/Set;

    .line 1311
    .line 1312
    iput-object v1, v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mContext:Landroid/content/Context;

    .line 1313
    .line 1314
    iput-object v4, v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 1315
    .line 1316
    move-object/from16 v5, v52

    .line 1317
    .line 1318
    iput-object v5, v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 1319
    .line 1320
    move-object/from16 v7, v47

    .line 1321
    .line 1322
    iput-object v7, v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 1323
    .line 1324
    iput-object v12, v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1325
    .line 1326
    move-object/from16 v8, v48

    .line 1327
    .line 1328
    iput-object v8, v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 1329
    .line 1330
    move-object/from16 v8, v39

    .line 1331
    .line 1332
    iput-object v8, v3, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 1333
    .line 1334
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1335
    .line 1336
    .line 1337
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mOnboardingStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 1338
    .line 1339
    new-instance v3, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;

    .line 1340
    .line 1341
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 1342
    .line 1343
    .line 1344
    new-instance v9, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 1345
    .line 1346
    invoke-direct {v9, v6}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>(Z)V

    .line 1347
    .line 1348
    .line 1349
    iput-object v9, v3, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 1350
    .line 1351
    iput-object v4, v3, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 1352
    .line 1353
    iput-object v8, v3, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 1354
    .line 1355
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1356
    .line 1357
    .line 1358
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mOnboardingNotificationStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;

    .line 1359
    .line 1360
    new-instance v9, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;

    .line 1361
    .line 1362
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 1363
    .line 1364
    .line 1365
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 1366
    .line 1367
    .line 1368
    move-result-object v10

    .line 1369
    iput-object v10, v9, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mAppIcon:Ljava/util/Optional;

    .line 1370
    .line 1371
    iput-object v1, v9, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mContext:Landroid/content/Context;

    .line 1372
    .line 1373
    move-object/from16 v10, v43

    .line 1374
    .line 1375
    iput-object v10, v9, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 1376
    .line 1377
    new-instance v6, Lcom/android/server/healthconnect/notifications/NotificationUtils;

    .line 1378
    .line 1379
    move-object/from16 v27, v2

    .line 1380
    .line 1381
    const-string v2, "healthconnect-channel"

    .line 1382
    .line 1383
    invoke-direct {v6, v1}, Lcom/android/server/healthconnect/notifications/NotificationUtils;-><init>(Landroid/content/Context;)V

    .line 1384
    .line 1385
    .line 1386
    iput-object v6, v9, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mNotificationUtils:Lcom/android/server/healthconnect/notifications/NotificationUtils;

    .line 1387
    .line 1388
    iput-object v3, v9, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mNotificationStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;

    .line 1389
    .line 1390
    move-object/from16 v3, v42

    .line 1391
    .line 1392
    iput-object v3, v9, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mNotificationStatsLogger:Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;

    .line 1393
    .line 1394
    new-instance v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;

    .line 1395
    .line 1396
    invoke-direct {v3}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;-><init>()V

    .line 1397
    .line 1398
    .line 1399
    iput-object v1, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mContext:Landroid/content/Context;

    .line 1400
    .line 1401
    iput-object v10, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mResourcesContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 1402
    .line 1403
    const-string v6, "healthconnect-channel-group"

    .line 1404
    .line 1405
    iput-object v6, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelGroupId:Ljava/lang/String;

    .line 1406
    .line 1407
    const-string v6, "health_connect_notification_channel_name"

    .line 1408
    .line 1409
    iput-object v6, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelNameResource:Ljava/lang/String;

    .line 1410
    .line 1411
    const-string v6, "app_label"

    .line 1412
    .line 1413
    iput-object v6, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelGroupNameResource:Ljava/lang/String;

    .line 1414
    .line 1415
    iput-object v2, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelId:Ljava/lang/String;

    .line 1416
    .line 1417
    const/16 v2, 0x2696

    .line 1418
    .line 1419
    iput v2, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mFixedNotificationId:I

    .line 1420
    .line 1421
    const-string v2, "HcOnboardingTag"

    .line 1422
    .line 1423
    iput-object v2, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mNotificationTag:Ljava/lang/String;

    .line 1424
    .line 1425
    const/4 v6, 0x1

    .line 1426
    iput-boolean v6, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mIsEnabled:Z

    .line 1427
    .line 1428
    invoke-virtual {v3}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->build()Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 1429
    .line 1430
    .line 1431
    move-result-object v2

    .line 1432
    iput-object v2, v9, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;->mHealthConnectNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 1433
    .line 1434
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1435
    .line 1436
    .line 1437
    iput-object v9, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mOnboardingNotificationSender:Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;

    .line 1438
    .line 1439
    new-instance v9, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;

    .line 1440
    .line 1441
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 1442
    .line 1443
    .line 1444
    new-instance v2, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 1445
    .line 1446
    invoke-direct {v2, v6}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>(Z)V

    .line 1447
    .line 1448
    .line 1449
    iput-object v2, v9, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 1450
    .line 1451
    iput-object v4, v9, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 1452
    .line 1453
    iput-object v8, v9, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 1454
    .line 1455
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1456
    .line 1457
    .line 1458
    new-instance v2, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;

    .line 1459
    .line 1460
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 1461
    .line 1462
    .line 1463
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 1464
    .line 1465
    .line 1466
    move-result-object v3

    .line 1467
    iput-object v3, v2, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mAppIcon:Ljava/util/Optional;

    .line 1468
    .line 1469
    iput-object v1, v2, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mContext:Landroid/content/Context;

    .line 1470
    .line 1471
    iput-object v10, v2, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mResContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 1472
    .line 1473
    new-instance v3, Lcom/android/server/healthconnect/notifications/NotificationUtils;

    .line 1474
    .line 1475
    const-string v6, "healthconnect-channel"

    .line 1476
    .line 1477
    invoke-direct {v3, v1}, Lcom/android/server/healthconnect/notifications/NotificationUtils;-><init>(Landroid/content/Context;)V

    .line 1478
    .line 1479
    .line 1480
    iput-object v3, v2, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mNotificationUtils:Lcom/android/server/healthconnect/notifications/NotificationUtils;

    .line 1481
    .line 1482
    iput-object v9, v2, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mNotificationStateManager:Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;

    .line 1483
    .line 1484
    new-instance v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;

    .line 1485
    .line 1486
    invoke-direct {v3}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;-><init>()V

    .line 1487
    .line 1488
    .line 1489
    iput-object v1, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mContext:Landroid/content/Context;

    .line 1490
    .line 1491
    iput-object v10, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mResourcesContext:Lcom/android/server/healthconnect/migration/notification/HealthConnectResourcesContext;

    .line 1492
    .line 1493
    const-string v10, "healthconnect-channel-group"

    .line 1494
    .line 1495
    iput-object v10, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelGroupId:Ljava/lang/String;

    .line 1496
    .line 1497
    const-string v10, "health_connect_notification_channel_name"

    .line 1498
    .line 1499
    iput-object v10, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelNameResource:Ljava/lang/String;

    .line 1500
    .line 1501
    const-string v10, "app_label"

    .line 1502
    .line 1503
    iput-object v10, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelGroupNameResource:Ljava/lang/String;

    .line 1504
    .line 1505
    iput-object v6, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mChannelId:Ljava/lang/String;

    .line 1506
    .line 1507
    const/16 v6, 0x1021

    .line 1508
    .line 1509
    iput v6, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mFixedNotificationId:I

    .line 1510
    .line 1511
    const-string v6, "HcNativeStepsNotificationTag"

    .line 1512
    .line 1513
    iput-object v6, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mNotificationTag:Ljava/lang/String;

    .line 1514
    .line 1515
    const/4 v6, 0x1

    .line 1516
    iput-boolean v6, v3, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->mIsEnabled:Z

    .line 1517
    .line 1518
    invoke-virtual {v3}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender$Builder;->build()Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 1519
    .line 1520
    .line 1521
    move-result-object v3

    .line 1522
    iput-object v3, v2, Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;->mHealthConnectNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 1523
    .line 1524
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1525
    .line 1526
    .line 1527
    new-instance v3, Lcom/android/server/healthconnect/device/DeviceRecordHelper;

    .line 1528
    .line 1529
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 1530
    .line 1531
    .line 1532
    iput-object v0, v3, Lcom/android/server/healthconnect/device/DeviceRecordHelper;->mUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 1533
    .line 1534
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1535
    .line 1536
    .line 1537
    move-object v10, v0

    .line 1538
    new-instance v0, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 1539
    .line 1540
    move-object/from16 v38, v7

    .line 1541
    .line 1542
    move-object/from16 v54, v10

    .line 1543
    .line 1544
    move-object/from16 v18, v13

    .line 1545
    .line 1546
    move-object/from16 v55, v16

    .line 1547
    .line 1548
    move-object/from16 v6, v30

    .line 1549
    .line 1550
    move-object v10, v2

    .line 1551
    move-object v7, v4

    .line 1552
    move-object v13, v5

    .line 1553
    move-object/from16 v5, v17

    .line 1554
    .line 1555
    move-object/from16 v4, v22

    .line 1556
    .line 1557
    move-object/from16 v2, v27

    .line 1558
    .line 1559
    invoke-direct/range {v0 .. v10}, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;-><init>(Landroid/content/Context;Lcom/android/server/healthconnect/HealthConnectThreadScheduler;Lcom/android/server/healthconnect/device/DeviceRecordHelper;Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Landroid/os/UserManager;Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;Landroid/os/UserHandle;Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationStateManager;Lcom/android/server/healthconnect/device/notification/NativeStepsNotificationSender;)V

    .line 1560
    .line 1561
    .line 1562
    move-object v4, v7

    .line 1563
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 1564
    .line 1565
    new-instance v3, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;

    .line 1566
    .line 1567
    invoke-direct {v3}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 1568
    .line 1569
    .line 1570
    move-object/from16 v6, v51

    .line 1571
    .line 1572
    iput-object v6, v3, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mPermissionIntentTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

    .line 1573
    .line 1574
    iput-object v14, v3, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 1575
    .line 1576
    iput-object v0, v3, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 1577
    .line 1578
    iput-object v13, v3, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 1579
    .line 1580
    iput-object v8, v3, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 1581
    .line 1582
    iput-object v5, v3, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 1583
    .line 1584
    iput-object v2, v3, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 1585
    .line 1586
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1587
    .line 1588
    .line 1589
    iput-object v3, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPermissionPackageChangesOrchestrator:Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;

    .line 1590
    .line 1591
    new-instance v0, Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;

    .line 1592
    .line 1593
    invoke-static {}, Ljava/time/Clock;->systemUTC()Ljava/time/Clock;

    .line 1594
    .line 1595
    .line 1596
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1597
    .line 1598
    .line 1599
    iput-object v11, v0, Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1600
    .line 1601
    new-instance v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;

    .line 1602
    .line 1603
    invoke-direct {v2, v5, v4, v12}, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;-><init>(Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;)V

    .line 1604
    .line 1605
    .line 1606
    iput-object v2, v0, Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;->mCloudBackupSettingsHelper:Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;

    .line 1607
    .line 1608
    new-instance v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;

    .line 1609
    .line 1610
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 1611
    .line 1612
    .line 1613
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;

    .line 1614
    .line 1615
    invoke-direct {v3}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;-><init>()V

    .line 1616
    .line 1617
    .line 1618
    iput-object v3, v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mRecordProtoConverter:Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;

    .line 1619
    .line 1620
    iput-object v11, v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1621
    .line 1622
    move-object/from16 v7, v55

    .line 1623
    .line 1624
    iput-object v7, v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 1625
    .line 1626
    iput-object v12, v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1627
    .line 1628
    move-object/from16 v3, v46

    .line 1629
    .line 1630
    iput-object v3, v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 1631
    .line 1632
    move-object/from16 v8, v45

    .line 1633
    .line 1634
    iput-object v8, v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 1635
    .line 1636
    move-object/from16 v6, v49

    .line 1637
    .line 1638
    iput-object v6, v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    .line 1639
    .line 1640
    move-object/from16 v6, v50

    .line 1641
    .line 1642
    iput-object v6, v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

    .line 1643
    .line 1644
    sget-object v6, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->RECORD_TYPE_MIGRATION_ORDERING_OVERRIDES:Ljava/util/List;

    .line 1645
    .line 1646
    invoke-interface {v6}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 1647
    .line 1648
    .line 1649
    move-result-object v6

    .line 1650
    new-instance v8, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda0;

    .line 1651
    .line 1652
    const/4 v9, 0x1

    .line 1653
    invoke-direct {v8, v9}, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 1654
    .line 1655
    .line 1656
    invoke-interface {v6, v8}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1657
    .line 1658
    .line 1659
    move-result-object v6

    .line 1660
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 1661
    .line 1662
    .line 1663
    move-result-object v8

    .line 1664
    invoke-interface {v8}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 1665
    .line 1666
    .line 1667
    move-result-object v8

    .line 1668
    invoke-interface {v8}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 1669
    .line 1670
    .line 1671
    move-result-object v8

    .line 1672
    invoke-static {v6, v8}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    .line 1673
    .line 1674
    .line 1675
    move-result-object v6

    .line 1676
    invoke-interface {v6}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    .line 1677
    .line 1678
    .line 1679
    move-result-object v6

    .line 1680
    invoke-interface {v6}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 1681
    .line 1682
    .line 1683
    move-result-object v6

    .line 1684
    iput-object v6, v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;->mRecordTypes:Ljava/util/List;

    .line 1685
    .line 1686
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1687
    .line 1688
    .line 1689
    iput-object v2, v0, Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;->mDatabaseHelper:Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper;

    .line 1690
    .line 1691
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1692
    .line 1693
    .line 1694
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mCloudBackupManager:Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;

    .line 1695
    .line 1696
    new-instance v0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    .line 1697
    .line 1698
    invoke-static {}, Ljava/time/Clock;->systemUTC()Ljava/time/Clock;

    .line 1699
    .line 1700
    .line 1701
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1702
    .line 1703
    .line 1704
    new-instance v2, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;

    .line 1705
    .line 1706
    invoke-direct {v2}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;-><init>()V

    .line 1707
    .line 1708
    .line 1709
    iput-object v2, v0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mRecordProtoConverter:Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;

    .line 1710
    .line 1711
    iput-object v11, v0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1712
    .line 1713
    move-object/from16 v6, v54

    .line 1714
    .line 1715
    iput-object v6, v0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 1716
    .line 1717
    iput-object v7, v0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 1718
    .line 1719
    iput-object v12, v0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1720
    .line 1721
    new-instance v2, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;

    .line 1722
    .line 1723
    invoke-direct {v2, v5, v4, v12}, Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;-><init>(Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;)V

    .line 1724
    .line 1725
    .line 1726
    iput-object v2, v0, Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;->mCloudBackupSettingsHelper:Lcom/android/server/healthconnect/backuprestore/CloudBackupSettingsHelper;

    .line 1727
    .line 1728
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1729
    .line 1730
    .line 1731
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mCloudRestoreManager:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    .line 1732
    .line 1733
    new-instance v0, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;

    .line 1734
    .line 1735
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1736
    .line 1737
    .line 1738
    iput-object v11, v0, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1739
    .line 1740
    iput-object v12, v0, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1741
    .line 1742
    move-object/from16 v2, v40

    .line 1743
    .line 1744
    iput-object v2, v0, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;->mClock:Ljava/time/Clock;

    .line 1745
    .line 1746
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1747
    .line 1748
    .line 1749
    new-instance v5, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;

    .line 1750
    .line 1751
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 1752
    .line 1753
    .line 1754
    move-object/from16 v8, v41

    .line 1755
    .line 1756
    iput-object v8, v5, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 1757
    .line 1758
    iput-object v0, v5, Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;->mLatencyMetricsCollector:Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsCollector;

    .line 1759
    .line 1760
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1761
    .line 1762
    .line 1763
    iput-object v5, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mLatencyMetricsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;

    .line 1764
    .line 1765
    new-instance v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

    .line 1766
    .line 1767
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1768
    .line 1769
    .line 1770
    new-instance v5, Ljava/util/ArrayList;

    .line 1771
    .line 1772
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1773
    .line 1774
    .line 1775
    iput-object v5, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mActiveStats:Ljava/util/List;

    .line 1776
    .line 1777
    new-instance v5, Ljava/util/ArrayList;

    .line 1778
    .line 1779
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1780
    .line 1781
    .line 1782
    iput-object v5, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mPassiveStats:Ljava/util/List;

    .line 1783
    .line 1784
    new-instance v5, Ljava/util/HashMap;

    .line 1785
    .line 1786
    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 1787
    .line 1788
    .line 1789
    iput-object v5, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mAppToSessionTimeMap:Ljava/util/Map;

    .line 1790
    .line 1791
    iput-object v11, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1792
    .line 1793
    iput-object v12, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1794
    .line 1795
    iput-object v2, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mClock:Ljava/time/Clock;

    .line 1796
    .line 1797
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1798
    .line 1799
    .line 1800
    new-instance v2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;

    .line 1801
    .line 1802
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 1803
    .line 1804
    .line 1805
    iput-object v8, v2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;->mHealthFitnessStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 1806
    .line 1807
    iput-object v0, v2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;->mDataGranularityStatsCollector:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

    .line 1808
    .line 1809
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1810
    .line 1811
    .line 1812
    iput-object v2, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDataGranularityStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;

    .line 1813
    .line 1814
    new-instance v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;

    .line 1815
    .line 1816
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1817
    .line 1818
    .line 1819
    iput-object v4, v0, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 1820
    .line 1821
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1822
    .line 1823
    .line 1824
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMatchmakingDenialStateManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;

    .line 1825
    .line 1826
    new-instance v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 1827
    .line 1828
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 1829
    .line 1830
    .line 1831
    move-object/from16 v5, v32

    .line 1832
    .line 1833
    iput-object v5, v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 1834
    .line 1835
    iput-object v13, v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 1836
    .line 1837
    move-object/from16 v8, v38

    .line 1838
    .line 1839
    iput-object v8, v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 1840
    .line 1841
    iput-object v3, v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 1842
    .line 1843
    iput-object v0, v2, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->mMatchmakingDenialStateManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;

    .line 1844
    .line 1845
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1846
    .line 1847
    .line 1848
    iput-object v2, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMatchmakingManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 1849
    .line 1850
    new-instance v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 1851
    .line 1852
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1853
    .line 1854
    .line 1855
    move-object/from16 v14, v44

    .line 1856
    .line 1857
    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1858
    .line 1859
    .line 1860
    iput-object v11, v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1861
    .line 1862
    iput-object v3, v0, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 1863
    .line 1864
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1865
    .line 1866
    .line 1867
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 1868
    .line 1869
    new-instance v2, Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;

    .line 1870
    .line 1871
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 1872
    .line 1873
    .line 1874
    iput-object v4, v2, Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 1875
    .line 1876
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1877
    .line 1878
    .line 1879
    iput-object v2, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mSyntheticPackageNameCreator:Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;

    .line 1880
    .line 1881
    new-instance v3, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;

    .line 1882
    .line 1883
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 1884
    .line 1885
    .line 1886
    invoke-interface {v14, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1887
    .line 1888
    .line 1889
    iput-object v11, v3, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1890
    .line 1891
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1892
    .line 1893
    .line 1894
    new-instance v4, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 1895
    .line 1896
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 1897
    .line 1898
    .line 1899
    iput-object v5, v4, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 1900
    .line 1901
    move-object/from16 v9, v18

    .line 1902
    .line 1903
    iput-object v9, v4, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 1904
    .line 1905
    iput-object v12, v4, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 1906
    .line 1907
    iput-object v0, v4, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 1908
    .line 1909
    iput-object v3, v4, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataProviderMetadataHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataProviderMetadataHelper;

    .line 1910
    .line 1911
    iput-object v6, v4, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 1912
    .line 1913
    iput-object v7, v4, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 1914
    .line 1915
    move-object/from16 v0, v53

    .line 1916
    .line 1917
    iput-object v0, v4, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    .line 1918
    .line 1919
    iput-object v2, v4, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mSyntheticPackageNameCreator:Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;

    .line 1920
    .line 1921
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1922
    .line 1923
    .line 1924
    iput-object v4, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 1925
    .line 1926
    new-instance v0, Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameResolver;

    .line 1927
    .line 1928
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1929
    .line 1930
    .line 1931
    iput-object v0, v15, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mSyntheticPackageNameResolver:Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameResolver;

    .line 1932
    .line 1933
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 1934
    .line 1935
    .line 1936
    move-object/from16 v0, p0

    .line 1937
    .line 1938
    invoke-direct {v0, v1, v15}, Lcom/android/server/healthconnect/HealthConnectManagerService;-><init>(Landroid/content/Context;Lcom/android/server/healthconnect/injector/HealthConnectInjector;)V

    .line 1939
    .line 1940
    .line 1941
    return-void

    .line 1942
    :catchall_795
    move-exception v0

    .line 1943
    :try_start_796
    monitor-exit v12
    :try_end_797
    .catchall {:try_start_796 .. :try_end_797} :catchall_795

    .line 1944
    throw v0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/healthconnect/injector/HealthConnectInjector;)V
    .registers 59

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move-object/from16 v1, p2

    .line 1945
    invoke-direct/range {p0 .. p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 1946
    new-instance v2, Landroid/health/connect/ratelimiter/RateLimiter;

    invoke-direct {v2}, Landroid/health/connect/ratelimiter/RateLimiter;-><init>()V

    iput-object v2, v0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mRateLimiter:Landroid/health/connect/ratelimiter/RateLimiter;

    .line 1947
    iput-object v3, v0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 1948
    invoke-virtual {v3}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v4

    iput-object v4, v0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 1949
    const-class v4, Landroid/os/UserManager;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/UserManager;

    iput-object v4, v0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mUserManager:Landroid/os/UserManager;

    .line 1950
    sget-object v4, Lcom/android/server/healthconnect/injector/HealthConnectInjector;->sHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    if-nez v4, :cond_218

    .line 1951
    sput-object v1, Lcom/android/server/healthconnect/injector/HealthConnectInjector;->sHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    if-eqz v1, :cond_210

    .line 1952
    iput-object v1, v0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 1953
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 1954
    move-object v6, v1

    check-cast v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 1955
    iget-object v7, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 1956
    iget-object v8, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 1957
    iget-object v9, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 1958
    iget-object v10, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 1959
    iget-object v11, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 1960
    iget-object v12, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationEntityHelper:Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

    .line 1961
    iget-object v13, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 1962
    iget-object v14, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationUiStateManager:Lcom/android/server/healthconnect/migration/MigrationUiStateManager;

    .line 1963
    iget-object v15, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationCleaner:Lcom/android/server/healthconnect/migration/MigrationCleaner;

    .line 1964
    iget-object v5, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mOnboardingStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 1965
    iget-object v1, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 1966
    iget-object v0, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    move-object/from16 v17, v2

    .line 1967
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    move-object/from16 v18, v2

    .line 1968
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFitnessRecordAggregateHelper:Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;

    move-object/from16 v19, v2

    .line 1969
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    move-object/from16 v20, v2

    .line 1970
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    move-object/from16 v21, v2

    .line 1971
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportManager:Lcom/android/server/healthconnect/exportimport/ExportManager;

    move-object/from16 v22, v2

    .line 1972
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    move-object/from16 v23, v2

    .line 1973
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportImportNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    move-object/from16 v24, v2

    .line 1974
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    move-object/from16 v25, v2

    .line 1975
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    move-object/from16 v26, v2

    .line 1976
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    move-object/from16 v27, v2

    .line 1977
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    move-object/from16 v28, v2

    .line 1978
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    move-object/from16 v29, v2

    .line 1979
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

    move-object/from16 v30, v2

    .line 1980
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

    move-object/from16 v31, v2

    .line 1981
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    move-object/from16 v32, v2

    .line 1982
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    move-object/from16 v33, v2

    .line 1983
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    move-object/from16 v34, v2

    .line 1984
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDatabaseHelpers:Lcom/android/server/healthconnect/storage/DatabaseHelper$DatabaseHelpers;

    move-object/from16 v35, v2

    .line 1985
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    move-object/from16 v36, v2

    .line 1986
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    move-object/from16 v37, v2

    .line 1987
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    move-object/from16 v38, v2

    .line 1988
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mEnvironmentDataDirectory:Ljava/io/File;

    move-object/from16 v39, v2

    .line 1989
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

    move-object/from16 v40, v2

    .line 1990
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mHealthFitnesssStatsLog:Landroid/health/HealthFitnessStatsLog;

    move-object/from16 v41, v2

    .line 1991
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportImportNotificationFactory:Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;

    move-object/from16 v42, v2

    .line 1992
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    move-object/from16 v43, v2

    .line 1993
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mCloudBackupManager:Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;

    move-object/from16 v44, v2

    .line 1994
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mCloudRestoreManager:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    move-object/from16 v45, v2

    .line 1995
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMatchmakingManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    move-object/from16 v46, v2

    .line 1996
    iget-object v2, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 1997
    iget-object v6, v6, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 1998
    invoke-direct {v4}, Landroid/health/connect/aidl/IHealthConnectService$Stub;-><init>()V

    move-object/from16 v47, v2

    .line 1999
    new-instance v2, Ljava/lang/ref/WeakReference;

    move-object/from16 v48, v6

    const/4 v6, 0x0

    invoke-direct {v2, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFhirResourceValidatorWeakReference:Ljava/lang/ref/WeakReference;

    .line 2000
    iput-object v3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 2001
    invoke-virtual {v3}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 2002
    iput-object v7, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 2003
    iput-object v8, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 2004
    iget-object v2, v8, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mExternalMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 2005
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 2006
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->getInstance()Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    move-result-object v2

    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAggregationTypeIdMapper:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    .line 2007
    iput-object v9, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 2008
    iput-object v10, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 2009
    iput-object v11, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 2010
    iput-object v12, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationEntityHelper:Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

    .line 2011
    iput-object v13, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 2012
    iput-object v14, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationUiStateManager:Lcom/android/server/healthconnect/migration/MigrationUiStateManager;

    .line 2013
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2014
    new-instance v2, Lcom/android/server/healthconnect/migration/MigrationUiStateManager$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v14, v2, Lcom/android/server/healthconnect/migration/MigrationUiStateManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/migration/MigrationUiStateManager;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 2015
    iget-object v6, v13, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 2016
    monitor-enter v6

    .line 2017
    :try_start_104
    iget-object v7, v13, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mStateChangedListeners:Ljava/util/Set;

    invoke-interface {v7, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2018
    monitor-exit v6
    :try_end_10a
    .catchall {:try_start_104 .. :try_end_10a} :catchall_20d

    .line 2019
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2020
    new-instance v2, Lcom/android/server/healthconnect/migration/MigrationCleaner$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v15, v2, Lcom/android/server/healthconnect/migration/MigrationCleaner$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/migration/MigrationCleaner;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 2021
    iget-object v7, v13, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    monitor-enter v7

    .line 2022
    :try_start_11a
    iget-object v6, v13, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mStateChangedListeners:Ljava/util/Set;

    invoke-interface {v6, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2023
    monitor-exit v7
    :try_end_120
    .catchall {:try_start_11a .. :try_end_120} :catchall_20a

    .line 2024
    iput-object v5, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mOnboardingStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 2025
    iput-object v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 2026
    iput-object v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    move-object/from16 v2, v18

    .line 2027
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

    move-object/from16 v2, v19

    .line 2028
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFitnessRecordAggregateHelper:Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;

    move-object/from16 v2, v20

    .line 2029
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    move-object/from16 v2, v21

    .line 2030
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    move-object/from16 v2, v22

    .line 2031
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mExportManager:Lcom/android/server/healthconnect/exportimport/ExportManager;

    move-object/from16 v2, v23

    .line 2032
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    move-object/from16 v5, v25

    .line 2033
    iput-object v5, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    move-object/from16 v5, v26

    .line 2034
    iput-object v5, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    move-object/from16 v5, v27

    .line 2035
    iput-object v5, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    move-object/from16 v6, v28

    .line 2036
    iput-object v6, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

    move-object/from16 v6, v29

    .line 2037
    iput-object v6, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    move-object/from16 v6, v30

    .line 2038
    iput-object v6, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

    move-object/from16 v6, v31

    .line 2039
    iput-object v6, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

    move-object/from16 v6, v32

    .line 2040
    iput-object v6, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    move-object/from16 v7, v33

    .line 2041
    iput-object v7, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    move-object/from16 v10, v34

    .line 2042
    iput-object v10, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    move-object/from16 v10, v35

    .line 2043
    iput-object v10, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDatabaseHelpers:Lcom/android/server/healthconnect/storage/DatabaseHelper$DatabaseHelpers;

    move-object/from16 v10, v36

    .line 2044
    iput-object v10, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    move-object/from16 v10, v38

    .line 2045
    iput-object v10, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    move-object/from16 v10, v17

    .line 2046
    iput-object v10, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mRateLimiter:Landroid/health/connect/ratelimiter/RateLimiter;

    .line 2047
    const-class v10, Landroid/permission/PermissionManager;

    invoke-virtual {v3, v10}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/permission/PermissionManager;

    move-object/from16 v11, v37

    .line 2048
    iput-object v11, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 2049
    new-instance v11, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 2050
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 2051
    iput-object v10, v11, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 2052
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v11, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 2053
    new-instance v11, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 2054
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 2055
    iput-object v10, v11, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 2056
    iput-object v3, v11, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->mContext:Landroid/content/Context;

    .line 2057
    iget-object v10, v8, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->mExternalMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 2058
    iput-object v10, v11, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 2059
    iput-object v8, v11, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 2060
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v11, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 2061
    invoke-static {}, Ljava/time/Clock;->systemUTC()Ljava/time/Clock;

    move-result-object v10

    move-object v6, v1

    .line 2062
    new-instance v1, Lcom/android/server/healthconnect/exportimport/ImportManager;

    .line 2063
    new-instance v14, Lcom/android/server/healthconnect/exportimport/Compressor;

    .line 2064
    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    move-object v8, v9

    move-object v9, v5

    move-object v5, v8

    move-object v8, v7

    move-object/from16 v11, v24

    move-object/from16 v12, v39

    move-object/from16 v13, v40

    move-object/from16 v49, v41

    move-object/from16 v15, v42

    move-object/from16 v50, v43

    move-object/from16 v51, v44

    move-object/from16 v52, v45

    move-object/from16 v53, v46

    move-object/from16 v54, v47

    move-object/from16 v55, v48

    move-object v7, v0

    move-object v0, v4

    move-object v4, v2

    move-object/from16 v2, v32

    .line 2065
    invoke-direct/range {v1 .. v15}, Lcom/android/server/healthconnect/exportimport/ImportManager;-><init>(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Landroid/content/Context;Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Ljava/time/Clock;Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;Ljava/io/File;Lcom/android/server/healthconnect/exportimport/ExportImportLogger;Lcom/android/server/healthconnect/exportimport/Compressor;Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;)V

    .line 2066
    iput-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mImportManager:Lcom/android/server/healthconnect/exportimport/ImportManager;

    move-object/from16 v1, v50

    .line 2067
    iput-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    move-object/from16 v1, v51

    .line 2068
    iput-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mCloudBackupManager:Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;

    move-object/from16 v1, v52

    .line 2069
    iput-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mCloudRestoreManager:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    move-object/from16 v1, v49

    .line 2070
    iput-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    move-object/from16 v1, v53

    .line 2071
    iput-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMatchmakingManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    move-object/from16 v1, v54

    .line 2072
    iput-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    move-object/from16 v1, v55

    .line 2073
    iput-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 2074
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectService:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 2075
    new-instance v0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionsChangedListener;

    .line 2076
    move-object/from16 v2, p2

    check-cast v2, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 2077
    iget-object v2, v2, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 2078
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 2079
    iput-object v3, v0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionsChangedListener;->mContext:Landroid/content/Context;

    .line 2080
    iput-object v2, v0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionsChangedListener;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 2081
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v0, v1, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectPermissionsChangedListener:Lcom/android/server/healthconnect/permission/HealthConnectPermissionsChangedListener;

    return-void

    :catchall_20a
    move-exception v0

    .line 2082
    :try_start_20b
    monitor-exit v7
    :try_end_20c
    .catchall {:try_start_20b .. :try_end_20c} :catchall_20a

    throw v0

    :catchall_20d
    move-exception v0

    .line 2083
    :try_start_20e
    monitor-exit v6
    :try_end_20f
    .catchall {:try_start_20e .. :try_end_20f} :catchall_20d

    throw v0

    .line 2084
    :cond_210
    const-string v0, "Please initialize an instance of injector and call setInstance."

    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/16 v16, 0x0

    throw v16

    :cond_218
    const/16 v16, 0x0

    .line 2085
    const-string v0, "An instance of injector has already been initialized."

    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    throw v16
.end method

.method private static getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;
    .registers 3

    .line 1
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_b

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    const/4 v0, 0x0

    .line 13
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method private synthetic lambda$setupForCurrentForegroundUser$0()V
    .registers 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 4
    .line 5
    invoke-static {v0, p0}, Lcom/android/server/healthconnect/common/jobs/HealthConnectDailyJobs;->schedule(Landroid/content/Context;Landroid/os/UserHandle;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :catch_8
    move-exception p0

    .line 10
    const-string v0, "HealthConnectManagerService"

    .line 11
    .line 12
    const-string v1, "Failed to schedule Health Connect daily service."

    .line 13
    .line 14
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method private synthetic lambda$setupForCurrentForegroundUser$1()V
    .registers 3

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/injector/HealthConnectInjector;->getDataQualityTelemetryJobScheduler()Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->schedule()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :catch_a
    move-exception p0

    .line 12
    const-string v0, "HealthConnectManagerService"

    .line 13
    .line 14
    const-string v1, "Failed to schedule Health Connect weekly service."

    .line 15
    .line 16
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method private lambda$setupForCurrentForegroundUser$2()V
    .registers 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 5
    .line 6
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationBroadcastScheduler:Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 9
    .line 10
    check-cast v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 11
    .line 12
    iget-object v0, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 13
    .line 14
    invoke-virtual {v1, p0, v0}, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->scheduleNewJobs(Landroid/content/Context;Lcom/android/server/healthconnect/migration/MigrationStateManager;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :catch_11
    move-exception p0

    .line 19
    const-string v0, "HealthConnectManagerService"

    .line 20
    .line 21
    const-string v1, "Migration broadcast schedule failed"

    .line 22
    .line 23
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method private lambda$setupForCurrentForegroundUser$3()V
    .registers 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 2
    .line 3
    check-cast v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 4
    .line 5
    iget-object v0, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 8
    .line 9
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->switchToSetupForUser(Landroid/content/Context;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :catch_c
    move-exception p0

    .line 14
    const-string v0, "HealthConnectManagerService"

    .line 15
    .line 16
    const-string v1, "Failed to start user unlocked state changes actions"

    .line 17
    .line 18
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method private lambda$setupForCurrentForegroundUser$4()V
    .registers 3

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->populatePreferences()Ljava/util/concurrent/ConcurrentHashMap;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :catch_a
    move-exception p0

    .line 12
    const-string v0, "HealthConnectManagerService"

    .line 13
    .line 14
    const-string v1, "Failed to initialize preferences cache"

    .line 15
    .line 16
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method private lambda$setupForCurrentForegroundUser$5()V
    .registers 6

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 6
    .line 7
    move-object v2, p0

    .line 8
    check-cast v2, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 9
    .line 10
    iget-object v2, v2, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 11
    .line 12
    check-cast p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 13
    .line 14
    iget-object p0, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mExportManager:Lcom/android/server/healthconnect/exportimport/ExportManager;

    .line 15
    .line 16
    sget v3, Lcom/android/server/healthconnect/exportimport/ExportImportJobs;->MIN_JOB_ID:I

    .line 17
    .line 18
    const-class v3, Landroid/app/job/JobScheduler;

    .line 19
    .line 20
    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    check-cast v3, Landroid/app/job/JobScheduler;

    .line 25
    .line 26
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    const-string v4, "HEALTH_CONNECT_IMPORT_EXPORT_JOBS"

    .line 30
    .line 31
    invoke-virtual {v3, v4}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    invoke-virtual {v3}, Landroid/app/job/JobScheduler;->getAllPendingJobs()Ljava/util/List;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 40
    .line 41
    .line 42
    move-result v3

    .line 43
    if-eqz v3, :cond_2f

    .line 44
    .line 45
    invoke-static {v0, v1, v2, p0}, Lcom/android/server/healthconnect/exportimport/ExportImportJobs;->schedulePeriodicExportJob(Landroid/os/UserHandle;Landroid/content/Context;Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;Lcom/android/server/healthconnect/exportimport/ExportManager;)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2f} :catch_30

    .line 46
    .line 47
    .line 48
    :cond_2f
    return-void

    .line 49
    :catch_30
    move-exception p0

    .line 50
    const-string v0, "HealthConnectManagerService"

    .line 51
    .line 52
    const-string v1, "Failed to schedule periodic export job."

    .line 53
    .line 54
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method private lambda$setupForCurrentForegroundUser$6()V
    .registers 3

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->initializeOrRefresh()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :catch_a
    move-exception p0

    .line 12
    const-string v0, "HealthConnectManagerService"

    .line 13
    .line 14
    const-string v1, "Failed to initialize steps tracker."

    .line 15
    .line 16
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method private synthetic lambda$setupForCurrentForegroundUser$7()V
    .registers 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 4
    .line 5
    invoke-static {v0, p0}, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationJob;->scheduleJobIfNotScheduled(Landroid/content/Context;Landroid/os/UserHandle;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :catch_8
    move-exception p0

    .line 10
    const-string v0, "HealthConnectManagerService"

    .line 11
    .line 12
    const-string v1, "Failed to schedule onboarding notification job."

    .line 13
    .line 14
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method private lambda$setupForCurrentForegroundUser$8()V
    .registers 3

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mSyntheticPackageNameCreator:Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 8
    .line 9
    const-string v0, "synthetic_package_name_salt"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    if-nez v1, :cond_1b

    .line 16
    .line 17
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual {p0, v0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1b} :catch_1c

    .line 26
    .line 27
    .line 28
    :cond_1b
    return-void

    .line 29
    :catch_1c
    move-exception p0

    .line 30
    const-string v0, "HealthConnectManagerService"

    .line 31
    .line 32
    const-string v1, "Failed to initialize salt for synthetic package names"

    .line 33
    .line 34
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method private lambda$setupForCurrentForegroundUser$9()V
    .registers 3

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->initializeOrRefreshCurrentDeviceIds()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :catch_a
    move-exception p0

    .line 12
    const-string v0, "HealthConnectManagerService"

    .line 13
    .line 14
    const-string v1, "Failed to initialize current device id."

    .line 15
    .line 16
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method private setupForCurrentForegroundUser()V
    .registers 9

    .line 1
    const-string v0, "HealthConnectManagerService"

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "setupForCurrentForegroundUser: "

    .line 6
    .line 7
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 11
    .line 12
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 20
    .line 21
    .line 22
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 23
    .line 24
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 25
    .line 26
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 27
    .line 28
    check-cast v2, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 29
    .line 30
    iget-object v2, v2, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 31
    .line 32
    const/4 v3, 0x0

    .line 33
    invoke-static {v0, v1, v3, v2}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectService:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 38
    .line 39
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 40
    .line 41
    iput-object v2, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 42
    .line 43
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 44
    .line 45
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 46
    .line 47
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 48
    .line 49
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    new-instance v2, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 53
    .line 54
    invoke-direct {v2, v0}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;-><init>(Lcom/android/server/healthconnect/storage/HealthConnectContext;)V

    .line 55
    .line 56
    .line 57
    iput-object v2, v1, Lcom/android/server/healthconnect/storage/TransactionManager;->mHealthConnectDatabase:Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 58
    .line 59
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 60
    .line 61
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 62
    .line 63
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 64
    .line 65
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 66
    .line 67
    iget-object v4, v1, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 68
    .line 69
    monitor-enter v4

    .line 70
    :try_start_45
    iput-object v2, v1, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 71
    .line 72
    monitor-exit v4
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_1d5

    .line 73
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 74
    .line 75
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 76
    .line 77
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationBroadcastScheduler:Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;

    .line 78
    .line 79
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 80
    .line 81
    iget-object v5, v1, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->mLock:Ljava/lang/Object;

    .line 82
    .line 83
    monitor-enter v5

    .line 84
    :try_start_53
    iput-object v2, v1, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->mUserHandle:Landroid/os/UserHandle;

    .line 85
    .line 86
    monitor-exit v5
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_1d2

    .line 87
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 88
    .line 89
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 90
    .line 91
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationUiStateManager:Lcom/android/server/healthconnect/migration/MigrationUiStateManager;

    .line 92
    .line 93
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 94
    .line 95
    iput-object v2, v1, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->mUserHandle:Landroid/os/UserHandle;

    .line 96
    .line 97
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 98
    .line 99
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 100
    .line 101
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mOnboardingStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

    .line 102
    .line 103
    if-eqz v1, :cond_8a

    .line 104
    .line 105
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 106
    .line 107
    iget-object v4, v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 108
    .line 109
    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 110
    .line 111
    .line 112
    move-result-object v4

    .line 113
    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 114
    .line 115
    .line 116
    :try_start_73
    iput-object v2, v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mUserHandle:Landroid/os/UserHandle;
    :try_end_75
    .catchall {:try_start_73 .. :try_end_75} :catchall_7f

    .line 117
    .line 118
    iget-object v1, v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 119
    .line 120
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 121
    .line 122
    .line 123
    move-result-object v1

    .line 124
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 125
    .line 126
    .line 127
    goto :goto_8a

    .line 128
    :catchall_7f
    move-exception p0

    .line 129
    iget-object v0, v1, Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 130
    .line 131
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 136
    .line 137
    .line 138
    throw p0

    .line 139
    :cond_8a
    :goto_8a
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 140
    .line 141
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 142
    .line 143
    iget-object v2, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPermissionPackageChangesOrchestrator:Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;

    .line 144
    .line 145
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 146
    .line 147
    iput-object v4, v2, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 148
    .line 149
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPermissionIntentAppsTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

    .line 150
    .line 151
    iget-object v2, v1, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 152
    .line 153
    sget-object v5, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->HEALTH_PERMISSIONS_USAGE_INTENT:Landroid/content/Intent;

    .line 154
    .line 155
    const-wide/32 v6, 0x20000

    .line 156
    .line 157
    .line 158
    invoke-static {v6, v7}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    .line 159
    .line 160
    .line 161
    move-result-object v6

    .line 162
    invoke-virtual {v2, v5, v6, v4}, Landroid/content/pm/PackageManager;->queryIntentActivitiesAsUser(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;Landroid/os/UserHandle;)Ljava/util/List;

    .line 163
    .line 164
    .line 165
    move-result-object v2

    .line 166
    new-instance v5, Landroid/util/ArraySet;

    .line 167
    .line 168
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 169
    .line 170
    .line 171
    move-result v6

    .line 172
    invoke-direct {v5, v6}, Landroid/util/ArraySet;-><init>(I)V

    .line 173
    .line 174
    .line 175
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 176
    .line 177
    .line 178
    move-result-object v2

    .line 179
    :cond_b2
    :goto_b2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 180
    .line 181
    .line 182
    move-result v6

    .line 183
    if-eqz v6, :cond_da

    .line 184
    .line 185
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 186
    .line 187
    .line 188
    move-result-object v6

    .line 189
    check-cast v6, Landroid/content/pm/ResolveInfo;

    .line 190
    .line 191
    if-eqz v6, :cond_cc

    .line 192
    .line 193
    iget-object v6, v6, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 194
    .line 195
    if-eqz v6, :cond_cc

    .line 196
    .line 197
    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 198
    .line 199
    if-nez v6, :cond_c9

    .line 200
    .line 201
    goto :goto_cc

    .line 202
    :cond_c9
    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 203
    .line 204
    goto :goto_d4

    .line 205
    :cond_cc
    :goto_cc
    const-string v6, "HealthPermIntentTracker"

    .line 206
    .line 207
    const-string v7, "Can\'t fetch application info from resolve info."

    .line 208
    .line 209
    invoke-static {v6, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    .line 211
    .line 212
    move-object v6, v3

    .line 213
    :goto_d4
    if-eqz v6, :cond_b2

    .line 214
    .line 215
    invoke-virtual {v5, v6}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 216
    .line 217
    .line 218
    goto :goto_b2

    .line 219
    :cond_da
    iget-object v2, v1, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mLock:Ljava/lang/Object;

    .line 220
    .line 221
    monitor-enter v2

    .line 222
    :try_start_dd
    iget-object v1, v1, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->mUserToHealthPackageNamesMap:Ljava/util/Map;

    .line 223
    .line 224
    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    .line 226
    .line 227
    monitor-exit v2
    :try_end_e3
    .catchall {:try_start_dd .. :try_end_e3} :catchall_1cf

    .line 228
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 229
    .line 230
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 231
    .line 232
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 233
    .line 234
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 235
    .line 236
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 237
    .line 238
    .line 239
    const-string v3, "HealthConnectBackupRestore"

    .line 240
    .line 241
    const-string v4, "Performing user switch operations."

    .line 242
    .line 243
    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    .line 245
    .line 246
    iput-object v2, v1, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 247
    .line 248
    iget-object v2, v1, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 249
    .line 250
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda4;

    .line 251
    .line 252
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 253
    .line 254
    .line 255
    iput-object v1, v3, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 256
    .line 257
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 258
    .line 259
    .line 260
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 261
    .line 262
    .line 263
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 264
    .line 265
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 266
    .line 267
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 268
    .line 269
    monitor-enter v1

    .line 270
    :try_start_10d
    iput-object v0, v1, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 271
    .line 272
    invoke-virtual {v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->clearCache()V
    :try_end_112
    .catchall {:try_start_10d .. :try_end_112} :catchall_1cc

    .line 273
    .line 274
    .line 275
    monitor-exit v1

    .line 276
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 277
    .line 278
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 279
    .line 280
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 281
    .line 282
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->setupForUser(Lcom/android/server/healthconnect/storage/HealthConnectContext;)V

    .line 283
    .line 284
    .line 285
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 286
    .line 287
    invoke-static {v1}, Lcom/android/server/healthconnect/telemetry/TelemetryJobService;->setupForUser(Landroid/os/UserHandle;)V

    .line 288
    .line 289
    .line 290
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 291
    .line 292
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 293
    .line 294
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMatchmakingManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 295
    .line 296
    if-eqz v1, :cond_12c

    .line 297
    .line 298
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->setupForUser(Lcom/android/server/healthconnect/storage/HealthConnectContext;)V

    .line 299
    .line 300
    .line 301
    :cond_12c
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 302
    .line 303
    check-cast v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 304
    .line 305
    iget-object v0, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMatchmakingDenialStateManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;

    .line 306
    .line 307
    if-eqz v0, :cond_137

    .line 308
    .line 309
    invoke-virtual {v0}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;->setupForUser()V

    .line 310
    .line 311
    .line 312
    :cond_137
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 313
    .line 314
    check-cast v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 315
    .line 316
    iget-object v0, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 317
    .line 318
    invoke-virtual {v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->clearCache()V

    .line 319
    .line 320
    .line 321
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 322
    .line 323
    check-cast v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 324
    .line 325
    iget-object v0, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 326
    .line 327
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;

    .line 328
    .line 329
    const/4 v2, 0x0

    .line 330
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 331
    .line 332
    .line 333
    iput-object p0, v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/HealthConnectManagerService;

    .line 334
    .line 335
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 336
    .line 337
    .line 338
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 339
    .line 340
    .line 341
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;

    .line 342
    .line 343
    const/4 v2, 0x1

    .line 344
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 345
    .line 346
    .line 347
    iput-object p0, v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/HealthConnectManagerService;

    .line 348
    .line 349
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 350
    .line 351
    .line 352
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 353
    .line 354
    .line 355
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;

    .line 356
    .line 357
    const/4 v2, 0x2

    .line 358
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 359
    .line 360
    .line 361
    iput-object p0, v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/HealthConnectManagerService;

    .line 362
    .line 363
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 364
    .line 365
    .line 366
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 367
    .line 368
    .line 369
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;

    .line 370
    .line 371
    const/4 v2, 0x3

    .line 372
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 373
    .line 374
    .line 375
    iput-object p0, v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/HealthConnectManagerService;

    .line 376
    .line 377
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 378
    .line 379
    .line 380
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 381
    .line 382
    .line 383
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;

    .line 384
    .line 385
    const/4 v2, 0x4

    .line 386
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 387
    .line 388
    .line 389
    iput-object p0, v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/HealthConnectManagerService;

    .line 390
    .line 391
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 392
    .line 393
    .line 394
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 395
    .line 396
    .line 397
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;

    .line 398
    .line 399
    const/4 v2, 0x5

    .line 400
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 401
    .line 402
    .line 403
    iput-object p0, v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/HealthConnectManagerService;

    .line 404
    .line 405
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 406
    .line 407
    .line 408
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 409
    .line 410
    .line 411
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;

    .line 412
    .line 413
    const/4 v2, 0x6

    .line 414
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 415
    .line 416
    .line 417
    iput-object p0, v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/HealthConnectManagerService;

    .line 418
    .line 419
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 420
    .line 421
    .line 422
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 423
    .line 424
    .line 425
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;

    .line 426
    .line 427
    const/4 v2, 0x7

    .line 428
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 429
    .line 430
    .line 431
    iput-object p0, v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/HealthConnectManagerService;

    .line 432
    .line 433
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 434
    .line 435
    .line 436
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 437
    .line 438
    .line 439
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 440
    .line 441
    .line 442
    move-result v1

    .line 443
    if-eqz v1, :cond_1cb

    .line 444
    .line 445
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;

    .line 446
    .line 447
    const/16 v2, 0x8

    .line 448
    .line 449
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 450
    .line 451
    .line 452
    iput-object p0, v1, Lcom/android/server/healthconnect/HealthConnectManagerService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/HealthConnectManagerService;

    .line 453
    .line 454
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 455
    .line 456
    .line 457
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 458
    .line 459
    .line 460
    :cond_1cb
    return-void

    .line 461
    :catchall_1cc
    move-exception p0

    .line 462
    :try_start_1cd
    monitor-exit v1
    :try_end_1ce
    .catchall {:try_start_1cd .. :try_end_1ce} :catchall_1cc

    .line 463
    throw p0

    .line 464
    :catchall_1cf
    move-exception p0

    .line 465
    :try_start_1d0
    monitor-exit v2
    :try_end_1d1
    .catchall {:try_start_1d0 .. :try_end_1d1} :catchall_1cf

    .line 466
    throw p0

    .line 467
    :catchall_1d2
    move-exception p0

    .line 468
    :try_start_1d3
    monitor-exit v5
    :try_end_1d4
    .catchall {:try_start_1d3 .. :try_end_1d4} :catchall_1d2

    .line 469
    throw p0

    .line 470
    :catchall_1d5
    move-exception p0

    .line 471
    :try_start_1d6
    monitor-exit v4
    :try_end_1d7
    .catchall {:try_start_1d6 .. :try_end_1d7} :catchall_1d5

    .line 472
    throw p0
.end method


# virtual methods
.method public isUserSupported(Lcom/android/server/SystemService$TargetUser;)Z
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/HealthConnectManagerService;->getUserContext(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const-class p1, Landroid/os/UserManager;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    check-cast p0, Landroid/os/UserManager;

    .line 18
    .line 19
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-object p1, p0

    .line 23
    check-cast p1, Landroid/os/UserManager;

    .line 24
    .line 25
    invoke-virtual {p0}, Landroid/os/UserManager;->isProfile()Z

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    xor-int/lit8 p0, p0, 0x1

    .line 30
    .line 31
    return p0
.end method

.method public onStart()V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectPermissionsChangedListener:Lcom/android/server/healthconnect/permission/HealthConnectPermissionsChangedListener;

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionsChangedListener;->mContext:Landroid/content/Context;

    .line 4
    .line 5
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->addOnPermissionsChangeListener(Landroid/content/pm/PackageManager$OnPermissionsChangedListener;)V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 13
    .line 14
    check-cast v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 15
    .line 16
    iget-object v0, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mPermissionPackageChangesOrchestrator:Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;

    .line 17
    .line 18
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    sget-object v2, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->sPackageFilter:Landroid/content/IntentFilter;

    .line 24
    .line 25
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;->getHandler()Landroid/os/Handler;

    .line 26
    .line 27
    .line 28
    move-result-object v3

    .line 29
    const/4 v4, 0x0

    .line 30
    invoke-virtual {v1, v0, v2, v4, v3}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 31
    .line 32
    .line 33
    new-instance v0, Lcom/android/server/healthconnect/migration/MigratorPackageChangesReceiver;

    .line 34
    .line 35
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 36
    .line 37
    check-cast v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 38
    .line 39
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 40
    .line 41
    invoke-direct {v0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 42
    .line 43
    .line 44
    iput-object v1, v0, Lcom/android/server/healthconnect/migration/MigratorPackageChangesReceiver;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 45
    .line 46
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 47
    .line 48
    .line 49
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 50
    .line 51
    sget-object v2, Lcom/android/server/healthconnect/migration/MigratorPackageChangesReceiver;->sPackageFilter:Landroid/content/IntentFilter;

    .line 52
    .line 53
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;->getHandler()Landroid/os/Handler;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    invoke-virtual {v1, v0, v2, v4, v3}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 58
    .line 59
    .line 60
    new-instance v6, Lcom/android/server/healthconnect/onboarding/HealthConnectOnboardingReceiver;

    .line 61
    .line 62
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 63
    .line 64
    check-cast v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 65
    .line 66
    iget-object v0, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mNotificationStatsLogger:Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;

    .line 67
    .line 68
    invoke-direct {v6}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 69
    .line 70
    .line 71
    iput-object v0, v6, Lcom/android/server/healthconnect/onboarding/HealthConnectOnboardingReceiver;->mNotificationStatsLogger:Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;

    .line 72
    .line 73
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 74
    .line 75
    .line 76
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 77
    .line 78
    sget-object v7, Lcom/android/server/healthconnect/onboarding/HealthConnectOnboardingReceiver;->sPackageFilter:Landroid/content/IntentFilter;

    .line 79
    .line 80
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/modules/utils/BackgroundThread;->getHandler()Landroid/os/Handler;

    .line 81
    .line 82
    .line 83
    move-result-object v9

    .line 84
    const/4 v10, 0x4

    .line 85
    const/4 v8, 0x0

    .line 86
    invoke-virtual/range {v5 .. v10}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 87
    .line 88
    .line 89
    const-string v0, "healthconnect"

    .line 90
    .line 91
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectService:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 92
    .line 93
    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 94
    .line 95
    .line 96
    return-void
.end method

.method public onUserSwitching(Lcom/android/server/SystemService$TargetUser;Lcom/android/server/SystemService$TargetUser;)V
    .registers 16

    .line 1
    if-eqz p1, :cond_49

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mUserManager:Landroid/os/UserManager;

    .line 4
    .line 5
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {v0, p1}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_49

    .line 14
    .line 15
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectService:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 16
    .line 17
    iget-object p1, p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 18
    .line 19
    iget-object v0, p1, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mJobScheduler:Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;

    .line 20
    .line 21
    iget-object v1, p1, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    const-class v0, Landroid/app/job/JobScheduler;

    .line 27
    .line 28
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    check-cast v0, Landroid/app/job/JobScheduler;

    .line 33
    .line 34
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    const-string v1, "BACKUP_RESTORE_JOBS_NAMESPACE"

    .line 38
    .line 39
    invoke-virtual {v0, v1}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    invoke-virtual {v0}, Landroid/app/job/JobScheduler;->cancelAll()V

    .line 44
    .line 45
    .line 46
    const-string v0, "data_download_timeout_key"

    .line 47
    .line 48
    const-string v1, "data_download_timeout_cancelled_key"

    .line 49
    .line 50
    invoke-virtual {p1, v0, v1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setJobCancelledTimeIfExists(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    const-string v0, "data_staging_timeout_key"

    .line 54
    .line 55
    const-string v1, "data_staging_timeout_cancelled_key"

    .line 56
    .line 57
    invoke-virtual {p1, v0, v1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setJobCancelledTimeIfExists(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    const-string v0, "data_merging_timeout_key"

    .line 61
    .line 62
    const-string v1, "data_merging_timeout_cancelled_key"

    .line 63
    .line 64
    invoke-virtual {p1, v0, v1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setJobCancelledTimeIfExists(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    const-string v0, "data_merging_key"

    .line 68
    .line 69
    const-string v1, "data_merging_cancelled_key"

    .line 70
    .line 71
    invoke-virtual {p1, v0, v1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setJobCancelledTimeIfExists(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    :cond_49
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 75
    .line 76
    check-cast p1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 77
    .line 78
    iget-object p1, p1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 79
    .line 80
    iget-object v0, p1, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 81
    .line 82
    const-string v1, "android.hardware.type.watch"

    .line 83
    .line 84
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 85
    .line 86
    .line 87
    move-result v0

    .line 88
    if-eqz v0, :cond_5a

    .line 89
    .line 90
    goto :goto_77

    .line 91
    :cond_5a
    iget-object v0, p1, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPermissionListenerOptional:Ljava/util/Optional;

    .line 92
    .line 93
    iget-object v1, p1, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 94
    .line 95
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    new-instance v2, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda3;

    .line 99
    .line 100
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 101
    .line 102
    .line 103
    iput-object v1, v2, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl$$ExternalSyntheticLambda3;->f$0:Landroid/content/pm/PackageManager;

    .line 104
    .line 105
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v0, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 109
    .line 110
    .line 111
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    iput-object v0, p1, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->mPermissionListenerOptional:Ljava/util/Optional;

    .line 116
    .line 117
    invoke-virtual {p1}, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->unsubscribeFromSensorManager()V

    .line 118
    .line 119
    .line 120
    :goto_77
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 121
    .line 122
    check-cast p1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 123
    .line 124
    iget-object p1, p1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 125
    .line 126
    iget-object v0, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mRoundRobinScheduler:Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;

    .line 127
    .line 128
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mLock:Ljava/lang/Object;

    .line 129
    .line 130
    monitor-enter v1

    .line 131
    const/4 v2, 0x1

    .line 132
    :try_start_83
    iput-boolean v2, v0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mPauseScheduler:Z

    .line 133
    .line 134
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 135
    .line 136
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentSkipListMap;->clear()V

    .line 137
    .line 138
    .line 139
    monitor-exit v1
    :try_end_8b
    .catchall {:try_start_83 .. :try_end_8b} :catchall_1b9

    .line 140
    iget-object v0, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mInternalBackgroundExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 141
    .line 142
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 143
    .line 144
    .line 145
    iget-object v0, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mBackgroundThreadExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 146
    .line 147
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 148
    .line 149
    .line 150
    iget-object v0, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mForegroundExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 151
    .line 152
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 153
    .line 154
    .line 155
    iget-object v0, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mControllerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 156
    .line 157
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 158
    .line 159
    .line 160
    iget-object v0, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mPassiveTrackerExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 161
    .line 162
    invoke-virtual {v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 163
    .line 164
    .line 165
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mRateLimiter:Landroid/health/connect/ratelimiter/RateLimiter;

    .line 166
    .line 167
    invoke-virtual {v0}, Landroid/health/connect/ratelimiter/RateLimiter;->clearCache()V

    .line 168
    .line 169
    .line 170
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 171
    .line 172
    sget v1, Lcom/android/server/healthconnect/common/jobs/HealthConnectDailyJobs;->MIN_JOB_ID:I

    .line 173
    .line 174
    const-class v1, Landroid/app/job/JobScheduler;

    .line 175
    .line 176
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    move-result-object v0

    .line 180
    check-cast v0, Landroid/app/job/JobScheduler;

    .line 181
    .line 182
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    const-string v1, "HEALTH_CONNECT_DAILY_JOB"

    .line 186
    .line 187
    invoke-virtual {v0, v1}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 188
    .line 189
    .line 190
    move-result-object v0

    .line 191
    invoke-virtual {v0}, Landroid/app/job/JobScheduler;->cancelAll()V

    .line 192
    .line 193
    .line 194
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 195
    .line 196
    sget v1, Lcom/android/server/healthconnect/onboarding/OnboardingNotificationJob;->MIN_JOB_ID:I

    .line 197
    .line 198
    const-class v1, Landroid/app/job/JobScheduler;

    .line 199
    .line 200
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 201
    .line 202
    .line 203
    move-result-object v0

    .line 204
    check-cast v0, Landroid/app/job/JobScheduler;

    .line 205
    .line 206
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    .line 208
    .line 209
    const-string v1, "HEALTH_CONNECT_ONBOARDING_NOTIFICATION_JOB"

    .line 210
    .line 211
    invoke-virtual {v0, v1}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    invoke-virtual {v0}, Landroid/app/job/JobScheduler;->cancelAll()V

    .line 216
    .line 217
    .line 218
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 219
    .line 220
    invoke-virtual {v0}, Lcom/android/server/healthconnect/injector/HealthConnectInjector;->getDataQualityTelemetryJobScheduler()Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    iget-object v0, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mContext:Landroid/content/Context;

    .line 225
    .line 226
    const-class v1, Landroid/app/job/JobScheduler;

    .line 227
    .line 228
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 229
    .line 230
    .line 231
    move-result-object v0

    .line 232
    check-cast v0, Landroid/app/job/JobScheduler;

    .line 233
    .line 234
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    .line 236
    .line 237
    const-string v1, "HC_DATA_QUALITY_TELEMETRY_JOBS_NAMESPACE"

    .line 238
    .line 239
    invoke-virtual {v0, v1}, Landroid/app/job/JobScheduler;->forNamespace(Ljava/lang/String;)Landroid/app/job/JobScheduler;

    .line 240
    .line 241
    .line 242
    move-result-object v0

    .line 243
    invoke-virtual {v0}, Landroid/app/job/JobScheduler;->cancelAll()V

    .line 244
    .line 245
    .line 246
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 247
    .line 248
    check-cast v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 249
    .line 250
    iget-object v0, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDatabaseHelpers:Lcom/android/server/healthconnect/storage/DatabaseHelper$DatabaseHelpers;

    .line 251
    .line 252
    iget-object v0, v0, Lcom/android/server/healthconnect/storage/DatabaseHelper$DatabaseHelpers;->mDatabaseHelpers:Ljava/util/List;

    .line 253
    .line 254
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 255
    .line 256
    .line 257
    move-result-object v0

    .line 258
    :goto_101
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 259
    .line 260
    .line 261
    move-result v1

    .line 262
    if-eqz v1, :cond_111

    .line 263
    .line 264
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    move-result-object v1

    .line 268
    check-cast v1, Lcom/android/server/healthconnect/storage/DatabaseHelper;

    .line 269
    .line 270
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/DatabaseHelper;->clearCache()V

    .line 271
    .line 272
    .line 273
    goto :goto_101

    .line 274
    :cond_111
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 275
    .line 276
    check-cast v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 277
    .line 278
    iget-object v0, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 279
    .line 280
    iget-object v0, v0, Lcom/android/server/healthconnect/storage/TransactionManager;->mHealthConnectDatabase:Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 281
    .line 282
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    .line 283
    .line 284
    .line 285
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mHealthConnectInjector:Lcom/android/server/healthconnect/injector/HealthConnectInjector;

    .line 286
    .line 287
    check-cast v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;

    .line 288
    .line 289
    iget-object v0, v0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 290
    .line 291
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mContext:Landroid/content/Context;

    .line 292
    .line 293
    iget-object v3, v0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 294
    .line 295
    monitor-enter v3

    .line 296
    :try_start_127
    invoke-static {v1}, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;->cancelAllJobs(Landroid/content/Context;)V

    .line 297
    .line 298
    .line 299
    monitor-exit v3
    :try_end_12b
    .catchall {:try_start_127 .. :try_end_12b} :catchall_1b5

    .line 300
    new-instance v4, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 301
    .line 302
    sget-object v10, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 303
    .line 304
    move-object v9, v10

    .line 305
    new-instance v10, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 306
    .line 307
    invoke-direct {v10}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 308
    .line 309
    .line 310
    new-instance v11, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;

    .line 311
    .line 312
    const-string v0, "hc-int-bg-"

    .line 313
    .line 314
    invoke-direct {v11, v0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;-><init>(Ljava/lang/String;)V

    .line 315
    .line 316
    .line 317
    const/4 v5, 0x1

    .line 318
    const/4 v6, 0x1

    .line 319
    const-wide/16 v7, 0x3c

    .line 320
    .line 321
    invoke-direct/range {v4 .. v11}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 322
    .line 323
    .line 324
    move-object v10, v9

    .line 325
    iput-object v4, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mInternalBackgroundExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 326
    .line 327
    new-instance v5, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 328
    .line 329
    new-instance v11, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 330
    .line 331
    invoke-direct {v11}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 332
    .line 333
    .line 334
    new-instance v12, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;

    .line 335
    .line 336
    const-string v0, "hc-bg-"

    .line 337
    .line 338
    invoke-direct {v12, v0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;-><init>(Ljava/lang/String;)V

    .line 339
    .line 340
    .line 341
    const/4 v7, 0x1

    .line 342
    const-wide/16 v8, 0x3c

    .line 343
    .line 344
    invoke-direct/range {v5 .. v12}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 345
    .line 346
    .line 347
    iput-object v5, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mBackgroundThreadExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 348
    .line 349
    new-instance v5, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 350
    .line 351
    new-instance v11, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 352
    .line 353
    invoke-direct {v11}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 354
    .line 355
    .line 356
    new-instance v12, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;

    .line 357
    .line 358
    const-string v0, "hc-fg-"

    .line 359
    .line 360
    invoke-direct {v12, v0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;-><init>(Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    invoke-direct/range {v5 .. v12}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 364
    .line 365
    .line 366
    iput-object v5, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mForegroundExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 367
    .line 368
    new-instance v5, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 369
    .line 370
    new-instance v11, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 371
    .line 372
    invoke-direct {v11}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 373
    .line 374
    .line 375
    new-instance v12, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;

    .line 376
    .line 377
    const-string v0, "hc-ctrl-"

    .line 378
    .line 379
    invoke-direct {v12, v0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;-><init>(Ljava/lang/String;)V

    .line 380
    .line 381
    .line 382
    const/4 v6, 0x2

    .line 383
    const/4 v7, 0x2

    .line 384
    invoke-direct/range {v5 .. v12}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 385
    .line 386
    .line 387
    iput-object v5, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mControllerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 388
    .line 389
    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 390
    .line 391
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;

    .line 392
    .line 393
    const-string v3, "hc-pt-"

    .line 394
    .line 395
    invoke-direct {v1, v3}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$NamedThreadFactory;-><init>(Ljava/lang/String;)V

    .line 396
    .line 397
    .line 398
    invoke-direct {v0, v2, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    .line 399
    .line 400
    .line 401
    iput-object v0, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mPassiveTrackerExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 402
    .line 403
    iget-object p1, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mRoundRobinScheduler:Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;

    .line 404
    .line 405
    iget-object v1, p1, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mLock:Ljava/lang/Object;

    .line 406
    .line 407
    monitor-enter v1

    .line 408
    const/4 v0, 0x0

    .line 409
    :try_start_198
    iput-boolean v0, p1, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mPauseScheduler:Z

    .line 410
    .line 411
    monitor-exit v1
    :try_end_19b
    .catchall {:try_start_198 .. :try_end_19b} :catchall_1b1

    .line 412
    invoke-virtual {p2}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 413
    .line 414
    .line 415
    move-result-object p1

    .line 416
    iput-object p1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 417
    .line 418
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mUserManager:Landroid/os/UserManager;

    .line 419
    .line 420
    invoke-virtual {p2}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 421
    .line 422
    .line 423
    move-result-object p2

    .line 424
    invoke-virtual {p1, p2}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    .line 425
    .line 426
    .line 427
    move-result p1

    .line 428
    if-eqz p1, :cond_1b0

    .line 429
    .line 430
    invoke-direct {p0}, Lcom/android/server/healthconnect/HealthConnectManagerService;->setupForCurrentForegroundUser()V

    .line 431
    .line 432
    .line 433
    :cond_1b0
    return-void

    .line 434
    :catchall_1b1
    move-exception v0

    .line 435
    move-object p0, v0

    .line 436
    :try_start_1b3
    monitor-exit v1
    :try_end_1b4
    .catchall {:try_start_1b3 .. :try_end_1b4} :catchall_1b1

    .line 437
    throw p0

    .line 438
    :catchall_1b5
    move-exception v0

    .line 439
    move-object p0, v0

    .line 440
    :try_start_1b7
    monitor-exit v3
    :try_end_1b8
    .catchall {:try_start_1b7 .. :try_end_1b8} :catchall_1b5

    .line 441
    throw p0

    .line 442
    :catchall_1b9
    move-exception v0

    .line 443
    move-object p0, v0

    .line 444
    :try_start_1bb
    monitor-exit v1
    :try_end_1bc
    .catchall {:try_start_1bb .. :try_end_1bc} :catchall_1b9

    .line 445
    throw p0
.end method

.method public onUserUnlocked(Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectManagerService;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 9
    .line 10
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-nez p1, :cond_10

    .line 15
    .line 16
    return-void

    .line 17
    :cond_10
    invoke-direct {p0}, Lcom/android/server/healthconnect/HealthConnectManagerService;->setupForCurrentForegroundUser()V

    .line 18
    .line 19
    .line 20
    return-void
.end method
