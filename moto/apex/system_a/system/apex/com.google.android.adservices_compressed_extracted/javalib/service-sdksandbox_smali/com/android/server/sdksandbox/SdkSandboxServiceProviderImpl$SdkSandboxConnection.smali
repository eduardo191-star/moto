.class Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;
.super Ljava/lang/Object;
.source "SdkSandboxServiceProviderImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SdkSandboxConnection"
.end annotation


# instance fields
.field public isBound:Z

.field private final mLock:Ljava/lang/Object;

.field private final mSandboxProcessName:Ljava/lang/String;

.field private mSdkSandboxService:Lcom/android/sdksandbox/ISdkSandboxService;

.field private final mServiceConnection:Landroid/content/ServiceConnection;

.field private mStatus:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method constructor <init>(Landroid/content/ServiceConnection;Ljava/lang/String;)V
    .registers 4

    .line 378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 357
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mLock:Ljava/lang/Object;

    const/4 v0, 0x2

    .line 359
    iput v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mStatus:I

    const/4 v0, 0x0

    .line 367
    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mSdkSandboxService:Lcom/android/sdksandbox/ISdkSandboxService;

    const/4 v0, 0x1

    .line 373
    iput-boolean v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->isBound:Z

    .line 379
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mServiceConnection:Landroid/content/ServiceConnection;

    .line 380
    iput-object p2, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mSandboxProcessName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getSandboxProcessName()Ljava/lang/String;
    .registers 1

    .line 437
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mSandboxProcessName:Ljava/lang/String;

    return-object p0
.end method

.method public getSdkSandboxService()Lcom/android/sdksandbox/ISdkSandboxService;
    .registers 2

    .line 431
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 432
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mSdkSandboxService:Lcom/android/sdksandbox/ISdkSandboxService;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 433
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public getServiceConnection()Landroid/content/ServiceConnection;
    .registers 1

    .line 441
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mServiceConnection:Landroid/content/ServiceConnection;

    return-object p0
.end method

.method public getStatus()I
    .registers 2

    .line 385
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 386
    :try_start_3
    iget p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mStatus:I

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 387
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method isConnected()Z
    .registers 2

    .line 445
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 446
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mSdkSandboxService:Lcom/android/sdksandbox/ISdkSandboxService;

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 447
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public onSdkSandboxDeath()V
    .registers 4

    .line 410
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 412
    :try_start_3
    invoke-static {}, Lcom/android/sdksandbox/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_10

    .line 413
    iput v2, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mStatus:I

    .line 414
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_1c

    .line 417
    :cond_10
    iget-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->isBound:Z

    if-eqz v1, :cond_18

    const/4 v1, 0x2

    .line 420
    iput v1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mStatus:I

    goto :goto_1a

    .line 424
    :cond_18
    iput v2, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mStatus:I

    .line 426
    :goto_1a
    monitor-exit v0

    return-void

    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_e

    throw p0
.end method

.method public onServiceConnected(Lcom/android/sdksandbox/ISdkSandboxService;)V
    .registers 4

    .line 397
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x3

    .line 398
    :try_start_4
    iput v1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mStatus:I

    .line 399
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mSdkSandboxService:Lcom/android/sdksandbox/ISdkSandboxService;

    .line 400
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public onServiceDisconnected()V
    .registers 3

    .line 404
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 405
    :try_start_4
    iput-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mSdkSandboxService:Lcom/android/sdksandbox/ISdkSandboxService;

    .line 406
    monitor-exit v0

    return-void

    :catchall_8
    move-exception p0

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw p0
.end method

.method public onUnbind()V
    .registers 3

    .line 391
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 392
    :try_start_4
    iput-boolean v1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->isBound:Z

    .line 393
    monitor-exit v0

    return-void

    :catchall_8
    move-exception p0

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw p0
.end method
