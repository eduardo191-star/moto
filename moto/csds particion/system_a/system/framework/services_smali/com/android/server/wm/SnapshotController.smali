.class Lcom/android/server/wm/SnapshotController;
.super Ljava/lang/Object;
.source "SnapshotController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/SnapshotController$ActivitiesByTask;
    }
.end annotation


# instance fields
.field final mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

.field private final mSnapshotPersistQueue:Lcom/android/server/wm/SnapshotPersistQueue;

.field final mTaskSnapshotController:Lcom/android/server/wm/TaskSnapshotController;


# direct methods
.method constructor <init>(Lcom/android/server/wm/WindowManagerService;)V
    .registers 4
    .param p1, "wms"    # Lcom/android/server/wm/WindowManagerService;

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-direct {v0}, Lcom/android/server/wm/SnapshotPersistQueue;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/SnapshotController;->mSnapshotPersistQueue:Lcom/android/server/wm/SnapshotPersistQueue;

    .line 45
    new-instance v0, Lcom/android/server/wm/TaskSnapshotController;

    iget-object v1, p0, Lcom/android/server/wm/SnapshotController;->mSnapshotPersistQueue:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-direct {v0, p1, v1}, Lcom/android/server/wm/TaskSnapshotController;-><init>(Lcom/android/server/wm/WindowManagerService;Lcom/android/server/wm/SnapshotPersistQueue;)V

    iput-object v0, p0, Lcom/android/server/wm/SnapshotController;->mTaskSnapshotController:Lcom/android/server/wm/TaskSnapshotController;

    .line 46
    new-instance v0, Lcom/android/server/wm/ActivitySnapshotController;

    iget-object v1, p0, Lcom/android/server/wm/SnapshotController;->mSnapshotPersistQueue:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-direct {v0, p1, v1}, Lcom/android/server/wm/ActivitySnapshotController;-><init>(Lcom/android/server/wm/WindowManagerService;Lcom/android/server/wm/SnapshotPersistQueue;)V

    iput-object v0, p0, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    .line 47
    return-void
.end method

.method private static isTransitionClose(I)Z
    .registers 2
    .param p0, "type"    # I

    .line 208
    const/4 v0, 0x2

    if-eq p0, v0, :cond_6

    const/4 v0, 0x4

    if-ne p0, v0, :cond_7

    :cond_6
    goto :goto_9

    :cond_7
    const/4 v0, 0x0

    goto :goto_a

    :goto_9
    const/4 v0, 0x1

    :goto_a
    return v0
.end method

.method private static isTransitionOpen(I)Z
    .registers 3
    .param p0, "type"    # I

    .line 205
    const/4 v0, 0x1

    if-eq p0, v0, :cond_6

    const/4 v1, 0x3

    if-ne p0, v1, :cond_7

    :cond_6
    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method


# virtual methods
.method dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 212
    iget-object v0, p0, Lcom/android/server/wm/SnapshotController;->mTaskSnapshotController:Lcom/android/server/wm/TaskSnapshotController;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wm/AbsAppSnapshotController;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 213
    iget-object v0, p0, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wm/ActivitySnapshotController;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 214
    iget-object v0, p0, Lcom/android/server/wm/SnapshotController;->mSnapshotPersistQueue:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wm/SnapshotPersistQueue;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 215
    return-void
.end method

.method notifyAppVisibilityChanged(Lcom/android/server/wm/ActivityRecord;Z)V
    .registers 4
    .param p1, "appWindowToken"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "visible"    # Z

    .line 68
    iget-object v0, p0, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wm/ActivitySnapshotController;->notifyAppVisibilityChanged(Lcom/android/server/wm/ActivityRecord;Z)V

    .line 69
    return-void
.end method

