.class public abstract Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;
.super Ljava/lang/Object;
.source "HandlerUtils.java"


# direct methods
.method public static synthetic $r8$lambda$F1oZIWFwnSH1Y4pAIN0G5NPmYfg(Ljava/lang/Runnable;Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;)V
    .registers 3

    .line 86
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_8

    :catch_4
    move-exception p0

    .line 88
    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 90
    :goto_8
    invoke-virtual {p2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public static ensureRunningOnHandlerThread(Landroid/os/Handler;)V
    .registers 2

    .line 116
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->isRunningOnHandlerThread(Landroid/os/Handler;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 118
    :cond_7
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Not running on Handler thread: "

    invoke-static {v0, p0}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static isRunningOnHandlerThread(Landroid/os/Handler;)Z
    .registers 2

    .line 133
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne p0, v0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static runWithScissorsForDump(Landroid/os/Handler;Ljava/lang/Runnable;J)Z
    .registers 8

    if-eqz p1, :cond_50

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_49

    .line 74
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_17

    .line 75
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return v2

    .line 79
    :cond_17
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 83
    new-instance v1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 84
    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils$$ExternalSyntheticLambda1;

    invoke-direct {v3, p1, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 94
    :try_start_29
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p2, p3, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0
    :try_end_2f
    .catch Ljava/lang/InterruptedException; {:try_start_29 .. :try_end_2f} :catch_33

    if-nez p0, :cond_3f

    const/4 p0, 0x0

    return p0

    :catch_33
    move-exception p0

    .line 98
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Thread interrupted"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    invoke-static {v1, p0, p1}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 101
    :cond_3f
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/RuntimeException;

    if-nez p0, :cond_48

    return v2

    .line 102
    :cond_48
    throw p0

    .line 72
    :cond_49
    const-string p0, "timeout must be non-negative"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_4e
    const/4 p0, 0x0

    return p0

    .line 69
    :cond_50
    const-string p0, "runnable must not be null"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_4e
.end method
