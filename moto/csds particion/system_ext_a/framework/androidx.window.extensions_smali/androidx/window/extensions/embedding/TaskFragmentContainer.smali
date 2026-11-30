.class Landroidx/window/extensions/embedding/TaskFragmentContainer;
.super Ljava/lang/Object;
.source "TaskFragmentContainer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;,
        Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;
    }
.end annotation


# static fields
.field private static final APPEAR_EMPTY_TIMEOUT_MS:I = 0xbb8


# instance fields
.field private final mActivitiesToFinishOnExit:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field mAppearEmptyTimeout:Ljava/lang/Runnable;

.field private final mAssociatedActivityToken:Landroid/os/IBinder;

.field private final mContainersToFinishOnExit:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;",
            ">;"
        }
    .end annotation
.end field

.field private final mController:Landroidx/window/extensions/embedding/SplitController;

.field private mHasCrossProcessActivities:Z

.field mInfo:Landroid/window/TaskFragmentInfo;

.field private mIsFinished:Z

.field private mIsIsolatedNavigationEnabled:Z

.field private mIsPinned:Z

.field private mLastAdjacentParams:Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;

.field private mLastAdjacentTaskFragment:Landroid/os/IBinder;

.field private mLastAnimationParams:Landroid/window/TaskFragmentAnimationParams;

.field private mLastCompanionTaskFragment:Landroid/os/IBinder;

.field private mLastDimOnTask:Z

.field private final mLastRequestedBounds:Landroid/graphics/Rect;

.field private mLastRequestedWindowingMode:I

.field private final mLaunchOptions:Landroid/os/Bundle;

.field private final mOverlayTag:Ljava/lang/String;

.field final mPendingAppearedActivities:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field final mPendingAppearedInRequestedTaskFragmentActivities:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field private mPendingAppearedIntent:Landroid/content/Intent;

.field private final mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

.field private final mToken:Landroid/os/IBinder;


