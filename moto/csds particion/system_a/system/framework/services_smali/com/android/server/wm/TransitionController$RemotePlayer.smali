.class Lcom/android/server/wm/TransitionController$RemotePlayer;
.super Ljava/lang/Object;
.source "TransitionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/TransitionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "RemotePlayer"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;
    }
.end annotation


# static fields
.field private static final REPORT_RUNNING_GRACE_PERIOD_MS:J = 0xc8L


# instance fields
.field private final mAtm:Lcom/android/server/wm/ActivityTaskManagerService;

.field private final mDelegateProcesses:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "itself"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/os/IBinder;",
            "Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmAtm(Lcom/android/server/wm/TransitionController$RemotePlayer;)Lcom/android/server/wm/ActivityTaskManagerService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mAtm:Lcom/android/server/wm/ActivityTaskManagerService;

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/wm/ActivityTaskManagerService;)V
    .registers 3
    .param p1, "atm"    # Lcom/android/server/wm/ActivityTaskManagerService;

    .line 1576
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1554
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    .line 1577
    iput-object p1, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mAtm:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 1578
    return-void
.end method


# virtual methods
.method clear()V
    .registers 5

    .line 1613
    iget-object v0, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 1614
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_b
    if-ltz v1, :cond_20

    .line 1615
    iget-object v2, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;

    iget-object v2, v2, Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;->mProc:Lcom/android/server/wm/WindowProcessController;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/android/server/wm/WindowProcessController;->setRunningRemoteAnimation(Z)V

    .line 1614
    add-int/lit8 v1, v1, -0x1

    goto :goto_b

    .line 1618
    .end local v1    # "i":I
    :catchall_1e
    move-exception v1

    goto :goto_28

    .line 1614
    .restart local v1    # "i":I
    :cond_20
    nop

    .line 1617
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->clear()V

    .line 1618
    monitor-exit v0

    .line 1619
    return-void

    .line 1618
    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_1e

    throw v1
.end method

.method reportRunning(Landroid/app/IApplicationThread;)Z
    .registers 6
    .param p1, "appThread"    # Landroid/app/IApplicationThread;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1624
    iget-object v0, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 1625
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    invoke-interface {p1}, Landroid/app/IApplicationThread;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;

    .line 1626
    .local v1, "delegate":Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;
    const/4 v2, 0x0

    if-eqz v1, :cond_22

    iget-boolean v3, v1, Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;->mNeedReport:Z

    if-eqz v3, :cond_22

    .line 1629
    iput-boolean v2, v1, Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;->mNeedReport:Z

    .line 1630
    iget-object v3, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mAtm:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mH:Lcom/android/server/wm/ActivityTaskManagerService$H;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_22

    .line 1632
    .end local v1    # "delegate":Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;
    :catchall_20
    move-exception v1

    goto :goto_27

    .restart local v1    # "delegate":Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;
    :cond_22
    :goto_22
    monitor-exit v0

    .line 1633
    if-eqz v1, :cond_26

    const/4 v2, 0x1

    :cond_26
    return v2

    .line 1632
    .end local v1    # "delegate":Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_20

    throw v1
.end method

.method update(Lcom/android/server/wm/WindowProcessController;ZZ)V
    .registers 8
    .param p1, "delegate"    # Lcom/android/server/wm/WindowProcessController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "running"    # Z
    .param p3, "predict"    # Z

    .line 1581
    const/4 v0, 0x1

    if-nez p2, :cond_36

    .line 1582
    iget-object v1, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    monitor-enter v1

    .line 1583
    const/4 v2, 0x0

    .line 1584
    .local v2, "removed":Z
    :try_start_7
    iget-object v3, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    sub-int/2addr v3, v0

    .local v3, "i":I
    :goto_e
    if-ltz v3, :cond_28

    .line 1585
    iget-object v0, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;

    iget-object v0, v0, Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;->mProc:Lcom/android/server/wm/WindowProcessController;

    if-ne v0, p1, :cond_25

    .line 1586
    iget-object v0, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    .line 1587
    const/4 v2, 0x1

    .line 1588
    goto :goto_28

    .line 1592
    .end local v2    # "removed":Z
    .end local v3    # "i":I
    :catchall_23
    move-exception v0

    goto :goto_34

    .line 1584
    .restart local v2    # "removed":Z
    .restart local v3    # "i":I
    :cond_25
    add-int/lit8 v3, v3, -0x1

    goto :goto_e

    .line 1591
    .end local v3    # "i":I
    :cond_28
    :goto_28
    nop

    nop

    if-nez v2, :cond_2e

    monitor-exit v1

    return-void

    .line 1592
    .end local v2    # "removed":Z
    :cond_2e
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_7 .. :try_end_2f} :catchall_23

    .line 1593
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/server/wm/WindowProcessController;->setRunningRemoteAnimation(Z)V

    .line 1594
    return-void

    .line 1592
    :goto_34
    :try_start_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_23

    throw v0

    .line 1596
    :cond_36
    invoke-virtual {p1}, Lcom/android/server/wm/WindowProcessController;->isRunningRemoteTransition()Z

    move-result v1

    if-nez v1, :cond_42

    invoke-virtual {p1}, Lcom/android/server/wm/WindowProcessController;->hasThread()Z

    move-result v1

    if-nez v1, :cond_43

    :cond_42
    goto :goto_6d

    .line 1597
    :cond_43
    invoke-virtual {p1, v0}, Lcom/android/server/wm/WindowProcessController;->setRunningRemoteAnimation(Z)V

    .line 1598
    new-instance v1, Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;-><init>(Lcom/android/server/wm/TransitionController$RemotePlayer;Lcom/android/server/wm/WindowProcessController;)V

    .line 1603
    .local v1, "delegateProc":Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;
    if-eqz p3, :cond_58

    .line 1604
    iput-boolean v0, v1, Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;->mNeedReport:Z

    .line 1605
    iget-object v0, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mAtm:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mH:Lcom/android/server/wm/ActivityTaskManagerService$H;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1607
    :cond_58
    iget-object v0, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 1608
    :try_start_5b
    iget-object v2, p0, Lcom/android/server/wm/TransitionController$RemotePlayer;->mDelegateProcesses:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Lcom/android/server/wm/WindowProcessController;->getThread()Landroid/app/IApplicationThread;

    move-result-object v3

    invoke-interface {v3}, Landroid/app/IApplicationThread;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1609
    monitor-exit v0

    .line 1610
    return-void

    .line 1609
    :catchall_6a
    move-exception v2

    monitor-exit v0
    :try_end_6c
    .catchall {:try_start_5b .. :try_end_6c} :catchall_6a

    throw v2

    .line 1596
    .end local v1    # "delegateProc":Lcom/android/server/wm/TransitionController$RemotePlayer$DelegateProcess;
    :goto_6d
    return-void
.end method
