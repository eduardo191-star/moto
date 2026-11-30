.class public final Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;
.super Lcom/android/server/SystemService;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final TAG:Ljava/lang/String; = "AppSearchAppOpenEventIn"


# instance fields
.field private final mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

.field private final mAppOpenEventIndexerForceUpdateConfig:Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;

.field private final mAppOpenEventIndexersLocked:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/UserHandle;",
            "Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;",
            ">;"
        }
    .end annotation
.end field

.field final mCallback:Ljava/lang/Runnable;

.field private final mContext:Landroid/content/Context;

.field final mLocalService:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService$LocalService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAppOpenEventIndexersLocked(Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;)Ljava/util/Map;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexersLocked:Ljava/util/Map;

    .line 2
    .line 3
    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;)V
    .registers 4

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;Ljava/lang/Runnable;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;Ljava/lang/Runnable;)V
    .registers 5

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/ArrayMap;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexersLocked:Ljava/util/Map;

    .line 10
    .line 11
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-object v0, p1

    .line 15
    check-cast v0, Landroid/content/Context;

    .line 16
    .line 17
    iput-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mContext:Landroid/content/Context;

    .line 18
    .line 19
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    check-cast p2, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

    .line 23
    .line 24
    iput-object p2, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

    .line 25
    .line 26
    new-instance p1, Lcom/android/server/appsearch/appsindexer/FrameworkAppOpenEventIndexerForceUpdateConfig;

    .line 27
    .line 28
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexerForceUpdateConfig:Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;

    .line 32
    .line 33
    iput-object p3, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mCallback:Ljava/lang/Runnable;

    .line 34
    .line 35
    new-instance p1, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService$LocalService;

    .line 36
    .line 37
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    iput-object p0, p1, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService$LocalService;->this$0:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;

    .line 41
    .line 42
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 43
    .line 44
    .line 45
    iput-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mLocalService:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService$LocalService;

    .line 46
    .line 47
    return-void
.end method

