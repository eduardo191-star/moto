.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;
.super Ljava/lang/Object;
.source "ExecutorProvider.java"


# instance fields
.field private final serviceTypeClientSchedulerExecutors:Ljava/util/Set;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->newSet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;->serviceTypeClientSchedulerExecutors:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public newServiceTypeClientSchedulerExecutor()Ljava/util/concurrent/ScheduledExecutorService;
    .registers 3

    .line 39
    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    .line 40
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;->serviceTypeClientSchedulerExecutors:Ljava/util/Set;

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public shutdownExecutorService(Ljava/util/concurrent/ScheduledExecutorService;)V
    .registers 3

    .line 60
    invoke-interface {p1}, Ljava/util/concurrent/ScheduledExecutorService;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_9

    .line 61
    invoke-interface {p1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 63
    :cond_9
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;->serviceTypeClientSchedulerExecutors:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method
