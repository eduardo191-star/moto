.class public Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;
.super Ljava/lang/Object;
.source "SdkSandboxPulledAtoms.java"


# instance fields
.field private mInitialized:Z

.field private final mLock:Ljava/lang/Object;

.field private final mSandboxesStorageMetrics:Lcom/android/server/sdksandbox/SandboxesStorageMetrics;


# direct methods
.method public static synthetic $r8$lambda$udHK-tDx5-1z2rjI8LQ1q50Ub2g(Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;ILjava/util/List;)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->lambda$initialize$0(ILjava/util/List;)I

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->mInitialized:Z

    .line 47
    new-instance v0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;

    invoke-direct {v0}, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->mSandboxesStorageMetrics:Lcom/android/server/sdksandbox/SandboxesStorageMetrics;

    return-void
.end method

.method private synthetic lambda$initialize$0(ILjava/util/List;)I
    .registers 7

    const/16 v0, 0x27af

    if-eq p1, v0, :cond_d

    .line 73
    const-string p0, "SdkSandboxManager"

    const-string p1, "Incorrect atomTag for SandboxSdkStorage"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    .line 77
    :cond_d
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 79
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->mSandboxesStorageMetrics:Lcom/android/server/sdksandbox/SandboxesStorageMetrics;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->consumeStorageStatsEvents()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;

    .line 80
    iget-boolean v2, v1, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mShared:Z

    iget v3, v1, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mStorageKb:I

    iget v1, v1, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;->mUid:I

    .line 81
    invoke-static {v0, v2, v3, v1}, Lcom/android/sdksandbox/service/stats/SdkSandboxStatsLog;->buildStatsEvent(IZII)Landroid/util/StatsEvent;

    move-result-object v1

    .line 80
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 91
    :cond_36
    invoke-interface {p2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public initialize(Landroid/content/Context;)V
    .registers 7

    .line 51
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 52
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->mInitialized:Z

    if-eqz v1, :cond_b

    .line 53
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_42

    .line 55
    :cond_b
    const-class v1, Landroid/app/StatsManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/StatsManager;

    if-nez p1, :cond_1e

    .line 57
    const-string p0, "SdkSandboxManager"

    const-string p1, "Error retrieving StatsManager. Cannot initialize PulledMetrics."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    monitor-exit v0

    return-void

    .line 60
    :cond_1e
    const-string v1, "SdkSandboxManager"

    const-string v2, "Registering callback with StatsManager"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_9

    .line 67
    :try_start_25
    invoke-static {}, Lcom/android/sdksandbox/BackgroundThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;)V

    const/16 v3, 0x27af

    const/4 v4, 0x0

    .line 64
    invoke-virtual {p1, v3, v4, v1, v2}, Landroid/app/StatsManager;->setPullAtomCallback(ILandroid/app/StatsManager$PullAtomMetadata;Ljava/util/concurrent/Executor;Landroid/app/StatsManager$StatsPullAtomCallback;)V

    const/4 p1, 0x1

    .line 94
    iput-boolean p1, p0, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->mInitialized:Z
    :try_end_37
    .catch Ljava/lang/NullPointerException; {:try_start_25 .. :try_end_37} :catch_38
    .catchall {:try_start_25 .. :try_end_37} :catchall_9

    goto :goto_40

    :catch_38
    move-exception p0

    .line 96
    :try_start_39
    const-string p1, "SdkSandboxManager"

    const-string v1, "Pulled metrics not supported. Could not register."

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    :goto_40
    monitor-exit v0

    return-void

    :goto_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_39 .. :try_end_43} :catchall_9

    throw p0
.end method

.method public logStorage(III)V
    .registers 4

    .line 105
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;->mSandboxesStorageMetrics:Lcom/android/server/sdksandbox/SandboxesStorageMetrics;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->log(III)V

    return-void
.end method