.method onAppDied(Lcom/android/server/wm/ActivityRecord;)V
    .registers 3
    .param p1, "activity"    # Lcom/android/server/wm/ActivityRecord;

    .line 63
    iget-object v0, p0, Lcom/android/server/wm/SnapshotController;->mTaskSnapshotController:Lcom/android/server/wm/TaskSnapshotController;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/AbsAppSnapshotController;->onAppDied(Lcom/android/server/wm/ActivityRecord;)V

    .line 64
    iget-object v0, p0, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/ActivitySnapshotController;->onAppDied(Lcom/android/server/wm/ActivityRecord;)V

    .line 65
    return-void
.end method

.method onAppRemoved(Lcom/android/server/wm/ActivityRecord;)V
    .registers 3
    .param p1, "activity"    # Lcom/android/server/wm/ActivityRecord;

    .line 58
    iget-object v0, p0, Lcom/android/server/wm/SnapshotController;->mTaskSnapshotController:Lcom/android/server/wm/TaskSnapshotController;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/AbsAppSnapshotController;->onAppRemoved(Lcom/android/server/wm/ActivityRecord;)V

    .line 59
    iget-object v0, p0, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/ActivitySnapshotController;->onAppRemoved(Lcom/android/server/wm/ActivityRecord;)V

    .line 60
    return-void
.end method

.method onTransactionReady(ILjava/util/ArrayList;)V
    .registers 13
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/Transition$ChangeInfo;",
            ">;)V"
        }
    .end annotation

    .line 79
    .local p2, "changeInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Transition$ChangeInfo;>;"
    invoke-static {p1}, Lcom/android/server/wm/SnapshotController;->isTransitionOpen(I)Z

    move-result v0

    .line 80
    .local v0, "isTransitionOpen":Z
    invoke-static {p1}, Lcom/android/server/wm/SnapshotController;->isTransitionClose(I)Z

    move-result v1

    .line 81
    .local v1, "isTransitionClose":Z
    if-nez v0, :cond_11

    if-nez v1, :cond_11

    const/16 v2, 0x3e8

    if-ge p1, v2, :cond_11

    .line 82
    return-void

    .line 84
    :cond_11
    const/4 v2, 0x0

    .line 85
    .local v2, "activityTargets":Lcom/android/server/wm/SnapshotController$ActivitiesByTask;
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .local v3, "i":I
    :goto_18
    if-ltz v3, :cond_89

    .line 86
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wm/Transition$ChangeInfo;

    .line 88
    .local v4, "info":Lcom/android/server/wm/Transition$ChangeInfo;
    iget v5, v4, Lcom/android/server/wm/Transition$ChangeInfo;->mWindowingMode:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_26

    goto :goto_86

    .line 89
    :cond_26
    iget-object v5, v4, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    invoke-virtual {v5}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v5

    if-eqz v5, :cond_2f

    goto :goto_86

    .line 90
    :cond_2f
    iget-object v5, v4, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v5

    .line 91
    .local v5, "task":Lcom/android/server/wm/Task;
    if-eqz v5, :cond_46

    iget-boolean v6, v5, Lcom/android/server/wm/TaskFragment;->mCreatedByOrganizer:Z

    if-nez v6, :cond_46

    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v6

    if-nez v6, :cond_46

    .line 92
    iget-object v6, p0, Lcom/android/server/wm/SnapshotController;->mTaskSnapshotController:Lcom/android/server/wm/TaskSnapshotController;

    invoke-virtual {v6, v5, v4}, Lcom/android/server/wm/TaskSnapshotController;->recordSnapshot(Lcom/android/server/wm/Task;Lcom/android/server/wm/Transition$ChangeInfo;)V

    .line 95
    :cond_46
    if-eqz v1, :cond_49

    .line 96
    goto :goto_86

    .line 98
    :cond_49
    iget-object v6, v4, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v6

    nop

    if-nez v6, :cond_5a

    iget-object v6, v4, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    .line 99
    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v6

    if-eqz v6, :cond_86

    .line 100
    :cond_5a
    iget-object v6, v4, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v6

    .line 101
    .local v6, "tf":Lcom/android/server/wm/TaskFragment;
    if-eqz v6, :cond_67

    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->getTopMostActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v7

    goto :goto_6d

    .line 102
    :cond_67
    iget-object v7, v4, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    invoke-virtual {v7}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v7

    :goto_6d
    nop

    .line 103
    .local v7, "ar":Lcom/android/server/wm/ActivityRecord;
    if-eqz v7, :cond_86

    invoke-virtual {v7}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v8

    if-eqz v8, :cond_86

    .line 104
    if-nez v2, :cond_83

    .line 105
    new-instance v8, Lcom/android/server/wm/SnapshotController$ActivitiesByTask;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Lcom/android/server/wm/SnapshotController$ActivitiesByTask;-><init>(Lcom/android/server/wm/SnapshotController$ActivitiesByTask-IA;)V

    move-object v2, v8

    .line 107
    :cond_83
    invoke-virtual {v2, v7}, Lcom/android/server/wm/SnapshotController$ActivitiesByTask;->put(Lcom/android/server/wm/ActivityRecord;)V

    .line 85
    .end local v4    # "info":Lcom/android/server/wm/Transition$ChangeInfo;
    .end local v5    # "task":Lcom/android/server/wm/Task;
    .end local v6    # "tf":Lcom/android/server/wm/TaskFragment;
    .end local v7    # "ar":Lcom/android/server/wm/ActivityRecord;
    :cond_86
    :goto_86
    add-int/lit8 v3, v3, -0x1

    goto :goto_18

    :cond_89
    nop

    .line 111
    .end local v3    # "i":I
    if-eqz v2, :cond_91

    .line 112
    iget-object v3, p0, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    invoke-virtual {v2, v3}, Lcom/android/server/wm/SnapshotController$ActivitiesByTask;->recordSnapshot(Lcom/android/server/wm/ActivitySnapshotController;)V

    .line 114
    :cond_91
    return-void
