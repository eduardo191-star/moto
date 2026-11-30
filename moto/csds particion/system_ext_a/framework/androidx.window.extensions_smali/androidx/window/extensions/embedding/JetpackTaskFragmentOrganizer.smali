.class Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;
.super Landroid/window/TaskFragmentOrganizer;
.source "JetpackTaskFragmentOrganizer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer$TaskFragmentCallback;
    }
.end annotation


# instance fields
.field mAnimationController:Landroidx/window/extensions/embedding/TaskFragmentAnimationController;

.field private final mCallback:Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer$TaskFragmentCallback;

.field final mFragmentInfos:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/IBinder;",
            "Landroid/window/TaskFragmentInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/concurrent/Executor;Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer$TaskFragmentCallback;)V
    .registers 4
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer$TaskFragmentCallback;

    .line 87
    invoke-direct {p0, p1}, Landroid/window/TaskFragmentOrganizer;-><init>(Ljava/util/concurrent/Executor;)V

    .line 64
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mFragmentInfos:Ljava/util/Map;

    .line 88
    iput-object p2, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mCallback:Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer$TaskFragmentCallback;

    .line 89
    return-void
.end method

.method private static createAnimationParamsOrDefault(Landroidx/window/extensions/embedding/SplitAttributes;)Landroid/window/TaskFragmentAnimationParams;
    .registers 5
    .param p0, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 391
    if-nez p0, :cond_5

    .line 392
    sget-object v0, Landroid/window/TaskFragmentAnimationParams;->DEFAULT:Landroid/window/TaskFragmentAnimationParams;

    return-object v0

    .line 394
    :cond_5
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getAnimationBackground()Landroidx/window/extensions/embedding/AnimationBackground;

    move-result-object v0

    .line 395
    .local v0, "animationBackground":Landroidx/window/extensions/embedding/AnimationBackground;
    instance-of v1, v0, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;

    if-eqz v1, :cond_22

    move-object v1, v0

    check-cast v1, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;

    .line 396
    .local v1, "colorBackground":Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;
    new-instance v2, Landroid/window/TaskFragmentAnimationParams$Builder;

    invoke-direct {v2}, Landroid/window/TaskFragmentAnimationParams$Builder;-><init>()V

    .line 397
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;->getColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/window/TaskFragmentAnimationParams$Builder;->setAnimationBackgroundColor(I)Landroid/window/TaskFragmentAnimationParams$Builder;

    move-result-object v2

    .line 398
    invoke-virtual {v2}, Landroid/window/TaskFragmentAnimationParams$Builder;->build()Landroid/window/TaskFragmentAnimationParams;

    move-result-object v2

    .line 396
    return-object v2

    .line 400
    .end local v1    # "colorBackground":Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;
    :cond_22
    sget-object v1, Landroid/window/TaskFragmentAnimationParams;->DEFAULT:Landroid/window/TaskFragmentAnimationParams;

    return-object v1
.end method

.method private createTaskFragmentAndReparentActivity(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/graphics/Rect;ILandroid/app/Activity;)V
    .registers 15
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "ownerToken"    # Landroid/os/IBinder;
    .param p4, "relBounds"    # Landroid/graphics/Rect;
    .param p5, "windowingMode"    # I
    .param p6, "activity"    # Landroid/app/Activity;

    .line 240
    invoke-virtual {p6}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v7

    .line 241
    .local v7, "reparentActivityToken":Landroid/os/IBinder;
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move-object v6, v7

    invoke-virtual/range {v0 .. v6}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/graphics/Rect;ILandroid/os/IBinder;)V

    .line 243
    invoke-virtual {p1, p2, v7}, Landroid/window/WindowContainerTransaction;->reparentActivityToTaskFragment(Landroid/os/IBinder;Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 244
    return-void
.end method


# virtual methods
.method clearAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V
    .registers 3
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;

    .line 274
    invoke-virtual {p1, p2}, Landroid/window/WindowContainerTransaction;->clearAdjacentTaskFragments(Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 275
    return-void
.end method

.method createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/graphics/Rect;I)V
    .registers 13
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "ownerToken"    # Landroid/os/IBinder;
    .param p4, "relBounds"    # Landroid/graphics/Rect;
    .param p5, "windowingMode"    # I

    .line 200
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v6}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/graphics/Rect;ILandroid/os/IBinder;)V

    .line 202
    return-void
.end method

