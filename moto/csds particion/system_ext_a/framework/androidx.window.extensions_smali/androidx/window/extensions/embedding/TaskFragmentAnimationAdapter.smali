.class Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;
.super Ljava/lang/Object;
.source "TaskFragmentAnimationAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter$BoundsChangeAdapter;,
        Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter$SnapshotAdapter;
    }
.end annotation


# static fields
.field private static final LAYER_NO_OVERRIDE:I = -0x1


# instance fields
.field final mAnimation:Landroid/view/animation/Animation;

.field private final mContentBounds:Landroid/graphics/Rect;

.field private final mContentRelOffset:Landroid/graphics/Point;

.field private mIsFirstFrame:Z

.field final mLeash:Landroid/view/SurfaceControl;

.field final mMatrix:[F

.field private mOverrideLayer:I

.field final mRect:Landroid/graphics/Rect;

.field final mTarget:Landroid/view/RemoteAnimationTarget;

.field final mTransformation:Landroid/view/animation/Transformation;

.field final mVecs:[F

.field private final mWholeAnimationBounds:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Landroid/view/animation/Animation;Landroid/view/RemoteAnimationTarget;)V
    .registers 5
    .param p1, "animation"    # Landroid/view/animation/Animation;
    .param p2, "target"    # Landroid/view/RemoteAnimationTarget;

    .line 78
    iget-object v0, p2, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    iget-object v1, p2, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    invoke-direct {p0, p1, p2, v0, v1}, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;-><init>(Landroid/view/animation/Animation;Landroid/view/RemoteAnimationTarget;Landroid/view/SurfaceControl;Landroid/graphics/Rect;)V

    .line 79
    return-void
.end method

.method constructor <init>(Landroid/view/animation/Animation;Landroid/view/RemoteAnimationTarget;Landroid/view/SurfaceControl;Landroid/graphics/Rect;)V
    .registers 11
    .param p1, "animation"    # Landroid/view/animation/Animation;
    .param p2, "target"    # Landroid/view/RemoteAnimationTarget;
    .param p3, "leash"    # Landroid/view/SurfaceControl;
    .param p4, "wholeAnimationBounds"    # Landroid/graphics/Rect;

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mWholeAnimationBounds:Landroid/graphics/Rect;

    .line 59
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentBounds:Landroid/graphics/Rect;

    .line 62
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentRelOffset:Landroid/graphics/Point;

    .line 65
    new-instance v0, Landroid/view/animation/Transformation;

    invoke-direct {v0}, Landroid/view/animation/Transformation;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mTransformation:Landroid/view/animation/Transformation;

    .line 67
    const/16 v0, 0x9

    new-array v0, v0, [F

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mMatrix:[F

    .line 69
    const/4 v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mVecs:[F

    .line 71
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mRect:Landroid/graphics/Rect;

    .line 73
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mIsFirstFrame:Z

    .line 74
    const/4 v1, -0x1

    iput v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mOverrideLayer:I

    .line 89
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mAnimation:Landroid/view/animation/Animation;

    .line 90
    iput-object p2, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mTarget:Landroid/view/RemoteAnimationTarget;

    .line 91
    iput-object p3, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mLeash:Landroid/view/SurfaceControl;

    .line 92
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mWholeAnimationBounds:Landroid/graphics/Rect;

    invoke-virtual {v1, p4}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 93
    iget v1, p2, Landroid/view/RemoteAnimationTarget;->mode:I

    if-ne v1, v0, :cond_6c

    .line 97
    iget-object v0, p2, Landroid/view/RemoteAnimationTarget;->startBounds:Landroid/graphics/Rect;

    .line 98
    .local v0, "startBounds":Landroid/graphics/Rect;
    iget-object v1, p2, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    .line 99
    .local v1, "endBounds":Landroid/graphics/Rect;
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentBounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 100
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentRelOffset:Landroid/graphics/Point;

    iget-object v3, p2, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    iget-object v4, p2, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Point;->set(II)V

    .line 101
    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentRelOffset:Landroid/graphics/Point;

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget v4, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v4

    iget v4, v0, Landroid/graphics/Rect;->top:I

    iget v5, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v4, v5

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Point;->offset(II)V

    .line 104
    .end local v0    # "startBounds":Landroid/graphics/Rect;
    .end local v1    # "endBounds":Landroid/graphics/Rect;
    goto :goto_80

    .line 105
    :cond_6c
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentBounds:Landroid/graphics/Rect;

    iget-object v1, p2, Landroid/view/RemoteAnimationTarget;->screenSpaceBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 106
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentRelOffset:Landroid/graphics/Point;

    iget-object v1, p2, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget-object v2, p2, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Point;->set(II)V

    .line 108
    :goto_80
    return-void
.end method


# virtual methods
.method final getDurationHint()J
    .registers 3

    .line 170
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mAnimation:Landroid/view/animation/Animation;

    invoke-virtual {v0}, Landroid/view/animation/Animation;->computeDurationHint()J

    move-result-wide v0

    return-wide v0
.end method

.method final onAnimationEnd(Landroid/view/SurfaceControl$Transaction;)V
    .registers 4
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 166
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mAnimation:Landroid/view/animation/Animation;

    invoke-virtual {v0}, Landroid/view/animation/Animation;->getDuration()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->onAnimationUpdate(Landroid/view/SurfaceControl$Transaction;J)V

    .line 167
    return-void
.end method

.method final onAnimationUpdate(Landroid/view/SurfaceControl$Transaction;J)V
    .registers 8
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;
    .param p2, "currentPlayTime"    # J

    .line 120
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mIsFirstFrame:Z

    if-eqz v0, :cond_18

    .line 121
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mLeash:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v0}, Landroid/view/SurfaceControl$Transaction;->show(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 122
    iget v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mOverrideLayer:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_15

    .line 123
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mLeash:Landroid/view/SurfaceControl;

    iget v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mOverrideLayer:I

    invoke-virtual {p1, v0, v1}, Landroid/view/SurfaceControl$Transaction;->setLayer(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    .line 125
    :cond_15
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mIsFirstFrame:Z

    .line 129
    :cond_18
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mAnimation:Landroid/view/animation/Animation;

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mAnimation:Landroid/view/animation/Animation;

    invoke-virtual {v1}, Landroid/view/animation/Animation;->getDuration()J

    move-result-wide v1

    invoke-static {p2, p3, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mTransformation:Landroid/view/animation/Transformation;

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/animation/Animation;->getTransformation(JLandroid/view/animation/Transformation;)Z

    .line 131
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Choreographer;->getVsyncId()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/view/SurfaceControl$Transaction;->setFrameTimelineVsync(J)Landroid/view/SurfaceControl$Transaction;

    .line 132
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->onAnimationUpdateInner(Landroid/view/SurfaceControl$Transaction;)V

    .line 133
    return-void
.end method

.method onAnimationUpdateInner(Landroid/view/SurfaceControl$Transaction;)V
    .registers 9
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 138
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mTransformation:Landroid/view/animation/Transformation;

    invoke-virtual {v0}, Landroid/view/animation/Transformation;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentRelOffset:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentRelOffset:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 139
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mLeash:Landroid/view/SurfaceControl;

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mTransformation:Landroid/view/animation/Transformation;

    invoke-virtual {v1}, Landroid/view/animation/Transformation;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    iget-object v2, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mMatrix:[F

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/SurfaceControl$Transaction;->setMatrix(Landroid/view/SurfaceControl;Landroid/graphics/Matrix;[F)Landroid/view/SurfaceControl$Transaction;

    .line 140
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mLeash:Landroid/view/SurfaceControl;

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mTransformation:Landroid/view/animation/Transformation;

    invoke-virtual {v1}, Landroid/view/animation/Transformation;->getAlpha()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/view/SurfaceControl$Transaction;->setAlpha(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 144
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mMatrix:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 145
    .local v0, "positionX":I
    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mMatrix:[F

    const/4 v2, 0x5

    aget v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 146
    .local v1, "positionY":I
    new-instance v2, Landroid/graphics/Rect;

    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentBounds:Landroid/graphics/Rect;

    invoke-direct {v2, v3}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 147
    .local v2, "cropRect":Landroid/graphics/Rect;
    iget-object v3, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentRelOffset:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    sub-int v3, v0, v3

    iget-object v4, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mContentRelOffset:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    sub-int v4, v1, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Rect;->offset(II)V

    .line 150
    iget v3, v2, Landroid/graphics/Rect;->left:I

    .line 151
    .local v3, "offsetX":I
    iget v4, v2, Landroid/graphics/Rect;->top:I

    .line 154
    .local v4, "offsetY":I
    iget-object v5, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mWholeAnimationBounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v5}, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z

    move-result v5

    if-nez v5, :cond_65

    .line 156
    iget-object v5, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mLeash:Landroid/view/SurfaceControl;

    const/4 v6, 0x0

    invoke-virtual {p1, v5, v6}, Landroid/view/SurfaceControl$Transaction;->setAlpha(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 160
    :cond_65
    neg-int v5, v3

    neg-int v6, v4

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Rect;->offset(II)V

    .line 161
    iget-object v5, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mLeash:Landroid/view/SurfaceControl;

    invoke-virtual {p1, v5, v2}, Landroid/view/SurfaceControl$Transaction;->setCrop(Landroid/view/SurfaceControl;Landroid/graphics/Rect;)Landroid/view/SurfaceControl$Transaction;

    .line 162
    return-void
.end method

.method final overrideLayer(I)V
    .registers 2
    .param p1, "layer"    # I

    .line 115
    iput p1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationAdapter;->mOverrideLayer:I

    .line 116
    return-void
.end method