.end method

.method onTransitionFinish(ILjava/util/ArrayList;)V
    .registers 15
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/Transition$ChangeInfo;",
            ">;)V"
        }
    .end annotation

    .line 170
    .local p2, "changeInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Transition$ChangeInfo;>;"
    invoke-static {p1}, Lcom/android/server/wm/SnapshotController;->isTransitionOpen(I)Z

    move-result v0

    .line 171
    .local v0, "isTransitionOpen":Z
    invoke-static {p1}, Lcom/android/server/wm/SnapshotController;->isTransitionClose(I)Z

    move-result v1

    .line 172
    .local v1, "isTransitionClose":Z
    if-nez v0, :cond_10

    if-nez v1, :cond_10

    const/16 v2, 0x3e8

    if-lt p1, v2, :cond_16

    .line 173
    :cond_10
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 174
    :cond_16
    return-void

    .line 176
    :cond_17
    const-string v2, "SnapshotController_analysis"

    const-wide/16 v3, 0x20

    invoke-static {v3, v4, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 177
    iget-object v2, p0, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivitySnapshotController;->beginSnapshotProcess()V

    .line 178
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 179
    .local v2, "windows":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/WindowContainer;>;"
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    .local v5, "i":I
    :goto_2e
    if-ltz v5, :cond_51

    .line 180
    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wm/Transition$ChangeInfo;

    iget-object v6, v6, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    .line 181
    .local v6, "wc":Lcom/android/server/wm/WindowContainer;
    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v7

    if-nez v7, :cond_4b

    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v7

    if-nez v7, :cond_4b

    .line 182
    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v7

    if-nez v7, :cond_4b

    .line 183
    goto :goto_4e

    .line 185
    :cond_4b
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    .end local v6    # "wc":Lcom/android/server/wm/WindowContainer;
    :goto_4e
    add-int/lit8 v5, v5, -0x1

    goto :goto_2e

    :cond_51
    nop

    .line 187
    .end local v5    # "i":I
    iget-object v5, p0, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    invoke-virtual {v5, v2}, Lcom/android/server/wm/ActivitySnapshotController;->handleTransitionFinish(Ljava/util/ArrayList;)V

    .line 188
    iget-object v5, p0, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    invoke-virtual {v5}, Lcom/android/server/wm/ActivitySnapshotController;->endSnapshotProcess()V

    .line 190
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    .restart local v5    # "i":I
    :goto_62
    if-ltz v5, :cond_91

    .line 191
    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wm/Transition$ChangeInfo;

    iget-object v6, v6, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    .line 192
    .restart local v6    # "wc":Lcom/android/server/wm/WindowContainer;
    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v7

    .line 193
    .local v7, "task":Lcom/android/server/wm/Task;
    if-eqz v7, :cond_8e

    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v8

    if-eqz v8, :cond_8e

    .line 194
    iget-object v8, p0, Lcom/android/server/wm/SnapshotController;->mTaskSnapshotController:Lcom/android/server/wm/TaskSnapshotController;

    iget v9, v7, Lcom/android/server/wm/Task;->mTaskId:I

    iget v10, v7, Lcom/android/server/wm/Task;->mUserId:I

    const/4 v11, 0x0

    invoke-virtual {v8, v9, v10, v11, v11}, Lcom/android/server/wm/TaskSnapshotController;->getSnapshot(IIZZ)Landroid/window/TaskSnapshot;

    move-result-object v8

    .line 196
    .local v8, "snapshot":Landroid/window/TaskSnapshot;
    if-eqz v8, :cond_8e

    .line 197
    iget-object v9, p0, Lcom/android/server/wm/SnapshotController;->mTaskSnapshotController:Lcom/android/server/wm/TaskSnapshotController;

    iget v10, v7, Lcom/android/server/wm/Task;->mTaskId:I

    iget v11, v7, Lcom/android/server/wm/Task;->mUserId:I

    invoke-virtual {v9, v10, v11}, Lcom/android/server/wm/TaskSnapshotController;->removeAndDeleteSnapshot(II)V

    .line 190
    .end local v6    # "wc":Lcom/android/server/wm/WindowContainer;
    .end local v7    # "task":Lcom/android/server/wm/Task;
    .end local v8    # "snapshot":Landroid/window/TaskSnapshot;
    :cond_8e
    add-int/lit8 v5, v5, -0x1

    goto :goto_62

    :cond_91
    nop

    .line 201
    .end local v5    # "i":I
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 202
    return-void
.end method

.method onTransitionStarting(Lcom/android/server/wm/DisplayContent;)V
    .registers 4
    .param p1, "displayContent"    # Lcom/android/server/wm/DisplayContent;

    .line 73
    iget-object v0, p0, Lcom/android/server/wm/SnapshotController;->mTaskSnapshotController:Lcom/android/server/wm/TaskSnapshotController;

    iget-object v1, p1, Lcom/android/server/wm/DisplayContent;->mClosingApps:Landroid/util/ArraySet;

    invoke-virtual {v0, v1}, Lcom/android/server/wm/TaskSnapshotController;->handleClosingApps(Landroid/util/ArraySet;)V

    .line 74
    return-void
.end method

.method setPause(Z)V
    .registers 3
    .param p1, "paused"    # Z

    .line 54
    iget-object v0, p0, Lcom/android/server/wm/SnapshotController;->mSnapshotPersistQueue:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/SnapshotPersistQueue;->setPaused(Z)V

    .line 55
    return-void
.end method

.method systemReady()V
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/android/server/wm/SnapshotController;->mSnapshotPersistQueue:Lcom/android/server/wm/SnapshotPersistQueue;

    invoke-virtual {v0}, Lcom/android/server/wm/SnapshotPersistQueue;->systemReady()V

    .line 51
    return-void
.end method