.method createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/graphics/Rect;ILandroid/os/IBinder;)V
    .registers 9
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "ownerToken"    # Landroid/os/IBinder;
    .param p4, "relBounds"    # Landroid/graphics/Rect;
    .param p5, "windowingMode"    # I
    .param p6, "pairedActivityToken"    # Landroid/os/IBinder;

    .line 214
    new-instance v0, Landroid/window/TaskFragmentCreationParams$Builder;

    .line 215
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->getOrganizerToken()Landroid/window/TaskFragmentOrganizerToken;

    move-result-object v1

    invoke-direct {v0, v1, p2, p3}, Landroid/window/TaskFragmentCreationParams$Builder;-><init>(Landroid/window/TaskFragmentOrganizerToken;Landroid/os/IBinder;Landroid/os/IBinder;)V

    .line 216
    invoke-virtual {v0, p4}, Landroid/window/TaskFragmentCreationParams$Builder;->setInitialRelativeBounds(Landroid/graphics/Rect;)Landroid/window/TaskFragmentCreationParams$Builder;

    move-result-object v0

    .line 217
    invoke-virtual {v0, p5}, Landroid/window/TaskFragmentCreationParams$Builder;->setWindowingMode(I)Landroid/window/TaskFragmentCreationParams$Builder;

    move-result-object v0

    .line 218
    invoke-virtual {v0, p6}, Landroid/window/TaskFragmentCreationParams$Builder;->setPairedActivityToken(Landroid/os/IBinder;)Landroid/window/TaskFragmentCreationParams$Builder;

    move-result-object v0

    .line 219
    invoke-virtual {v0}, Landroid/window/TaskFragmentCreationParams$Builder;->build()Landroid/window/TaskFragmentCreationParams;

    move-result-object v0

    .line 220
    .local v0, "fragmentOptions":Landroid/window/TaskFragmentCreationParams;
    invoke-virtual {p0, p1, v0}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentCreationParams;)V

    .line 221
    return-void
.end method

.method createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentCreationParams;)V
    .registers 6
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentOptions"    # Landroid/window/TaskFragmentCreationParams;

    .line 225
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mFragmentInfos:Ljava/util/Map;

    invoke-virtual {p2}, Landroid/window/TaskFragmentCreationParams;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 230
    invoke-virtual {p1, p2}, Landroid/window/WindowContainerTransaction;->createTaskFragment(Landroid/window/TaskFragmentCreationParams;)Landroid/window/WindowContainerTransaction;

    .line 231
    return-void

    .line 226
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an existing TaskFragment with fragmentToken="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 228
    invoke-virtual {p2}, Landroid/window/TaskFragmentCreationParams;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method deleteTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V
    .registers 3
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;

    .line 345
    invoke-virtual {p1, p2}, Landroid/window/WindowContainerTransaction;->deleteTaskFragment(Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 346
    return-void
.end method

.method expandActivity(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/app/Activity;)V
    .registers 11
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "activity"    # Landroid/app/Activity;

    .line 187
    nop

    .line 188
    invoke-virtual {p3}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v3

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 187
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->createTaskFragmentAndReparentActivity(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/graphics/Rect;ILandroid/app/Activity;)V

    .line 190
    sget-object v0, Landroid/window/TaskFragmentAnimationParams;->DEFAULT:Landroid/window/TaskFragmentAnimationParams;

    invoke-virtual {p0, p1, p2, v0}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/window/TaskFragmentAnimationParams;)V

    .line 191
    return-void
.end method

.method expandTaskFragment(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 173
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    .line 174
    .local v0, "fragmentToken":Landroid/os/IBinder;
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, p1, v0, v1}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->resizeTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/graphics/Rect;)V

    .line 175
    invoke-virtual {p0, p1, v0}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->clearAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    .line 176
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->updateWindowingMode(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;I)V

    .line 177
    sget-object v1, Landroid/window/TaskFragmentAnimationParams;->DEFAULT:Landroid/window/TaskFragmentAnimationParams;

    invoke-virtual {p0, p1, v0, v1}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/window/TaskFragmentAnimationParams;)V

    .line 178
    return-void
.end method

.method public onTransactionReady(Landroid/window/TaskFragmentTransaction;)V
    .registers 3
    .param p1, "transaction"    # Landroid/window/TaskFragmentTransaction;

    .line 386
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mCallback:Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer$TaskFragmentCallback;

    invoke-interface {v0, p1}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer$TaskFragmentCallback;->onTransactionReady(Landroid/window/TaskFragmentTransaction;)V

    .line 387
    return-void
.end method

