.class Lcom/android/server/stats/StatsCompanionService$WakelockThread;
.super Ljava/lang/Thread;
.source "StatsCompanionService.java"


# instance fields
.field private final mRunnable:Ljava/lang/Runnable;

.field private final mWl:Landroid/os/PowerManager$WakeLock;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 5

    .line 321
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 322
    const-string v0, "power"

    .line 323
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    const/4 v0, 0x1

    .line 324
    invoke-virtual {p1, v0, p2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/stats/StatsCompanionService$WakelockThread;->mWl:Landroid/os/PowerManager$WakeLock;

    .line 325
    iput-object p3, p0, Lcom/android/server/stats/StatsCompanionService$WakelockThread;->mRunnable:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 330
    :try_start_0
    iget-object v0, p0, Lcom/android/server/stats/StatsCompanionService$WakelockThread;->mRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_b

    .line 332
    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService$WakelockThread;->mWl:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :catchall_b
    move-exception v0

    iget-object p0, p0, Lcom/android/server/stats/StatsCompanionService$WakelockThread;->mWl:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 333
    throw v0
.end method

.method public start()V
    .registers 2

    .line 337
    iget-object v0, p0, Lcom/android/server/stats/StatsCompanionService$WakelockThread;->mWl:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 338
    invoke-super {p0}, Ljava/lang/Thread;->start()V

    return-void
.end method
