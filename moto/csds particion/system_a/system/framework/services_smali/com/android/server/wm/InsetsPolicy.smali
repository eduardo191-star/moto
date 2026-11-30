.class Lcom/android/server/wm/InsetsPolicy;
.super Ljava/lang/Object;
.source "InsetsPolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/InsetsPolicy$BarWindow;,
        Lcom/android/server/wm/InsetsPolicy$ControlTarget;,
        Lcom/android/server/wm/InsetsPolicy$Host;
    }
.end annotation


# static fields
.field public static final CONTROLLABLE_TYPES:I


# instance fields
.field private final mDisplayContent:Lcom/android/server/wm/DisplayContent;

.field private mFakeNavControlTarget:Lcom/android/server/wm/InsetsControlTarget;

.field private mFakeStatusControlTarget:Lcom/android/server/wm/InsetsControlTarget;

.field private mFocusedWin:Lcom/android/server/wm/WindowState;

.field private mForcedShowingTypes:I

.field private final mHideNavBarForKeyboard:Z

.field private final mNavBar:Lcom/android/server/wm/InsetsPolicy$BarWindow;

.field private final mPermanentControlTarget:Lcom/android/server/wm/InsetsControlTarget;

.field private final mPolicy:Lcom/android/server/wm/DisplayPolicy;

.field private mShowingTransientTypes:I

.field private final mStateController:Lcom/android/server/wm/InsetsStateController;

.field private final mStatusBar:Lcom/android/server/wm/InsetsPolicy$BarWindow;

.field private final mTransientControlTarget:Lcom/android/server/wm/InsetsControlTarget;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDisplayContent(Lcom/android/server/wm/InsetsPolicy;)Lcom/android/server/wm/DisplayContent;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPolicy(Lcom/android/server/wm/InsetsPolicy;)Lcom/android/server/wm/DisplayPolicy;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 64
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    .line 65
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    or-int/2addr v0, v1

    .line 66
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    or-int/2addr v0, v1

    sput v0, Lcom/android/server/wm/InsetsPolicy;->CONTROLLABLE_TYPES:I

    .line 64
    return-void
.end method

.method constructor <init>(Lcom/android/server/wm/InsetsStateController;Lcom/android/server/wm/DisplayContent;)V
    .registers 6
    .param p1, "stateController"    # Lcom/android/server/wm/InsetsStateController;
    .param p2, "displayContent"    # Lcom/android/server/wm/DisplayContent;

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    new-instance v0, Lcom/android/server/wm/InsetsPolicy$BarWindow;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/android/server/wm/InsetsPolicy$BarWindow;-><init>(Lcom/android/server/wm/InsetsPolicy;I)V

    iput-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mStatusBar:Lcom/android/server/wm/InsetsPolicy$BarWindow;

    .line 92
    new-instance v0, Lcom/android/server/wm/InsetsPolicy$BarWindow;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/android/server/wm/InsetsPolicy$BarWindow;-><init>(Lcom/android/server/wm/InsetsPolicy;I)V

    iput-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mNavBar:Lcom/android/server/wm/InsetsPolicy$BarWindow;

    .line 99
    iput-object p1, p0, Lcom/android/server/wm/InsetsPolicy;->mStateController:Lcom/android/server/wm/InsetsStateController;

    .line 100
    iput-object p2, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 101
    invoke-virtual {p2}, Lcom/android/server/wm/DisplayContent;->getDisplayPolicy()Lcom/android/server/wm/DisplayPolicy;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    .line 102
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v0}, Lcom/android/server/wm/DisplayPolicy;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 103
    .local v0, "r":Landroid/content/res/Resources;
    const v1, 0x11101ab

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wm/InsetsPolicy;->mHideNavBarForKeyboard:Z

    .line 104
    new-instance v1, Lcom/android/server/wm/InsetsPolicy$ControlTarget;

    const-string v2, "TransientControlTarget"

    invoke-direct {v1, p2, v2}, Lcom/android/server/wm/InsetsPolicy$ControlTarget;-><init>(Lcom/android/server/wm/DisplayContent;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mTransientControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    .line 105
    new-instance v1, Lcom/android/server/wm/InsetsPolicy$ControlTarget;

    const-string v2, "PermanentControlTarget"

    invoke-direct {v1, p2, v2}, Lcom/android/server/wm/InsetsPolicy$ControlTarget;-><init>(Lcom/android/server/wm/DisplayContent;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPermanentControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    .line 106
    return-void
.end method

.method private abortTransient()V
    .registers 4

    .line 476
    iget v0, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    if-nez v0, :cond_5

    .line 477
    return-void

    .line 479
    :cond_5
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v0}, Lcom/android/server/wm/DisplayPolicy;->getStatusBarManagerInternal()Lcom/android/server/statusbar/StatusBarManagerInternal;

    move-result-object v0

    .line 480
    .local v0, "statusBarManager":Lcom/android/server/statusbar/StatusBarManagerInternal;
    if-eqz v0, :cond_18

    .line 481
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v1}, Lcom/android/server/wm/DisplayContent;->getDisplayId()I

    move-result v1

    iget v2, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    invoke-interface {v0, v1, v2}, Lcom/android/server/statusbar/StatusBarManagerInternal;->abortTransient(II)V

    .line 483
    :cond_18
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    .line 484
    iget-object v2, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v2}, Lcom/android/server/wm/DisplayContent;->setLayoutNeeded()V

    .line 485
    iget-object v2, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v2, v2, Lcom/android/server/wm/WindowContainer;->mWmService:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v2}, Lcom/android/server/wm/WindowManagerService;->requestTraversal()V

    .line 487
    iget-object v2, p0, Lcom/android/server/wm/InsetsPolicy;->mFocusedWin:Lcom/android/server/wm/WindowState;

    invoke-direct {p0, v2, v1, v1}, Lcom/android/server/wm/InsetsPolicy;->dispatchTransientSystemBarsVisibilityChanged(Lcom/android/server/wm/WindowState;ZZ)V

    .line 491
    return-void
.end method