.method overrideSplitAnimation()V
    .registers 2

    .line 104
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mAnimationController:Landroidx/window/extensions/embedding/TaskFragmentAnimationController;

    if-nez v0, :cond_b

    .line 105
    new-instance v0, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;

    invoke-direct {v0, p0}, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;-><init>(Landroid/window/TaskFragmentOrganizer;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mAnimationController:Landroidx/window/extensions/embedding/TaskFragmentAnimationController;

    .line 107
    :cond_b
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mAnimationController:Landroidx/window/extensions/embedding/TaskFragmentAnimationController;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->registerRemoteAnimations()V

    .line 108
    return-void
.end method

.method removeTaskFragmentInfo(Landroid/window/TaskFragmentInfo;)V
    .registers 4
    .param p1, "taskFragmentInfo"    # Landroid/window/TaskFragmentInfo;

    .line 381
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mFragmentInfos:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/window/TaskFragmentInfo;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    return-void
.end method

.method reorderTaskFragmentToFront(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;

    .line 350
    new-instance v0, Landroid/window/TaskFragmentOperation$Builder;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Landroid/window/TaskFragmentOperation$Builder;-><init>(I)V

    .line 351
    invoke-virtual {v0}, Landroid/window/TaskFragmentOperation$Builder;->build()Landroid/window/TaskFragmentOperation;

    move-result-object v0

    .line 352
    .local v0, "operation":Landroid/window/TaskFragmentOperation;
    invoke-virtual {p1, p2, v0}, Landroid/window/WindowContainerTransaction;->addTaskFragmentOperation(Landroid/os/IBinder;Landroid/window/TaskFragmentOperation;)Landroid/window/WindowContainerTransaction;

    .line 353
    return-void
.end method

.method resizeTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/graphics/Rect;)V
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "relBounds"    # Landroid/graphics/Rect;

    .line 306
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mFragmentInfos:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 310
    if-nez p3, :cond_10

    .line 311
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    move-object p3, v0

    .line 313
    :cond_10
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mFragmentInfos:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->getToken()Landroid/window/WindowContainerToken;

    move-result-object v0

    invoke-virtual {p1, v0, p3}, Landroid/window/WindowContainerTransaction;->setRelativeBounds(Landroid/window/WindowContainerToken;Landroid/graphics/Rect;)Landroid/window/WindowContainerTransaction;

    .line 314
    return-void

    .line 307
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t find an existing TaskFragment with fragmentToken="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method setAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primary"    # Landroid/os/IBinder;
    .param p3, "secondary"    # Landroid/os/IBinder;
    .param p4, "adjacentParams"    # Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;

    .line 268
    invoke-virtual {p1, p2, p3, p4}, Landroid/window/WindowContainerTransaction;->setAdjacentTaskFragments(Landroid/os/IBinder;Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)Landroid/window/WindowContainerTransaction;

    .line 269
    return-void
.end method

.method setAdjacentTaskFragmentsWithRule(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitRule;)V
    .registers 9
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primary"    # Landroid/os/IBinder;
    .param p3, "secondary"    # Landroid/os/IBinder;
    .param p4, "splitRule"    # Landroidx/window/extensions/embedding/SplitRule;

    .line 252
    const/4 v0, 0x0

    .line 253
    .local v0, "adjacentParams":Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;
    nop

    .line 254
    invoke-static {p4}, Landroidx/window/extensions/embedding/SplitContainer;->shouldFinishSecondaryWithPrimary(Landroidx/window/extensions/embedding/SplitRule;)Z

    move-result v1

    .line 255
    .local v1, "finishSecondaryWithPrimary":Z
    nop

    .line 256
    invoke-static {p4}, Landroidx/window/extensions/embedding/SplitContainer;->shouldFinishPrimaryWithSecondary(Landroidx/window/extensions/embedding/SplitRule;)Z

    move-result v2

    .line 257
    .local v2, "finishPrimaryWithSecondary":Z
    if-nez v1, :cond_f

    if-eqz v2, :cond_1b

    .line 258
    :cond_f
    new-instance v3, Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;

    invoke-direct {v3}, Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;-><init>()V

    move-object v0, v3

    .line 259
    invoke-virtual {v0, v1}, Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;->setShouldDelayPrimaryLastActivityRemoval(Z)V

    .line 260
    invoke-virtual {v0, v2}, Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;->setShouldDelaySecondaryLastActivityRemoval(Z)V

    .line 262
    :cond_1b
    invoke-virtual {p0, p1, p2, p3, v0}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->setAdjacentTaskFragments(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;)V

    .line 263
    return-void
.end method

.method setCompanionTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;)V
    .registers 4
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primary"    # Landroid/os/IBinder;
    .param p3, "secondary"    # Landroid/os/IBinder;

    .line 301
    invoke-virtual {p1, p2, p3}, Landroid/window/WindowContainerTransaction;->setCompanionTaskFragment(Landroid/os/IBinder;Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 302
    return-void
.end method

.method setCompanionTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitRule;Z)V
    .registers 9
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primary"    # Landroid/os/IBinder;
    .param p3, "secondary"    # Landroid/os/IBinder;
    .param p4, "splitRule"    # Landroidx/window/extensions/embedding/SplitRule;
    .param p5, "isStacked"    # Z

    .line 281
    if-eqz p5, :cond_c

    .line 282
    nop

    .line 283
    invoke-static {p4}, Landroidx/window/extensions/embedding/SplitContainer;->getFinishPrimaryWithSecondaryBehavior(Landroidx/window/extensions/embedding/SplitRule;)I

    move-result v0

    .line 282
    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitContainer;->shouldFinishAssociatedContainerWhenStacked(I)Z

    move-result v0

    .local v0, "finishPrimaryWithSecondary":Z
    goto :goto_10

    .line 285
    .end local v0    # "finishPrimaryWithSecondary":Z
    :cond_c
    invoke-static {p4}, Landroidx/window/extensions/embedding/SplitContainer;->shouldFinishPrimaryWithSecondary(Landroidx/window/extensions/embedding/SplitRule;)Z

    move-result v0

    .line 287
    .restart local v0    # "finishPrimaryWithSecondary":Z
    :goto_10
    const/4 v1, 0x0

    if-eqz v0, :cond_15

    move-object v2, p3

    goto :goto_16

    :cond_15
    move-object v2, v1

    :goto_16
    invoke-virtual {p0, p1, p2, v2}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->setCompanionTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;)V

    .line 290
    if-eqz p5, :cond_25

    .line 291
    nop

    .line 292
    invoke-static {p4}, Landroidx/window/extensions/embedding/SplitContainer;->getFinishSecondaryWithPrimaryBehavior(Landroidx/window/extensions/embedding/SplitRule;)I

    move-result v2

    .line 291
    invoke-static {v2}, Landroidx/window/extensions/embedding/SplitContainer;->shouldFinishAssociatedContainerWhenStacked(I)Z

    move-result v2

    .local v2, "finishSecondaryWithPrimary":Z
    goto :goto_29

    .line 294
    .end local v2    # "finishSecondaryWithPrimary":Z
    :cond_25
    invoke-static {p4}, Landroidx/window/extensions/embedding/SplitContainer;->shouldFinishSecondaryWithPrimary(Landroidx/window/extensions/embedding/SplitRule;)Z

    move-result v2

    .line 296
    .restart local v2    # "finishSecondaryWithPrimary":Z
    :goto_29
    if-eqz v2, :cond_2c

    move-object v1, p2

    :cond_2c
    invoke-virtual {p0, p1, p3, v1}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->setCompanionTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;)V

    .line 297
    return-void
