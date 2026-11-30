.class public final synthetic Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

.field public synthetic f$1:Landroid/content/Context;

.field public synthetic f$2:I

.field public synthetic f$3:Ljava/lang/Runnable;


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda1;->f$2:I

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Runnable;

    .line 8
    .line 9
    invoke-static {v1, v2}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->isUidInForeground(Landroid/content/Context;I)Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-nez v1, :cond_24

    .line 14
    .line 15
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mRoundRobinScheduler:Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;

    .line 16
    .line 17
    invoke-virtual {v1, v2, p0}, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->addTask(ILjava/lang/Runnable;)V

    .line 18
    .line 19
    .line 20
    iget-object p0, v0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mBackgroundThreadExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 21
    .line 22
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;

    .line 23
    .line 24
    const/4 v2, 0x1

    .line 25
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;-><init>(I)V

    .line 26
    .line 27
    .line 28
    iput-object v0, v1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 29
    .line 30
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 31
    .line 32
    .line 33
    invoke-static {p0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->safeExecute(Ljava/util/concurrent/ThreadPoolExecutor;Ljava/lang/Runnable;)V

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_24
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 38
    .line 39
    .line 40
    return-void
.end method
