.class Lcom/android/server/wm/Transition$ChangeInfo;
.super Ljava/lang/Object;
.source "Transition.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/Transition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ChangeInfo"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/Transition$ChangeInfo$Flag;
    }
.end annotation


# static fields
.field private static final FLAG_ABOVE_TRANSIENT_LAUNCH:I = 0x4

.field private static final FLAG_CHANGE_CONFIG_AT_END:I = 0x40

.field private static final FLAG_CHANGE_MOVED_TO_TOP:I = 0x20

.field private static final FLAG_CHANGE_NO_ANIMATION:I = 0x8

.field private static final FLAG_CHANGE_YES_ANIMATION:I = 0x10

.field private static final FLAG_NONE:I = 0x0

.field private static final FLAG_SEAMLESS_ROTATION:I = 0x1

.field private static final FLAG_TRANSIENT_LAUNCH:I = 0x2


# instance fields
.field final mAbsoluteBounds:Landroid/graphics/Rect;

.field mCommonAncestor:Lcom/android/server/wm/WindowContainer;

.field final mContainer:Lcom/android/server/wm/WindowContainer;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field mDisplayId:I

.field mEndParent:Lcom/android/server/wm/WindowContainer;

.field mExistenceChanged:Z

.field mFlags:I

.field mKnownConfigChanges:I

.field mReadyFlags:I

.field mReadyMode:I

.field mRotation:I

.field mShowWallpaper:Z

.field mSnapshot:Landroid/view/SurfaceControl;

.field mSnapshotLuma:F

.field mStartParent:Lcom/android/server/wm/WindowContainer;

.field mVisible:Z

.field mWindowingMode:I


# direct methods
.method constructor <init>(Lcom/android/server/wm/WindowContainer;)V
    .registers 4
    .param p1, "origState"    # Lcom/android/server/wm/WindowContainer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3376
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3351
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mExistenceChanged:Z

    .line 3355
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mAbsoluteBounds:Landroid/graphics/Rect;

    .line 3357
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mRotation:I

    .line 3358
    iput v1, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mDisplayId:I

    .line 3362
    iput v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mFlags:I

    .line 3377
    iput-object p1, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    .line 3378
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mVisible:Z

    .line 3379
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v0

    iput v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mWindowingMode:I

    .line 3380
    iget-object v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mAbsoluteBounds:Landroid/graphics/Rect;

    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 3381
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->showWallpaper()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mShowWallpaper:Z

    .line 3382
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowConfiguration()Landroid/app/WindowConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getRotation()I

    move-result v0

    iput v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mRotation:I

    .line 3383
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mStartParent:Lcom/android/server/wm/WindowContainer;

    .line 3384
    invoke-static {p1}, Lcom/android/server/wm/Transition;->-$$Nest$smgetDisplayId(Lcom/android/server/wm/WindowContainer;)I

    move-result v0

    iput v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mDisplayId:I

    .line 3385
    return-void
.end method

.method constructor <init>(Lcom/android/server/wm/WindowContainer;ZZ)V
    .registers 5
    .param p1, "container"    # Lcom/android/server/wm/WindowContainer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "visible"    # Z
    .param p3, "existChange"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 3389
    invoke-direct {p0, p1}, Lcom/android/server/wm/Transition$ChangeInfo;-><init>(Lcom/android/server/wm/WindowContainer;)V

    .line 3390
    iput-boolean p2, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mVisible:Z

    .line 3391
    iput-boolean p3, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mExistenceChanged:Z

    .line 3392
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mShowWallpaper:Z

    .line 3393
    return-void
.end method

.method private isWindowFillingTask(Lcom/android/server/wm/WindowContainer;Lcom/android/server/wm/Task;)Z
    .registers 12
    .param p1, "wc"    # Lcom/android/server/wm/WindowContainer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "parentTask"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3540
    invoke-virtual {p2}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 3541
    .local v0, "taskBounds":Landroid/graphics/Rect;
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 3542
    .local v1, "taskWidth":I
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 3543
    .local v2, "taskHeight":I
    iget-object v3, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mAbsoluteBounds:Landroid/graphics/Rect;

    .line 3544
    .local v3, "startBounds":Landroid/graphics/Rect;
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    .line 3546
    .local v4, "endBounds":Landroid/graphics/Rect;
    iget-boolean v5, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mVisible:Z

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_27

    .line 3547
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v5

    if-ne v1, v5, :cond_25

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v5

    if-ne v2, v5, :cond_25

    goto :goto_27

    :cond_25
    move v5, v7

    goto :goto_28

    :cond_27
    :goto_27
    move v5, v6

    :goto_28
    nop

    .line 3548
    .local v5, "isInvisibleOrFillingTaskBeforeTransition":Z
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v8

    if-eqz v8, :cond_3e

    .line 3549
    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v8

    if-ne v1, v8, :cond_3c

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v8

    if-ne v2, v8, :cond_3c

    goto :goto_3e

    :cond_3c
    move v8, v7

    goto :goto_3f

    :cond_3e
    :goto_3e
    move v8, v6

    :goto_3f
    nop

    .line 3550
    .local v8, "isInVisibleOrFillingTaskAfterTransition":Z
    if-eqz v5, :cond_45

    if-eqz v8, :cond_45

    goto :goto_46

    :cond_45
    move v6, v7

    :goto_46
    return v6