.end method

.method setTaskFragmentDimOnTask(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Z)V
    .registers 6
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "dimOnTask"    # Z

    .line 371
    new-instance v0, Landroid/window/TaskFragmentOperation$Builder;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/window/TaskFragmentOperation$Builder;-><init>(I)V

    .line 372
    invoke-virtual {v0, p3}, Landroid/window/TaskFragmentOperation$Builder;->setBooleanValue(Z)Landroid/window/TaskFragmentOperation$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/window/TaskFragmentOperation$Builder;->build()Landroid/window/TaskFragmentOperation;

    move-result-object v0

    .line 373
    .local v0, "operation":Landroid/window/TaskFragmentOperation;
    invoke-virtual {p1, p2, v0}, Landroid/window/WindowContainerTransaction;->addTaskFragmentOperation(Landroid/os/IBinder;Landroid/window/TaskFragmentOperation;)Landroid/window/WindowContainerTransaction;

    .line 374
    return-void
.end method

.method setTaskFragmentIsolatedNavigation(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Z)V
    .registers 6
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "isolatedNav"    # Z

    .line 357
    new-instance v0, Landroid/window/TaskFragmentOperation$Builder;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Landroid/window/TaskFragmentOperation$Builder;-><init>(I)V

    .line 358
    invoke-virtual {v0, p3}, Landroid/window/TaskFragmentOperation$Builder;->setBooleanValue(Z)Landroid/window/TaskFragmentOperation$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/window/TaskFragmentOperation$Builder;->build()Landroid/window/TaskFragmentOperation;

    move-result-object v0

    .line 359
    .local v0, "operation":Landroid/window/TaskFragmentOperation;
    invoke-virtual {p1, p2, v0}, Landroid/window/WindowContainerTransaction;->addTaskFragmentOperation(Landroid/os/IBinder;Landroid/window/TaskFragmentOperation;)Landroid/window/WindowContainerTransaction;

    .line 360
    return-void