# direct methods
.method public static synthetic $r8$lambda$QWuIm9ovSAgXlW0GbpcsQ3bh6yk(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 1

    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->lambda$setInfo$0()V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/content/Intent;Landroidx/window/extensions/embedding/TaskContainer;Landroidx/window/extensions/embedding/SplitController;Landroidx/window/extensions/embedding/TaskFragmentContainer;Ljava/lang/String;Landroid/os/Bundle;Landroid/app/Activity;)V
    .registers 13
    .param p1, "pendingAppearedActivity"    # Landroid/app/Activity;
    .param p2, "pendingAppearedIntent"    # Landroid/content/Intent;
    .param p3, "taskContainer"    # Landroidx/window/extensions/embedding/TaskContainer;
    .param p4, "controller"    # Landroidx/window/extensions/embedding/SplitController;
    .param p5, "pairedPrimaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p6, "overlayTag"    # Ljava/lang/String;
    .param p7, "launchOptions"    # Landroid/os/Bundle;
    .param p8, "associatedActivity"    # Landroid/app/Activity;

    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedInRequestedTaskFragmentActivities:Ljava/util/ArrayList;

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mContainersToFinishOnExit:Ljava/util/List;

    .line 105
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mActivitiesToFinishOnExit:Ljava/util/List;

    .line 114
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLaunchOptions:Landroid/os/Bundle;

    .line 135
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastRequestedBounds:Landroid/graphics/Rect;

    .line 140
    const/4 v0, 0x0

    iput v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastRequestedWindowingMode:I

    .line 147
    sget-object v0, Landroid/window/TaskFragmentAnimationParams;->DEFAULT:Landroid/window/TaskFragmentAnimationParams;

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastAnimationParams:Landroid/window/TaskFragmentAnimationParams;

    .line 212
    if-nez p1, :cond_38

    if-eqz p2, :cond_3d

    :cond_38
    if-eqz p1, :cond_45

    if-nez p2, :cond_3d

    goto :goto_45

    .line 214
    :cond_3d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "One and only one of pending activity and intent must be non-null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 217
    :cond_45
    :goto_45
    iput-object p4, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    .line 218
    new-instance v0, Landroid/os/Binder;

    const-string v1, "TaskFragmentContainer"

    invoke-direct {v0, v1}, Landroid/os/Binder;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mToken:Landroid/os/IBinder;

    .line 219
    iput-object p3, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

    .line 220
    iput-object p6, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mOverlayTag:Ljava/lang/String;

    .line 221
    if-eqz p8, :cond_5b

    .line 222
    invoke-virtual {p8}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v0

    goto :goto_5c

    :cond_5b
    const/4 v0, 0x0

    :goto_5c
    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAssociatedActivityToken:Landroid/os/IBinder;

    .line 224
    if-eqz p7, :cond_65

    .line 225
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLaunchOptions:Landroid/os/Bundle;

    invoke-virtual {v0, p7}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 228
    :cond_65
    if-eqz p5, :cond_7f

    .line 230
    invoke-virtual {p5}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    if-ne v0, p3, :cond_77

    .line 234
    invoke-virtual {p3, p5}, Landroidx/window/extensions/embedding/TaskContainer;->indexOf(Landroidx/window/extensions/embedding/TaskFragmentContainer;)I

    move-result v0

    .line 235
    .local v0, "primaryIndex":I
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p3, v1, p0}, Landroidx/window/extensions/embedding/TaskContainer;->addTaskFragmentContainer(ILandroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 236
    .end local v0    # "primaryIndex":I
    goto :goto_ad

    .line 231
    :cond_77
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "pairedPrimaryContainer must be in the same Task"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 236
    :cond_7f
    if-eqz p1, :cond_aa

    .line 241
    nop

    .line 242
    invoke-virtual {p3}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskFragmentContainers()Ljava/util/List;

    move-result-object v0

    .line 243
    .local v0, "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 244
    .local v1, "i":I
    :goto_8c
    if-ltz v1, :cond_a4

    .line 245
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 246
    .local v2, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_a4

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getPendingAppearedIntent()Landroid/content/Intent;

    move-result-object v3

    if-nez v3, :cond_a1

    .line 247
    goto :goto_a4

    .line 244
    .end local v2    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_a1
    add-int/lit8 v1, v1, -0x1

    goto :goto_8c

    .line 250
    :cond_a4
    :goto_a4
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p3, v2, p0}, Landroidx/window/extensions/embedding/TaskContainer;->addTaskFragmentContainer(ILandroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 251
    .end local v0    # "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    .end local v1    # "i":I
    goto :goto_ad

    .line 252
    :cond_aa
    invoke-virtual {p3, p0}, Landroidx/window/extensions/embedding/TaskContainer;->addTaskFragmentContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 254
    :goto_ad
    if-eqz p1, :cond_b2

    .line 255
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->addPendingAppearedActivity(Landroid/app/Activity;)V

    .line 257
    :cond_b2
    iput-object p2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedIntent:Landroid/content/Intent;

    .line 260
    invoke-static {}, Lcom/android/window/flags/Flags;->fixPipRestoreToOverlay()Z

    move-result v0

    if-eqz v0, :cond_d8

    if-eqz p6, :cond_d8

    if-eqz p2, :cond_d8

    if-eqz p8, :cond_d8

    .line 261
    invoke-virtual {p8}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_d8

    .line 262
    invoke-virtual {p8}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v0

    .line 263
    .local v0, "associatedActivityToken":Landroid/os/IBinder;
    new-instance v1, Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mToken:Landroid/os/IBinder;

    invoke-direct {v1, v2, p7, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;-><init>(Landroid/os/IBinder;Landroid/os/Bundle;Landroid/content/Intent;)V

    .line 265
    .local v1, "params":Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    iget-object v2, v2, Landroidx/window/extensions/embedding/SplitController;->mOverlayRestoreParams:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    .end local v0    # "associatedActivityToken":Landroid/os/IBinder;
    .end local v1    # "params":Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;
    :cond_d8
    return-void
.end method

.method synthetic constructor <init>(Landroid/app/Activity;Landroid/content/Intent;Landroidx/window/extensions/embedding/TaskContainer;Landroidx/window/extensions/embedding/SplitController;Landroidx/window/extensions/embedding/TaskFragmentContainer;Ljava/lang/String;Landroid/os/Bundle;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer-IA;)V
    .registers 10

    invoke-direct/range {p0 .. p8}, Landroidx/window/extensions/embedding/TaskFragmentContainer;-><init>(Landroid/app/Activity;Landroid/content/Intent;Landroidx/window/extensions/embedding/TaskContainer;Landroidx/window/extensions/embedding/SplitController;Landroidx/window/extensions/embedding/TaskFragmentContainer;Ljava/lang/String;Landroid/os/Bundle;Landroid/app/Activity;)V

    return-void
.end method

.method private containersToFinishOnExitToString()Ljava/lang/String;
    .registers 5

    .line 1087
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1088
    .local v0, "sb":Ljava/lang/StringBuilder;
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mContainersToFinishOnExit:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1089
    .local v1, "containerIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 1090
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->toString(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1092
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    .line 1093
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d

    .line 1096
    :cond_2d
    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private finishActivities(ZLandroidx/window/extensions/embedding/SplitPresenter;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitController;)V
    .registers 9
    .param p1, "shouldFinishDependent"    # Z
    .param p2, "presenter"    # Landroidx/window/extensions/embedding/SplitPresenter;
    .param p3, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p4, "controller"    # Landroidx/window/extensions/embedding/SplitController;

    .line 703
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->collectNonFinishingActivities()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    .line 704
    .local v1, "activity":Landroid/app/Activity;
    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_29

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    .line 707
    invoke-virtual {v2, v1}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    if-ne v2, p0, :cond_29

    .line 708
    invoke-virtual {v1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/window/WindowContainerTransaction;->finishActivity(Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 710
    .end local v1    # "activity":Landroid/app/Activity;
    :cond_29
    goto :goto_8

    .line 712
    :cond_2a
    if-nez p1, :cond_30

    .line 714
    invoke-direct {p0, p3, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->finishPlaceholderIfAny(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitPresenter;)V

    .line 715
    return-void

    .line 719
    :cond_30
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mContainersToFinishOnExit:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_36
    :goto_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_52

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 720
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iget-boolean v2, v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    if-nez v2, :cond_36

    .line 721
    invoke-virtual {p4, p0, v1}, Landroidx/window/extensions/embedding/SplitController;->shouldRetainAssociatedContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z

    move-result v2

    if-eqz v2, :cond_4d

    .line 722
    goto :goto_36

    .line 724
    :cond_4d
    const/4 v2, 0x1

    invoke-virtual {v1, v2, p2, p3, p4}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->finish(ZLandroidx/window/extensions/embedding/SplitPresenter;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitController;)V

    .line 726
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    goto :goto_36

    .line 727
    :cond_52
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mContainersToFinishOnExit:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 730
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mActivitiesToFinishOnExit:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5d
    :goto_5d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_86

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    .line 731
    .local v1, "activityToken":Landroid/os/IBinder;
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v2, v1}, Landroidx/window/extensions/embedding/SplitController;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v2

    .line 732
    .local v2, "activity":Landroid/app/Activity;
    if-eqz v2, :cond_5d

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_5d

    .line 733
    invoke-virtual {p4, p0, v2}, Landroidx/window/extensions/embedding/SplitController;->shouldRetainAssociatedActivity(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/app/Activity;)Z

    move-result v3

    if-eqz v3, :cond_7e

    .line 734
    goto :goto_5d

    .line 736
    :cond_7e
    invoke-virtual {v2}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {p3, v3}, Landroid/window/WindowContainerTransaction;->finishActivity(Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 737
    .end local v1    # "activityToken":Landroid/os/IBinder;
    .end local v2    # "activity":Landroid/app/Activity;
    goto :goto_5d

    .line 738
    :cond_86
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mActivitiesToFinishOnExit:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 739
    return-void
.end method

.method private finishPlaceholderIfAny(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitPresenter;)V
    .registers 8
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "presenter"    # Landroidx/window/extensions/embedding/SplitPresenter;

    .line 744
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 745
    .local v0, "containersToRemove":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mContainersToFinishOnExit:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 746
    .local v2, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iget-boolean v3, v2, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    if-eqz v3, :cond_1c

    .line 747
    goto :goto_b

    .line 749
    :cond_1c
    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v3, p0, v2}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainers(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v3

    .line 751
    .local v3, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    if-eqz v3, :cond_33

    invoke-virtual {v3}, Landroidx/window/extensions/embedding/SplitContainer;->isPlaceholderContainer()Z

    move-result v4

    if-eqz v4, :cond_33

    .line 752
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v4

    if-ne v4, v2, :cond_33

    .line 754
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 756
    .end local v2    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v3    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    :cond_33
    goto :goto_b

    .line 757
    :cond_34
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mContainersToFinishOnExit:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 758
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 759
    .restart local v2    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    const/4 v3, 0x0

    iget-object v4, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v2, v3, p2, p1, v4}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->finish(ZLandroidx/window/extensions/embedding/SplitPresenter;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitController;)V

    .line 760
    .end local v2    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    goto :goto_3d

    .line 761
    :cond_50
    return-void
.end method

.method private synthetic lambda$setInfo$0()V
    .registers 3

    .line 539
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    iget-object v0, v0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 540
    const/4 v1, 0x0

    :try_start_6
    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAppearEmptyTimeout:Ljava/lang/Runnable;

    .line 543
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v1, p0}, Landroidx/window/extensions/embedding/SplitController;->onTaskFragmentAppearEmptyTimeout(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 544
    monitor-exit v0

    .line 545
    return-void

    .line 544
    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_f

    throw v1
.end method

.method private toString(Z)Ljava/lang/String;
    .registers 5
    .param p1, "includeContainersToFinishOnExit"    # Z

    .line 1069
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TaskFragmentContainer{ parentTaskId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1070
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " token="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mToken:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " topNonFinishingActivity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1072
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " runningActivityCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1073
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getRunningActivityCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " isFinished="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " overlayTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mOverlayTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " associatedActivityToken="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAssociatedActivityToken:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " lastRequestedBounds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastRequestedBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pendingAppearedActivities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1079
    if-eqz p1, :cond_91

    .line 1080
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " containersToFinishOnExit="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->containersToFinishOnExitToString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_93

    :cond_91
    const-string v1, ""

    :goto_93
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " activitiesToFinishOnExit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mActivitiesToFinishOnExit:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " info="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1069
    return-object v0
.end method

.method private updateActivityClientRecordTaskFragmentToken(Landroid/os/IBinder;)V
    .registers 4
    .param p1, "activityToken"    # Landroid/os/IBinder;

    .line 408
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/ActivityThread;->getActivityClient(Landroid/os/IBinder;)Landroid/app/ActivityThread$ActivityClientRecord;

    move-result-object v0

    .line 409
    .local v0, "record":Landroid/app/ActivityThread$ActivityClientRecord;
    if-eqz v0, :cond_e

    .line 410
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mToken:Landroid/os/IBinder;

    iput-object v1, v0, Landroid/app/ActivityThread$ActivityClientRecord;->mTaskFragmentToken:Landroid/os/IBinder;

    .line 412
    :cond_e
    return-void
.end method


# virtual methods
.method addActivityToFinishOnExit(Landroid/app/Activity;)V
    .registers 4
    .param p1, "activityToFinish"    # Landroid/app/Activity;

    .line 630
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    if-eqz v0, :cond_5

    .line 631
    return-void

    .line 633
    :cond_5
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mActivitiesToFinishOnExit:Ljava/util/List;

    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 634
    return-void
.end method

.method addContainerToFinishOnExit(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 3
    .param p1, "containerToFinish"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 603
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    if-eqz v0, :cond_5

    .line 604
    return-void

    .line 606
    :cond_5
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mContainersToFinishOnExit:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 607
    return-void
.end method

.method addPendingAppearedActivity(Landroid/app/Activity;)V
    .registers 4
    .param p1, "pendingAppearedActivity"    # Landroid/app/Activity;

    .line 391
    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v0

    .line 392
    .local v0, "activityToken":Landroid/os/IBinder;
    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->hasActivity(Landroid/os/IBinder;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 393
    return-void

    .line 397
    :cond_b
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v1, v0}, Landroidx/window/extensions/embedding/TaskContainer;->cleanupPendingAppearedActivity(Landroid/os/IBinder;)V

    .line 398
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 399
    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->updateActivityClientRecordTaskFragmentToken(Landroid/os/IBinder;)V

    .line 400
    return-void
.end method

.method addPendingAppearedInRequestedTaskFragmentActivity(Landroid/app/Activity;)V
    .registers 5
    .param p1, "activity"    # Landroid/app/Activity;

    .line 934
    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v0

    .line 935
    .local v0, "activityToken":Landroid/os/IBinder;
    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->hasActivity(Landroid/os/IBinder;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 936
    return-void

    .line 938
    :cond_b
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedInRequestedTaskFragmentActivities:Ljava/util/ArrayList;

    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 939
    return-void
.end method

.method areLastRequestedAnimationParamsEqual(Landroid/window/TaskFragmentAnimationParams;)Z
    .registers 3
    .param p1, "animationParams"    # Landroid/window/TaskFragmentAnimationParams;

    .line 816
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastAnimationParams:Landroid/window/TaskFragmentAnimationParams;

    invoke-virtual {v0, p1}, Landroid/window/TaskFragmentAnimationParams;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method areLastRequestedBoundsEqual(Landroid/graphics/Rect;)Z
    .registers 3
    .param p1, "relBounds"    # Landroid/graphics/Rect;

    .line 773
    if-nez p1, :cond_a

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastRequestedBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    :cond_a
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastRequestedBounds:Landroid/graphics/Rect;

    .line 774
    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_12
    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 773
    :goto_15
    return v0
.end method

.method clearLastAdjacentTaskFragment()V
    .registers 4

    .line 854
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastAdjacentTaskFragment:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 855
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastAdjacentTaskFragment:Landroid/os/IBinder;

    invoke-virtual {v0, v2}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    goto :goto_f

    .line 856
    :cond_e
    move-object v0, v1

    :goto_f
    nop

    .line 857
    .local v0, "lastAdjacentTaskFragment":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastAdjacentTaskFragment:Landroid/os/IBinder;

    .line 858
    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastAdjacentParams:Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;

    .line 859
    if-eqz v0, :cond_19

    .line 861
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->clearLastAdjacentTaskFragment()V

    .line 863
    :cond_19
    return-void
.end method

.method clearPendingAppearedActivities()V
    .registers 5

    .line 422
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 425
    .local v0, "cleanupActivities":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 426
    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedIntent:Landroid/content/Intent;

    .line 429
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/IBinder;

    .line 430
    .local v2, "activityToken":Landroid/os/IBinder;
    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v3, v2}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    .line 432
    .local v3, "curContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v3, :cond_2a

    .line 433
    invoke-direct {v3, v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->updateActivityClientRecordTaskFragmentToken(Landroid/os/IBinder;)V

    .line 435
    .end local v2    # "activityToken":Landroid/os/IBinder;
    .end local v3    # "curContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_2a
    goto :goto_13

    .line 436
    :cond_2b
    return-void
.end method

.method clearPendingAppearedIntentIfNeeded(Landroid/content/Intent;)V
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 487
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedIntent:Landroid/content/Intent;

    if-eqz v0, :cond_d

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedIntent:Landroid/content/Intent;

    if-eq v0, p1, :cond_9

    goto :goto_d

    .line 490
    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedIntent:Landroid/content/Intent;

    .line 491
    return-void

    .line 488
    :cond_d
    :goto_d
    return-void
.end method

.method collectNonFinishingActivities()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 280
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->collectNonFinishingActivities(Z)Ljava/util/List;

    move-result-object v0

    .line 281
    .local v0, "activities":Ljava/util/List;, "Ljava/util/List<Landroid/app/Activity;>;"
    if-eqz v0, :cond_8

    .line 285
    return-object v0

    .line 282
    :cond_8
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Result activities should never be null when checkIfstable is false."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method collectNonFinishingActivities(Z)Ljava/util/List;
    .registers 8
    .param p1, "checkIfStable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 299
    const/4 v0, 0x0

    if-eqz p1, :cond_18

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-eqz v1, :cond_17

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    .line 300
    invoke-virtual {v1}, Landroid/window/TaskFragmentInfo;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_17

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_18

    .line 301
    :cond_17
    return-object v0

    .line 304
    :cond_18
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 305
    .local v1, "allActivities":Ljava/util/List;, "Ljava/util/List<Landroid/app/Activity;>;"
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-eqz v2, :cond_58

    .line 307
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v2}, Landroid/window/TaskFragmentInfo;->getActivities()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_58

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/IBinder;

    .line 308
    .local v3, "token":Landroid/os/IBinder;
    iget-object v4, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v4, v3}, Landroidx/window/extensions/embedding/SplitController;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v4

    .line 309
    .local v4, "activity":Landroid/app/Activity;
    if-eqz v4, :cond_49

    invoke-virtual {v4}, Landroid/app/Activity;->isFinishing()Z

    move-result v5

    if-nez v5, :cond_49

    .line 310
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_57

    .line 312
    :cond_49
    if-eqz p1, :cond_57

    .line 315
    if-nez v4, :cond_56

    iget-object v5, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v5}, Landroidx/window/extensions/embedding/TaskContainer;->isVisible()Z

    move-result v5

    if-nez v5, :cond_56

    .line 316
    goto :goto_2b

    .line 318
    :cond_56
    return-object v0

    .line 321
    .end local v3    # "token":Landroid/os/IBinder;
    .end local v4    # "activity":Landroid/app/Activity;
    :cond_57
    :goto_57
    goto :goto_2b

    .line 329
    :cond_58
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/IBinder;

    .line 330
    .local v2, "token":Landroid/os/IBinder;
    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v3, v2}, Landroidx/window/extensions/embedding/SplitController;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v3

    .line 331
    .local v3, "activity":Landroid/app/Activity;
    if-eqz v3, :cond_7b

    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_7b

    .line 332
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 334
    .end local v2    # "token":Landroid/os/IBinder;
    .end local v3    # "activity":Landroid/app/Activity;
    :cond_7b
    goto :goto_5e

    .line 335
    :cond_7c
    return-object v1
.end method

.method finish(ZLandroidx/window/extensions/embedding/SplitPresenter;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitController;)V
    .registers 11
    .param p1, "shouldFinishDependent"    # Z
    .param p2, "presenter"    # Landroidx/window/extensions/embedding/SplitPresenter;
    .param p3, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p4, "controller"    # Landroidx/window/extensions/embedding/SplitController;

    .line 665
    const/4 v5, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->finish(ZLandroidx/window/extensions/embedding/SplitPresenter;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitController;Z)V

    .line 666
    return-void
.end method

.method finish(ZLandroidx/window/extensions/embedding/SplitPresenter;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitController;Z)V
    .registers 9
    .param p1, "shouldFinishDependent"    # Z
    .param p2, "presenter"    # Landroidx/window/extensions/embedding/SplitPresenter;
    .param p3, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p4, "controller"    # Landroidx/window/extensions/embedding/SplitController;
    .param p5, "shouldRemoveRecord"    # Z

    .line 675
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1c

    .line 676
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    .line 677
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAppearEmptyTimeout:Ljava/lang/Runnable;

    if-eqz v0, :cond_19

    .line 678
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitController;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAppearEmptyTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 679
    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAppearEmptyTimeout:Ljava/lang/Runnable;

    .line 681
    :cond_19
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->finishActivities(ZLandroidx/window/extensions/embedding/SplitPresenter;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitController;)V

    .line 684
    :cond_1c
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-nez v0, :cond_21

    .line 686
    return-void

    .line 690
    :cond_21
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->deleteTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    .line 691
    if-eqz p5, :cond_2d

    .line 693
    invoke-virtual {p4, p0}, Landroidx/window/extensions/embedding/SplitController;->removeContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 696
    :cond_2d
    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    .line 697
    return-void
.end method

.method finishSelfWithActivityIfNeeded(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activityToken"    # Landroid/os/IBinder;

    .line 459
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    if-eqz v0, :cond_5

    .line 460
    return-void

    .line 463
    :cond_5
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlayWithActivityAssociation()Z

    move-result v0

    if-nez v0, :cond_c

    .line 464
    return-void

    .line 466
    :cond_c
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAssociatedActivityToken:Landroid/os/IBinder;

    if-ne v0, p2, :cond_18

    .line 468
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    iget-object v0, v0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p0, v1}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 470
    :cond_18
    return-void
.end method

.method getAssociatedActivityToken()Landroid/os/IBinder;
    .registers 2

    .line 1042
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAssociatedActivityToken:Landroid/os/IBinder;

    return-object v0
.end method

.method getBottomMostActivity()Landroid/app/Activity;
    .registers 3

    .line 591
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->collectNonFinishingActivities()Ljava/util/List;

    move-result-object v0

    .line 592
    .local v0, "activities":Ljava/util/List;, "Ljava/util/List<Landroid/app/Activity;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v1, 0x0

    goto :goto_13

    :cond_c
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    :goto_13
    return-object v1
.end method

.method getInfo()Landroid/window/TaskFragmentInfo;
    .registers 2

    .line 528
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    return-object v0
.end method

.method getLastRequestedBounds()Landroid/graphics/Rect;
    .registers 2

    .line 791
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastRequestedBounds:Landroid/graphics/Rect;

    return-object v0
.end method

.method getLaunchOptions()Landroid/os/Bundle;
    .registers 2

    .line 1028
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLaunchOptions:Landroid/os/Bundle;

    return-object v0
.end method

.method getMinDimensions()Landroid/util/Size;
    .registers 8

    .line 970
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-nez v0, :cond_6

    .line 971
    const/4 v0, 0x0

    return-object v0

    .line 973
    :cond_6
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->getMinimumWidth()I

    move-result v0

    .line 974
    .local v0, "maxMinWidth":I
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v1}, Landroid/window/TaskFragmentInfo;->getMinimumHeight()I

    move-result v1

    .line 975
    .local v1, "maxMinHeight":I
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_18
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_42

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/IBinder;

    .line 976
    .local v3, "activityToken":Landroid/os/IBinder;
    iget-object v4, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v4, v3}, Landroidx/window/extensions/embedding/SplitController;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v4

    .line 977
    .local v4, "activity":Landroid/app/Activity;
    invoke-static {v4}, Landroidx/window/extensions/embedding/SplitPresenter;->getMinDimensions(Landroid/app/Activity;)Landroid/util/Size;

    move-result-object v5

    .line 978
    .local v5, "minDimensions":Landroid/util/Size;
    if-nez v5, :cond_31

    .line 979
    goto :goto_18

    .line 981
    :cond_31
    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v6

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 982
    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 983
    .end local v3    # "activityToken":Landroid/os/IBinder;
    .end local v4    # "activity":Landroid/app/Activity;
    .end local v5    # "minDimensions":Landroid/util/Size;
    goto :goto_18

    .line 984
    :cond_42
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedIntent:Landroid/content/Intent;

    if-eqz v2, :cond_5e

    .line 985
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedIntent:Landroid/content/Intent;

    invoke-static {v2}, Landroidx/window/extensions/embedding/SplitPresenter;->getMinDimensions(Landroid/content/Intent;)Landroid/util/Size;

    move-result-object v2

    .line 986
    .local v2, "minDimensions":Landroid/util/Size;
    if-eqz v2, :cond_5e

    .line 987
    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 988
    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 991
    .end local v2    # "minDimensions":Landroid/util/Size;
    :cond_5e
    new-instance v2, Landroid/util/Size;

    invoke-direct {v2, v0, v1}, Landroid/util/Size;-><init>(II)V

    return-object v2
.end method

.method getOverlayTag()Ljava/lang/String;
    .registers 2

    .line 1017
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mOverlayTag:Ljava/lang/String;

    return-object v0
.end method

.method getPendingAppearedIntent()Landroid/content/Intent;
    .registers 2

    .line 474
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedIntent:Landroid/content/Intent;

    return-object v0
.end method

.method getRunningActivityCount()I
    .registers 3

    .line 514
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 515
    .local v0, "count":I
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-eqz v1, :cond_11

    .line 516
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v1}, Landroid/window/TaskFragmentInfo;->getRunningActivityCount()I

    move-result v1

    add-int/2addr v0, v1

    .line 518
    :cond_11
    return v0
.end method

.method getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;
    .registers 2

    .line 965
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

    return-object v0
.end method

.method getTaskFragmentToken()Landroid/os/IBinder;
    .registers 2

    .line 274
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mToken:Landroid/os/IBinder;

    return-object v0
.end method

.method getTaskId()I
    .registers 2

    .line 959
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskId()I

    move-result v0

    return v0
.end method

.method getTopNonFinishingActivity()Landroid/app/Activity;
    .registers 3

    .line 585
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->collectNonFinishingActivities()Ljava/util/List;

    move-result-object v0

    .line 586
    .local v0, "activities":Ljava/util/List;, "Ljava/util/List<Landroid/app/Activity;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v1, 0x0

    goto :goto_18

    :cond_c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    :goto_18
    return-object v1
.end method

.method hasActivity(Landroid/os/IBinder;)Z
    .registers 3
    .param p1, "activityToken"    # Landroid/os/IBinder;

    .line 498
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v0, p1}, Landroidx/window/extensions/embedding/TaskContainer;->getContainerWithActivity(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    if-ne v0, p0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method hasAppearedActivity(Landroid/os/IBinder;)Z
    .registers 3
    .param p1, "activityToken"    # Landroid/os/IBinder;

    .line 503
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-eqz v0, :cond_12

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->getActivities()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method hasCrossProcessActivities()Z
    .registers 2

    .line 954
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mHasCrossProcessActivities:Z

    return v0
.end method

.method hasPendingAppearedActivity(Landroid/os/IBinder;)Z
    .registers 3
    .param p1, "activityToken"    # Landroid/os/IBinder;

    .line 510
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method isAbove(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 4
    .param p1, "other"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 996
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

    iget-object v1, p1, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

    if-ne v0, v1, :cond_22

    .line 1000
    if-eq p0, p1, :cond_1a

    .line 1003
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v0, p0}, Landroidx/window/extensions/embedding/TaskContainer;->indexOf(Landroidx/window/extensions/embedding/TaskFragmentContainer;)I

    move-result v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v1, p1}, Landroidx/window/extensions/embedding/TaskContainer;->indexOf(Landroidx/window/extensions/embedding/TaskFragmentContainer;)I

    move-result v1

    if-le v0, v1, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    return v0

    .line 1001
    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Trying to compare a TaskFragment with itself."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 997
    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Trying to compare two TaskFragments in different Task."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method isActivityInRequestedTaskFragment(Landroid/os/IBinder;)Z
    .registers 3
    .param p1, "activityToken"    # Landroid/os/IBinder;

    .line 946
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-eqz v0, :cond_12

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->getActivitiesRequestedInTaskFragment()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 947
    const/4 v0, 0x1

    return v0

    .line 949
    :cond_12
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedInRequestedTaskFragmentActivities:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method isAlwaysOnTopOverlay()Z
    .registers 2

    .line 1050
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlay()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAssociatedActivityToken:Landroid/os/IBinder;

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method isEmpty()Z
    .registers 2

    .line 596
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method

