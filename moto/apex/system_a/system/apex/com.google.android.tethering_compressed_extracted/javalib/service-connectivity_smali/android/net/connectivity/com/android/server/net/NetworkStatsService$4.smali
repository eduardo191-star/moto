.class Landroid/net/connectivity/com/android/server/net/NetworkStatsService$4;
.super Landroid/content/BroadcastReceiver;
.source "NetworkStatsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V
    .registers 2

    .line 2249
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$4;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 2255
    const-string p1, "android.intent.extra.UID"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v0, :cond_a

    return-void

    .line 2258
    :cond_a
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$4;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmStatsLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 2259
    :try_start_11
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$4;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmWakeLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V
    :try_end_1a
    .catchall {:try_start_11 .. :try_end_1a} :catchall_2e

    .line 2261
    :try_start_1a
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$4;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$mremoveUidsLocked(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;[I)V
    :try_end_23
    .catchall {:try_start_1a .. :try_end_23} :catchall_30

    .line 2263
    :try_start_23
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$4;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmWakeLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 2265
    monitor-exit p2

    return-void

    :catchall_2e
    move-exception p0

    goto :goto_3b

    :catchall_30
    move-exception p1

    .line 2263
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$4;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmWakeLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 2264
    throw p1

    .line 2265
    :goto_3b
    monitor-exit p2
    :try_end_3c
    .catchall {:try_start_23 .. :try_end_3c} :catchall_2e

    throw p0
.end method