.end method

.method setTaskFragmentPinned(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Z)V
    .registers 6
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "pinned"    # Z

    .line 364
    new-instance v0, Landroid/window/TaskFragmentOperation$Builder;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, Landroid/window/TaskFragmentOperation$Builder;-><init>(I)V

    .line 365
    invoke-virtual {v0, p3}, Landroid/window/TaskFragmentOperation$Builder;->setBooleanValue(Z)Landroid/window/TaskFragmentOperation$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/window/TaskFragmentOperation$Builder;->build()Landroid/window/TaskFragmentOperation;

    move-result-object v0

    .line 366
    .local v0, "operation":Landroid/window/TaskFragmentOperation;
    invoke-virtual {p1, p2, v0}, Landroid/window/WindowContainerTransaction;->addTaskFragmentOperation(Landroid/os/IBinder;Landroid/window/TaskFragmentOperation;)Landroid/window/WindowContainerTransaction;

    .line 367
    return-void
.end method

.method startActivityToSide(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/graphics/Rect;Landroid/app/Activity;Landroid/os/IBinder;Landroid/graphics/Rect;Landroid/content/Intent;Landroid/os/Bundle;Landroidx/window/extensions/embedding/SplitRule;ILandroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 29
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "launchingFragmentToken"    # Landroid/os/IBinder;
    .param p3, "launchingRelBounds"    # Landroid/graphics/Rect;
    .param p4, "launchingActivity"    # Landroid/app/Activity;
    .param p5, "secondaryFragmentToken"    # Landroid/os/IBinder;
    .param p6, "secondaryRelBounds"    # Landroid/graphics/Rect;
    .param p7, "activityIntent"    # Landroid/content/Intent;
    .param p8, "activityOptions"    # Landroid/os/Bundle;
    .param p9, "rule"    # Landroidx/window/extensions/embedding/SplitRule;
    .param p10, "windowingMode"    # I
    .param p11, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 132
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p5

    move/from16 v11, p10

    move-object/from16 v12, p11

    invoke-virtual/range {p4 .. p4}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v13

    .line 135
    .local v13, "ownerToken":Landroid/os/IBinder;
    iget-object v0, v7, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mFragmentInfos:Ljava/util/Map;

    invoke-interface {v0, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 136
    invoke-virtual/range {p0 .. p3}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->resizeTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/graphics/Rect;)V

    .line 137
    invoke-virtual {v7, v8, v9, v11}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->updateWindowingMode(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;I)V

    goto :goto_2f

    .line 139
    :cond_1f
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object v3, v13

    move-object/from16 v4, p3

    move/from16 v5, p10

    move-object/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->createTaskFragmentAndReparentActivity(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/graphics/Rect;ILandroid/app/Activity;)V

    .line 142
    :goto_2f
    invoke-virtual {v7, v8, v9, v12}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 145
    new-instance v0, Landroid/window/TaskFragmentCreationParams$Builder;

    .line 146
    invoke-virtual/range {p0 .. p0}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->getOrganizerToken()Landroid/window/TaskFragmentOrganizerToken;

    move-result-object v1

    invoke-direct {v0, v1, v10, v13}, Landroid/window/TaskFragmentCreationParams$Builder;-><init>(Landroid/window/TaskFragmentOrganizerToken;Landroid/os/IBinder;Landroid/os/IBinder;)V

    .line 147
    move-object/from16 v6, p6

    invoke-virtual {v0, v6}, Landroid/window/TaskFragmentCreationParams$Builder;->setInitialRelativeBounds(Landroid/graphics/Rect;)Landroid/window/TaskFragmentCreationParams$Builder;

    move-result-object v0

    .line 148
    invoke-virtual {v0, v11}, Landroid/window/TaskFragmentCreationParams$Builder;->setWindowingMode(I)Landroid/window/TaskFragmentCreationParams$Builder;

    move-result-object v0

    .line 153
    invoke-virtual {v0, v9}, Landroid/window/TaskFragmentCreationParams$Builder;->setPairedPrimaryFragmentToken(Landroid/os/IBinder;)Landroid/window/TaskFragmentCreationParams$Builder;

    move-result-object v0

    .line 154
    invoke-virtual {v0}, Landroid/window/TaskFragmentCreationParams$Builder;->build()Landroid/window/TaskFragmentCreationParams;

    move-result-object v14

    .line 155
    .local v14, "fragmentOptions":Landroid/window/TaskFragmentCreationParams;
    invoke-virtual {v7, v8, v14}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentCreationParams;)V

    .line 156
    invoke-virtual {v7, v8, v10, v12}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 157
    move-object/from16 v15, p7

    move-object/from16 v5, p8

    invoke-virtual {v8, v10, v13, v15, v5}, Landroid/window/WindowContainerTransaction;->startActivityInTaskFragment(Landroid/os/IBinder;Landroid/os/IBinder;Landroid/content/Intent;Landroid/os/Bundle;)Landroid/window/WindowContainerTransaction;

    .line 161
    move-object/from16 v4, p9

    invoke-virtual {v7, v8, v9, v10, v4}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->setAdjacentTaskFragmentsWithRule(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitRule;)V

    .line 162
    const/16 v16, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p5

    move/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->setCompanionTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitRule;Z)V

    .line 164
    return-void
