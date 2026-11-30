.class final Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mEnabledLocked:Z

.field public mHandler:Landroid/os/Handler;

.field public mIsIdleLocked:Ljava/lang/Boolean;

.field public mLock:Ljava/util/concurrent/locks/ReentrantLock;

.field public mNumActivitiesLocked:I

.field public mVmStateIdleSetter:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda1;


# direct methods
.method public static synthetic $r8$lambda$gmJ23NNiFs3vrLkctmAXXoQF0Uo(Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mIsIdleLocked:Ljava/lang/Boolean;

    .line 5
    .line 6
    if-eqz v1, :cond_10

    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-nez v1, :cond_18

    .line 13
    .line 14
    goto :goto_10

    .line 15
    :catchall_e
    move-exception p0

    .line 16
    goto :goto_1a

    .line 17
    :cond_10
    :goto_10
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 18
    .line 19
    iput-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mIsIdleLocked:Ljava/lang/Boolean;

    .line 20
    .line 21
    const/4 p0, 0x1

    .line 22
    invoke-static {p0}, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->notifyIdle(Z)V

    .line 23
    .line 24
    .line 25
    :cond_18
    monitor-exit v0

    .line 26
    return-void

    .line 27
    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_e

    .line 28
    throw p0
.end method

.method private static native notifyIdle(Z)V
.end method


# virtual methods
.method public final finalize()V
    .registers 4

    .line 1
    const-string v0, "finalizing VmStateSignaler with mNumActivitiesLocked ="

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_30

    .line 10
    .line 11
    :try_start_a
    iget v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mNumActivitiesLocked:I

    .line 12
    .line 13
    if-eqz v1, :cond_24

    .line 14
    .line 15
    const-string v1, "VmStateSignaler"

    .line 16
    .line 17
    new-instance v2, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    iget v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mNumActivitiesLocked:I

    .line 23
    .line 24
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catchall {:try_start_a .. :try_end_21} :catchall_22

    .line 32
    .line 33
    .line 34
    goto :goto_24

    .line 35
    :catchall_22
    move-exception v0

    .line 36
    goto :goto_2a

    .line 37
    :cond_24
    :goto_24
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 40
    .line 41
    .line 42
    goto :goto_30

    .line 43
    :goto_2a
    iget-object p0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 44
    .line 45
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 46
    .line 47
    .line 48
    throw v0

    .line 49
    :cond_30
    :goto_30
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 50
    .line 51
    .line 52
    return-void
.end method

.method public final signalActivityStarts()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mNumActivitiesLocked:I

    .line 5
    .line 6
    add-int/lit8 v1, v1, 0x1

    .line 7
    .line 8
    iput v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mNumActivitiesLocked:I

    .line 9
    .line 10
    iget-boolean v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mEnabledLocked:Z

    .line 11
    .line 12
    if-nez v1, :cond_11

    .line 13
    .line 14
    monitor-exit v0

    .line 15
    return-void

    .line 16
    :catchall_f
    move-exception p0

    .line 17
    goto :goto_2c

    .line 18
    :cond_11
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mHandler:Landroid/os/Handler;

    .line 19
    .line 20
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mVmStateIdleSetter:Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler$$ExternalSyntheticLambda1;

    .line 21
    .line 22
    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 23
    .line 24
    .line 25
    iget-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mIsIdleLocked:Ljava/lang/Boolean;

    .line 26
    .line 27
    if-eqz v1, :cond_22

    .line 28
    .line 29
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    if-eqz v1, :cond_2a

    .line 34
    .line 35
    :cond_22
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 36
    .line 37
    iput-object v1, p0, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->mIsIdleLocked:Ljava/lang/Boolean;

    .line 38
    .line 39
    const/4 p0, 0x0

    .line 40
    invoke-static {p0}, Lcom/android/server/appsearch/isolated_storage_service/VmStateSignaler;->notifyIdle(Z)V

    .line 41
    .line 42
    .line 43
    :cond_2a
    monitor-exit v0

    .line 44
    return-void

    .line 45
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_f

    .line 46
    throw p0
.end method