.method private adjustInsetsForRoundedCorners(Lcom/android/server/wm/WindowToken;Landroid/view/InsetsState;Z)Landroid/view/InsetsState;
    .registers 8
    .param p1, "token"    # Lcom/android/server/wm/WindowToken;
    .param p2, "originalState"    # Landroid/view/InsetsState;
    .param p3, "copyState"    # Z

    .line 420
    if-eqz p1, :cond_37

    .line 421
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 422
    .local v0, "activityRecord":Lcom/android/server/wm/ActivityRecord;
    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    .line 423
    .local v1, "task":Lcom/android/server/wm/Task;
    :goto_e
    if-eqz v1, :cond_37

    invoke-virtual {v1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowConfiguration()Landroid/app/WindowConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->tasksAreFloating()Z

    move-result v2

    if-nez v2, :cond_37

    .line 425
    if-eqz p3, :cond_22

    new-instance v2, Landroid/view/InsetsState;

    invoke-direct {v2, p2}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;)V

    goto :goto_23

    .line 426
    :cond_22
    move-object v2, p2

    :goto_23
    nop

    .line 427
    .local v2, "state":Landroid/view/InsetsState;
    invoke-virtual {p1}, Lcom/android/server/wm/WindowToken;->isFixedRotationTransforming()Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 428
    invoke-virtual {p1}, Lcom/android/server/wm/WindowToken;->getFixedRotationTransformDisplayBounds()Landroid/graphics/Rect;

    move-result-object v3

    goto :goto_33

    .line 429
    :cond_2f
    invoke-virtual {v1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 427
    :goto_33
    invoke-virtual {v2, v3}, Landroid/view/InsetsState;->setRoundedCornerFrame(Landroid/graphics/Rect;)V

    .line 430
    return-object v2

    .line 433
    .end local v0    # "activityRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v1    # "task":Lcom/android/server/wm/Task;
    .end local v2    # "state":Landroid/view/InsetsState;
    :cond_37
    return-object p2
.end method

.method private static adjustVisibilityForFakeControllingSource(Landroid/view/InsetsState;ILandroid/view/InsetsSource;Lcom/android/server/wm/InsetsControlTarget;)Landroid/view/InsetsState;
    .registers 7
    .param p0, "originalState"    # Landroid/view/InsetsState;
    .param p1, "type"    # I
    .param p2, "source"    # Landroid/view/InsetsSource;
    .param p3, "target"    # Lcom/android/server/wm/InsetsControlTarget;

    .line 349
    invoke-virtual {p2}, Landroid/view/InsetsSource;->getType()I

    move-result v0

    if-ne v0, p1, :cond_8

    if-nez p3, :cond_9

    :cond_8
    goto :goto_25

    .line 352
    :cond_9
    invoke-interface {p3, p1}, Lcom/android/server/wm/InsetsControlTarget;->isRequestedVisible(I)Z

    move-result v0

    .line 353
    .local v0, "isRequestedVisible":Z
    invoke-virtual {p2}, Landroid/view/InsetsSource;->isVisible()Z

    move-result v1

    if-ne v1, v0, :cond_14

    .line 354
    return-object p0

    .line 357
    :cond_14
    new-instance v1, Landroid/view/InsetsState;

    invoke-direct {v1, p0}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;)V

    .line 360
    .local v1, "state":Landroid/view/InsetsState;
    new-instance v2, Landroid/view/InsetsSource;

    invoke-direct {v2, p2}, Landroid/view/InsetsSource;-><init>(Landroid/view/InsetsSource;)V

    .line 361
    .local v2, "outSource":Landroid/view/InsetsSource;
    invoke-virtual {v2, v0}, Landroid/view/InsetsSource;->setVisible(Z)Landroid/view/InsetsSource;

    .line 362
    invoke-virtual {v1, v2}, Landroid/view/InsetsState;->addSource(Landroid/view/InsetsSource;)V

    .line 363
    return-object v1

    .line 350
    .end local v0    # "isRequestedVisible":Z
    .end local v1    # "state":Landroid/view/InsetsState;
    .end local v2    # "outSource":Landroid/view/InsetsSource;
    :goto_25
    return-object p0
.end method

.method private adjustVisibilityForFakeControllingSources(Landroid/view/InsetsState;)Landroid/view/InsetsState;
    .registers 7
    .param p1, "originalState"    # Landroid/view/InsetsState;

    .line 333
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mFakeStatusControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mFakeNavControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    if-nez v0, :cond_9

    .line 334
    return-object p1

    .line 336
    :cond_9
    move-object v0, p1

    .line 337
    .local v0, "state":Landroid/view/InsetsState;
    invoke-virtual {v0}, Landroid/view/InsetsState;->sourceSize()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_10
    if-ltz v1, :cond_2d

    .line 338
    invoke-virtual {v0, v1}, Landroid/view/InsetsState;->sourceAt(I)Landroid/view/InsetsSource;

    move-result-object v2

    .line 339
    .local v2, "source":Landroid/view/InsetsSource;
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v3

    iget-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mFakeStatusControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    invoke-static {v0, v3, v2, v4}, Lcom/android/server/wm/InsetsPolicy;->adjustVisibilityForFakeControllingSource(Landroid/view/InsetsState;ILandroid/view/InsetsSource;Lcom/android/server/wm/InsetsControlTarget;)Landroid/view/InsetsState;

    move-result-object v0

    .line 341
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v3

    iget-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mFakeNavControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    invoke-static {v0, v3, v2, v4}, Lcom/android/server/wm/InsetsPolicy;->adjustVisibilityForFakeControllingSource(Landroid/view/InsetsState;ILandroid/view/InsetsSource;Lcom/android/server/wm/InsetsControlTarget;)Landroid/view/InsetsState;

    move-result-object v0

    .line 337
    .end local v2    # "source":Landroid/view/InsetsSource;
    add-int/lit8 v1, v1, -0x1

    goto :goto_10

    :cond_2d
    nop

    .line 344
    .end local v1    # "i":I
    return-object v0
.end method

.method private adjustVisibilityForIme(Lcom/android/server/wm/WindowState;Landroid/view/InsetsState;Z)Landroid/view/InsetsState;
    .registers 10
    .param p1, "w"    # Lcom/android/server/wm/WindowState;
    .param p2, "originalState"    # Landroid/view/InsetsState;
    .param p3, "copyState"    # Z

    .line 368
    iget-boolean v0, p1, Lcom/android/server/wm/WindowState;->mIsImWindow:Z

    if-eqz v0, :cond_41

    .line 369
    move-object v0, p2

    .line 372
    .local v0, "state":Landroid/view/InsetsState;
    iget-boolean v1, p0, Lcom/android/server/wm/InsetsPolicy;->mHideNavBarForKeyboard:Z

    xor-int/lit8 v1, v1, 0x1

    .line 373
    .local v1, "navVisible":Z
    invoke-virtual {p2}, Landroid/view/InsetsState;->sourceSize()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_f
    if-ltz v2, :cond_3f

    .line 374
    invoke-virtual {p2, v2}, Landroid/view/InsetsState;->sourceAt(I)Landroid/view/InsetsSource;

    move-result-object v3

    .line 375
    .local v3, "source":Landroid/view/InsetsSource;
    invoke-virtual {v3}, Landroid/view/InsetsSource;->getType()I

    move-result v4

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v5

    nop

    if-ne v4, v5, :cond_3c

    invoke-virtual {v3}, Landroid/view/InsetsSource;->isVisible()Z

    move-result v4

    if-ne v4, v1, :cond_27

    .line 376
    goto :goto_3c

    .line 378
    :cond_27
    if-ne v0, p2, :cond_31

    if-eqz p3, :cond_31

    .line 379
    new-instance v4, Landroid/view/InsetsState;

    invoke-direct {v4, p2}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;)V

    move-object v0, v4

    .line 381
    :cond_31
    new-instance v4, Landroid/view/InsetsSource;

    invoke-direct {v4, v3}, Landroid/view/InsetsSource;-><init>(Landroid/view/InsetsSource;)V

    .line 382
    .local v4, "navSource":Landroid/view/InsetsSource;
    invoke-virtual {v4, v1}, Landroid/view/InsetsSource;->setVisible(Z)Landroid/view/InsetsSource;

    .line 383
    invoke-virtual {v0, v4}, Landroid/view/InsetsState;->addSource(Landroid/view/InsetsSource;)V

    .line 373
    .end local v3    # "source":Landroid/view/InsetsSource;
    .end local v4    # "navSource":Landroid/view/InsetsSource;
    :cond_3c
    :goto_3c
    add-int/lit8 v2, v2, -0x1

    goto :goto_f

    :cond_3f
    nop

    .line 385
    .end local v2    # "i":I
    return-object v0

    .line 386
    .end local v0    # "state":Landroid/view/InsetsState;
    .end local v1    # "navVisible":Z
    :cond_41
    iget-object v0, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_73

    iget-object v0, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-boolean v0, v0, Lcom/android/server/wm/ActivityRecord;->mImeInsetsFrozenUntilStartInput:Z

    if-eqz v0, :cond_73

    .line 390
    sget v0, Landroid/view/InsetsSource;->ID_IME:I

    invoke-virtual {p2, v0}, Landroid/view/InsetsState;->peekSource(I)Landroid/view/InsetsSource;

    move-result-object v0

    .line 392
    .local v0, "originalImeSource":Landroid/view/InsetsSource;
    if-eqz v0, :cond_71

    .line 393
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/server/wm/WindowState;->isRequestedVisible(I)Z

    move-result v1

    .line 394
    .local v1, "imeVisibility":Z
    if-eqz p3, :cond_63

    .line 395
    new-instance v2, Landroid/view/InsetsState;

    invoke-direct {v2, p2}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;)V

    goto :goto_64

    .line 396
    :cond_63
    move-object v2, p2

    :goto_64
    nop

    .line 397
    .local v2, "state":Landroid/view/InsetsState;
    new-instance v3, Landroid/view/InsetsSource;

    invoke-direct {v3, v0}, Landroid/view/InsetsSource;-><init>(Landroid/view/InsetsSource;)V

    .line 398
    .local v3, "imeSource":Landroid/view/InsetsSource;
    invoke-virtual {v3, v1}, Landroid/view/InsetsSource;->setVisible(Z)Landroid/view/InsetsSource;

    .line 399
    invoke-virtual {v2, v3}, Landroid/view/InsetsState;->addSource(Landroid/view/InsetsSource;)V

    .line 400
    return-object v2

    .line 392
    .end local v1    # "imeVisibility":Z
    .end local v2    # "state":Landroid/view/InsetsState;
    .end local v3    # "imeSource":Landroid/view/InsetsSource;
    :cond_71
    nop

    .line 402
    .end local v0    # "originalImeSource":Landroid/view/InsetsSource;
    :cond_72
    goto :goto_9c

    :cond_73
    iget-boolean v0, p1, Lcom/android/server/wm/WindowState;->mImeInsetsConsumed:Z

    if-eqz v0, :cond_72

    .line 404
    sget v0, Landroid/view/InsetsSource;->ID_IME:I

    invoke-virtual {p2, v0}, Landroid/view/InsetsState;->peekSource(I)Landroid/view/InsetsSource;

    move-result-object v0

    .line 405
    .restart local v0    # "originalImeSource":Landroid/view/InsetsSource;
    if-eqz v0, :cond_9c

    invoke-virtual {v0}, Landroid/view/InsetsSource;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_9c

    .line 406
    if-eqz p3, :cond_8d

    .line 407
    new-instance v1, Landroid/view/InsetsState;

    invoke-direct {v1, p2}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;)V

    goto :goto_8e

    .line 408
    :cond_8d
    move-object v1, p2

    :goto_8e
    nop

    .line 409
    .local v1, "state":Landroid/view/InsetsState;
    new-instance v2, Landroid/view/InsetsSource;

    invoke-direct {v2, v0}, Landroid/view/InsetsSource;-><init>(Landroid/view/InsetsSource;)V

    .line 410
    .local v2, "imeSource":Landroid/view/InsetsSource;
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/InsetsSource;->setVisible(Z)Landroid/view/InsetsSource;

    .line 411
    invoke-virtual {v1, v2}, Landroid/view/InsetsState;->addSource(Landroid/view/InsetsSource;)V

    .line 412
    return-object v1

    .line 415
    .end local v0    # "originalImeSource":Landroid/view/InsetsSource;
    .end local v1    # "state":Landroid/view/InsetsState;
    .end local v2    # "imeSource":Landroid/view/InsetsSource;
    :cond_9c
    :goto_9c
    return-object p2
