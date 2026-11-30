.class public final Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;
.super Lcom/android/server/SystemService;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final TAG:Ljava/lang/String; = "AppSearchAppsIndexerManagerS"


# instance fields
.field private final mAppsIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

.field private final mAppsIndexerForceUpdateConfig:Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;

.field private final mContext:Landroid/content/Context;

.field private final mLocalService:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$LocalService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;)Landroid/content/Context;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLocalService(Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;)Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$LocalService;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->mLocalService:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$LocalService;

    .line 2
    .line 3
    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-object v0, p1

    .line 8
    check-cast v0, Landroid/content/Context;

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->mContext:Landroid/content/Context;

    .line 11
    .line 12
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    check-cast p2, Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

    .line 16
    .line 17
    iput-object p2, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->mAppsIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

    .line 18
    .line 19
    new-instance p1, Lcom/android/server/appsearch/appsindexer/FrameworkAppsIndexerForceUpdateConfig;

    .line 20
    .line 21
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->mAppsIndexerForceUpdateConfig:Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;

    .line 25
    .line 26
    new-instance p1, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$LocalService;

    .line 27
    .line 28
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->mLocalService:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$LocalService;

    .line 32
    .line 33
    return-void
.end method

.method private registerReceivers()V
    .registers 4

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const-string v1, "android.intent.action.PACKAGE_FULLY_REMOVED"

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    const-string v1, "android.intent.action.LOCALE_CHANGED"

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    const-string v1, "package"

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->mContext:Landroid/content/Context;

    .line 37
    .line 38
    new-instance v2, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$AppsProviderChangedReceiver;

    .line 39
    .line 40
    invoke-direct {v2, p0}, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$AppsProviderChangedReceiver;-><init>(Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;)V

    .line 41
    .line 42
    .line 43
    const/4 p0, 0x0

    .line 44
    invoke-virtual {v1, v2, v0, p0, p0}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 45
    .line 46
    .line 47
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 48
    .line 49
    if-eqz p0, :cond_39

    .line 50
    .line 51
    const-string p0, "AppSearchAppsIndexerManagerS"

    .line 52
    .line 53
    const-string v0, "Registered receiver for package events"

    .line 54
    .line 55
    invoke-static {p0, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    :cond_39
    return-void
.end method


# virtual methods
.method public dumpAppsIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;)V
    .registers 5

    .line 1
    const-string p0, "AppsIndexerUserInstance is not created for "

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
    invoke-static {}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->getInstance()Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    iget-object v1, v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->mInstancesLocked:Ljava/util/Map;

    .line 17
    .line 18
    monitor-enter v1
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_12} :catch_42

    .line 19
    :try_start_12
    iget-object v0, v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->mInstancesLocked:Ljava/util/Map;

    .line 20
    .line 21
    check-cast v0, Landroid/util/ArrayMap;

    .line 22
    .line 23
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    check-cast v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;

    .line 28
    .line 29
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_12 .. :try_end_1d} :catchall_3f

    .line 30
    if-eqz v0, :cond_2f

    .line 31
    .line 32
    :try_start_1f
    new-instance p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda2;

    .line 33
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    .line 36
    .line 37
    iput-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;

    .line 38
    .line 39
    iput-object p2, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance$$ExternalSyntheticLambda2;->f$1:Ljava/io/PrintWriter;

    .line 40
    .line 41
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstance;->executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :cond_2f
    new-instance v0, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_3e
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_3e} :catch_42

    .line 61
    .line 62
    .line 63
    return-void

    .line 64
    :catchall_3f
    move-exception p0

    .line 65
    :try_start_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    .line 66
    :try_start_41
    throw p0
    :try_end_42
    .catch Ljava/lang/RuntimeException; {:try_start_41 .. :try_end_42} :catch_42

    .line 67
    :catch_42
    move-exception p0

    .line 68
    const-string p1, "AppSearchAppsIndexerManagerS"

    .line 69
    .line 70
    const-string p2, "AppsIndexerManagerService.dumpAppsIndexerForUser() failed "

    .line 71
    .line 72
    invoke-static {p1, p2, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    .line 74
    .line 75
    return-void
.end method

.method public onStart()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->registerReceivers()V

    .line 2
    .line 3
    .line 4
    const-class v0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$LocalService;

    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->mLocalService:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$LocalService;

    .line 7
    .line 8
    invoke-static {v0, p0}, Lcom/android/server/LocalManagerRegistry;->addManager(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public onUserStopping(Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    .line 1
    :try_start_0
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-static {}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->getInstance()Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->removeInstance(Landroid/os/UserHandle;)V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_e} :catch_f

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :catch_f
    move-exception p0

    .line 17
    const-string p1, "AppSearchAppsIndexerManagerS"

    .line 18
    .line 19
    const-string v0, "AppsIndexerManagerService.onUserStopping() failed "

    .line 20
    .line 21
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V
    .registers 6

    .line 1
    const-string v0, "AppSearchAppsIndexerManagerS"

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
    invoke-static {}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->getInstance()Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    iget-object v2, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->mContext:Landroid/content/Context;

    .line 15
    .line 16
    iget-object v3, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->mAppsIndexerConfig:Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;

    .line 17
    .line 18
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->mAppsIndexerForceUpdateConfig:Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;

    .line 19
    .line 20
    invoke-virtual {v1, v2, p1, v3, p0}, Lcom/android/server/appsearch/appsindexer/AppsIndexerUserInstanceManager;->handleUserUnlock(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;)V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_16} :catch_19
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2 .. :try_end_16} :catch_17

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :catch_17
    move-exception p0

    .line 25
    goto :goto_1b

    .line 26
    :catch_19
    move-exception p0

    .line 27
    goto :goto_21

    .line 28
    :goto_1b
    const-string p1, "Error while start Apps Indexer"

    .line 29
    .line 30
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 31
    .line 32
    .line 33
    goto :goto_26

    .line 34
    :goto_21
    const-string p1, "AppsIndexerManagerService.onUserUnlocking() failed "

    .line 35
    .line 36
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 37
    .line 38
    .line 39
    :goto_26
    return-void
.end method
