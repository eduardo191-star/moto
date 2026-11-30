.class Landroidx/window/extensions/embedding/DividerPresenter;
.super Ljava/lang/Object;
.source "DividerPresenter.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;,
        Landroidx/window/extensions/embedding/DividerPresenter$Properties;,
        Landroidx/window/extensions/embedding/DividerPresenter$Renderer;
    }
.end annotation


# static fields
.field static final DEFAULT_DIVIDER_WIDTH_DP:I = 0x18

.field static final DEFAULT_MAX_RATIO:F = 0.65f

.field static final DEFAULT_MIN_RATIO:F = 0.35f

.field private static final DEFAULT_PRIMARY_VEIL_COLOR:Landroid/graphics/Color;

.field private static final DEFAULT_SECONDARY_VEIL_COLOR:Landroid/graphics/Color;

.field private static final DIVIDER_LAYER:I = 0x1

.field static final FLING_ANIMATION_DURATION:I = 0xfa

.field static final FLING_ANIMATION_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field static final MIN_DISMISS_VELOCITY_DP_PER_SECOND:I = 0x258

.field static final MIN_FLING_VELOCITY_DP_PER_SECOND:I = 0x190

.field static final RATIO_EXPANDED_PRIMARY:F = 1.0f

.field static final RATIO_EXPANDED_SECONDARY:F = 0.0f

.field private static final VEIL_LAYER:I = 0x0

.field private static final WINDOW_NAME:Ljava/lang/String; = "AE Divider"


# instance fields
.field private final mCallbackExecutor:Ljava/util/concurrent/Executor;

.field mDecorSurfaceOwner:Landroid/os/IBinder;

.field private mDividerPosition:I

.field private final mDragEventCallback:Landroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;

.field private final mLock:Ljava/lang/Object;

.field mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

.field mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

.field private final mTaskId:I