.end method

.method private static canBeTopFullscreenOpaqueWindow(Lcom/android/server/wm/WindowState;)Z
    .registers 5
    .param p0, "win"    # Lcom/android/server/wm/WindowState;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 534
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_14

    iget-object v2, p0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    if-lt v2, v1, :cond_14

    iget-object v2, p0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v3, 0x63

    if-gt v2, v3, :cond_14

    move v2, v1

    goto :goto_15

    :cond_14
    move v2, v0

    .line 537
    .local v2, "nonAttachedAppWindow":Z
    :goto_15
    if-eqz v2, :cond_2d

    iget-object v3, p0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v3}, Landroid/view/WindowManager$LayoutParams;->isFullscreen()Z

    move-result v3

    if-eqz v3, :cond_2d

    invoke-virtual {p0}, Lcom/android/server/wm/WindowState;->isFullyTransparent()Z

    move-result v3

    if-nez v3, :cond_2d

    .line 538
    invoke-virtual {p0}, Lcom/android/server/wm/ConfigurationContainer;->inMultiWindowMode()Z

    move-result v3

    if-nez v3, :cond_2d

    move v0, v1

    goto :goto_2e

    :cond_2d
    nop

    .line 537
    :goto_2e
    return v0
.end method

.method private checkAbortTransient(Lcom/android/server/wm/InsetsControlTarget;)V
    .registers 7
    .param p1, "caller"    # Lcom/android/server/wm/InsetsControlTarget;

    .line 451
    iget v0, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    if-nez v0, :cond_5

    .line 452
    return-void

    .line 454
    :cond_5
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mStateController:Lcom/android/server/wm/InsetsStateController;

    invoke-virtual {v0}, Lcom/android/server/wm/InsetsStateController;->getImeSourceProvider()Lcom/android/server/wm/ImeInsetsSourceProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/InsetsSourceProvider;->isClientVisible()Z

    move-result v0

    .line 455
    .local v0, "isImeVisible":Z
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mStateController:Lcom/android/server/wm/InsetsStateController;

    .line 456
    invoke-virtual {v1, p1}, Lcom/android/server/wm/InsetsStateController;->getFakeControllingTypes(Lcom/android/server/wm/InsetsControlTarget;)I

    move-result v1

    .line 457
    .local v1, "fakeControllingTypes":I
    nop

    .line 458
    invoke-interface {p1}, Lcom/android/server/wm/InsetsControlTarget;->getRequestedVisibleTypes()I

    move-result v2

    and-int/2addr v2, v1

    .line 459
    if-eqz v0, :cond_22

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v3

    goto :goto_23

    :cond_22
    const/4 v3, 0x0

    :goto_23
    or-int/2addr v2, v3

    .line 460
    .local v2, "abortTypes":I
    iget v3, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    not-int v4, v2

    and-int/2addr v3, v4

    iput v3, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    .line 461
    if-eqz v2, :cond_49

    .line 462
    iget-object v3, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v3}, Lcom/android/server/wm/DisplayContent;->setLayoutNeeded()V

    .line 463
    iget-object v3, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v3, v3, Lcom/android/server/wm/WindowContainer;->mWmService:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/WindowManagerService;->requestTraversal()V

    .line 464
    iget-object v3, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v3}, Lcom/android/server/wm/DisplayPolicy;->getStatusBarManagerInternal()Lcom/android/server/statusbar/StatusBarManagerInternal;

    move-result-object v3

    .line 465
    .local v3, "statusBarManager":Lcom/android/server/statusbar/StatusBarManagerInternal;
    if-eqz v3, :cond_49

    .line 466
    iget-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v4}, Lcom/android/server/wm/DisplayContent;->getDisplayId()I

    move-result v4

    invoke-interface {v3, v4, v2}, Lcom/android/server/statusbar/StatusBarManagerInternal;->abortTransient(II)V

    .line 469
    .end local v3    # "statusBarManager":Lcom/android/server/statusbar/StatusBarManagerInternal;
    :cond_49
    return-void
.end method

.method private dispatchTransientSystemBarsVisibilityChanged(Lcom/android/server/wm/WindowState;ZZ)V
    .registers 8
    .param p1, "focusedWindow"    # Lcom/android/server/wm/WindowState;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "areVisible"    # Z
    .param p3, "wereRevealedFromSwipeOnSystemBar"    # Z

    .line 649
    if-nez p1, :cond_3

    .line 650
    return-void

    .line 653
    :cond_3
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 654
    .local v0, "task":Lcom/android/server/wm/Task;
    if-nez v0, :cond_a

    .line 655
    return-void

    .line 658
    :cond_a
    iget v1, v0, Lcom/android/server/wm/Task;->mTaskId:I

    .line 659
    .local v1, "taskId":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_11

    const/4 v2, 0x1

    goto :goto_12

    :cond_11
    const/4 v2, 0x0

    .line 660
    .local v2, "isValidTaskId":Z
    :goto_12
    if-nez v2, :cond_15

    .line 661
    return-void

    .line 664
    :cond_15
    iget-object v3, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v3, v3, Lcom/android/server/wm/WindowContainer;->mWmService:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mTaskSystemBarsListenerController:Lcom/android/server/wm/TaskSystemBarsListenerController;

    .line 665
    invoke-virtual {v3, v1, p2, p3}, Lcom/android/server/wm/TaskSystemBarsListenerController;->dispatchTransientSystemBarVisibilityChanged(IZZ)V

    .line 669
    return-void
