.class Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$1;
.super Landroid/os/HandlerThread;
.source "DiscoveryExecutor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;Ljava/lang/String;)V
    .registers 3

    .line 65
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    invoke-direct {p0, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onLooperPrepared()V
    .registers 10

    .line 68
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->-$$Nest$fgetmPendingTasks(Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;)Ljava/util/ArrayList;

    move-result-object v0

    monitor-enter v0

    .line 69
    :try_start_7
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    new-instance v2, Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->-$$Nest$fputmHandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;Landroid/os/Handler;)V

    .line 70
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->-$$Nest$fgetmPendingTasks(Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_20
    if-ge v3, v2, :cond_3e

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroid/util/Pair;

    .line 71
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    iget-object v6, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Runnable;

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-virtual {v5, v6, v7, v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->executeDelayed(Ljava/lang/Runnable;J)V

    goto :goto_20

    :catchall_3c
    move-exception p0

    goto :goto_49

    .line 73
    :cond_3e
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;->-$$Nest$fgetmPendingTasks(Landroid/net/connectivity/com/android/server/connectivity/mdns/DiscoveryExecutor;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    .line 74
    monitor-exit v0

    return-void

    :goto_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_7 .. :try_end_4a} :catchall_3c

    throw p0
.end method
