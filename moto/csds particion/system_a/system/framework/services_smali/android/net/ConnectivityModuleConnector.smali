.class public Landroid/net/ConnectivityModuleConnector;
.super Ljava/lang/Object;
.source "ConnectivityModuleConnector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/ConnectivityModuleConnector$DependenciesImpl;,
        Landroid/net/ConnectivityModuleConnector$Dependencies;,
        Landroid/net/ConnectivityModuleConnector$ModuleServiceConnection;,
        Landroid/net/ConnectivityModuleConnector$ModuleServiceCallback;,
        Landroid/net/ConnectivityModuleConnector$ConnectivityModuleHealthListener;
    }
.end annotation


# static fields
.field private static final CONFIG_ALWAYS_RATELIMIT_NETWORKSTACK_CRASH:Ljava/lang/String; = "always_ratelimit_networkstack_crash"

.field private static final CONFIG_MIN_CRASH_INTERVAL_MS:Ljava/lang/String; = "min_crash_interval"

.field private static final CONFIG_MIN_UPTIME_BEFORE_CRASH_MS:Ljava/lang/String; = "min_uptime_before_crash"

.field private static final DEFAULT_MIN_CRASH_INTERVAL_MS:J = 0x1499700L

.field private static final DEFAULT_MIN_UPTIME_BEFORE_CRASH_MS:J = 0x1b7740L

.field private static final IN_PROCESS_SUFFIX:Ljava/lang/String; = ".InProcess"

.field private static final PREFS_FILE:Ljava/lang/String; = "ConnectivityModuleConnector.xml"

.field private static final PREF_KEY_LAST_CRASH_TIME:Ljava/lang/String; = "lastcrash_time"

.field private static final TAG:Ljava/lang/String;

.field private static sInstance:Landroid/net/ConnectivityModuleConnector;


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/ConnectivityModuleConnector$Dependencies;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mHealthListeners:Landroid/util/ArraySet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mHealthListeners"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/net/ConnectivityModuleConnector$ConnectivityModuleHealthListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$mlogi(Landroid/net/ConnectivityModuleConnector;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/ConnectivityModuleConnector;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeCrashWithTerribleFailure(Landroid/net/ConnectivityModuleConnector;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/ConnectivityModuleConnector;->maybeCrashWithTerribleFailure(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcheckModuleServicePermission(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Landroid/net/ConnectivityModuleConnector;->checkModuleServicePermission(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 51
    const-class v0, Landroid/net/ConnectivityModuleConnector;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/ConnectivityModuleConnector;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 81
    new-instance v0, Landroid/net/ConnectivityModuleConnector$DependenciesImpl;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/ConnectivityModuleConnector$DependenciesImpl;-><init>(Landroid/net/ConnectivityModuleConnector$DependenciesImpl-IA;)V

    invoke-direct {p0, v0}, Landroid/net/ConnectivityModuleConnector;-><init>(Landroid/net/ConnectivityModuleConnector$Dependencies;)V

    .line 82
    return-void
.end method

.method constructor <init>(Landroid/net/ConnectivityModuleConnector$Dependencies;)V
    .registers 3
    .param p1, "deps"    # Landroid/net/ConnectivityModuleConnector$Dependencies;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/net/ConnectivityModuleConnector;->mHealthListeners:Landroid/util/ArraySet;

    .line 86
    iput-object p1, p0, Landroid/net/ConnectivityModuleConnector;->mDeps:Landroid/net/ConnectivityModuleConnector$Dependencies;

    .line 87
    return-void
.end method

.method private static checkModuleServicePermission(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;Ljava/lang/String;)V
    .registers 7
    .param p0, "pm"    # Landroid/content/pm/PackageManager;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "comp"    # Landroid/content/ComponentName;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "servicePermissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 288
    nop

    .line 289
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 290
    .local v0, "hasPermission":I
    if-nez v0, :cond_c

    .line 294
    return-void

    .line 291
    :cond_c
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Networking module does not have permission "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static declared-synchronized getInstance()Landroid/net/ConnectivityModuleConnector;
    .registers 2

    const-class v0, Landroid/net/ConnectivityModuleConnector;

    monitor-enter v0

    .line 93
    :try_start_3
    sget-object v1, Landroid/net/ConnectivityModuleConnector;->sInstance:Landroid/net/ConnectivityModuleConnector;

    if-nez v1, :cond_11

    .line 94
    new-instance v1, Landroid/net/ConnectivityModuleConnector;

    invoke-direct {v1}, Landroid/net/ConnectivityModuleConnector;-><init>()V

    sput-object v1, Landroid/net/ConnectivityModuleConnector;->sInstance:Landroid/net/ConnectivityModuleConnector;

    goto :goto_11

    .line 92
    :catchall_f
    move-exception v1

    goto :goto_15

    .line 96
    :cond_11
    :goto_11
    sget-object v1, Landroid/net/ConnectivityModuleConnector;->sInstance:Landroid/net/ConnectivityModuleConnector;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_f

    monitor-exit v0

    return-object v1

    .line 92
    :goto_15
    monitor-exit v0

    throw v1