.method private getOrCreateUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;
    .registers 10

    .line 1
    const-string v0, "Error while creating AppOpenEventIndexerUserInstance for "

    .line 2
    .line 3
    const-string v1, "Creating AppOpenEventIndexerUserInstance for "

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexersLocked:Ljava/util/Map;

    .line 6
    .line 7
    monitor-enter v2

    .line 8
    :try_start_7
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    iget-object v3, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexersLocked:Ljava/util/Map;

    .line 12
    .line 13
    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    check-cast v3, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;

    .line 18
    .line 19
    if-nez v3, :cond_7d

    .line 20
    .line 21
    sget-boolean v4, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 22
    .line 23
    if-eqz v4, :cond_2c

    .line 24
    .line 25
    const-string v4, "AppSearchAppOpenEventIn"

    .line 26
    .line 27
    new-instance v5, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_29
    .catchall {:try_start_7 .. :try_end_29} :catchall_2a

    .line 40
    .line 41
    .line 42
    goto :goto_2c

    .line 43
    :catchall_2a
    move-exception p0

    .line 44
    goto :goto_7f

    .line 45
    :cond_2c
    :goto_2c
    :try_start_2c
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    iget-object v4, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mContext:Landroid/content/Context;

    .line 50
    .line 51
    invoke-interface {v1, v4, p1}, Landroid/app/appsearch/AppSearchEnvironment;->createContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-interface {v1, v4, p1}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    new-instance v5, Ljava/io/File;

    .line 60
    .line 61
    const-string v6, "app-open-events"

    .line 62
    .line 63
    invoke-direct {v5, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;

    .line 67
    .line 68
    iget-object v6, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexerForceUpdateConfig:Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;

    .line 69
    .line 70
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 80
    .line 81
    .line 82
    move-result-object v7

    .line 83
    invoke-interface {v7}, Landroid/app/appsearch/AppSearchEnvironment;->createSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 84
    .line 85
    .line 86
    move-result-object v7

    .line 87
    invoke-static {v4, v5, v1, v6, v7}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->createInstance(Landroid/content/Context;Ljava/io/File;Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;Ljava/util/concurrent/ExecutorService;)Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;

    .line 88
    .line 89
    .line 90
    move-result-object v3

    .line 91
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexersLocked:Ljava/util/Map;

    .line 92
    .line 93
    invoke-interface {p0, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 97
    .line 98
    .line 99
    new-instance p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda1;

    .line 100
    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    .line 103
    .line 104
    invoke-virtual {v3, p0}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->startAsync(Ljava/lang/Runnable;)V
    :try_end_6a
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2c .. :try_end_6a} :catch_6b
    .catchall {:try_start_2c .. :try_end_6a} :catchall_2a

    .line 105
    .line 106
    .line 107
    goto :goto_7d

    .line 108
    :catch_6b
    move-exception p0

    .line 109
    :try_start_6c
    const-string v1, "AppSearchAppOpenEventIn"

    .line 110
    .line 111
    new-instance v4, Ljava/lang/StringBuilder;

    .line 112
    .line 113
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 124
    .line 125
    .line 126
    :cond_7d
    :goto_7d
    monitor-exit v2

    .line 127
    return-object v3

    .line 128
    :goto_7f
    monitor-exit v2
    :try_end_80
    .catchall {:try_start_6c .. :try_end_80} :catchall_2a

    .line 129
    throw p0
.end method


# virtual methods
.method public dumpAppOpenEventIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;)V
    .registers 7

    .line 1
    const-string v0, "AppOpenEventIndexerUserInstance is not created for "

    .line 2
    .line 3
    :try_start_2
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexersLocked:Ljava/util/Map;

    .line 10
    .line 11
    monitor-enter v1
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_b} :catch_3f

    .line 12
    :try_start_b
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexersLocked:Ljava/util/Map;

    .line 13
    .line 14
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    check-cast p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;

    .line 19
    .line 20
    if-eqz p0, :cond_2b

    .line 21
    .line 22
    new-instance p1, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    const-string v0, "last_update_timestamp_millis: "

    .line 25
    .line 26
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;

    .line 30
    .line 31
    iget-wide v2, p0, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J

    .line 32
    .line 33
    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    goto :goto_3a

    .line 44
    :cond_2b
    new-instance p0, Ljava/lang/StringBuilder;

    .line 45
    .line 46
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    :goto_3a
    monitor-exit v1

    .line 60
    return-void

    .line 61
    :catchall_3c
    move-exception p0

    .line 62
    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_b .. :try_end_3e} :catchall_3c

    .line 63
    :try_start_3e
    throw p0
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_3e .. :try_end_3f} :catch_3f

    .line 64
    :catch_3f
    move-exception p0

    .line 65
    const-string p1, "AppSearchAppOpenEventIn"

    .line 66
    .line 67
    const-string p2, "AppOpenEventIndexerManagerService.dumpAppOpenEventIndexerForUser() failed "

    .line 68
    .line 69
    invoke-static {p1, p2, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 70
    .line 71
    .line 72
    return-void
.end method

.method public onStart()V
    .registers 2

    .line 1
    const-class v0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService$LocalService;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mLocalService:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService$LocalService;

    .line 4
    .line 5
    invoke-static {v0, p0}, Lcom/android/server/LocalManagerRegistry;->addManager(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public onUserStopping(Lcom/android/server/SystemService$TargetUser;)V
    .registers 6

    .line 1
    const-string v0, "Failed to shutdown app open event indexer for "

    .line 2
    .line 3
    :try_start_2
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexersLocked:Ljava/util/Map;

    .line 11
    .line 12
    monitor-enter v1
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_c} :catch_37

    .line 13
    :try_start_c
    iget-object v2, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexersLocked:Ljava/util/Map;

    .line 14
    .line 15
    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    check-cast v2, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;

    .line 20
    .line 21
    if-eqz v2, :cond_33

    .line 22
    .line 23
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexersLocked:Ljava/util/Map;

    .line 24
    .line 25
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_c .. :try_end_1b} :catchall_1f

    .line 26
    .line 27
    .line 28
    :try_start_1b
    invoke-virtual {v2}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->shutdown()V
    :try_end_1e
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_1e} :catch_21
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    .line 29
    .line 30
    .line 31
    goto :goto_33

    .line 32
    :catchall_1f
    move-exception p0

    .line 33
    goto :goto_35

    .line 34
    :catch_21
    move-exception p0

    .line 35
    :try_start_22
    const-string v2, "AppSearchAppOpenEventIn"

    .line 36
    .line 37
    new-instance v3, Ljava/lang/StringBuilder;

    .line 38
    .line 39
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    invoke-static {v2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    .line 51
    .line 52
    :cond_33
    :goto_33
    monitor-exit v1

    .line 53
    goto :goto_3f

    .line 54
    :goto_35
    monitor-exit v1
    :try_end_36
    .catchall {:try_start_22 .. :try_end_36} :catchall_1f

    .line 55
    :try_start_36
    throw p0
    :try_end_37
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_37} :catch_37

    .line 56
    :catch_37
    move-exception p0

    .line 57
    const-string p1, "AppSearchAppOpenEventIn"

    .line 58
    .line 59
    const-string v0, "AppOpenEventIndexerManagerService.onUserStopping() failed "

    .line 60
    .line 61
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 62
    .line 63
    .line 64
    :goto_3f
    return-void
.end method

.method public onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->mAppOpenEventIndexersLocked:Ljava/util/Map;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->getOrCreateUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    if-eqz p0, :cond_1b

    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->schedulePeriodicUpdate()V
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_10} :catch_13
    .catchall {:try_start_3 .. :try_end_10} :catchall_11

    .line 15
    .line 16
    .line 17
    goto :goto_1b

    .line 18
    :catchall_11
    move-exception p0

    .line 19
    goto :goto_1d

    .line 20
    :catch_13
    move-exception p0

    .line 21
    :try_start_14
    const-string p1, "AppSearchAppOpenEventIn"

    .line 22
    .line 23
    const-string v1, "AppOpenEventIndexerManagerService.onUserUnlocking() failed"

    .line 24
    .line 25
    invoke-static {p1, v1, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 26
    .line 27
    .line 28
    :cond_1b
    :goto_1b
    monitor-exit v0

    .line 29
    return-void

    .line 30
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_14 .. :try_end_1e} :catchall_11

    .line 31
    throw p0
.end method
