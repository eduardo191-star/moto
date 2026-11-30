.class Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;
.super Ljava/lang/Object;
.source "ProfilingService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field private final mUid:I

.field final synthetic this$0:Landroid/os/profiling/ProfilingService;


# direct methods
.method constructor <init>(Landroid/os/profiling/ProfilingService;I)V
    .registers 3

    .line 1389
    iput-object p1, p0, Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1390
    iput p2, p0, Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;->mUid:I

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 1

    .line 0
    return-void
.end method

.method public binderDied(Landroid/os/IBinder;)V
    .registers 4

    .line 1403
    iget-object p1, p0, Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;->this$0:Landroid/os/profiling/ProfilingService;

    invoke-static {p1}, Landroid/os/profiling/ProfilingService;->-$$Nest$fgetmLock(Landroid/os/profiling/ProfilingService;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 1404
    :try_start_7
    iget-object v0, p0, Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;->this$0:Landroid/os/profiling/ProfilingService;

    iget-object v0, v0, Landroid/os/profiling/ProfilingService;->mResultCallbacks:Landroid/util/SparseArray;

    iget v1, p0, Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;->mUid:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_19

    .line 1409
    monitor-exit p1

    return-void

    :catchall_17
    move-exception p0

    goto :goto_2b

    .line 1413
    :cond_19
    iget-object v0, p0, Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;->this$0:Landroid/os/profiling/ProfilingService;

    iget-object v0, v0, Landroid/os/profiling/ProfilingService;->mResultCallbacks:Landroid/util/SparseArray;

    iget v1, p0, Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;->mUid:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 1420
    iget-object v0, p0, Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;->this$0:Landroid/os/profiling/ProfilingService;

    iget p0, p0, Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;->mUid:I

    invoke-static {v0, p0}, Landroid/os/profiling/ProfilingService;->-$$Nest$mstopAllProfilingForUid(Landroid/os/profiling/ProfilingService;I)V

    .line 1421
    monitor-exit p1

    return-void

    :goto_2b
    monitor-exit p1
    :try_end_2c
    .catchall {:try_start_7 .. :try_end_2c} :catchall_17

    throw p0
.end method
