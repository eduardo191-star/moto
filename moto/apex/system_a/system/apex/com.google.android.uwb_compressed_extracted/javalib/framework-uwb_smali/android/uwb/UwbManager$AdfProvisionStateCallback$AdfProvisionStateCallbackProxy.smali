.class Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;
.super Landroid/uwb/IUwbAdfProvisionStateCallbacks$Stub;
.source "UwbManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/UwbManager$AdfProvisionStateCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AdfProvisionStateCallbackProxy"
.end annotation


# instance fields
.field private blacklist mCallback:Landroid/uwb/UwbManager$AdfProvisionStateCallback;

.field private blacklist mExecutor:Ljava/util/concurrent/Executor;

.field private final blacklist mLock:Ljava/lang/Object;


# direct methods
.method constructor blacklist <init>()V
    .registers 2

    .line 259
    invoke-direct {p0}, Landroid/uwb/IUwbAdfProvisionStateCallbacks$Stub;-><init>()V

    .line 251
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mLock:Ljava/lang/Object;

    .line 260
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mCallback:Landroid/uwb/UwbManager$AdfProvisionStateCallback;

    .line 261
    iput-object v0, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mExecutor:Ljava/util/concurrent/Executor;

    .line 262
    return-void
.end method

.method static synthetic blacklist lambda$onProfileAdfsProvisionFailed$1(Landroid/uwb/UwbManager$AdfProvisionStateCallback;ILandroid/os/PersistableBundle;)V
    .registers 3
    .param p0, "callback"    # Landroid/uwb/UwbManager$AdfProvisionStateCallback;
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 311
    invoke-virtual {p0, p1, p2}, Landroid/uwb/UwbManager$AdfProvisionStateCallback;->onProfileAdfsProvisionFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method static synthetic blacklist lambda$onProfileAdfsProvisioned$0(Landroid/uwb/UwbManager$AdfProvisionStateCallback;Landroid/os/PersistableBundle;)V
    .registers 2
    .param p0, "callback"    # Landroid/uwb/UwbManager$AdfProvisionStateCallback;
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 292
    invoke-virtual {p0, p1}, Landroid/uwb/UwbManager$AdfProvisionStateCallback;->onProfileAdfsProvisioned(Landroid/os/PersistableBundle;)V

    return-void
.end method


# virtual methods
.method blacklist cleanUpProxy()V
    .registers 3

    .line 273
    iget-object v0, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 274
    const/4 v1, 0x0

    :try_start_4
    iput-object v1, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mExecutor:Ljava/util/concurrent/Executor;

    .line 275
    iput-object v1, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mCallback:Landroid/uwb/UwbManager$AdfProvisionStateCallback;

    .line 276
    monitor-exit v0

    .line 277
    return-void

    .line 276
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_a

    throw v1
.end method

.method blacklist initProxy(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$AdfProvisionStateCallback;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/uwb/UwbManager$AdfProvisionStateCallback;

    .line 266
    iget-object v0, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 267
    :try_start_3
    iput-object p1, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mExecutor:Ljava/util/concurrent/Executor;

    .line 268
    iput-object p2, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mCallback:Landroid/uwb/UwbManager$AdfProvisionStateCallback;

    .line 269
    monitor-exit v0

    .line 270
    return-void

    .line 269
    :catchall_9
    move-exception v1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw v1
.end method

.method public blacklist onProfileAdfsProvisionFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 299
    const-string v0, "UwbManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AdfProvisionStateCallbackProxy: onProfileAdfsProvisionFailed : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    iget-object v0, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 304
    :try_start_25
    iget-object v1, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mExecutor:Ljava/util/concurrent/Executor;

    .line 305
    .local v1, "executor":Ljava/util/concurrent/Executor;
    iget-object v2, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mCallback:Landroid/uwb/UwbManager$AdfProvisionStateCallback;

    .line 306
    .local v2, "callback":Landroid/uwb/UwbManager$AdfProvisionStateCallback;
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_25 .. :try_end_2a} :catchall_3f

    .line 307
    if-eqz v2, :cond_3e

    if-nez v1, :cond_2f

    goto :goto_3e

    .line 310
    :cond_2f
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 311
    new-instance v0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy$$ExternalSyntheticLambda0;

    invoke-direct {v0, v2, p1, p2}, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy$$ExternalSyntheticLambda0;-><init>(Landroid/uwb/UwbManager$AdfProvisionStateCallback;ILandroid/os/PersistableBundle;)V

    invoke-interface {v1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 312
    invoke-virtual {p0}, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->cleanUpProxy()V

    .line 313
    return-void

    .line 308
    :cond_3e
    :goto_3e
    return-void

    .line 306
    .end local v1    # "executor":Ljava/util/concurrent/Executor;
    .end local v2    # "callback":Landroid/uwb/UwbManager$AdfProvisionStateCallback;
    :catchall_3f
    move-exception v1

    :try_start_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw v1
.end method

.method public blacklist onProfileAdfsProvisioned(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 281
    const-string v0, "UwbManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AdfProvisionStateCallbackProxy: onProfileAdfsProvisioned : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    iget-object v0, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 285
    :try_start_1b
    iget-object v1, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mExecutor:Ljava/util/concurrent/Executor;

    .line 286
    .local v1, "executor":Ljava/util/concurrent/Executor;
    iget-object v2, p0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->mCallback:Landroid/uwb/UwbManager$AdfProvisionStateCallback;

    .line 287
    .local v2, "callback":Landroid/uwb/UwbManager$AdfProvisionStateCallback;
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_35

    .line 288
    if-eqz v2, :cond_34

    if-nez v1, :cond_25

    goto :goto_34

    .line 291
    :cond_25
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 292
    new-instance v0, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy$$ExternalSyntheticLambda1;

    invoke-direct {v0, v2, p1}, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy$$ExternalSyntheticLambda1;-><init>(Landroid/uwb/UwbManager$AdfProvisionStateCallback;Landroid/os/PersistableBundle;)V

    invoke-interface {v1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 293
    invoke-virtual {p0}, Landroid/uwb/UwbManager$AdfProvisionStateCallback$AdfProvisionStateCallbackProxy;->cleanUpProxy()V

    .line 294
    return-void

    .line 289
    :cond_34
    :goto_34
    return-void

    .line 287
    .end local v1    # "executor":Ljava/util/concurrent/Executor;
    .end local v2    # "callback":Landroid/uwb/UwbManager$AdfProvisionStateCallback;
    :catchall_35
    move-exception v1

    :try_start_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    throw v1
.end method