.end method

.method private forceShowingNavigationBars(Lcom/android/server/wm/WindowState;)Z
    .registers 4
    .param p1, "win"    # Lcom/android/server/wm/WindowState;

    .line 618
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v0}, Lcom/android/server/wm/DisplayPolicy;->isForceShowNavigationBarEnabled()Z

    move-result v0

    if-eqz v0, :cond_12

    if-eqz p1, :cond_12

    .line 619
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getActivityType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    .line 618
    :goto_13
    return v1
.end method

.method private getNavControlTarget(Lcom/android/server/wm/WindowState;Z)Lcom/android/server/wm/InsetsControlTarget;
    .registers 7
    .param p1, "focusedWin"    # Lcom/android/server/wm/WindowState;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "fake"    # Z
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 543
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v0, v0, Lcom/android/server/wm/DisplayContent;->mInputMethodWindow:Lcom/android/server/wm/WindowState;

    .line 544
    .local v0, "imeWin":Lcom/android/server/wm/WindowState;
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_13

    iget-boolean v1, p0, Lcom/android/server/wm/InsetsPolicy;->mHideNavBarForKeyboard:Z

    if-nez v1, :cond_13

    .line 547
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPermanentControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    return-object v1

    .line 549
    :cond_13
    if-nez p2, :cond_22

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/wm/InsetsPolicy;->isTransient(I)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 550
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mTransientControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    return-object v1

    .line 552
    :cond_22
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v1}, Lcom/android/server/wm/DisplayPolicy;->getNotificationShade()Lcom/android/server/wm/WindowState;

    move-result-object v1

    if-ne p1, v1, :cond_2b

    .line 554
    return-object p1

    .line 556
    :cond_2b
    if-eqz p1, :cond_42

    .line 557
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getControllableInsetProvider()Lcom/android/server/wm/InsetsSourceProvider;

    move-result-object v1

    .line 558
    .local v1, "provider":Lcom/android/server/wm/InsetsSourceProvider;
    if-eqz v1, :cond_42

    invoke-virtual {v1}, Lcom/android/server/wm/InsetsSourceProvider;->getSource()Landroid/view/InsetsSource;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/InsetsSource;->getType()I

    move-result v2

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v3

    if-ne v2, v3, :cond_42

    .line 560
    return-object p1

    .line 563
    .end local v1    # "provider":Lcom/android/server/wm/InsetsSourceProvider;
    :cond_42
    invoke-virtual {p0, p1}, Lcom/android/server/wm/InsetsPolicy;->remoteInsetsControllerControlsSystemBars(Lcom/android/server/wm/WindowState;)Z

    move-result v1

    if-eqz v1, :cond_62

    .line 564
    iget-object v1, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v1, :cond_51

    .line 565
    iget-object v1, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    goto :goto_52

    :cond_51
    const/4 v1, 0x0

    .line 566
    .local v1, "component":Landroid/content/ComponentName;
    :goto_52
    iget-object v2, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v2, v2, Lcom/android/server/wm/DisplayContent;->mRemoteInsetsControlTarget:Lcom/android/server/wm/DisplayContent$RemoteInsetsControlTarget;

    .line 567
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getRequestedVisibleTypes()I

    move-result v3

    .line 566
    invoke-virtual {v2, v1, v3}, Lcom/android/server/wm/DisplayContent$RemoteInsetsControlTarget;->topFocusedWindowChanged(Landroid/content/ComponentName;I)V

    .line 568
    iget-object v2, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v2, v2, Lcom/android/server/wm/DisplayContent;->mRemoteInsetsControlTarget:Lcom/android/server/wm/DisplayContent$RemoteInsetsControlTarget;

    return-object v2

    .line 570
    .end local v1    # "component":Landroid/content/ComponentName;
    :cond_62
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/wm/InsetsPolicy;->areTypesForciblyShowing(I)Z

    move-result v1

    if-eqz v1, :cond_6f

    .line 573
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPermanentControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    return-object v1

    .line 575
    :cond_6f
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/wm/DisplayPolicy;->areTypesForciblyShownTransiently(I)Z

    move-result v1

    if-eqz v1, :cond_80

    if-nez p2, :cond_80

    .line 579
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mTransientControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    return-object v1

    .line 581
    :cond_80
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v1}, Lcom/android/server/wm/DisplayPolicy;->getNotificationShade()Lcom/android/server/wm/WindowState;

    move-result-object v1

    .line 582
    .local v1, "notificationShade":Lcom/android/server/wm/WindowState;
    invoke-static {p1}, Lcom/android/server/wm/InsetsPolicy;->canBeTopFullscreenOpaqueWindow(Lcom/android/server/wm/WindowState;)Z

    move-result v2

    nop

    if-nez v2, :cond_a9

    iget-object v2, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    .line 583
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/server/wm/DisplayPolicy;->topAppHidesSystemBar(I)Z

    move-result v2

    nop

    if-eqz v2, :cond_a9

    if-eqz v1, :cond_a2

    .line 584
    invoke-virtual {v1}, Lcom/android/server/wm/WindowState;->canReceiveKeys()Z

    move-result v2

    if-nez v2, :cond_a9

    .line 587
    :cond_a2
    iget-object v2, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v2}, Lcom/android/server/wm/DisplayPolicy;->getTopFullscreenOpaqueWindow()Lcom/android/server/wm/WindowState;

    move-result-object v2

    return-object v2

    .line 589
    :cond_a9
    return-object p1
.end method

.method private getStatusControlTarget(Lcom/android/server/wm/WindowState;Z)Lcom/android/server/wm/InsetsControlTarget;
    .registers 7
    .param p1, "focusedWin"    # Lcom/android/server/wm/WindowState;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "fake"    # Z
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 495
    if-nez p2, :cond_f

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wm/InsetsPolicy;->isTransient(I)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 496
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mTransientControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    return-object v0

    .line 498
    :cond_f
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v0}, Lcom/android/server/wm/DisplayPolicy;->getNotificationShade()Lcom/android/server/wm/WindowState;

    move-result-object v0

    .line 499
    .local v0, "notificationShade":Lcom/android/server/wm/WindowState;
    if-ne p1, v0, :cond_18

    .line 501
    return-object p1

    .line 503
    :cond_18
    invoke-virtual {p0, p1}, Lcom/android/server/wm/InsetsPolicy;->remoteInsetsControllerControlsSystemBars(Lcom/android/server/wm/WindowState;)Z

    move-result v1

    if-eqz v1, :cond_38

    .line 504
    iget-object v1, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v1, :cond_27

    .line 505
    iget-object v1, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    .line 506
    .local v1, "component":Landroid/content/ComponentName;
    :goto_28
    iget-object v2, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v2, v2, Lcom/android/server/wm/DisplayContent;->mRemoteInsetsControlTarget:Lcom/android/server/wm/DisplayContent$RemoteInsetsControlTarget;

    .line 507
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getRequestedVisibleTypes()I

    move-result v3

    .line 506
    invoke-virtual {v2, v1, v3}, Lcom/android/server/wm/DisplayContent$RemoteInsetsControlTarget;->topFocusedWindowChanged(Landroid/content/ComponentName;I)V

    .line 508
    iget-object v2, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v2, v2, Lcom/android/server/wm/DisplayContent;->mRemoteInsetsControlTarget:Lcom/android/server/wm/DisplayContent$RemoteInsetsControlTarget;

    return-object v2

    .line 510
    .end local v1    # "component":Landroid/content/ComponentName;
    :cond_38
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/wm/InsetsPolicy;->areTypesForciblyShowing(I)Z

    move-result v1

    if-eqz v1, :cond_45

    .line 513
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPermanentControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    return-object v1

    .line 515
    :cond_45
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/wm/DisplayPolicy;->areTypesForciblyShownTransiently(I)Z

    move-result v1

    if-eqz v1, :cond_56

    if-nez p2, :cond_56

    .line 519
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mTransientControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    return-object v1

    .line 521
    :cond_56
    invoke-static {p1}, Lcom/android/server/wm/InsetsPolicy;->canBeTopFullscreenOpaqueWindow(Lcom/android/server/wm/WindowState;)Z

    move-result v1

    nop

    if-nez v1, :cond_79

    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    .line 522
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/wm/DisplayPolicy;->topAppHidesSystemBar(I)Z

    move-result v1

    nop

    if-eqz v1, :cond_79

    if-eqz v0, :cond_72

    .line 523
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->canReceiveKeys()Z

    move-result v1

    if-nez v1, :cond_79

    .line 526
    :cond_72
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v1}, Lcom/android/server/wm/DisplayPolicy;->getTopFullscreenOpaqueWindow()Lcom/android/server/wm/WindowState;

    move-result-object v1

    return-object v1

    .line 528
    :cond_79
    return-object p1
