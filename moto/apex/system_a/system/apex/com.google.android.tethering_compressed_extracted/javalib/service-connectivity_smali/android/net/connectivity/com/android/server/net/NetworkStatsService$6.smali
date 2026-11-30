.class Landroid/net/connectivity/com/android/server/net/NetworkStatsService$6;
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

    .line 2289
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$6;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 2293
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$6;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmStatsLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 2294
    :try_start_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$6;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$mshutdownLocked(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    .line 2295
    monitor-exit p1

    return-void

    :catchall_e
    move-exception p0

    monitor-exit p1
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_e

    throw p0
.end method
