.class final Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture$Fire;
.super Ljava/lang/Object;
.source "TimeoutFuture.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field timeoutFutureRef:Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;)V
    .registers 2

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture$Fire;->timeoutFutureRef:Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 98
    const-string v0, "Timed out (timeout delayed by "

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture$Fire;->timeoutFutureRef:Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;

    if-nez v1, :cond_7

    goto :goto_d

    .line 102
    :cond_7
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;->delegateRef:Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    invoke-static {v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;->access$000(Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object v2

    if-nez v2, :cond_e

    :goto_d
    return-void

    :cond_e
    const/4 v3, 0x0

    .line 119
    iput-object v3, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture$Fire;->timeoutFutureRef:Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;

    .line 120
    invoke-interface {v2}, Ljava/util/concurrent/Future;->isDone()Z

    move-result p0

    if-eqz p0, :cond_1b

    .line 121
    invoke-virtual {v1, v2}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setFuture(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Z

    return-void

    :cond_1b
    const/4 p0, 0x1

    .line 124
    :try_start_1c
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;->timer:Ljava/util/concurrent/ScheduledFuture;
    invoke-static {v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;->access$100(Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v4

    .line 125
    # setter for: Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;->timer:Ljava/util/concurrent/ScheduledFuture;
    invoke-static {v1, v3}, Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;->access$102(Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture;Ljava/util/concurrent/ScheduledFuture;)Ljava/util/concurrent/ScheduledFuture;

    .line 126
    const-string v5, "Timed out"
    :try_end_25
    .catchall {:try_start_1c .. :try_end_25} :catchall_6b

    if-eqz v4, :cond_4b

    .line 131
    :try_start_27
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v4, v6}, Ljava/util/concurrent/ScheduledFuture;->getDelay(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    const-wide/16 v8, 0xa

    cmp-long v4, v6, v8

    if-lez v4, :cond_4b

    .line 133
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms after scheduled time)"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_4b

    :catchall_49
    move-exception v0

    goto :goto_6d

    .line 136
    :cond_4b
    :goto_4b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_5f
    .catchall {:try_start_27 .. :try_end_5f} :catchall_49

    .line 138
    :try_start_5f
    new-instance v4, Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture$TimeoutFutureException;

    invoke-direct {v4, v0, v3}, Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture$TimeoutFutureException;-><init>(Ljava/lang/String;Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture$1;)V

    invoke-virtual {v1, v4}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z
    :try_end_67
    .catchall {:try_start_5f .. :try_end_67} :catchall_6b

    .line 141
    invoke-interface {v2, p0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    return-void

    :catchall_6b
    move-exception v0

    goto :goto_76

    .line 138
    :goto_6d
    :try_start_6d
    new-instance v4, Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture$TimeoutFutureException;

    invoke-direct {v4, v5, v3}, Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture$TimeoutFutureException;-><init>(Ljava/lang/String;Lcom/android/x/ranging/com/google/common/util/concurrent/TimeoutFuture$1;)V

    invoke-virtual {v1, v4}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z

    .line 139
    throw v0
    :try_end_76
    .catchall {:try_start_6d .. :try_end_76} :catchall_6b

    .line 141
    :goto_76
    invoke-interface {v2, p0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 142
    throw v0
.end method
