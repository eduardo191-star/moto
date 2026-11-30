.class Landroidx/window/extensions/embedding/TaskContainer;
.super Ljava/lang/Object;
.source "TaskContainer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mAlwaysOnTopOverlayContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

.field private final mContainers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;",
            ">;"
        }
    .end annotation
.end field

.field final mFinishedContainer:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field private mInfo:Landroid/window/TaskFragmentParentInfo;

.field private mOverrideSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

.field private mPlaceholderRuleSuppressed:Z

.field private final mSplitContainers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/SplitContainer;",
            ">;"
        }
    .end annotation
.end field

.field private mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

.field mTaskFragmentContainersNeedsUpdate:Z

.field private final mTaskId:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Landroidx/window/extensions/embedding/TaskContainer;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 57
    const-class v0, Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/window/extensions/embedding/TaskContainer;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(ILandroid/app/Activity;)V
    .registers 11
    .param p1, "taskId"    # I
    .param p2, "activityInTask"    # Landroid/app/Activity;

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    .line 89
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mFinishedContainer:Ljava/util/Set;

    .line 125
    const/4 v0, -0x1

    if-eq p1, v0, :cond_36

    .line 128
    iput p1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mTaskId:I

    .line 129
    nop

    .line 130
    invoke-static {p2}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getTaskPropertiesFromActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v0

    .line 131
    .local v0, "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    new-instance v7, Landroid/window/TaskFragmentParentInfo;

    .line 132
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    .line 133
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getDisplayId()I

    move-result v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v4, 0x1

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Landroid/window/TaskFragmentParentInfo;-><init>(Landroid/content/res/Configuration;IZZLandroid/view/SurfaceControl;)V

    iput-object v7, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    .line 139
    return-void

    .line 126
    .end local v0    # "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    :cond_36
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid Task id"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private applyOverrideSplitTypeIfNeeded(Landroidx/window/extensions/embedding/SplitContainer;)V
    .registers 6
    .param p1, "splitContainer"    # Landroidx/window/extensions/embedding/SplitContainer;

    .line 423
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mOverrideSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    if-nez v0, :cond_5

    .line 424
    return-void

    .line 426
    :cond_5
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitContainer;->getCurrentSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    .line 427
    .local v0, "splitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes;->getDividerAttributes()Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v1

    .line 428
    .local v1, "dividerAttributes":Landroidx/window/extensions/embedding/DividerAttributes;
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes;->getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v2

    instance-of v2, v2, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    if-nez v2, :cond_16

    .line 430
    return-void

    .line 432
    :cond_16
    if-eqz v1, :cond_26

    .line 433
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/DividerAttributes;->getDividerType()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_20

    goto :goto_26

    .line 437
    :cond_20
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskContainer;->mOverrideSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    invoke-static {p1, v2}, Landroidx/window/extensions/embedding/TaskContainer;->updateDefaultSplitAttributes(Landroidx/window/extensions/embedding/SplitContainer;Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)V

    .line 438
    return-void

    .line 435
    :cond_26
    :goto_26
    return-void
.end method

.method private getWindowingMode()I
    .registers 2

    .line 236
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentParentInfo;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getWindowingMode()I

    move-result v0

    return v0
.end method