.method isFinished()Z
    .registers 2

    .line 764
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    return v0
.end method

.method isInIntermediateState()Z
    .registers 6

    .line 345
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    .line 347
    return v1

    .line 349
    :cond_6
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 351
    return v1

    .line 353
    :cond_f
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    .line 355
    return v1

    .line 358
    :cond_18
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->getActivities()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/IBinder;

    .line 359
    .local v2, "token":Landroid/os/IBinder;
    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v3, v2}, Landroidx/window/extensions/embedding/SplitController;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v3

    .line 360
    .local v3, "activity":Landroid/app/Activity;
    if-nez v3, :cond_3f

    iget-object v4, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mTaskContainer:Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v4}, Landroidx/window/extensions/embedding/TaskContainer;->isVisible()Z

    move-result v4

    if-nez v4, :cond_3f

    .line 363
    goto :goto_22

    .line 365
    :cond_3f
    if-eqz v3, :cond_49

    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-eqz v4, :cond_48

    goto :goto_49

    .line 369
    .end local v2    # "token":Landroid/os/IBinder;
    .end local v3    # "activity":Landroid/app/Activity;
    :cond_48
    goto :goto_22

    .line 367
    .restart local v2    # "token":Landroid/os/IBinder;
    .restart local v3    # "activity":Landroid/app/Activity;
    :cond_49
    :goto_49
    return v1

    .line 370
    .end local v2    # "token":Landroid/os/IBinder;
    .end local v3    # "activity":Landroid/app/Activity;
    :cond_4a
    const/4 v0, 0x0

    return v0
