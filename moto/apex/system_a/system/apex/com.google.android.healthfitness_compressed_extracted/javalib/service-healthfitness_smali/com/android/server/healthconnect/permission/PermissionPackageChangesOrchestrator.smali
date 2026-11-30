.class public final Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;
.super Landroid/content/BroadcastReceiver;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final sPackageFilter:Landroid/content/IntentFilter;


# instance fields
.field public mCurrentForegroundUser:Landroid/os/UserHandle;

.field public mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

.field public mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field public mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

.field public mPermissionIntentTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

.field public mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

.field public mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    .line 2
    .line 3
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    const-string v1, "package"

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    sput-object v0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->sPackageFilter:Landroid/content/IntentFilter;

    .line 29
    .line 30
    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 1
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->onReceiveInternal(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    .line 2
    .line 3
    .line 4
    return-void

    .line 5
    :catch_4
    move-exception p0

    .line 6
    new-instance p1, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    const-string v0, "Failed to handle intent: "

    .line 9
    .line 10
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    const-string p2, "HealthPackageChangesMonitor"

    .line 21
    .line 22
    invoke-static {p2, p1, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final onReceiveInternal(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 13

    .line 1
    const-string v0, "Revoked all health permissions from "

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_e

    .line 9
    .line 10
    invoke-virtual {v1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    goto :goto_f

    .line 15
    :cond_e
    move-object v1, v2

    .line 16
    :goto_f
    const-string v3, "android.intent.extra.UID"

    .line 17
    .line 18
    const/4 v4, -0x1

    .line 19
    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    const-string v6, "HealthPackageChangesMonitor"

    .line 24
    .line 25
    if-ltz v5, :cond_1f

    .line 26
    .line 27
    invoke-static {v5}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    goto :goto_24

    .line 32
    :cond_1f
    const-string v5, "UID extra is missing from intent"

    .line 33
    .line 34
    invoke-static {v6, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    :goto_24
    if-eqz v1, :cond_1b1

    .line 38
    .line 39
    if-nez v2, :cond_2a

    .line 40
    .line 41
    goto/16 :goto_1b1

    .line 42
    .line 43
    :cond_2a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v5

    .line 47
    const-string v7, "android.intent.action.PACKAGE_REMOVED"

    .line 48
    .line 49
    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result v5

    .line 53
    const/4 v7, 0x1

    .line 54
    const/4 v8, 0x0

    .line 55
    if-eqz v5, :cond_42

    .line 56
    .line 57
    const-string v5, "android.intent.extra.REPLACING"

    .line 58
    .line 59
    invoke-virtual {p2, v5, v8}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 60
    .line 61
    .line 62
    move-result v5

    .line 63
    if-nez v5, :cond_42

    .line 64
    .line 65
    move v5, v7

    .line 66
    goto :goto_43

    .line 67
    :cond_42
    move v5, v8

    .line 68
    :goto_43
    iget-object v9, p0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mPermissionIntentTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

    .line 69
    .line 70
    invoke-virtual {v9, v1, v2}, Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;->updateAndGetSupportsPermissionUsageIntent(Ljava/lang/String;Landroid/os/UserHandle;)Z

    .line 71
    .line 72
    .line 73
    move-result v9

    .line 74
    if-eqz v5, :cond_ea

    .line 75
    .line 76
    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 77
    .line 78
    .line 79
    move-result p2

    .line 80
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 81
    .line 82
    iget-object v3, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mUidToGrantTimeCache:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;

    .line 83
    .line 84
    iget-object v4, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mPackageInfoHelper:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

    .line 85
    .line 86
    iget-object v5, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mContext:Landroid/content/Context;

    .line 87
    .line 88
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 89
    .line 90
    .line 91
    invoke-static {v5, v2}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageManagerAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    invoke-virtual {v4, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v4

    .line 99
    if-eqz v4, :cond_68

    .line 100
    .line 101
    array-length v4, v4

    .line 102
    if-lez v4, :cond_68

    .line 103
    .line 104
    goto :goto_ae

    .line 105
    :cond_68
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->initAndValidateUserStateIfNeedLocked(Landroid/os/UserHandle;)V

    .line 106
    .line 107
    .line 108
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 109
    .line 110
    .line 111
    move-result-object v4

    .line 112
    invoke-virtual {v0, v4}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->getGrantTimeReadLocked(Ljava/lang/Integer;)Ljava/util/Optional;

    .line 113
    .line 114
    .line 115
    move-result-object v4

    .line 116
    invoke-virtual {v4}, Ljava/util/Optional;->isPresent()Z

    .line 117
    .line 118
    .line 119
    move-result v4

    .line 120
    if-eqz v4, :cond_ae

    .line 121
    .line 122
    iget-object v4, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 123
    .line 124
    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 129
    .line 130
    .line 131
    :try_start_82
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    iget-object v4, v3, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->mUidToGrantTime:Ljava/util/Map;

    .line 136
    .line 137
    check-cast v4, Landroid/util/ArrayMap;

    .line 138
    .line 139
    invoke-virtual {v4, p2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    .line 141
    .line 142
    move-result-object p2

    .line 143
    check-cast p2, Ljava/time/Instant;

    .line 144
    .line 145
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager$UidToGrantTimeCache;->extractUserGrantTimeStateUseSharedNames(Landroid/os/UserHandle;)Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 146
    .line 147
    .line 148
    move-result-object p2

    .line 149
    iget-object v3, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mDatastore:Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;

    .line 150
    .line 151
    invoke-virtual {v3, p2, v2, v8}, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->writeForUser(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Landroid/os/UserHandle;I)V
    :try_end_99
    .catchall {:try_start_82 .. :try_end_99} :catchall_a3

    .line 152
    .line 153
    .line 154
    iget-object p2, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 155
    .line 156
    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 157
    .line 158
    .line 159
    move-result-object p2

    .line 160
    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 161
    .line 162
    .line 163
    goto :goto_ae

    .line 164
    :catchall_a3
    move-exception p0

    .line 165
    iget-object p1, v0, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 166
    .line 167
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 168
    .line 169
    .line 170
    move-result-object p1

    .line 171
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 172
    .line 173
    .line 174
    throw p0

    .line 175
    :cond_ae
    :goto_ae
    iget-object p2, p0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 176
    .line 177
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 178
    .line 179
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    new-instance v3, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator$$ExternalSyntheticLambda0;

    .line 183
    .line 184
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 185
    .line 186
    .line 187
    iput-object v0, v3, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 188
    .line 189
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 190
    .line 191
    .line 192
    invoke-virtual {p2, v3}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 193
    .line 194
    .line 195
    const-class p2, Landroid/os/UserManager;

    .line 196
    .line 197
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object p1

    .line 201
    check-cast p1, Landroid/os/UserManager;

    .line 202
    .line 203
    iget-object p2, p0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 204
    .line 205
    invoke-virtual {v2, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    move-result p2

    .line 209
    if-eqz p2, :cond_1b0

    .line 210
    .line 211
    invoke-virtual {p1, v2}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    .line 212
    .line 213
    .line 214
    move-result p1

    .line 215
    if-eqz p1, :cond_1b0

    .line 216
    .line 217
    iget-object p1, p0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 218
    .line 219
    new-instance p2, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator$$ExternalSyntheticLambda1;

    .line 220
    .line 221
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 222
    .line 223
    .line 224
    iput-object p0, p2, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;

    .line 225
    .line 226
    iput-object v1, p2, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    .line 227
    .line 228
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 229
    .line 230
    .line 231
    invoke-virtual {p1, p2}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 232
    .line 233
    .line 234
    return-void

    .line 235
    :cond_ea
    if-nez v9, :cond_1b0

    .line 236
    .line 237
    iget-object p1, p0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 238
    .line 239
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 240
    .line 241
    const/16 v3, 0x24

    .line 242
    .line 243
    if-lt p2, v3, :cond_182

    .line 244
    .line 245
    iget-object p2, p1, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 246
    .line 247
    const-string v3, "android.hardware.type.watch"

    .line 248
    .line 249
    invoke-virtual {p2, v3}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 250
    .line 251
    .line 252
    move-result p2

    .line 253
    if-eqz p2, :cond_101

    .line 254
    .line 255
    :goto_fe
    move v7, v8

    .line 256
    goto/16 :goto_185

    .line 257
    .line 258
    :cond_101
    const-wide/16 v3, 0x1000

    .line 259
    .line 260
    :try_start_103
    invoke-static {v3, v4}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 261
    .line 262
    .line 263
    move-result-object p2

    .line 264
    iget-object v3, p1, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 265
    .line 266
    invoke-static {v1, v2, p2, v3}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoUnchecked(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/pm/PackageManager$PackageInfoFlags;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 267
    .line 268
    .line 269
    move-result-object p2
    :try_end_10d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_103 .. :try_end_10d} :catch_185

    .line 270
    new-instance v3, Landroid/util/ArraySet;

    .line 271
    .line 272
    iget-object v4, p2, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 273
    .line 274
    invoke-direct {v3, v4}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    .line 275
    .line 276
    .line 277
    iget-object v4, p1, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 278
    .line 279
    invoke-static {v4}, Landroid/health/connect/HealthConnectManager;->getHealthPermissions(Landroid/content/Context;)Ljava/util/Set;

    .line 280
    .line 281
    .line 282
    move-result-object v4

    .line 283
    invoke-interface {v3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 284
    .line 285
    .line 286
    move-result-object v3

    .line 287
    new-instance v5, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper$$ExternalSyntheticLambda2;

    .line 288
    .line 289
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 290
    .line 291
    .line 292
    iput-object v4, v5, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper$$ExternalSyntheticLambda2;->f$0:Ljava/util/Set;

    .line 293
    .line 294
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 295
    .line 296
    .line 297
    invoke-interface {v3, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 298
    .line 299
    .line 300
    move-result-object v3

    .line 301
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 302
    .line 303
    .line 304
    move-result-object v4

    .line 305
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 306
    .line 307
    .line 308
    move-result-object v3

    .line 309
    check-cast v3, Ljava/util/List;

    .line 310
    .line 311
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 312
    .line 313
    .line 314
    move-result v4

    .line 315
    if-eqz v4, :cond_13d

    .line 316
    .line 317
    goto :goto_fe

    .line 318
    :cond_13d
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 319
    .line 320
    .line 321
    move-result v4

    .line 322
    const-string v5, "android.permission.health.READ_HEART_RATE"

    .line 323
    .line 324
    if-ne v4, v7, :cond_14b

    .line 325
    .line 326
    invoke-interface {v3, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 327
    .line 328
    .line 329
    move-result v4

    .line 330
    if-nez v4, :cond_160

    .line 331
    .line 332
    :cond_14b
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 333
    .line 334
    .line 335
    move-result v4

    .line 336
    const/4 v8, 0x2

    .line 337
    if-ne v4, v8, :cond_185

    .line 338
    .line 339
    invoke-interface {v3, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 340
    .line 341
    .line 342
    move-result v4

    .line 343
    if-eqz v4, :cond_185

    .line 344
    .line 345
    const-string v4, "android.permission.health.READ_HEALTH_DATA_IN_BACKGROUND"

    .line 346
    .line 347
    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 348
    .line 349
    .line 350
    move-result v4

    .line 351
    if-eqz v4, :cond_185

    .line 352
    .line 353
    :cond_160
    iget-object v4, p2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 354
    .line 355
    if-nez v4, :cond_165

    .line 356
    .line 357
    goto :goto_185

    .line 358
    :cond_165
    :try_start_165
    invoke-virtual {p1, v1, v2, v3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getHealthPermissionsFlags(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)Ljava/util/Map;

    .line 359
    .line 360
    .line 361
    move-result-object p1
    :try_end_169
    .catch Ljava/lang/IllegalArgumentException; {:try_start_165 .. :try_end_169} :catch_185

    .line 362
    iget-object p2, p2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 363
    .line 364
    iget p2, p2, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 365
    .line 366
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 367
    .line 368
    .line 369
    move-result-object v3

    .line 370
    new-instance v4, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper$$ExternalSyntheticLambda3;

    .line 371
    .line 372
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 373
    .line 374
    .line 375
    iput-object p1, v4, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper$$ExternalSyntheticLambda3;->f$0:Ljava/util/Map;

    .line 376
    .line 377
    iput p2, v4, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper$$ExternalSyntheticLambda3;->f$1:I

    .line 378
    .line 379
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 380
    .line 381
    .line 382
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    .line 383
    .line 384
    .line 385
    move-result v7

    .line 386
    goto :goto_185

    .line 387
    :cond_182
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 388
    .line 389
    .line 390
    :catch_185
    :cond_185
    :goto_185
    if-nez v7, :cond_188

    .line 391
    .line 392
    goto :goto_1b0

    .line 393
    :cond_188
    :try_start_188
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 394
    .line 395
    const-string p1, "Health permissions usage activity has been removed."

    .line 396
    .line 397
    invoke-virtual {p0, v1, p1, v2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->revokeAllHealthPermissions(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Z

    .line 398
    .line 399
    .line 400
    move-result p0

    .line 401
    if-eqz p0, :cond_1b0

    .line 402
    .line 403
    new-instance p0, Ljava/lang/StringBuilder;

    .line 404
    .line 405
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 406
    .line 407
    .line 408
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 409
    .line 410
    .line 411
    const-string p1, " for user: "

    .line 412
    .line 413
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 414
    .line 415
    .line 416
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 417
    .line 418
    .line 419
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 420
    .line 421
    .line 422
    move-result-object p0

    .line 423
    invoke-static {v6, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_188 .. :try_end_1a9} :catch_1aa

    .line 424
    .line 425
    .line 426
    goto :goto_1b0

    .line 427
    :catch_1aa
    move-exception p0

    .line 428
    const-string p1, "Revoking all health permissions failed"

    .line 429
    .line 430
    invoke-static {v6, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 431
    .line 432
    .line 433
    :cond_1b0
    :goto_1b0
    return-void

    .line 434
    :cond_1b1
    :goto_1b1
    const-string p0, "onReceive package change, can\'t extract info from the input intent"

    .line 435
    .line 436
    invoke-static {v6, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    .line 438
    .line 439
    return-void
.end method
