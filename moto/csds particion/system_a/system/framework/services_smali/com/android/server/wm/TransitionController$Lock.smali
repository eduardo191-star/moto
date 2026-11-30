.class Lcom/android/server/wm/TransitionController$Lock;
.super Ljava/lang/Object;
.source "TransitionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/TransitionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Lock"
.end annotation


# instance fields
.field private mTransitionWaiters:I

.field final synthetic this$0:Lcom/android/server/wm/TransitionController;


# direct methods
.method constructor <init>(Lcom/android/server/wm/TransitionController;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/wm/TransitionController;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1735
    iput-object p1, p0, Lcom/android/server/wm/TransitionController$Lock;->this$0:Lcom/android/server/wm/TransitionController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1736
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/wm/TransitionController$Lock;->mTransitionWaiters:I

    return-void
.end method


# virtual methods
.method doNotifyLocked()V
    .registers 2

    .line 1766
    monitor-enter p0

    .line 1767
    :try_start_1
    iget v0, p0, Lcom/android/server/wm/TransitionController$Lock;->mTransitionWaiters:I

    if-lez v0, :cond_b

    .line 1768
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    goto :goto_b

    .line 1770
    :catchall_9
    move-exception v0

    goto :goto_d

    :cond_b
    :goto_b
    monitor-exit p0

    .line 1771
    return-void

    .line 1770
    :goto_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_9

    throw v0
.end method

.method runWhenIdle(JLjava/lang/Runnable;)V
    .registers 12
    .param p1, "timeout"    # J
    .param p3, "r"    # Ljava/lang/Runnable;

    .line 1738
    iget-object v0, p0, Lcom/android/server/wm/TransitionController$Lock;->this$0:Lcom/android/server/wm/TransitionController;

    iget-object v0, v0, Lcom/android/server/wm/TransitionController;->mAtm:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 1739
    :try_start_a
    iget-object v1, p0, Lcom/android/server/wm/TransitionController$Lock;->this$0:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v1}, Lcom/android/server/wm/TransitionController;->inTransition()Z

    move-result v1

    if-nez v1, :cond_1c

    .line 1740
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 1741
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_1a

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 1744
    :catchall_1a
    move-exception v1

    goto :goto_6e

    .line 1743
    :cond_1c
    :try_start_1c
    iget v1, p0, Lcom/android/server/wm/TransitionController$Lock;->mTransitionWaiters:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wm/TransitionController$Lock;->mTransitionWaiters:I

    .line 1744
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_1a

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .line 1745
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 1746
    .local v1, "startTime":J
    add-long v3, v1, p1

    .line 1748
    .local v3, "endTime":J
    :goto_2c
    iget-object v0, p0, Lcom/android/server/wm/TransitionController$Lock;->this$0:Lcom/android/server/wm/TransitionController;

    iget-object v0, v0, Lcom/android/server/wm/TransitionController;->mAtm:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v5, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v5

    .line 1749
    :try_start_36
    iget-object v0, p0, Lcom/android/server/wm/TransitionController$Lock;->this$0:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v0}, Lcom/android/server/wm/TransitionController;->inTransition()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    cmp-long v0, v6, v3

    if-lez v0, :cond_47

    :cond_46
    goto :goto_5b

    .line 1754
    :cond_47
    monitor-exit v5
    :try_end_48
    .catchall {:try_start_36 .. :try_end_48} :catchall_59

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .line 1755
    monitor-enter p0

    .line 1757
    :try_start_4c
    invoke-virtual {p0, p1, p2}, Ljava/lang/Object;->wait(J)V
    :try_end_4f
    .catch Ljava/lang/InterruptedException; {:try_start_4c .. :try_end_4f} :catch_54
    .catchall {:try_start_4c .. :try_end_4f} :catchall_52

    .line 1760
    nop

    .line 1761
    :try_start_50
    monitor-exit p0

    goto :goto_2c

    :catchall_52
    move-exception v0

    goto :goto_57

    .line 1758
    :catch_54
    move-exception v0

    .line 1759
    .local v0, "e":Ljava/lang/InterruptedException;
    monitor-exit p0

    return-void

    .line 1761
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_57
    monitor-exit p0
    :try_end_58
    .catchall {:try_start_50 .. :try_end_58} :catchall_52

    throw v0

    .line 1754
    :catchall_59
    move-exception v0

    goto :goto_69

    .line 1750
    :goto_5b
    :try_start_5b
    iget v0, p0, Lcom/android/server/wm/TransitionController$Lock;->mTransitionWaiters:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/wm/TransitionController$Lock;->mTransitionWaiters:I

    .line 1751
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 1752
    monitor-exit v5
    :try_end_65
    .catchall {:try_start_5b .. :try_end_65} :catchall_59

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 1754
    :goto_69
    :try_start_69
    monitor-exit v5
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_59

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v0

    .line 1744
    .end local v1    # "startTime":J
    .end local v3    # "endTime":J
    :goto_6e
    :try_start_6e
    monitor-exit v0
    :try_end_6f
    .catchall {:try_start_6e .. :try_end_6f} :catchall_1a

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method