.end method


# virtual methods
.method getChangeFlags(Lcom/android/server/wm/WindowContainer;)I
    .registers 11
    .param p1, "wc"    # Lcom/android/server/wm/WindowContainer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3439
    const/4 v0, 0x0

    .line 3440
    .local v0, "flags":I
    iget-boolean v1, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mShowWallpaper:Z

    if-nez v1, :cond_b

    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->showWallpaper()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 3441
    :cond_b
    or-int/lit8 v0, v0, 0x1

    .line 3443
    :cond_d
    invoke-static {p1}, Lcom/android/server/wm/Transition;->-$$Nest$smisTranslucent(Lcom/android/server/wm/WindowContainer;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 3444
    or-int/lit8 v0, v0, 0x4

    .line 3446
    :cond_15
    iget-object v1, p1, Lcom/android/server/wm/WindowContainer;->mWmService:Lcom/android/server/wm/WindowManagerService;

    iget-object v1, v1, Lcom/android/server/wm/WindowManagerService;->mAtmService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mBackNavigationController:Lcom/android/server/wm/BackNavigationController;

    invoke-virtual {v1, p1}, Lcom/android/server/wm/BackNavigationController;->isMonitorTransitionTarget(Lcom/android/server/wm/WindowContainer;)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 3447
    const/high16 v1, 0x20000

    or-int/2addr v0, v1

    .line 3449
    :cond_24
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v1

    .line 3450
    .local v1, "task":Lcom/android/server/wm/Task;
    if-eqz v1, :cond_5c

    .line 3451
    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 3452
    .local v2, "topActivity":Lcom/android/server/wm/ActivityRecord;
    if-eqz v2, :cond_56

    .line 3453
    iget-object v3, v2, Lcom/android/server/wm/ActivityRecord;->mStartingData:Lcom/android/server/wm/StartingData;

    nop

    if-eqz v3, :cond_3f

    iget-object v3, v2, Lcom/android/server/wm/ActivityRecord;->mStartingData:Lcom/android/server/wm/StartingData;

    .line 3454
    invoke-virtual {v3}, Lcom/android/server/wm/StartingData;->hasImeSurface()Z

    move-result v3

    if-eqz v3, :cond_3f

    .line 3455
    or-int/lit16 v0, v0, 0x800

    .line 3457
    :cond_3f
    iget-boolean v3, v2, Lcom/android/server/wm/WindowContainer;->mLaunchTaskBehind:Z

    if-eqz v3, :cond_4d

    .line 3458
    const-string v3, "Transition"

    const-string v4, "Unexpected launch-task-behind operation in shell transition"

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3459
    const/high16 v3, 0x80000

    or-int/2addr v0, v3

    .line 3461
    :cond_4d
    iget v3, v2, Lcom/android/server/wm/ActivityRecord;->mTransitionChangeFlags:I

    const v4, 0x48000

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_56

    .line 3463
    or-int/2addr v0, v4

    .line 3466
    :cond_56
    iget-object v3, v1, Lcom/android/server/wm/Task;->voiceSession:Landroid/service/voice/IVoiceInteractionSession;

    if-eqz v3, :cond_5c

    .line 3467
    or-int/lit8 v0, v0, 0x10

    .line 3470
    .end local v2    # "topActivity":Lcom/android/server/wm/ActivityRecord;
    :cond_5c
    const/4 v2, 0x0

    .line 3471
    .local v2, "parentTask":Lcom/android/server/wm/Task;
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v3

    .line 3472
    .local v3, "record":Lcom/android/server/wm/ActivityRecord;
    const/high16 v4, 0x400000

    if-eqz v3, :cond_79

    .line 3473
    invoke-virtual {v3}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    .line 3474
    iget-boolean v5, v3, Lcom/android/server/wm/ActivityRecord;->mVoiceInteraction:Z

    if-eqz v5, :cond_6f

    .line 3475
    or-int/lit8 v0, v0, 0x10

    .line 3477
    :cond_6f
    iget v5, v3, Lcom/android/server/wm/ActivityRecord;->mTransitionChangeFlags:I

    or-int/2addr v0, v5

    .line 3478
    invoke-virtual {v3}, Lcom/android/server/wm/ActivityRecord;->isConfigurationDispatchPaused()Z

    move-result v5

    if-eqz v5, :cond_79

    .line 3479
    or-int/2addr v0, v4

    .line 3482
    :cond_79
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v5

    .line 3483
    .local v5, "taskFragment":Lcom/android/server/wm/TaskFragment;
    if-eqz v5, :cond_85

    if-nez v1, :cond_85

    .line 3484
    invoke-virtual {v5}, Lcom/android/server/wm/TaskFragment;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    .line 3486
    :cond_85
    if-eqz v2, :cond_c7

    .line 3487
    new-instance v6, Lcom/android/server/wm/ActivityRecord$$ExternalSyntheticLambda5;

    invoke-direct {v6}, Lcom/android/server/wm/ActivityRecord$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {v2, v6}, Lcom/android/server/wm/TaskFragment;->forAllLeafTaskFragments(Ljava/util/function/Predicate;)Z

    move-result v6

    if-eqz v6, :cond_94

    .line 3489
    or-int/lit16 v0, v0, 0x200

    .line 3491
    :cond_94
    invoke-virtual {v2}, Lcom/android/server/wm/Task;->topActivityContainsStartingWindow()Lcom/android/server/wm/ActivityRecord;

    move-result-object v6

    .line 3492
    .local v6, "starting":Lcom/android/server/wm/ActivityRecord;
    if-eqz v6, :cond_be

    .line 3493
    if-eq v6, v3, :cond_a6

    iget-object v7, v6, Lcom/android/server/wm/ActivityRecord;->mStartingData:Lcom/android/server/wm/StartingData;

    if-eqz v7, :cond_a7

    iget-object v7, v6, Lcom/android/server/wm/ActivityRecord;->mStartingData:Lcom/android/server/wm/StartingData;

    iget-object v7, v7, Lcom/android/server/wm/StartingData;->mAssociatedTask:Lcom/android/server/wm/Task;

    if-eqz v7, :cond_a7

    :cond_a6
    goto :goto_bc

    .line 3496
    :cond_a7
    nop

    nop

    if-eqz v3, :cond_be

    iget-object v7, v2, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v7

    iget-object v8, v2, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    .line 3497
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v8

    if-ge v7, v8, :cond_be

    .line 3498
    or-int/lit16 v0, v0, 0x4000

    goto :goto_be

    .line 3495
    :goto_bc
    or-int/lit16 v0, v0, 0x4000

    .line 3501
    :cond_be
    :goto_be
    invoke-direct {p0, p1, v2}, Lcom/android/server/wm/Transition$ChangeInfo;->isWindowFillingTask(Lcom/android/server/wm/WindowContainer;Lcom/android/server/wm/Task;)Z

    move-result v7

    if-eqz v7, :cond_c6

    .line 3503
    or-int/lit16 v0, v0, 0x400

    .line 3505
    .end local v6    # "starting":Lcom/android/server/wm/ActivityRecord;
    :cond_c6
    goto :goto_f9

    .line 3506
    :cond_c7
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v6

    .line 3507
    .local v6, "dc":Lcom/android/server/wm/DisplayContent;
    if-eqz v6, :cond_d8

    .line 3508
    or-int/lit8 v0, v0, 0x20

    .line 3509
    invoke-virtual {v6}, Lcom/android/server/wm/DisplayContent;->hasAlertWindowSurfaces()Z

    move-result v7

    if-eqz v7, :cond_f9

    .line 3510
    or-int/lit16 v0, v0, 0x80

    goto :goto_f9

    .line 3512
    :cond_d8
    invoke-static {p1}, Lcom/android/server/wm/Transition;->-$$Nest$smisWallpaper(Lcom/android/server/wm/WindowContainer;)Z

    move-result v7

    if-eqz v7, :cond_e1

    .line 3513
    or-int/lit8 v0, v0, 0x2

    goto :goto_f9

    .line 3514
    :cond_e1
    invoke-static {p1}, Lcom/android/server/wm/Transition;->-$$Nest$smisInputMethod(Lcom/android/server/wm/WindowContainer;)Z

    move-result v7

    if-eqz v7, :cond_ea

    .line 3515
    or-int/lit16 v0, v0, 0x100

    goto :goto_f9

    .line 3518
    :cond_ea
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getWindowType()I

    move-result v7

    .line 3519
    .local v7, "type":I
    const/16 v8, 0x7d0

    if-lt v7, v8, :cond_f9

    const/16 v8, 0xbb7

    if-gt v7, v8, :cond_f9

    .line 3521
    const/high16 v8, 0x10000

    or-int/2addr v0, v8

    .line 3525
    .end local v6    # "dc":Lcom/android/server/wm/DisplayContent;
    .end local v7    # "type":I
    :cond_f9
    :goto_f9
    iget v6, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mFlags:I

    and-int/lit8 v6, v6, 0x8

    if-eqz v6, :cond_108

    iget v6, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mFlags:I

    and-int/lit8 v6, v6, 0x10

    if-nez v6, :cond_108

    .line 3527
    const/high16 v6, 0x40000

    or-int/2addr v0, v6

    .line 3529
    :cond_108
    iget v6, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mFlags:I

    and-int/lit8 v6, v6, 0x20

    if-eqz v6, :cond_111

    .line 3530
    const/high16 v6, 0x100000

    or-int/2addr v0, v6

    .line 3532
    :cond_111
    iget v6, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mFlags:I

    and-int/lit8 v6, v6, 0x40

    if-eqz v6, :cond_118

    .line 3533
    or-int/2addr v0, v4

    .line 3535
    :cond_118
    return v0
.end method

.method getTransitMode(Lcom/android/server/wm/WindowContainer;)I
    .registers 6
    .param p1, "wc"    # Lcom/android/server/wm/WindowContainer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3423
    iget v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mFlags:I

    const/4 v1, 0x4

    and-int/2addr v0, v1

    const/4 v2, 0x2

    if-eqz v0, :cond_d

    .line 3424
    iget-boolean v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mExistenceChanged:Z

    if-eqz v0, :cond_c

    move v1, v2

    :cond_c
    return v1

    .line 3426
    :cond_d
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v0

    .line 3427
    .local v0, "nowVisible":Z
    iget-boolean v3, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mVisible:Z

    if-ne v0, v3, :cond_17

    .line 3428
    const/4 v1, 0x6

    return v1

    .line 3430
    :cond_17
    iget-boolean v3, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mExistenceChanged:Z

    if-eqz v3, :cond_1f

    .line 3431
    if-eqz v0, :cond_1e

    const/4 v2, 0x1

    :cond_1e
    return v2

    .line 3433
    :cond_1f
    if-eqz v0, :cond_22

    const/4 v1, 0x3

    :cond_22
    return v1
.end method

.method hasChanged()Z
    .registers 6

    .line 3402
    iget v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mFlags:I

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    if-nez v0, :cond_d

    iget v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mFlags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_e

    :cond_d
    goto :goto_68

    .line 3408
    :cond_e
    iget-object v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v0

    .line 3409
    .local v0, "currVisible":Z
    iget-boolean v2, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mVisible:Z

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1e

    iget-boolean v2, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mVisible:Z

    if-nez v2, :cond_1e

    return v3

    .line 3410
    :cond_1e
    iget-boolean v2, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mVisible:Z

    if-ne v0, v2, :cond_66

    iget v2, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mKnownConfigChanges:I

    if-nez v2, :cond_66

    iget v2, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mWindowingMode:I

    nop

    if-eqz v2, :cond_35

    iget-object v2, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    .line 3414
    invoke-virtual {v2}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v2

    iget v4, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mWindowingMode:I

    if-ne v2, v4, :cond_66

    :cond_35
    iget-object v2, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    .line 3415
    invoke-virtual {v2}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget-object v4, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mAbsoluteBounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v4}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v2

    nop

    if-eqz v2, :cond_66

    iget v2, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mRotation:I

    iget-object v4, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    .line 3416
    invoke-virtual {v4}, Lcom/android/server/wm/ConfigurationContainer;->getWindowConfiguration()Landroid/app/WindowConfiguration;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/WindowConfiguration;->getRotation()I

    move-result v4

    nop

    if-ne v2, v4, :cond_66

    iget v2, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mDisplayId:I

    iget-object v4, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    .line 3417
    invoke-static {v4}, Lcom/android/server/wm/Transition;->-$$Nest$smgetDisplayId(Lcom/android/server/wm/WindowContainer;)I

    move-result v4

    if-ne v2, v4, :cond_63

    iget v2, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mFlags:I

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_64

    :cond_63
    goto :goto_66

    :cond_64
    move v1, v3

    goto :goto_67

    :cond_66
    :goto_66
    nop

    .line 3410
    :goto_67
    return v1

    .line 3404
    .end local v0    # "currVisible":Z
    :goto_68
    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 3397
    iget-object v0, p0, Lcom/android/server/wm/Transition$ChangeInfo;->mContainer:Lcom/android/server/wm/WindowContainer;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
