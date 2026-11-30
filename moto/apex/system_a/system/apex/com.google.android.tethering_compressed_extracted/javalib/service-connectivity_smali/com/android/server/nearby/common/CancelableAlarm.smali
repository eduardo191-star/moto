.class public Lcom/android/server/nearby/common/CancelableAlarm;
.super Ljava/lang/Object;
.source "CancelableAlarm.java"


# instance fields
.field private mCancellationFlag:Lcom/android/server/nearby/common/CancellationFlag;

.field private final mDelayMillis:J

.field private final mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private volatile mFuture:Ljava/util/concurrent/ScheduledFuture;

.field private final mIsRecurring:Z

.field private final mName:Ljava/lang/String;

.field private final mRunnable:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$jc4Aw5ViBaUHMWevNN2DrCS9-3Q(Lcom/android/server/nearby/common/CancelableAlarm;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/nearby/common/CancelableAlarm;->processAlarm()V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/Runnable;JLjava/util/concurrent/ScheduledExecutorService;Z)V
    .registers 7

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mName:Ljava/lang/String;

    .line 52
    iput-object p2, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mRunnable:Ljava/lang/Runnable;

    .line 53
    iput-wide p3, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mDelayMillis:J

    .line 54
    iput-object p5, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 55
    iput-boolean p6, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mIsRecurring:Z

    return-void
.end method

.method public static createSingleAlarm(Ljava/lang/String;Ljava/lang/Runnable;JLjava/util/concurrent/ScheduledExecutorService;)Lcom/android/server/nearby/common/CancelableAlarm;
    .registers 12

    .line 71
    new-instance v0, Lcom/android/server/nearby/common/CancelableAlarm;

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/android/server/nearby/common/CancelableAlarm;-><init>(Ljava/lang/String;Ljava/lang/Runnable;JLjava/util/concurrent/ScheduledExecutorService;Z)V

    .line 74
    invoke-direct {v0}, Lcom/android/server/nearby/common/CancelableAlarm;->scheduleExecutor()V

    return-object v0
.end method

.method private processAlarm()V
    .registers 6

    .line 122
    iget-object v0, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mCancellationFlag:Lcom/android/server/nearby/common/CancellationFlag;

    invoke-virtual {v0}, Lcom/android/server/nearby/common/CancellationFlag;->isCancelled()Z

    move-result v0

    .line 127
    iget-object v1, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mName:Ljava/lang/String;

    .line 122
    const-string v2, "NearbyCancelableAlarm"

    if-eqz v0, :cond_23

    .line 123
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Ignoring "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " alarm because it has previously been canceled"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 127
    :cond_23
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Running "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " alarm"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    iget-object v0, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 129
    iget-boolean v0, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mIsRecurring:Z

    if-eqz v0, :cond_53

    .line 130
    iget-object v0, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/android/server/nearby/common/CancelableAlarm$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/nearby/common/CancelableAlarm$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/nearby/common/CancelableAlarm;)V

    iget-wide v2, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mDelayMillis:J

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, v2, v3, v4}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mFuture:Ljava/util/concurrent/ScheduledFuture;

    :cond_53
    return-void
.end method

.method private scheduleExecutor()V
    .registers 6

    .line 100
    iget-object v0, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/android/server/nearby/common/CancelableAlarm$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/nearby/common/CancelableAlarm$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/nearby/common/CancelableAlarm;)V

    iget-wide v2, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mDelayMillis:J

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, v2, v3, v4}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mFuture:Ljava/util/concurrent/ScheduledFuture;

    .line 104
    new-instance v0, Lcom/android/server/nearby/common/CancellationFlag;

    invoke-direct {v0}, Lcom/android/server/nearby/common/CancellationFlag;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mCancellationFlag:Lcom/android/server/nearby/common/CancellationFlag;

    return-void
.end method


# virtual methods
.method public cancel()Z
    .registers 6

    .line 113
    const-string v0, " alarm"

    const-string v1, "Canceled "

    const-string v2, "NearbyCancelableAlarm"

    iget-object v3, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mCancellationFlag:Lcom/android/server/nearby/common/CancellationFlag;

    invoke-virtual {v3}, Lcom/android/server/nearby/common/CancellationFlag;->cancel()V

    .line 115
    :try_start_b
    iget-object v3, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mFuture:Ljava/util/concurrent/ScheduledFuture;

    const/4 v4, 0x1

    invoke-interface {v3, v4}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    move-result v3
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_27

    .line 117
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mName:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :catchall_27
    move-exception v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/nearby/common/CancelableAlarm;->mName:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    throw v3
.end method