.method private static isInPictureInPicture(Landroid/content/res/Configuration;)Z
    .registers 3
    .param p0, "configuration"    # Landroid/content/res/Configuration;

    .line 227
    iget-object v0, p0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getWindowingMode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method static synthetic lambda$getContainerWithActivity$0(Landroid/os/IBinder;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 3
    .param p0, "activityToken"    # Landroid/os/IBinder;
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 331
    invoke-virtual {p1, p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->hasPendingAppearedActivity(Landroid/os/IBinder;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$getContainerWithActivity$1(Landroid/os/IBinder;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 3
    .param p0, "activityToken"    # Landroid/os/IBinder;
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 335
    invoke-virtual {p1, p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->hasAppearedActivity(Landroid/os/IBinder;)Z

    move-result v0

    return v0
.end method

.method private moveContainerToLastIfNecessary(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 6
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 625
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 626
    .local v0, "index":I
    if-gez v0, :cond_27

    .line 627
    sget-object v1, Landroidx/window/extensions/embedding/TaskContainer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The container:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is not in the container list!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    return-void

    .line 630
    :cond_27
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-eq v0, v1, :cond_3b

    .line 631
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 632
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 634
    :cond_3b
    return-void
.end method

.method private onTaskFragmentContainerUpdated()V
    .registers 1

    .line 578
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskContainer;->updateSplitPinContainerIfNecessary()V

    .line 581
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskContainer;->updateAlwaysOnTopOverlayIfNecessary()V

    .line 582
    return-void
.end method

.method private updateAlwaysOnTopOverlayIfNecessary()V
    .registers 4

    .line 585
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    .line 586
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroidx/window/extensions/embedding/TaskContainer$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Landroidx/window/extensions/embedding/TaskContainer$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    .line 587
    .local v0, "alwaysOnTopOverlays":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_34

    .line 591
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 592
    const/4 v1, 0x0

    goto :goto_28

    :cond_22
    invoke-interface {v0}, Ljava/util/List;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    :goto_28
    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mAlwaysOnTopOverlayContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 593
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mAlwaysOnTopOverlayContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    if-eqz v1, :cond_33

    .line 594
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mAlwaysOnTopOverlayContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    invoke-direct {p0, v1}, Landroidx/window/extensions/embedding/TaskContainer;->moveContainerToLastIfNecessary(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 596
    :cond_33
    return-void

    .line 588
    :cond_34
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "There must be at most one always-on-top overlay container per Task"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static updateDefaultSplitAttributes(Landroidx/window/extensions/embedding/SplitContainer;Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)V
    .registers 4
    .param p0, "splitContainer"    # Landroidx/window/extensions/embedding/SplitContainer;
    .param p1, "overrideSplitType"    # Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    .line 442
    new-instance v0, Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    .line 443
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitContainer;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;-><init>(Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 444
    invoke-virtual {v0, p1}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->setSplitType(Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)Landroidx/window/extensions/embedding/SplitAttributes$Builder;

    move-result-object v0

    .line 445
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes$Builder;->build()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    .line 442
    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitContainer;->updateDefaultSplitAttributes(Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 447
    return-void
.end method

.method private updateSplitPinContainerIfNecessary()V
    .registers 5

    .line 599
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    if-nez v0, :cond_5

    .line 600
    return-void

    .line 603
    :cond_5
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitPinContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 604
    .local v0, "pinnedContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 605
    .local v1, "pinnedContainerIndex":I
    if-gtz v1, :cond_17

    .line 606
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskContainer;->removeSplitPinContainer()V

    .line 607
    return-void

    .line 611
    :cond_17
    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/TaskContainer;->moveContainerToLastIfNecessary(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 614
    nop

    .line 615
    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/TaskContainer;->getNonFinishingTaskFragmentContainerBelow(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    .line 616
    .local v2, "adjacentContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez v2, :cond_25

    .line 617
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskContainer;->removeSplitPinContainer()V

    goto :goto_32

    .line 618
    :cond_25
    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    invoke-virtual {v3}, Landroidx/window/extensions/embedding/SplitPinContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    if-eq v3, v2, :cond_32

    .line 619
    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    invoke-virtual {v3, v2}, Landroidx/window/extensions/embedding/SplitPinContainer;->setPrimaryContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 621
    :cond_32
    :goto_32
    return-void
.end method


# virtual methods
.method addSplitContainer(Landroidx/window/extensions/embedding/SplitContainer;)V
    .registers 4
    .param p1, "splitContainer"    # Landroidx/window/extensions/embedding/SplitContainer;

    .line 398
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mPlaceholderRuleSuppressed:Z

    .line 400
    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/TaskContainer;->applyOverrideSplitTypeIfNeeded(Landroidx/window/extensions/embedding/SplitContainer;)V

    .line 402
    instance-of v0, p1, Landroidx/window/extensions/embedding/SplitPinContainer;

    if-eqz v0, :cond_15

    .line 403
    move-object v0, p1

    check-cast v0, Landroidx/window/extensions/embedding/SplitPinContainer;

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    .line 404
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 405
    return-void

    .line 409
    :cond_15
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 410
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 411
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    if-eqz v0, :cond_2c

    .line 412
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 414
    :cond_2c
    return-void
.end method

.method addTaskFragmentContainer(ILandroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "taskFragmentContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 491
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 492
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskContainer;->onTaskFragmentContainerUpdated()V

    .line 493
    return-void
.end method

.method addTaskFragmentContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 3
    .param p1, "taskFragmentContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 486
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 487
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskContainer;->onTaskFragmentContainerUpdated()V

    .line 488
    return-void
.end method

.method cleanupPendingAppearedActivity(Landroid/os/IBinder;)V
    .registers 4
    .param p1, "activityToken"    # Landroid/os/IBinder;

    .line 262
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 263
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v1, p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->removePendingAppearedActivity(Landroid/os/IBinder;)V

    .line 264
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    goto :goto_6

    .line 265
    :cond_16
    return-void
.end method

.method clearTaskFragmentContainer()V
    .registers 2

    .line 506
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 507
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskContainer;->onTaskFragmentContainerUpdated()V

    .line 508
    return-void
.end method

.method getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;
    .registers 6
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 351
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 352
    return-object v0

    .line 354
    :cond_4
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_c
    if-ltz v1, :cond_2f

    .line 355
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/SplitContainer;

    .line 356
    .local v2, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2e

    .line 357
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    goto :goto_2e

    .line 354
    .end local v2    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    :cond_2b
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    .line 358
    .restart local v2    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    :cond_2e
    :goto_2e
    return-object v2

    .line 361
    .end local v1    # "i":I
    .end local v2    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    :cond_2f
    return-object v0
.end method

.method getActivityStacksIfStable()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/ActivityStack;",
            ">;"
        }
    .end annotation

    .line 664
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 665
    .local v0, "activityStacks":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;"
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 666
    .local v2, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->toActivityStackIfStable()Landroidx/window/extensions/embedding/ActivityStack;

    move-result-object v3

    .line 667
    .local v3, "activityStack":Landroidx/window/extensions/embedding/ActivityStack;
    if-nez v3, :cond_1f

    .line 668
    const/4 v1, 0x0

    return-object v1

    .line 670
    :cond_1f
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 671
    .end local v2    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v3    # "activityStack":Landroidx/window/extensions/embedding/ActivityStack;
    goto :goto_b

    .line 672
    :cond_23
    return-object v0
.end method

.method getAlwaysOnTopOverlayContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 2

    .line 369
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mAlwaysOnTopOverlayContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    return-object v0
.end method

.method getBounds()Landroid/graphics/Rect;
    .registers 2

    .line 164
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentParentInfo;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method getContainer(Landroidx/window/extensions/core/util/function/Predicate;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;",
            ">;)",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;"
        }
    .end annotation

    .line 340
    .local p1, "predicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_1c

    .line 341
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 342
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-interface {p1, v1}, Landroidx/window/extensions/core/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 343
    return-object v1

    .line 340
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_19
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 346
    .end local v0    # "i":I
    :cond_1c
    const/4 v0, 0x0

    return-object v0
.end method

.method getContainerWithActivity(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 4
    .param p1, "activityToken"    # Landroid/os/IBinder;

    .line 330
    new-instance v0, Landroidx/window/extensions/embedding/TaskContainer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroidx/window/extensions/embedding/TaskContainer$$ExternalSyntheticLambda0;-><init>(Landroid/os/IBinder;)V

    .line 331
    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/TaskContainer;->getContainer(Landroidx/window/extensions/core/util/function/Predicate;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 332
    .local v0, "taskFragmentContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_c

    .line 333
    return-object v0

    .line 335
    :cond_c
    new-instance v1, Landroidx/window/extensions/embedding/TaskContainer$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Landroidx/window/extensions/embedding/TaskContainer$$ExternalSyntheticLambda1;-><init>(Landroid/os/IBinder;)V

    invoke-virtual {p0, v1}, Landroidx/window/extensions/embedding/TaskContainer;->getContainer(Landroidx/window/extensions/core/util/function/Predicate;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    return-object v1
.end method

.method getDisplayId()I
    .registers 2

    .line 146
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentParentInfo;->getDisplayId()I

    move-result v0

    return v0
.end method

.method getNonFinishingTaskFragmentContainerBelow(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 6
    .param p1, "current"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 299
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 300
    .local v0, "index":I
    add-int/lit8 v1, v0, -0x1

    .local v1, "i":I
    :goto_8
    if-ltz v1, :cond_1c

    .line 301
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 302
    .local v2, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isFinished()Z

    move-result v3

    if-nez v3, :cond_19

    .line 303
    return-object v2

    .line 300
    .end local v2    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_19
    add-int/lit8 v1, v1, -0x1

    goto :goto_8

    .line 306
    .end local v1    # "i":I
    :cond_1c
    const/4 v1, 0x0

    return-object v1
.end method

.method getSplitContainers()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/SplitContainer;",
            ">;"
        }
    .end annotation

    .line 393
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    return-object v0
.end method

.method getSplitPinContainer()Landroidx/window/extensions/embedding/SplitPinContainer;
    .registers 2

    .line 477
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    return-object v0
.end method

.method getSplitStatesIfStable()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/SplitInfo;",
            ">;"
        }
    .end annotation

    .line 644
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 645
    .local v0, "splitStates":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitInfo;>;"
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/SplitContainer;

    .line 646
    .local v2, "container":Landroidx/window/extensions/embedding/SplitContainer;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/SplitContainer;->toSplitInfoIfStable()Landroidx/window/extensions/embedding/SplitInfo;

    move-result-object v3

    .line 647
    .local v3, "splitInfo":Landroidx/window/extensions/embedding/SplitInfo;
    if-nez v3, :cond_1f

    .line 648
    const/4 v1, 0x0

    return-object v1

    .line 650
    :cond_1f
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 651
    .end local v2    # "container":Landroidx/window/extensions/embedding/SplitContainer;
    .end local v3    # "splitInfo":Landroidx/window/extensions/embedding/SplitInfo;
    goto :goto_b

    .line 652
    :cond_23
    return-object v0
.end method

.method getTaskFragmentContainers()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;",
            ">;"
        }
    .end annotation

    .line 517
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    return-object v0
.end method

.method getTaskFragmentParentInfo()Landroid/window/TaskFragmentParentInfo;
    .registers 2

    .line 178
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    return-object v0
.end method

.method getTaskId()I
    .registers 2

    .line 142
    iget v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mTaskId:I

    return v0
.end method

.method getTaskProperties()Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    .registers 4

    .line 169
    new-instance v0, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    invoke-virtual {v1}, Landroid/window/TaskFragmentParentInfo;->getDisplayId()I

    move-result v1

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    invoke-virtual {v2}, Landroid/window/TaskFragmentParentInfo;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;-><init>(ILandroid/content/res/Configuration;)V

    return-object v0
.end method

.method getTopNonFinishingActivity(Z)Landroid/app/Activity;
    .registers 5
    .param p1, "includeOverlay"    # Z

    .line 311
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_25

    .line 312
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 313
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez p1, :cond_1b

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlay()Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 314
    goto :goto_22

    .line 316
    :cond_1b
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v2

    .line 317
    .local v2, "activity":Landroid/app/Activity;
    if-eqz v2, :cond_22

    .line 318
    return-object v2

    .line 311
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v2    # "activity":Landroid/app/Activity;
    :cond_22
    :goto_22
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 321
    .end local v0    # "i":I
    :cond_25
    const/4 v0, 0x0

    return-object v0
.end method

.method getTopNonFinishingSplitContainer()Landroidx/window/extensions/embedding/SplitContainer;
    .registers 4

    .line 565
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_2a

    .line 566
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/SplitContainer;

    .line 567
    .local v1, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isFinished()Z

    move-result v2

    if-nez v2, :cond_27

    .line 568
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isFinished()Z

    move-result v2

    if-nez v2, :cond_27

    .line 569
    return-object v1

    .line 565
    .end local v1    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    :cond_27
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 572
    .end local v0    # "i":I
    :cond_2a
    const/4 v0, 0x0

    return-object v0
.end method

.method getTopNonFinishingTaskFragmentContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 2

    .line 269
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingTaskFragmentContainer(Z)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    return-object v0
.end method

.method getTopNonFinishingTaskFragmentContainer(Z)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 3
    .param p1, "includePin"    # Z

    .line 274
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingTaskFragmentContainer(ZZ)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    return-object v0
.end method

.method getTopNonFinishingTaskFragmentContainer(ZZ)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 6
    .param p1, "includePin"    # Z
    .param p2, "includeOverlay"    # Z

    .line 280
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_2e

    .line 281
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 282
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez p1, :cond_1b

    invoke-virtual {p0, v1}, Landroidx/window/extensions/embedding/TaskContainer;->isTaskFragmentContainerPinned(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 283
    goto :goto_2b

    .line 285
    :cond_1b
    if-nez p2, :cond_24

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlay()Z

    move-result v2

    if-eqz v2, :cond_24

    .line 286
    goto :goto_2b

    .line 288
    :cond_24
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isFinished()Z

    move-result v2

    if-nez v2, :cond_2b

    .line 289
    return-object v1

    .line 280
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_2b
    :goto_2b
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 292
    .end local v0    # "i":I
    :cond_2e
    const/4 v0, 0x0

    return-object v0
.end method

.method getWindowingModeForTaskFragment(Landroid/graphics/Rect;)I
    .registers 3
    .param p1, "taskFragmentBounds"    # Landroid/graphics/Rect;

    .line 210
    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskContainer;->isInPictureInPicture()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_1c

    .line 219
    :cond_f
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskContainer;->isInMultiWindow()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskContainer;->getWindowingMode()I

    move-result v0

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x6

    :goto_1b
    return v0

    .line 211
    :cond_1c
    :goto_1c
    const/4 v0, 0x0

    return v0
.end method

.method hasDirectActivity()Z
    .registers 2

    .line 159
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentParentInfo;->hasDirectActivity()Z

    move-result v0

    return v0
.end method

.method indexOf(Landroidx/window/extensions/embedding/TaskFragmentContainer;)I
    .registers 3
    .param p1, "child"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 373
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method isEmpty()Z
    .registers 2

    .line 241
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mFinishedContainer:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method isInIntermediateState()Z
    .registers 4

    .line 378
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 379
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isInIntermediateState()Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 381
    const/4 v0, 0x1

    return v0

    .line 383
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_1a
    goto :goto_6

    .line 384
    :cond_1b
    const/4 v0, 0x0

    return v0
.end method

.method isInMultiWindow()Z
    .registers 2

    .line 231
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskContainer;->getWindowingMode()I

    move-result v0

    invoke-static {v0}, Landroid/app/WindowConfiguration;->inMultiWindowMode(I)Z

    move-result v0

    return v0
.end method

.method isInPictureInPicture()Z
    .registers 2

    .line 223
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentParentInfo;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-static {v0}, Landroidx/window/extensions/embedding/TaskContainer;->isInPictureInPicture(Landroid/content/res/Configuration;)Z

    move-result v0

    return v0
.end method

.method isPlaceholderRuleSuppressed()Z
    .registers 2

    .line 417
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mPlaceholderRuleSuppressed:Z

    return v0
.end method

.method isTaskFragmentContainerPinned(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 3
    .param p1, "taskFragmentContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 481
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    if-eqz v0, :cond_e

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    .line 482
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitPinContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    if-ne v0, p1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 481
    :goto_f
    return v0
.end method

.method isVisible()Z
    .registers 2

    .line 150
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentParentInfo;->isVisible()Z

    move-result v0

    return v0
.end method

.method onActivityDestroyed(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activityToken"    # Landroid/os/IBinder;

    .line 255
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 256
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v1, p1, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->onActivityDestroyed(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    .line 257
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    goto :goto_6

    .line 258
    :cond_16
    return-void
.end method

.method onFinishingActivityPaused(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activityToken"    # Landroid/os/IBinder;

    .line 247
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 248
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v1, p1, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->onFinishingActivityPaused(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    .line 249
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    goto :goto_6

    .line 250
    :cond_16
    return-void
.end method

.method removeSplitContainers(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/SplitContainer;",
            ">;)V"
        }
    .end annotation

    .line 450
    .local p1, "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitContainer;>;"
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 451
    return-void
.end method

.method removeSplitPinContainer()V
    .registers 7

    .line 454
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    if-nez v0, :cond_5

    .line 455
    return-void

    .line 458
    :cond_5
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitPinContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 459
    .local v0, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitPinContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    .line 460
    .local v1, "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    invoke-interface {v2, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 461
    const/4 v2, 0x0

    iput-object v2, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitPinContainer:Landroidx/window/extensions/embedding/SplitPinContainer;

    .line 465
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 466
    .local v2, "splitsToRemove":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitContainer;>;"
    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_26
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/window/extensions/embedding/SplitContainer;

    .line 467
    .local v4, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_49

    .line 468
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_49

    .line 469
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 471
    .end local v4    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    :cond_49
    goto :goto_26

    .line 472
    :cond_4a
    invoke-virtual {p0, v2}, Landroidx/window/extensions/embedding/TaskContainer;->removeSplitContainers(Ljava/util/List;)V

    .line 473
    return-void
.end method

.method removeTaskFragmentContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 3
    .param p1, "taskFragmentContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 496
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 497
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskContainer;->onTaskFragmentContainerUpdated()V

    .line 498
    return-void
.end method

.method removeTaskFragmentContainers(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;",
            ">;)V"
        }
    .end annotation

    .line 501
    .local p1, "taskFragmentContainers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mContainers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 502
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskContainer;->onTaskFragmentContainerUpdated()V

    .line 503
    return-void
.end method

.method setInvisible()V
    .registers 8

    .line 154
    new-instance v6, Landroid/window/TaskFragmentParentInfo;

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentParentInfo;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentParentInfo;->getDisplayId()I

    move-result v2

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    .line 155
    invoke-virtual {v0}, Landroid/window/TaskFragmentParentInfo;->hasDirectActivity()Z

    move-result v4

    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentParentInfo;->getDecorSurface()Landroid/view/SurfaceControl;

    move-result-object v5

    const/4 v3, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Landroid/window/TaskFragmentParentInfo;-><init>(Landroid/content/res/Configuration;IZZLandroid/view/SurfaceControl;)V

    iput-object v6, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    .line 156
    return-void
.end method

.method shouldUpdateContainer(Landroid/window/TaskFragmentParentInfo;)Z
    .registers 6
    .param p1, "info"    # Landroid/window/TaskFragmentParentInfo;

    .line 185
    invoke-virtual {p1}, Landroid/window/TaskFragmentParentInfo;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 187
    .local v0, "configuration":Landroid/content/res/Configuration;
    invoke-static {v0}, Landroidx/window/extensions/embedding/TaskContainer;->isInPictureInPicture(Landroid/content/res/Configuration;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    .line 189
    return v2

    .line 194
    :cond_c
    iget-boolean v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mTaskFragmentContainersNeedsUpdate:Z

    if-nez v1, :cond_28

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    .line 195
    invoke-virtual {v1}, Landroid/window/TaskFragmentParentInfo;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Configuration;->diffPublicOnly(Landroid/content/res/Configuration;)I

    move-result v1

    if-nez v1, :cond_28

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    .line 196
    invoke-virtual {v1}, Landroid/window/TaskFragmentParentInfo;->getDisplayId()I

    move-result v1

    invoke-virtual {p1}, Landroid/window/TaskFragmentParentInfo;->getDisplayId()I

    move-result v3

    if-eq v1, v3, :cond_29

    :cond_28
    const/4 v2, 0x1

    .line 194
    :cond_29
    return v2
.end method

.method updateTaskFragmentParentInfo(Landroid/window/TaskFragmentParentInfo;)V
    .registers 2
    .param p1, "info"    # Landroid/window/TaskFragmentParentInfo;

    .line 173
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskContainer;->mInfo:Landroid/window/TaskFragmentParentInfo;

    .line 174
    return-void
.end method

.method updateTopSplitContainerForDivider(Landroidx/window/extensions/embedding/DividerPresenter;Ljava/util/List;)V
    .registers 10
    .param p1, "dividerPresenter"    # Landroidx/window/extensions/embedding/DividerPresenter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/embedding/DividerPresenter;",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;",
            ">;)V"
        }
    .end annotation

    .line 523
    .local p2, "outContainersToFinish":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingSplitContainer()Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v0

    .line 524
    .local v0, "topSplitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    if-nez v0, :cond_7

    .line 525
    return-void

    .line 527
    :cond_7
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    .line 528
    .local v1, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/DividerPresenter;->calculateNewSplitRatio()F

    move-result v2

    .line 532
    .local v2, "newRatio":F
    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v2, v3

    const/4 v4, 0x0

    if-nez v3, :cond_3c

    .line 533
    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_36

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/window/extensions/embedding/SplitContainer;

    .line 534
    .local v5, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    if-ne v1, v6, :cond_35

    .line 535
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    invoke-interface {p2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 537
    .end local v5    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    :cond_35
    goto :goto_1c

    .line 541
    :cond_36
    const/4 v3, 0x1

    iput-boolean v3, p0, Landroidx/window/extensions/embedding/TaskContainer;->mPlaceholderRuleSuppressed:Z

    .line 543
    iput-object v4, p0, Landroidx/window/extensions/embedding/TaskContainer;->mOverrideSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    .line 544
    return-void

    .line 548
    :cond_3c
    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-nez v3, :cond_49

    .line 549
    new-instance v3, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;

    invoke-direct {v3}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;-><init>()V

    .line 551
    .local v3, "newSplitType":Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    iput-object v4, p0, Landroidx/window/extensions/embedding/TaskContainer;->mOverrideSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    goto :goto_50

    .line 554
    .end local v3    # "newSplitType":Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    :cond_49
    new-instance v3, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    invoke-direct {v3, v2}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;-><init>(F)V

    iput-object v3, p0, Landroidx/window/extensions/embedding/TaskContainer;->mOverrideSplitType:Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    .line 556
    .restart local v3    # "newSplitType":Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    :goto_50
    iget-object v4, p0, Landroidx/window/extensions/embedding/TaskContainer;->mSplitContainers:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_56
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/window/extensions/embedding/SplitContainer;

    .line 557
    .restart local v5    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    if-ne v1, v6, :cond_6b

    .line 558
    invoke-static {v5, v3}, Landroidx/window/extensions/embedding/TaskContainer;->updateDefaultSplitAttributes(Landroidx/window/extensions/embedding/SplitContainer;Landroidx/window/extensions/embedding/SplitAttributes$SplitType;)V

    .line 560
    .end local v5    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    :cond_6b
    goto :goto_56

    .line 561
    :cond_6c
    return-void
.end method
