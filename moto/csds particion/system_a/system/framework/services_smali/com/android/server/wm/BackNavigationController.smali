.class Lcom/android/server/wm/BackNavigationController;
.super Ljava/lang/Object;
.source "BackNavigationController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/BackNavigationController$NavigationMonitor;,
        Lcom/android/server/wm/BackNavigationController$AnimationHandler;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CoreBackPreview"

.field private static sDefaultAnimationResId:I

.field static final sPredictBackEnable:Z


# instance fields
.field private mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

.field private mBackAnimationInProgress:Z

.field private mLastBackType:I

.field private final mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

.field private mPendingAnimation:Ljava/lang/Runnable;

.field private mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

.field private mShowWallpaper:Z

.field private final mTmpCloseApps:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/WindowContainer;",
            ">;"
        }
    .end annotation
.end field

.field private final mTmpOpenApps:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/WindowContainer;",
            ">;"
        }
    .end annotation
.end field

.field private mWaitTransitionFinish:Lcom/android/server/wm/Transition;

.field private mWindowManagerService:Lcom/android/server/wm/WindowManagerService;


# direct methods
.method public static synthetic $r8$lambda$4vy4ODzqwf9KsBnQK5usIyMQEB0(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackNavigationController;->lambda$getAnimatablePrevActivities$4(Lcom/android/server/wm/ActivityRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$9FAtneOmsYwhkA7x9NZbSzZmCVg(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackNavigationController;->lambda$getAnimatablePrevActivities$5(Lcom/android/server/wm/ActivityRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ZWcHyBw4KQ0liM5RskEDFSCfIrs(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackNavigationController;->lambda$getAnimatablePrevActivities$7(Lcom/android/server/wm/ActivityRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$aEfh57pa9MPfvpbItwbYJ6J73d4(Lcom/android/server/wm/BackNavigationController;Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wm/BackNavigationController;->lambda$startBackNavigation$0(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gshHKHPxDLeT-CusDPid5DQ5E7U(Lcom/android/server/wm/BackNavigationController;ILandroid/os/Bundle;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wm/BackNavigationController;->lambda$startBackNavigation$3(ILandroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jtdGhPvR6R8BpMfaHPUFhfbu-Xk(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackNavigationController;->lambda$getAnimatablePrevActivities$6(Lcom/android/server/wm/ActivityRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$kHoCsZZXCtACviyAxEuj1l9dBBE(Lcom/android/server/wm/Task;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackNavigationController;->lambda$startBackNavigation$1(Lcom/android/server/wm/Task;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$tgk0ALpZ5oEG_CaguMaHjcvH4dU(Lcom/android/server/wm/ActivityRecord;)Landroid/content/ComponentName;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackNavigationController;->lambda$startBackNavigation$2(Lcom/android/server/wm/ActivityRecord;)Landroid/content/ComponentName;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAnimationHandler(Lcom/android/server/wm/BackNavigationController;)Lcom/android/server/wm/BackNavigationController$AnimationHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcancelPendingAnimation(Lcom/android/server/wm/BackNavigationController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wm/BackNavigationController;->cancelPendingAnimation()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetTopOpenActivities([Lcom/android/server/wm/WindowContainer;)[Lcom/android/server/wm/ActivityRecord;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackNavigationController;->getTopOpenActivities([Lcom/android/server/wm/WindowContainer;)[Lcom/android/server/wm/ActivityRecord;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smrestoreLaunchBehind(Lcom/android/server/wm/ActivityRecord;Z)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wm/BackNavigationController;->restoreLaunchBehind(Lcom/android/server/wm/ActivityRecord;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsetLaunchBehind(Lcom/android/server/wm/ActivityRecord;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackNavigationController;->setLaunchBehind(Lcom/android/server/wm/ActivityRecord;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smvalidateAnimationTargets([Landroid/view/RemoteAnimationTarget;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackNavigationController;->validateAnimationTargets([Landroid/view/RemoteAnimationTarget;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 104
    nop

    .line 105
    const-string v0, "persist.wm.debug.predictive_back"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/wm/BackNavigationController;->sPredictBackEnable:Z

    .line 104
    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    invoke-direct {v0, p0}, Lcom/android/server/wm/BackNavigationController$NavigationMonitor;-><init>(Lcom/android/server/wm/BackNavigationController;)V

    iput-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mTmpOpenApps:Ljava/util/ArrayList;

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mTmpCloseApps:Ljava/util/ArrayList;

    return-void
.end method

.method private static addPreviousAdjacentActivityIfExist(Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;)V
    .registers 5
    .param p0, "prevActivity"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/util/ArrayList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/wm/ActivityRecord;",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;)V"
        }
    .end annotation

    .line 499
    .local p1, "outPrevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    invoke-virtual {p0}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v0

    .line 500
    .local v0, "prevTF":Lcom/android/server/wm/TaskFragment;
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v1

    if-eqz v1, :cond_d

    :cond_c
    goto :goto_26

    .line 504
    :cond_d
    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->getAdjacentTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    .line 505
    .local v1, "prevTFAdjacent":Lcom/android/server/wm/TaskFragment;
    if-eqz v1, :cond_19

    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    if-eqz v2, :cond_1a

    :cond_19
    goto :goto_25

    .line 508
    :cond_1a
    nop

    .line 509
    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 510
    .local v2, "prevActivityAdjacent":Lcom/android/server/wm/ActivityRecord;
    if-eqz v2, :cond_24

    .line 511
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 513
    :cond_24
    return-void

    .line 506
    .end local v2    # "prevActivityAdjacent":Lcom/android/server/wm/ActivityRecord;
    :goto_25
    return-void

    .line 501
    .end local v1    # "prevTFAdjacent":Lcom/android/server/wm/TaskFragment;
    :goto_26
    return-void
.end method

.method private cancelPendingAnimation()V
    .registers 4

    .line 912
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    if-nez v0, :cond_5

    .line 913
    return-void

    .line 916
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    iget-object v0, v0, Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;->mBackAnimationAdapter:Landroid/window/BackAnimationAdapter;

    invoke-virtual {v0}, Landroid/window/BackAnimationAdapter;->getRunner()Landroid/window/IBackAnimationRunner;

    move-result-object v0

    invoke-interface {v0}, Landroid/window/IBackAnimationRunner;->onAnimationCancelled()V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_10} :catch_11

    .line 919
    goto :goto_19

    .line 917
    :catch_11
    move-exception v0

    .line 918
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "CoreBackPreview"

    const-string v2, "Remote animation gone"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 920
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_19
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    .line 921
    return-void
.end method

.method private static findAdjacentActivityIfExist(Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;)V
    .registers 5
    .param p0, "mainActivity"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/util/ArrayList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/wm/ActivityRecord;",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;)V"
        }
    .end annotation

    .line 517
    .local p1, "outList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    invoke-virtual {p0}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v0

    .line 518
    .local v0, "mainTF":Lcom/android/server/wm/TaskFragment;
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->getAdjacentTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    if-nez v1, :cond_d

    :cond_c
    goto :goto_1c

    .line 521
    :cond_d
    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->getAdjacentTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    .line 522
    .local v1, "adjacentTF":Lcom/android/server/wm/TaskFragment;
    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 523
    .local v2, "topActivity":Lcom/android/server/wm/ActivityRecord;
    if-nez v2, :cond_18

    .line 524
    return-void

    .line 526
    :cond_18
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 527
    return-void

    .line 519
    .end local v1    # "adjacentTF":Lcom/android/server/wm/TaskFragment;
    .end local v2    # "topActivity":Lcom/android/server/wm/ActivityRecord;
    :goto_1c
    return-void
.end method

.method private static findNextTaskFragment(Lcom/android/server/wm/Task;Lcom/android/server/wm/TaskFragment;)Lcom/android/server/wm/TaskFragment;
    .registers 5
    .param p0, "currentTask"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "topTF"    # Lcom/android/server/wm/TaskFragment;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 481
    iget-object v0, p0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 482
    .local v0, "topIndex":I
    if-gtz v0, :cond_a

    .line 483
    const/4 v1, 0x0

    return-object v1

    .line 485
    :cond_a
    iget-object v1, p0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WindowContainer;

    .line 486
    .local v1, "next":Lcom/android/server/wm/WindowContainer;
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v2

    return-object v2
.end method

.method static getAnimatablePrevActivities(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;)Z
    .registers 13
    .param p0, "currentTask"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "currentActivity"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/ArrayList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/wm/Task;",
            "Lcom/android/server/wm/ActivityRecord;",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;)Z"
        }
    .end annotation

    .line 401
    .local p2, "outPrevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    iget-object v0, p1, Lcom/android/server/wm/ActivityRecord;->mAtmService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskOrganizerController:Lcom/android/server/wm/TaskOrganizerController;

    .line 403
    invoke-virtual {p0}, Lcom/android/server/wm/TaskFragment;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v1

    .line 402
    invoke-virtual {v0, v1}, Lcom/android/server/wm/TaskOrganizerController;->shouldInterceptBackPressedOnRootTask(Lcom/android/server/wm/Task;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 405
    return v1

    .line 407
    :cond_10
    const/4 v0, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/android/server/wm/Task;->getRootActivity(ZZ)Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 409
    .local v2, "root":Lcom/android/server/wm/ActivityRecord;
    if-eqz v2, :cond_1e

    invoke-static {p1, v2}, Lcom/android/server/wm/ActivityClientController;->shouldMoveTaskToBack(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 410
    return v0

    .line 414
    :cond_1e
    new-instance v3, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v3, p1, v1, v0}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;Lcom/android/server/wm/WindowContainer;ZZ)Lcom/android/server/wm/ActivityRecord;

    move-result-object v3

    .line 416
    .local v3, "prevActivity":Lcom/android/server/wm/ActivityRecord;
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v4

    .line 417
    .local v4, "currTF":Lcom/android/server/wm/TaskFragment;
    if-eqz v4, :cond_9d

    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v5

    if-nez v5, :cond_9d

    .line 419
    if-eqz v3, :cond_3f

    invoke-virtual {v4, v3}, Lcom/android/server/wm/WindowContainer;->hasChild(Lcom/android/server/wm/WindowContainer;)Z

    move-result v5

    if-eqz v5, :cond_3f

    .line 421
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 422
    return v0

    .line 424
    :cond_3f
    invoke-virtual {v4}, Lcom/android/server/wm/TaskFragment;->getAdjacentTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v5

    if-nez v5, :cond_6c

    .line 425
    invoke-static {p0, v4}, Lcom/android/server/wm/BackNavigationController;->findNextTaskFragment(Lcom/android/server/wm/Task;Lcom/android/server/wm/TaskFragment;)Lcom/android/server/wm/TaskFragment;

    move-result-object v5

    .line 426
    .local v5, "nextTF":Lcom/android/server/wm/TaskFragment;
    invoke-static {v4, v5}, Lcom/android/server/wm/BackNavigationController;->isSecondCompanionToFirst(Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/TaskFragment;)Z

    move-result v6

    if-eqz v6, :cond_6a

    .line 434
    new-instance v6, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v5, v6, v1}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;Z)Lcom/android/server/wm/ActivityRecord;

    move-result-object v6

    .line 436
    .local v6, "bottomActivityInCompanion":Lcom/android/server/wm/ActivityRecord;
    new-instance v7, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda2;

    invoke-direct {v7}, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v7, v6, v1, v0}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;Lcom/android/server/wm/WindowContainer;ZZ)Lcom/android/server/wm/ActivityRecord;

    move-result-object v1

    .line 439
    .local v1, "underPrevious":Lcom/android/server/wm/ActivityRecord;
    if-eqz v1, :cond_69

    .line 440
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 441
    invoke-static {v1, p2}, Lcom/android/server/wm/BackNavigationController;->addPreviousAdjacentActivityIfExist(Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;)V

    .line 443
    :cond_69
    return v0

    .line 426
    .end local v1    # "underPrevious":Lcom/android/server/wm/ActivityRecord;
    .end local v6    # "bottomActivityInCompanion":Lcom/android/server/wm/ActivityRecord;
    :cond_6a
    nop

    .line 445
    .end local v5    # "nextTF":Lcom/android/server/wm/TaskFragment;
    goto :goto_9d

    .line 447
    :cond_6c
    invoke-virtual {v4}, Lcom/android/server/wm/TaskFragment;->getAdjacentTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v5

    .line 448
    .local v5, "adjacentTF":Lcom/android/server/wm/TaskFragment;
    invoke-static {v4, v5}, Lcom/android/server/wm/BackNavigationController;->isSecondCompanionToFirst(Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/TaskFragment;)Z

    move-result v6

    if-eqz v6, :cond_9c

    .line 451
    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v6

    .line 453
    .local v6, "commonParent":Lcom/android/server/wm/WindowContainer;
    iget-object v7, v6, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    .line 452
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v7

    iget-object v8, v6, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    .line 453
    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v8

    if-ge v7, v8, :cond_8a

    .line 454
    move-object v7, v4

    goto :goto_8b

    :cond_8a
    move-object v7, v5

    .line 455
    .local v7, "lowerTF":Lcom/android/server/wm/TaskFragment;
    :goto_8b
    invoke-virtual {v7}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v8

    .line 459
    .local v8, "lowerActivity":Lcom/android/server/wm/ActivityRecord;
    new-instance v9, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda3;

    invoke-direct {v9}, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {p0, v9, v8, v1, v0}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;Lcom/android/server/wm/WindowContainer;ZZ)Lcom/android/server/wm/ActivityRecord;

    move-result-object v9

    if-nez v9, :cond_9b

    move v1, v0

    :cond_9b
    return v1

    .line 464
    .end local v6    # "commonParent":Lcom/android/server/wm/WindowContainer;
    .end local v7    # "lowerTF":Lcom/android/server/wm/TaskFragment;
    .end local v8    # "lowerActivity":Lcom/android/server/wm/ActivityRecord;
    :cond_9c
    return v1

    .line 468
    .end local v5    # "adjacentTF":Lcom/android/server/wm/TaskFragment;
    :cond_9d
    :goto_9d
    if-nez v3, :cond_a0

    .line 471
    return v0

    .line 474
    :cond_a0
    invoke-static {v3, p2}, Lcom/android/server/wm/BackNavigationController;->addPreviousAdjacentActivityIfExist(Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;)V

    .line 475
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 476
    return v0
.end method

.method static getSnapshot(Lcom/android/server/wm/WindowContainer;[Lcom/android/server/wm/ActivityRecord;)Landroid/window/TaskSnapshot;
    .registers 8
    .param p0, "w"    # Lcom/android/server/wm/WindowContainer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "visibleOpenActivities"    # [Lcom/android/server/wm/ActivityRecord;

    .line 1835
    const/4 v0, 0x0

    .line 1836
    .local v0, "snapshot":Landroid/window/TaskSnapshot;
    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v1

    if-eqz v1, :cond_1b

    .line 1837
    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v1

    .line 1838
    .local v1, "task":Lcom/android/server/wm/Task;
    iget-object v2, v1, Lcom/android/server/wm/TaskFragment;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v2, v2, Lcom/android/server/wm/RootWindowContainer;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v2, v2, Lcom/android/server/wm/WindowManagerService;->mTaskSnapshotController:Lcom/android/server/wm/TaskSnapshotController;

    iget v3, v1, Lcom/android/server/wm/Task;->mTaskId:I

    iget v4, v1, Lcom/android/server/wm/Task;->mUserId:I

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5, v5}, Lcom/android/server/wm/TaskSnapshotController;->getSnapshot(IIZZ)Landroid/window/TaskSnapshot;

    move-result-object v0

    .line 1841
    .end local v1    # "task":Lcom/android/server/wm/Task;
    :cond_1a
    goto :goto_2f

    :cond_1b
    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v1

    if-eqz v1, :cond_1a

    .line 1842
    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v1

    .line 1843
    .local v1, "ar":Lcom/android/server/wm/ActivityRecord;
    iget-object v2, v1, Lcom/android/server/wm/WindowContainer;->mWmService:Lcom/android/server/wm/WindowManagerService;

    iget-object v2, v2, Lcom/android/server/wm/WindowManagerService;->mSnapshotController:Lcom/android/server/wm/SnapshotController;

    iget-object v2, v2, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    .line 1844
    invoke-virtual {v2, p1}, Lcom/android/server/wm/ActivitySnapshotController;->getSnapshot([Lcom/android/server/wm/ActivityRecord;)Landroid/window/TaskSnapshot;

    move-result-object v0

    .line 1847
    .end local v1    # "ar":Lcom/android/server/wm/ActivityRecord;
    :goto_2f
    invoke-static {v0, p1}, Lcom/android/server/wm/BackNavigationController;->isSnapshotCompatible(Landroid/window/TaskSnapshot;[Lcom/android/server/wm/ActivityRecord;)Z

    move-result v1

    if-eqz v1, :cond_37

    move-object v1, v0

    goto :goto_38

    :cond_37
    const/4 v1, 0x0

    :goto_38
    return-object v1
.end method

.method private static getTopOpenActivities([Lcom/android/server/wm/WindowContainer;)[Lcom/android/server/wm/ActivityRecord;
    .registers 8
    .param p0, "openWindows"    # [Lcom/android/server/wm/WindowContainer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1703
    const/4 v0, 0x0

    .line 1704
    .local v0, "openActivities":[Lcom/android/server/wm/ActivityRecord;
    const/4 v1, 0x0

    aget-object v1, p0, v1

    .line 1705
    .local v1, "mainTarget":Lcom/android/server/wm/WindowContainer;
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    if-eqz v2, :cond_3a

    .line 1706
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1707
    .local v2, "inTaskActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v3

    .line 1708
    .local v3, "task":Lcom/android/server/wm/Task;
    invoke-virtual {v3}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v4

    .line 1709
    .local v4, "tmpPreActivity":Lcom/android/server/wm/ActivityRecord;
    if-eqz v4, :cond_1f

    .line 1710
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1711
    invoke-static {v4, v2}, Lcom/android/server/wm/BackNavigationController;->findAdjacentActivityIfExist(Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;)V

    .line 1714
    :cond_1f
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v0, v5, [Lcom/android/server/wm/ActivityRecord;

    .line 1715
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    .local v5, "i":I
    :goto_2b
    if-ltz v5, :cond_38

    .line 1716
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wm/ActivityRecord;

    aput-object v6, v0, v5

    .line 1715
    add-int/lit8 v5, v5, -0x1

    goto :goto_2b

    :cond_38
    nop

    .line 1718
    .end local v2    # "inTaskActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    .end local v3    # "task":Lcom/android/server/wm/Task;
    .end local v4    # "tmpPreActivity":Lcom/android/server/wm/ActivityRecord;
    .end local v5    # "i":I
    :cond_39
    goto :goto_52

    :cond_3a
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    if-eqz v2, :cond_39

    .line 1719
    array-length v2, p0

    .line 1720
    .local v2, "size":I
    new-array v0, v2, [Lcom/android/server/wm/ActivityRecord;

    .line 1721
    add-int/lit8 v3, v2, -0x1

    .local v3, "i":I
    :goto_45
    if-ltz v3, :cond_52

    .line 1722
    aget-object v4, p0, v3

    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v4

    aput-object v4, v0, v3

    .line 1721
    add-int/lit8 v3, v3, -0x1

    goto :goto_45

    .line 1725
    .end local v2    # "size":I
    .end local v3    # "i":I
    :cond_52
    :goto_52
    return-object v0
.end method

.method private static hasTranslucentActivity(Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;)Z
    .registers 6
    .param p0, "currentActivity"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/util/ArrayList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/wm/ActivityRecord;",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;)Z"
        }
    .end annotation

    .line 531
    .local p1, "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    invoke-virtual {p0}, Lcom/android/server/wm/ActivityRecord;->occludesParent()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->showWallpaper()Z

    move-result v0

    if-eqz v0, :cond_e

    :cond_d
    goto :goto_2f

    .line 534
    :cond_e
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_13
    if-ltz v0, :cond_2c

    .line 535
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/ActivityRecord;

    .line 536
    .local v2, "test":Lcom/android/server/wm/ActivityRecord;
    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->occludesParent()Z

    move-result v3

    if-eqz v3, :cond_27

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->hasWallpaper()Z

    move-result v3

    if-eqz v3, :cond_28

    :cond_27
    goto :goto_2b

    .line 534
    .end local v2    # "test":Lcom/android/server/wm/ActivityRecord;
    :cond_28
    add-int/lit8 v0, v0, -0x1

    goto :goto_13

    .line 537
    .restart local v2    # "test":Lcom/android/server/wm/ActivityRecord;
    :goto_2b
    return v1

    .line 534
    .end local v2    # "test":Lcom/android/server/wm/ActivityRecord;
    :cond_2c
    nop

    .line 540
    .end local v0    # "i":I
    const/4 v0, 0x0

    return v0

    .line 532
    :goto_2f
    return v1
.end method

.method private static isAllActivitiesCanShowWhenLocked(Ljava/util/ArrayList;)Z
    .registers 3
    .param p0    # Ljava/util/ArrayList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;)Z"
        }
    .end annotation

    .line 545
    .local p0, "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_19

    .line 546
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->canShowWhenLocked()Z

    move-result v1

    if-nez v1, :cond_16

    .line 547
    const/4 v1, 0x0

    return v1

    .line 545
    :cond_16
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_19
    nop

    .line 550
    .end local v0    # "i":I
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static isAllActivitiesCreated(Ljava/util/ArrayList;)Z
    .registers 4
    .param p0    # Ljava/util/ArrayList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;)Z"
        }
    .end annotation

    .line 555
    .local p0, "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_1c

    .line 556
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/ActivityRecord;

    .line 557
    .local v1, "check":Lcom/android/server/wm/ActivityRecord;
    sget-object v2, Lcom/android/server/wm/ActivityRecord$State;->INITIALIZING:Lcom/android/server/wm/ActivityRecord$State;

    invoke-virtual {v1, v2}, Lcom/android/server/wm/ActivityRecord;->isState(Lcom/android/server/wm/ActivityRecord$State;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 558
    const/4 v2, 0x0

    return v2

    .line 557
    :cond_18
    nop

    .line 555
    .end local v1    # "check":Lcom/android/server/wm/ActivityRecord;
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_1c
    nop

    .line 561
    .end local v0    # "i":I
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static isCustomizeExitAnimation(Lcom/android/server/wm/WindowState;)Z
    .registers 7
    .param p0, "window"    # Lcom/android/server/wm/WindowState;

    .line 597
    iget-object v0, p0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, v0, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    const-string v1, "android"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 598
    return v1

    .line 600
    :cond_e
    iget-object v0, p0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    if-eqz v0, :cond_3a

    .line 601
    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wm/DisplayContent;->mAppTransition:Lcom/android/server/wm/AppTransition;

    iget-object v0, v0, Lcom/android/server/wm/AppTransition;->mTransitionAnimation:Lcom/android/internal/policy/TransitionAnimation;

    .line 603
    .local v0, "transitionAnimation":Lcom/android/internal/policy/TransitionAnimation;
    const/4 v2, 0x7

    .line 605
    .local v2, "attr":I
    iget-object v3, p0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    const/4 v4, 0x7

    invoke-virtual {v0, v3, v4, v1}, Lcom/android/internal/policy/TransitionAnimation;->getAnimationResId(Landroid/view/WindowManager$LayoutParams;II)I

    move-result v3

    .line 607
    .local v3, "appResId":I
    invoke-static {v3}, Landroid/content/res/ResourceId;->isValid(I)Z

    move-result v5

    if-eqz v5, :cond_3a

    .line 608
    sget v5, Lcom/android/server/wm/BackNavigationController;->sDefaultAnimationResId:I

    if-nez v5, :cond_34

    .line 609
    invoke-virtual {v0, v4, v1}, Lcom/android/internal/policy/TransitionAnimation;->getDefaultAnimationResId(II)I

    move-result v4

    sput v4, Lcom/android/server/wm/BackNavigationController;->sDefaultAnimationResId:I

    .line 612
    :cond_34
    sget v4, Lcom/android/server/wm/BackNavigationController;->sDefaultAnimationResId:I

    if-eq v4, v3, :cond_39

    const/4 v1, 0x1

    :cond_39
    return v1

    .line 615
    .end local v0    # "transitionAnimation":Lcom/android/internal/policy/TransitionAnimation;
    .end local v2    # "attr":I
    .end local v3    # "appResId":I
    :cond_3a
    return v1
.end method

.method private static isSecondCompanionToFirst(Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/TaskFragment;)Z
    .registers 3
    .param p0, "first"    # Lcom/android/server/wm/TaskFragment;
    .param p1, "second"    # Lcom/android/server/wm/TaskFragment;

    .line 494
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->getCompanionTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v0

    if-ne v0, p0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method static isSnapshotCompatible(Landroid/window/TaskSnapshot;[Lcom/android/server/wm/ActivityRecord;)Z
    .registers 7
    .param p0, "snapshot"    # Landroid/window/TaskSnapshot;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "visibleOpenActivities"    # [Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1852
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 1853
    return v0

    .line 1855
    :cond_4
    const/4 v1, 0x0

    .line 1856
    .local v1, "oneComponentMatch":Z
    array-length v2, p1

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_8
    if-ltz v2, :cond_1b

    .line 1857
    aget-object v3, p1, v2

    .line 1858
    .local v3, "ar":Lcom/android/server/wm/ActivityRecord;
    invoke-virtual {v3, p0}, Lcom/android/server/wm/ActivityRecord;->isSnapshotOrientationCompatible(Landroid/window/TaskSnapshot;)Z

    move-result v4

    if-nez v4, :cond_13

    .line 1859
    return v0

    .line 1861
    :cond_13
    invoke-virtual {v3, p0}, Lcom/android/server/wm/ActivityRecord;->isSnapshotComponentCompatible(Landroid/window/TaskSnapshot;)Z

    move-result v4

    or-int/2addr v1, v4

    .line 1856
    .end local v3    # "ar":Lcom/android/server/wm/ActivityRecord;
    add-int/lit8 v2, v2, -0x1

    goto :goto_8

    :cond_1b
    nop

    .line 1863
    .end local v2    # "i":I
    return v1
.end method

.method private isWaitBackTransition()Z
    .registers 2

    .line 578
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v0}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmComposed(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v0}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmWaitTransition(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method private static synthetic lambda$getAnimatablePrevActivities$4(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 2
    .param p0, "below"    # Lcom/android/server/wm/ActivityRecord;

    .line 414
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static synthetic lambda$getAnimatablePrevActivities$5(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 2
    .param p0, "below"    # Lcom/android/server/wm/ActivityRecord;

    .line 435
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static synthetic lambda$getAnimatablePrevActivities$6(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 2
    .param p0, "below"    # Lcom/android/server/wm/ActivityRecord;

    .line 437
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static synthetic lambda$getAnimatablePrevActivities$7(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 2
    .param p0, "below"    # Lcom/android/server/wm/ActivityRecord;

    .line 459
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private synthetic lambda$startBackNavigation$0(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "result"    # Landroid/os/Bundle;

    .line 227
    const/4 v0, 0x4

    invoke-direct {p0, p1, v0}, Lcom/android/server/wm/BackNavigationController;->onBackNavigationDone(Landroid/os/Bundle;I)V

    return-void
.end method

.method private static synthetic lambda$startBackNavigation$1(Lcom/android/server/wm/Task;)Z
    .registers 4
    .param p0, "t"    # Lcom/android/server/wm/Task;

    .line 292
    invoke-virtual {p0}, Lcom/android/server/wm/Task;->showToCurrentUser()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 293
    invoke-virtual {p0}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 294
    .local v0, "ar":Lcom/android/server/wm/ActivityRecord;
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->showToCurrentUser()Z

    move-result v2

    if-eqz v2, :cond_1c

    const/4 v1, 0x1

    :cond_1c
    return v1

    .line 296
    .end local v0    # "ar":Lcom/android/server/wm/ActivityRecord;
    :cond_1d
    return v1
.end method

.method private static synthetic lambda$startBackNavigation$2(Lcom/android/server/wm/ActivityRecord;)Landroid/content/ComponentName;
    .registers 2
    .param p0, "r"    # Lcom/android/server/wm/ActivityRecord;

    .line 331
    iget-object v0, p0, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    return-object v0
.end method

.method private synthetic lambda$startBackNavigation$3(ILandroid/os/Bundle;)V
    .registers 3
    .param p1, "finalBackType"    # I
    .param p2, "result"    # Landroid/os/Bundle;

    .line 382
    invoke-direct {p0, p2, p1}, Lcom/android/server/wm/BackNavigationController;->onBackNavigationDone(Landroid/os/Bundle;I)V

    return-void
.end method

.method private onBackNavigationDone(Landroid/os/Bundle;I)V
    .registers 13
    .param p1, "result"    # Landroid/os/Bundle;
    .param p2, "backType"    # I

    .line 1797
    if-nez p1, :cond_3

    .line 1798
    return-void

    .line 1800
    :cond_3
    const-string v0, "NavigationFinished"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_54

    .line 1801
    const-string v0, "NavigationFinished"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 1803
    .local v0, "triggerBack":Z
    sget-object v1, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_BACK_PREVIEW_enabled:[Z

    const/4 v2, 0x0

    aget-boolean v1, v1, v2

    if-eqz v1, :cond_33

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .local v1, "protoLogParam0":Ljava/lang/String;
    move v3, v0

    .local v3, "protoLogParam1":Z
    sget-object v4, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v8, "onBackNavigationDone backType=%s, triggerBack=%b"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v1, v5}, [Ljava/lang/Object;

    move-result-object v9

    const-wide v5, 0x3b7efecc2bb300dL

    const/16 v7, 0xc

    invoke-static/range {v4 .. v9}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 1806
    .end local v1    # "protoLogParam0":Ljava/lang/String;
    .end local v3    # "protoLogParam1":Z
    :cond_33
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mWindowManagerService:Lcom/android/server/wm/WindowManagerService;

    iget-object v1, v1, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v1

    .line 1807
    :try_start_3b
    iget-object v3, p0, Lcom/android/server/wm/BackNavigationController;->mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    invoke-virtual {v3}, Lcom/android/server/wm/BackNavigationController$NavigationMonitor;->stopMonitorForRemote()V

    .line 1808
    iput-boolean v2, p0, Lcom/android/server/wm/BackNavigationController;->mBackAnimationInProgress:Z

    .line 1809
    iput-boolean v2, p0, Lcom/android/server/wm/BackNavigationController;->mShowWallpaper:Z

    .line 1811
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimation:Ljava/lang/Runnable;

    .line 1812
    iput-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    .line 1813
    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_3b .. :try_end_4a} :catchall_4e

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    goto :goto_54

    :catchall_4e
    move-exception v2

    :try_start_4f
    monitor-exit v1
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4e

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v2

    .line 1815
    .end local v0    # "triggerBack":Z
    :cond_54
    :goto_54
    const-string v0, "GestureFinished"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b5

    .line 1816
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mWindowManagerService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 1817
    :try_start_64
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    .line 1818
    .local v1, "ah":Lcom/android/server/wm/BackNavigationController$AnimationHandler;
    invoke-static {v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmComposed(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Z

    move-result v2

    if-eqz v2, :cond_86

    invoke-static {v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmWaitTransition(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Z

    move-result v2

    if-nez v2, :cond_86

    invoke-static {v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmOpenActivities(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)[Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    if-eqz v2, :cond_86

    invoke-static {v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmSwitchType(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_89

    invoke-static {v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmSwitchType(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)I

    move-result v2

    const/4 v4, 0x2

    if-eq v2, v4, :cond_89

    :cond_86
    goto :goto_ab

    .line 1829
    .end local v1    # "ah":Lcom/android/server/wm/BackNavigationController$AnimationHandler;
    :catchall_87
    move-exception v1

    goto :goto_b0

    .line 1823
    .restart local v1    # "ah":Lcom/android/server/wm/BackNavigationController$AnimationHandler;
    :cond_89
    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v2}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmOpenActivities(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)[Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    array-length v2, v2

    sub-int/2addr v2, v3

    .local v2, "i":I
    :goto_91
    if-ltz v2, :cond_a5

    .line 1824
    iget-object v3, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v3}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmOpenActivities(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)[Lcom/android/server/wm/ActivityRecord;

    move-result-object v3

    aget-object v3, v3, v2

    .line 1825
    .local v3, "preDrawActivity":Lcom/android/server/wm/ActivityRecord;
    iget-boolean v4, v3, Lcom/android/server/wm/WindowContainer;->mLaunchTaskBehind:Z

    if-nez v4, :cond_a2

    .line 1826
    invoke-static {v3}, Lcom/android/server/wm/BackNavigationController;->setLaunchBehind(Lcom/android/server/wm/ActivityRecord;)V

    .line 1823
    .end local v3    # "preDrawActivity":Lcom/android/server/wm/ActivityRecord;
    :cond_a2
    add-int/lit8 v2, v2, -0x1

    goto :goto_91

    :cond_a5
    nop

    .line 1829
    .end local v1    # "ah":Lcom/android/server/wm/BackNavigationController$AnimationHandler;
    .end local v2    # "i":I
    monitor-exit v0
    :try_end_a7
    .catchall {:try_start_64 .. :try_end_a7} :catchall_87

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    goto :goto_b5

    .line 1821
    .restart local v1    # "ah":Lcom/android/server/wm/BackNavigationController$AnimationHandler;
    :goto_ab
    :try_start_ab
    monitor-exit v0
    :try_end_ac
    .catchall {:try_start_ab .. :try_end_ac} :catchall_87

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 1829
    .end local v1    # "ah":Lcom/android/server/wm/BackNavigationController$AnimationHandler;
    :goto_b0
    :try_start_b0
    monitor-exit v0
    :try_end_b1
    .catchall {:try_start_b0 .. :try_end_b1} :catchall_87

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v1

    .line 1831
    :cond_b5
    :goto_b5
    return-void
.end method

.method private static restoreLaunchBehind(Lcom/android/server/wm/ActivityRecord;Z)V
    .registers 9
    .param p0, "activity"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "cancel"    # Z

    .line 1750
    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v0

    if-nez v0, :cond_7

    .line 1752
    return-void

    .line 1754
    :cond_7
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/wm/WindowContainer;->mLaunchTaskBehind:Z

    .line 1755
    sget-object v1, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_BACK_PREVIEW_enabled:[Z

    aget-boolean v0, v1, v0

    if-eqz v0, :cond_25

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .local v0, "protoLogParam0":Ljava/lang/String;
    sget-object v1, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v5, "Setting Activity.mLauncherTaskBehind to false. Activity=%s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v6

    const-wide v2, -0x3da5c2b6b5a7cc04L    # -4.5078945212881226E11

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 1758
    .end local v0    # "protoLogParam0":Ljava/lang/String;
    :cond_25
    if-eqz p1, :cond_37

    .line 1761
    iget-object v0, p0, Lcom/android/server/wm/ActivityRecord;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v1, p0, Lcom/android/server/wm/WindowToken;->token:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Lcom/android/server/wm/ActivityTaskSupervisor;->scheduleLaunchTaskBehindComplete(Landroid/os/IBinder;)V

    .line 1763
    iget-object v0, p0, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    iget-object v0, v0, Lcom/android/server/wm/TransitionController;->mSnapshotController:Lcom/android/server/wm/SnapshotController;

    iget-object v0, v0, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    .line 1764
    invoke-virtual {v0}, Lcom/android/server/wm/ActivitySnapshotController;->clearOnBackPressedActivities()V

    .line 1766
    :cond_37
    return-void
.end method

.method private scheduleAnimation(Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;)V
    .registers 3
    .param p1, "builder"    # Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 569
    invoke-virtual {p1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;->build()Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimation:Ljava/lang/Runnable;

    .line 570
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mWindowManagerService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mWindowPlacerLocked:Lcom/android/server/wm/WindowSurfacePlacer;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowSurfacePlacer;->requestTraversal()V

    .line 571
    iget-boolean v0, p0, Lcom/android/server/wm/BackNavigationController;->mShowWallpaper:Z

    if-eqz v0, :cond_1c

    .line 572
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mWindowManagerService:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowManagerService;->getDefaultDisplayContentLocked()Lcom/android/server/wm/DisplayContent;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wm/DisplayContent;->mWallpaperController:Lcom/android/server/wm/WallpaperController;

    .line 573
    invoke-virtual {v0}, Lcom/android/server/wm/WallpaperController;->adjustWallpaperWindows()V

    .line 575
    :cond_1c
    return-void
.end method

.method private static setLaunchBehind(Lcom/android/server/wm/ActivityRecord;)V
    .registers 10
    .param p0, "activity"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1729
    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_14

    .line 1736
    invoke-virtual {p0, v2, v1}, Lcom/android/server/wm/ActivityRecord;->commitVisibility(ZZ)V

    .line 1737
    iget-object v0, p0, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    iget-object v0, v0, Lcom/android/server/wm/TransitionController;->mSnapshotController:Lcom/android/server/wm/SnapshotController;

    iget-object v0, v0, Lcom/android/server/wm/SnapshotController;->mActivitySnapshotController:Lcom/android/server/wm/ActivitySnapshotController;

    .line 1738
    invoke-virtual {v0, p0}, Lcom/android/server/wm/ActivitySnapshotController;->addOnBackPressedActivity(Lcom/android/server/wm/ActivityRecord;)V

    .line 1740
    :cond_14
    iput-boolean v2, p0, Lcom/android/server/wm/WindowContainer;->mLaunchTaskBehind:Z

    .line 1742
    sget-object v0, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_BACK_PREVIEW_enabled:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_31

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .local v0, "protoLogParam0":Ljava/lang/String;
    sget-object v3, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "Setting Activity.mLauncherTaskBehind to true. Activity=%s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v8

    const-wide v4, 0x1cd3c640fb4335b0L    # 8.187030472293235E-170

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 1744
    .end local v0    # "protoLogParam0":Ljava/lang/String;
    :cond_31
    iget-object v0, p0, Lcom/android/server/wm/ActivityRecord;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mStoppingActivities:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1745
    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wm/DisplayContent;->ensureActivitiesVisible(Lcom/android/server/wm/ActivityRecord;Z)V

    .line 1747
    return-void
.end method

.method private static validateAnimationTargets([Landroid/view/RemoteAnimationTarget;)Z
    .registers 5
    .param p0, "apps"    # [Landroid/view/RemoteAnimationTarget;

    .line 1682
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    array-length v1, p0

    if-nez v1, :cond_7

    :cond_6
    goto :goto_1c

    .line 1685
    :cond_7
    array-length v1, p0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .local v1, "i":I
    :goto_a
    if-ltz v1, :cond_1a

    .line 1686
    aget-object v3, p0, v1

    iget-object v3, v3, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-virtual {v3}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v3

    if-nez v3, :cond_17

    .line 1687
    return v0

    .line 1685
    :cond_17
    add-int/lit8 v1, v1, -0x1

    goto :goto_a

    :cond_1a
    nop

    .line 1690
    .end local v1    # "i":I
    return v2

    .line 1683
    :goto_1c
    return v0
.end method


# virtual methods
.method checkAnimationReady(Lcom/android/server/wm/WallpaperController;)V
    .registers 5
    .param p1, "wallpaperController"    # Lcom/android/server/wm/WallpaperController;

    .line 1769
    iget-boolean v0, p0, Lcom/android/server/wm/BackNavigationController;->mBackAnimationInProgress:Z

    if-nez v0, :cond_5

    .line 1770
    return-void

    .line 1773
    :cond_5
    iget-boolean v0, p0, Lcom/android/server/wm/BackNavigationController;->mShowWallpaper:Z

    if-eqz v0, :cond_18

    .line 1774
    invoke-virtual {p1}, Lcom/android/server/wm/WallpaperController;->getWallpaperTarget()Lcom/android/server/wm/WindowState;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 1775
    invoke-virtual {p1}, Lcom/android/server/wm/WallpaperController;->wallpaperTransitionReady()Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_18

    :cond_16
    const/4 v0, 0x0

    goto :goto_19

    :cond_18
    :goto_18
    const/4 v0, 0x1

    :goto_19
    nop

    .line 1776
    .local v0, "wallpaperReady":Z
    if-eqz v0, :cond_2c

    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimation:Ljava/lang/Runnable;

    if-eqz v1, :cond_2c

    .line 1777
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mWindowManagerService:Lcom/android/server/wm/WindowManagerService;

    iget-object v1, v1, Lcom/android/server/wm/WindowManagerService;->mAnimator:Lcom/android/server/wm/WindowAnimator;

    new-instance v2, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wm/BackNavigationController;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wm/WindowAnimator;->addAfterPrepareSurfacesRunnable(Ljava/lang/Runnable;)V

    .line 1779
    :cond_2c
    return-void
.end method

.method clearBackAnimations(Z)V
    .registers 3
    .param p1, "cancel"    # Z

    .line 847
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->clearBackAnimateTarget(Z)V

    .line 848
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    invoke-virtual {v0}, Lcom/android/server/wm/BackNavigationController$NavigationMonitor;->stopMonitorTransition()V

    .line 849
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mWaitTransitionFinish:Lcom/android/server/wm/Transition;

    .line 850
    return-void
.end method

.method dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V
    .registers 10
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "fieldId"    # J

    .line 1880
    invoke-virtual {p1, p2, p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v0

    .line 1881
    .local v0, "token":J
    const-wide v2, 0x10800000001L

    iget-boolean v4, p0, Lcom/android/server/wm/BackNavigationController;->mBackAnimationInProgress:Z

    invoke-virtual {p1, v2, v3, v4}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 1882
    const-wide v2, 0x10500000002L

    iget v4, p0, Lcom/android/server/wm/BackNavigationController;->mLastBackType:I

    invoke-virtual {p1, v2, v3, v4}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 1883
    const-wide v2, 0x10800000003L

    iget-boolean v4, p0, Lcom/android/server/wm/BackNavigationController;->mShowWallpaper:Z

    invoke-virtual {p1, v2, v3, v4}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 1884
    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v2}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmOpenAnimAdaptor(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptorWrapper;

    move-result-object v2

    const-wide v3, 0x10900000004L

    const/4 v5, 0x0

    if-eqz v2, :cond_47

    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v2}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmOpenAnimAdaptor(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptorWrapper;

    move-result-object v2

    iget-object v2, v2, Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptorWrapper;->mAdaptors:[Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptor;

    array-length v2, v2

    if-lez v2, :cond_47

    .line 1886
    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v2}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmOpenActivities(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)[Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    aget-object v2, v2, v5

    invoke-virtual {v2, p1, v3, v4}, Lcom/android/server/wm/ActivityRecord;->writeNameToProto(Landroid/util/proto/ProtoOutputStream;J)V

    goto :goto_4c

    .line 1889
    :cond_47
    const-string v2, ""

    invoke-virtual {p1, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 1892
    :goto_4c
    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v2}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmComposed(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Z

    move-result v2

    if-nez v2, :cond_5c

    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v2}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmWaitTransition(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Z

    move-result v2

    if-eqz v2, :cond_5d

    :cond_5c
    const/4 v5, 0x1

    :cond_5d
    const-wide v2, 0x10800000005L

    invoke-virtual {p1, v2, v3, v5}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 1894
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 1895
    return-void
.end method

.method isKeyguardOccluded(Lcom/android/server/wm/WindowState;)Z
    .registers 5
    .param p1, "focusWindow"    # Lcom/android/server/wm/WindowState;

    .line 582
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mWindowManagerService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mAtmService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mKeyguardController:Lcom/android/server/wm/KeyguardController;

    .line 583
    .local v0, "kc":Lcom/android/server/wm/KeyguardController;
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getDisplayId()I

    move-result v1

    .line 584
    .local v1, "displayId":I
    invoke-virtual {v0, v1}, Lcom/android/server/wm/KeyguardController;->isKeyguardOccluded(I)Z

    move-result v2

    return v2
.end method

.method isMonitorTransitionTarget(Lcom/android/server/wm/WindowContainer;)Z
    .registers 4
    .param p1, "wc"    # Lcom/android/server/wm/WindowContainer;

    .line 829
    invoke-direct {p0}, Lcom/android/server/wm/BackNavigationController;->isWaitBackTransition()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mWaitTransitionFinish:Lcom/android/server/wm/Transition;

    if-nez v0, :cond_b

    :cond_a
    goto :goto_16

    .line 832
    :cond_b
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->isTarget(Lcom/android/server/wm/WindowContainer;Z)Z

    move-result v0

    return v0

    .line 830
    :goto_16
    const/4 v0, 0x0

    return v0
.end method

.method isMonitoringTransition()Z
    .registers 2

    .line 565
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v0}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmComposed(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    invoke-virtual {v0}, Lcom/android/server/wm/BackNavigationController$NavigationMonitor;->isMonitorForRemote()Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_10
    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method isWallpaperVisible(Lcom/android/server/wm/WindowState;)Z
    .registers 5
    .param p1, "w"    # Lcom/android/server/wm/WindowState;

    .line 1873
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v0}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmComposed(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-boolean v0, p0, Lcom/android/server/wm/BackNavigationController;->mShowWallpaper:Z

    if-eqz v0, :cond_22

    iget-object v0, p1, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_22

    iget-object v0, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    iget-object v2, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1875
    invoke-virtual {v0, v2, v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->isTarget(Lcom/android/server/wm/WindowContainer;Z)Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_23

    :cond_22
    const/4 v1, 0x0

    .line 1873
    :goto_23
    return v1
.end method

.method onFocusChanged(Lcom/android/server/wm/WindowState;)V
    .registers 3
    .param p1, "newFocus"    # Lcom/android/server/wm/WindowState;

    .line 109
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    invoke-static {v0, p1}, Lcom/android/server/wm/BackNavigationController$NavigationMonitor;->-$$Nest$monFocusWindowChanged(Lcom/android/server/wm/BackNavigationController$NavigationMonitor;Lcom/android/server/wm/WindowState;)V

    .line 110
    return-void
.end method

.method onTransactionReady(Lcom/android/server/wm/Transition;Ljava/util/ArrayList;Landroid/view/SurfaceControl$Transaction;)V
    .registers 16
    .param p1, "transition"    # Lcom/android/server/wm/Transition;
    .param p3, "startTransaction"    # Landroid/view/SurfaceControl$Transaction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/wm/Transition;",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/Transition$ChangeInfo;",
            ">;",
            "Landroid/view/SurfaceControl$Transaction;",
            ")V"
        }
    .end annotation

    .line 770
    .local p2, "targets":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Transition$ChangeInfo;>;"
    invoke-virtual {p0}, Lcom/android/server/wm/BackNavigationController;->isMonitoringTransition()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    :cond_c
    goto/16 :goto_12a

    .line 773
    :cond_e
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-virtual {v0}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->hasTargetDetached()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 774
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    const-string v1, "targetDetached"

    invoke-static {v0, v1}, Lcom/android/server/wm/BackNavigationController$NavigationMonitor;->-$$Nest$mcancelBackNavigating(Lcom/android/server/wm/BackNavigationController$NavigationMonitor;Ljava/lang/String;)V

    .line 775
    return-void

    .line 777
    :cond_1e
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_24
    if-ltz v0, :cond_63

    .line 778
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/Transition$ChangeInfo;

    iget-object v2, v2, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    .line 779
    .local v2, "wc":Lcom/android/server/wm/WindowContainer;
    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v3

    if-nez v3, :cond_41

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v3

    if-nez v3, :cond_41

    .line 780
    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v3

    if-nez v3, :cond_41

    .line 781
    goto :goto_60

    .line 784
    :cond_41
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wm/Transition$ChangeInfo;

    invoke-virtual {v3, v2}, Lcom/android/server/wm/Transition$ChangeInfo;->getTransitMode(Lcom/android/server/wm/WindowContainer;)I

    move-result v3

    const/4 v4, 0x6

    if-ne v3, v4, :cond_4f

    .line 785
    goto :goto_60

    .line 788
    :cond_4f
    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v3

    if-eqz v3, :cond_5b

    .line 789
    iget-object v3, p0, Lcom/android/server/wm/BackNavigationController;->mTmpOpenApps:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_60

    .line 791
    :cond_5b
    iget-object v3, p0, Lcom/android/server/wm/BackNavigationController;->mTmpCloseApps:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 777
    .end local v2    # "wc":Lcom/android/server/wm/WindowContainer;
    :goto_60
    add-int/lit8 v0, v0, -0x1

    goto :goto_24

    :cond_63
    nop

    .line 794
    .end local v0    # "i":I
    invoke-direct {p0}, Lcom/android/server/wm/BackNavigationController;->isWaitBackTransition()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_83

    iget v0, p1, Lcom/android/server/wm/Transition;->mType:I

    const/4 v3, 0x2

    if-eq v0, v3, :cond_75

    iget v0, p1, Lcom/android/server/wm/Transition;->mType:I

    const/4 v3, 0x4

    if-ne v0, v3, :cond_83

    :cond_75
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    iget-object v3, p0, Lcom/android/server/wm/BackNavigationController;->mTmpOpenApps:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/android/server/wm/BackNavigationController;->mTmpCloseApps:Ljava/util/ArrayList;

    .line 796
    invoke-virtual {v0, v3, v4}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->containsBackAnimationTargets(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result v0

    if-eqz v0, :cond_83

    move v0, v1

    goto :goto_84

    :cond_83
    move v0, v2

    :goto_84
    nop

    .line 797
    .local v0, "matchAnimationTargets":Z
    sget-object v3, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_BACK_PREVIEW_enabled:[Z

    aget-boolean v2, v3, v2

    if-eqz v2, :cond_b4

    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mTmpOpenApps:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .local v2, "protoLogParam0":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/wm/BackNavigationController;->mTmpCloseApps:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .local v3, "protoLogParam1":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .local v4, "protoLogParam2":Ljava/lang/String;
    move v5, v0

    .local v5, "protoLogParam3":Z
    sget-object v6, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    filled-new-array {v2, v3, v4, v7}, [Ljava/lang/Object;

    move-result-object v11

    const-wide v7, -0x59411bcd8bffc571L

    const/16 v9, 0xc0

    const-string v10, "onTransactionReady, opening: %s, closing: %s, animating: %s, match: %b"

    invoke-static/range {v6 .. v11}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 800
    .end local v2    # "protoLogParam0":Ljava/lang/String;
    .end local v3    # "protoLogParam1":Ljava/lang/String;
    .end local v4    # "protoLogParam2":Ljava/lang/String;
    .end local v5    # "protoLogParam3":Z
    :cond_b4
    if-nez v0, :cond_c0

    .line 801
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mTmpOpenApps:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/server/wm/BackNavigationController;->mTmpCloseApps:Ljava/util/ArrayList;

    invoke-static {v1, v2, v3}, Lcom/android/server/wm/BackNavigationController$NavigationMonitor;->-$$Nest$monTransitionReadyWhileNavigate(Lcom/android/server/wm/BackNavigationController$NavigationMonitor;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    goto :goto_11f

    .line 803
    :cond_c0
    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mWaitTransitionFinish:Lcom/android/server/wm/Transition;

    if-eqz v2, :cond_cb

    .line 804
    const-string v2, "CoreBackPreview"

    const-string v3, "Gesture animation is applied on another transition?"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 806
    :cond_cb
    iput-object p1, p0, Lcom/android/server/wm/BackNavigationController;->mWaitTransitionFinish:Lcom/android/server/wm/Transition;

    .line 808
    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mTmpOpenApps:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    .local v2, "i":I
    :goto_d4
    if-ltz v2, :cond_f0

    .line 809
    iget-object v3, p0, Lcom/android/server/wm/BackNavigationController;->mTmpOpenApps:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wm/WindowContainer;

    .line 810
    .local v3, "wc":Lcom/android/server/wm/WindowContainer;
    iget-object v4, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-virtual {v4, v3, v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->isTarget(Lcom/android/server/wm/WindowContainer;Z)Z

    move-result v4

    if-eqz v4, :cond_ec

    .line 811
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-virtual {v1, p3}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->markStartingSurfaceMatch(Landroid/view/SurfaceControl$Transaction;)V

    .line 812
    goto :goto_f0

    .line 810
    :cond_ec
    nop

    .line 808
    .end local v3    # "wc":Lcom/android/server/wm/WindowContainer;
    add-int/lit8 v2, v2, -0x1

    goto :goto_d4

    .line 816
    .end local v2    # "i":I
    :cond_f0
    :goto_f0
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmOpenAnimAdaptor(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptorWrapper;

    move-result-object v1

    iget-object v1, v1, Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptorWrapper;->mCloseTransaction:Landroid/view/SurfaceControl$Transaction;

    if-eqz v1, :cond_10e

    .line 817
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmOpenAnimAdaptor(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptorWrapper;

    move-result-object v1

    iget-object v1, v1, Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptorWrapper;->mCloseTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {p3, v1}, Landroid/view/SurfaceControl$Transaction;->merge(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;

    .line 818
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmOpenAnimAdaptor(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptorWrapper;

    move-result-object v1

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptorWrapper;->mCloseTransaction:Landroid/view/SurfaceControl$Transaction;

    .line 822
    :cond_10e
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmCloseAdaptor(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptor;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptor;->-$$Nest$fgetmTarget(Lcom/android/server/wm/BackNavigationController$AnimationHandler$BackWindowAnimationAdaptor;)Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/view/SurfaceControl$Transaction;->hide(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 824
    :goto_11f
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mTmpOpenApps:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 825
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mTmpCloseApps:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 826
    return-void

    .line 771
    .end local v0    # "matchAnimationTargets":Z
    :goto_12a
    return-void
.end method

.method onTransitionFinish(Ljava/util/ArrayList;Lcom/android/server/wm/Transition;)V
    .registers 10
    .param p2, "finishedTransition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/Transition$ChangeInfo;",
            ">;",
            "Lcom/android/server/wm/Transition;",
            ")V"
        }
    .end annotation

    .line 860
    .local p1, "targets":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Transition$ChangeInfo;>;"
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mWaitTransitionFinish:Lcom/android/server/wm/Transition;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_8

    .line 861
    invoke-virtual {p0, v1}, Lcom/android/server/wm/BackNavigationController;->clearBackAnimations(Z)V

    .line 863
    :cond_8
    iget-boolean v0, p0, Lcom/android/server/wm/BackNavigationController;->mBackAnimationInProgress:Z

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    if-nez v0, :cond_12

    :cond_10
    goto/16 :goto_ab

    .line 866
    :cond_12
    sget-object v0, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_BACK_PREVIEW_enabled:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_26

    sget-object v1, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v5, "Handling the deferred animation after transition finished"

    const/4 v6, 0x0

    const-wide v2, -0x383ac77d153bcb3aL    # -5.64144236978451E37

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 872
    :cond_26
    const/4 v0, 0x0

    .line 873
    .local v0, "hasTarget":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_28
    iget-object v2, p2, Lcom/android/server/wm/Transition;->mParticipants:Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->size()I

    move-result v2

    if-ge v1, v2, :cond_58

    .line 874
    iget-object v2, p2, Lcom/android/server/wm/Transition;->mParticipants:Landroid/util/ArraySet;

    invoke-virtual {v2, v1}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/WindowContainer;

    .line 875
    .local v2, "wc":Lcom/android/server/wm/WindowContainer;
    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v3

    if-nez v3, :cond_4b

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v3

    if-nez v3, :cond_4b

    .line 876
    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v3

    if-nez v3, :cond_4b

    .line 877
    goto :goto_55

    .line 880
    :cond_4b
    iget-object v3, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    invoke-virtual {v3, v2}, Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;->containTarget(Lcom/android/server/wm/WindowContainer;)Z

    move-result v3

    if-eqz v3, :cond_55

    .line 881
    const/4 v0, 0x1

    .line 882
    goto :goto_58

    .line 873
    .end local v2    # "wc":Lcom/android/server/wm/WindowContainer;
    :cond_55
    :goto_55
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 886
    .end local v1    # "i":I
    :cond_58
    :goto_58
    if-nez v0, :cond_88

    .line 888
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Finished transition didn\'t include the targets open: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    iget-object v2, v2, Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;->mOpenTargets:[Lcom/android/server/wm/WindowContainer;

    .line 889
    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " close: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    iget-object v2, v2, Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;->mCloseTarget:Lcom/android/server/wm/WindowContainer;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 888
    const-string v2, "CoreBackPreview"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 891
    invoke-direct {p0}, Lcom/android/server/wm/BackNavigationController;->cancelPendingAnimation()V

    .line 892
    return-void

    .line 896
    :cond_88
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_89
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_9d

    .line 897
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/Transition$ChangeInfo;

    iget-object v2, v2, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    .line 898
    .restart local v2    # "wc":Lcom/android/server/wm/WindowContainer;
    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->prepareSurfaces()V

    .line 896
    .end local v2    # "wc":Lcom/android/server/wm/WindowContainer;
    add-int/lit8 v1, v1, 0x1

    goto :goto_89

    :cond_9d
    nop

    .line 905
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    if-eqz v1, :cond_aa

    .line 906
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    invoke-direct {p0, v1}, Lcom/android/server/wm/BackNavigationController;->scheduleAnimation(Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;)V

    .line 907
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    .line 909
    :cond_aa
    return-void

    .line 864
    .end local v0    # "hasTarget":Z
    :goto_ab
    return-void
.end method

.method removeIfContainsBackAnimationTargets(Landroid/util/ArraySet;Landroid/util/ArraySet;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArraySet<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;",
            "Landroid/util/ArraySet<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;)Z"
        }
    .end annotation

    .line 628
    .local p1, "openApps":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/ActivityRecord;>;"
    .local p2, "closeApps":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/ActivityRecord;>;"
    invoke-virtual {p0}, Lcom/android/server/wm/BackNavigationController;->isMonitoringTransition()Z

    move-result v0

    if-nez v0, :cond_8

    .line 629
    const/4 v0, 0x0

    return v0

    .line 631
    :cond_8
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mTmpCloseApps:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 632
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wm/BackNavigationController;->removeIfWaitForBackTransition(Landroid/util/ArraySet;Landroid/util/ArraySet;)Z

    move-result v0

    .line 633
    .local v0, "matchAnimationTargets":Z
    if-nez v0, :cond_1c

    .line 634
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mTmpOpenApps:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/server/wm/BackNavigationController;->mTmpCloseApps:Ljava/util/ArrayList;

    invoke-static {v1, v2, v3}, Lcom/android/server/wm/BackNavigationController$NavigationMonitor;->-$$Nest$monTransitionReadyWhileNavigate(Lcom/android/server/wm/BackNavigationController$NavigationMonitor;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 636
    :cond_1c
    iget-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mTmpCloseApps:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 637
    return v0
.end method

.method removeIfWaitForBackTransition(Landroid/util/ArraySet;Landroid/util/ArraySet;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArraySet<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;",
            "Landroid/util/ArraySet<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;)Z"
        }
    .end annotation

    .line 642
    .local p1, "openApps":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/ActivityRecord;>;"
    .local p2, "closeApps":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/ActivityRecord;>;"
    invoke-direct {p0}, Lcom/android/server/wm/BackNavigationController;->isWaitBackTransition()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 643
    return v1

    .line 647
    :cond_8
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    iget-object v2, p0, Lcom/android/server/wm/BackNavigationController;->mTmpOpenApps:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/server/wm/BackNavigationController;->mTmpCloseApps:Ljava/util/ArrayList;

    invoke-virtual {v0, v2, v3}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->containsBackAnimationTargets(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result v0

    if-eqz v0, :cond_54

    .line 650
    invoke-virtual {p1}, Landroid/util/ArraySet;->size()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    .local v0, "i":I
    :goto_1a
    if-ltz v0, :cond_36

    .line 651
    invoke-virtual {p1, v0}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wm/ActivityRecord;

    .line 652
    .local v3, "ar":Lcom/android/server/wm/ActivityRecord;
    iget-object v4, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-virtual {v4, v3, v2}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->isTarget(Lcom/android/server/wm/WindowContainer;Z)Z

    move-result v4

    if-eqz v4, :cond_33

    .line 653
    invoke-virtual {p1, v0}, Landroid/util/ArraySet;->removeAt(I)Ljava/lang/Object;

    .line 654
    iget-object v4, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->markStartingSurfaceMatch(Landroid/view/SurfaceControl$Transaction;)V

    .line 650
    .end local v3    # "ar":Lcom/android/server/wm/ActivityRecord;
    :cond_33
    add-int/lit8 v0, v0, -0x1

    goto :goto_1a

    :cond_36
    nop

    .line 657
    .end local v0    # "i":I
    invoke-virtual {p2}, Landroid/util/ArraySet;->size()I

    move-result v0

    sub-int/2addr v0, v2

    .restart local v0    # "i":I
    :goto_3c
    if-ltz v0, :cond_52

    .line 658
    invoke-virtual {p2, v0}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wm/ActivityRecord;

    .line 659
    .restart local v3    # "ar":Lcom/android/server/wm/ActivityRecord;
    iget-object v4, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-virtual {v4, v3, v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->isTarget(Lcom/android/server/wm/WindowContainer;Z)Z

    move-result v4

    if-eqz v4, :cond_4f

    .line 660
    invoke-virtual {p2, v0}, Landroid/util/ArraySet;->removeAt(I)Ljava/lang/Object;

    .line 657
    .end local v3    # "ar":Lcom/android/server/wm/ActivityRecord;
    :cond_4f
    add-int/lit8 v0, v0, -0x1

    goto :goto_3c

    :cond_52
    nop

    .line 663
    .end local v0    # "i":I
    return v2

    .line 665
    :cond_54
    return v1
.end method

.method removePredictiveSurfaceIfNeeded(Lcom/android/server/wm/ActivityRecord;)V
    .registers 3
    .param p1, "openActivity"    # Lcom/android/server/wm/ActivityRecord;

    .line 669
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->markWindowHasDrawn(Lcom/android/server/wm/ActivityRecord;)V

    .line 670
    return-void
.end method

.method setWindowManager(Lcom/android/server/wm/WindowManagerService;)V
    .registers 3
    .param p1, "wm"    # Lcom/android/server/wm/WindowManagerService;

    .line 1868
    iput-object p1, p0, Lcom/android/server/wm/BackNavigationController;->mWindowManagerService:Lcom/android/server/wm/WindowManagerService;

    .line 1869
    new-instance v0, Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-direct {v0, p1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;-><init>(Lcom/android/server/wm/WindowManagerService;)V

    iput-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    .line 1870
    return-void
.end method

.method shouldPauseTouch(Lcom/android/server/wm/WindowContainer;)Z
    .registers 4
    .param p1, "wc"    # Lcom/android/server/wm/WindowContainer;

    .line 838
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-static {v0}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->-$$Nest$fgetmComposed(Lcom/android/server/wm/BackNavigationController$AnimationHandler;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mWaitTransitionFinish:Lcom/android/server/wm/Transition;

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    .line 839
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->isTarget(Lcom/android/server/wm/WindowContainer;Z)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 838
    :goto_1b
    return v0
.end method

.method startAnimation()V
    .registers 3

    .line 1782
    iget-boolean v0, p0, Lcom/android/server/wm/BackNavigationController;->mBackAnimationInProgress:Z

    const/4 v1, 0x0

    if-nez v0, :cond_10

    .line 1784
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimation:Ljava/lang/Runnable;

    if-eqz v0, :cond_f

    .line 1785
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/wm/BackNavigationController;->clearBackAnimations(Z)V

    .line 1786
    iput-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimation:Ljava/lang/Runnable;

    .line 1788
    :cond_f
    return-void

    .line 1790
    :cond_10
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimation:Ljava/lang/Runnable;

    if-eqz v0, :cond_1b

    .line 1791
    iget-object v0, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimation:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1792
    iput-object v1, p0, Lcom/android/server/wm/BackNavigationController;->mPendingAnimation:Ljava/lang/Runnable;

    .line 1794
    :cond_1b
    return-void
.end method

.method startBackNavigation(Landroid/os/RemoteCallback;Landroid/window/BackAnimationAdapter;)Landroid/window/BackNavigationInfo;
    .registers 36
    .param p1, "navigationObserver"    # Landroid/os/RemoteCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "adapter"    # Landroid/window/BackAnimationAdapter;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 124
    move-object/from16 v1, p0

    sget-boolean v0, Lcom/android/server/wm/BackNavigationController;->sPredictBackEnable:Z

    const/4 v2, 0x0

    if-nez v0, :cond_8

    .line 125
    return-object v2

    .line 127
    :cond_8
    iget-object v3, v1, Lcom/android/server/wm/BackNavigationController;->mWindowManagerService:Lcom/android/server/wm/WindowManagerService;

    .line 129
    .local v3, "wmService":Lcom/android/server/wm/WindowManagerService;
    const/4 v4, -0x1

    .line 132
    .local v4, "backType":I
    const/4 v5, 0x0

    .line 135
    .local v5, "currentActivity":Lcom/android/server/wm/ActivityRecord;
    const/4 v6, 0x0

    .line 139
    .local v6, "currentTask":Lcom/android/server/wm/Task;
    const/4 v7, 0x0

    .line 141
    .local v7, "prevTask":Lcom/android/server/wm/Task;
    const/4 v8, 0x0

    .line 144
    .local v8, "removedWindowContainer":Lcom/android/server/wm/WindowContainer;, "Lcom/android/server/wm/WindowContainer<*>;"
    new-instance v0, Landroid/window/BackNavigationInfo$Builder;

    invoke-direct {v0}, Landroid/window/BackNavigationInfo$Builder;-><init>()V

    move-object v9, v0

    .line 145
    .local v9, "infoBuilder":Landroid/window/BackNavigationInfo$Builder;
    iget-object v10, v3, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v10

    .line 146
    :try_start_1b
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/wm/BackNavigationController;->isMonitoringTransition()Z

    move-result v0
    :try_end_1f
    .catchall {:try_start_1b .. :try_end_1f} :catchall_455

    if-eqz v0, :cond_43

    .line 147
    :try_start_21
    const-string v0, "CoreBackPreview"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Previous animation hasn\'t finish, status: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v1, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    monitor-exit v10
    :try_end_3a
    .catchall {:try_start_21 .. :try_end_3a} :catchall_3e

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-object v2

    .line 389
    :catchall_3e
    move-exception v0

    move-object/from16 v24, v3

    goto/16 :goto_45a

    .line 152
    :cond_43
    :try_start_43
    invoke-virtual {v3}, Lcom/android/server/wm/WindowManagerService;->getFocusedWindowLocked()Lcom/android/server/wm/WindowState;

    move-result-object v0
    :try_end_47
    .catchall {:try_start_43 .. :try_end_47} :catchall_455

    .line 154
    .local v0, "window":Lcom/android/server/wm/WindowState;
    const/4 v11, 0x3

    if-nez v0, :cond_75

    .line 157
    :try_start_4a
    sget-object v12, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_BACK_PREVIEW_enabled:[Z

    aget-boolean v12, v12, v11

    if-eqz v12, :cond_60

    sget-object v13, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v17, "No focused window, defaulting to top current task\'s window"

    const-wide v14, -0x9b41c630000c8cdL    # -6.860898158053238E261

    const/16 v16, 0x0

    const/16 v18, 0x0

    invoke-static/range {v13 .. v18}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->w(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 159
    :cond_60
    iget-object v12, v3, Lcom/android/server/wm/WindowManagerService;->mAtmService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v12}, Lcom/android/server/wm/ActivityTaskManagerService;->getTopDisplayFocusedRootTask()Lcom/android/server/wm/Task;

    move-result-object v12

    move-object v6, v12

    .line 160
    if-eqz v6, :cond_73

    .line 161
    new-instance v12, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda4;

    invoke-direct {v12}, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v6, v12}, Lcom/android/server/wm/WindowContainer;->getWindow(Ljava/util/function/Predicate;)Lcom/android/server/wm/WindowState;

    move-result-object v12

    goto :goto_74

    :cond_73
    move-object v12, v2

    :goto_74
    move-object v0, v12

    .line 164
    :cond_75
    if-nez v0, :cond_83

    .line 165
    const-string v11, "CoreBackPreview"

    const-string v12, "Window is null, returning null."

    invoke-static {v11, v12}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    monitor-exit v10
    :try_end_7f
    .catchall {:try_start_4a .. :try_end_7f} :catchall_3e

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-object v2

    .line 170
    :cond_83
    :try_start_83
    iget-object v12, v1, Lcom/android/server/wm/BackNavigationController;->mWindowManagerService:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v12, v0}, Lcom/android/server/wm/WindowManagerService;->moveFocusToAdjacentEmbeddedWindow(Lcom/android/server/wm/WindowState;)Z

    move-result v12
    :try_end_89
    .catchall {:try_start_83 .. :try_end_89} :catchall_455

    if-eqz v12, :cond_9e

    .line 171
    :try_start_8b
    invoke-virtual {v3}, Lcom/android/server/wm/WindowManagerService;->getFocusedWindowLocked()Lcom/android/server/wm/WindowState;

    move-result-object v12

    move-object v0, v12

    .line 172
    if-nez v0, :cond_9e

    .line 173
    const-string v11, "CoreBackPreview"

    const-string v12, "New focused window is null, returning null."

    invoke-static {v11, v12}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    monitor-exit v10
    :try_end_9a
    .catchall {:try_start_8b .. :try_end_9a} :catchall_3e

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-object v2

    .line 178
    :cond_9e
    :try_start_9e
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->isDrawn()Z

    move-result v12
    :try_end_a2
    .catchall {:try_start_9e .. :try_end_a2} :catchall_455

    const/4 v13, 0x0

    if-nez v12, :cond_bf

    .line 179
    :try_start_a5
    sget-object v11, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_BACK_PREVIEW_enabled:[Z

    aget-boolean v11, v11, v13

    if-eqz v11, :cond_ba

    sget-object v12, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v16, "Focused window didn\'t have a valid surface drawn."

    const-wide v13, 0x27fbab9c3de33d6dL    # 4.389109128093316E-116

    const/4 v15, 0x0

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 181
    :cond_ba
    monitor-exit v10
    :try_end_bb
    .catchall {:try_start_a5 .. :try_end_bb} :catchall_3e

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-object v2

    .line 184
    :cond_bf
    :try_start_bf
    iget-object v12, v0, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    move-object v5, v12

    .line 185
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->getTask()Lcom/android/server/wm/Task;

    move-result-object v12
    :try_end_c6
    .catchall {:try_start_bf .. :try_end_c6} :catchall_455

    move-object v6, v12

    .line 186
    if-eqz v6, :cond_cf

    :try_start_c9
    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v12

    if-eqz v12, :cond_d8

    :cond_cf
    if-eqz v5, :cond_f2

    .line 187
    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v12

    nop

    if-nez v12, :cond_f2

    .line 190
    :cond_d8
    sget-object v11, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_BACK_PREVIEW_enabled:[Z

    aget-boolean v11, v11, v13

    if-eqz v11, :cond_ed

    sget-object v12, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v16, "Focus window is closing."

    const-wide v13, -0x55d06398df97c38aL

    const/4 v15, 0x0

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 191
    :cond_ed
    monitor-exit v10
    :try_end_ee
    .catchall {:try_start_c9 .. :try_end_ee} :catchall_3e

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-object v2

    .line 194
    :cond_f2
    :try_start_f2
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->getOnBackInvokedCallbackInfo()Landroid/window/OnBackInvokedCallbackInfo;

    move-result-object v12
    :try_end_f6
    .catchall {:try_start_f2 .. :try_end_f6} :catchall_455

    .line 195
    .local v12, "callbackInfo":Landroid/window/OnBackInvokedCallbackInfo;
    if-nez v12, :cond_104

    .line 196
    :try_start_f8
    const-string v11, "CoreBackPreview"

    const-string v13, "No callback registered, returning null."

    invoke-static {v11, v13}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    monitor-exit v10
    :try_end_100
    .catchall {:try_start_f8 .. :try_end_100} :catchall_3e

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-object v2

    .line 199
    :cond_104
    :try_start_104
    invoke-virtual {v12}, Landroid/window/OnBackInvokedCallbackInfo;->isSystemCallback()Z

    move-result v14
    :try_end_108
    .catchall {:try_start_104 .. :try_end_108} :catchall_455

    if-nez v14, :cond_10b

    .line 200
    const/4 v4, 0x4

    .line 202
    :cond_10b
    :try_start_10b
    invoke-virtual {v12}, Landroid/window/OnBackInvokedCallbackInfo;->getCallback()Landroid/window/IOnBackInvokedCallback;

    move-result-object v14

    invoke-virtual {v9, v14}, Landroid/window/BackNavigationInfo$Builder;->setOnBackInvokedCallback(Landroid/window/IOnBackInvokedCallback;)Landroid/window/BackNavigationInfo$Builder;

    .line 203
    invoke-virtual {v12}, Landroid/window/OnBackInvokedCallbackInfo;->isAnimationCallback()Z

    move-result v14

    invoke-virtual {v9, v14}, Landroid/window/BackNavigationInfo$Builder;->setAnimationCallback(Z)Landroid/window/BackNavigationInfo$Builder;

    .line 204
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->getFrame()Landroid/graphics/Rect;

    move-result-object v14

    invoke-virtual {v9, v14}, Landroid/window/BackNavigationInfo$Builder;->setTouchableRegion(Landroid/graphics/Rect;)Landroid/window/BackNavigationInfo$Builder;

    .line 205
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->getAttrs()Landroid/view/WindowManager$LayoutParams;

    move-result-object v14

    iget v14, v14, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    and-int/lit16 v14, v14, 0x80

    if-eqz v14, :cond_12c

    const/4 v14, 0x1

    goto :goto_12d

    :cond_12c
    move v14, v13

    :goto_12d
    invoke-virtual {v9, v14}, Landroid/window/BackNavigationInfo$Builder;->setAppProgressAllowed(Z)Landroid/window/BackNavigationInfo$Builder;

    .line 207
    iget-object v14, v1, Lcom/android/server/wm/BackNavigationController;->mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    move-object/from16 v2, p1

    invoke-virtual {v14, v0, v2}, Lcom/android/server/wm/BackNavigationController$NavigationMonitor;->startMonitor(Lcom/android/server/wm/WindowState;Landroid/os/RemoteCallback;)V

    .line 209
    sget-object v14, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_BACK_PREVIEW_enabled:[Z

    aget-boolean v14, v14, v13
    :try_end_13b
    .catchall {:try_start_10b .. :try_end_13b} :catchall_267

    if-eqz v14, :cond_16b

    :try_start_13d
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    .local v14, "protoLogParam0":Ljava/lang/String;
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v18, v17

    .local v18, "protoLogParam1":Ljava/lang/String;
    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v19, v17

    .local v19, "protoLogParam2":Ljava/lang/String;
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v20, v17

    .local v20, "protoLogParam3":Ljava/lang/String;
    sget-object v21, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v25, "startBackNavigation currentTask=%s, topRunningActivity=%s, callbackInfo=%s, currentFocus=%s"

    move-object/from16 v11, v18

    move-object/from16 v13, v19

    move-object/from16 v15, v20

    .end local v18    # "protoLogParam1":Ljava/lang/String;
    .end local v19    # "protoLogParam2":Ljava/lang/String;
    .end local v20    # "protoLogParam3":Ljava/lang/String;
    .local v11, "protoLogParam1":Ljava/lang/String;
    .local v13, "protoLogParam2":Ljava/lang/String;
    .local v15, "protoLogParam3":Ljava/lang/String;
    filled-new-array {v14, v11, v13, v15}, [Ljava/lang/Object;

    move-result-object v26

    const-wide v22, 0x380e880485133941L    # 1.1215435302787646E-38

    const/16 v24, 0x0

    invoke-static/range {v21 .. v26}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V
    :try_end_16b
    .catchall {:try_start_13d .. :try_end_16b} :catchall_3e

    .line 219
    .end local v11    # "protoLogParam1":Ljava/lang/String;
    .end local v13    # "protoLogParam2":Ljava/lang/String;
    .end local v14    # "protoLogParam0":Ljava/lang/String;
    .end local v15    # "protoLogParam3":Ljava/lang/String;
    :cond_16b
    const/4 v11, 0x4

    if-eq v4, v11, :cond_432

    if-eqz v5, :cond_432

    if-eqz v6, :cond_432

    .line 222
    :try_start_172
    invoke-virtual {v5}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v13
    :try_end_176
    .catchall {:try_start_172 .. :try_end_176} :catchall_267

    if-eqz v13, :cond_17f

    :try_start_178
    iget-object v13, v0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v13, v13, Landroid/view/WindowManager$LayoutParams;->type:I
    :try_end_17c
    .catchall {:try_start_178 .. :try_end_17c} :catchall_3e

    const/4 v14, 0x1

    if-eq v13, v14, :cond_180

    :cond_17f
    goto :goto_18a

    :cond_180
    :goto_180
    move-object/from16 v25, v0

    move-object/from16 v24, v3

    move/from16 v18, v4

    move-object/from16 v19, v7

    goto/16 :goto_43a

    :goto_18a
    :try_start_18a
    iget-boolean v13, v5, Lcom/android/server/wm/ActivityRecord;->mHasSceneTransition:Z

    if-eqz v13, :cond_18f

    goto :goto_180

    .line 237
    :cond_18f
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 238
    .local v11, "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    invoke-static {v6, v5, v11}, Lcom/android/server/wm/BackNavigationController;->getAnimatablePrevActivities(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;)Z

    move-result v13

    .line 240
    .local v13, "canAnimate":Z
    invoke-virtual {v1, v0}, Lcom/android/server/wm/BackNavigationController;->isKeyguardOccluded(Lcom/android/server/wm/WindowState;)Z

    move-result v14

    move/from16 v23, v14

    .line 241
    .local v23, "isOccluded":Z
    if-nez v13, :cond_1a8

    .line 242
    const/4 v4, 0x4

    move-object/from16 v25, v0

    move-object/from16 v24, v3

    const/4 v3, 0x1

    goto/16 :goto_336

    .line 243
    :cond_1a8
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v14

    invoke-virtual {v14}, Lcom/android/server/wm/WindowContainer;->getChildCount()I

    move-result v14
    :try_end_1b0
    .catchall {:try_start_18a .. :try_end_1b0} :catchall_267

    const/4 v15, 0x1

    if-le v14, v15, :cond_1c7

    .line 244
    :try_start_1b3
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v14

    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Lcom/android/server/wm/WindowContainer;->getChildAt(I)Lcom/android/server/wm/WindowContainer;

    move-result-object v14
    :try_end_1bc
    .catchall {:try_start_1b3 .. :try_end_1bc} :catchall_3e

    if-eq v14, v0, :cond_1c7

    .line 249
    const/4 v4, 0x0

    .line 250
    move-object v8, v0

    move-object/from16 v25, v0

    move-object/from16 v24, v3

    const/4 v3, 0x1

    goto/16 :goto_336

    .line 251
    :cond_1c7
    :try_start_1c7
    invoke-static {v5, v11}, Lcom/android/server/wm/BackNavigationController;->hasTranslucentActivity(Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;)Z

    move-result v14

    if-eqz v14, :cond_1d5

    .line 253
    const/4 v4, 0x4

    move-object/from16 v25, v0

    move-object/from16 v24, v3

    const/4 v3, 0x1

    goto/16 :goto_336

    .line 254
    :cond_1d5
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v14
    :try_end_1d9
    .catchall {:try_start_1c7 .. :try_end_1d9} :catchall_267

    if-lez v14, :cond_2a6

    .line 255
    if-eqz v23, :cond_1e3

    :try_start_1dd
    invoke-static {v11}, Lcom/android/server/wm/BackNavigationController;->isAllActivitiesCanShowWhenLocked(Ljava/util/ArrayList;)Z

    move-result v14
    :try_end_1e1
    .catchall {:try_start_1dd .. :try_end_1e1} :catchall_3e

    if-eqz v14, :cond_1e4

    :cond_1e3
    goto :goto_1ee

    :cond_1e4
    move-object/from16 v25, v0

    move-object/from16 v24, v3

    move/from16 v18, v4

    move-object/from16 v19, v7

    goto/16 :goto_29f

    .line 256
    :goto_1ee
    :try_start_1ee
    invoke-static {v11}, Lcom/android/server/wm/BackNavigationController;->isAllActivitiesCreated(Ljava/util/ArrayList;)Z

    move-result v14

    if-eqz v14, :cond_297

    .line 258
    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v14
    :try_end_1f8
    .catchall {:try_start_1ee .. :try_end_1f8} :catchall_267

    .line 259
    .local v14, "parent":Lcom/android/server/wm/WindowContainer;
    if-eqz v14, :cond_20e

    .line 260
    :try_start_1fa
    invoke-virtual {v14}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v15

    if-nez v15, :cond_20c

    .line 261
    invoke-virtual {v14}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v15

    if-eqz v15, :cond_20e

    .line 262
    invoke-virtual {v14}, Lcom/android/server/wm/WindowContainer;->canCustomizeAppTransition()Z

    move-result v15
    :try_end_20a
    .catchall {:try_start_1fa .. :try_end_20a} :catchall_3e

    if-eqz v15, :cond_20e

    :cond_20c
    const/4 v15, 0x1

    goto :goto_20f

    :cond_20e
    const/4 v15, 0x0

    :goto_20f
    nop

    .line 263
    .local v15, "canCustomize":Z
    if-eqz v15, :cond_270

    .line 264
    :try_start_212
    invoke-static {v0}, Lcom/android/server/wm/BackNavigationController;->isCustomizeExitAnimation(Lcom/android/server/wm/WindowState;)Z

    move-result v18
    :try_end_216
    .catchall {:try_start_212 .. :try_end_216} :catchall_267

    if-eqz v18, :cond_22e

    .line 265
    :try_start_218
    iget-object v2, v0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget-object v2, v2, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;
    :try_end_21c
    .catchall {:try_start_218 .. :try_end_21c} :catchall_229

    move-object/from16 v24, v3

    .end local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .local v24, "wmService":Lcom/android/server/wm/WindowManagerService;
    :try_start_21e
    iget-object v3, v0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    invoke-virtual {v9, v2, v3}, Landroid/window/BackNavigationInfo$Builder;->setWindowAnimations(Ljava/lang/String;I)Landroid/window/BackNavigationInfo$Builder;
    :try_end_225
    .catchall {:try_start_21e .. :try_end_225} :catchall_226

    goto :goto_230

    .line 389
    .end local v0    # "window":Lcom/android/server/wm/WindowState;
    .end local v11    # "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    .end local v12    # "callbackInfo":Landroid/window/OnBackInvokedCallbackInfo;
    .end local v13    # "canAnimate":Z
    .end local v14    # "parent":Lcom/android/server/wm/WindowContainer;
    .end local v15    # "canCustomize":Z
    .end local v23    # "isOccluded":Z
    :catchall_226
    move-exception v0

    goto/16 :goto_45a

    .end local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    :catchall_229
    move-exception v0

    move-object/from16 v24, v3

    .end local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    goto/16 :goto_45a

    .line 264
    .end local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v0    # "window":Lcom/android/server/wm/WindowState;
    .restart local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v11    # "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    .restart local v12    # "callbackInfo":Landroid/window/OnBackInvokedCallbackInfo;
    .restart local v13    # "canAnimate":Z
    .restart local v14    # "parent":Lcom/android/server/wm/WindowContainer;
    .restart local v15    # "canCustomize":Z
    .restart local v23    # "isOccluded":Z
    :cond_22e
    move-object/from16 v24, v3

    .line 268
    .end local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    :goto_230
    nop

    .line 269
    const/4 v2, 0x0

    :try_start_232
    invoke-virtual {v5, v2}, Lcom/android/server/wm/ActivityRecord;->getCustomAnimation(Z)Lcom/android/server/wm/ActivityRecord$CustomAppTransition;

    move-result-object v3

    move-object v2, v3

    .line 270
    .local v2, "customAppTransition":Lcom/android/server/wm/ActivityRecord$CustomAppTransition;
    if-eqz v2, :cond_260

    .line 271
    iget-object v3, v5, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    move-object/from16 v25, v0

    .end local v0    # "window":Lcom/android/server/wm/WindowState;
    .local v25, "window":Lcom/android/server/wm/WindowState;
    iget v0, v2, Lcom/android/server/wm/ActivityRecord$CustomAppTransition;->mEnterAnim:I
    :try_end_23f
    .catchall {:try_start_232 .. :try_end_23f} :catchall_259

    move/from16 v18, v4

    .end local v4    # "backType":I
    .local v18, "backType":I
    :try_start_241
    iget v4, v2, Lcom/android/server/wm/ActivityRecord$CustomAppTransition;->mExitAnim:I
    :try_end_243
    .catchall {:try_start_241 .. :try_end_243} :catchall_252

    move-object/from16 v19, v7

    .end local v7    # "prevTask":Lcom/android/server/wm/Task;
    .local v19, "prevTask":Lcom/android/server/wm/Task;
    :try_start_245
    iget v7, v2, Lcom/android/server/wm/ActivityRecord$CustomAppTransition;->mBackgroundColor:I

    invoke-virtual {v9, v3, v0, v4, v7}, Landroid/window/BackNavigationInfo$Builder;->setCustomAnimation(Ljava/lang/String;III)Landroid/window/BackNavigationInfo$Builder;

    goto :goto_278

    .line 389
    .end local v2    # "customAppTransition":Lcom/android/server/wm/ActivityRecord$CustomAppTransition;
    .end local v11    # "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    .end local v12    # "callbackInfo":Landroid/window/OnBackInvokedCallbackInfo;
    .end local v13    # "canAnimate":Z
    .end local v14    # "parent":Lcom/android/server/wm/WindowContainer;
    .end local v15    # "canCustomize":Z
    .end local v23    # "isOccluded":Z
    .end local v25    # "window":Lcom/android/server/wm/WindowState;
    :catchall_24b
    move-exception v0

    move/from16 v4, v18

    move-object/from16 v7, v19

    goto/16 :goto_45a

    .end local v19    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v7    # "prevTask":Lcom/android/server/wm/Task;
    :catchall_252
    move-exception v0

    move-object/from16 v19, v7

    move/from16 v4, v18

    .end local v7    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v19    # "prevTask":Lcom/android/server/wm/Task;
    goto/16 :goto_45a

    .end local v18    # "backType":I
    .end local v19    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v4    # "backType":I
    .restart local v7    # "prevTask":Lcom/android/server/wm/Task;
    :catchall_259
    move-exception v0

    move/from16 v18, v4

    move-object/from16 v19, v7

    .end local v4    # "backType":I
    .end local v7    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v18    # "backType":I
    .restart local v19    # "prevTask":Lcom/android/server/wm/Task;
    goto/16 :goto_45a

    .line 270
    .end local v18    # "backType":I
    .end local v19    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v0    # "window":Lcom/android/server/wm/WindowState;
    .restart local v2    # "customAppTransition":Lcom/android/server/wm/ActivityRecord$CustomAppTransition;
    .restart local v4    # "backType":I
    .restart local v7    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v11    # "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    .restart local v12    # "callbackInfo":Landroid/window/OnBackInvokedCallbackInfo;
    .restart local v13    # "canAnimate":Z
    .restart local v14    # "parent":Lcom/android/server/wm/WindowContainer;
    .restart local v15    # "canCustomize":Z
    .restart local v23    # "isOccluded":Z
    :cond_260
    move-object/from16 v25, v0

    move/from16 v18, v4

    move-object/from16 v19, v7

    .end local v0    # "window":Lcom/android/server/wm/WindowState;
    .end local v4    # "backType":I
    .end local v7    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v18    # "backType":I
    .restart local v19    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v25    # "window":Lcom/android/server/wm/WindowState;
    goto :goto_278

    .line 389
    .end local v2    # "customAppTransition":Lcom/android/server/wm/ActivityRecord$CustomAppTransition;
    .end local v11    # "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    .end local v12    # "callbackInfo":Landroid/window/OnBackInvokedCallbackInfo;
    .end local v13    # "canAnimate":Z
    .end local v14    # "parent":Lcom/android/server/wm/WindowContainer;
    .end local v15    # "canCustomize":Z
    .end local v18    # "backType":I
    .end local v19    # "prevTask":Lcom/android/server/wm/Task;
    .end local v23    # "isOccluded":Z
    .end local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .end local v25    # "window":Lcom/android/server/wm/WindowState;
    .restart local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v4    # "backType":I
    .restart local v7    # "prevTask":Lcom/android/server/wm/Task;
    :catchall_267
    move-exception v0

    move-object/from16 v24, v3

    move/from16 v18, v4

    move-object/from16 v19, v7

    .end local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .end local v4    # "backType":I
    .end local v7    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v18    # "backType":I
    .restart local v19    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    goto/16 :goto_45a

    .line 263
    .end local v18    # "backType":I
    .end local v19    # "prevTask":Lcom/android/server/wm/Task;
    .end local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v0    # "window":Lcom/android/server/wm/WindowState;
    .restart local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v4    # "backType":I
    .restart local v7    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v11    # "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    .restart local v12    # "callbackInfo":Landroid/window/OnBackInvokedCallbackInfo;
    .restart local v13    # "canAnimate":Z
    .restart local v14    # "parent":Lcom/android/server/wm/WindowContainer;
    .restart local v15    # "canCustomize":Z
    .restart local v23    # "isOccluded":Z
    :cond_270
    move-object/from16 v25, v0

    move-object/from16 v24, v3

    move/from16 v18, v4

    move-object/from16 v19, v7

    .line 277
    .end local v0    # "window":Lcom/android/server/wm/WindowState;
    .end local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .end local v4    # "backType":I
    .end local v7    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v18    # "backType":I
    .restart local v19    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v25    # "window":Lcom/android/server/wm/WindowState;
    :goto_278
    iget-object v0, v5, Lcom/android/server/wm/ActivityRecord;->mLetterboxUiController:Lcom/android/server/wm/LetterboxUiController;

    .line 278
    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxBackgroundColor()Landroid/graphics/Color;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Color;->toArgb()I

    move-result v0

    .line 277
    invoke-virtual {v9, v0}, Landroid/window/BackNavigationInfo$Builder;->setLetterboxColor(I)Landroid/window/BackNavigationInfo$Builder;

    .line 279
    move-object v8, v5

    .line 280
    const/4 v0, 0x0

    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    move-object v7, v0

    .line 281
    .end local v19    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v7    # "prevTask":Lcom/android/server/wm/Task;
    const/4 v0, 0x2

    .line 282
    .end local v14    # "parent":Lcom/android/server/wm/WindowContainer;
    .end local v15    # "canCustomize":Z
    .end local v18    # "backType":I
    .local v0, "backType":I
    move v4, v0

    const/4 v3, 0x1

    goto/16 :goto_336

    .line 256
    .end local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .end local v25    # "window":Lcom/android/server/wm/WindowState;
    .local v0, "window":Lcom/android/server/wm/WindowState;
    .restart local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v4    # "backType":I
    :cond_297
    move-object/from16 v25, v0

    move-object/from16 v24, v3

    move/from16 v18, v4

    move-object/from16 v19, v7

    .line 284
    .end local v0    # "window":Lcom/android/server/wm/WindowState;
    .end local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .end local v4    # "backType":I
    .end local v7    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v18    # "backType":I
    .restart local v19    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v25    # "window":Lcom/android/server/wm/WindowState;
    :goto_29f
    const/4 v0, 0x4

    move v4, v0

    move-object/from16 v7, v19

    const/4 v3, 0x1

    .end local v18    # "backType":I
    .local v0, "backType":I
    goto/16 :goto_336

    .line 286
    .end local v19    # "prevTask":Lcom/android/server/wm/Task;
    .end local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .end local v25    # "window":Lcom/android/server/wm/WindowState;
    .local v0, "window":Lcom/android/server/wm/WindowState;
    .restart local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v4    # "backType":I
    .restart local v7    # "prevTask":Lcom/android/server/wm/Task;
    :cond_2a6
    move-object/from16 v25, v0

    move-object/from16 v24, v3

    move/from16 v18, v4

    move-object/from16 v19, v7

    .end local v0    # "window":Lcom/android/server/wm/WindowState;
    .end local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .end local v4    # "backType":I
    .end local v7    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v18    # "backType":I
    .restart local v19    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v25    # "window":Lcom/android/server/wm/WindowState;
    iget-object v0, v6, Lcom/android/server/wm/TaskFragment;->mAtmService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getLockTaskController()Lcom/android/server/wm/LockTaskController;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/android/server/wm/LockTaskController;->isTaskLocked(Lcom/android/server/wm/Task;)Z

    move-result v0

    if-eqz v0, :cond_2c1

    .line 288
    const/4 v0, 0x4

    move v4, v0

    move-object/from16 v7, v19

    const/4 v3, 0x1

    .end local v18    # "backType":I
    .local v0, "backType":I
    goto/16 :goto_336

    .line 291
    .end local v0    # "backType":I
    .restart local v18    # "backType":I
    :cond_2c1
    iget-object v0, v6, Lcom/android/server/wm/TaskFragment;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    new-instance v2, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda6;-><init>()V

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v6, v4, v3}, Lcom/android/server/wm/WindowContainer;->getTask(Ljava/util/function/Predicate;Lcom/android/server/wm/WindowContainer;ZZ)Lcom/android/server/wm/Task;

    move-result-object v0
    :try_end_2ce
    .catchall {:try_start_245 .. :try_end_2ce} :catchall_24b

    move-object v7, v0

    .line 298
    .end local v19    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v7    # "prevTask":Lcom/android/server/wm/Task;
    if-eqz v7, :cond_2db

    .line 299
    :try_start_2d1
    invoke-virtual {v7}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    goto :goto_2dc

    .line 389
    .end local v11    # "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    .end local v12    # "callbackInfo":Landroid/window/OnBackInvokedCallbackInfo;
    .end local v13    # "canAnimate":Z
    .end local v23    # "isOccluded":Z
    .end local v25    # "window":Lcom/android/server/wm/WindowState;
    :catchall_2d6
    move-exception v0

    move/from16 v4, v18

    goto/16 :goto_45a

    .line 299
    .restart local v11    # "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    .restart local v12    # "callbackInfo":Landroid/window/OnBackInvokedCallbackInfo;
    .restart local v13    # "canAnimate":Z
    .restart local v23    # "isOccluded":Z
    .restart local v25    # "window":Lcom/android/server/wm/WindowState;
    :cond_2db
    const/4 v0, 0x0

    .line 300
    .local v0, "tmpPre":Lcom/android/server/wm/ActivityRecord;
    :goto_2dc
    if-eqz v0, :cond_2e4

    .line 301
    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 302
    invoke-static {v0, v11}, Lcom/android/server/wm/BackNavigationController;->findAdjacentActivityIfExist(Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;)V

    .line 304
    :cond_2e4
    if-eqz v7, :cond_334

    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_334

    if-eqz v23, :cond_2f5

    .line 305
    invoke-static {v11}, Lcom/android/server/wm/BackNavigationController;->isAllActivitiesCanShowWhenLocked(Ljava/util/ArrayList;)Z

    move-result v2

    if-nez v2, :cond_2f5

    goto :goto_334

    .line 307
    :cond_2f5
    invoke-virtual {v7}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v2
    :try_end_2f9
    .catchall {:try_start_2d1 .. :try_end_2f9} :catchall_2d6

    if-eqz v2, :cond_30f

    .line 308
    move-object v8, v6

    .line 309
    const/4 v4, 0x1

    .line 310
    .end local v18    # "backType":I
    .restart local v4    # "backType":I
    :try_start_2fd
    invoke-virtual {v7}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 311
    .local v2, "ar":Lcom/android/server/wm/ActivityRecord;
    if-eqz v2, :cond_30b

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->hasWallpaper()Z

    move-result v14

    if-eqz v14, :cond_30b

    move v14, v3

    goto :goto_30c

    :cond_30b
    const/4 v14, 0x0

    :goto_30c
    iput-boolean v14, v1, Lcom/android/server/wm/BackNavigationController;->mShowWallpaper:Z
    :try_end_30e
    .catchall {:try_start_2fd .. :try_end_30e} :catchall_226

    .line 312
    .end local v2    # "ar":Lcom/android/server/wm/ActivityRecord;
    goto :goto_336

    .line 317
    .end local v4    # "backType":I
    .restart local v18    # "backType":I
    :cond_30f
    :try_start_30f
    invoke-virtual {v7}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    .line 318
    .local v2, "prevParent":Lcom/android/server/wm/Task;
    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v4

    .line 319
    .local v4, "currParent":Lcom/android/server/wm/Task;
    invoke-virtual {v7}, Lcom/android/server/wm/ConfigurationContainer;->inMultiWindowMode()Z

    move-result v14

    if-eqz v14, :cond_327

    if-ne v2, v4, :cond_32d

    .line 321
    :cond_327
    invoke-static {v5, v11}, Lcom/android/server/wm/BackNavigationController;->hasTranslucentActivity(Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;)Z

    move-result v14
    :try_end_32b
    .catchall {:try_start_30f .. :try_end_32b} :catchall_2d6

    if-eqz v14, :cond_330

    .line 322
    :cond_32d
    const/4 v14, 0x4

    move v4, v14

    .end local v18    # "backType":I
    .local v14, "backType":I
    goto :goto_336

    .line 324
    .end local v14    # "backType":I
    .restart local v18    # "backType":I
    :cond_330
    move-object v8, v7

    .line 325
    const/4 v14, 0x3

    move v4, v14

    .end local v18    # "backType":I
    .restart local v14    # "backType":I
    goto :goto_336

    .line 306
    .end local v2    # "prevParent":Lcom/android/server/wm/Task;
    .end local v4    # "currParent":Lcom/android/server/wm/Task;
    .end local v14    # "backType":I
    .restart local v18    # "backType":I
    :cond_334
    :goto_334
    const/4 v2, 0x4

    move v4, v2

    .line 329
    .end local v0    # "tmpPre":Lcom/android/server/wm/ActivityRecord;
    .end local v18    # "backType":I
    .local v4, "backType":I
    :goto_336
    :try_start_336
    invoke-virtual {v9, v4}, Landroid/window/BackNavigationInfo$Builder;->setType(I)Landroid/window/BackNavigationInfo$Builder;

    .line 331
    sget-object v0, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_BACK_PREVIEW_enabled:[Z

    const/4 v2, 0x0

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_391

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_35e

    const-string v0, ";"

    invoke-virtual {v11}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v14

    new-instance v15, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda7;

    invoke-direct {v15}, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {v14, v15}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/stream/Stream;->toArray()[Ljava/lang/Object;

    move-result-object v14

    invoke-static {v0, v14}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_35f

    :cond_35e
    const/4 v0, 0x0

    :goto_35f
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .local v0, "protoLogParam0":Ljava/lang/String;
    if-eqz v7, :cond_36a

    invoke-virtual {v7}, Lcom/android/server/wm/Task;->getName()Ljava/lang/String;

    move-result-object v14

    goto :goto_36b

    :cond_36a
    const/4 v14, 0x0

    :goto_36b
    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    .local v14, "protoLogParam1":Ljava/lang/String;
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    .local v15, "protoLogParam2":Ljava/lang/String;
    invoke-static {v4}, Landroid/window/BackNavigationInfo;->typeToString(I)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v17, v16

    .local v17, "protoLogParam3":Ljava/lang/String;
    sget-object v27, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v31, "Previous Destination is Activity:%s Task:%s removedContainer:%s, backType=%s"

    move-object/from16 v2, v17

    .end local v17    # "protoLogParam3":Ljava/lang/String;
    .local v2, "protoLogParam3":Ljava/lang/String;
    filled-new-array {v0, v14, v15, v2}, [Ljava/lang/Object;

    move-result-object v32

    const-wide v28, 0x755cb5c5d22e3a9dL    # 2.1554118172289596E257

    const/16 v30, 0x0

    invoke-static/range {v27 .. v32}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 340
    .end local v0    # "protoLogParam0":Ljava/lang/String;
    .end local v2    # "protoLogParam3":Ljava/lang/String;
    .end local v14    # "protoLogParam1":Ljava/lang/String;
    .end local v15    # "protoLogParam2":Ljava/lang/String;
    :cond_391
    const/4 v0, 0x3

    if-eq v4, v0, :cond_399

    const/4 v0, 0x2

    if-eq v4, v0, :cond_399

    if-nez v4, :cond_39d

    :cond_399
    if-eqz p2, :cond_39d

    move v14, v3

    goto :goto_39e

    :cond_39d
    const/4 v14, 0x0

    :goto_39e
    move v0, v14

    .line 347
    .local v0, "prepareAnimation":Z
    if-eqz v0, :cond_40d

    .line 348
    iget-object v14, v1, Lcom/android/server/wm/BackNavigationController;->mAnimationHandler:Lcom/android/server/wm/BackNavigationController$AnimationHandler;

    iget-object v2, v1, Lcom/android/server/wm/BackNavigationController;->mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    .line 349
    move v15, v4

    move-object/from16 v16, p2

    move-object/from16 v17, v2

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v5

    move-object/from16 v21, v11

    move-object/from16 v22, v8

    invoke-virtual/range {v14 .. v22}, Lcom/android/server/wm/BackNavigationController$AnimationHandler;->prepareAnimation(ILandroid/window/BackAnimationAdapter;Lcom/android/server/wm/BackNavigationController$NavigationMonitor;Lcom/android/server/wm/Task;Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Ljava/util/ArrayList;Lcom/android/server/wm/WindowContainer;)Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    move-result-object v2

    .line 358
    .local v2, "builder":Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;
    if-eqz v2, :cond_3bc

    move v14, v3

    goto :goto_3bd

    :cond_3bc
    const/4 v14, 0x0

    :goto_3bd
    iput-boolean v14, v1, Lcom/android/server/wm/BackNavigationController;->mBackAnimationInProgress:Z

    .line 359
    iget-boolean v14, v1, Lcom/android/server/wm/BackNavigationController;->mBackAnimationInProgress:Z

    if-eqz v14, :cond_40d

    .line 360
    invoke-virtual {v8}, Lcom/android/server/wm/WindowContainer;->hasCommittedReparentToAnimationLeash()Z

    move-result v14

    if-nez v14, :cond_3e0

    iget-object v14, v8, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    .line 361
    invoke-virtual {v14}, Lcom/android/server/wm/TransitionController;->inTransition()Z

    move-result v14

    if-nez v14, :cond_3e0

    iget-object v14, v1, Lcom/android/server/wm/BackNavigationController;->mWindowManagerService:Lcom/android/server/wm/WindowManagerService;

    iget-object v14, v14, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;

    .line 362
    invoke-virtual {v14}, Lcom/android/server/wm/BLASTSyncEngine;->hasPendingSyncSets()Z

    move-result v14

    if-eqz v14, :cond_3dc

    goto :goto_3e0

    .line 373
    :cond_3dc
    invoke-direct {v1, v2}, Lcom/android/server/wm/BackNavigationController;->scheduleAnimation(Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;)V

    goto :goto_40d

    .line 363
    :cond_3e0
    :goto_3e0
    sget-object v14, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_BACK_PREVIEW_enabled:[Z

    const/4 v15, 0x3

    aget-boolean v14, v14, v15

    if-eqz v14, :cond_3f7

    sget-object v15, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v19, "Pending back animation due to another animation is running"

    const-wide v16, 0x4403bbab80973f99L    # 4.550139763671087E19

    const/16 v18, 0x0

    const/16 v20, 0x0

    invoke-static/range {v15 .. v20}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->w(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 365
    :cond_3f7
    iput-object v2, v1, Lcom/android/server/wm/BackNavigationController;->mPendingAnimationBuilder:Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;

    .line 369
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v14

    sub-int/2addr v14, v3

    .local v14, "i":I
    :goto_3fe
    if-ltz v14, :cond_40c

    .line 370
    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v15, v3}, Lcom/android/server/wm/ActivityRecord;->setDeferHidingClient(Z)V

    .line 369
    add-int/lit8 v14, v14, -0x1

    goto :goto_3fe

    :cond_40c
    nop

    .line 377
    .end local v2    # "builder":Lcom/android/server/wm/BackNavigationController$AnimationHandler$ScheduleAnimationBuilder;
    .end local v14    # "i":I
    :cond_40d
    :goto_40d
    invoke-virtual {v9, v0}, Landroid/window/BackNavigationInfo$Builder;->setPrepareRemoteAnimation(Z)Landroid/window/BackNavigationInfo$Builder;

    .line 379
    if-eqz v8, :cond_422

    .line 380
    move v2, v4

    .line 381
    .local v2, "finalBackType":I
    new-instance v3, Landroid/os/RemoteCallback;

    new-instance v14, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda8;

    invoke-direct {v14, v1, v2}, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wm/BackNavigationController;I)V

    invoke-direct {v3, v14}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 383
    .local v3, "onBackNavigationDone":Landroid/os/RemoteCallback;
    invoke-virtual {v9, v3}, Landroid/window/BackNavigationInfo$Builder;->setOnBackNavigationDone(Landroid/os/RemoteCallback;)Landroid/window/BackNavigationInfo$Builder;

    .line 384
    nop

    .end local v2    # "finalBackType":I
    .end local v3    # "onBackNavigationDone":Landroid/os/RemoteCallback;
    goto :goto_427

    .line 385
    :cond_422
    iget-object v2, v1, Lcom/android/server/wm/BackNavigationController;->mNavigationMonitor:Lcom/android/server/wm/BackNavigationController$NavigationMonitor;

    invoke-virtual {v2}, Lcom/android/server/wm/BackNavigationController$NavigationMonitor;->stopMonitorForRemote()V

    .line 387
    :goto_427
    iput v4, v1, Lcom/android/server/wm/BackNavigationController;->mLastBackType:I

    .line 388
    invoke-virtual {v9}, Landroid/window/BackNavigationInfo$Builder;->build()Landroid/window/BackNavigationInfo;

    move-result-object v2

    monitor-exit v10
    :try_end_42e
    .catchall {:try_start_336 .. :try_end_42e} :catchall_226

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-object v2

    .line 219
    .end local v11    # "prevActivities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/ActivityRecord;>;"
    .end local v13    # "canAnimate":Z
    .end local v23    # "isOccluded":Z
    .end local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .end local v25    # "window":Lcom/android/server/wm/WindowState;
    .local v0, "window":Lcom/android/server/wm/WindowState;
    .local v3, "wmService":Lcom/android/server/wm/WindowManagerService;
    :cond_432
    move-object/from16 v25, v0

    move-object/from16 v24, v3

    move/from16 v18, v4

    move-object/from16 v19, v7

    .line 225
    .end local v0    # "window":Lcom/android/server/wm/WindowState;
    .end local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .end local v4    # "backType":I
    .end local v7    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v18    # "backType":I
    .restart local v19    # "prevTask":Lcom/android/server/wm/Task;
    .restart local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v25    # "window":Lcom/android/server/wm/WindowState;
    :goto_43a
    :try_start_43a
    invoke-virtual {v9, v11}, Landroid/window/BackNavigationInfo$Builder;->setType(I)Landroid/window/BackNavigationInfo$Builder;

    .line 226
    new-instance v0, Landroid/os/RemoteCallback;

    new-instance v2, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda5;

    invoke-direct {v2, v1}, Lcom/android/server/wm/BackNavigationController$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wm/BackNavigationController;)V

    invoke-direct {v0, v2}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    invoke-virtual {v9, v0}, Landroid/window/BackNavigationInfo$Builder;->setOnBackNavigationDone(Landroid/os/RemoteCallback;)Landroid/window/BackNavigationInfo$Builder;

    .line 228
    iput v11, v1, Lcom/android/server/wm/BackNavigationController;->mLastBackType:I

    .line 229
    invoke-virtual {v9}, Landroid/window/BackNavigationInfo$Builder;->build()Landroid/window/BackNavigationInfo;

    move-result-object v0

    monitor-exit v10
    :try_end_451
    .catchall {:try_start_43a .. :try_end_451} :catchall_24b

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    return-object v0

    .line 389
    .end local v12    # "callbackInfo":Landroid/window/OnBackInvokedCallbackInfo;
    .end local v18    # "backType":I
    .end local v19    # "prevTask":Lcom/android/server/wm/Task;
    .end local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .end local v25    # "window":Lcom/android/server/wm/WindowState;
    .restart local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v4    # "backType":I
    .restart local v7    # "prevTask":Lcom/android/server/wm/Task;
    :catchall_455
    move-exception v0

    move-object/from16 v24, v3

    move-object/from16 v19, v7

    .end local v3    # "wmService":Lcom/android/server/wm/WindowManagerService;
    .restart local v24    # "wmService":Lcom/android/server/wm/WindowManagerService;
    :goto_45a
    :try_start_45a
    monitor-exit v10
    :try_end_45b
    .catchall {:try_start_45a .. :try_end_45b} :catchall_226

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v0
.end method