.field mVelocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method public static synthetic $r8$lambda$RPF652m-pnngVvOuaz6zHf7mPPg(Landroidx/window/extensions/embedding/DividerPresenter;Landroid/view/SurfaceControl$Transaction;Landroid/window/WindowContainerTransaction;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/DividerPresenter;->lambda$onDraggingEnd$3(Landroid/view/SurfaceControl$Transaction;Landroid/window/WindowContainerTransaction;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z1hJjcuOZmiJFO5_iLUSpDm4YEQ(Landroidx/window/extensions/embedding/DividerPresenter;Landroid/view/SurfaceControl$Transaction;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter;->lambda$onStartDragging$1(Landroid/view/SurfaceControl$Transaction;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mj0JiwqvAfi51JBhldfxE2fIuR0(Landroidx/window/extensions/embedding/DividerPresenter;Landroid/view/SurfaceControl$Transaction;Landroid/window/WindowContainerTransaction;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/DividerPresenter;->lambda$onStartDragging$0(Landroid/view/SurfaceControl$Transaction;Landroid/window/WindowContainerTransaction;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qhBTcczD-N5QM6HhRvQfGxEIK2E(Landroidx/window/extensions/embedding/DividerPresenter;Landroid/view/SurfaceControl$Transaction;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter;->lambda$onDraggingEnd$4(Landroid/view/SurfaceControl$Transaction;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zPpW0hqrwQxaI9JjZieqYz0r8Qg(Landroidx/window/extensions/embedding/DividerPresenter;Landroid/animation/ValueAnimator;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter;->lambda$getFlingAnimator$2(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Landroidx/window/extensions/embedding/DividerPresenter;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monDraggingEnd(Landroidx/window/extensions/embedding/DividerPresenter;)V
    .registers 1

    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter;->onDraggingEnd()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_PRIMARY_VEIL_COLOR()Landroid/graphics/Color;
    .registers 1

    sget-object v0, Landroidx/window/extensions/embedding/DividerPresenter;->DEFAULT_PRIMARY_VEIL_COLOR:Landroid/graphics/Color;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_SECONDARY_VEIL_COLOR()Landroid/graphics/Color;
    .registers 1

    sget-object v0, Landroidx/window/extensions/embedding/DividerPresenter;->DEFAULT_SECONDARY_VEIL_COLOR:Landroid/graphics/Color;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgetDividerWidthPx(Landroidx/window/extensions/embedding/DividerAttributes;)I
    .registers 1

    invoke-static {p0}, Landroidx/window/extensions/embedding/DividerPresenter;->getDividerWidthPx(Landroidx/window/extensions/embedding/DividerAttributes;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 97
    const/high16 v0, -0x1000000

    invoke-static {v0}, Landroid/graphics/Color;->valueOf(I)Landroid/graphics/Color;

    move-result-object v0

    sput-object v0, Landroidx/window/extensions/embedding/DividerPresenter;->DEFAULT_PRIMARY_VEIL_COLOR:Landroid/graphics/Color;

    .line 98
    const v0, -0x777778

    invoke-static {v0}, Landroid/graphics/Color;->valueOf(I)Landroid/graphics/Color;

    move-result-object v0

    sput-object v0, Landroidx/window/extensions/embedding/DividerPresenter;->DEFAULT_SECONDARY_VEIL_COLOR:Landroid/graphics/Color;

    .line 107
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e4ccccd    # 0.2f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3ecccccd    # 0.4f

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Landroidx/window/extensions/embedding/DividerPresenter;->FLING_ANIMATION_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method constructor <init>(ILandroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;Ljava/util/concurrent/Executor;)V
    .registers 5
    .param p1, "taskId"    # I
    .param p2, "dragEventCallback"    # Landroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;
    .param p3, "callbackExecutor"    # Ljava/util/concurrent/Executor;

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mLock:Ljava/lang/Object;

    .line 174
    iput p1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mTaskId:I

    .line 175
    iput-object p2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDragEventCallback:Landroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;

    .line 176
    iput-object p3, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 177
    return-void
.end method

.method static calculateDividerPosition(Landroid/view/MotionEvent;Landroid/graphics/Rect;ILandroidx/window/extensions/embedding/DividerAttributes;ZII)I
    .registers 11
    .param p0, "event"    # Landroid/view/MotionEvent;
    .param p1, "taskBounds"    # Landroid/graphics/Rect;
    .param p2, "dividerWidthPx"    # I
    .param p3, "dividerAttributes"    # Landroidx/window/extensions/embedding/DividerAttributes;
    .param p4, "isVerticalSplit"    # Z
    .param p5, "minPosition"    # I
    .param p6, "maxPosition"    # I

    .line 790
    if-eqz p4, :cond_b

    .line 791
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    iget v1, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v1

    goto :goto_13

    .line 792
    :cond_b
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    float-to-int v0, v0

    iget v1, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, v1

    :goto_13
    nop

    .line 796
    .local v0, "touchPositionInTaskSpace":I
    div-int/lit8 v1, p2, 0x2

    sub-int v1, v0, v1

    .line 801
    .local v1, "dividerPosition":I
    invoke-static {p3}, Landroidx/window/extensions/embedding/DividerPresenter;->isDraggingToFullscreenAllowed(Landroidx/window/extensions/embedding/DividerAttributes;)Z

    move-result v2

    if-nez v2, :cond_23

    .line 802
    int-to-long v2, v1

    invoke-static {v2, v3, p5, p6}, Ljava/lang/Math;->clamp(JII)I

    move-result v1

    .line 804
    :cond_23
    return v1
.end method

.method private calculateMaxPosition()I
    .registers 6

    .line 817
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    .line 818
    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v1

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v2}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerAttributes(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v2

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v3

    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v4}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsReversedLayout(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v4

    .line 817
    invoke-static {v0, v1, v2, v3, v4}, Landroidx/window/extensions/embedding/DividerPresenter;->calculateMaxPosition(Landroid/graphics/Rect;ILandroidx/window/extensions/embedding/DividerAttributes;ZZ)I

    move-result v0

    return v0
.end method

.method static calculateMaxPosition(Landroid/graphics/Rect;ILandroidx/window/extensions/embedding/DividerAttributes;ZZ)I
    .registers 9
    .param p0, "taskBounds"    # Landroid/graphics/Rect;
    .param p1, "dividerWidthPx"    # I
    .param p2, "dividerAttributes"    # Landroidx/window/extensions/embedding/DividerAttributes;
    .param p3, "isVerticalSplit"    # Z
    .param p4, "isReversedLayout"    # Z

    .line 845
    if-eqz p3, :cond_8

    .line 846
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    sub-int/2addr v0, p1

    goto :goto_d

    .line 847
    :cond_8
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v0

    sub-int/2addr v0, p1

    :goto_d
    nop

    .line 848
    .local v0, "usableSize":I
    if-eqz p4, :cond_19

    .line 849
    int-to-float v1, v0

    int-to-float v2, v0

    invoke-virtual {p2}, Landroidx/window/extensions/embedding/DividerAttributes;->getPrimaryMinRatio()F

    move-result v3

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    goto :goto_1f

    .line 850
    :cond_19
    int-to-float v1, v0

    invoke-virtual {p2}, Landroidx/window/extensions/embedding/DividerAttributes;->getPrimaryMaxRatio()F

    move-result v2

    mul-float/2addr v1, v2

    :goto_1f
    float-to-int v1, v1

    .line 848
    return v1
.end method

.method private calculateMinPosition()I
    .registers 6

    .line 809
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    .line 810
    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v1

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v2}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerAttributes(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v2

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v3

    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v4}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsReversedLayout(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v4

    .line 809
    invoke-static {v0, v1, v2, v3, v4}, Landroidx/window/extensions/embedding/DividerPresenter;->calculateMinPosition(Landroid/graphics/Rect;ILandroidx/window/extensions/embedding/DividerAttributes;ZZ)I

    move-result v0

    return v0
.end method

.method static calculateMinPosition(Landroid/graphics/Rect;ILandroidx/window/extensions/embedding/DividerAttributes;ZZ)I
    .registers 9
    .param p0, "taskBounds"    # Landroid/graphics/Rect;
    .param p1, "dividerWidthPx"    # I
    .param p2, "dividerAttributes"    # Landroidx/window/extensions/embedding/DividerAttributes;
    .param p3, "isVerticalSplit"    # Z
    .param p4, "isReversedLayout"    # Z

    .line 830
    if-eqz p3, :cond_8

    .line 831
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    sub-int/2addr v0, p1

    goto :goto_d

    .line 832
    :cond_8
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v0

    sub-int/2addr v0, p1

    :goto_d
    nop

    .line 833
    .local v0, "usableSize":I
    if-eqz p4, :cond_19

    .line 834
    int-to-float v1, v0

    int-to-float v2, v0

    invoke-virtual {p2}, Landroidx/window/extensions/embedding/DividerAttributes;->getPrimaryMaxRatio()F

    move-result v3

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    goto :goto_1f

    .line 835
    :cond_19
    int-to-float v1, v0

    invoke-virtual {p2}, Landroidx/window/extensions/embedding/DividerAttributes;->getPrimaryMinRatio()F

    move-result v2

    mul-float/2addr v1, v2

    :goto_1f
    float-to-int v1, v1

    .line 833
    return v1
.end method

.method static calculateNewSplitRatio(ILandroid/graphics/Rect;IZZIIZ)F
    .registers 12
    .param p0, "dividerPosition"    # I
    .param p1, "taskBounds"    # Landroid/graphics/Rect;
    .param p2, "dividerWidthPx"    # I
    .param p3, "isVerticalSplit"    # Z
    .param p4, "isReversedLayout"    # Z
    .param p5, "minPosition"    # I
    .param p6, "maxPosition"    # I
    .param p7, "isDraggingToFullscreenAllowed"    # Z

    .line 908
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p7, :cond_12

    .line 912
    const/4 v1, 0x0

    if-ge p0, p5, :cond_c

    .line 913
    if-eqz p4, :cond_a

    goto :goto_b

    :cond_a
    move v0, v1

    :goto_b
    return v0

    .line 915
    :cond_c
    if-le p0, p6, :cond_17

    .line 916
    if-eqz p4, :cond_11

    move v0, v1

    :cond_11
    return v0

    .line 919
    :cond_12
    int-to-long v1, p0

    invoke-static {v1, v2, p5, p6}, Ljava/lang/Math;->clamp(JII)I

    move-result p0

    .line 922
    :cond_17
    if-eqz p3, :cond_1f

    .line 923
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    sub-int/2addr v1, p2

    goto :goto_24

    .line 924
    :cond_1f
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    sub-int/2addr v1, p2

    :goto_24
    nop

    .line 927
    .local v1, "usableSize":I
    if-eqz p3, :cond_38

    .line 928
    if-eqz p4, :cond_31

    .line 929
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    add-int v3, p0, p2

    sub-int/2addr v2, v3

    goto :goto_32

    .line 930
    :cond_31
    move v2, p0

    :goto_32
    nop

    .line 931
    .local v2, "newPrimaryWidth":I
    int-to-float v3, v2

    mul-float/2addr v3, v0

    int-to-float v0, v1

    div-float/2addr v3, v0

    .line 932
    .end local v2    # "newPrimaryWidth":I
    .local v3, "newRatio":F
    goto :goto_48

    .line 933
    .end local v3    # "newRatio":F
    :cond_38
    if-eqz p4, :cond_42

    .line 934
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    add-int v3, p0, p2

    sub-int/2addr v2, v3

    goto :goto_43

    .line 935
    :cond_42
    move v2, p0

    :goto_43
    nop

    .line 936
    .local v2, "newPrimaryHeight":I
    int-to-float v3, v2

    mul-float/2addr v3, v0

    int-to-float v0, v1

    div-float/2addr v3, v0

    .line 938
    .end local v2    # "newPrimaryHeight":I
    .restart local v3    # "newRatio":F
    :goto_48
    return v3
.end method

.method private static convertDpToPixel(I)I
    .registers 5
    .param p0, "dp"    # I

    .line 393
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getApplication()Landroid/app/Application;

    move-result-object v0

    .line 395
    .local v0, "applicationContext":Landroid/content/Context;
    int-to-float v1, p0

    .line 398
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 395
    const/4 v3, 0x1

    invoke-static {v3, v1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    return v1
.end method

.method private createOrMoveDecorSurfaceLocked(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 318
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDecorSurfaceOwner:Landroid/os/IBinder;

    .line 319
    new-instance v0, Landroid/window/TaskFragmentOperation$Builder;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Landroid/window/TaskFragmentOperation$Builder;-><init>(I)V

    .line 321
    invoke-virtual {v0}, Landroid/window/TaskFragmentOperation$Builder;->build()Landroid/window/TaskFragmentOperation;

    move-result-object v0

    .line 322
    .local v0, "operation":Landroid/window/TaskFragmentOperation;
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDecorSurfaceOwner:Landroid/os/IBinder;

    invoke-virtual {p1, v1, v0}, Landroid/window/WindowContainerTransaction;->addTaskFragmentOperation(Landroid/os/IBinder;Landroid/window/TaskFragmentOperation;)Landroid/window/WindowContainerTransaction;

    .line 323
    return-void
.end method

.method private static dividerPositionForFling(IIIF)I
    .registers 6
    .param p0, "dividerPosition"    # I
    .param p1, "minPosition"    # I
    .param p2, "maxPosition"    # I
    .param p3, "velocity"    # F

    .line 742
    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    if-gez v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 743
    .local v0, "isBackwardDirection":Z
    :goto_8
    if-eqz v0, :cond_10

    .line 744
    if-ge p0, p2, :cond_e

    move v1, p1

    goto :goto_f

    :cond_e
    move v1, p2

    :goto_f
    return v1

    .line 746
    :cond_10
    if-le p0, p1, :cond_14

    move v1, p2

    goto :goto_15

    :cond_14
    move v1, p1

    :goto_15
    return v1
.end method

.method private dividerPositionForSnapPoints(IF)I
    .registers 15
    .param p1, "dividerPosition"    # I
    .param p2, "velocity"    # F

    .line 681
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 682
    .local v0, "taskBounds":Landroid/graphics/Rect;
    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter;->calculateMinPosition()I

    move-result v8

    .line 683
    .local v8, "minPosition":I
    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter;->calculateMaxPosition()I

    move-result v9

    .line 684
    .local v9, "maxPosition":I
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 685
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v2}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v2

    sub-int/2addr v1, v2

    move v4, v1

    goto :goto_35

    .line 686
    :cond_29
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v2}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v2

    sub-int/2addr v1, v2

    move v4, v1

    :goto_35
    nop

    .line 688
    .local v4, "fullyExpandedPosition":I
    invoke-static {}, Landroidx/window/extensions/embedding/DividerPresenter;->getDisplayDensity()F

    move-result v10

    .line 689
    .local v10, "displayDensity":F
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerAttributes(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v1

    .line 690
    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter;->isDraggingToFullscreenAllowed(Landroidx/window/extensions/embedding/DividerAttributes;)Z

    move-result v11

    .line 691
    .local v11, "isDraggingToFullscreenAllowed":Z
    move v1, p1

    move v2, v8

    move v3, v9

    move v5, p2

    move v6, v10

    move v7, v11

    invoke-static/range {v1 .. v7}, Landroidx/window/extensions/embedding/DividerPresenter;->dividerPositionWithPositionOptions(IIIIFFZ)I

    move-result v1

    return v1
.end method

.method static dividerPositionWithPositionOptions(IIIIFFZ)I
    .registers 12
    .param p0, "dividerPosition"    # I
    .param p1, "minPosition"    # I
    .param p2, "maxPosition"    # I
    .param p3, "fullyExpandedPosition"    # I
    .param p4, "velocity"    # F
    .param p5, "displayDensity"    # F
    .param p6, "isDraggingToFullscreenAllowed"    # Z

    .line 711
    const/4 v0, 0x0

    if-eqz p6, :cond_15

    .line 712
    const/high16 v1, 0x44160000    # 600.0f

    mul-float/2addr v1, p5

    .line 714
    .local v1, "minDismissVelocityPxPerSecond":F
    if-ge p0, p1, :cond_e

    neg-float v2, v1

    cmpg-float v2, p4, v2

    if-gez v2, :cond_e

    .line 715
    return v0

    .line 717
    :cond_e
    if-le p0, p2, :cond_15

    cmpl-float v2, p4, v1

    if-lez v2, :cond_15

    .line 718
    return p3

    .line 721
    .end local v1    # "minDismissVelocityPxPerSecond":F
    :cond_15
    const/high16 v1, 0x43c80000    # 400.0f

    mul-float/2addr v1, p5

    .line 723
    .local v1, "minFlingVelocityPxPerSecond":F
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v1

    if-ltz v2, :cond_25

    .line 724
    invoke-static {p0, p1, p2, p4}, Landroidx/window/extensions/embedding/DividerPresenter;->dividerPositionForFling(IIIF)I

    move-result v0

    return v0

    .line 727
    :cond_25
    if-lt p0, p1, :cond_2a

    if-gt p0, p2, :cond_2a

    .line 728
    return p0

    .line 730
    :cond_2a
    nop

    .line 732
    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eqz p6, :cond_3c

    .line 733
    const/4 v4, 0x4

    new-array v4, v4, [I

    aput v0, v4, v0

    aput p1, v4, v2

    aput p2, v4, v3

    const/4 v0, 0x3

    aput p3, v4, v0

    goto :goto_42

    .line 734
    :cond_3c
    new-array v4, v3, [I

    aput p1, v4, v0

    aput p2, v4, v2

    .line 730
    :goto_42
    invoke-static {p0, v4}, Landroidx/window/extensions/embedding/DividerPresenter;->snap(I[I)I

    move-result v0

    return v0
.end method

.method static getBoundsOffsetForDivider(ILandroidx/window/extensions/embedding/SplitAttributes$SplitType;I)I
    .registers 8
    .param p0, "dividerWidthPx"    # I
    .param p1, "splitType"    # Landroidx/window/extensions/embedding/SplitAttributes$SplitType;
    .param p2, "position"    # I

    .line 444
    instance-of v0, p1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;

    if-eqz v0, :cond_6

    .line 446
    const/4 v0, 0x0

    return v0

    .line 449
    :cond_6
    instance-of v0, p1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    if-eqz v0, :cond_15

    move-object v0, p1

    check-cast v0, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;

    .line 453
    .local v0, "splitRatio":Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;
    int-to-float v1, p0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;->getRatio()F

    move-result v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .local v1, "primaryOffset":I
    goto :goto_17

    .line 457
    .end local v0    # "splitRatio":Landroidx/window/extensions/embedding/SplitAttributes$SplitType$RatioSplitType;
    .end local v1    # "primaryOffset":I
    :cond_15
    div-int/lit8 v1, p0, 0x2

    .line 459
    .restart local v1    # "primaryOffset":I
    :goto_17
    sub-int v0, p0, v1

    .line 460
    .local v0, "secondaryOffset":I
    packed-switch p2, :pswitch_data_38

    .line 468
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown position:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 466
    :pswitch_35
    return v0

    .line 463
    :pswitch_36
    neg-int v2, v1

    return v2

    :pswitch_data_38
    .packed-switch 0x0
        :pswitch_36
        :pswitch_36
        :pswitch_35
        :pswitch_35
    .end packed-switch
.end method

.method static getBoundsOffsetForDivider(Landroidx/window/extensions/embedding/SplitAttributes;I)I
    .registers 5
    .param p0, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p1, "position"    # I

    .line 425
    invoke-static {}, Lcom/android/window/flags/Flags;->activityEmbeddingInteractiveDividerFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 426
    return v1

    .line 428
    :cond_8
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getDividerAttributes()Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v0

    .line 429
    .local v0, "dividerAttributes":Landroidx/window/extensions/embedding/DividerAttributes;
    if-nez v0, :cond_f

    .line 430
    return v1

    .line 432
    :cond_f
    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter;->getDividerWidthPx(Landroidx/window/extensions/embedding/DividerAttributes;)I

    move-result v1

    .line 433
    .local v1, "dividerWidthPx":I
    nop

    .line 435
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v2

    .line 433
    invoke-static {v1, v2, p1}, Landroidx/window/extensions/embedding/DividerPresenter;->getBoundsOffsetForDivider(ILandroidx/window/extensions/embedding/SplitAttributes$SplitType;I)I

    move-result v2

    return v2
.end method

.method static getContainerBackgroundColor(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/graphics/Color;)Landroid/graphics/Color;
    .registers 6
    .param p0, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p1, "defaultColor"    # Landroid/graphics/Color;

    .line 287
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v0

    .line 288
    .local v0, "activity":Landroid/app/Activity;
    if-nez v0, :cond_7

    .line 292
    return-object p1

    .line 295
    :cond_7
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 296
    .local v1, "drawable":Landroid/graphics/drawable/Drawable;
    instance-of v2, v1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v2, :cond_23

    move-object v2, v1

    check-cast v2, Landroid/graphics/drawable/ColorDrawable;

    .line 297
    .local v2, "colorDrawable":Landroid/graphics/drawable/ColorDrawable;
    invoke-virtual {v2}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v3

    invoke-static {v3}, Landroid/graphics/Color;->valueOf(I)Landroid/graphics/Color;

    move-result-object v3

    return-object v3

    .line 299
    .end local v2    # "colorDrawable":Landroid/graphics/drawable/ColorDrawable;
    :cond_23
    return-object p1
.end method

.method private static getDisplayDensity()F
    .registers 2

    .line 404
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getApplication()Landroid/app/Application;

    move-result-object v0

    .line 405
    .local v0, "applicationContext":Landroid/content/Context;
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    return v1
.end method

.method private static getDividerWidthPx(Landroidx/window/extensions/embedding/DividerAttributes;)I
    .registers 3
    .param p0, "dividerAttributes"    # Landroidx/window/extensions/embedding/DividerAttributes;

    .line 387
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/DividerAttributes;->getWidthDp()I

    move-result v0

    .line 388
    .local v0, "dividerWidthDp":I
    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter;->convertDpToPixel(I)I

    move-result v1

    return v1
.end method

.method static getInitialDividerPosition(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/graphics/Rect;IZZZ)I
    .registers 11
    .param p0, "primaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p1, "secondaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p2, "taskBounds"    # Landroid/graphics/Rect;
    .param p3, "dividerWidthPx"    # I
    .param p4, "isDraggableExpandType"    # Z
    .param p5, "isVerticalSplit"    # Z
    .param p6, "isReversedLayout"    # Z

    .line 355
    if-eqz p4, :cond_16

    .line 358
    if-eqz p5, :cond_a

    .line 359
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    sub-int/2addr v0, p3

    goto :goto_f

    .line 360
    :cond_a
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v0

    sub-int/2addr v0, p3

    :goto_f
    nop

    .line 361
    .local v0, "fullyExpandedPosition":I
    if-eqz p6, :cond_14

    move v1, v0

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    return v1

    .line 363
    .end local v0    # "fullyExpandedPosition":I
    :cond_16
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getLastRequestedBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 364
    .local v0, "primaryBounds":Landroid/graphics/Rect;
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getLastRequestedBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 365
    .local v1, "secondaryBounds":Landroid/graphics/Rect;
    if-eqz p5, :cond_29

    .line 366
    iget v2, v0, Landroid/graphics/Rect;->right:I

    iget v3, v1, Landroid/graphics/Rect;->right:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_31

    .line 367
    :cond_29
    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 365
    :goto_31
    return v2
.end method

.method static getValueAnimator(II)Landroid/animation/ValueAnimator;
    .registers 5
    .param p0, "prevDividerPosition"    # I
    .param p1, "snappedDividerPosition"    # I

    .line 636
    filled-new-array {p0, p1}, [I

    move-result-object v0

    .line 637
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 638
    const-wide/16 v1, 0xfa

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 639
    .local v0, "animator":Landroid/animation/ValueAnimator;
    sget-object v1, Landroidx/window/extensions/embedding/DividerPresenter;->FLING_ANIMATION_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 640
    return-object v0
.end method

.method private static isDraggingToFullscreenAllowed(Landroidx/window/extensions/embedding/DividerAttributes;)Z
    .registers 2
    .param p0, "dividerAttributes"    # Landroidx/window/extensions/embedding/DividerAttributes;

    .line 875
    const/4 v0, 0x0

    return v0
.end method

.method private static isVerticalSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z
    .registers 5
    .param p0, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 372
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getLayoutDirection()I

    move-result v0

    .line 373
    .local v0, "layoutDirection":I
    packed-switch v0, :pswitch_data_24

    .line 382
    :pswitch_7
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid layout direction:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 380
    :pswitch_20
    const/4 v1, 0x0

    return v1

    .line 377
    :pswitch_22
    const/4 v1, 0x1

    return v1

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_22
        :pswitch_22
        :pswitch_7
        :pswitch_22
        :pswitch_20
        :pswitch_20
    .end packed-switch
.end method

.method private synthetic lambda$getFlingAnimator$2(Landroid/animation/ValueAnimator;)V
    .registers 4
    .param p1, "animation"    # Landroid/animation/ValueAnimator;

    .line 612
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 613
    :try_start_3
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v1}, Landroidx/window/extensions/embedding/DividerPresenter;->updateDividerPosition(I)V

    .line 614
    monitor-exit v0

    .line 615
    return-void

    .line 614
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method private synthetic lambda$onDraggingEnd$3(Landroid/view/SurfaceControl$Transaction;Landroid/window/WindowContainerTransaction;)V
    .registers 6
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;
    .param p2, "wct"    # Landroid/window/WindowContainerTransaction;

    .line 664
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 665
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDecorSurfaceOwner:Landroid/os/IBinder;

    const/4 v2, 0x0

    invoke-static {p2, v1, v2, p1}, Landroidx/window/extensions/embedding/DividerPresenter;->setDecorSurfaceBoosted(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;ZLandroid/view/SurfaceControl$Transaction;)V

    .line 666
    monitor-exit v0

    .line 667
    return-void

    .line 666
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method private synthetic lambda$onDraggingEnd$4(Landroid/view/SurfaceControl$Transaction;)V
    .registers 5
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 661
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDragEventCallback:Landroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;

    iget v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mTaskId:I

    new-instance v2, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda3;-><init>(Landroidx/window/extensions/embedding/DividerPresenter;Landroid/view/SurfaceControl$Transaction;)V

    invoke-interface {v0, v1, v2}, Landroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;->onFinishDragging(ILandroidx/window/extensions/core/util/function/Consumer;)V

    .line 668
    return-void
.end method

.method private synthetic lambda$onStartDragging$0(Landroid/view/SurfaceControl$Transaction;Landroid/window/WindowContainerTransaction;)V
    .registers 6
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;
    .param p2, "wct"    # Landroid/window/WindowContainerTransaction;

    .line 568
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 569
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDecorSurfaceOwner:Landroid/os/IBinder;

    const/4 v2, 0x1

    invoke-static {p2, v1, v2, p1}, Landroidx/window/extensions/embedding/DividerPresenter;->setDecorSurfaceBoosted(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;ZLandroid/view/SurfaceControl$Transaction;)V

    .line 570
    monitor-exit v0

    .line 571
    return-void

    .line 570
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method private synthetic lambda$onStartDragging$1(Landroid/view/SurfaceControl$Transaction;)V
    .registers 4
    .param p1, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 566
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDragEventCallback:Landroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;

    new-instance v1, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda2;-><init>(Landroidx/window/extensions/embedding/DividerPresenter;Landroid/view/SurfaceControl$Transaction;)V

    invoke-interface {v0, v1}, Landroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;->onStartDragging(Landroidx/window/extensions/core/util/function/Consumer;)V

    .line 572
    return-void
.end method

.method private onDrag(Landroid/view/MotionEvent;)V
    .registers 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 577
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_9

    .line 578
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 580
    :cond_9
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$mupdateSurface(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;)V

    .line 581
    return-void
.end method

.method private onDraggingEnd()V
    .registers 4

    .line 653
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 654
    .local v0, "t":Landroid/view/SurfaceControl$Transaction;
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-static {v1, v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$mhideVeils(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;Landroid/view/SurfaceControl$Transaction;)V

    .line 660
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda0;-><init>(Landroidx/window/extensions/embedding/DividerPresenter;Landroid/view/SurfaceControl$Transaction;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 669
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$fputmIsDragging(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;Z)V

    .line 670
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$fgetmDragHandle(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-static {v2}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$fgetmIsDragging(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setPressed(Z)V

    .line 671
    return-void
.end method

.method private onFinishDragging(Landroid/view/MotionEvent;)V
    .registers 5
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 585
    const/4 v0, 0x0

    .line 586
    .local v0, "velocity":F
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_2c

    .line 587
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 588
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v2, 0x3e8

    invoke-virtual {v1, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 589
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 590
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v1

    goto :goto_26

    .line 591
    :cond_20
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v1

    :goto_26
    move v0, v1

    .line 592
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->recycle()V

    .line 595
    :cond_2c
    iget v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDividerPosition:I

    .line 596
    .local v1, "prevDividerPosition":I
    iget v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDividerPosition:I

    invoke-direct {p0, v2, v0}, Landroidx/window/extensions/embedding/DividerPresenter;->dividerPositionForSnapPoints(IF)I

    move-result v2

    iput v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDividerPosition:I

    .line 597
    iget v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDividerPosition:I

    if-eq v2, v1, :cond_44

    .line 598
    iget v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDividerPosition:I

    invoke-virtual {p0, v1, v2}, Landroidx/window/extensions/embedding/DividerPresenter;->getFlingAnimator(II)Landroid/animation/ValueAnimator;

    move-result-object v2

    .line 599
    .local v2, "animator":Landroid/animation/ValueAnimator;
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    .line 600
    .end local v2    # "animator":Landroid/animation/ValueAnimator;
    goto :goto_47

    .line 601
    :cond_44
    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter;->onDraggingEnd()V

    .line 603
    :goto_47
    return-void
.end method

.method private onStartDragging(Landroid/view/MotionEvent;)V
    .registers 5
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 552
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 553
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 555
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$fputmIsDragging(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;Z)V

    .line 556
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$fgetmDragHandle(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$fgetmIsDragging(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setPressed(Z)V

    .line 557
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$mupdateSurface(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;)V

    .line 561
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 562
    .local v0, "t":Landroid/view/SurfaceControl$Transaction;
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-static {v1, v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$mshowVeils(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;Landroid/view/SurfaceControl$Transaction;)V

    .line 565
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda1;-><init>(Landroidx/window/extensions/embedding/DividerPresenter;Landroid/view/SurfaceControl$Transaction;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 573
    return-void
.end method

.method private removeDecorSurfaceAndDivider(Landroid/window/WindowContainerTransaction;)V
    .registers 4
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;

    .line 327
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDecorSurfaceOwner:Landroid/os/IBinder;

    if-eqz v0, :cond_17

    .line 328
    new-instance v0, Landroid/window/TaskFragmentOperation$Builder;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Landroid/window/TaskFragmentOperation$Builder;-><init>(I)V

    .line 330
    invoke-virtual {v0}, Landroid/window/TaskFragmentOperation$Builder;->build()Landroid/window/TaskFragmentOperation;

    move-result-object v0

    .line 331
    .local v0, "operation":Landroid/window/TaskFragmentOperation;
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDecorSurfaceOwner:Landroid/os/IBinder;

    invoke-virtual {p1, v1, v0}, Landroid/window/WindowContainerTransaction;->addTaskFragmentOperation(Landroid/os/IBinder;Landroid/window/TaskFragmentOperation;)Landroid/window/WindowContainerTransaction;

    .line 332
    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDecorSurfaceOwner:Landroid/os/IBinder;

    .line 334
    .end local v0    # "operation":Landroid/window/TaskFragmentOperation;
    :cond_17
    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter;->removeDivider()V

    .line 335
    return-void
.end method

.method private removeDivider()V
    .registers 2

    .line 339
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    if-eqz v0, :cond_9

    .line 340
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->release()V

    .line 342
    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    .line 343
    iput-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    .line 344
    return-void
.end method

.method static sanitizeDividerAttributes(Landroidx/window/extensions/embedding/DividerAttributes;)Landroidx/window/extensions/embedding/DividerAttributes;
    .registers 6
    .param p0, "dividerAttributes"    # Landroidx/window/extensions/embedding/DividerAttributes;

    .line 485
    if-nez p0, :cond_4

    .line 486
    const/4 v0, 0x0

    return-object v0

    .line 488
    :cond_4
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/DividerAttributes;->getWidthDp()I

    move-result v0

    .line 489
    .local v0, "widthDp":I
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/DividerAttributes;->getPrimaryMinRatio()F

    move-result v1

    .line 490
    .local v1, "minRatio":F
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/DividerAttributes;->getPrimaryMaxRatio()F

    move-result v2

    .line 492
    .local v2, "maxRatio":F
    const/4 v3, -0x1

    if-ne v0, v3, :cond_15

    .line 493
    const/16 v0, 0x18

    .line 496
    :cond_15
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/DividerAttributes;->getDividerType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2c

    .line 498
    const/high16 v3, -0x40800000    # -1.0f

    cmpl-float v4, v1, v3

    if-nez v4, :cond_25

    .line 499
    const v1, 0x3eb33333    # 0.35f

    .line 501
    :cond_25
    cmpl-float v3, v2, v3

    if-nez v3, :cond_2c

    .line 502
    const v2, 0x3f266666    # 0.65f

    .line 506
    :cond_2c
    new-instance v3, Landroidx/window/extensions/embedding/DividerAttributes$Builder;

    invoke-direct {v3, p0}, Landroidx/window/extensions/embedding/DividerAttributes$Builder;-><init>(Landroidx/window/extensions/embedding/DividerAttributes;)V

    .line 507
    invoke-virtual {v3, v0}, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->setWidthDp(I)Landroidx/window/extensions/embedding/DividerAttributes$Builder;

    move-result-object v3

    .line 508
    invoke-virtual {v3, v1}, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->setPrimaryMinRatio(F)Landroidx/window/extensions/embedding/DividerAttributes$Builder;

    move-result-object v3

    .line 509
    invoke-virtual {v3, v2}, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->setPrimaryMaxRatio(F)Landroidx/window/extensions/embedding/DividerAttributes$Builder;

    move-result-object v3

    .line 510
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/DividerAttributes$Builder;->build()Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v3

    .line 506
    return-object v3
.end method

.method private static setDecorSurfaceBoosted(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;ZLandroid/view/SurfaceControl$Transaction;)V
    .registers 6
    .param p0, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p1, "decorSurfaceOwner"    # Landroid/os/IBinder;
    .param p2, "boosted"    # Z
    .param p3, "clientTransaction"    # Landroid/view/SurfaceControl$Transaction;

    .line 772
    if-nez p1, :cond_3

    .line 773
    return-void

    .line 775
    :cond_3
    new-instance v0, Landroid/window/TaskFragmentOperation$Builder;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Landroid/window/TaskFragmentOperation$Builder;-><init>(I)V

    .line 778
    invoke-virtual {v0, p2}, Landroid/window/TaskFragmentOperation$Builder;->setBooleanValue(Z)Landroid/window/TaskFragmentOperation$Builder;

    move-result-object v0

    .line 779
    invoke-virtual {v0, p3}, Landroid/window/TaskFragmentOperation$Builder;->setSurfaceTransaction(Landroid/view/SurfaceControl$Transaction;)Landroid/window/TaskFragmentOperation$Builder;

    move-result-object v0

    .line 780
    invoke-virtual {v0}, Landroid/window/TaskFragmentOperation$Builder;->build()Landroid/window/TaskFragmentOperation;

    move-result-object v0

    .line 775
    invoke-virtual {p0, p1, v0}, Landroid/window/WindowContainerTransaction;->addTaskFragmentOperation(Landroid/os/IBinder;Landroid/window/TaskFragmentOperation;)Landroid/window/WindowContainerTransaction;

    .line 782
    return-void
.end method

.method private static snap(I[I)I
    .registers 9
    .param p0, "dividerPosition"    # I
    .param p1, "possiblePositions"    # [I

    .line 755
    move v0, p0

    .line 756
    .local v0, "snappedPosition":I
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    .line 757
    .local v1, "minDistance":F
    array-length v2, p1

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v2, :cond_1a

    aget v4, p1, v3

    .line 758
    .local v4, "position":I
    sub-int v5, p0, v4

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    int-to-float v5, v5

    .line 759
    .local v5, "distance":F
    cmpg-float v6, v5, v1

    if-gez v6, :cond_17

    .line 760
    move v0, v4

    .line 761
    move v1, v5

    .line 757
    .end local v4    # "position":I
    .end local v5    # "distance":F
    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 764
    :cond_1a
    return v0
.end method

.method private updateDividerPosition(I)V
    .registers 3
    .param p1, "position"    # I

    .line 645
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-static {v0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$msetDividerPosition(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;I)V

    .line 646
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$mupdateSurface(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;)V

    .line 647
    return-void
.end method

.method private updateProperties(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)V
    .registers 6
    .param p1, "properties"    # Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    .line 258
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v0, p1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$smequalsForDivider(Landroidx/window/extensions/embedding/DividerPresenter$Properties;Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 259
    return-void

    .line 261
    :cond_9
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    .line 262
    .local v0, "previousProperties":Landroidx/window/extensions/embedding/DividerPresenter$Properties;
    iput-object p1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    .line 264
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    const/4 v2, 0x0

    if-nez v1, :cond_1c

    .line 266
    new-instance v1, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-direct {v1, v3, p0, v2}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;-><init>(Landroidx/window/extensions/embedding/DividerPresenter$Properties;Landroid/view/View$OnTouchListener;Landroidx/window/extensions/embedding/DividerPresenter$Renderer-IA;)V

    iput-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    goto :goto_4f

    .line 267
    :cond_1c
    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDecorSurface(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/view/SurfaceControl;

    move-result-object v1

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDecorSurface(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/view/SurfaceControl;

    move-result-object v3

    invoke-static {v1, v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$smareSameSurfaces(Landroid/view/SurfaceControl;Landroid/view/SurfaceControl;)Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDisplayId(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v1

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDisplayId(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v3

    if-eq v1, v3, :cond_39

    goto :goto_41

    .line 275
    :cond_39
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1, v2}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$mupdate(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;Landroidx/window/extensions/embedding/DividerPresenter$Properties;)V

    goto :goto_4f

    .line 271
    :cond_41
    :goto_41
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->release()V

    .line 272
    new-instance v1, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-direct {v1, v3, p0, v2}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;-><init>(Landroidx/window/extensions/embedding/DividerPresenter$Properties;Landroid/view/View$OnTouchListener;Landroidx/window/extensions/embedding/DividerPresenter$Renderer-IA;)V

    iput-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    .line 277
    :goto_4f
    return-void
.end method


# virtual methods
.method calculateNewSplitRatio()F
    .registers 10

    .line 858
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 859
    :try_start_3
    iget v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDividerPosition:I

    iget-object v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v2}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v2

    iget-object v2, v2, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    .line 861
    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget-object v3, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v3}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v3

    iget-object v4, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v4}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v4

    iget-object v5, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v5}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsReversedLayout(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v5

    .line 865
    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter;->calculateMinPosition()I

    move-result v6

    .line 866
    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter;->calculateMaxPosition()I

    move-result v7

    iget-object v8, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v8}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerAttributes(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v8

    .line 867
    invoke-static {v8}, Landroidx/window/extensions/embedding/DividerPresenter;->isDraggingToFullscreenAllowed(Landroidx/window/extensions/embedding/DividerAttributes;)Z

    move-result v8

    .line 859
    invoke-static/range {v1 .. v8}, Landroidx/window/extensions/embedding/DividerPresenter;->calculateNewSplitRatio(ILandroid/graphics/Rect;IZZIIZ)F

    move-result v1

    monitor-exit v0

    return v1

    .line 868
    :catchall_3b
    move-exception v1

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_3b

    throw v1
.end method

.method createOrMoveDecorSurface(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 310
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 311
    :try_start_3
    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/DividerPresenter;->createOrMoveDecorSurfaceLocked(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 312
    monitor-exit v0

    .line 313
    return-void

    .line 312
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method getFlingAnimator(II)Landroid/animation/ValueAnimator;
    .registers 5
    .param p1, "prevDividerPosition"    # I
    .param p2, "snappedDividerPosition"    # I

    .line 609
    nop

    .line 610
    invoke-static {p1, p2}, Landroidx/window/extensions/embedding/DividerPresenter;->getValueAnimator(II)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 611
    .local v0, "animator":Landroid/animation/ValueAnimator;
    new-instance v1, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Landroidx/window/extensions/embedding/DividerPresenter$$ExternalSyntheticLambda4;-><init>(Landroidx/window/extensions/embedding/DividerPresenter;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 616
    new-instance v1, Landroidx/window/extensions/embedding/DividerPresenter$1;

    invoke-direct {v1, p0}, Landroidx/window/extensions/embedding/DividerPresenter$1;-><init>(Landroidx/window/extensions/embedding/DividerPresenter;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 631
    return-object v0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 12
    .param p1, "view"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .line 515
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 516
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    if-eqz v1, :cond_60

    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    if-eqz v1, :cond_60

    .line 517
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmConfiguration(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v1, v1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v1}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 518
    .local v3, "taskBounds":Landroid/graphics/Rect;
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerWidthPx(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)I

    move-result v4

    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmDividerAttributes(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v5

    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mProperties:Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;->-$$Nest$fgetmIsVerticalSplit(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)Z

    move-result v6

    .line 521
    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter;->calculateMinPosition()I

    move-result v7

    invoke-direct {p0}, Landroidx/window/extensions/embedding/DividerPresenter;->calculateMaxPosition()I

    move-result v8

    .line 518
    move-object v2, p2

    invoke-static/range {v2 .. v8}, Landroidx/window/extensions/embedding/DividerPresenter;->calculateDividerPosition(Landroid/view/MotionEvent;Landroid/graphics/Rect;ILandroidx/window/extensions/embedding/DividerAttributes;ZII)I

    move-result v1

    iput v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDividerPosition:I

    .line 522
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mRenderer:Landroidx/window/extensions/embedding/DividerPresenter$Renderer;

    iget v2, p0, Landroidx/window/extensions/embedding/DividerPresenter;->mDividerPosition:I

    invoke-static {v1, v2}, Landroidx/window/extensions/embedding/DividerPresenter$Renderer;->-$$Nest$msetDividerPosition(Landroidx/window/extensions/embedding/DividerPresenter$Renderer;I)V

    .line 526
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-virtual {p2, v1, v2}, Landroid/view/MotionEvent;->setLocation(FF)V

    .line 527
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    .line 528
    .local v1, "action":I
    packed-switch v1, :pswitch_data_66

    goto :goto_60

    .line 537
    :pswitch_54
    invoke-direct {p0, p2}, Landroidx/window/extensions/embedding/DividerPresenter;->onDrag(Landroid/view/MotionEvent;)V

    .line 538
    goto :goto_60

    .line 534
    :pswitch_58
    invoke-direct {p0, p2}, Landroidx/window/extensions/embedding/DividerPresenter;->onFinishDragging(Landroid/view/MotionEvent;)V

    .line 535
    goto :goto_60

    .line 530
    :pswitch_5c
    invoke-direct {p0, p2}, Landroidx/window/extensions/embedding/DividerPresenter;->onStartDragging(Landroid/view/MotionEvent;)V

    .line 531
    nop

    .line 543
    .end local v1    # "action":I
    .end local v3    # "taskBounds":Landroid/graphics/Rect;
    :cond_60
    :goto_60
    monitor-exit v0

    .line 547
    const/4 v0, 0x1

    return v0

    .line 543
    :catchall_63
    move-exception v1

    monitor-exit v0
    :try_end_65
    .catchall {:try_start_3 .. :try_end_65} :catchall_63

    throw v1

    :pswitch_data_66
    .packed-switch 0x0
        :pswitch_5c
        :pswitch_58
        :pswitch_54
        :pswitch_58
    .end packed-switch
.end method

.method updateDivider(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentParentInfo;Landroidx/window/extensions/embedding/SplitContainer;)V
    .registers 31
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "parentInfo"    # Landroid/window/TaskFragmentParentInfo;
    .param p3, "topSplitContainer"    # Landroidx/window/extensions/embedding/SplitContainer;

    .line 184
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-static {}, Lcom/android/window/flags/Flags;->activityEmbeddingInteractiveDividerFlag()Z

    move-result v0

    if-nez v0, :cond_b

    .line 185
    return-void

    .line 188
    :cond_b
    iget-object v3, v1, Landroidx/window/extensions/embedding/DividerPresenter;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 190
    if-nez p3, :cond_15

    .line 191
    :try_start_10
    invoke-direct/range {p0 .. p1}, Landroidx/window/extensions/embedding/DividerPresenter;->removeDecorSurfaceAndDivider(Landroid/window/WindowContainerTransaction;)V

    .line 192
    monitor-exit v3

    return-void

    .line 195
    :cond_15
    invoke-virtual/range {p3 .. p3}, Landroidx/window/extensions/embedding/SplitContainer;->getCurrentSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    .line 196
    .local v0, "splitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitAttributes;->getDividerAttributes()Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v4

    .line 199
    .local v4, "dividerAttributes":Landroidx/window/extensions/embedding/DividerAttributes;
    if-nez v4, :cond_24

    .line 200
    invoke-direct/range {p0 .. p1}, Landroidx/window/extensions/embedding/DividerPresenter;->removeDecorSurfaceAndDivider(Landroid/window/WindowContainerTransaction;)V

    .line 201
    monitor-exit v3

    return-void

    .line 205
    :cond_24
    nop

    .line 206
    invoke-virtual/range {p3 .. p3}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v5

    move-object v15, v5

    .line 207
    .local v15, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    nop

    .line 208
    invoke-virtual/range {p3 .. p3}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v17

    .line 211
    .local v17, "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual/range {p2 .. p2}, Landroid/window/TaskFragmentParentInfo;->getDecorSurface()Landroid/view/SurfaceControl;

    move-result-object v5

    move-object/from16 v23, v5

    .line 212
    .local v23, "decorSurface":Landroid/view/SurfaceControl;
    if-nez v23, :cond_3f

    .line 214
    invoke-direct/range {p0 .. p0}, Landroidx/window/extensions/embedding/DividerPresenter;->removeDivider()V

    .line 216
    invoke-direct {v1, v2, v15}, Landroidx/window/extensions/embedding/DividerPresenter;->createOrMoveDecorSurfaceLocked(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 217
    monitor-exit v3

    return-void

    .line 221
    :cond_3f
    nop

    .line 222
    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitAttributesHelper;->isDraggableExpandType(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v5

    move/from16 v24, v5

    .line 224
    .local v24, "isDraggableExpandType":Z
    if-eqz v24, :cond_4b

    move-object/from16 v5, v17

    goto :goto_4c

    :cond_4b
    move-object v5, v15

    :goto_4c
    move-object v14, v5

    .line 226
    .local v14, "decorSurfaceOwnerContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iget-object v5, v1, Landroidx/window/extensions/embedding/DividerPresenter;->mDecorSurfaceOwner:Landroid/os/IBinder;

    .line 227
    invoke-virtual {v14}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v6

    .line 226
    invoke-static {v5, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5c

    .line 228
    invoke-direct {v1, v2, v14}, Landroidx/window/extensions/embedding/DividerPresenter;->createOrMoveDecorSurfaceLocked(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 231
    :cond_5c
    invoke-virtual/range {p2 .. p2}, Landroid/window/TaskFragmentParentInfo;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    move-object v13, v5

    .line 232
    .local v13, "parentConfiguration":Landroid/content/res/Configuration;
    iget-object v5, v13, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v5}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v18

    .line 233
    .local v18, "taskBounds":Landroid/graphics/Rect;
    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter;->isVerticalSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v21

    .line 234
    .local v21, "isVerticalSplit":Z
    invoke-static {v0, v13}, Landroidx/window/extensions/embedding/SplitAttributesHelper;->isReversedLayout(Landroidx/window/extensions/embedding/SplitAttributes;Landroid/content/res/Configuration;)Z

    move-result v22

    .line 235
    .local v22, "isReversedLayout":Z
    invoke-static {v4}, Landroidx/window/extensions/embedding/DividerPresenter;->getDividerWidthPx(Landroidx/window/extensions/embedding/DividerAttributes;)I

    move-result v19

    .line 237
    .local v19, "dividerWidthPx":I
    new-instance v12, Landroidx/window/extensions/embedding/DividerPresenter$Properties;

    .line 242
    move-object/from16 v16, v15

    move/from16 v20, v24

    invoke-static/range {v16 .. v22}, Landroidx/window/extensions/embedding/DividerPresenter;->getInitialDividerPosition(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/graphics/Rect;IZZZ)I

    move-result v9

    .line 248
    invoke-virtual/range {p2 .. p2}, Landroid/window/TaskFragmentParentInfo;->getDisplayId()I

    move-result v16

    move-object v5, v12

    move-object v6, v13

    move-object v7, v4

    move-object/from16 v8, v23

    move/from16 v10, v21

    move/from16 v11, v22

    move-object/from16 v20, v0

    move-object v0, v12

    .end local v0    # "splitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    .local v20, "splitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    move/from16 v12, v16

    move-object/from16 v16, v13

    .end local v13    # "parentConfiguration":Landroid/content/res/Configuration;
    .local v16, "parentConfiguration":Landroid/content/res/Configuration;
    move/from16 v13, v24

    move-object/from16 v25, v14

    .end local v14    # "decorSurfaceOwnerContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .local v25, "decorSurfaceOwnerContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    move-object v14, v15

    move-object/from16 v26, v15

    .end local v15    # "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .local v26, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    move-object/from16 v15, v17

    invoke-direct/range {v5 .. v15}, Landroidx/window/extensions/embedding/DividerPresenter$Properties;-><init>(Landroid/content/res/Configuration;Landroidx/window/extensions/embedding/DividerAttributes;Landroid/view/SurfaceControl;IZZIZLandroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 237
    invoke-direct {v1, v0}, Landroidx/window/extensions/embedding/DividerPresenter;->updateProperties(Landroidx/window/extensions/embedding/DividerPresenter$Properties;)V

    .line 253
    .end local v4    # "dividerAttributes":Landroidx/window/extensions/embedding/DividerAttributes;
    .end local v16    # "parentConfiguration":Landroid/content/res/Configuration;
    .end local v17    # "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v18    # "taskBounds":Landroid/graphics/Rect;
    .end local v19    # "dividerWidthPx":I
    .end local v20    # "splitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    .end local v21    # "isVerticalSplit":Z
    .end local v22    # "isReversedLayout":Z
    .end local v23    # "decorSurface":Landroid/view/SurfaceControl;
    .end local v24    # "isDraggableExpandType":Z
    .end local v25    # "decorSurfaceOwnerContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v26    # "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    monitor-exit v3

    .line 254
    return-void

    .line 253
    :catchall_a2
    move-exception v0

    monitor-exit v3
    :try_end_a4
    .catchall {:try_start_10 .. :try_end_a4} :catchall_a2

    throw v0
.end method
