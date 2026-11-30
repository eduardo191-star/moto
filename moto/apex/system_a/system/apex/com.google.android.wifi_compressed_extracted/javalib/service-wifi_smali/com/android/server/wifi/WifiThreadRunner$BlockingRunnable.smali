.class final Lcom/android/server/wifi/WifiThreadRunner$BlockingRunnable;
.super Ljava/lang/Object;
.source "WifiThreadRunner.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private mDone:Z

.field private final mTask:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 349
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 350
    iput-object p1, p0, Lcom/android/server/wifi/WifiThreadRunner$BlockingRunnable;->mTask:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public postAndWait(Landroid/os/Handler;JZLjava/lang/String;)Z
    .registers 10

    .line 367
    invoke-static {p1, p0}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v0

    .line 368
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "KEY_RUNNER_HANDLER_SIGNATURE"

    invoke-virtual {v1, v2, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p5, 0x0

    if-eqz p4, :cond_17

    .line 370
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    move-result p1

    if-nez p1, :cond_1e

    return p5

    .line 374
    :cond_17
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    move-result p1

    if-nez p1, :cond_1e

    return p5

    .line 379
    :cond_1e
    monitor-enter p0

    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-lez p1, :cond_40

    .line 381
    :try_start_25
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    add-long/2addr v2, p2

    .line 382
    :catch_2a
    :goto_2a
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiThreadRunner$BlockingRunnable;->mDone:Z

    if-nez p1, :cond_48

    .line 383
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    sub-long p1, v2, p1

    cmp-long p3, p1, v0

    if-gtz p3, :cond_3c

    .line 385
    monitor-exit p0
    :try_end_39
    .catchall {:try_start_25 .. :try_end_39} :catchall_3a

    return p5

    :catchall_3a
    move-exception p1

    goto :goto_4b

    .line 388
    :cond_3c
    :try_start_3c
    invoke-virtual {p0, p1, p2}, Ljava/lang/Object;->wait(J)V
    :try_end_3f
    .catch Ljava/lang/InterruptedException; {:try_start_3c .. :try_end_3f} :catch_2a
    .catchall {:try_start_3c .. :try_end_3f} :catchall_3a

    goto :goto_2a

    .line 393
    :catch_40
    :cond_40
    :goto_40
    :try_start_40
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiThreadRunner$BlockingRunnable;->mDone:Z
    :try_end_42
    .catchall {:try_start_40 .. :try_end_42} :catchall_3a

    if-nez p1, :cond_48

    .line 395
    :try_start_44
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_47
    .catch Ljava/lang/InterruptedException; {:try_start_44 .. :try_end_47} :catch_40
    .catchall {:try_start_44 .. :try_end_47} :catchall_3a

    goto :goto_40

    .line 400
    :cond_48
    :try_start_48
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :goto_4b
    monitor-exit p0
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_3a

    throw p1
.end method

.method public run()V
    .registers 3

    const/4 v0, 0x1

    .line 356
    :try_start_1
    iget-object v1, p0, Lcom/android/server/wifi/WifiThreadRunner$BlockingRunnable;->mTask:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_11

    .line 358
    monitor-enter p0

    .line 359
    :try_start_7
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiThreadRunner$BlockingRunnable;->mDone:Z

    .line 360
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 361
    monitor-exit p0

    return-void

    :catchall_e
    move-exception v0

    monitor-exit p0
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_e

    throw v0

    :catchall_11
    move-exception v1

    .line 358
    monitor-enter p0

    .line 359
    :try_start_13
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiThreadRunner$BlockingRunnable;->mDone:Z

    .line 360
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 361
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_13 .. :try_end_19} :catchall_1a

    .line 362
    throw v1

    :catchall_1a
    move-exception v0

    .line 361
    :try_start_1b
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw v0
.end method