.end method


# virtual methods
.method adjustInsetsForWindow(Lcom/android/server/wm/WindowState;Landroid/view/InsetsState;)Landroid/view/InsetsState;
    .registers 4
    .param p1, "target"    # Lcom/android/server/wm/WindowState;
    .param p2, "originalState"    # Landroid/view/InsetsState;

    .line 226
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/wm/InsetsPolicy;->adjustInsetsForWindow(Lcom/android/server/wm/WindowState;Landroid/view/InsetsState;Z)Landroid/view/InsetsState;

    move-result-object v0

    return-object v0
.end method

.method adjustInsetsForWindow(Lcom/android/server/wm/WindowState;Landroid/view/InsetsState;Z)Landroid/view/InsetsState;
    .registers 8
    .param p1, "target"    # Lcom/android/server/wm/WindowState;
    .param p2, "originalState"    # Landroid/view/InsetsState;
    .param p3, "includesTransient"    # Z

    .line 216
    if-nez p3, :cond_7

    .line 217
    invoke-direct {p0, p2}, Lcom/android/server/wm/InsetsPolicy;->adjustVisibilityForFakeControllingSources(Landroid/view/InsetsState;)Landroid/view/InsetsState;

    move-result-object v0

    .local v0, "state":Landroid/view/InsetsState;
    goto :goto_8

    .line 219
    .end local v0    # "state":Landroid/view/InsetsState;
    :cond_7
    move-object v0, p2

    .line 221
    .restart local v0    # "state":Landroid/view/InsetsState;
    :goto_8
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, p2, :cond_e

    move v3, v2

    goto :goto_f

    :cond_e
    move v3, v1

    :goto_f
    invoke-direct {p0, p1, v0, v3}, Lcom/android/server/wm/InsetsPolicy;->adjustVisibilityForIme(Lcom/android/server/wm/WindowState;Landroid/view/InsetsState;Z)Landroid/view/InsetsState;

    move-result-object v0

    .line 222
    iget-object v3, p1, Lcom/android/server/wm/WindowState;->mToken:Lcom/android/server/wm/WindowToken;

    if-ne v0, p2, :cond_18

    move v1, v2

    :cond_18
    invoke-direct {p0, v3, v0, v1}, Lcom/android/server/wm/InsetsPolicy;->adjustInsetsForRoundedCorners(Lcom/android/server/wm/WindowToken;Landroid/view/InsetsState;Z)Landroid/view/InsetsState;

    move-result-object v1

    return-object v1
.end method