.end method

.method private getSharedPreferences()Landroid/content/SharedPreferences;
    .registers 5
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 354
    :try_start_0
    new-instance v0, Ljava/io/File;

    .line 355
    const/4 v1, 0x0

    invoke-static {v1}, Landroid/os/Environment;->getDataSystemDeDirectory(I)Ljava/io/File;

    move-result-object v2

    const-string v3, "ConnectivityModuleConnector.xml"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 356
    .local v0, "prefsFile":Ljava/io/File;
    iget-object v2, p0, Landroid/net/ConnectivityModuleConnector;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object v2

    .line 357
    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/io/File;I)Landroid/content/SharedPreferences;

    move-result-object v1
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    .line 356
    return-object v1

    .line 358
    .end local v0    # "prefsFile":Ljava/io/File;
    :catchall_17
    move-exception v0

    .line 359
    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "Error loading shared preferences"

    invoke-direct {p0, v1, v0}, Landroid/net/ConnectivityModuleConnector;->logWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 360
    const/4 v1, 0x0

    return-object v1
.end method

.method private log(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 384
    sget-object v0, Landroid/net/ConnectivityModuleConnector;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    return-void
.end method

.method private logWtf(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p1, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "e"    # Ljava/lang/Throwable;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 388
    sget-object v0, Landroid/net/ConnectivityModuleConnector;->TAG:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 389
    sget-object v0, Landroid/net/ConnectivityModuleConnector;->TAG:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 390
    return-void
.end method

.method private loge(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4
    .param p1, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "e"    # Ljava/lang/Throwable;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 393
    sget-object v0, Landroid/net/ConnectivityModuleConnector;->TAG:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 394
    return-void
.end method

.method private logi(Ljava/lang/String;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 397
    sget-object v0, Landroid/net/ConnectivityModuleConnector;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    return-void
.end method

.method private declared-synchronized maybeCrashWithTerribleFailure(Ljava/lang/String;Ljava/lang/String;)V
    .registers 26
    .param p1, "message"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    monitor-enter p0

    .line 298
    const/4 v0, 0x0

    :try_start_8
    invoke-direct {v1, v2, v0}, Landroid/net/ConnectivityModuleConnector;->logWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 300
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 301
    .local v4, "uptime":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 302
    .local v6, "now":J
    const-string v0, "connectivity"

    const-string/jumbo v8, "min_crash_interval"

    const-wide/32 v9, 0x1499700

    invoke-static {v0, v8, v9, v10}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v8

    .line 304
    .local v8, "minCrashIntervalMs":J
    const-string v0, "connectivity"

    const-string/jumbo v10, "min_uptime_before_crash"

    const-wide/32 v11, 0x1b7740

    invoke-static {v0, v10, v11, v12}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v10

    .line 306
    .local v10, "minUptimeBeforeCrash":J
    const-string v0, "connectivity"

    const-string v12, "always_ratelimit_networkstack_crash"

    const/4 v13, 0x0

    invoke-static {v0, v12, v13}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    move v12, v0

    .line 309
    .local v12, "alwaysRatelimit":Z
    invoke-direct/range {p0 .. p0}, Landroid/net/ConnectivityModuleConnector;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    move-object v14, v0

    .line 310
    .local v14, "prefs":Landroid/content/SharedPreferences;
    invoke-direct {v1, v14}, Landroid/net/ConnectivityModuleConnector;->tryGetLastCrashTime(Landroid/content/SharedPreferences;)J

    move-result-wide v15

    .line 323
    .local v15, "lastCrashTime":J
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    const/16 v17, 0x1

    if-eqz v0, :cond_49

    if-nez v12, :cond_49

    move/from16 v0, v17

    goto :goto_4a

    :cond_49
    move v0, v13

    :goto_4a
    move/from16 v18, v0

    .line 324
    .local v18, "alwaysCrash":Z
    cmp-long v0, v4, v10

    if-gez v0, :cond_53

    move/from16 v0, v17

    goto :goto_54

    :cond_53
    move v0, v13

    :goto_54
    move/from16 v19, v0

    .line 325
    .local v19, "justBooted":Z
    const-wide/16 v20, 0x0

    cmp-long v0, v15, v20

    if-eqz v0, :cond_63

    cmp-long v0, v15, v6

    if-gez v0, :cond_63

    move/from16 v0, v17

    goto :goto_64

    :cond_63
    move v0, v13

    :goto_64
    move/from16 v20, v0

    .line 326
    .local v20, "haveLastCrashTime":Z
    if-eqz v20, :cond_70

    add-long v21, v15, v8

    cmp-long v0, v6, v21

    if-gez v0, :cond_70

    move/from16 v13, v17

    .line 328
    .local v13, "haveKnownRecentCrash":Z
    :cond_70
    if-nez v18, :cond_a6

    if-nez v19, :cond_76

    if-eqz v13, :cond_77

    :cond_76
    goto :goto_7a

    :cond_77
    move-wide/from16 v21, v4

    goto :goto_a8

    .line 340
    :goto_7a
    if-eqz v3, :cond_a2

    .line 342
    move-wide/from16 v21, v4

    .end local v4    # "uptime":J
    .local v21, "uptime":J
    iget-object v4, v1, Landroid/net/ConnectivityModuleConnector;->mHealthListeners:Landroid/util/ArraySet;

    monitor-enter v4
    :try_end_81
    .catchall {:try_start_8 .. :try_end_81} :catchall_9d

    .line 343
    :try_start_81
    new-instance v0, Landroid/util/ArraySet;

    iget-object v5, v1, Landroid/net/ConnectivityModuleConnector;->mHealthListeners:Landroid/util/ArraySet;

    invoke-direct {v0, v5}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 344
    .local v0, "listeners":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/net/ConnectivityModuleConnector$ConnectivityModuleHealthListener;>;"
    monitor-exit v4
    :try_end_89
    .catchall {:try_start_81 .. :try_end_89} :catchall_9f

    .line 345
    :try_start_89
    invoke-virtual {v0}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/ConnectivityModuleConnector$ConnectivityModuleHealthListener;

    .line 346
    .local v5, "listener":Landroid/net/ConnectivityModuleConnector$ConnectivityModuleHealthListener;
    invoke-interface {v5, v3}, Landroid/net/ConnectivityModuleConnector$ConnectivityModuleHealthListener;->onNetworkStackFailure(Ljava/lang/String;)V
    :try_end_9c
    .catchall {:try_start_89 .. :try_end_9c} :catchall_9d

    .line 347
    .end local v5    # "listener":Landroid/net/ConnectivityModuleConnector$ConnectivityModuleHealthListener;
    goto :goto_8d

    .line 297
    .end local v0    # "listeners":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/net/ConnectivityModuleConnector$ConnectivityModuleHealthListener;>;"
    .end local v6    # "now":J
    .end local v8    # "minCrashIntervalMs":J
    .end local v10    # "minUptimeBeforeCrash":J
    .end local v12    # "alwaysRatelimit":Z
    .end local v13    # "haveKnownRecentCrash":Z
    .end local v14    # "prefs":Landroid/content/SharedPreferences;
    .end local v15    # "lastCrashTime":J
    .end local v18    # "alwaysCrash":Z
    .end local v19    # "justBooted":Z
    .end local v20    # "haveLastCrashTime":Z
    .end local v21    # "uptime":J
    .end local p0    # "this":Landroid/net/ConnectivityModuleConnector;
    .end local p1    # "message":Ljava/lang/String;
    .end local p2    # "packageName":Ljava/lang/String;
    :catchall_9d
    move-exception v0

    goto :goto_b1

    .line 344
    .restart local v6    # "now":J
    .restart local v8    # "minCrashIntervalMs":J
    .restart local v10    # "minUptimeBeforeCrash":J
    .restart local v12    # "alwaysRatelimit":Z
    .restart local v13    # "haveKnownRecentCrash":Z
    .restart local v14    # "prefs":Landroid/content/SharedPreferences;
    .restart local v15    # "lastCrashTime":J
    .restart local v18    # "alwaysCrash":Z
    .restart local v19    # "justBooted":Z
    .restart local v20    # "haveLastCrashTime":Z
    .restart local v21    # "uptime":J
    .restart local p1    # "message":Ljava/lang/String;
    .restart local p2    # "packageName":Ljava/lang/String;
    :catchall_9f
    move-exception v0

    :try_start_a0
    monitor-exit v4
    :try_end_a1
    .catchall {:try_start_a0 .. :try_end_a1} :catchall_9f

    :try_start_a1
    throw v0
    :try_end_a2
    .catchall {:try_start_a1 .. :try_end_a2} :catchall_9d

    .line 340
    .end local v21    # "uptime":J
    .restart local v4    # "uptime":J
    :cond_a2
    move-wide/from16 v21, v4

    .line 349
    .end local v4    # "uptime":J
    .restart local v21    # "uptime":J
    :cond_a4
    monitor-exit p0

    return-void

    .line 328
    .end local v21    # "uptime":J
    .restart local v4    # "uptime":J
    .restart local p0    # "this":Landroid/net/ConnectivityModuleConnector;
    :cond_a6
    move-wide/from16 v21, v4

    .line 334
    .end local v4    # "uptime":J
    .restart local v21    # "uptime":J
    :goto_a8
    :try_start_a8
    invoke-direct {v1, v14, v6, v7}, Landroid/net/ConnectivityModuleConnector;->tryWriteLastCrashTime(Landroid/content/SharedPreferences;J)V

    .line 335
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b1
    .catchall {:try_start_a8 .. :try_end_b1} :catchall_9d

    .line 297
    .end local v6    # "now":J
    .end local v8    # "minCrashIntervalMs":J
    .end local v10    # "minUptimeBeforeCrash":J
    .end local v12    # "alwaysRatelimit":Z
    .end local v13    # "haveKnownRecentCrash":Z
    .end local v14    # "prefs":Landroid/content/SharedPreferences;
    .end local v15    # "lastCrashTime":J
    .end local v18    # "alwaysCrash":Z
    .end local v19    # "justBooted":Z
    .end local v20    # "haveLastCrashTime":Z
    .end local v21    # "uptime":J
    .end local p0    # "this":Landroid/net/ConnectivityModuleConnector;
    .end local p1    # "message":Ljava/lang/String;
    .end local p2    # "packageName":Ljava/lang/String;
    :goto_b1
    monitor-exit p0

    throw v0
.end method

.method private tryGetLastCrashTime(Landroid/content/SharedPreferences;)J
    .registers 6
    .param p1, "prefs"    # Landroid/content/SharedPreferences;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 365
    const-wide/16 v0, 0x0

    if-nez p1, :cond_5

    return-wide v0

    .line 367
    :cond_5
    :try_start_5
    const-string/jumbo v2, "lastcrash_time"

    invoke-interface {p1, v2, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_d

    return-wide v0

    .line 368
    :catchall_d
    move-exception v2

    .line 369
    .local v2, "e":Ljava/lang/Throwable;
    const-string v3, "Error getting last crash time"

    invoke-direct {p0, v3, v2}, Landroid/net/ConnectivityModuleConnector;->logWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 370
    return-wide v0
.end method

.method private tryWriteLastCrashTime(Landroid/content/SharedPreferences;J)V
    .registers 6
    .param p1, "prefs"    # Landroid/content/SharedPreferences;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "value"    # J

    .line 375
    if-nez p1, :cond_3

    return-void

    .line 377
    :cond_3
    :try_start_3
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string/jumbo v1, "lastcrash_time"

    invoke-interface {v0, v1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_12

    .line 380
    goto :goto_18

    .line 378
    :catchall_12
    move-exception v0

    .line 379
    .local v0, "e":Ljava/lang/Throwable;
    const-string v1, "Error writing last crash time"

    invoke-direct {p0, v1, v0}, Landroid/net/ConnectivityModuleConnector;->logWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 381
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_18
    return-void
.end method


# virtual methods
.method public init(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 104
    const-string v0, "Network stack init"

    invoke-direct {p0, v0}, Landroid/net/ConnectivityModuleConnector;->log(Ljava/lang/String;)V

    .line 105
    iput-object p1, p0, Landroid/net/ConnectivityModuleConnector;->mContext:Landroid/content/Context;

    .line 106
    return-void
.end method

.method public registerHealthListener(Landroid/net/ConnectivityModuleConnector$ConnectivityModuleHealthListener;)V
    .registers 4
    .param p1, "listener"    # Landroid/net/ConnectivityModuleConnector$ConnectivityModuleHealthListener;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 192
    iget-object v0, p0, Landroid/net/ConnectivityModuleConnector;->mHealthListeners:Landroid/util/ArraySet;

    monitor-enter v0

    .line 193
    :try_start_3
    iget-object v1, p0, Landroid/net/ConnectivityModuleConnector;->mHealthListeners:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 194
    monitor-exit v0

    .line 195
    return-void

    .line 194
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public startModuleService(Ljava/lang/String;Ljava/lang/String;Landroid/net/ConnectivityModuleConnector$ModuleServiceCallback;)V
    .registers 11
    .param p1, "serviceIntentBaseAction"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "servicePermissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "callback"    # Landroid/net/ConnectivityModuleConnector$ModuleServiceCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Starting networking module "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/ConnectivityModuleConnector;->log(Ljava/lang/String;)V

    .line 216
    iget-object v0, p0, Landroid/net/ConnectivityModuleConnector;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 219
    .local v0, "pm":Landroid/content/pm/PackageManager;
    iget-object v1, p0, Landroid/net/ConnectivityModuleConnector;->mDeps:Landroid/net/ConnectivityModuleConnector$Dependencies;

    const/4 v2, 0x1

    invoke-interface {v1, v0, p1, p2, v2}, Landroid/net/ConnectivityModuleConnector$Dependencies;->getModuleServiceIntent(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v1

    .line 223
    .local v1, "intent":Landroid/content/Intent;
    if-nez v1, :cond_30

    .line 224
    iget-object v2, p0, Landroid/net/ConnectivityModuleConnector;->mDeps:Landroid/net/ConnectivityModuleConnector$Dependencies;

    const/4 v3, 0x0

    invoke-interface {v2, v0, p1, p2, v3}, Landroid/net/ConnectivityModuleConnector$Dependencies;->getModuleServiceIntent(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v1

    .line 226
    const-string v2, "Starting networking module in network_stack process"

    invoke-direct {p0, v2}, Landroid/net/ConnectivityModuleConnector;->log(Ljava/lang/String;)V

    goto :goto_35

    .line 228
    :cond_30
    const-string v2, "Starting networking module in system_server process"

    invoke-direct {p0, v2}, Landroid/net/ConnectivityModuleConnector;->log(Ljava/lang/String;)V

    .line 231
    :goto_35
    const/4 v2, 0x0

    if-nez v1, :cond_3e

    .line 232
    const-string v3, "Could not resolve the networking module"

    invoke-direct {p0, v3, v2}, Landroid/net/ConnectivityModuleConnector;->maybeCrashWithTerribleFailure(Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    return-void

    .line 236
    :cond_3e
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 240
    .local v3, "packageName":Ljava/lang/String;
    iget-object v4, p0, Landroid/net/ConnectivityModuleConnector;->mContext:Landroid/content/Context;

    new-instance v5, Landroid/net/ConnectivityModuleConnector$ModuleServiceConnection;

    invoke-direct {v5, p0, v3, p3, v2}, Landroid/net/ConnectivityModuleConnector$ModuleServiceConnection;-><init>(Landroid/net/ConnectivityModuleConnector;Ljava/lang/String;Landroid/net/ConnectivityModuleConnector$ModuleServiceCallback;Landroid/net/ConnectivityModuleConnector$ModuleServiceConnection-IA;)V

    const/16 v2, 0x41

    sget-object v6, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v4, v1, v5, v2, v6}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    move-result v2

    if-nez v2, :cond_6c

    .line 243
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not bind to networking module in-process, or in app with "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v3}, Landroid/net/ConnectivityModuleConnector;->maybeCrashWithTerribleFailure(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    return-void

    .line 249
    :cond_6c
    const-string v2, "Networking module service start requested"

    invoke-direct {p0, v2}, Landroid/net/ConnectivityModuleConnector;->log(Ljava/lang/String;)V

    .line 250
    return-void
.end method
