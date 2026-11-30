.class Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;
.super Landroid/view/IRemoteAnimationRunner$Stub;
.source "TaskFragmentAnimationRunner.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TaskFragAnimationRunner"


# instance fields
.field private final mAnimationSpec:Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;

.field private mAnimator:Landroid/animation/Animator;

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$LE70dEawBMKDhe9tTdreLSwIug8(Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;)V
    .registers 1

    invoke-direct {p0}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->cancelAnimation()V

    return-void
.end method

.method public static synthetic $r8$lambda$SPBrqQX3-a2GrffCvvs3H8EuZeU(Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;I[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->lambda$onAnimationStart$0(I[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmAnimator(Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;Landroid/animation/Animator;)V
    .registers 2

    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimator:Landroid/animation/Animator;

    return-void
.end method

.method constructor <init>()V
    .registers 4

    .line 58
    invoke-direct {p0}, Landroid/view/IRemoteAnimationRunner$Stub;-><init>()V

    .line 59
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "androidx.window.extensions.embedding"

    const/4 v2, -0x4

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 61
    .local v0, "animationThread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 62
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getThreadHandler()Landroid/os/Handler;

    move-result-object v1

    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mHandler:Landroid/os/Handler;

    .line 63
    new-instance v1, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, v2}, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimationSpec:Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;

    .line 64
    return-void
.end method

.method private cancelAnimation()V
    .registers 2

    .line 104
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimator:Landroid/animation/Animator;

    if-nez v0, :cond_5

    .line 105
    return-void

    .line 107
    :cond_5
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 108
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimator:Landroid/animation/Animator;

    .line 109
    return-void
.end method

.method private createAnimationAdapters(I[Landroid/view/RemoteAnimationTarget;)Ljava/util/List;
    .registers 6
    .param p1, "transit"    # I
    .param p2, "targets"    # [Landroid/view/RemoteAnimationTarget;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Landroid/view/RemoteAnimationTarget;",
            ")",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;",
            ">;"
        }
    .end annotation

    .line 166
    sparse-switch p1, :sswitch_data_2c

    .line 176
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unhandled transit type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 174
    :sswitch_1c
    invoke-direct {p0, p2}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->createChangeAnimationAdapters([Landroid/view/RemoteAnimationTarget;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 172
    :sswitch_21
    invoke-direct {p0, p2}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->createCloseAnimationAdapters([Landroid/view/RemoteAnimationTarget;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 169
    :sswitch_26
    invoke-direct {p0, p2}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->createOpenAnimationAdapters([Landroid/view/RemoteAnimationTarget;)Ljava/util/List;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_2c
    .sparse-switch
        0x6 -> :sswitch_26
        0x7 -> :sswitch_21
        0x1c -> :sswitch_26
        0x1d -> :sswitch_21
        0x1e -> :sswitch_1c
    .end sparse-switch
.end method

.method private createAnimator(I[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)Landroid/animation/Animator;
    .registers 11
    .param p1, "transit"    # I
    .param p2, "targets"    # [Landroid/view/RemoteAnimationTarget;
    .param p3, "finishedCallback"    # Landroid/view/IRemoteAnimationFinishedCallback;

    .line 116
    nop

    .line 117
    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->createAnimationAdapters(I[Landroid/view/RemoteAnimationTarget;)Ljava/util/List;

    move-result-object v0

    .line 118
    .local v0, "adapters":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;>;"
    const-wide/16 v1, 0x0

    .line 119
    .local v1, "duration":J
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_20

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;

    .line 120
    .local v4, "adapter":Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->getDurationHint()J

    move-result-wide v5

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 121
    .end local v4    # "adapter":Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;
    goto :goto_b

    .line 122
    :cond_20
    const/4 v3, 0x2

    new-array v3, v3, [F

    fill-array-data v3, :array_3e

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    .line 123
    .local v3, "animator":Landroid/animation/ValueAnimator;
    invoke-virtual {v3, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 124
    new-instance v4, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0, v3}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 132
    new-instance v4, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$1;

    invoke-direct {v4, p0, v0, p3}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$1;-><init>(Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;Ljava/util/List;Landroid/view/IRemoteAnimationFinishedCallback;)V

    invoke-virtual {v3, v4}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 158
    return-object v3

    :array_3e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private createChangeAnimationAdapters([Landroid/view/RemoteAnimationTarget;)Ljava/util/List;
    .registers 11
    .param p1, "targets"    # [Landroid/view/RemoteAnimationTarget;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/view/RemoteAnimationTarget;",
            ")",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;",
            ">;"
        }
    .end annotation

    .line 256
    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->shouldUseJumpCutForChangeAnimation([Landroid/view/RemoteAnimationTarget;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 257
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 260
    :cond_c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 261
    .local v0, "adapters":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;>;"
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_14
    if-ge v3, v1, :cond_5e

    aget-object v4, p1, v3

    .line 262
    .local v4, "target":Landroid/view/RemoteAnimationTarget;
    iget v5, v4, Landroid/view/RemoteAnimationTarget;->mode:I

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-ne v5, v6, :cond_39

    .line 264
    iget-object v5, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimationSpec:Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;

    .line 265
    invoke-virtual {v5, v4}, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->createChangeBoundsChangeAnimations(Landroid/view/RemoteAnimationTarget;)[Landroid/view/animation/Animation;

    move-result-object v5

    .line 267
    .local v5, "animations":[Landroid/view/animation/Animation;
    new-instance v6, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter$SnapshotAdapter;

    aget-object v8, v5, v2

    invoke-direct {v6, v8, v4}, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter$SnapshotAdapter;-><init>(Landroid/view/animation/Animation;Landroid/view/RemoteAnimationTarget;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 270
    new-instance v6, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter$BoundsChangeAdapter;

    aget-object v7, v5, v7

    invoke-direct {v6, v7, v4}, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter$BoundsChangeAdapter;-><init>(Landroid/view/animation/Animation;Landroid/view/RemoteAnimationTarget;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 272
    goto :goto_5b

    .line 277
    .end local v5    # "animations":[Landroid/view/animation/Animation;
    :cond_39
    iget-boolean v5, v4, Landroid/view/RemoteAnimationTarget;->hasAnimatingParent:Z

    if-eqz v5, :cond_42

    .line 279
    invoke-static {v4}, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->createNoopAnimation(Landroid/view/RemoteAnimationTarget;)Landroid/view/animation/Animation;

    move-result-object v5

    .local v5, "animation":Landroid/view/animation/Animation;
    goto :goto_53

    .line 280
    .end local v5    # "animation":Landroid/view/animation/Animation;
    :cond_42
    iget v5, v4, Landroid/view/RemoteAnimationTarget;->mode:I

    if-ne v5, v7, :cond_4d

    .line 281
    iget-object v5, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimationSpec:Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;

    invoke-virtual {v5, v4}, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->createChangeBoundsCloseAnimation(Landroid/view/RemoteAnimationTarget;)Landroid/view/animation/Animation;

    move-result-object v5

    .restart local v5    # "animation":Landroid/view/animation/Animation;
    goto :goto_53

    .line 283
    .end local v5    # "animation":Landroid/view/animation/Animation;
    :cond_4d
    iget-object v5, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimationSpec:Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;

    invoke-virtual {v5, v4}, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->createChangeBoundsOpenAnimation(Landroid/view/RemoteAnimationTarget;)Landroid/view/animation/Animation;

    move-result-object v5

    .line 285
    .restart local v5    # "animation":Landroid/view/animation/Animation;
    :goto_53
    new-instance v6, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;

    invoke-direct {v6, v5, v4}, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;-><init>(Landroid/view/animation/Animation;Landroid/view/RemoteAnimationTarget;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 261
    .end local v4    # "target":Landroid/view/RemoteAnimationTarget;
    .end local v5    # "animation":Landroid/view/animation/Animation;
    :goto_5b
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 287
    :cond_5e
    return-object v0
.end method

.method private createCloseAnimationAdapters([Landroid/view/RemoteAnimationTarget;)Ljava/util/List;
    .registers 4
    .param p1, "targets"    # [Landroid/view/RemoteAnimationTarget;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/view/RemoteAnimationTarget;",
            ")",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;",
            ">;"
        }
    .end annotation

    .line 190
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimationSpec:Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;

    .line 191
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$$ExternalSyntheticLambda1;-><init>(Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;)V

    .line 190
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v1}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->createOpenCloseAnimationAdapters([Landroid/view/RemoteAnimationTarget;ZLjava/util/function/BiFunction;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private createOpenAnimationAdapters([Landroid/view/RemoteAnimationTarget;)Ljava/util/List;
    .registers 4
    .param p1, "targets"    # [Landroid/view/RemoteAnimationTarget;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/view/RemoteAnimationTarget;",
            ")",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;",
            ">;"
        }
    .end annotation

    .line 183
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimationSpec:Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;

    .line 184
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$$ExternalSyntheticLambda3;-><init>(Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;)V

    .line 183
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, v1}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->createOpenCloseAnimationAdapters([Landroid/view/RemoteAnimationTarget;ZLjava/util/function/BiFunction;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private createOpenCloseAnimationAdapter(Landroid/view/RemoteAnimationTarget;Ljava/util/function/BiFunction;Landroid/graphics/Rect;)Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;
    .registers 7
    .param p1, "target"    # Landroid/view/RemoteAnimationTarget;
    .param p3, "wholeAnimationBounds"    # Landroid/graphics/Rect;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/RemoteAnimationTarget;",
            "Ljava/util/function/BiFunction<",
            "Landroid/view/RemoteAnimationTarget;",
            "Landroid/graphics/Rect;",
            "Landroid/view/animation/Animation;",
            ">;",
            "Landroid/graphics/Rect;",
            ")",
            "Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;"
        }
    .end annotation

    .line 248
    .local p2, "animationProvider":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/view/animation/Animation;>;"
    invoke-interface {p2, p1, p3}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/animation/Animation;

    .line 249
    .local v0, "animation":Landroid/view/animation/Animation;
    new-instance v1, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;

    iget-object v2, p1, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    invoke-direct {v1, v0, p1, v2, p3}, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;-><init>(Landroid/view/animation/Animation;Landroid/view/RemoteAnimationTarget;Landroid/view/SurfaceControl;Landroid/graphics/Rect;)V

    return-object v1
.end method

.method private createOpenCloseAnimationAdapters([Landroid/view/RemoteAnimationTarget;ZLjava/util/function/BiFunction;)Ljava/util/List;
    .registers 14
    .param p1, "targets"    # [Landroid/view/RemoteAnimationTarget;
    .param p2, "isOpening"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/view/RemoteAnimationTarget;",
            "Z",
            "Ljava/util/function/BiFunction<",
            "Landroid/view/RemoteAnimationTarget;",
            "Landroid/graphics/Rect;",
            "Landroid/view/animation/Animation;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;",
            ">;"
        }
    .end annotation

    .line 204
    .local p3, "animationProvider":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<Landroid/view/RemoteAnimationTarget;Landroid/graphics/Rect;Landroid/view/animation/Animation;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 205
    .local v0, "openingTargets":Ljava/util/List;, "Ljava/util/List<Landroid/view/RemoteAnimationTarget;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 206
    .local v1, "closingTargets":Ljava/util/List;, "Ljava/util/List<Landroid/view/RemoteAnimationTarget;>;"
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 207
    .local v2, "openingWholeScreenBounds":Landroid/graphics/Rect;
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 208
    .local v3, "closingWholeScreenBounds":Landroid/graphics/Rect;
    array-length v4, p1

    const/4 v5, 0x0

    :goto_16
    if-ge v5, v4, :cond_38

    aget-object v6, p1, v5

    .line 209
    .local v6, "target":Landroid/view/RemoteAnimationTarget;
    iget v7, v6, Landroid/view/RemoteAnimationTarget;->mode:I

    const/4 v8, 0x1

    if-eq v7, v8, :cond_28

    .line 210
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    iget-object v7, v6, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v7}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    goto :goto_35

    .line 213
    :cond_28
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 214
    iget-object v7, v6, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    invoke-virtual {v3, v7}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 216
    iget-object v7, v6, Landroid/view/RemoteAnimationTarget;->startBounds:Landroid/graphics/Rect;

    invoke-virtual {v3, v7}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 208
    .end local v6    # "target":Landroid/view/RemoteAnimationTarget;
    :goto_35
    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    .line 222
    :cond_38
    const/16 v4, 0x3e8

    .line 223
    .local v4, "offsetLayer":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 224
    .local v5, "adapters":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_43
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/RemoteAnimationTarget;

    .line 225
    .local v7, "target":Landroid/view/RemoteAnimationTarget;
    invoke-direct {p0, v7, p3, v2}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->createOpenCloseAnimationAdapter(Landroid/view/RemoteAnimationTarget;Ljava/util/function/BiFunction;Landroid/graphics/Rect;)Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;

    move-result-object v8

    .line 227
    .local v8, "adapter":Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;
    if-eqz p2, :cond_5b

    .line 228
    add-int/lit8 v9, v4, 0x1

    .end local v4    # "offsetLayer":I
    .local v9, "offsetLayer":I
    invoke-virtual {v8, v4}, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->overrideLayer(I)V

    move v4, v9

    .line 230
    .end local v9    # "offsetLayer":I
    .restart local v4    # "offsetLayer":I
    :cond_5b
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 231
    .end local v7    # "target":Landroid/view/RemoteAnimationTarget;
    .end local v8    # "adapter":Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;
    goto :goto_43

    .line 232
    :cond_5f
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_63
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/RemoteAnimationTarget;

    .line 233
    .restart local v7    # "target":Landroid/view/RemoteAnimationTarget;
    invoke-direct {p0, v7, p3, v3}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->createOpenCloseAnimationAdapter(Landroid/view/RemoteAnimationTarget;Ljava/util/function/BiFunction;Landroid/graphics/Rect;)Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;

    move-result-object v8

    .line 235
    .restart local v8    # "adapter":Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;
    if-nez p2, :cond_7b

    .line 236
    add-int/lit8 v9, v4, 0x1

    .end local v4    # "offsetLayer":I
    .restart local v9    # "offsetLayer":I
    invoke-virtual {v8, v4}, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->overrideLayer(I)V

    move v4, v9

    .line 238
    .end local v9    # "offsetLayer":I
    .restart local v4    # "offsetLayer":I
    :cond_7b
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    .end local v7    # "target":Landroid/view/RemoteAnimationTarget;
    .end local v8    # "adapter":Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;
    goto :goto_63

    .line 240
    :cond_7f
    return-object v5
.end method

.method static synthetic lambda$createAnimator$1(Ljava/util/List;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;)V
    .registers 8
    .param p0, "adapters"    # Ljava/util/List;
    .param p1, "animator"    # Landroid/animation/ValueAnimator;
    .param p2, "anim"    # Landroid/animation/ValueAnimator;

    .line 126
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 127
    .local v0, "t":Landroid/view/SurfaceControl$Transaction;
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;

    .line 128
    .local v2, "adapter":Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getCurrentPlayTime()J

    move-result-wide v3

    invoke-virtual {v2, v0, v3, v4}, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->onAnimationUpdate(Landroid/view/SurfaceControl$Transaction;J)V

    .line 129
    .end local v2    # "adapter":Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;
    goto :goto_9

    .line 130
    :cond_1d
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 131
    return-void
.end method

.method private synthetic lambda$onAnimationStart$0(I[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .registers 4
    .param p1, "transit"    # I
    .param p2, "apps"    # [Landroid/view/RemoteAnimationTarget;
    .param p3, "finishedCallback"    # Landroid/view/IRemoteAnimationFinishedCallback;

    .line 82
    invoke-direct {p0, p1, p2, p3}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->startAnimation(I[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V

    return-void
.end method

.method private shouldUseJumpCutForChangeAnimation([Landroid/view/RemoteAnimationTarget;)Z
    .registers 10
    .param p1, "targets"    # [Landroid/view/RemoteAnimationTarget;

    .line 298
    const/4 v0, 0x0

    .line 299
    .local v0, "hasOpeningWindow":Z
    const/4 v1, 0x0

    .line 300
    .local v1, "hasClosingWindow":Z
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_5
    const/4 v5, 0x1

    if-ge v4, v2, :cond_21

    aget-object v6, p1, v4

    .line 301
    .local v6, "target":Landroid/view/RemoteAnimationTarget;
    iget-boolean v7, v6, Landroid/view/RemoteAnimationTarget;->hasAnimatingParent:Z

    if-eqz v7, :cond_f

    .line 302
    goto :goto_1e

    .line 304
    :cond_f
    iget v7, v6, Landroid/view/RemoteAnimationTarget;->mode:I

    if-nez v7, :cond_15

    move v7, v5

    goto :goto_16

    :cond_15
    move v7, v3

    :goto_16
    or-int/2addr v0, v7

    .line 305
    iget v7, v6, Landroid/view/RemoteAnimationTarget;->mode:I

    if-ne v7, v5, :cond_1c

    goto :goto_1d

    :cond_1c
    move v5, v3

    :goto_1d
    or-int/2addr v1, v5

    .line 300
    .end local v6    # "target":Landroid/view/RemoteAnimationTarget;
    :goto_1e
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 307
    :cond_21
    if-eqz v0, :cond_26

    if-eqz v1, :cond_26

    move v3, v5

    :cond_26
    return v3
.end method

.method private startAnimation(I[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .registers 6
    .param p1, "transit"    # I
    .param p2, "targets"    # [Landroid/view/RemoteAnimationTarget;
    .param p3, "finishedCallback"    # Landroid/view/IRemoteAnimationFinishedCallback;

    .line 94
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_10

    .line 95
    const-string v0, "TaskFragAnimationRunner"

    const-string v1, "start new animation when the previous one is not finished yet."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 98
    :cond_10
    invoke-direct {p0, p1, p2, p3}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->createAnimator(I[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimator:Landroid/animation/Animator;

    .line 99
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    .line 100
    return-void
.end method


# virtual methods
.method public onAnimationCancelled()V
    .registers 3

    .line 87
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$$ExternalSyntheticLambda4;-><init>(Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 88
    return-void
.end method

.method public onAnimationStart(I[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V
    .registers 8
    .param p1, "transit"    # I
    .param p2, "apps"    # [Landroid/view/RemoteAnimationTarget;
    .param p3, "wallpapers"    # [Landroid/view/RemoteAnimationTarget;
    .param p4, "nonApps"    # [Landroid/view/RemoteAnimationTarget;
    .param p5, "finishedCallback"    # Landroid/view/IRemoteAnimationFinishedCallback;

    .line 75
    array-length v0, p3

    if-nez v0, :cond_11

    array-length v0, p4

    if-nez v0, :cond_11

    .line 82
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2, p5}, Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner$$ExternalSyntheticLambda2;-><init>(Landroidx/window/extensions/embedding/TaskFragmentAnimationRunner;I[Landroid/view/RemoteAnimationTarget;Landroid/view/IRemoteAnimationFinishedCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 83
    return-void

    .line 76
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "TaskFragment shouldn\'t handle animation withwallpaper or non-app windows."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