.method areTypesForciblyShowing(I)Z
    .registers 3
    .param p1, "types"    # I

    .line 593
    iget v0, p0, Lcom/android/server/wm/InsetsPolicy;->mForcedShowingTypes:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method dump(Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 5
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "pw"    # Ljava/io/PrintWriter;

    .line 672
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "InsetsPolicy"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 673
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 674
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mStatusBar:Lcom/android/server/wm/InsetsPolicy$BarWindow;

    invoke-static {v1}, Lcom/android/server/wm/InsetsPolicy$BarWindow;->-$$Nest$fgetmState(Lcom/android/server/wm/InsetsPolicy$BarWindow;)I

    move-result v1

    invoke-static {v1}, Landroid/app/StatusBarManager;->windowStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 675
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "nav: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mNavBar:Lcom/android/server/wm/InsetsPolicy$BarWindow;

    invoke-static {v1}, Lcom/android/server/wm/InsetsPolicy$BarWindow;->-$$Nest$fgetmState(Lcom/android/server/wm/InsetsPolicy$BarWindow;)I

    move-result v1

    invoke-static {v1}, Landroid/app/StatusBarManager;->windowStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 676
    iget v0, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    if-eqz v0, :cond_88

    .line 677
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "mShowingTransientTypes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    .line 678
    invoke-static {v1}, Landroid/view/WindowInsets$Type;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 677
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 680
    :cond_88
    iget v0, p0, Lcom/android/server/wm/InsetsPolicy;->mForcedShowingTypes:I

    if-eqz v0, :cond_a9

    .line 681
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "mForcedShowingTypes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wm/InsetsPolicy;->mForcedShowingTypes:I

    .line 682
    invoke-static {v1}, Landroid/view/WindowInsets$Type;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 681
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 684
    :cond_a9
    return-void
.end method

.method enforceInsetsPolicyForTarget(Landroid/view/WindowManager$LayoutParams;IZLandroid/view/InsetsState;)Landroid/view/InsetsState;
    .registers 12
    .param p1, "attrs"    # Landroid/view/WindowManager$LayoutParams;
    .param p2, "windowingMode"    # I
    .param p3, "isAlwaysOnTop"    # Z
    .param p4, "state"    # Landroid/view/InsetsState;

    .line 268
    move-object v0, p4

    .line 271
    .local v0, "originalState":Landroid/view/InsetsState;
    iget v1, p1, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v2, 0x7db

    if-ne v1, v2, :cond_13

    .line 272
    new-instance v1, Landroid/view/InsetsState;

    invoke-direct {v1, p4}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;)V

    move-object p4, v1

    .line 273
    sget v1, Landroid/view/InsetsSource;->ID_IME:I

    invoke-virtual {p4, v1}, Landroid/view/InsetsState;->removeSource(I)V

    goto :goto_3e

    .line 274
    :cond_13
    iget-object v1, p1, Landroid/view/WindowManager$LayoutParams;->providedInsets:[Landroid/view/InsetsFrameProvider;

    if-eqz v1, :cond_3e

    .line 275
    iget-object v1, p1, Landroid/view/WindowManager$LayoutParams;->providedInsets:[Landroid/view/InsetsFrameProvider;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1b
    nop

    if-ge v3, v2, :cond_3e

    aget-object v4, v1, v3

    .line 276
    .local v4, "provider":Landroid/view/InsetsFrameProvider;
    invoke-virtual {v4}, Landroid/view/InsetsFrameProvider;->getType()I

    move-result v5

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v6

    and-int/2addr v5, v6

    if-nez v5, :cond_2c

    .line 277
    goto :goto_3b

    .line 279
    :cond_2c
    if-ne p4, v0, :cond_34

    .line 280
    new-instance v5, Landroid/view/InsetsState;

    invoke-direct {v5, p4}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;)V

    move-object p4, v5

    .line 282
    :cond_34
    invoke-virtual {v4}, Landroid/view/InsetsFrameProvider;->getId()I

    move-result v5

    invoke-virtual {p4, v5}, Landroid/view/InsetsState;->removeSource(I)V

    .line 275
    .end local v4    # "provider":Landroid/view/InsetsFrameProvider;
    :goto_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 286
    :cond_3e
    :goto_3e
    invoke-virtual {p1}, Landroid/view/WindowManager$LayoutParams;->isFullscreen()Z

    move-result v1

    if-eqz v1, :cond_4a

    invoke-virtual {p1}, Landroid/view/WindowManager$LayoutParams;->getFitInsetsTypes()I

    move-result v1

    if-eqz v1, :cond_6e

    .line 287
    :cond_4a
    if-ne p4, v0, :cond_52

    .line 288
    new-instance v1, Landroid/view/InsetsState;

    invoke-direct {v1, v0}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;)V

    move-object p4, v1

    .line 296
    :cond_52
    invoke-virtual {p4}, Landroid/view/InsetsState;->sourceSize()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_58
    if-ltz v1, :cond_6e

    .line 297
    invoke-virtual {p4, v1}, Landroid/view/InsetsState;->sourceAt(I)Landroid/view/InsetsSource;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/InsetsSource;->getType()I

    move-result v2

    invoke-static {}, Landroid/view/WindowInsets$Type;->captionBar()I

    move-result v3

    if-ne v2, v3, :cond_6b

    .line 298
    invoke-virtual {p4, v1}, Landroid/view/InsetsState;->removeSourceAt(I)V

    .line 296
    :cond_6b
    add-int/lit8 v1, v1, -0x1

    goto :goto_58

    .line 303
    .end local v1    # "i":I
    :cond_6e
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mStateController:Lcom/android/server/wm/InsetsStateController;

    invoke-virtual {v1}, Lcom/android/server/wm/InsetsStateController;->getSourceProviders()Landroid/util/SparseArray;

    move-result-object v1

    .line 304
    .local v1, "providers":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/wm/InsetsSourceProvider;>;"
    iget v2, p1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 305
    .local v2, "windowType":I
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .local v3, "i":I
    :goto_7c
    if-ltz v3, :cond_a8

    .line 306
    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wm/InsetsSourceProvider;

    .line 307
    .local v4, "otherProvider":Lcom/android/server/wm/InsetsSourceProvider;
    invoke-virtual {v4, v2}, Lcom/android/server/wm/InsetsSourceProvider;->overridesFrame(I)Z

    move-result v5

    if-eqz v5, :cond_a5

    .line 308
    if-ne p4, v0, :cond_92

    .line 309
    new-instance v5, Landroid/view/InsetsState;

    invoke-direct {v5, p4}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;)V

    move-object p4, v5

    .line 311
    :cond_92
    new-instance v5, Landroid/view/InsetsSource;

    invoke-virtual {v4}, Lcom/android/server/wm/InsetsSourceProvider;->getSource()Landroid/view/InsetsSource;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/view/InsetsSource;-><init>(Landroid/view/InsetsSource;)V

    .line 312
    .local v5, "override":Landroid/view/InsetsSource;
    invoke-virtual {v4, v2}, Lcom/android/server/wm/InsetsSourceProvider;->getOverriddenFrame(I)Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/InsetsSource;->setFrame(Landroid/graphics/Rect;)Landroid/view/InsetsSource;

    .line 313
    invoke-virtual {p4, v5}, Landroid/view/InsetsState;->addSource(Landroid/view/InsetsSource;)V

    .line 305
    .end local v4    # "otherProvider":Lcom/android/server/wm/InsetsSourceProvider;
    .end local v5    # "override":Landroid/view/InsetsSource;
    :cond_a5
    add-int/lit8 v3, v3, -0x1

    goto :goto_7c

    :cond_a8
    nop

    .line 317
    .end local v3    # "i":I
    invoke-static {p2}, Landroid/app/WindowConfiguration;->isFloating(I)Z

    move-result v3

    if-nez v3, :cond_b4

    const/4 v3, 0x6

    if-ne p2, v3, :cond_c9

    if-eqz p3, :cond_c9

    .line 320
    :cond_b4
    invoke-static {}, Landroid/view/WindowInsets$Type;->captionBar()I

    move-result v3

    .line 321
    .local v3, "types":I
    const/4 v4, 0x2

    if-eq p2, v4, :cond_c0

    .line 322
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v4

    or-int/2addr v3, v4

    .line 324
    :cond_c0
    new-instance v4, Landroid/view/InsetsState;

    invoke-direct {v4}, Landroid/view/InsetsState;-><init>()V

    .line 325
    .local v4, "newState":Landroid/view/InsetsState;
    invoke-virtual {v4, p4, v3}, Landroid/view/InsetsState;->set(Landroid/view/InsetsState;I)V

    .line 326
    move-object p4, v4

    .line 329
    .end local v3    # "types":I
    .end local v4    # "newState":Landroid/view/InsetsState;
    :cond_c9
    return-object p4
.end method

.method getInsetsForWindowMetrics(Lcom/android/server/wm/WindowToken;Landroid/view/InsetsState;)V
    .registers 8
    .param p1, "token"    # Lcom/android/server/wm/WindowToken;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "outInsetsState"    # Landroid/view/InsetsState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 234
    if-eqz p1, :cond_d

    invoke-virtual {p1}, Lcom/android/server/wm/WindowToken;->isFixedRotationTransforming()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 235
    invoke-virtual {p1}, Lcom/android/server/wm/WindowToken;->getFixedRotationTransformInsetsState()Landroid/view/InsetsState;

    move-result-object v0

    goto :goto_13

    .line 236
    :cond_d
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mStateController:Lcom/android/server/wm/InsetsStateController;

    invoke-virtual {v0}, Lcom/android/server/wm/InsetsStateController;->getRawInsetsState()Landroid/view/InsetsState;

    move-result-object v0

    :goto_13
    nop

    .line 237
    .local v0, "srcState":Landroid/view/InsetsState;
    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/view/InsetsState;->set(Landroid/view/InsetsState;Z)V

    .line 238
    invoke-virtual {p2}, Landroid/view/InsetsState;->sourceSize()I

    move-result v2

    sub-int/2addr v2, v1

    .local v2, "i":I
    :goto_1d
    const/4 v1, 0x0

    if-ltz v2, :cond_34

    .line 239
    invoke-virtual {p2, v2}, Landroid/view/InsetsState;->sourceAt(I)Landroid/view/InsetsSource;

    move-result-object v3

    .line 240
    .local v3, "source":Landroid/view/InsetsSource;
    invoke-virtual {v3}, Landroid/view/InsetsSource;->getType()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/android/server/wm/InsetsPolicy;->isTransient(I)Z

    move-result v4

    if-eqz v4, :cond_31

    .line 241
    invoke-virtual {v3, v1}, Landroid/view/InsetsSource;->setVisible(Z)Landroid/view/InsetsSource;

    .line 238
    .end local v3    # "source":Landroid/view/InsetsSource;
    :cond_31
    add-int/lit8 v2, v2, -0x1

    goto :goto_1d

    :cond_34
    nop

    .line 244
    .end local v2    # "i":I
    invoke-direct {p0, p1, p2, v1}, Lcom/android/server/wm/InsetsPolicy;->adjustInsetsForRoundedCorners(Lcom/android/server/wm/WindowToken;Landroid/view/InsetsState;Z)Landroid/view/InsetsState;

    .line 245
    if-eqz p1, :cond_4a

    invoke-virtual {p1}, Lcom/android/server/wm/WindowToken;->hasSizeCompatBounds()Z

    move-result v1

    if-eqz v1, :cond_4a

    .line 246
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1}, Lcom/android/server/wm/WindowToken;->getCompatScale()F

    move-result v2

    div-float/2addr v1, v2

    invoke-virtual {p2, v1}, Landroid/view/InsetsState;->scale(F)V

    .line 248
    :cond_4a
    return-void
.end method

.method getPermanentControlTarget()Lcom/android/server/wm/InsetsControlTarget;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 188
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mPermanentControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    return-object v0
.end method

.method getTransientControlTarget()Lcom/android/server/wm/InsetsControlTarget;
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 183
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mTransientControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    return-object v0
.end method

