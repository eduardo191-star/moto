.class public Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;
.super Ljava/lang/Thread;
.source "UwbServiceCore.java"


# instance fields
.field final mCancelWaiter:Ljava/lang/Object;

.field mCanceled:Z

.field final mTimeout:I

.field final synthetic this$1:Lcom/android/server/uwb/UwbServiceCore$UwbTask;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbServiceCore$UwbTask;Ljava/lang/String;I)V
    .registers 4

    .line 1502
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->this$1:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    .line 1503
    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 1498
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->mCancelWaiter:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 1500
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->mCanceled:Z

    .line 1505
    iput p3, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->mTimeout:I

    return-void
.end method


# virtual methods
.method public declared-synchronized cancel()V
    .registers 3

    monitor-enter p0

    .line 1530
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->mCancelWaiter:Ljava/lang/Object;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_12

    const/4 v1, 0x1

    .line 1531
    :try_start_5
    iput-boolean v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->mCanceled:Z

    .line 1532
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->mCancelWaiter:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 1533
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    .line 1534
    monitor-exit p0

    return-void

    :catchall_f
    move-exception v1

    .line 1533
    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    :try_start_11
    throw v1

    :catchall_12
    move-exception v0

    monitor-exit p0
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_12

    throw v0
.end method

.method public run()V
    .registers 5

    .line 1511
    :try_start_0
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->mCancelWaiter:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_3} :catch_17

    .line 1512
    :try_start_3
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->mCancelWaiter:Ljava/lang/Object;

    iget v2, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->mTimeout:I

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V

    .line 1513
    iget-boolean v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->mCanceled:Z

    if-eqz v1, :cond_13

    .line 1514
    monitor-exit v0

    return-void

    :catchall_11
    move-exception v1

    goto :goto_15

    .line 1516
    :cond_13
    monitor-exit v0

    goto :goto_1e

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_11

    :try_start_16
    throw v1
    :try_end_17
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_17} :catch_17

    :catch_17
    move-exception v0

    .line 1518
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 1519
    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 1522
    :goto_1e
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->this$1:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    iget-object v0, v0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    monitor-enter v0

    .line 1523
    :try_start_27
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->this$1:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    iget-object v1, v1, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-eqz v1, :cond_43

    .line 1524
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->this$1:Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    goto :goto_43

    :catchall_41
    move-exception p0

    goto :goto_45

    .line 1526
    :cond_43
    :goto_43
    monitor-exit v0

    return-void

    :goto_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_27 .. :try_end_46} :catchall_41

    throw p0
.end method
