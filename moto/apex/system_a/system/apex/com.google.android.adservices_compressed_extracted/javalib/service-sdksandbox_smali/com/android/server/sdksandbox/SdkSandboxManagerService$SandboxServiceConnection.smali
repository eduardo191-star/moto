.class Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;
.super Ljava/lang/Object;
.source "SdkSandboxManagerService.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SandboxServiceConnection"
.end annotation


# instance fields
.field private final mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

.field private mSandboxLatencyInfo:Landroid/app/sdksandbox/SandboxLatencyInfo;

.field private final mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

.field final synthetic this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;


# direct methods
.method public static synthetic $r8$lambda$2hOB49KbKK1838V65iNG2zF5dMk(Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;Lcom/android/sdksandbox/ISdkSandboxService;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->lambda$onServiceConnected$0(Lcom/android/sdksandbox/ISdkSandboxService;)V

    return-void
.end method

.method public static synthetic $r8$lambda$49rvjppWiubGmlEgjrJJyStz0Y4(Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->lambda$onSandboxConnected$1()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;Lcom/android/server/sdksandbox/CallingInfo;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
    .registers 5

    .line 1432
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1433
    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    .line 1434
    iput-object p3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    .line 1435
    iput-object p4, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mSandboxLatencyInfo:Landroid/app/sdksandbox/SandboxLatencyInfo;

    return-void
.end method

.method private clearAndGetSandboxBindingCallbacks()Ljava/util/ArrayList;
    .registers 4

    .line 1542
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmLock(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1543
    :try_start_7
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmSandboxBindingCallbacks(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/util/ArrayMap;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 1544
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmSandboxBindingCallbacks(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/util/ArrayMap;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v2, p0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1545
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_7 .. :try_end_21} :catchall_2a

    if-nez v1, :cond_29

    .line 1547
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    :cond_29
    return-object v1

    :catchall_2a
    move-exception p0

    .line 1545
    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p0
.end method

.method private synthetic lambda$onSandboxConnected$1()V
    .registers 2

    .line 1523
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-static {v0, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$monSdkSandboxDeath(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method

.method private synthetic lambda$onServiceConnected$0(Lcom/android/sdksandbox/ISdkSandboxService;)V
    .registers 3

    .line 1462
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-static {v0, p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mcomputeSdkStorage(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/sdksandbox/ISdkSandboxService;)V

    return-void
.end method

.method private onSandboxConnected(Lcom/android/sdksandbox/ISdkSandboxService;)Z
    .registers 6

    .line 1517
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    .line 1521
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 1519
    const-string v1, "Sdk sandbox has been bound for app package %s with uid %d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1517
    const-string v1, "SdkSandboxManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 1523
    :try_start_20
    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    new-instance v2, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;)V

    invoke-interface {v1, v2, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_2c} :catch_41

    .line 1531
    :try_start_2c
    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkToServiceLink;

    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkToServiceLink;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/SdkSandboxManagerService-IA;)V

    invoke-interface {p1, v1}, Lcom/android/sdksandbox/ISdkSandboxService;->initialize(Landroid/app/sdksandbox/ISdkToServiceCallback;)V
    :try_end_37
    .catchall {:try_start_2c .. :try_end_37} :catchall_39

    const/4 p0, 0x1

    return p0

    .line 1533
    :catchall_39
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {p1, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->handleFailedSandboxInitialization(Lcom/android/server/sdksandbox/CallingInfo;)V

    return v0

    .line 1526
    :catch_41
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-static {p1, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$monSdkSandboxDeath(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V

    return v0
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .registers 4

    .line 1486
    const-string p1, "SdkSandboxManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Sandbox service for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " : died on binding"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1489
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmLock(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 1490
    :try_start_24
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-interface {v0, v1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->unbindService(Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1491
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-static {v0, p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mhandleSandboxLifecycleCallbacksLocked(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1492
    monitor-exit p1

    return-void

    :catchall_34
    move-exception p0

    monitor-exit p1
    :try_end_36
    .catchall {:try_start_24 .. :try_end_36} :catchall_34

    throw p0
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .registers 6

    .line 1497
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Sandbox service failed to bind for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " : service is null"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SdkSandboxManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1498
    new-instance p1, Landroid/app/sdksandbox/LoadSdkException;

    const/16 v0, 0x1f4

    const-string v1, "Failed to bind the service"

    invoke-direct {p1, v0, v1}, Landroid/app/sdksandbox/LoadSdkException;-><init>(ILjava/lang/String;)V

    .line 1503
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->clearAndGetSandboxBindingCallbacks()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    .line 1504
    :goto_2b
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3f

    .line 1505
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;

    .line 1506
    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mSandboxLatencyInfo:Landroid/app/sdksandbox/SandboxLatencyInfo;

    invoke-interface {v2, p1, v3}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;->onBindingFailed(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    :cond_3f
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6

    .line 1440
    const-string p1, "SDK sandbox service has been successfully started"

    const-string v0, "SdkSandboxManager"

    invoke-static {v0, p1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1441
    invoke-static {p2}, Lcom/android/sdksandbox/ISdkSandboxService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/sdksandbox/ISdkSandboxService;

    move-result-object p1

    .line 1444
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->onSandboxConnected(Lcom/android/sdksandbox/ISdkSandboxService;)Z

    move-result p2

    if-nez p2, :cond_17

    .line 1448
    const-string p0, "Could not successfully connect to SDK sandbox."

    invoke-static {v0, p0}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1454
    :cond_17
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-interface {p2, v1, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->onServiceConnected(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/sdksandbox/ISdkSandboxService;)V

    .line 1457
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-static {p2, v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mnotifySyncManagerSandboxStarted(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)V

    .line 1459
    invoke-static {}, Lcom/android/sdksandbox/BackgroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object p2

    new-instance v1, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;Lcom/android/sdksandbox/ISdkSandboxService;)V

    .line 1460
    invoke-interface {p2, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 1465
    iget-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mSandboxLatencyInfo:Landroid/app/sdksandbox/SandboxLatencyInfo;

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Landroid/app/sdksandbox/SandboxLatencyInfo;->setTimeSandboxLoaded(J)V

    .line 1467
    const-string p2, "Sandbox has been bound and initialized - handling pending load requests"

    invoke-static {v0, p2}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1470
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->clearAndGetSandboxBindingCallbacks()Ljava/util/ArrayList;

    move-result-object p2

    const/4 v0, 0x0

    .line 1471
    :goto_4a
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_5e

    .line 1472
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;

    .line 1473
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mSandboxLatencyInfo:Landroid/app/sdksandbox/SandboxLatencyInfo;

    invoke-interface {v1, p1, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;->onBindingSuccessful(Lcom/android/sdksandbox/ISdkSandboxService;Landroid/app/sdksandbox/SandboxLatencyInfo;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4a

    :cond_5e
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    .line 1480
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Sandbox service for "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " has been disconnected"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SdkSandboxManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1481
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxServiceConnection;->mCallingInfo:Lcom/android/server/sdksandbox/CallingInfo;

    invoke-interface {p1, p0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->onServiceDisconnected(Lcom/android/server/sdksandbox/CallingInfo;)V

    return-void
.end method