.method hasHiddenSources(I)Z
    .registers 7
    .param p1, "types"    # I

    .line 138
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mStateController:Lcom/android/server/wm/InsetsStateController;

    invoke-virtual {v0}, Lcom/android/server/wm/InsetsStateController;->getRawInsetsState()Landroid/view/InsetsState;

    move-result-object v0

    .line 139
    .local v0, "state":Landroid/view/InsetsState;
    invoke-virtual {v0}, Landroid/view/InsetsState;->sourceSize()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .local v1, "i":I
    :goto_c
    if-ltz v1, :cond_2e

    .line 140
    invoke-virtual {v0, v1}, Landroid/view/InsetsState;->sourceAt(I)Landroid/view/InsetsSource;

    move-result-object v3

    .line 141
    .local v3, "source":Landroid/view/InsetsSource;
    invoke-virtual {v3}, Landroid/view/InsetsSource;->getType()I

    move-result v4

    and-int/2addr v4, p1

    if-nez v4, :cond_1a

    .line 142
    goto :goto_2b

    .line 144
    :cond_1a
    invoke-virtual {v3}, Landroid/view/InsetsSource;->getFrame()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2b

    invoke-virtual {v3}, Landroid/view/InsetsSource;->isVisible()Z

    move-result v4

    if-nez v4, :cond_2b

    .line 145
    return v2

    .line 139
    .end local v3    # "source":Landroid/view/InsetsSource;
    :cond_2b
    :goto_2b
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    :cond_2e
    nop

    .line 148
    .end local v1    # "i":I
    const/4 v1, 0x0

    return v1
.end method

.method hideTransient()V
    .registers 3

    .line 192
    iget v0, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    if-nez v0, :cond_5

    .line 193
    return-void

    .line 196
    :cond_5
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mFocusedWin:Lcom/android/server/wm/WindowState;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1}, Lcom/android/server/wm/InsetsPolicy;->dispatchTransientSystemBarsVisibilityChanged(Lcom/android/server/wm/WindowState;ZZ)V

    .line 201
    iput v1, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    .line 202
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mFocusedWin:Lcom/android/server/wm/WindowState;

    invoke-virtual {p0, v0}, Lcom/android/server/wm/InsetsPolicy;->updateBarControlTarget(Lcom/android/server/wm/WindowState;)V

    .line 203
    return-void
.end method

.method isTransient(I)Z
    .registers 3
    .param p1, "type"    # I

    .line 206
    iget v0, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    and-int/2addr v0, p1

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method onRequestedVisibleTypesChanged(Lcom/android/server/wm/InsetsControlTarget;)V
    .registers 3
    .param p1, "caller"    # Lcom/android/server/wm/InsetsControlTarget;

    .line 437
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mStateController:Lcom/android/server/wm/InsetsStateController;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/InsetsStateController;->onRequestedVisibleTypesChanged(Lcom/android/server/wm/InsetsControlTarget;)V

    .line 438
    invoke-direct {p0, p1}, Lcom/android/server/wm/InsetsPolicy;->checkAbortTransient(Lcom/android/server/wm/InsetsControlTarget;)V

    .line 439
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mFocusedWin:Lcom/android/server/wm/WindowState;

    invoke-virtual {p0, v0}, Lcom/android/server/wm/InsetsPolicy;->updateBarControlTarget(Lcom/android/server/wm/WindowState;)V

    .line 440
    return-void
.end method

.method remoteInsetsControllerControlsSystemBars(Lcom/android/server/wm/WindowState;)Z
    .registers 6
    .param p1, "focusedWin"    # Lcom/android/server/wm/WindowState;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 627
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 628
    return v0

    .line 631
    :cond_4
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v1}, Lcom/android/server/wm/DisplayPolicy;->isRemoteInsetsControllerControllingSystemBars()Z

    move-result v1

    if-nez v1, :cond_d

    .line 632
    return v0

    .line 634
    :cond_d
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    if-eqz v1, :cond_17

    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v1, v1, Lcom/android/server/wm/DisplayContent;->mRemoteInsetsControlTarget:Lcom/android/server/wm/DisplayContent$RemoteInsetsControlTarget;

    if-nez v1, :cond_18

    :cond_17
    goto :goto_2f

    .line 641
    :cond_18
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getAttrs()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    const/4 v2, 0x1

    if-lt v1, v2, :cond_2d

    .line 642
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getAttrs()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    const/16 v3, 0x63

    if-gt v1, v3, :cond_2d

    move v0, v2

    goto :goto_2e

    :cond_2d
    nop

    .line 641
    :goto_2e
    return v0

    .line 636
    :goto_2f
    return v0
.end method

.method showTransient(IZ)V
    .registers 10
    .param p1, "types"    # I
    .param p2, "isGestureOnSystemBar"    # Z

    .line 152
    iget v0, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    .line 153
    .local v0, "showingTransientTypes":I
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mStateController:Lcom/android/server/wm/InsetsStateController;

    invoke-virtual {v1}, Lcom/android/server/wm/InsetsStateController;->getRawInsetsState()Landroid/view/InsetsState;

    move-result-object v1

    .line 154
    .local v1, "rawState":Landroid/view/InsetsState;
    invoke-virtual {v1}, Landroid/view/InsetsState;->sourceSize()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .local v2, "i":I
    :goto_e
    if-ltz v2, :cond_2b

    .line 155
    invoke-virtual {v1, v2}, Landroid/view/InsetsState;->sourceAt(I)Landroid/view/InsetsSource;

    move-result-object v4

    .line 156
    .local v4, "source":Landroid/view/InsetsSource;
    invoke-virtual {v4}, Landroid/view/InsetsSource;->isVisible()Z

    move-result v5

    if-eqz v5, :cond_1b

    .line 157
    goto :goto_28

    .line 159
    :cond_1b
    invoke-virtual {v4}, Landroid/view/InsetsSource;->getType()I

    move-result v5

    .line 160
    .local v5, "type":I
    invoke-virtual {v4}, Landroid/view/InsetsSource;->getType()I

    move-result v6

    and-int/2addr v6, p1

    if-nez v6, :cond_27

    .line 161
    goto :goto_28

    .line 163
    :cond_27
    or-int/2addr v0, v5

    .line 154
    .end local v4    # "source":Landroid/view/InsetsSource;
    .end local v5    # "type":I
    :goto_28
    add-int/lit8 v2, v2, -0x1

    goto :goto_e

    :cond_2b
    nop

    .line 165
    .end local v2    # "i":I
    iget v2, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    if-eq v2, v0, :cond_5b

    .line 166
    iput v0, p0, Lcom/android/server/wm/InsetsPolicy;->mShowingTransientTypes:I

    .line 167
    iget-object v2, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    .line 168
    invoke-virtual {v2}, Lcom/android/server/wm/DisplayPolicy;->getStatusBarManagerInternal()Lcom/android/server/statusbar/StatusBarManagerInternal;

    move-result-object v2

    .line 169
    .local v2, "statusBarManagerInternal":Lcom/android/server/statusbar/StatusBarManagerInternal;
    if-eqz v2, :cond_43

    .line 170
    iget-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v4}, Lcom/android/server/wm/DisplayContent;->getDisplayId()I

    move-result v4

    invoke-interface {v2, v4, v0, p2}, Lcom/android/server/statusbar/StatusBarManagerInternal;->showTransient(IIZ)V

    .line 173
    :cond_43
    iget-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mFocusedWin:Lcom/android/server/wm/WindowState;

    invoke-virtual {p0, v4}, Lcom/android/server/wm/InsetsPolicy;->updateBarControlTarget(Lcom/android/server/wm/WindowState;)V

    .line 174
    iget-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mFocusedWin:Lcom/android/server/wm/WindowState;

    .line 176
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v5

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v6

    or-int/2addr v5, v6

    and-int/2addr v5, v0

    if-eqz v5, :cond_57

    goto :goto_58

    :cond_57
    const/4 v3, 0x0

    .line 174
    :goto_58
    invoke-direct {p0, v4, v3, p2}, Lcom/android/server/wm/InsetsPolicy;->dispatchTransientSystemBarsVisibilityChanged(Lcom/android/server/wm/WindowState;ZZ)V

    .line 179
    .end local v2    # "statusBarManagerInternal":Lcom/android/server/statusbar/StatusBarManagerInternal;
    :cond_5b
    return-void