.end method

.method public unregisterOrganizer()V
    .registers 2

    .line 93
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mAnimationController:Landroidx/window/extensions/embedding/TaskFragmentAnimationController;

    if-eqz v0, :cond_c

    .line 94
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mAnimationController:Landroidx/window/extensions/embedding/TaskFragmentAnimationController;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentAnimationController;->unregisterRemoteAnimations()V

    .line 95
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mAnimationController:Landroidx/window/extensions/embedding/TaskFragmentAnimationController;

    .line 97
    :cond_c
    invoke-super {p0}, Landroid/window/TaskFragmentOrganizer;->unregisterOrganizer()V

    .line 98
    return-void
.end method

.method updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/window/TaskFragmentAnimationParams;)V
    .registers 6
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "animationParams"    # Landroid/window/TaskFragmentAnimationParams;

    .line 336
    new-instance v0, Landroid/window/TaskFragmentOperation$Builder;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Landroid/window/TaskFragmentOperation$Builder;-><init>(I)V

    .line 338
    invoke-virtual {v0, p3}, Landroid/window/TaskFragmentOperation$Builder;->setAnimationParams(Landroid/window/TaskFragmentAnimationParams;)Landroid/window/TaskFragmentOperation$Builder;

    move-result-object v0

    .line 339
    invoke-virtual {v0}, Landroid/window/TaskFragmentOperation$Builder;->build()Landroid/window/TaskFragmentOperation;

    move-result-object v0

    .line 340
    .local v0, "operation":Landroid/window/TaskFragmentOperation;
    invoke-virtual {p1, p2, v0}, Landroid/window/WindowContainerTransaction;->addTaskFragmentOperation(Landroid/os/IBinder;Landroid/window/TaskFragmentOperation;)Landroid/window/WindowContainerTransaction;

    .line 341
    return-void
.end method

.method updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 331
    invoke-static {p3}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->createAnimationParamsOrDefault(Landroidx/window/extensions/embedding/SplitAttributes;)Landroid/window/TaskFragmentAnimationParams;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->updateAnimationParams(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/window/TaskFragmentAnimationParams;)V

    .line 332
    return-void
.end method

.method updateTaskFragmentInfo(Landroid/window/TaskFragmentInfo;)V
    .registers 4
    .param p1, "taskFragmentInfo"    # Landroid/window/TaskFragmentInfo;

    .line 377
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mFragmentInfos:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/window/TaskFragmentInfo;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    return-void
.end method

.method updateWindowingMode(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;I)V
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
    .param p3, "windowingMode"    # I

    .line 318
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mFragmentInfos:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 322
    iget-object v0, p0, Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer;->mFragmentInfos:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/window/TaskFragmentInfo;

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->getToken()Landroid/window/WindowContainerToken;

    move-result-object v0

    invoke-virtual {p1, v0, p3}, Landroid/window/WindowContainerTransaction;->setWindowingMode(Landroid/window/WindowContainerToken;I)Landroid/window/WindowContainerTransaction;

    .line 323
    return-void

    .line 319
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t find an existing TaskFragment with fragmentToken="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