.end method

.method isIsolatedNavigationEnabled()Z
    .registers 2

    .line 883
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsIsolatedNavigationEnabled:Z

    return v0
.end method

.method isLastAdjacentTaskFragmentEqual(Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)Z
    .registers 4
    .param p1, "fragmentToken"    # Landroid/os/IBinder;
    .param p2, "params"    # Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;

    .line 835
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastAdjacentTaskFragment:Landroid/os/IBinder;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastAdjacentParams:Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;

    .line 836
    invoke-static {v0, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 835
    :goto_13
    return v0
.end method

.method isLastCompanionTaskFragmentEqual(Landroid/os/IBinder;)Z
    .registers 3
    .param p1, "fragmentToken"    # Landroid/os/IBinder;

    .line 870
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastCompanionTaskFragment:Landroid/os/IBinder;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method isLastDimOnTask()Z
    .registers 2

    .line 926
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastDimOnTask:Z

    return v0
.end method

.method isLastRequestedWindowingModeEqual(I)Z
    .registers 3
    .param p1, "windowingMode"    # I

    .line 799
    iget v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastRequestedWindowingMode:I

    if-ne v0, p1, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method isOverlay()Z
    .registers 2

    .line 1008
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mOverlayTag:Ljava/lang/String;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method isOverlayWithActivityAssociation()Z
    .registers 2

    .line 1054
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlay()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAssociatedActivityToken:Landroid/os/IBinder;

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method isPinned()Z
    .registers 2

    .line 897
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsPinned:Z

    return v0
.end method

.method isVisible()Z
    .registers 2

    .line 340
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-eqz v0, :cond_e

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method isWaitingActivityAppear()Z
    .registers 2

    .line 523
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-eqz v0, :cond_c

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAppearEmptyTimeout:Ljava/lang/Runnable;

    if-eqz v0, :cond_e

    :cond_c
    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method onActivityDestroyed(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V
    .registers 4
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activityToken"    # Landroid/os/IBinder;

    .line 447
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->removePendingAppearedActivity(Landroid/os/IBinder;)V

    .line 448
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-eqz v0, :cond_10

    .line 450
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->getActivities()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 452
    :cond_10
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mActivitiesToFinishOnExit:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 453
    invoke-virtual {p0, p1, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->finishSelfWithActivityIfNeeded(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    .line 454
    return-void
.end method

.method onFinishingActivityPaused(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V
    .registers 3
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activityToken"    # Landroid/os/IBinder;

    .line 441
    invoke-virtual {p0, p1, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->finishSelfWithActivityIfNeeded(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    .line 442
    return-void
.end method

.method removeActivityToFinishOnExit(Landroid/app/Activity;)V
    .registers 4
    .param p1, "activityToRemove"    # Landroid/app/Activity;

    .line 640
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    if-eqz v0, :cond_5

    .line 641
    return-void

    .line 643
    :cond_5
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mActivitiesToFinishOnExit:Ljava/util/List;

    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 644
    return-void
.end method

.method removeContainerToFinishOnExit(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 3
    .param p1, "containerToRemove"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 613
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->removeContainersToFinishOnExit(Ljava/util/List;)V

    .line 614
    return-void
.end method

.method removeContainersToFinishOnExit(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;",
            ">;)V"
        }
    .end annotation

    .line 620
    .local p1, "containersToRemove":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    if-eqz v0, :cond_5

    .line 621
    return-void

    .line 623
    :cond_5
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mContainersToFinishOnExit:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 624
    return-void
.end method

.method removePendingAppearedActivity(Landroid/os/IBinder;)V
    .registers 3
    .param p1, "activityToken"    # Landroid/os/IBinder;

    .line 415
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 417
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedInRequestedTaskFragmentActivities:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 418
    return-void
.end method

.method resetDependencies()V
    .registers 2

    .line 648
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    if-eqz v0, :cond_5

    .line 649
    return-void

    .line 651
    :cond_5
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mContainersToFinishOnExit:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 652
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mActivitiesToFinishOnExit:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 653
    return-void
.end method

.method setInfo(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentInfo;)V
    .registers 8
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "info"    # Landroid/window/TaskFragmentInfo;

    .line 533
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsFinished:Z

    const/4 v1, 0x0

    if-nez v0, :cond_39

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-nez v0, :cond_39

    invoke-virtual {p2}, Landroid/window/TaskFragmentInfo;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 537
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedIntent:Landroid/content/Intent;

    if-nez v0, :cond_24

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1c

    goto :goto_24

    .line 548
    :cond_1c
    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAppearEmptyTimeout:Ljava/lang/Runnable;

    .line 549
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0, p1, p0}, Landroidx/window/extensions/embedding/SplitController;->onTaskFragmentAppearEmptyTimeout(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    goto :goto_50

    .line 538
    :cond_24
    :goto_24
    new-instance v0, Landroidx/window/extensions/embedding/TaskFragmentContainer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer$$ExternalSyntheticLambda0;-><init>(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAppearEmptyTimeout:Ljava/lang/Runnable;

    .line 546
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitController;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAppearEmptyTimeout:Ljava/lang/Runnable;

    const-wide/16 v3, 0xbb8

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_50

    .line 551
    :cond_39
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAppearEmptyTimeout:Ljava/lang/Runnable;

    if-eqz v0, :cond_50

    invoke-virtual {p2}, Landroid/window/TaskFragmentInfo;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_50

    .line 552
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mController:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitController;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAppearEmptyTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 553
    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mAppearEmptyTimeout:Ljava/lang/Runnable;

    .line 556
    :cond_50
    :goto_50
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mHasCrossProcessActivities:Z

    .line 557
    iput-object p2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    .line 558
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    if-eqz v0, :cond_a6

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_62

    goto :goto_a6

    .line 564
    :cond_62
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->getRunningActivityCount()I

    move-result v0

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v2}, Landroid/window/TaskFragmentInfo;->getActivities()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-eq v0, v2, :cond_77

    .line 565
    iput-boolean v3, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mHasCrossProcessActivities:Z

    .line 569
    :cond_77
    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedIntent:Landroid/content/Intent;

    .line 570
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_82

    .line 571
    return-void

    .line 574
    :cond_82
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mInfo:Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->getActivities()Ljava/util/List;

    move-result-object v0

    .line 575
    .local v0, "infoActivities":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v3

    .local v1, "i":I
    :goto_8f
    if-ltz v1, :cond_a5

    .line 576
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedActivities:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/IBinder;

    .line 577
    .local v2, "activityToken":Landroid/os/IBinder;
    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a2

    .line 578
    invoke-virtual {p0, v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->removePendingAppearedActivity(Landroid/os/IBinder;)V

    .line 575
    .end local v2    # "activityToken":Landroid/os/IBinder;
    :cond_a2
    add-int/lit8 v1, v1, -0x1

    goto :goto_8f

    .line 581
    .end local v1    # "i":I
    :cond_a5
    return-void

    .line 559
    .end local v0    # "infoActivities":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    :cond_a6
    :goto_a6
    return-void
.end method

.method setIsolatedNavigationEnabled(Z)V
    .registers 2
    .param p1, "isolatedNavigationEnabled"    # Z

    .line 888
    iput-boolean p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsIsolatedNavigationEnabled:Z

    .line 889
    return-void
.end method

.method setLastAdjacentTaskFragment(Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)V
    .registers 3
    .param p1, "fragmentToken"    # Landroid/os/IBinder;
    .param p2, "params"    # Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;

    .line 845
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastAdjacentTaskFragment:Landroid/os/IBinder;

    .line 846
    iput-object p2, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastAdjacentParams:Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;

    .line 847
    return-void
.end method

.method setLastCompanionTaskFragment(Landroid/os/IBinder;)V
    .registers 2
    .param p1, "fragmentToken"    # Landroid/os/IBinder;

    .line 878
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastCompanionTaskFragment:Landroid/os/IBinder;

    .line 879
    return-void
.end method

.method setLastDimOnTask(Z)V
    .registers 2
    .param p1, "lastDimOnTask"    # Z

    .line 921
    iput-boolean p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastDimOnTask:Z

    .line 922
    return-void
.end method

.method setLastRequestAnimationParams(Landroid/window/TaskFragmentAnimationParams;)V
    .registers 2
    .param p1, "animationParams"    # Landroid/window/TaskFragmentAnimationParams;

    .line 824
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastAnimationParams:Landroid/window/TaskFragmentAnimationParams;

    .line 825
    return-void
.end method

.method setLastRequestedBounds(Landroid/graphics/Rect;)V
    .registers 3
    .param p1, "relBounds"    # Landroid/graphics/Rect;

    .line 783
    if-nez p1, :cond_8

    .line 784
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastRequestedBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->setEmpty()V

    goto :goto_d

    .line 786
    :cond_8
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastRequestedBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 788
    :goto_d
    return-void
.end method

.method setLastRequestedWindowingMode(I)V
    .registers 2
    .param p1, "windowingModes"    # I

    .line 807
    iput p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mLastRequestedWindowingMode:I

    .line 808
    return-void
.end method

.method setPendingAppearedIntent(Landroid/content/Intent;)V
    .registers 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 478
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mPendingAppearedIntent:Landroid/content/Intent;

    .line 479
    return-void
.end method

.method setPinned(Z)V
    .registers 2
    .param p1, "pinned"    # Z

    .line 906
    iput-boolean p1, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mIsPinned:Z

    .line 907
    return-void
.end method

.method shouldSkipActivityResolving()Z
    .registers 2

    .line 916
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isIsolatedNavigationEnabled()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isPinned()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method toActivityStackIfStable()Landroidx/window/extensions/embedding/ActivityStack;
    .registers 6

    .line 381
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->collectNonFinishingActivities(Z)Ljava/util/List;

    move-result-object v0

    .line 382
    .local v0, "activities":Ljava/util/List;, "Ljava/util/List<Landroid/app/Activity;>;"
    if-nez v0, :cond_9

    .line 383
    const/4 v1, 0x0

    return-object v1

    .line 385
    :cond_9
    new-instance v1, Landroidx/window/extensions/embedding/ActivityStack;

    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isEmpty()Z

    move-result v2

    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mToken:Landroid/os/IBinder;

    .line 386
    invoke-static {v3}, Landroidx/window/extensions/embedding/ActivityStack$Token;->createFromBinder(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/ActivityStack$Token;

    move-result-object v3

    iget-object v4, p0, Landroidx/window/extensions/embedding/TaskFragmentContainer;->mOverlayTag:Ljava/lang/String;

    invoke-direct {v1, v0, v2, v3, v4}, Landroidx/window/extensions/embedding/ActivityStack;-><init>(Ljava/util/List;ZLandroidx/window/extensions/embedding/ActivityStack$Token;Ljava/lang/String;)V

    .line 385
    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 1059
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->toString(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