.end method

.method updateBarControlTarget(Lcom/android/server/wm/WindowState;)V
    .registers 9
    .param p1, "focusedWin"    # Lcom/android/server/wm/WindowState;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 110
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mFocusedWin:Lcom/android/server/wm/WindowState;

    if-eq v0, p1, :cond_7

    .line 111
    invoke-direct {p0}, Lcom/android/server/wm/InsetsPolicy;->abortTransient()V

    .line 113
    :cond_7
    iput-object p1, p0, Lcom/android/server/wm/InsetsPolicy;->mFocusedWin:Lcom/android/server/wm/WindowState;

    .line 114
    iget-object v0, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v0}, Lcom/android/server/wm/DisplayPolicy;->getNotificationShade()Lcom/android/server/wm/WindowState;

    move-result-object v0

    .line 115
    .local v0, "notificationShade":Lcom/android/server/wm/WindowState;
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mPolicy:Lcom/android/server/wm/DisplayPolicy;

    invoke-virtual {v1}, Lcom/android/server/wm/DisplayPolicy;->getTopFullscreenOpaqueWindow()Lcom/android/server/wm/WindowState;

    move-result-object v1

    .line 116
    .local v1, "topApp":Lcom/android/server/wm/WindowState;
    nop

    .line 117
    const/4 v2, 0x0

    invoke-direct {p0, p1, v2}, Lcom/android/server/wm/InsetsPolicy;->getStatusControlTarget(Lcom/android/server/wm/WindowState;Z)Lcom/android/server/wm/InsetsControlTarget;

    move-result-object v3

    .line 118
    .local v3, "statusControlTarget":Lcom/android/server/wm/InsetsControlTarget;
    iget-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mTransientControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v3, v4, :cond_26

    .line 119
    invoke-direct {p0, p1, v6}, Lcom/android/server/wm/InsetsPolicy;->getStatusControlTarget(Lcom/android/server/wm/WindowState;Z)Lcom/android/server/wm/InsetsControlTarget;

    move-result-object v4

    goto :goto_2e

    .line 120
    :cond_26
    if-ne v3, v0, :cond_2d

    .line 121
    invoke-direct {p0, v1, v6}, Lcom/android/server/wm/InsetsPolicy;->getStatusControlTarget(Lcom/android/server/wm/WindowState;Z)Lcom/android/server/wm/InsetsControlTarget;

    move-result-object v4

    goto :goto_2e

    .line 122
    :cond_2d
    move-object v4, v5

    :goto_2e
    iput-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mFakeStatusControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    .line 123
    nop

    .line 124
    invoke-direct {p0, p1, v2}, Lcom/android/server/wm/InsetsPolicy;->getNavControlTarget(Lcom/android/server/wm/WindowState;Z)Lcom/android/server/wm/InsetsControlTarget;

    move-result-object v2

    .line 125
    .local v2, "navControlTarget":Lcom/android/server/wm/InsetsControlTarget;
    iget-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mTransientControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    if-ne v2, v4, :cond_3e

    .line 126
    invoke-direct {p0, p1, v6}, Lcom/android/server/wm/InsetsPolicy;->getNavControlTarget(Lcom/android/server/wm/WindowState;Z)Lcom/android/server/wm/InsetsControlTarget;

    move-result-object v5

    goto :goto_46

    .line 127
    :cond_3e
    if-ne v2, v0, :cond_45

    .line 128
    invoke-direct {p0, v1, v6}, Lcom/android/server/wm/InsetsPolicy;->getNavControlTarget(Lcom/android/server/wm/WindowState;Z)Lcom/android/server/wm/InsetsControlTarget;

    move-result-object v5

    goto :goto_46

    .line 129
    :cond_45
    nop

    :goto_46
    iput-object v5, p0, Lcom/android/server/wm/InsetsPolicy;->mFakeNavControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    .line 130
    iget-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mStateController:Lcom/android/server/wm/InsetsStateController;

    iget-object v5, p0, Lcom/android/server/wm/InsetsPolicy;->mFakeStatusControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    iget-object v6, p0, Lcom/android/server/wm/InsetsPolicy;->mFakeNavControlTarget:Lcom/android/server/wm/InsetsControlTarget;

    invoke-virtual {v4, v3, v5, v2, v6}, Lcom/android/server/wm/InsetsStateController;->onBarControlTargetChanged(Lcom/android/server/wm/InsetsControlTarget;Lcom/android/server/wm/InsetsControlTarget;Lcom/android/server/wm/InsetsControlTarget;Lcom/android/server/wm/InsetsControlTarget;)V

    .line 133
    iget-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mStatusBar:Lcom/android/server/wm/InsetsPolicy$BarWindow;

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v5

    invoke-static {v4, v3, v5}, Lcom/android/server/wm/InsetsPolicy$BarWindow;->-$$Nest$mupdateVisibility(Lcom/android/server/wm/InsetsPolicy$BarWindow;Lcom/android/server/wm/InsetsControlTarget;I)V

    .line 134
    iget-object v4, p0, Lcom/android/server/wm/InsetsPolicy;->mNavBar:Lcom/android/server/wm/InsetsPolicy$BarWindow;

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v5

    invoke-static {v4, v2, v5}, Lcom/android/server/wm/InsetsPolicy$BarWindow;->-$$Nest$mupdateVisibility(Lcom/android/server/wm/InsetsPolicy$BarWindow;Lcom/android/server/wm/InsetsControlTarget;I)V

    .line 135
    return-void
.end method

.method updateSystemBars(Lcom/android/server/wm/WindowState;ZZ)V
    .registers 8
    .param p1, "win"    # Lcom/android/server/wm/WindowState;
    .param p2, "inSplitScreenMode"    # Z
    .param p3, "inFreeformMode"    # Z

    .line 597
    const/4 v0, 0x0

    if-nez p2, :cond_5

    if-eqz p3, :cond_6

    :cond_5
    goto :goto_13

    .line 599
    :cond_6
    invoke-direct {p0, p1}, Lcom/android/server/wm/InsetsPolicy;->forceShowingNavigationBars(Lcom/android/server/wm/WindowState;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 600
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    goto :goto_1c

    .line 601
    :cond_11
    move v1, v0

    goto :goto_1c

    .line 598
    :goto_13
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v2

    or-int/2addr v1, v2

    .line 601
    :goto_1c
    iput v1, p0, Lcom/android/server/wm/InsetsPolicy;->mForcedShowingTypes:I

    .line 605
    iget-object v1, p0, Lcom/android/server/wm/InsetsPolicy;->mStateController:Lcom/android/server/wm/InsetsStateController;

    iget v2, p0, Lcom/android/server/wm/InsetsPolicy;->mForcedShowingTypes:I

    .line 606
    invoke-virtual {p0, p1}, Lcom/android/server/wm/InsetsPolicy;->remoteInsetsControllerControlsSystemBars(Lcom/android/server/wm/WindowState;)Z

    move-result v3

    if-eqz v3, :cond_32

    .line 607
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v3

    or-int/2addr v0, v3

    goto :goto_33

    .line 608
    :cond_32
    nop

    :goto_33
    or-int/2addr v0, v2

    .line 605
    invoke-virtual {v1, v0}, Lcom/android/server/wm/InsetsStateController;->setForcedConsumingTypes(I)V

    .line 610
    invoke-virtual {p0, p1}, Lcom/android/server/wm/InsetsPolicy;->updateBarControlTarget(Lcom/android/server/wm/WindowState;)V

    .line 611
    return-void
.end method
