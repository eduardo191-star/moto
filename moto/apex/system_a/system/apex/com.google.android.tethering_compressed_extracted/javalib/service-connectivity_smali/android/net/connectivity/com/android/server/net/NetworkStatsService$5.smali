.class Landroid/net/connectivity/com/android/server/net/NetworkStatsService$5;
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

    .line 2269
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$5;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 2275
    const-string p1, "android.intent.extra.USER"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/UserHandle;

    if-nez p1, :cond_b

    return-void

    .line 2278
    :cond_b
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$5;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmStatsLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 2279
    :try_start_12
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$5;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmWakeLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V
    :try_end_1b
    .catchall {:try_start_12 .. :try_end_1b} :catchall_2b

    .line 2281
    :try_start_1b
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$5;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$mremoveUserLocked(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/os/UserHandle;)V
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_2d

    .line 2283
    :try_start_20
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$5;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmWakeLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 2285
    monitor-exit p2

    return-void

    :catchall_2b
    move-exception p0

    goto :goto_38

    :catchall_2d
    move-exception p1

    .line 2283
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$5;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmWakeLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 2284
    throw p1

    .line 2285
    :goto_38
    monitor-exit p2
    :try_end_39
    .catchall {:try_start_20 .. :try_end_39} :catchall_2b

    throw p0
.end method
