.class Ljava/lang/Daemons$HeapTaskDaemon;
.super Ljava/lang/Daemons$Daemon;
.source "Daemons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/Daemons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HeapTaskDaemon"
.end annotation


# static fields
.field private static final greylist-max-o INSTANCE:Ljava/lang/Daemons$HeapTaskDaemon;


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$HeapTaskDaemon;
    .registers 1

    .line 0
    sget-object v0, Ljava/lang/Daemons$HeapTaskDaemon;->INSTANCE:Ljava/lang/Daemons$HeapTaskDaemon;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 744
    new-instance v0, Ljava/lang/Daemons$HeapTaskDaemon;

    invoke-direct {v0}, Ljava/lang/Daemons$HeapTaskDaemon;-><init>()V

    sput-object v0, Ljava/lang/Daemons$HeapTaskDaemon;->INSTANCE:Ljava/lang/Daemons$HeapTaskDaemon;

    return-void
.end method

.method constructor greylist-max-o <init>()V
    .registers 2

    .line 747
    const-string v0, "HeapTaskDaemon"

    invoke-direct {p0, v0}, Ljava/lang/Daemons$Daemon;-><init>(Ljava/lang/String;)V

    .line 748
    return-void
.end method


# virtual methods
.method public declared-synchronized greylist-max-o interrupt(Ljava/lang/Thread;)V
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;

    monitor-enter p0

    .line 752
    :try_start_1
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v0

    invoke-virtual {v0}, Ldalvik/system/VMRuntime;->stopHeapTaskProcessor()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    .line 753
    monitor-exit p0

    return-void

    .line 751
    .end local p0    # "this":Ljava/lang/Daemons$HeapTaskDaemon;
    .end local p1    # "thread":Ljava/lang/Thread;
    :catchall_a
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw p1
.end method

.method public greylist-max-o runInternal()V
    .registers 2

    .line 756
    monitor-enter p0

    .line 757
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Daemons$Daemon;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 762
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v0

    invoke-virtual {v0}, Ldalvik/system/VMRuntime;->startHeapTaskProcessor()V

    goto :goto_11

    .line 764
    :catchall_f
    move-exception v0

    goto :goto_1a

    :cond_11
    :goto_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_f

    .line 766
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v0

    invoke-virtual {v0}, Ldalvik/system/VMRuntime;->runHeapTasks()V

    .line 767
    return-void

    .line 764
    :goto_1a
    :try_start_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_f

    throw v0
.end method
