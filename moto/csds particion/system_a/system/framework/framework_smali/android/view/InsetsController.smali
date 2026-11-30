.class public Landroid/view/InsetsController;
.super Ljava/lang/Object;
.source "InsetsController.java"

# interfaces
.implements Landroid/view/WindowInsetsController;
.implements Landroid/view/InsetsAnimationControlCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/view/InsetsController$Host;,
        Landroid/view/InsetsController$RunningAnimation;,
        Landroid/view/InsetsController$PendingControlRequest;,
        Landroid/view/InsetsController$InternalAnimationControlListener;,
        Landroid/view/InsetsController$AnimationType;,
        Landroid/view/InsetsController$LayoutInsetsDuringAnimation;
    }
.end annotation


# static fields
.field private static final blacklist ANIMATION_DELAY_DIM_MS:I = 0x1f4

.field private static final blacklist ANIMATION_DURATION_FADE_IN_MS:I = 0x1f4

.field private static final blacklist ANIMATION_DURATION_FADE_OUT_MS:I = 0x5dc

.field private static final blacklist ANIMATION_DURATION_MOVE_IN_MS:I = 0x113

.field private static final blacklist ANIMATION_DURATION_MOVE_OUT_MS:I = 0x154

.field public static final blacklist ANIMATION_DURATION_RESIZE:I = 0x12c

.field private static final blacklist ANIMATION_DURATION_SYNC_IME_MS:I = 0x11d

.field private static final blacklist ANIMATION_DURATION_UNSYNC_IME_MS:I = 0xc8

.field public static final blacklist ANIMATION_TYPE_HIDE:I = 0x1

.field public static final blacklist ANIMATION_TYPE_NONE:I = -0x1

.field public static final blacklist ANIMATION_TYPE_RESIZE:I = 0x3

.field public static final blacklist ANIMATION_TYPE_SHOW:I = 0x0

.field public static final blacklist ANIMATION_TYPE_USER:I = 0x2

.field static final blacklist DEBUG:Z = false

.field private static final blacklist FAST_OUT_LINEAR_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final blacklist FLOATING_IME_BOTTOM_INSET_DP:I = -0x50

.field private static final blacklist ID_CAPTION_BAR:I

.field public static final blacklist LAYOUT_INSETS_DURING_ANIMATION_HIDDEN:I = 0x1

.field public static final blacklist LAYOUT_INSETS_DURING_ANIMATION_SHOWN:I = 0x0

.field private static final blacklist LINEAR_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final blacklist PENDING_CONTROL_TIMEOUT_MS:I = 0x7d0

.field public static final blacklist RESIZE_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final blacklist SYNC_IME_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final blacklist SYSTEM_BARS_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final blacklist SYSTEM_BARS_DIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final blacklist SYSTEM_BARS_INSETS_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final blacklist TAG:Ljava/lang/String; = "InsetsController"

.field static final blacklist WARN:Z = false

.field private static blacklist sEvaluator:Landroid/animation/TypeEvaluator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/animation/TypeEvaluator<",
            "Landroid/graphics/Insets;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mAnimCallback:Ljava/lang/Runnable;

.field private blacklist mAnimCallbackScheduled:Z

.field private blacklist mAnimationsDisabled:Z

.field private blacklist mAppearanceControlled:I

.field private blacklist mAppearanceFromResource:I

.field private blacklist mBehaviorControlled:Z

.field private blacklist mCancelledForNewAnimationTypes:I

.field private blacklist mCaptionInsetsHeight:I

.field private blacklist mCompatSysUiVisibilityStaled:Z

.field private final blacklist mConsumerCreator:Lcom/android/internal/util/function/TriFunction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/util/function/TriFunction<",
            "Landroid/view/InsetsController;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Landroid/view/InsetsSourceConsumer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mControllableInsetsChangedListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mControllableTypes:I

.field private blacklist mExistingTypes:I

.field private final blacklist mFrame:Landroid/graphics/Rect;

.field private final blacklist mHandler:Landroid/os/Handler;

.field private final blacklist mHost:Landroid/view/InsetsController$Host;

.field private blacklist mImeCaptionBarInsetsHeight:I

.field private final blacklist mImeSourceConsumer:Landroid/view/InsetsSourceConsumer;

.field private final blacklist mInvokeControllableInsetsChangedListeners:Ljava/lang/Runnable;

.field private blacklist mIsPredictiveBackImeHideAnimInProgress:Z

.field private final blacklist mJankContext:Landroid/view/inputmethod/ImeTracker$InputMethodJankContext;

.field private blacklist mLastActivityType:I

.field private final blacklist mLastDispatchedState:Landroid/view/InsetsState;

.field private blacklist mLastInsets:Landroid/view/WindowInsets;

.field private blacklist mLastLegacySoftInputMode:I

.field private blacklist mLastLegacySystemUiFlags:I

.field private blacklist mLastLegacyWindowFlags:I

.field private blacklist mLastStartedAnimTypes:I

.field private blacklist mLoggingListener:Landroid/view/WindowInsetsAnimationControlListener;

.field private final blacklist mPendingControlTimeout:Ljava/lang/Runnable;

.field private blacklist mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

.field private final blacklist mRemoveGoneSources:Landroid/view/InsetsState$OnTraverseCallbacks;

.field private blacklist mReportedRequestedVisibleTypes:I

.field private blacklist mRequestedVisibleTypes:I

.field private final blacklist mRunningAnimations:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/InsetsController$RunningAnimation;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSourceConsumers:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/InsetsSourceConsumer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mStartResizingAnimationIfNeeded:Landroid/view/InsetsState$OnTraverseCallbacks;

.field private blacklist mStartingAnimation:Z

.field private final blacklist mState:Landroid/view/InsetsState;

.field private final blacklist mTmpControlArray:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/view/InsetsSourceControl;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mTypesBeingCancelled:I

.field private blacklist mVisibleTypes:I

.field private blacklist mWindowType:I


# direct methods
.method public static synthetic blacklist $r8$lambda$2LIr3EryRYmtQ1HDd2j7SPwxf78(Landroid/view/InsetsController;)V
    .registers 1

    invoke-direct {p0}, Landroid/view/InsetsController;->abortPendingImeControlRequest()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Z3PM_ZHn-VPXa80QW4ZDJbZ_6QU(Landroid/view/InsetsController;)I
    .registers 1

    invoke-direct {p0}, Landroid/view/InsetsController;->invokeControllableInsetsChangedListeners()I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$byQpFrvTVUSIm262wbTCVu-YfPc(Landroid/view/InsetsController;Landroid/view/InsetsController$PendingControlRequest;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/InsetsController;->lambda$controlAnimationUncheckedInner$5(Landroid/view/InsetsController$PendingControlRequest;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$m0h69hPi9k8nqDnYD5vTLkv4rsM(Landroid/view/InsetsController;[I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/InsetsController;->lambda$updateState$4([I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$meqKUiuVHZJFS86fhQQzBBmdABw(Landroid/view/InsetsController;)V
    .registers 1

    invoke-direct {p0}, Landroid/view/InsetsController;->lambda$new$3()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$njZtqr3ZSj8qfjB8biFLGe-UC1E(Landroid/view/InsetsController;Landroid/view/InsetsController$PendingControlRequest;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/InsetsController;->lambda$controlAnimationUncheckedInner$6(Landroid/view/InsetsController$PendingControlRequest;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$zHkX5nyqL2mGn5Rg6byt6DH0yFE(Landroid/view/InsetsController;Landroid/view/InsetsAnimationControlRunner;ILandroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;Landroid/view/WindowInsetsAnimationControlListener;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Landroid/view/InsetsController;->lambda$startAnimation$8(Landroid/view/InsetsAnimationControlRunner;ILandroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;Landroid/view/WindowInsetsAnimationControlListener;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$zM05iYQaCKzLG8Raquar1hv37XU(Landroid/view/InsetsController;Landroid/view/InsetsAnimationControlRunner;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/InsetsController;->lambda$controlAnimationUncheckedInner$7(Landroid/view/InsetsAnimationControlRunner;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmFrame(Landroid/view/InsetsController;)Landroid/graphics/Rect;
    .registers 1

    iget-object p0, p0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmHost(Landroid/view/InsetsController;)Landroid/view/InsetsController$Host;
    .registers 1

    iget-object p0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRunningAnimations(Landroid/view/InsetsController;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mcancelExistingControllers(Landroid/view/InsetsController;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/InsetsController;->cancelExistingControllers(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetFAST_OUT_LINEAR_IN_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .registers 1

    sget-object v0, Landroid/view/InsetsController;->FAST_OUT_LINEAR_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetLINEAR_OUT_SLOW_IN_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .registers 1

    sget-object v0, Landroid/view/InsetsController;->LINEAR_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetSYNC_IME_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .registers 1

    sget-object v0, Landroid/view/InsetsController;->SYNC_IME_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetSYSTEM_BARS_ALPHA_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .registers 1

    sget-object v0, Landroid/view/InsetsController;->SYSTEM_BARS_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetSYSTEM_BARS_DIM_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .registers 1

    sget-object v0, Landroid/view/InsetsController;->SYSTEM_BARS_DIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetSYSTEM_BARS_INSETS_INTERPOLATOR()Landroid/view/animation/Interpolator;
    .registers 1

    sget-object v0, Landroid/view/InsetsController;->SYSTEM_BARS_INSETS_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsEvaluator()Landroid/animation/TypeEvaluator;
    .registers 1

    sget-object v0, Landroid/view/InsetsController;->sEvaluator:Landroid/animation/TypeEvaluator;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 6

    .line 240
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3ecccccd    # 0.4f

    const/4 v2, 0x0

    const v3, 0x3e4ccccd    # 0.2f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Landroid/view/InsetsController;->SYSTEM_BARS_INSETS_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 242
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v5, 0x3e99999a    # 0.3f

    invoke-direct {v0, v5, v2, v4, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Landroid/view/InsetsController;->SYSTEM_BARS_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 244
    new-instance v0, Landroid/view/InsetsController$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Landroid/view/InsetsController$$ExternalSyntheticLambda6;-><init>()V

    sput-object v0, Landroid/view/InsetsController;->SYSTEM_BARS_DIM_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 256
    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v3, v2, v2, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Landroid/view/InsetsController;->SYNC_IME_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 258
    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v2, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Landroid/view/InsetsController;->LINEAR_OUT_SLOW_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 260
    new-instance v0, Landroid/view/animation/PathInterpolator;

    invoke-direct {v0, v1, v2, v4, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Landroid/view/InsetsController;->FAST_OUT_LINEAR_IN_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 264
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    sput-object v0, Landroid/view/InsetsController;->RESIZE_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 269
    nop

    .line 270
    invoke-static {}, Landroid/view/WindowInsets$Type;->captionBar()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Landroid/view/InsetsSource;->createId(Ljava/lang/Object;II)I

    move-result v0

    sput v0, Landroid/view/InsetsController;->ID_CAPTION_BAR:I

    .line 333
    new-instance v0, Landroid/view/InsetsController$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Landroid/view/InsetsController$$ExternalSyntheticLambda7;-><init>()V

    sput-object v0, Landroid/view/InsetsController;->sEvaluator:Landroid/animation/TypeEvaluator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/view/InsetsController$Host;)V
    .registers 4
    .param p1, "host"    # Landroid/view/InsetsController$Host;

    .line 766
    new-instance v0, Landroid/view/InsetsController$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/view/InsetsController$$ExternalSyntheticLambda1;-><init>()V

    .line 774
    invoke-interface {p1}, Landroid/view/InsetsController$Host;->getHandler()Landroid/os/Handler;

    move-result-object v1

    .line 766
    invoke-direct {p0, p1, v0, v1}, Landroid/view/InsetsController;-><init>(Landroid/view/InsetsController$Host;Lcom/android/internal/util/function/TriFunction;Landroid/os/Handler;)V

    .line 775
    return-void
.end method

.method public constructor blacklist <init>(Landroid/view/InsetsController$Host;Lcom/android/internal/util/function/TriFunction;Landroid/os/Handler;)V
    .registers 6
    .param p1, "host"    # Landroid/view/InsetsController$Host;
    .param p3, "handler"    # Landroid/os/Handler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/InsetsController$Host;",
            "Lcom/android/internal/util/function/TriFunction<",
            "Landroid/view/InsetsController;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Landroid/view/InsetsSourceConsumer;",
            ">;",
            "Landroid/os/Handler;",
            ")V"
        }
    .end annotation

    .line 780
    .local p2, "consumerCreator":Lcom/android/internal/util/function/TriFunction;, "Lcom/android/internal/util/function/TriFunction<Landroid/view/InsetsController;Ljava/lang/Integer;Ljava/lang/Integer;Landroid/view/InsetsSourceConsumer;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 343
    new-instance v0, Landroid/view/InsetsController$1;

    invoke-direct {v0, p0}, Landroid/view/InsetsController$1;-><init>(Landroid/view/InsetsController;)V

    iput-object v0, p0, Landroid/view/InsetsController;->mJankContext:Landroid/view/inputmethod/ImeTracker$InputMethodJankContext;

    .line 617
    new-instance v0, Landroid/view/InsetsState;

    invoke-direct {v0}, Landroid/view/InsetsState;-><init>()V

    iput-object v0, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    .line 620
    new-instance v0, Landroid/view/InsetsState;

    invoke-direct {v0}, Landroid/view/InsetsState;-><init>()V

    iput-object v0, p0, Landroid/view/InsetsController;->mLastDispatchedState:Landroid/view/InsetsState;

    .line 622
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    .line 625
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    .line 630
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/view/InsetsController;->mTmpControlArray:Landroid/util/SparseArray;

    .line 631
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    .line 648
    const/4 v0, 0x0

    iput v0, p0, Landroid/view/InsetsController;->mCaptionInsetsHeight:I

    .line 649
    iput v0, p0, Landroid/view/InsetsController;->mImeCaptionBarInsetsHeight:I

    .line 657
    new-instance v1, Landroid/view/InsetsController$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Landroid/view/InsetsController$$ExternalSyntheticLambda9;-><init>(Landroid/view/InsetsController;)V

    iput-object v1, p0, Landroid/view/InsetsController;->mPendingControlTimeout:Ljava/lang/Runnable;

    .line 658
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/view/InsetsController;->mControllableInsetsChangedListeners:Ljava/util/ArrayList;

    .line 665
    iput v0, p0, Landroid/view/InsetsController;->mExistingTypes:I

    .line 668
    invoke-static {}, Landroid/view/WindowInsets$Type;->defaultVisible()I

    move-result v0

    iput v0, p0, Landroid/view/InsetsController;->mVisibleTypes:I

    .line 671
    invoke-static {}, Landroid/view/WindowInsets$Type;->defaultVisible()I

    move-result v0

    iput v0, p0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    .line 674
    invoke-static {}, Landroid/view/WindowInsets$Type;->defaultVisible()I

    move-result v0

    iput v0, p0, Landroid/view/InsetsController;->mReportedRequestedVisibleTypes:I

    .line 685
    new-instance v0, Landroid/view/InsetsController$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Landroid/view/InsetsController$$ExternalSyntheticLambda10;-><init>(Landroid/view/InsetsController;)V

    iput-object v0, p0, Landroid/view/InsetsController;->mInvokeControllableInsetsChangedListeners:Ljava/lang/Runnable;

    .line 688
    new-instance v0, Landroid/view/InsetsController$2;

    invoke-direct {v0, p0}, Landroid/view/InsetsController$2;-><init>(Landroid/view/InsetsController;)V

    iput-object v0, p0, Landroid/view/InsetsController;->mRemoveGoneSources:Landroid/view/InsetsState$OnTraverseCallbacks;

    .line 712
    new-instance v0, Landroid/view/InsetsController$3;

    invoke-direct {v0, p0}, Landroid/view/InsetsController$3;-><init>(Landroid/view/InsetsController;)V

    iput-object v0, p0, Landroid/view/InsetsController;->mStartResizingAnimationIfNeeded:Landroid/view/InsetsState$OnTraverseCallbacks;

    .line 781
    iput-object p1, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 782
    iput-object p2, p0, Landroid/view/InsetsController;->mConsumerCreator:Lcom/android/internal/util/function/TriFunction;

    .line 783
    iput-object p3, p0, Landroid/view/InsetsController;->mHandler:Landroid/os/Handler;

    .line 784
    new-instance v0, Landroid/view/InsetsController$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Landroid/view/InsetsController$$ExternalSyntheticLambda11;-><init>(Landroid/view/InsetsController;)V

    iput-object v0, p0, Landroid/view/InsetsController;->mAnimCallback:Ljava/lang/Runnable;

    .line 831
    sget v0, Landroid/view/InsetsSource;->ID_IME:I

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/view/InsetsController;->getSourceConsumer(II)Landroid/view/InsetsSourceConsumer;

    move-result-object v0

    iput-object v0, p0, Landroid/view/InsetsController;->mImeSourceConsumer:Landroid/view/InsetsSourceConsumer;

    .line 832
    return-void
.end method

.method private blacklist abortPendingImeControlRequest()V
    .registers 3

    .line 1699
    iget-object v0, p0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    if-eqz v0, :cond_15

    .line 1700
    iget-object v0, p0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    iget-object v0, v0, Landroid/view/InsetsController$PendingControlRequest;->listener:Landroid/view/WindowInsetsAnimationControlListener;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsAnimationControlListener;->onCancelled(Landroid/view/WindowInsetsAnimationController;)V

    .line 1701
    iput-object v1, p0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    .line 1702
    iget-object v0, p0, Landroid/view/InsetsController;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/view/InsetsController;->mPendingControlTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1705
    :cond_15
    return-void
.end method

.method private blacklist applyLocalVisibilityOverride()V
    .registers 3

    .line 1817
    iget-object v0, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_18

    .line 1818
    iget-object v1, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/InsetsSourceConsumer;

    .line 1819
    .local v1, "consumer":Landroid/view/InsetsSourceConsumer;
    invoke-virtual {v1}, Landroid/view/InsetsSourceConsumer;->applyLocalVisibilityOverride()Z

    .line 1817
    .end local v1    # "consumer":Landroid/view/InsetsSourceConsumer;
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 1821
    .end local v0    # "i":I
    :cond_18
    return-void
.end method

.method private blacklist calculateControllableTypes()I
    .registers 6

    .line 2154
    const/4 v0, 0x0

    .line 2155
    .local v0, "result":I
    iget-object v1, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_9
    if-ltz v1, :cond_2d

    .line 2156
    iget-object v2, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/InsetsSourceConsumer;

    .line 2157
    .local v2, "consumer":Landroid/view/InsetsSourceConsumer;
    iget-object v3, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    invoke-virtual {v2}, Landroid/view/InsetsSourceConsumer;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/InsetsState;->peekSource(I)Landroid/view/InsetsSource;

    move-result-object v3

    .line 2158
    .local v3, "source":Landroid/view/InsetsSource;
    invoke-virtual {v2}, Landroid/view/InsetsSourceConsumer;->getControl()Landroid/view/InsetsSourceControl;

    move-result-object v4

    if-eqz v4, :cond_2a

    if-eqz v3, :cond_2a

    .line 2159
    invoke-virtual {v2}, Landroid/view/InsetsSourceConsumer;->getType()I

    move-result v4

    or-int/2addr v0, v4

    .line 2155
    .end local v2    # "consumer":Landroid/view/InsetsSourceConsumer;
    .end local v3    # "source":Landroid/view/InsetsSource;
    :cond_2a
    add-int/lit8 v1, v1, -0x1

    goto :goto_9

    .line 2162
    .end local v1    # "i":I
    :cond_2d
    iget-object v1, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    iget-object v2, p0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/view/InsetsState;->calculateUncontrollableInsetsFromFrame(Landroid/graphics/Rect;)I

    move-result v1

    not-int v1, v1

    and-int/2addr v1, v0

    return v1
.end method

.method private blacklist cancelAnimation(Landroid/view/InsetsAnimationControlRunner;Z)V
    .registers 8
    .param p1, "control"    # Landroid/view/InsetsAnimationControlRunner;
    .param p2, "invokeCallback"    # Z

    .line 1758
    const/16 v0, 0x28

    if-eqz p2, :cond_13

    .line 1759
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getStatsToken()Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/view/inputmethod/ImeTracker;->onCancelled(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1761
    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->cancel()V

    goto :goto_1e

    .line 1764
    :cond_13
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getStatsToken()Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1772
    :goto_1e
    const/4 v0, 0x0

    .line 1773
    .local v0, "removedTypes":I
    iget-object v1, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .local v1, "i":I
    :goto_27
    if-ltz v1, :cond_76

    .line 1774
    iget-object v3, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/InsetsController$RunningAnimation;

    .line 1775
    .local v3, "runningAnimation":Landroid/view/InsetsController$RunningAnimation;
    iget-object v4, v3, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    if-ne v4, p1, :cond_73

    .line 1776
    iget-object v4, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1777
    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getTypes()I

    move-result v0

    .line 1778
    if-eqz p2, :cond_4a

    .line 1779
    iget-object v2, v3, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    invoke-interface {v2}, Landroid/view/InsetsAnimationControlRunner;->getAnimation()Landroid/view/WindowInsetsAnimation;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/view/InsetsController;->dispatchAnimationEnd(Landroid/view/WindowInsetsAnimation;)V

    goto :goto_76

    .line 1781
    :cond_4a
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v4

    if-eqz v4, :cond_76

    .line 1782
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v4

    if-ne v0, v4, :cond_76

    .line 1783
    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getAnimationType()I

    move-result v4

    if-ne v4, v2, :cond_76

    .line 1784
    iget-object v2, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    if-eqz v2, :cond_76

    .line 1787
    invoke-direct {p0}, Landroid/view/InsetsController;->reportRequestedVisibleTypes()V

    .line 1788
    iget-object v2, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v2}, Landroid/view/InsetsController$Host;->getInputMethodManager()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v2

    iget-object v4, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1789
    invoke-interface {v4}, Landroid/view/InsetsController$Host;->getWindowToken()Landroid/os/IBinder;

    move-result-object v4

    .line 1788
    invoke-virtual {v2, v4}, Landroid/view/inputmethod/InputMethodManager;->removeImeSurface(Landroid/os/IBinder;)V

    goto :goto_76

    .line 1773
    .end local v3    # "runningAnimation":Landroid/view/InsetsController$RunningAnimation;
    :cond_73
    add-int/lit8 v1, v1, -0x1

    goto :goto_27

    .line 1797
    .end local v1    # "i":I
    :cond_76
    :goto_76
    iget-object v1, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_84

    .line 1798
    iget-object v1, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v1, v2}, Landroid/view/InsetsController$Host;->notifyAnimationRunningStateChanged(Z)V

    .line 1800
    :cond_84
    invoke-virtual {p0, v0, v2}, Landroid/view/InsetsController;->onAnimationStateChanged(IZ)V

    .line 1801
    return-void
.end method

.method private blacklist cancelExistingControllers(I)V
    .registers 7
    .param p1, "types"    # I

    .line 1681
    iget v0, p0, Landroid/view/InsetsController;->mTypesBeingCancelled:I

    .line 1682
    .local v0, "originalmTypesBeingCancelled":I
    iget v1, p0, Landroid/view/InsetsController;->mTypesBeingCancelled:I

    or-int/2addr v1, p1

    iput v1, p0, Landroid/view/InsetsController;->mTypesBeingCancelled:I

    .line 1684
    :try_start_7
    iget-object v1, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .local v1, "i":I
    :goto_f
    if-ltz v1, :cond_28

    .line 1685
    iget-object v3, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/InsetsController$RunningAnimation;

    iget-object v3, v3, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    .line 1686
    .local v3, "control":Landroid/view/InsetsAnimationControlRunner;
    invoke-interface {v3}, Landroid/view/InsetsAnimationControlRunner;->getTypes()I

    move-result v4

    and-int/2addr v4, p1

    if-eqz v4, :cond_25

    .line 1687
    invoke-direct {p0, v3, v2}, Landroid/view/InsetsController;->cancelAnimation(Landroid/view/InsetsAnimationControlRunner;Z)V

    .line 1684
    .end local v3    # "control":Landroid/view/InsetsAnimationControlRunner;
    :cond_25
    add-int/lit8 v1, v1, -0x1

    goto :goto_f

    .line 1690
    .end local v1    # "i":I
    :cond_28
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    and-int/2addr v1, p1

    if-eqz v1, :cond_32

    .line 1691
    invoke-direct {p0}, Landroid/view/InsetsController;->abortPendingImeControlRequest()V
    :try_end_32
    .catchall {:try_start_7 .. :try_end_32} :catchall_36

    .line 1694
    :cond_32
    iput v0, p0, Landroid/view/InsetsController;->mTypesBeingCancelled:I

    .line 1695
    nop

    .line 1696
    return-void

    .line 1694
    :catchall_36
    move-exception v1

    iput v0, p0, Landroid/view/InsetsController;->mTypesBeingCancelled:I

    .line 1695
    throw v1
.end method

.method private blacklist collectSourceControls(ZILandroid/util/SparseArray;ILandroid/view/inputmethod/ImeTracker$Token;)Landroid/util/Pair;
    .registers 22
    .param p1, "fromIme"    # Z
    .param p2, "types"    # I
    .param p4, "animationType"    # I
    .param p5, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI",
            "Landroid/util/SparseArray<",
            "Landroid/view/InsetsSourceControl;",
            ">;I",
            "Landroid/view/inputmethod/ImeTracker$Token;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1575
    .local p3, "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p4

    move-object/from16 v3, p5

    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v4

    const/16 v5, 0x23

    invoke-interface {v4, v3, v5}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1578
    const/4 v4, 0x0

    .line 1579
    .local v4, "typesReady":I
    const/4 v6, 0x1

    .line 1580
    .local v6, "imeReady":Z
    iget-object v7, v0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v7

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    .local v7, "i":I
    :goto_1b
    if-ltz v7, :cond_b5

    .line 1581
    iget-object v9, v0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v9, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/InsetsSourceConsumer;

    .line 1582
    .local v9, "consumer":Landroid/view/InsetsSourceConsumer;
    invoke-virtual {v9}, Landroid/view/InsetsSourceConsumer;->getType()I

    move-result v10

    and-int v10, v10, p2

    if-nez v10, :cond_31

    .line 1583
    move-object/from16 v15, p3

    goto/16 :goto_b1

    .line 1585
    :cond_31
    const/4 v10, 0x0

    if-eqz v2, :cond_3a

    const/4 v11, 0x2

    if-ne v2, v11, :cond_38

    goto :goto_3a

    :cond_38
    move v11, v10

    goto :goto_3b

    :cond_3a
    :goto_3a
    move v11, v8

    .line 1587
    .local v11, "show":Z
    :goto_3b
    const/4 v12, 0x1

    .line 1588
    .local v12, "canRun":Z
    if-eqz v11, :cond_53

    .line 1590
    invoke-virtual {v9, v1, v3}, Landroid/view/InsetsSourceConsumer;->requestShow(ZLandroid/view/inputmethod/ImeTracker$Token;)I

    move-result v13

    packed-switch v13, :pswitch_data_c6

    goto :goto_52

    .line 1602
    :pswitch_46
    const/4 v12, 0x0

    .line 1605
    invoke-virtual {v9}, Landroid/view/InsetsSourceConsumer;->getType()I

    move-result v13

    invoke-virtual {v0, v10, v13}, Landroid/view/InsetsController;->setRequestedVisibleTypes(II)V

    goto :goto_52

    .line 1594
    :pswitch_4f
    const/4 v6, 0x0

    .line 1596
    goto :goto_52

    .line 1592
    :pswitch_51
    nop

    .line 1606
    :goto_52
    goto :goto_56

    .line 1609
    :cond_53
    invoke-virtual {v9, v1, v3}, Landroid/view/InsetsSourceConsumer;->requestHide(ZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1611
    :goto_56
    if-nez v12, :cond_5b

    .line 1615
    move-object/from16 v15, p3

    goto :goto_b1

    .line 1617
    :cond_5b
    invoke-virtual {v9}, Landroid/view/InsetsSourceConsumer;->getControl()Landroid/view/InsetsSourceControl;

    move-result-object v10

    .line 1618
    .local v10, "control":Landroid/view/InsetsSourceControl;
    if-eqz v10, :cond_87

    .line 1619
    invoke-virtual {v10}, Landroid/view/InsetsSourceControl;->getLeash()Landroid/view/SurfaceControl;

    move-result-object v13

    if-nez v13, :cond_73

    invoke-virtual {v10}, Landroid/view/InsetsSourceControl;->getId()I

    move-result v13

    sget v14, Landroid/view/InsetsSource;->ID_IME_CAPTION_BAR:I

    if-ne v13, v14, :cond_70

    goto :goto_73

    :cond_70
    move-object/from16 v15, p3

    goto :goto_89

    .line 1620
    :cond_73
    :goto_73
    invoke-virtual {v10}, Landroid/view/InsetsSourceControl;->getId()I

    move-result v13

    new-instance v14, Landroid/view/InsetsSourceControl;

    invoke-direct {v14, v10}, Landroid/view/InsetsSourceControl;-><init>(Landroid/view/InsetsSourceControl;)V

    move-object/from16 v15, p3

    invoke-virtual {v15, v13, v14}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1621
    invoke-virtual {v9}, Landroid/view/InsetsSourceConsumer;->getType()I

    move-result v13

    or-int/2addr v4, v13

    goto :goto_b1

    .line 1618
    :cond_87
    move-object/from16 v15, p3

    .line 1622
    :goto_89
    if-eqz v1, :cond_b1

    .line 1623
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "collectSourceControls can\'t continue for type: ime, fromIme: true requires a control with a leash but we have "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 1625
    if-nez v10, :cond_9b

    .line 1626
    const-string v14, "control: null"

    goto :goto_9d

    .line 1627
    :cond_9b
    const-string v14, "control: non-null and control.getLeash(): null"

    :goto_9d
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 1623
    const-string v14, "InsetsController"

    invoke-static {v14, v13}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1628
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v13

    invoke-interface {v13, v3, v5}, Landroid/view/inputmethod/ImeTracker;->onFailed(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1580
    .end local v9    # "consumer":Landroid/view/InsetsSourceConsumer;
    .end local v10    # "control":Landroid/view/InsetsSourceControl;
    .end local v11    # "show":Z
    .end local v12    # "canRun":Z
    :cond_b1
    :goto_b1
    add-int/lit8 v7, v7, -0x1

    goto/16 :goto_1b

    :cond_b5
    move-object/from16 v15, p3

    .line 1632
    .end local v7    # "i":I
    new-instance v5, Landroid/util/Pair;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-direct {v5, v7, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v5

    nop

    :pswitch_data_c6
    .packed-switch 0x0
        :pswitch_51
        :pswitch_4f
        :pswitch_46
    .end packed-switch
.end method

.method private blacklist collectSourceControlsV2(ILandroid/util/SparseArray;)Landroid/util/Pair;
    .registers 10
    .param p1, "types"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/util/SparseArray<",
            "Landroid/view/InsetsSourceControl;",
            ">;)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1640
    .local p2, "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    const/4 v0, 0x0

    .line 1641
    .local v0, "typesReady":I
    const/4 v1, 0x0

    .line 1643
    .local v1, "typesWithoutLeash":I
    iget-object v2, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_a
    if-ltz v2, :cond_4b

    .line 1644
    iget-object v3, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/InsetsSourceConsumer;

    .line 1645
    .local v3, "consumer":Landroid/view/InsetsSourceConsumer;
    invoke-virtual {v3}, Landroid/view/InsetsSourceConsumer;->getType()I

    move-result v4

    and-int/2addr v4, p1

    if-nez v4, :cond_1c

    .line 1646
    goto :goto_48

    .line 1649
    :cond_1c
    invoke-virtual {v3}, Landroid/view/InsetsSourceConsumer;->getControl()Landroid/view/InsetsSourceControl;

    move-result-object v4

    .line 1650
    .local v4, "control":Landroid/view/InsetsSourceControl;
    if-eqz v4, :cond_48

    .line 1651
    invoke-virtual {v4}, Landroid/view/InsetsSourceControl;->getLeash()Landroid/view/SurfaceControl;

    move-result-object v5

    if-nez v5, :cond_37

    invoke-virtual {v4}, Landroid/view/InsetsSourceControl;->getId()I

    move-result v5

    sget v6, Landroid/view/InsetsSource;->ID_IME_CAPTION_BAR:I

    if-ne v5, v6, :cond_31

    goto :goto_37

    .line 1655
    :cond_31
    invoke-virtual {v3}, Landroid/view/InsetsSourceConsumer;->getType()I

    move-result v5

    or-int/2addr v1, v5

    goto :goto_48

    .line 1652
    :cond_37
    :goto_37
    invoke-virtual {v4}, Landroid/view/InsetsSourceControl;->getId()I

    move-result v5

    new-instance v6, Landroid/view/InsetsSourceControl;

    invoke-direct {v6, v4}, Landroid/view/InsetsSourceControl;-><init>(Landroid/view/InsetsSourceControl;)V

    invoke-virtual {p2, v5, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1653
    invoke-virtual {v3}, Landroid/view/InsetsSourceConsumer;->getType()I

    move-result v5

    or-int/2addr v0, v5

    .line 1643
    .end local v3    # "consumer":Landroid/view/InsetsSourceConsumer;
    .end local v4    # "control":Landroid/view/InsetsSourceControl;
    :cond_48
    :goto_48
    add-int/lit8 v2, v2, -0x1

    goto :goto_a

    .line 1659
    .end local v2    # "i":I
    :cond_4b
    new-instance v2, Landroid/util/Pair;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2
.end method

.method private blacklist computeAnimatingTypes()I
    .registers 4

    .line 1914
    const/4 v0, 0x0

    .line 1915
    .local v0, "animatingTypes":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget-object v2, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 1916
    iget-object v2, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/InsetsController$RunningAnimation;

    iget-object v2, v2, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    invoke-interface {v2}, Landroid/view/InsetsAnimationControlRunner;->getTypes()I

    move-result v2

    or-int/2addr v0, v2

    .line 1915
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1918
    .end local v1    # "i":I
    :cond_1c
    return v0
.end method

.method private blacklist controlAnimationUnchecked(ILandroid/os/CancellationSignal;Landroid/view/WindowInsetsAnimationControlListener;Landroid/graphics/Rect;ZJLandroid/view/animation/Interpolator;IIZLandroid/view/inputmethod/ImeTracker$Token;)V
    .registers 15
    .param p1, "types"    # I
    .param p2, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .param p3, "listener"    # Landroid/view/WindowInsetsAnimationControlListener;
    .param p4, "frame"    # Landroid/graphics/Rect;
    .param p5, "fromIme"    # Z
    .param p6, "durationMs"    # J
    .param p8, "interpolator"    # Landroid/view/animation/Interpolator;
    .param p9, "animationType"    # I
    .param p10, "layoutInsetsDuringAnimation"    # I
    .param p11, "useInsetsAnimationThread"    # Z
    .param p12, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;

    .line 1333
    const/4 v0, 0x0

    if-nez p10, :cond_5

    const/4 v1, 0x1

    goto :goto_6

    :cond_5
    move v1, v0

    .line 1336
    .local v1, "visible":Z
    :goto_6
    if-eqz v1, :cond_9

    move v0, p1

    :cond_9
    invoke-virtual {p0, v0, p1}, Landroid/view/InsetsController;->setRequestedVisibleTypes(II)V

    .line 1340
    invoke-direct/range {p0 .. p12}, Landroid/view/InsetsController;->controlAnimationUncheckedInner(ILandroid/os/CancellationSignal;Landroid/view/WindowInsetsAnimationControlListener;Landroid/graphics/Rect;ZJLandroid/view/animation/Interpolator;IIZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1346
    invoke-direct {p0}, Landroid/view/InsetsController;->reportRequestedVisibleTypes()V

    .line 1347
    return-void
.end method

.method private blacklist controlAnimationUncheckedInner(ILandroid/os/CancellationSignal;Landroid/view/WindowInsetsAnimationControlListener;Landroid/graphics/Rect;ZJLandroid/view/animation/Interpolator;IIZLandroid/view/inputmethod/ImeTracker$Token;)V
    .registers 40
    .param p1, "types"    # I
    .param p2, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .param p3, "listener"    # Landroid/view/WindowInsetsAnimationControlListener;
    .param p4, "frame"    # Landroid/graphics/Rect;
    .param p5, "fromIme"    # Z
    .param p6, "durationMs"    # J
    .param p8, "interpolator"    # Landroid/view/animation/Interpolator;
    .param p9, "animationType"    # I
    .param p10, "layoutInsetsDuringAnimation"    # I
    .param p11, "useInsetsAnimationThread"    # Z
    .param p12, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;

    .line 1356
    move-object/from16 v15, p0

    move/from16 v14, p1

    move-object/from16 v13, p2

    move-object/from16 v12, p3

    move/from16 v11, p9

    move-object/from16 v10, p12

    iget v0, v15, Landroid/view/InsetsController;->mTypesBeingCancelled:I

    and-int/2addr v0, v14

    const/16 v1, 0x21

    const/4 v9, 0x1

    const/4 v8, 0x0

    if-eqz v0, :cond_7c

    .line 1357
    if-eqz v11, :cond_1b

    if-ne v11, v9, :cond_1a

    goto :goto_1b

    :cond_1a
    move v9, v8

    :cond_1b
    :goto_1b
    move v0, v9

    .line 1359
    .local v0, "monitoredAnimation":Z
    if-eqz v0, :cond_49

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v2

    and-int/2addr v2, v14

    if-eqz v2, :cond_49

    .line 1360
    const/16 v2, 0x28

    if-nez v11, :cond_36

    .line 1361
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLatency()Landroid/view/inputmethod/ImeTracker$ImeLatencyTracker;

    move-result-object v3

    new-instance v4, Landroid/view/InsetsController$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Landroid/view/InsetsController$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v3, v10, v2, v4}, Landroid/view/inputmethod/ImeTracker$ImeLatencyTracker;->onShowCancelled(Landroid/view/inputmethod/ImeTracker$Token;ILandroid/view/inputmethod/ImeTracker$InputMethodLatencyContext;)V

    goto :goto_42

    .line 1365
    :cond_36
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLatency()Landroid/view/inputmethod/ImeTracker$ImeLatencyTracker;

    move-result-object v3

    new-instance v4, Landroid/view/InsetsController$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Landroid/view/InsetsController$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v3, v10, v2, v4}, Landroid/view/inputmethod/ImeTracker$ImeLatencyTracker;->onHideCancelled(Landroid/view/inputmethod/ImeTracker$Token;ILandroid/view/inputmethod/ImeTracker$InputMethodLatencyContext;)V

    .line 1369
    :goto_42
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v2

    invoke-interface {v2, v10, v1}, Landroid/view/inputmethod/ImeTracker;->onCancelled(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1372
    :cond_49
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot start a new insets animation of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1373
    invoke-static/range {p1 .. p1}, Landroid/view/WindowInsets$Type;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " while an existing "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v15, Landroid/view/InsetsController;->mTypesBeingCancelled:I

    .line 1374
    invoke-static {v3}, Landroid/view/WindowInsets$Type;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is being cancelled."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1377
    .end local v0    # "monitoredAnimation":Z
    :cond_7c
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v0

    invoke-interface {v0, v10, v1}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1378
    const-string v7, "IC.showRequestFromApiToImeReady"

    const-string v6, "IC.showRequestFromApi"

    const/4 v5, 0x0

    const-wide/16 v3, 0x8

    if-nez v14, :cond_96

    .line 1380
    invoke-interface {v12, v5}, Landroid/view/WindowInsetsAnimationControlListener;->onCancelled(Landroid/view/WindowInsetsAnimationController;)V

    .line 1382
    invoke-static {v3, v4, v6, v8}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1383
    invoke-static {v3, v4, v7, v8}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1384
    return-void

    .line 1387
    :cond_96
    iget v0, v15, Landroid/view/InsetsController;->mLastStartedAnimTypes:I

    or-int/2addr v0, v14

    iput v0, v15, Landroid/view/InsetsController;->mLastStartedAnimTypes:I

    .line 1389
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    move-object v2, v0

    .line 1392
    .local v2, "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-eqz v0, :cond_123

    .line 1394
    invoke-direct {v15, v14, v2}, Landroid/view/InsetsController;->collectSourceControlsV2(ILandroid/util/SparseArray;)Landroid/util/Pair;

    move-result-object v1

    .line 1395
    .local v1, "typesReadyPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    iget-object v0, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1396
    .local v0, "typesReady":I
    iget-object v3, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v19

    .line 1397
    .local v19, "typesWithoutLeash":I
    const/4 v3, 0x2

    if-ne v11, v3, :cond_111

    .line 1403
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v3

    and-int/2addr v3, v14

    if-eqz v3, :cond_105

    and-int v3, v14, v19

    if-eqz v3, :cond_105

    .line 1409
    new-instance v20, Landroid/view/InsetsController$PendingControlRequest;

    const/16 v21, 0x0

    const/16 v22, 0x0

    move v3, v0

    .end local v0    # "typesReady":I
    .local v3, "typesReady":I
    move-object/from16 v0, v20

    move-object/from16 v23, v1

    .end local v1    # "typesReadyPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .local v23, "typesReadyPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    move/from16 v1, p1

    move-object/from16 v24, v2

    .end local v2    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    .local v24, "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    move-object/from16 v2, p3

    move v10, v3

    .end local v3    # "typesReady":I
    .local v10, "typesReady":I
    move-wide/from16 v3, p6

    move-object v9, v5

    move-object/from16 v5, p8

    move-object/from16 v25, v6

    move/from16 v6, p9

    move-object/from16 v26, v7

    move/from16 v7, v21

    move-object/from16 v8, p2

    const-wide/16 v11, 0x7d0

    move/from16 v9, v22

    invoke-direct/range {v0 .. v9}, Landroid/view/InsetsController$PendingControlRequest;-><init>(ILandroid/view/WindowInsetsAnimationControlListener;JLandroid/view/animation/Interpolator;IILandroid/os/CancellationSignal;Z)V

    .line 1413
    .local v0, "request":Landroid/view/InsetsController$PendingControlRequest;
    iput-object v0, v15, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    .line 1415
    iget-object v1, v15, Landroid/view/InsetsController;->mHandler:Landroid/os/Handler;

    iget-object v2, v15, Landroid/view/InsetsController;->mPendingControlTimeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v2, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1418
    if-eqz v13, :cond_10e

    .line 1419
    new-instance v1, Landroid/view/InsetsController$$ExternalSyntheticLambda3;

    invoke-direct {v1, v15, v0}, Landroid/view/InsetsController$$ExternalSyntheticLambda3;-><init>(Landroid/view/InsetsController;Landroid/view/InsetsController$PendingControlRequest;)V

    invoke-virtual {v13, v1}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    goto :goto_10e

    .line 1403
    .end local v10    # "typesReady":I
    .end local v23    # "typesReadyPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .end local v24    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    .local v0, "typesReady":I
    .restart local v1    # "typesReadyPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .restart local v2    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    :cond_105
    move v10, v0

    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v25, v6

    move-object/from16 v26, v7

    .line 1430
    .end local v0    # "typesReady":I
    .end local v1    # "typesReadyPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .end local v2    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    .restart local v10    # "typesReady":I
    .restart local v23    # "typesReadyPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .restart local v24    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    :cond_10e
    :goto_10e
    if-eq v10, v14, :cond_11a

    .line 1431
    return-void

    .line 1397
    .end local v10    # "typesReady":I
    .end local v23    # "typesReadyPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .end local v24    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    .restart local v0    # "typesReady":I
    .restart local v1    # "typesReadyPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .restart local v2    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    :cond_111
    move v10, v0

    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v25, v6

    move-object/from16 v26, v7

    .line 1434
    .end local v0    # "typesReady":I
    .end local v1    # "typesReadyPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .end local v2    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    .end local v19    # "typesWithoutLeash":I
    .restart local v10    # "typesReady":I
    .restart local v24    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    :cond_11a
    move-object/from16 v1, v25

    move-object/from16 v2, v26

    const/4 v9, 0x0

    const-wide/16 v11, 0x8

    goto/16 :goto_19b

    .line 1435
    .end local v10    # "typesReady":I
    .end local v24    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    .restart local v2    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    :cond_123
    move-object/from16 v24, v2

    move-object/from16 v25, v6

    move-object/from16 v26, v7

    const-wide/16 v11, 0x7d0

    .end local v2    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    .restart local v24    # "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    move-object/from16 v0, p0

    move/from16 v1, p5

    move/from16 v2, p1

    move-object/from16 v3, v24

    move/from16 v4, p9

    move-object/from16 v5, p12

    invoke-direct/range {v0 .. v5}, Landroid/view/InsetsController;->collectSourceControls(ZILandroid/util/SparseArray;ILandroid/view/inputmethod/ImeTracker$Token;)Landroid/util/Pair;

    move-result-object v10

    .line 1437
    .local v10, "typesReadyPair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    iget-object v0, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v16

    .line 1438
    .local v16, "typesReady":I
    iget-object v0, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v17

    .line 1444
    .local v17, "imeReady":Z
    if-nez v17, :cond_192

    .line 1446
    invoke-direct/range {p0 .. p0}, Landroid/view/InsetsController;->abortPendingImeControlRequest()V

    .line 1447
    new-instance v18, Landroid/view/InsetsController$PendingControlRequest;

    move-object/from16 v0, v18

    move/from16 v1, p1

    move-object/from16 v2, p3

    move-wide/from16 v3, p6

    move-object/from16 v5, p8

    move/from16 v6, p9

    move/from16 v7, p10

    move-object/from16 v8, p2

    move/from16 v9, p11

    invoke-direct/range {v0 .. v9}, Landroid/view/InsetsController$PendingControlRequest;-><init>(ILandroid/view/WindowInsetsAnimationControlListener;JLandroid/view/animation/Interpolator;IILandroid/os/CancellationSignal;Z)V

    .line 1452
    .local v0, "request":Landroid/view/InsetsController$PendingControlRequest;
    iput-object v0, v15, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    .line 1453
    iget-object v1, v15, Landroid/view/InsetsController;->mHandler:Landroid/os/Handler;

    iget-object v2, v15, Landroid/view/InsetsController;->mPendingControlTimeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v2, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1455
    if-eqz v13, :cond_17a

    .line 1456
    new-instance v1, Landroid/view/InsetsController$$ExternalSyntheticLambda4;

    invoke-direct {v1, v15, v0}, Landroid/view/InsetsController$$ExternalSyntheticLambda4;-><init>(Landroid/view/InsetsController;Landroid/view/InsetsController$PendingControlRequest;)V

    invoke-virtual {v13, v1}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    .line 1467
    :cond_17a
    invoke-static/range {v24 .. v24}, Landroid/view/InsetsController;->releaseControls(Landroid/util/SparseArray;)V

    .line 1471
    iget v1, v15, Landroid/view/InsetsController;->mReportedRequestedVisibleTypes:I

    invoke-virtual {v15, v1, v14}, Landroid/view/InsetsController;->setRequestedVisibleTypes(II)V

    .line 1473
    move-object/from16 v1, v25

    const/4 v9, 0x0

    const-wide/16 v11, 0x8

    invoke-static {v11, v12, v1, v9}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1474
    if-nez p5, :cond_191

    .line 1475
    move-object/from16 v2, v26

    invoke-static {v11, v12, v2, v9}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1477
    :cond_191
    return-void

    .line 1444
    .end local v0    # "request":Landroid/view/InsetsController$PendingControlRequest;
    :cond_192
    move-object/from16 v1, v25

    move-object/from16 v2, v26

    const/4 v9, 0x0

    const-wide/16 v11, 0x8

    move/from16 v10, v16

    .line 1481
    .end local v16    # "typesReady":I
    .end local v17    # "imeReady":Z
    .local v10, "typesReady":I
    :goto_19b
    if-nez v10, :cond_1bc

    .line 1482
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-eqz v0, :cond_1ad

    .line 1484
    invoke-static {v11, v12, v1, v9}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1485
    move-object/from16 v7, p3

    const/4 v8, 0x0

    invoke-interface {v7, v8}, Landroid/view/WindowInsetsAnimationControlListener;->onCancelled(Landroid/view/WindowInsetsAnimationController;)V

    goto :goto_1bb

    .line 1488
    :cond_1ad
    move-object/from16 v7, p3

    const/4 v8, 0x0

    invoke-interface {v7, v8}, Landroid/view/WindowInsetsAnimationControlListener;->onCancelled(Landroid/view/WindowInsetsAnimationController;)V

    .line 1489
    invoke-static {v11, v12, v1, v9}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1490
    if-nez p5, :cond_1bb

    .line 1491
    invoke-static {v11, v12, v2, v9}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1494
    :cond_1bb
    :goto_1bb
    return-void

    .line 1497
    :cond_1bc
    move-object/from16 v7, p3

    const/4 v8, 0x0

    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-eqz v0, :cond_1cd

    .line 1498
    iput v10, v15, Landroid/view/InsetsController;->mCancelledForNewAnimationTypes:I

    .line 1499
    invoke-direct {v15, v10}, Landroid/view/InsetsController;->cancelExistingControllers(I)V

    .line 1500
    iput v9, v15, Landroid/view/InsetsController;->mCancelledForNewAnimationTypes:I

    goto :goto_1d0

    .line 1502
    :cond_1cd
    invoke-direct {v15, v10}, Landroid/view/InsetsController;->cancelExistingControllers(I)V

    .line 1505
    :goto_1d0
    if-eqz p11, :cond_203

    .line 1506
    new-instance v16, Landroid/view/InsetsAnimationThreadControlRunner;

    iget-object v3, v15, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    iget-object v0, v15, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1508
    invoke-interface {v0}, Landroid/view/InsetsController$Host;->getTranslator()Landroid/content/res/CompatibilityInfo$Translator;

    move-result-object v17

    iget-object v0, v15, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1509
    invoke-interface {v0}, Landroid/view/InsetsController$Host;->getHandler()Landroid/os/Handler;

    move-result-object v18

    move-object/from16 v0, v16

    move-object/from16 v1, v24

    move-object/from16 v2, p4

    move-object/from16 v4, p3

    move v5, v10

    move-object/from16 v6, p0

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move/from16 v19, v10

    .end local v10    # "typesReady":I
    .local v19, "typesReady":I
    move/from16 v10, p9

    move/from16 v12, p9

    move/from16 v11, p10

    move-object/from16 v12, v17

    move-object/from16 v13, v18

    move-object/from16 v14, p12

    invoke-direct/range {v0 .. v14}, Landroid/view/InsetsAnimationThreadControlRunner;-><init>(Landroid/util/SparseArray;Landroid/graphics/Rect;Landroid/view/InsetsState;Landroid/view/WindowInsetsAnimationControlListener;ILandroid/view/InsetsAnimationControlCallbacks;JLandroid/view/animation/Interpolator;IILandroid/content/res/CompatibilityInfo$Translator;Landroid/os/Handler;Landroid/view/inputmethod/ImeTracker$Token;)V

    goto :goto_228

    .line 1510
    .end local v19    # "typesReady":I
    .restart local v10    # "typesReady":I
    :cond_203
    move/from16 v19, v10

    .end local v10    # "typesReady":I
    .restart local v19    # "typesReady":I
    new-instance v16, Landroid/view/InsetsAnimationControlImpl;

    iget-object v3, v15, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    iget-object v0, v15, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1512
    invoke-interface {v0}, Landroid/view/InsetsController$Host;->getTranslator()Landroid/content/res/CompatibilityInfo$Translator;

    move-result-object v12

    move-object/from16 v0, v16

    move-object/from16 v1, v24

    move-object/from16 v2, p4

    move-object/from16 v4, p3

    move/from16 v5, v19

    move-object/from16 v6, p0

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move-object/from16 v13, p12

    invoke-direct/range {v0 .. v13}, Landroid/view/InsetsAnimationControlImpl;-><init>(Landroid/util/SparseArray;Landroid/graphics/Rect;Landroid/view/InsetsState;Landroid/view/WindowInsetsAnimationControlListener;ILandroid/view/InsetsAnimationControlCallbacks;JLandroid/view/animation/Interpolator;IILandroid/content/res/CompatibilityInfo$Translator;Landroid/view/inputmethod/ImeTracker$Token;)V

    :goto_228
    move-object/from16 v0, v16

    .line 1514
    .local v0, "runner":Landroid/view/InsetsAnimationControlRunner;
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    move/from16 v10, v19

    .end local v19    # "typesReady":I
    .restart local v10    # "typesReady":I
    and-int/2addr v1, v10

    if-eqz v1, :cond_25a

    .line 1515
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v1

    iget-object v2, v15, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1516
    invoke-interface {v2}, Landroid/view/InsetsController$Host;->getInputMethodManager()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v2

    .line 1515
    const-string v3, "InsetsAnimationControlImpl"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v2, v4}, Lcom/android/internal/inputmethod/ImeTracing;->triggerClientDump(Ljava/lang/String;Landroid/view/inputmethod/InputMethodManager;[B)V

    .line 1517
    move/from16 v1, p9

    const/4 v2, 0x1

    if-ne v1, v2, :cond_257

    .line 1518
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLatency()Landroid/view/inputmethod/ImeTracker$ImeLatencyTracker;

    move-result-object v3

    new-instance v4, Landroid/view/InsetsController$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Landroid/view/InsetsController$$ExternalSyntheticLambda2;-><init>()V

    move-object/from16 v5, p12

    invoke-virtual {v3, v5, v4}, Landroid/view/inputmethod/ImeTracker$ImeLatencyTracker;->onHidden(Landroid/view/inputmethod/ImeTracker$Token;Landroid/view/inputmethod/ImeTracker$InputMethodLatencyContext;)V

    goto :goto_25f

    .line 1517
    :cond_257
    move-object/from16 v5, p12

    goto :goto_25f

    .line 1514
    :cond_25a
    move/from16 v1, p9

    move-object/from16 v5, p12

    const/4 v2, 0x1

    .line 1521
    :goto_25f
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v3

    const/16 v4, 0x27

    invoke-interface {v3, v5, v4}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1522
    iget-object v3, v15, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_275

    .line 1523
    iget-object v3, v15, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v3, v2}, Landroid/view/InsetsController$Host;->notifyAnimationRunningStateChanged(Z)V

    .line 1525
    :cond_275
    iget-object v3, v15, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    new-instance v4, Landroid/view/InsetsController$RunningAnimation;

    invoke-direct {v4, v0, v1}, Landroid/view/InsetsController$RunningAnimation;-><init>(Landroid/view/InsetsAnimationControlRunner;I)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1528
    move-object/from16 v3, p2

    if-eqz v3, :cond_28f

    .line 1529
    new-instance v4, Landroid/view/InsetsController$$ExternalSyntheticLambda5;

    invoke-direct {v4, v15, v0}, Landroid/view/InsetsController$$ExternalSyntheticLambda5;-><init>(Landroid/view/InsetsController;Landroid/view/InsetsAnimationControlRunner;)V

    invoke-virtual {v3, v4}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    const-wide/16 v6, 0x8

    const/4 v8, 0x0

    goto :goto_297

    .line 1533
    :cond_28f
    const-string v4, "IC.pendingAnim"

    const-wide/16 v6, 0x8

    const/4 v8, 0x0

    invoke-static {v6, v7, v4, v8}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 1536
    :goto_297
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v4

    if-eqz v4, :cond_2a3

    .line 1537
    invoke-virtual {v15, v10, v2}, Landroid/view/InsetsController;->onAnimationStateChanged(IZ)V

    move/from16 v4, p1

    goto :goto_2a8

    .line 1539
    :cond_2a3
    move/from16 v4, p1

    invoke-virtual {v15, v4, v2}, Landroid/view/InsetsController;->onAnimationStateChanged(IZ)V

    .line 1542
    :goto_2a8
    if-eqz p5, :cond_2bb

    .line 1543
    packed-switch v1, :pswitch_data_2c4

    goto :goto_2ba

    .line 1548
    :pswitch_2ae
    const-string v2, "IC.hideRequestFromIme"

    invoke-static {v6, v7, v2, v8}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    goto :goto_2ba

    .line 1545
    :pswitch_2b4
    const-string v2, "IC.showRequestFromIme"

    invoke-static {v6, v7, v2, v8}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1546
    nop

    .line 1549
    :goto_2ba
    goto :goto_2c2

    .line 1551
    :cond_2bb
    if-ne v1, v2, :cond_2c2

    .line 1552
    const-string v2, "IC.hideRequestFromApi"

    invoke-static {v6, v7, v2, v8}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1554
    :cond_2c2
    :goto_2c2
    return-void

    nop

    :pswitch_data_2c4
    .packed-switch 0x0
        :pswitch_2b4
        :pswitch_2ae
    .end packed-switch
.end method

.method private blacklist getLayoutInsetsDuringAnimationMode(IZ)I
    .registers 5
    .param p1, "types"    # I
    .param p2, "fromPredictiveBack"    # Z

    .line 1664
    const/4 v0, 0x0

    if-eqz p2, :cond_4

    .line 1667
    return v0

    .line 1675
    :cond_4
    iget v1, p0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    and-int/2addr v1, p1

    if-eq v1, p1, :cond_a

    .line 1676
    goto :goto_b

    .line 1677
    :cond_a
    const/4 v0, 0x1

    .line 1675
    :goto_b
    return v0
.end method

.method private blacklist handlePendingControlRequest(Landroid/view/inputmethod/ImeTracker$Token;)V
    .registers 17
    .param p1, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;

    .line 1189
    move-object v13, p0

    iget-object v14, v13, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    .line 1190
    .local v14, "pendingRequest":Landroid/view/InsetsController$PendingControlRequest;
    const/4 v0, 0x0

    iput-object v0, v13, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    .line 1191
    iget-object v0, v13, Landroid/view/InsetsController;->mHandler:Landroid/os/Handler;

    iget-object v1, v13, Landroid/view/InsetsController;->mPendingControlTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1195
    iget v1, v14, Landroid/view/InsetsController$PendingControlRequest;->types:I

    iget-object v2, v14, Landroid/view/InsetsController$PendingControlRequest;->cancellationSignal:Landroid/os/CancellationSignal;

    iget-object v3, v14, Landroid/view/InsetsController$PendingControlRequest;->listener:Landroid/view/WindowInsetsAnimationControlListener;

    iget-wide v6, v14, Landroid/view/InsetsController$PendingControlRequest;->durationMs:J

    iget-object v8, v14, Landroid/view/InsetsController$PendingControlRequest;->interpolator:Landroid/view/animation/Interpolator;

    iget v9, v14, Landroid/view/InsetsController$PendingControlRequest;->animationType:I

    iget v10, v14, Landroid/view/InsetsController$PendingControlRequest;->layoutInsetsDuringAnimation:I

    iget-boolean v11, v14, Landroid/view/InsetsController$PendingControlRequest;->useInsetsAnimationThread:Z

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object/from16 v12, p1

    invoke-direct/range {v0 .. v12}, Landroid/view/InsetsController;->controlAnimationUnchecked(ILandroid/os/CancellationSignal;Landroid/view/WindowInsetsAnimationControlListener;Landroid/graphics/Rect;ZJLandroid/view/animation/Interpolator;IIZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1202
    return-void
.end method

.method private blacklist invokeControllableInsetsChangedListeners()I
    .registers 5

    .line 2169
    iget-object v0, p0, Landroid/view/InsetsController;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Landroid/view/InsetsController;->mInvokeControllableInsetsChangedListeners:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2170
    const/4 v0, 0x0

    iput v0, p0, Landroid/view/InsetsController;->mLastStartedAnimTypes:I

    .line 2171
    invoke-direct {p0}, Landroid/view/InsetsController;->calculateControllableTypes()I

    move-result v0

    .line 2172
    .local v0, "types":I
    iget-object v1, p0, Landroid/view/InsetsController;->mControllableInsetsChangedListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 2173
    .local v1, "size":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_15
    if-ge v2, v1, :cond_25

    .line 2174
    iget-object v3, p0, Landroid/view/InsetsController;->mControllableInsetsChangedListeners:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;

    invoke-interface {v3, p0, v0}, Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;->onControllableInsetsChanged(Landroid/view/WindowInsetsController;I)V

    .line 2173
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 2176
    .end local v2    # "i":I
    :cond_25
    iget v2, p0, Landroid/view/InsetsController;->mLastStartedAnimTypes:I

    return v2
.end method

.method private synthetic blacklist lambda$controlAnimationUncheckedInner$5(Landroid/view/InsetsController$PendingControlRequest;)V
    .registers 3
    .param p1, "request"    # Landroid/view/InsetsController$PendingControlRequest;

    .line 1420
    iget-object v0, p0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    if-ne v0, p1, :cond_7

    .line 1424
    invoke-direct {p0}, Landroid/view/InsetsController;->abortPendingImeControlRequest()V

    .line 1426
    :cond_7
    return-void
.end method

.method private synthetic blacklist lambda$controlAnimationUncheckedInner$6(Landroid/view/InsetsController$PendingControlRequest;)V
    .registers 3
    .param p1, "request"    # Landroid/view/InsetsController$PendingControlRequest;

    .line 1457
    iget-object v0, p0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    if-ne v0, p1, :cond_7

    .line 1461
    invoke-direct {p0}, Landroid/view/InsetsController;->abortPendingImeControlRequest()V

    .line 1463
    :cond_7
    return-void
.end method

.method private synthetic blacklist lambda$controlAnimationUncheckedInner$7(Landroid/view/InsetsAnimationControlRunner;)V
    .registers 3
    .param p1, "runner"    # Landroid/view/InsetsAnimationControlRunner;

    .line 1530
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroid/view/InsetsController;->cancelAnimation(Landroid/view/InsetsAnimationControlRunner;Z)V

    .line 1531
    return-void
.end method

.method static synthetic blacklist lambda$new$2(Landroid/view/InsetsController;Ljava/lang/Integer;Ljava/lang/Integer;)Landroid/view/InsetsSourceConsumer;
    .registers 13
    .param p0, "controller"    # Landroid/view/InsetsController;
    .param p1, "id"    # Ljava/lang/Integer;
    .param p2, "type"    # Ljava/lang/Integer;

    .line 767
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    if-ne v0, v1, :cond_1b

    .line 768
    new-instance v0, Landroid/view/ImeInsetsSourceConsumer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    new-instance v3, Landroid/view/InsetsController$$ExternalSyntheticLambda13;

    invoke-direct {v3}, Landroid/view/InsetsController$$ExternalSyntheticLambda13;-><init>()V

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/view/ImeInsetsSourceConsumer;-><init>(ILandroid/view/InsetsState;Ljava/util/function/Supplier;Landroid/view/InsetsController;)V

    return-object v0

    .line 771
    :cond_1b
    new-instance v0, Landroid/view/InsetsSourceConsumer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget-object v7, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    new-instance v8, Landroid/view/InsetsController$$ExternalSyntheticLambda13;

    invoke-direct {v8}, Landroid/view/InsetsController$$ExternalSyntheticLambda13;-><init>()V

    move-object v4, v0

    move-object v9, p0

    invoke-direct/range {v4 .. v9}, Landroid/view/InsetsSourceConsumer;-><init>(IILandroid/view/InsetsState;Ljava/util/function/Supplier;Landroid/view/InsetsController;)V

    return-object v0
.end method

.method private synthetic blacklist lambda$new$3()V
    .registers 16

    .line 785
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/view/InsetsController;->mAnimCallbackScheduled:Z

    .line 786
    iget-object v0, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 787
    return-void

    .line 790
    :cond_c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 791
    .local v0, "runningAnimations":Ljava/util/List;, "Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 792
    .local v1, "finishedAnimations":Ljava/util/List;, "Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;"
    new-instance v2, Landroid/view/InsetsState;

    iget-object v3, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;Z)V

    .line 793
    .local v2, "state":Landroid/view/InsetsState;
    iget-object v3, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v4

    .local v3, "i":I
    :goto_25
    if-ltz v3, :cond_53

    .line 794
    iget-object v5, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/InsetsController$RunningAnimation;

    .line 796
    .local v5, "runningAnimation":Landroid/view/InsetsController$RunningAnimation;
    iget-object v6, v5, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    .line 797
    .local v6, "runner":Landroid/view/InsetsAnimationControlRunner;
    instance-of v7, v6, Landroid/view/WindowInsetsAnimationController;

    if-eqz v7, :cond_50

    .line 802
    iget-boolean v7, v5, Landroid/view/InsetsController$RunningAnimation;->startDispatched:Z

    if-eqz v7, :cond_40

    .line 803
    invoke-interface {v6}, Landroid/view/InsetsAnimationControlRunner;->getAnimation()Landroid/view/WindowInsetsAnimation;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 806
    :cond_40
    move-object v7, v6

    check-cast v7, Landroid/view/InternalInsetsAnimationController;

    invoke-interface {v7, v2}, Landroid/view/InternalInsetsAnimationController;->applyChangeInsets(Landroid/view/InsetsState;)Z

    move-result v7

    if-eqz v7, :cond_50

    .line 807
    invoke-interface {v6}, Landroid/view/InsetsAnimationControlRunner;->getAnimation()Landroid/view/WindowInsetsAnimation;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 793
    .end local v5    # "runningAnimation":Landroid/view/InsetsController$RunningAnimation;
    .end local v6    # "runner":Landroid/view/InsetsAnimationControlRunner;
    :cond_50
    add-int/lit8 v3, v3, -0x1

    goto :goto_25

    .line 812
    .end local v3    # "i":I
    :cond_53
    iget-object v6, p0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    iget-object v7, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    iget-object v3, p0, Landroid/view/InsetsController;->mLastInsets:Landroid/view/WindowInsets;

    .line 813
    invoke-virtual {v3}, Landroid/view/WindowInsets;->isRound()Z

    move-result v8

    iget v9, p0, Landroid/view/InsetsController;->mLastLegacySoftInputMode:I

    iget v10, p0, Landroid/view/InsetsController;->mLastLegacyWindowFlags:I

    iget v11, p0, Landroid/view/InsetsController;->mLastLegacySystemUiFlags:I

    iget v12, p0, Landroid/view/InsetsController;->mWindowType:I

    iget v13, p0, Landroid/view/InsetsController;->mLastActivityType:I

    .line 812
    const/4 v14, 0x0

    move-object v5, v2

    invoke-virtual/range {v5 .. v14}, Landroid/view/InsetsState;->calculateInsets(Landroid/graphics/Rect;Landroid/view/InsetsState;ZIIIIILandroid/util/SparseIntArray;)Landroid/view/WindowInsets;

    move-result-object v3

    .line 816
    .local v3, "insets":Landroid/view/WindowInsets;
    iget-object v5, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 817
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    .line 816
    invoke-interface {v5, v3, v6}, Landroid/view/InsetsController$Host;->dispatchWindowInsetsAnimationProgress(Landroid/view/WindowInsets;Ljava/util/List;)Landroid/view/WindowInsets;

    .line 825
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v4

    .local v5, "i":I
    :goto_7b
    if-ltz v5, :cond_89

    .line 826
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/WindowInsetsAnimation;

    invoke-virtual {p0, v4}, Landroid/view/InsetsController;->dispatchAnimationEnd(Landroid/view/WindowInsetsAnimation;)V

    .line 825
    add-int/lit8 v5, v5, -0x1

    goto :goto_7b

    .line 828
    .end local v5    # "i":I
    :cond_89
    return-void
.end method

.method private synthetic blacklist lambda$startAnimation$8(Landroid/view/InsetsAnimationControlRunner;ILandroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;Landroid/view/WindowInsetsAnimationControlListener;)V
    .registers 12
    .param p1, "runner"    # Landroid/view/InsetsAnimationControlRunner;
    .param p2, "types"    # I
    .param p3, "animation"    # Landroid/view/WindowInsetsAnimation;
    .param p4, "bounds"    # Landroid/view/WindowInsetsAnimation$Bounds;
    .param p5, "listener"    # Landroid/view/WindowInsetsAnimationControlListener;

    .line 2028
    move-object v0, p1

    check-cast v0, Landroid/view/WindowInsetsAnimationController;

    invoke-interface {v0}, Landroid/view/WindowInsetsAnimationController;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 2030
    return-void

    .line 2032
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InsetsAnimation: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2033
    invoke-static {p2}, Landroid/view/WindowInsets$Type;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2032
    const-wide/16 v1, 0x8

    invoke-static {v1, v2, v0, p2}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 2034
    iget-object v0, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x1

    sub-int/2addr v0, v3

    .local v0, "i":I
    :goto_2e
    if-ltz v0, :cond_41

    .line 2035
    iget-object v4, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/InsetsController$RunningAnimation;

    .line 2036
    .local v4, "runningAnimation":Landroid/view/InsetsController$RunningAnimation;
    iget-object v5, v4, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    if-ne v5, p1, :cond_3e

    .line 2037
    iput-boolean v3, v4, Landroid/view/InsetsController$RunningAnimation;->startDispatched:Z

    .line 2034
    .end local v4    # "runningAnimation":Landroid/view/InsetsController$RunningAnimation;
    :cond_3e
    add-int/lit8 v0, v0, -0x1

    goto :goto_2e

    .line 2040
    .end local v0    # "i":I
    :cond_41
    const-string v0, "IC.pendingAnim"

    const/4 v4, 0x0

    invoke-static {v1, v2, v0, v4}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 2041
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v0, p3, p4}, Landroid/view/InsetsController$Host;->dispatchWindowInsetsAnimationStart(Landroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;)Landroid/view/WindowInsetsAnimation$Bounds;

    .line 2042
    iput-boolean v3, p0, Landroid/view/InsetsController;->mStartingAnimation:Z

    .line 2043
    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getAnimationType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_60

    .line 2044
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v0

    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getStatsToken()Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/inputmethod/ImeTracker;->onDispatched(Landroid/view/inputmethod/ImeTracker$Token;)V

    .line 2046
    :cond_60
    move-object v0, p1

    check-cast v0, Landroid/view/InternalInsetsAnimationController;

    invoke-interface {v0, v3}, Landroid/view/InternalInsetsAnimationController;->setReadyDispatched(Z)V

    .line 2047
    move-object v0, p1

    check-cast v0, Landroid/view/WindowInsetsAnimationController;

    invoke-interface {p5, v0, p2}, Landroid/view/WindowInsetsAnimationControlListener;->onReady(Landroid/view/WindowInsetsAnimationController;I)V

    .line 2048
    iput-boolean v4, p0, Landroid/view/InsetsController;->mStartingAnimation:Z

    .line 2049
    return-void
.end method

.method static synthetic blacklist lambda$static$0(F)F
    .registers 6
    .param p0, "alphaFraction"    # F

    .line 247
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v1, v0, p0

    .line 248
    .local v1, "fraction":F
    const v2, 0x3eaaaaab

    .line 249
    .local v2, "fractionDelay":F
    const v3, 0x3eaaaaab

    cmpg-float v4, v1, v3

    if-gtz v4, :cond_f

    .line 250
    return v0

    .line 252
    :cond_f
    sub-float v3, v1, v3

    const v4, 0x3f2aaaaa

    div-float/2addr v3, v4

    .line 253
    .local v3, "innerFraction":F
    sget-object v4, Landroid/view/InsetsController;->SYSTEM_BARS_ALPHA_INTERPOLATOR:Landroid/view/animation/Interpolator;

    invoke-interface {v4, v3}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v4

    sub-float/2addr v0, v4

    return v0
.end method

.method static synthetic blacklist lambda$static$1(FLandroid/graphics/Insets;Landroid/graphics/Insets;)Landroid/graphics/Insets;
    .registers 9
    .param p0, "fraction"    # F
    .param p1, "startValue"    # Landroid/graphics/Insets;
    .param p2, "endValue"    # Landroid/graphics/Insets;

    .line 333
    iget v0, p1, Landroid/graphics/Insets;->left:I

    int-to-float v0, v0

    iget v1, p2, Landroid/graphics/Insets;->left:I

    iget v2, p1, Landroid/graphics/Insets;->left:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, p0

    add-float/2addr v0, v1

    float-to-int v0, v0

    iget v1, p1, Landroid/graphics/Insets;->top:I

    int-to-float v1, v1

    iget v2, p2, Landroid/graphics/Insets;->top:I

    iget v3, p1, Landroid/graphics/Insets;->top:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p0

    add-float/2addr v1, v2

    float-to-int v1, v1

    iget v2, p1, Landroid/graphics/Insets;->right:I

    int-to-float v2, v2

    iget v3, p2, Landroid/graphics/Insets;->right:I

    iget v4, p1, Landroid/graphics/Insets;->right:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    mul-float/2addr v3, p0

    add-float/2addr v2, v3

    float-to-int v2, v2

    iget v3, p1, Landroid/graphics/Insets;->bottom:I

    int-to-float v3, v3

    iget v4, p2, Landroid/graphics/Insets;->bottom:I

    iget v5, p1, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    mul-float/2addr v4, p0

    add-float/2addr v3, v4

    float-to-int v3, v3

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Insets;->of(IIII)Landroid/graphics/Insets;

    move-result-object v0

    return-object v0
.end method

.method private synthetic blacklist lambda$updateState$4([I)V
    .registers 3
    .param p1, "cancelledUserAnimationTypes"    # [I

    .line 926
    const/4 v0, 0x0

    aget v0, p1, v0

    invoke-virtual {p0, v0}, Landroid/view/InsetsController;->show(I)V

    return-void
.end method

.method static blacklist releaseControls(Landroid/util/SparseArray;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/view/InsetsSourceControl;",
            ">;)V"
        }
    .end annotation

    .line 1557
    .local p0, "controls":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/view/InsetsSourceControl;>;"
    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_19

    .line 1558
    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/InsetsSourceControl;

    new-instance v2, Landroid/view/InsetsController$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Landroid/view/InsetsController$$ExternalSyntheticLambda8;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/InsetsSourceControl;->release(Ljava/util/function/Consumer;)V

    .line 1557
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 1560
    .end local v0    # "i":I
    :cond_19
    return-void
.end method

.method private blacklist reportRequestedVisibleTypes()V
    .registers 5

    .line 1926
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1931
    iget v0, p0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    invoke-direct {p0}, Landroid/view/InsetsController;->computeAnimatingTypes()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v2

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    .local v0, "typesToReport":I
    goto :goto_15

    .line 1933
    .end local v0    # "typesToReport":I
    :cond_13
    iget v0, p0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    .line 1936
    .restart local v0    # "typesToReport":I
    :goto_15
    iget v1, p0, Landroid/view/InsetsController;->mReportedRequestedVisibleTypes:I

    if-eq v0, v1, :cond_30

    .line 1937
    iget v1, p0, Landroid/view/InsetsController;->mReportedRequestedVisibleTypes:I

    xor-int/2addr v1, v0

    .line 1938
    .local v1, "diff":I
    invoke-static {v1}, Landroid/view/WindowInsets$Type;->hasCompatSystemBars(I)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 1939
    const/4 v2, 0x1

    iput-boolean v2, p0, Landroid/view/InsetsController;->mCompatSysUiVisibilityStaled:Z

    .line 1941
    :cond_25
    iget v2, p0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    iput v2, p0, Landroid/view/InsetsController;->mReportedRequestedVisibleTypes:I

    .line 1942
    iget-object v2, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    iget v3, p0, Landroid/view/InsetsController;->mReportedRequestedVisibleTypes:I

    invoke-interface {v2, v3}, Landroid/view/InsetsController$Host;->updateRequestedVisibleTypes(I)V

    .line 1944
    .end local v1    # "diff":I
    :cond_30
    invoke-virtual {p0}, Landroid/view/InsetsController;->updateCompatSysUiVisibility()V

    .line 1945
    return-void
.end method

.method private blacklist updateState(Landroid/view/InsetsState;)V
    .registers 13
    .param p1, "newState"    # Landroid/view/InsetsState;

    .line 888
    iget-object v0, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/InsetsState;->set(Landroid/view/InsetsState;I)V

    .line 889
    const/4 v0, 0x0

    .line 890
    .local v0, "existingTypes":I
    const/4 v2, 0x0

    .line 891
    .local v2, "visibleTypes":I
    filled-new-array {v1}, [I

    move-result-object v3

    .line 892
    .local v3, "cancelledUserAnimationTypes":[I
    const/4 v4, 0x0

    .local v4, "i":I
    invoke-virtual {p1}, Landroid/view/InsetsState;->sourceSize()I

    move-result v5

    .local v5, "size":I
    :goto_11
    if-ge v4, v5, :cond_41

    .line 893
    invoke-virtual {p1, v4}, Landroid/view/InsetsState;->sourceAt(I)Landroid/view/InsetsSource;

    move-result-object v6

    .line 894
    .local v6, "source":Landroid/view/InsetsSource;
    invoke-virtual {v6}, Landroid/view/InsetsSource;->getType()I

    move-result v7

    .line 895
    .local v7, "type":I
    invoke-virtual {p0, v7}, Landroid/view/InsetsController;->getAnimationType(I)I

    move-result v8

    .line 896
    .local v8, "animationType":I
    iget-object v9, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/view/InsetsSource;->getId()I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/InsetsSourceConsumer;

    .line 897
    .local v9, "consumer":Landroid/view/InsetsSourceConsumer;
    if-eqz v9, :cond_31

    .line 898
    invoke-virtual {v9, v6, v8}, Landroid/view/InsetsSourceConsumer;->updateSource(Landroid/view/InsetsSource;I)V

    goto :goto_36

    .line 900
    :cond_31
    iget-object v10, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    invoke-virtual {v10, v6}, Landroid/view/InsetsState;->addSource(Landroid/view/InsetsSource;)V

    .line 902
    :goto_36
    or-int/2addr v0, v7

    .line 903
    invoke-virtual {v6}, Landroid/view/InsetsSource;->isVisible()Z

    move-result v10

    if-eqz v10, :cond_3e

    .line 904
    or-int/2addr v2, v7

    .line 892
    .end local v6    # "source":Landroid/view/InsetsSource;
    .end local v7    # "type":I
    .end local v8    # "animationType":I
    .end local v9    # "consumer":Landroid/view/InsetsSourceConsumer;
    :cond_3e
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 909
    .end local v4    # "i":I
    .end local v5    # "size":I
    :cond_41
    invoke-static {}, Landroid/view/WindowInsets$Type;->defaultVisible()I

    move-result v4

    not-int v5, v0

    and-int/2addr v4, v5

    or-int/2addr v2, v4

    .line 911
    iget v4, p0, Landroid/view/InsetsController;->mVisibleTypes:I

    const/4 v5, 0x1

    if-eq v4, v2, :cond_5a

    .line 912
    iget v4, p0, Landroid/view/InsetsController;->mVisibleTypes:I

    xor-int/2addr v4, v2

    invoke-static {v4}, Landroid/view/WindowInsets$Type;->hasCompatSystemBars(I)Z

    move-result v4

    if-eqz v4, :cond_58

    .line 913
    iput-boolean v5, p0, Landroid/view/InsetsController;->mCompatSysUiVisibilityStaled:Z

    .line 915
    :cond_58
    iput v2, p0, Landroid/view/InsetsController;->mVisibleTypes:I

    .line 917
    :cond_5a
    iget v4, p0, Landroid/view/InsetsController;->mExistingTypes:I

    if-eq v4, v0, :cond_6b

    .line 918
    iget v4, p0, Landroid/view/InsetsController;->mExistingTypes:I

    xor-int/2addr v4, v0

    invoke-static {v4}, Landroid/view/WindowInsets$Type;->hasCompatSystemBars(I)Z

    move-result v4

    if-eqz v4, :cond_69

    .line 919
    iput-boolean v5, p0, Landroid/view/InsetsController;->mCompatSysUiVisibilityStaled:Z

    .line 921
    :cond_69
    iput v0, p0, Landroid/view/InsetsController;->mExistingTypes:I

    .line 923
    :cond_6b
    iget-object v4, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    iget-object v5, p0, Landroid/view/InsetsController;->mRemoveGoneSources:Landroid/view/InsetsState$OnTraverseCallbacks;

    invoke-static {v4, p1, v5}, Landroid/view/InsetsState;->traverse(Landroid/view/InsetsState;Landroid/view/InsetsState;Landroid/view/InsetsState$OnTraverseCallbacks;)V

    .line 925
    aget v1, v3, v1

    if-eqz v1, :cond_80

    .line 926
    iget-object v1, p0, Landroid/view/InsetsController;->mHandler:Landroid/os/Handler;

    new-instance v4, Landroid/view/InsetsController$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v3}, Landroid/view/InsetsController$$ExternalSyntheticLambda0;-><init>(Landroid/view/InsetsController;[I)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 928
    :cond_80
    return-void
.end method


# virtual methods
.method public whitelist addOnControllableInsetsChangedListener(Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;)V
    .registers 3
    .param p1, "listener"    # Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;

    .line 2182
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2183
    iget-object v0, p0, Landroid/view/InsetsController;->mControllableInsetsChangedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2184
    invoke-direct {p0}, Landroid/view/InsetsController;->calculateControllableTypes()I

    move-result v0

    invoke-interface {p1, p0, v0}, Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;->onControllableInsetsChanged(Landroid/view/WindowInsetsController;I)V

    .line 2185
    return-void
.end method

.method public blacklist applyAnimation(IZZLandroid/view/inputmethod/ImeTracker$Token;)V
    .registers 13
    .param p1, "types"    # I
    .param p2, "show"    # Z
    .param p3, "fromIme"    # Z
    .param p4, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;

    .line 1951
    const/4 v0, 0x0

    .line 1952
    .local v0, "skipAnim":Z
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    and-int/2addr v1, p1

    if-eqz v1, :cond_24

    .line 1953
    iget-object v1, p0, Landroid/view/InsetsController;->mImeSourceConsumer:Landroid/view/InsetsSourceConsumer;

    invoke-virtual {v1}, Landroid/view/InsetsSourceConsumer;->getControl()Landroid/view/InsetsSourceControl;

    move-result-object v1

    .line 1956
    .local v1, "imeControl":Landroid/view/InsetsSourceControl;
    if-eqz v1, :cond_24

    .line 1957
    invoke-virtual {v1}, Landroid/view/InsetsSourceControl;->getAndClearSkipAnimationOnce()Z

    move-result v2

    if-eqz v2, :cond_22

    if-eqz p2, :cond_22

    iget-object v2, p0, Landroid/view/InsetsController;->mImeSourceConsumer:Landroid/view/InsetsSourceConsumer;

    .line 1958
    invoke-virtual {v2}, Landroid/view/InsetsSourceConsumer;->hasViewFocusWhenWindowFocusGain()Z

    move-result v2

    if-eqz v2, :cond_22

    const/4 v2, 0x1

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    :goto_23
    move v0, v2

    .line 1961
    .end local v1    # "imeControl":Landroid/view/InsetsSourceControl;
    :cond_24
    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, v0

    move-object v7, p4

    invoke-virtual/range {v2 .. v7}, Landroid/view/InsetsController;->applyAnimation(IZZZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1962
    return-void
.end method

.method public blacklist applyAnimation(IZZZLandroid/view/inputmethod/ImeTracker$Token;)V
    .registers 21
    .param p1, "types"    # I
    .param p2, "show"    # Z
    .param p3, "fromIme"    # Z
    .param p4, "skipAnim"    # Z
    .param p5, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;

    .line 1967
    move-object v13, p0

    const/4 v0, 0x0

    if-nez p1, :cond_19

    .line 1970
    const-string v1, "IC.showRequestFromApi"

    const-wide/16 v2, 0x8

    invoke-static {v2, v3, v1, v0}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1971
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v1

    if-nez v1, :cond_18

    .line 1972
    if-nez p3, :cond_18

    .line 1973
    const-string v1, "IC.showRequestFromApiToImeReady"

    invoke-static {v2, v3, v1, v0}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1976
    :cond_18
    return-void

    .line 1979
    :cond_19
    iget-object v1, v13, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v1}, Landroid/view/InsetsController$Host;->hasAnimationCallbacks()Z

    move-result v14

    .line 1980
    .local v14, "hasAnimationCallbacks":Z
    new-instance v9, Landroid/view/InsetsController$InternalAnimationControlListener;

    iget-object v1, v13, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1981
    invoke-interface {v1}, Landroid/view/InsetsController$Host;->getSystemBarsBehavior()I

    move-result v4

    if-nez p4, :cond_2d

    iget-boolean v1, v13, Landroid/view/InsetsController;->mAnimationsDisabled:Z

    if-eqz v1, :cond_2e

    :cond_2d
    const/4 v0, 0x1

    :cond_2e
    move v5, v0

    iget-object v0, v13, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1982
    const/16 v1, -0x50

    invoke-interface {v0, v1}, Landroid/view/InsetsController$Host;->dipToPx(I)I

    move-result v6

    iget-object v7, v13, Landroid/view/InsetsController;->mLoggingListener:Landroid/view/WindowInsetsAnimationControlListener;

    iget-object v8, v13, Landroid/view/InsetsController;->mJankContext:Landroid/view/inputmethod/ImeTracker$InputMethodJankContext;

    move-object v0, v9

    move/from16 v1, p2

    move v2, v14

    move/from16 v3, p1

    invoke-direct/range {v0 .. v8}, Landroid/view/InsetsController$InternalAnimationControlListener;-><init>(ZZIIZILandroid/view/WindowInsetsAnimationControlListener;Landroid/view/inputmethod/ImeTracker$InputMethodJankContext;)V

    move-object v3, v9

    .line 1987
    .local v3, "listener":Landroid/view/InsetsController$InternalAnimationControlListener;
    nop

    .line 1989
    invoke-virtual {v3}, Landroid/view/InsetsController$InternalAnimationControlListener;->getDurationMs()J

    move-result-wide v6

    invoke-virtual {v3}, Landroid/view/InsetsController$InternalAnimationControlListener;->getInsetsInterpolator()Landroid/view/animation/Interpolator;

    move-result-object v8

    .line 1990
    nop

    .line 1991
    xor-int/lit8 v9, p2, 0x1

    xor-int/lit8 v10, p2, 0x1

    .line 1987
    xor-int/lit8 v11, v14, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move/from16 v1, p1

    move/from16 v5, p3

    move-object/from16 v12, p5

    invoke-direct/range {v0 .. v12}, Landroid/view/InsetsController;->controlAnimationUnchecked(ILandroid/os/CancellationSignal;Landroid/view/WindowInsetsAnimationControlListener;Landroid/graphics/Rect;ZJLandroid/view/animation/Interpolator;IIZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1993
    return-void
.end method

.method public varargs blacklist applySurfaceParams([Landroid/view/SyncRtSurfaceTransactionApplier$SurfaceParams;)V
    .registers 3
    .param p1, "params"    # [Landroid/view/SyncRtSurfaceTransactionApplier$SurfaceParams;

    .line 1735
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v0, p1}, Landroid/view/InsetsController$Host;->applySurfaceParams([Landroid/view/SyncRtSurfaceTransactionApplier$SurfaceParams;)V

    .line 1736
    return-void
.end method

.method public blacklist calculateInsets(ZIIIII)Landroid/view/WindowInsets;
    .registers 23
    .param p1, "isScreenRound"    # Z
    .param p2, "windowType"    # I
    .param p3, "activityType"    # I
    .param p4, "legacySoftInputMode"    # I
    .param p5, "legacyWindowFlags"    # I
    .param p6, "legacySystemUiFlags"    # I

    .line 937
    move-object/from16 v0, p0

    move/from16 v11, p2

    iput v11, v0, Landroid/view/InsetsController;->mWindowType:I

    .line 938
    move/from16 v12, p3

    iput v12, v0, Landroid/view/InsetsController;->mLastActivityType:I

    .line 939
    move/from16 v13, p4

    iput v13, v0, Landroid/view/InsetsController;->mLastLegacySoftInputMode:I

    .line 940
    move/from16 v14, p5

    iput v14, v0, Landroid/view/InsetsController;->mLastLegacyWindowFlags:I

    .line 941
    move/from16 v15, p6

    iput v15, v0, Landroid/view/InsetsController;->mLastLegacySystemUiFlags:I

    .line 942
    iget-object v1, v0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    iget-object v2, v0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    const/4 v3, 0x0

    const/4 v10, 0x0

    move/from16 v4, p1

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p2

    move/from16 v9, p3

    invoke-virtual/range {v1 .. v10}, Landroid/view/InsetsState;->calculateInsets(Landroid/graphics/Rect;Landroid/view/InsetsState;ZIIIIILandroid/util/SparseIntArray;)Landroid/view/WindowInsets;

    move-result-object v1

    iput-object v1, v0, Landroid/view/InsetsController;->mLastInsets:Landroid/view/WindowInsets;

    .line 945
    iget-object v1, v0, Landroid/view/InsetsController;->mLastInsets:Landroid/view/WindowInsets;

    return-object v1
.end method

.method public blacklist calculateVisibleInsets(IIII)Landroid/graphics/Insets;
    .registers 11
    .param p1, "windowType"    # I
    .param p2, "activityType"    # I
    .param p3, "softInputMode"    # I
    .param p4, "windowFlags"    # I

    .line 953
    iget-object v0, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    iget-object v1, p0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/view/InsetsState;->calculateVisibleInsets(Landroid/graphics/Rect;IIII)Landroid/graphics/Insets;

    move-result-object v0

    return-object v0
.end method

.method public blacklist cancelExistingAnimations()V
    .registers 2

    .line 2000
    invoke-static {}, Landroid/view/WindowInsets$Type;->all()I

    move-result v0

    invoke-direct {p0, v0}, Landroid/view/InsetsController;->cancelExistingControllers(I)V

    .line 2001
    return-void
.end method

.method public blacklist computeUserAnimatingTypes()I
    .registers 5

    .line 1904
    const/4 v0, 0x0

    .line 1905
    .local v0, "animatingTypes":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget-object v2, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2d

    .line 1906
    iget-object v2, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/InsetsController$RunningAnimation;

    iget-object v2, v2, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    invoke-interface {v2}, Landroid/view/InsetsAnimationControlRunner;->getAnimationType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2a

    .line 1907
    iget-object v2, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/InsetsController$RunningAnimation;

    iget-object v2, v2, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    invoke-interface {v2}, Landroid/view/InsetsAnimationControlRunner;->getTypes()I

    move-result v2

    or-int/2addr v0, v2

    .line 1905
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1910
    .end local v1    # "i":I
    :cond_2d
    return v0
.end method

.method public whitelist controlWindowInsetsAnimation(IJLandroid/view/animation/Interpolator;Landroid/os/CancellationSignal;Landroid/view/WindowInsetsAnimationControlListener;)V
    .registers 17
    .param p1, "types"    # I
    .param p2, "durationMillis"    # J
    .param p4, "interpolator"    # Landroid/view/animation/Interpolator;
    .param p5, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .param p6, "listener"    # Landroid/view/WindowInsetsAnimationControlListener;

    .line 1298
    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p5

    move-object/from16 v3, p6

    move-wide v5, p2

    move-object v7, p4

    invoke-virtual/range {v0 .. v9}, Landroid/view/InsetsController;->controlWindowInsetsAnimation(ILandroid/os/CancellationSignal;Landroid/view/WindowInsetsAnimationControlListener;ZJLandroid/view/animation/Interpolator;IZ)V

    .line 1301
    return-void
.end method

.method public blacklist controlWindowInsetsAnimation(ILandroid/os/CancellationSignal;Landroid/view/WindowInsetsAnimationControlListener;ZJLandroid/view/animation/Interpolator;IZ)V
    .registers 27
    .param p1, "types"    # I
    .param p2, "cancellationSignal"    # Landroid/os/CancellationSignal;
    .param p3, "listener"    # Landroid/view/WindowInsetsAnimationControlListener;
    .param p4, "fromIme"    # Z
    .param p5, "durationMs"    # J
    .param p7, "interpolator"    # Landroid/view/animation/Interpolator;
    .param p8, "animationType"    # I
    .param p9, "fromPredictiveBack"    # Z

    .line 1309
    move-object/from16 v13, p0

    move/from16 v14, p1

    iget-object v0, v13, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    iget-object v1, v13, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/view/InsetsState;->calculateUncontrollableInsetsFromFrame(Landroid/graphics/Rect;)I

    move-result v0

    and-int/2addr v0, v14

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 1310
    move-object/from16 v15, p3

    invoke-interface {v15, v1}, Landroid/view/WindowInsetsAnimationControlListener;->onCancelled(Landroid/view/WindowInsetsAnimationController;)V

    .line 1311
    return-void

    .line 1313
    :cond_16
    move-object/from16 v15, p3

    if-eqz p4, :cond_29

    .line 1314
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v0

    iget-object v2, v13, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1316
    invoke-interface {v2}, Landroid/view/InsetsController$Host;->getInputMethodManager()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v2

    .line 1314
    const-string v3, "InsetsController#controlWindowInsetsAnimation"

    invoke-virtual {v0, v3, v2, v1}, Lcom/android/internal/inputmethod/ImeTracing;->triggerClientDump(Ljava/lang/String;Landroid/view/inputmethod/InputMethodManager;[B)V

    .line 1320
    :cond_29
    iget-object v4, v13, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    .line 1322
    move/from16 v12, p9

    invoke-direct {v13, v14, v12}, Landroid/view/InsetsController;->getLayoutInsetsDuringAnimationMode(IZ)I

    move-result v10

    .line 1320
    const/4 v11, 0x0

    const/16 v16, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v5, p4

    move-wide/from16 v6, p5

    move-object/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v12, v16

    invoke-direct/range {v0 .. v12}, Landroid/view/InsetsController;->controlAnimationUnchecked(ILandroid/os/CancellationSignal;Landroid/view/WindowInsetsAnimationControlListener;Landroid/graphics/Rect;ZJLandroid/view/animation/Interpolator;IIZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1324
    return-void
.end method

.method public blacklist dispatchAnimationEnd(Landroid/view/WindowInsetsAnimation;)V
    .registers 6
    .param p1, "animation"    # Landroid/view/WindowInsetsAnimation;

    .line 2054
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InsetsAnimation: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2055
    invoke-virtual {p1}, Landroid/view/WindowInsetsAnimation;->getTypeMask()I

    move-result v1

    invoke-static {v1}, Landroid/view/WindowInsets$Type;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2056
    invoke-virtual {p1}, Landroid/view/WindowInsetsAnimation;->getTypeMask()I

    move-result v1

    .line 2054
    const-wide/16 v2, 0x8

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 2057
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v0, p1}, Landroid/view/InsetsController$Host;->dispatchWindowInsetsAnimationEnd(Landroid/view/WindowInsetsAnimation;)V

    .line 2058
    return-void
.end method

.method blacklist dump(Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 6
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "pw"    # Ljava/io/PrintWriter;

    .line 2004
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "    "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2005
    .local v0, "innerPrefix":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "InsetsController:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2006
    iget-object v1, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    invoke-virtual {v1, v0, p2}, Landroid/view/InsetsState;->dump(Ljava/lang/String;Ljava/io/PrintWriter;)V

    .line 2007
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "mIsPredictiveBackImeHideAnimInProgress="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Landroid/view/InsetsController;->mIsPredictiveBackImeHideAnimInProgress:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2009
    return-void
.end method

.method blacklist dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V
    .registers 10
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "fieldId"    # J

    .line 2012
    invoke-virtual {p1, p2, p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v0

    .line 2013
    .local v0, "token":J
    iget-object v2, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    const-wide v3, 0x10b00000001L

    invoke-virtual {v2, p1, v3, v4}, Landroid/view/InsetsState;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 2014
    iget-object v2, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_16
    if-ltz v2, :cond_2d

    .line 2015
    iget-object v3, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/InsetsController$RunningAnimation;

    iget-object v3, v3, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    .line 2016
    .local v3, "runner":Landroid/view/InsetsAnimationControlRunner;
    const-wide v4, 0x20b00000002L

    invoke-interface {v3, p1, v4, v5}, Landroid/view/InsetsAnimationControlRunner;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 2014
    .end local v3    # "runner":Landroid/view/InsetsAnimationControlRunner;
    add-int/lit8 v2, v2, -0x1

    goto :goto_16

    .line 2018
    .end local v2    # "i":I
    :cond_2d
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 2019
    return-void
.end method

.method public blacklist getAnimationType(I)I
    .registers 5
    .param p1, "type"    # I

    .line 1882
    iget-object v0, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_28

    .line 1883
    iget-object v1, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/InsetsController$RunningAnimation;

    iget-object v1, v1, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    .line 1884
    .local v1, "control":Landroid/view/InsetsAnimationControlRunner;
    invoke-interface {v1, p1}, Landroid/view/InsetsAnimationControlRunner;->controlsType(I)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 1885
    iget-object v2, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/InsetsController$RunningAnimation;

    iget v2, v2, Landroid/view/InsetsController$RunningAnimation;->type:I

    return v2

    .line 1882
    .end local v1    # "control":Landroid/view/InsetsAnimationControlRunner;
    :cond_25
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 1888
    .end local v0    # "i":I
    :cond_28
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist getAppearanceControlled()I
    .registers 2

    .line 2097
    iget v0, p0, Landroid/view/InsetsController;->mAppearanceControlled:I

    return v0
.end method

.method blacklist getCancelledForNewAnimationTypes()I
    .registers 2

    .line 1824
    iget v0, p0, Landroid/view/InsetsController;->mCancelledForNewAnimationTypes:I

    return v0
.end method

.method public blacklist getHost()Landroid/view/InsetsController$Host;
    .registers 2

    .line 2212
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    return-object v0
.end method

.method public blacklist getImeSourceConsumer()Landroid/view/InsetsSourceConsumer;
    .registers 2

    .line 1847
    iget-object v0, p0, Landroid/view/InsetsController;->mImeSourceConsumer:Landroid/view/InsetsSourceConsumer;

    return-object v0
.end method

.method public blacklist getLastDispatchedState()Landroid/view/InsetsState;
    .registers 2

    .line 857
    iget-object v0, p0, Landroid/view/InsetsController;->mLastDispatchedState:Landroid/view/InsetsState;

    return-object v0
.end method

.method public blacklist getRequestedVisibleTypes()I
    .registers 2

    .line 853
    iget v0, p0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    return v0
.end method

.method public blacklist getSourceConsumer(II)Landroid/view/InsetsSourceConsumer;
    .registers 7
    .param p1, "id"    # I
    .param p2, "type"    # I

    .line 1829
    iget-object v0, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/InsetsSourceConsumer;

    .line 1830
    .local v0, "consumer":Landroid/view/InsetsSourceConsumer;
    if-eqz v0, :cond_b

    .line 1831
    return-object v0

    .line 1833
    :cond_b
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    if-ne p2, v1, :cond_26

    iget-object v1, p0, Landroid/view/InsetsController;->mImeSourceConsumer:Landroid/view/InsetsSourceConsumer;

    if-eqz v1, :cond_26

    .line 1835
    iget-object v1, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    iget-object v2, p0, Landroid/view/InsetsController;->mImeSourceConsumer:Landroid/view/InsetsSourceConsumer;

    invoke-virtual {v2}, Landroid/view/InsetsSourceConsumer;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->remove(I)V

    .line 1836
    iget-object v0, p0, Landroid/view/InsetsController;->mImeSourceConsumer:Landroid/view/InsetsSourceConsumer;

    .line 1837
    invoke-virtual {v0, p1}, Landroid/view/InsetsSourceConsumer;->setId(I)V

    goto :goto_37

    .line 1839
    :cond_26
    iget-object v1, p0, Landroid/view/InsetsController;->mConsumerCreator:Lcom/android/internal/util/function/TriFunction;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, p0, v2, v3}, Lcom/android/internal/util/function/TriFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Landroid/view/InsetsSourceConsumer;

    .line 1841
    :goto_37
    iget-object v1, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1842
    return-object v0
.end method

.method public blacklist getState()Landroid/view/InsetsState;
    .registers 2

    .line 848
    iget-object v0, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    return-object v0
.end method

.method public whitelist getSystemBarsAppearance()I
    .registers 4

    .line 2092
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v0}, Landroid/view/InsetsController$Host;->getSystemBarsAppearance()I

    move-result v0

    iget v1, p0, Landroid/view/InsetsController;->mAppearanceControlled:I

    and-int/2addr v0, v1

    iget v1, p0, Landroid/view/InsetsController;->mAppearanceFromResource:I

    iget v2, p0, Landroid/view/InsetsController;->mAppearanceControlled:I

    not-int v2, v2

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    return v0
.end method

.method public whitelist getSystemBarsBehavior()I
    .registers 2

    .line 2137
    iget-boolean v0, p0, Landroid/view/InsetsController;->mBehaviorControlled:Z

    if-nez v0, :cond_6

    .line 2139
    const/4 v0, 0x1

    return v0

    .line 2141
    :cond_6
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v0}, Landroid/view/InsetsController$Host;->getSystemBarsBehavior()I

    move-result v0

    return v0
.end method

.method public whitelist hide(I)V
    .registers 4
    .param p1, "types"    # I

    .line 1206
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/view/InsetsController;->hide(IZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1207
    return-void
.end method

.method public blacklist hide(IZLandroid/view/inputmethod/ImeTracker$Token;)V
    .registers 20
    .param p1, "types"    # I
    .param p2, "fromIme"    # Z
    .param p3, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;

    .line 1212
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v2

    and-int v2, p1, v2

    const/4 v3, 0x2

    if-eqz v2, :cond_3f

    .line 1213
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "hide(ime(), fromIme="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "InsetsController"

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1215
    if-nez p3, :cond_3f

    .line 1216
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v2

    iget-object v4, v0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1219
    invoke-interface {v4}, Landroid/view/InsetsController$Host;->isHandlingPointerEvent()Z

    move-result v4

    .line 1216
    const/4 v5, 0x5

    const/16 v6, 0x1c

    invoke-interface {v2, v3, v5, v6, v4}, Landroid/view/inputmethod/ImeTracker;->onStart(IIIZ)Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v2

    .end local p3    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .local v2, "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    goto :goto_41

    .line 1222
    .end local v2    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .restart local p3    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    :cond_3f
    move-object/from16 v2, p3

    .end local p3    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .restart local v2    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    :goto_41
    const-wide/16 v4, 0x8

    const/4 v6, 0x0

    if-eqz v1, :cond_5c

    .line 1223
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v7

    iget-object v8, v0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1224
    invoke-interface {v8}, Landroid/view/InsetsController$Host;->getInputMethodManager()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v8

    .line 1223
    const-string v9, "InsetsController#hide"

    const/4 v10, 0x0

    invoke-virtual {v7, v9, v8, v10}, Lcom/android/internal/inputmethod/ImeTracing;->triggerClientDump(Ljava/lang/String;Landroid/view/inputmethod/InputMethodManager;[B)V

    .line 1225
    const-string v7, "IC.hideRequestFromIme"

    invoke-static {v4, v5, v7, v6}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    goto :goto_61

    .line 1227
    :cond_5c
    const-string v7, "IC.hideRequestFromApi"

    invoke-static {v4, v5, v7, v6}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 1229
    :goto_61
    const/4 v4, 0x0

    .line 1230
    .local v4, "typesReady":I
    const/4 v5, 0x0

    .line 1231
    .local v5, "hasImeRequestedHidden":Z
    iget-object v7, v0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    const/4 v8, 0x1

    if-eqz v7, :cond_6a

    move v7, v8

    goto :goto_6b

    :cond_6a
    move v7, v6

    .line 1232
    .local v7, "hadPendingImeControlRequest":Z
    :goto_6b
    const/4 v9, 0x1

    .local v9, "type":I
    :goto_6c
    const/16 v10, 0x200

    if-gt v9, v10, :cond_fd

    .line 1233
    and-int v10, p1, v9

    if-nez v10, :cond_76

    .line 1234
    goto/16 :goto_f9

    .line 1236
    :cond_76
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v10

    if-ne v9, v10, :cond_7e

    move v10, v8

    goto :goto_7f

    :cond_7e
    move v10, v6

    .line 1237
    .local v10, "isImeAnimation":Z
    :goto_7f
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v11

    if-eqz v11, :cond_92

    .line 1238
    if-eqz v10, :cond_92

    .line 1242
    iget v11, v0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v12

    and-int/2addr v11, v12

    if-nez v11, :cond_92

    .line 1243
    goto/16 :goto_f9

    .line 1247
    :cond_92
    invoke-virtual {v0, v9}, Landroid/view/InsetsController;->getAnimationType(I)I

    move-result v11

    .line 1248
    .local v11, "animationType":I
    iget v12, v0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    and-int/2addr v12, v9

    if-eqz v12, :cond_9d

    move v12, v8

    goto :goto_9e

    :cond_9d
    move v12, v6

    .line 1249
    .local v12, "requestedVisible":Z
    :goto_9e
    iget-object v13, v0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    if-eqz v13, :cond_b5

    if-nez v12, :cond_b5

    .line 1251
    iget-object v13, v0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    iget v14, v13, Landroid/view/InsetsController$PendingControlRequest;->types:I

    not-int v15, v9

    and-int/2addr v14, v15

    iput v14, v13, Landroid/view/InsetsController$PendingControlRequest;->types:I

    .line 1252
    iget-object v13, v0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    iget v13, v13, Landroid/view/InsetsController$PendingControlRequest;->types:I

    if-nez v13, :cond_b5

    .line 1253
    invoke-direct/range {p0 .. p0}, Landroid/view/InsetsController;->abortPendingImeControlRequest()V

    .line 1256
    :cond_b5
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v13

    const/4 v14, -0x1

    if-nez v13, :cond_d6

    .line 1257
    if-eqz v10, :cond_d6

    if-nez v12, :cond_d6

    if-ne v11, v14, :cond_d6

    .line 1258
    const/4 v5, 0x1

    .line 1261
    if-nez v7, :cond_cf

    .line 1262
    invoke-virtual/range {p0 .. p0}, Landroid/view/InsetsController;->getImeSourceConsumer()Landroid/view/InsetsSourceConsumer;

    move-result-object v13

    invoke-virtual {v13}, Landroid/view/InsetsSourceConsumer;->isRequestedVisibleAwaitingControl()Z

    move-result v13

    if-eqz v13, :cond_d6

    .line 1263
    :cond_cf
    invoke-virtual/range {p0 .. p0}, Landroid/view/InsetsController;->getImeSourceConsumer()Landroid/view/InsetsSourceConsumer;

    move-result-object v13

    invoke-virtual {v13, v1, v2}, Landroid/view/InsetsSourceConsumer;->requestHide(ZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1267
    :cond_d6
    const/16 v13, 0x20

    if-nez v12, :cond_dc

    if-eq v11, v14, :cond_f0

    :cond_dc
    if-eq v11, v8, :cond_f0

    if-ne v11, v3, :cond_e5

    iget-boolean v14, v0, Landroid/view/InsetsController;->mIsPredictiveBackImeHideAnimInProgress:Z

    if-eqz v14, :cond_e5

    goto :goto_f0

    .line 1278
    :cond_e5
    if-eqz v10, :cond_ee

    .line 1279
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v14

    invoke-interface {v14, v2, v13}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1282
    :cond_ee
    or-int/2addr v4, v9

    goto :goto_f9

    .line 1272
    :cond_f0
    :goto_f0
    if-eqz v10, :cond_f9

    .line 1273
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v14

    invoke-interface {v14, v2, v13}, Landroid/view/inputmethod/ImeTracker;->onCancelled(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1232
    .end local v10    # "isImeAnimation":Z
    .end local v11    # "animationType":I
    .end local v12    # "requestedVisible":Z
    :cond_f9
    :goto_f9
    shl-int/lit8 v9, v9, 0x1

    goto/16 :goto_6c

    .line 1284
    .end local v9    # "type":I
    :cond_fd
    if-eqz v5, :cond_10d

    iget-object v3, v0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    if-eqz v3, :cond_10d

    .line 1287
    invoke-direct {v0, v2}, Landroid/view/InsetsController;->handlePendingControlRequest(Landroid/view/inputmethod/ImeTracker$Token;)V

    .line 1288
    invoke-virtual/range {p0 .. p0}, Landroid/view/InsetsController;->getImeSourceConsumer()Landroid/view/InsetsSourceConsumer;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/InsetsSourceConsumer;->removeSurface()V

    .line 1290
    :cond_10d
    invoke-virtual {v0, v4, v6, v1, v2}, Landroid/view/InsetsController;->applyAnimation(IZZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1291
    return-void
.end method

.method public blacklist isBehaviorControlled()Z
    .registers 2

    .line 2145
    iget-boolean v0, p0, Landroid/view/InsetsController;->mBehaviorControlled:Z

    return v0
.end method

.method blacklist isPredictiveBackImeHideAnimInProgress()Z
    .registers 2

    .line 1088
    iget-boolean v0, p0, Landroid/view/InsetsController;->mIsPredictiveBackImeHideAnimInProgress:Z

    return v0
.end method

.method blacklist notifyControlRevoked(Landroid/view/InsetsSourceConsumer;)V
    .registers 7
    .param p1, "consumer"    # Landroid/view/InsetsSourceConsumer;

    .line 1739
    invoke-virtual {p1}, Landroid/view/InsetsSourceConsumer;->getType()I

    move-result v0

    .line 1740
    .local v0, "type":I
    iget-object v1, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .local v1, "i":I
    :goto_c
    if-ltz v1, :cond_27

    .line 1741
    iget-object v3, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/InsetsController$RunningAnimation;

    iget-object v3, v3, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    .line 1742
    .local v3, "control":Landroid/view/InsetsAnimationControlRunner;
    invoke-interface {v3, v0}, Landroid/view/InsetsAnimationControlRunner;->notifyControlRevoked(I)V

    .line 1743
    invoke-interface {v3}, Landroid/view/InsetsAnimationControlRunner;->getControllingTypes()I

    move-result v4

    if-nez v4, :cond_24

    .line 1744
    invoke-direct {p0, v3, v2}, Landroid/view/InsetsController;->cancelAnimation(Landroid/view/InsetsAnimationControlRunner;Z)V

    .line 1740
    .end local v3    # "control":Landroid/view/InsetsAnimationControlRunner;
    :cond_24
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    .line 1747
    .end local v1    # "i":I
    :cond_27
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    if-ne v0, v1, :cond_30

    .line 1748
    invoke-direct {p0}, Landroid/view/InsetsController;->abortPendingImeControlRequest()V

    .line 1750
    :cond_30
    invoke-virtual {p1}, Landroid/view/InsetsSourceConsumer;->getType()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v2

    if-eq v1, v2, :cond_43

    .line 1753
    iget-object v1, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/view/InsetsSourceConsumer;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->remove(I)V

    .line 1755
    :cond_43
    return-void
.end method

.method public blacklist notifyFinished(Landroid/view/InsetsAnimationControlRunner;Z)V
    .registers 6
    .param p1, "runner"    # Landroid/view/InsetsAnimationControlRunner;
    .param p2, "shown"    # Z

    .line 1710
    const/4 v0, 0x0

    if-eqz p2, :cond_8

    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getTypes()I

    move-result v1

    goto :goto_9

    :cond_8
    move v1, v0

    :goto_9
    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getTypes()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Landroid/view/InsetsController;->setRequestedVisibleTypes(II)V

    .line 1711
    invoke-direct {p0, p1, v0}, Landroid/view/InsetsController;->cancelAnimation(Landroid/view/InsetsAnimationControlRunner;Z)V

    .line 1713
    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getAnimationType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1b

    .line 1716
    return-void

    .line 1718
    :cond_1b
    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getStatsToken()Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v0

    .line 1719
    .local v0, "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getAnimationType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2e

    .line 1720
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    invoke-interface {v1, v0, p2}, Landroid/view/inputmethod/ImeTracker;->onUserFinished(Landroid/view/inputmethod/ImeTracker$Token;Z)V

    goto :goto_51

    .line 1721
    :cond_2e
    if-eqz p2, :cond_41

    .line 1722
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    const/16 v2, 0x29

    invoke-interface {v1, v0, v2}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1724
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/inputmethod/ImeTracker;->onShown(Landroid/view/inputmethod/ImeTracker$Token;)V

    goto :goto_51

    .line 1726
    :cond_41
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    const/16 v2, 0x2a

    invoke-interface {v1, v0, v2}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1728
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/inputmethod/ImeTracker;->onHidden(Landroid/view/inputmethod/ImeTracker$Token;)V

    .line 1730
    :goto_51
    invoke-direct {p0}, Landroid/view/InsetsController;->reportRequestedVisibleTypes()V

    .line 1731
    return-void
.end method

.method blacklist notifyVisibilityChanged()V
    .registers 2

    .line 1851
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v0}, Landroid/view/InsetsController$Host;->notifyInsetsChanged()V

    .line 1852
    return-void
.end method

.method blacklist onAnimationStateChanged(IZ)V
    .registers 7
    .param p1, "types"    # I
    .param p2, "running"    # Z

    .line 1804
    const/4 v0, 0x0

    .line 1805
    .local v0, "insetsChanged":Z
    iget-object v1, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_9
    if-ltz v1, :cond_22

    .line 1806
    iget-object v2, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/InsetsSourceConsumer;

    .line 1807
    .local v2, "consumer":Landroid/view/InsetsSourceConsumer;
    invoke-virtual {v2}, Landroid/view/InsetsSourceConsumer;->getType()I

    move-result v3

    and-int/2addr v3, p1

    if-eqz v3, :cond_1f

    .line 1808
    invoke-virtual {v2, p2}, Landroid/view/InsetsSourceConsumer;->onAnimationStateChanged(Z)Z

    move-result v3

    or-int/2addr v0, v3

    .line 1805
    .end local v2    # "consumer":Landroid/view/InsetsSourceConsumer;
    :cond_1f
    add-int/lit8 v1, v1, -0x1

    goto :goto_9

    .line 1811
    .end local v1    # "i":I
    :cond_22
    if-eqz v0, :cond_27

    .line 1812
    invoke-virtual {p0}, Landroid/view/InsetsController;->notifyVisibilityChanged()V

    .line 1814
    :cond_27
    return-void
.end method

.method public blacklist onControlsChanged([Landroid/view/InsetsSourceControl;)V
    .registers 14
    .param p1, "activeControls"    # [Landroid/view/InsetsSourceControl;

    .line 961
    const/4 v0, 0x0

    if-eqz p1, :cond_17

    .line 962
    array-length v1, p1

    move v2, v0

    :goto_5
    if-ge v2, v1, :cond_17

    aget-object v3, p1, v2

    .line 963
    .local v3, "activeControl":Landroid/view/InsetsSourceControl;
    if-eqz v3, :cond_14

    .line 965
    iget-object v4, p0, Landroid/view/InsetsController;->mTmpControlArray:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/view/InsetsSourceControl;->getId()I

    move-result v5

    invoke-virtual {v4, v5, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 962
    .end local v3    # "activeControl":Landroid/view/InsetsSourceControl;
    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 970
    :cond_17
    const/4 v1, 0x0

    .line 971
    .local v1, "controllableTypes":I
    const/4 v2, 0x0

    .line 972
    .local v2, "consumedControlCount":I
    const/4 v3, 0x1

    new-array v4, v3, [I

    .line 973
    .local v4, "showTypes":[I
    new-array v5, v3, [I

    .line 976
    .local v5, "hideTypes":[I
    iget-object v6, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v6

    sub-int/2addr v6, v3

    .local v6, "i":I
    :goto_25
    if-ltz v6, :cond_53

    .line 977
    iget-object v7, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/InsetsSourceConsumer;

    .line 978
    .local v7, "consumer":Landroid/view/InsetsSourceConsumer;
    invoke-virtual {v7}, Landroid/view/InsetsSourceConsumer;->getId()I

    move-result v8

    sget v9, Landroid/view/InsetsSource;->ID_IME_CAPTION_BAR:I

    if-ne v8, v9, :cond_38

    .line 981
    goto :goto_50

    .line 984
    :cond_38
    iget-object v8, p0, Landroid/view/InsetsController;->mTmpControlArray:Landroid/util/SparseArray;

    invoke-virtual {v7}, Landroid/view/InsetsSourceConsumer;->getId()I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/InsetsSourceControl;

    .line 985
    .local v8, "control":Landroid/view/InsetsSourceControl;
    if-eqz v8, :cond_4d

    .line 986
    invoke-virtual {v8}, Landroid/view/InsetsSourceControl;->getType()I

    move-result v9

    or-int/2addr v1, v9

    .line 987
    add-int/lit8 v2, v2, 0x1

    .line 992
    :cond_4d
    invoke-virtual {v7, v8, v4, v5}, Landroid/view/InsetsSourceConsumer;->setControl(Landroid/view/InsetsSourceControl;[I[I)Z

    .line 976
    .end local v7    # "consumer":Landroid/view/InsetsSourceConsumer;
    .end local v8    # "control":Landroid/view/InsetsSourceControl;
    :goto_50
    add-int/lit8 v6, v6, -0x1

    goto :goto_25

    .line 996
    .end local v6    # "i":I
    :cond_53
    iget-object v6, p0, Landroid/view/InsetsController;->mTmpControlArray:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-eq v2, v6, :cond_7e

    .line 997
    iget-object v6, p0, Landroid/view/InsetsController;->mTmpControlArray:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v6

    sub-int/2addr v6, v3

    .restart local v6    # "i":I
    :goto_62
    if-ltz v6, :cond_7e

    .line 998
    iget-object v7, p0, Landroid/view/InsetsController;->mTmpControlArray:Landroid/util/SparseArray;

    invoke-virtual {v7, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/InsetsSourceControl;

    .line 999
    .local v7, "control":Landroid/view/InsetsSourceControl;
    invoke-virtual {v7}, Landroid/view/InsetsSourceControl;->getId()I

    move-result v8

    invoke-virtual {v7}, Landroid/view/InsetsSourceControl;->getType()I

    move-result v9

    invoke-virtual {p0, v8, v9}, Landroid/view/InsetsController;->getSourceConsumer(II)Landroid/view/InsetsSourceConsumer;

    move-result-object v8

    .line 1000
    invoke-virtual {v8, v7, v4, v5}, Landroid/view/InsetsSourceConsumer;->setControl(Landroid/view/InsetsSourceControl;[I[I)Z

    .line 997
    .end local v7    # "control":Landroid/view/InsetsSourceControl;
    add-int/lit8 v6, v6, -0x1

    goto :goto_62

    .line 1004
    .end local v6    # "i":I
    :cond_7e
    iget-object v6, p0, Landroid/view/InsetsController;->mTmpControlArray:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-lez v6, :cond_a1

    .line 1006
    iget-object v6, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v3

    .restart local v6    # "i":I
    :goto_8d
    if-ltz v6, :cond_a1

    .line 1007
    iget-object v7, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/InsetsController$RunningAnimation;

    iget-object v7, v7, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    iget-object v8, p0, Landroid/view/InsetsController;->mTmpControlArray:Landroid/util/SparseArray;

    invoke-interface {v7, v8}, Landroid/view/InsetsAnimationControlRunner;->updateSurfacePosition(Landroid/util/SparseArray;)V

    .line 1006
    add-int/lit8 v6, v6, -0x1

    goto :goto_8d

    .line 1010
    .end local v6    # "i":I
    :cond_a1
    iget-object v6, p0, Landroid/view/InsetsController;->mTmpControlArray:Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->clear()V

    .line 1014
    invoke-direct {p0}, Landroid/view/InsetsController;->invokeControllableInsetsChangedListeners()I

    move-result v6

    .line 1015
    .local v6, "animatingTypes":I
    aget v7, v4, v0

    not-int v8, v6

    and-int/2addr v7, v8

    aput v7, v4, v0

    .line 1016
    aget v7, v5, v0

    not-int v8, v6

    and-int/2addr v7, v8

    aput v7, v5, v0

    .line 1018
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_f0

    .line 1019
    iget-object v7, p0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    if-eqz v7, :cond_dd

    invoke-virtual {p0}, Landroid/view/InsetsController;->getImeSourceConsumer()Landroid/view/InsetsSourceConsumer;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/InsetsSourceConsumer;->getControl()Landroid/view/InsetsSourceControl;

    move-result-object v7

    if-eqz v7, :cond_dd

    .line 1020
    invoke-virtual {p0}, Landroid/view/InsetsController;->getImeSourceConsumer()Landroid/view/InsetsSourceConsumer;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/InsetsSourceConsumer;->getControl()Landroid/view/InsetsSourceControl;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/InsetsSourceControl;->getLeash()Landroid/view/SurfaceControl;

    move-result-object v7

    if-eqz v7, :cond_dd

    .line 1022
    invoke-direct {p0, v8}, Landroid/view/InsetsController;->handlePendingControlRequest(Landroid/view/inputmethod/ImeTracker$Token;)V

    goto :goto_138

    .line 1024
    :cond_dd
    aget v7, v4, v0

    if-eqz v7, :cond_e6

    .line 1025
    aget v7, v4, v0

    invoke-virtual {p0, v7, v3, v0, v8}, Landroid/view/InsetsController;->applyAnimation(IZZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1028
    :cond_e6
    aget v7, v5, v0

    if-eqz v7, :cond_138

    .line 1029
    aget v7, v5, v0

    invoke-virtual {p0, v7, v0, v0, v8}, Landroid/view/InsetsController;->applyAnimation(IZZLandroid/view/inputmethod/ImeTracker$Token;)V

    goto :goto_138

    .line 1034
    :cond_f0
    aget v7, v4, v0

    const/16 v9, 0x2e

    const/4 v10, 0x5

    if-eqz v7, :cond_115

    .line 1036
    aget v7, v4, v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v11

    and-int/2addr v7, v11

    if-nez v7, :cond_102

    move-object v7, v8

    goto :goto_110

    :cond_102
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v7

    iget-object v11, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1039
    invoke-interface {v11}, Landroid/view/InsetsController$Host;->isHandlingPointerEvent()Z

    move-result v11

    .line 1036
    invoke-interface {v7, v3, v10, v9, v11}, Landroid/view/inputmethod/ImeTracker;->onStart(IIIZ)Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v7

    .line 1040
    .local v7, "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    :goto_110
    aget v11, v4, v0

    invoke-virtual {p0, v11, v3, v0, v7}, Landroid/view/InsetsController;->applyAnimation(IZZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1042
    .end local v7    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    :cond_115
    aget v7, v5, v0

    if-eqz v7, :cond_138

    .line 1044
    aget v7, v5, v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v11

    and-int/2addr v7, v11

    if-nez v7, :cond_123

    goto :goto_132

    :cond_123
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v7

    iget-object v8, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1047
    invoke-interface {v8}, Landroid/view/InsetsController$Host;->isHandlingPointerEvent()Z

    move-result v8

    .line 1044
    const/4 v11, 0x2

    invoke-interface {v7, v11, v10, v9, v8}, Landroid/view/inputmethod/ImeTracker;->onStart(IIIZ)Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v8

    :goto_132
    move-object v7, v8

    .line 1048
    .restart local v7    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    aget v8, v5, v0

    invoke-virtual {p0, v8, v0, v0, v7}, Landroid/view/InsetsController;->applyAnimation(IZZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1052
    .end local v7    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    :cond_138
    :goto_138
    iget v0, p0, Landroid/view/InsetsController;->mControllableTypes:I

    if-eq v0, v1, :cond_149

    .line 1053
    iget v0, p0, Landroid/view/InsetsController;->mControllableTypes:I

    xor-int/2addr v0, v1

    invoke-static {v0}, Landroid/view/WindowInsets$Type;->hasCompatSystemBars(I)Z

    move-result v0

    if-eqz v0, :cond_147

    .line 1054
    iput-boolean v3, p0, Landroid/view/InsetsController;->mCompatSysUiVisibilityStaled:Z

    .line 1056
    :cond_147
    iput v1, p0, Landroid/view/InsetsController;->mControllableTypes:I

    .line 1059
    :cond_149
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-eqz v0, :cond_152

    .line 1061
    invoke-direct {p0}, Landroid/view/InsetsController;->applyLocalVisibilityOverride()V

    .line 1065
    :cond_152
    invoke-direct {p0}, Landroid/view/InsetsController;->reportRequestedVisibleTypes()V

    .line 1066
    return-void
.end method

.method public blacklist onFrameChanged(Landroid/graphics/Rect;)V
    .registers 3
    .param p1, "frame"    # Landroid/graphics/Rect;

    .line 836
    iget-object v0, p0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 837
    return-void

    .line 839
    :cond_9
    iget v0, p0, Landroid/view/InsetsController;->mImeCaptionBarInsetsHeight:I

    if-eqz v0, :cond_12

    .line 840
    iget v0, p0, Landroid/view/InsetsController;->mImeCaptionBarInsetsHeight:I

    invoke-virtual {p0, v0}, Landroid/view/InsetsController;->setImeCaptionBarInsetsHeight(I)V

    .line 842
    :cond_12
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v0}, Landroid/view/InsetsController$Host;->notifyInsetsChanged()V

    .line 843
    iget-object v0, p0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 844
    return-void
.end method

.method public blacklist onStateChanged(Landroid/view/InsetsState;)Z
    .registers 7
    .param p1, "state"    # Landroid/view/InsetsState;

    .line 861
    iget-object v0, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, v1}, Landroid/view/InsetsState;->equals(Ljava/lang/Object;ZZ)Z

    move-result v0

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    .line 863
    .local v0, "stateChanged":Z
    if-nez v0, :cond_14

    iget-object v3, p0, Landroid/view/InsetsController;->mLastDispatchedState:Landroid/view/InsetsState;

    invoke-virtual {v3, p1}, Landroid/view/InsetsState;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 864
    return v1

    .line 868
    :cond_14
    new-instance v3, Landroid/view/InsetsState;

    iget-object v4, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    invoke-direct {v3, v4, v2}, Landroid/view/InsetsState;-><init>(Landroid/view/InsetsState;Z)V

    .line 869
    .local v3, "lastState":Landroid/view/InsetsState;
    invoke-direct {p0, p1}, Landroid/view/InsetsController;->updateState(Landroid/view/InsetsState;)V

    .line 870
    invoke-direct {p0}, Landroid/view/InsetsController;->applyLocalVisibilityOverride()V

    .line 871
    invoke-virtual {p0}, Landroid/view/InsetsController;->updateCompatSysUiVisibility()V

    .line 873
    iget-object v4, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    invoke-virtual {v4, v3, v1, v2}, Landroid/view/InsetsState;->equals(Ljava/lang/Object;ZZ)Z

    move-result v1

    if-nez v1, :cond_48

    .line 876
    iget-object v1, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v1}, Landroid/view/InsetsController$Host;->notifyInsetsChanged()V

    .line 877
    iget-object v1, p0, Landroid/view/InsetsController;->mLastDispatchedState:Landroid/view/InsetsState;

    invoke-virtual {v1}, Landroid/view/InsetsState;->getDisplayFrame()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/InsetsState;->getDisplayFrame()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    .line 880
    iget-object v1, p0, Landroid/view/InsetsController;->mLastDispatchedState:Landroid/view/InsetsState;

    iget-object v4, p0, Landroid/view/InsetsController;->mStartResizingAnimationIfNeeded:Landroid/view/InsetsState$OnTraverseCallbacks;

    invoke-static {v1, p1, v4}, Landroid/view/InsetsState;->traverse(Landroid/view/InsetsState;Landroid/view/InsetsState;Landroid/view/InsetsState$OnTraverseCallbacks;)V

    .line 883
    :cond_48
    iget-object v1, p0, Landroid/view/InsetsController;->mLastDispatchedState:Landroid/view/InsetsState;

    invoke-virtual {v1, p1, v2}, Landroid/view/InsetsState;->set(Landroid/view/InsetsState;Z)V

    .line 884
    return v2
.end method

.method public blacklist onWindowFocusGained(Z)V
    .registers 3
    .param p1, "hasViewFocused"    # Z

    .line 1870
    iget-object v0, p0, Landroid/view/InsetsController;->mImeSourceConsumer:Landroid/view/InsetsSourceConsumer;

    invoke-virtual {v0, p1}, Landroid/view/InsetsSourceConsumer;->onWindowFocusGained(Z)V

    .line 1871
    return-void
.end method

.method public blacklist onWindowFocusLost()V
    .registers 2

    .line 1877
    iget-object v0, p0, Landroid/view/InsetsController;->mImeSourceConsumer:Landroid/view/InsetsSourceConsumer;

    invoke-virtual {v0}, Landroid/view/InsetsSourceConsumer;->onWindowFocusLost()V

    .line 1878
    return-void
.end method

.method public blacklist releaseSurfaceControlFromRt(Landroid/view/SurfaceControl;)V
    .registers 3
    .param p1, "sc"    # Landroid/view/SurfaceControl;

    .line 2196
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v0, p1}, Landroid/view/InsetsController$Host;->releaseSurfaceControlFromRt(Landroid/view/SurfaceControl;)V

    .line 2197
    return-void
.end method

.method public whitelist removeOnControllableInsetsChangedListener(Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;)V
    .registers 3
    .param p1, "listener"    # Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;

    .line 2190
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2191
    iget-object v0, p0, Landroid/view/InsetsController;->mControllableInsetsChangedListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2192
    return-void
.end method

.method public blacklist reportPerceptible(IZ)V
    .registers 7
    .param p1, "types"    # I
    .param p2, "perceptible"    # Z

    .line 2201
    iget-object v0, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 2202
    .local v0, "size":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_1e

    .line 2203
    iget-object v2, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/InsetsSourceConsumer;

    .line 2204
    .local v2, "consumer":Landroid/view/InsetsSourceConsumer;
    invoke-virtual {v2}, Landroid/view/InsetsSourceConsumer;->getType()I

    move-result v3

    and-int/2addr v3, p1

    if-eqz v3, :cond_1b

    .line 2205
    invoke-virtual {v2, p2}, Landroid/view/InsetsSourceConsumer;->onPerceptible(Z)V

    .line 2202
    .end local v2    # "consumer":Landroid/view/InsetsSourceConsumer;
    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 2208
    .end local v1    # "i":I
    :cond_1e
    return-void
.end method

.method public blacklist scheduleApplyChangeInsets(Landroid/view/InsetsAnimationControlRunner;)V
    .registers 4
    .param p1, "runner"    # Landroid/view/InsetsAnimationControlRunner;

    .line 2063
    iget-boolean v0, p0, Landroid/view/InsetsController;->mStartingAnimation:Z

    if-nez v0, :cond_1b

    invoke-interface {p1}, Landroid/view/InsetsAnimationControlRunner;->getAnimationType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_c

    goto :goto_1b

    .line 2068
    :cond_c
    iget-boolean v0, p0, Landroid/view/InsetsController;->mAnimCallbackScheduled:Z

    if-nez v0, :cond_1a

    .line 2069
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    iget-object v1, p0, Landroid/view/InsetsController;->mAnimCallback:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Landroid/view/InsetsController$Host;->postInsetsAnimationCallback(Ljava/lang/Runnable;)V

    .line 2070
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/view/InsetsController;->mAnimCallbackScheduled:Z

    .line 2072
    :cond_1a
    return-void

    .line 2064
    :cond_1b
    :goto_1b
    iget-object v0, p0, Landroid/view/InsetsController;->mAnimCallback:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 2065
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/view/InsetsController;->mAnimCallbackScheduled:Z

    .line 2066
    return-void
.end method

.method public blacklist setAnimationsDisabled(Z)V
    .registers 2
    .param p1, "disable"    # Z

    .line 2150
    iput-boolean p1, p0, Landroid/view/InsetsController;->mAnimationsDisabled:Z

    .line 2151
    return-void
.end method

.method public blacklist setImeCaptionBarInsetsHeight(I)V
    .registers 14
    .param p1, "height"    # I

    .line 2105
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v2, p1

    iget-object v3, p0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    iget-object v4, p0, Landroid/view/InsetsController;->mFrame:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 2106
    .local v0, "newFrame":Landroid/graphics/Rect;
    iget-object v1, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    sget v2, Landroid/view/InsetsSource;->ID_IME_CAPTION_BAR:I

    invoke-virtual {v1, v2}, Landroid/view/InsetsState;->peekSource(I)Landroid/view/InsetsSource;

    move-result-object v1

    .line 2107
    .local v1, "source":Landroid/view/InsetsSource;
    iget v2, p0, Landroid/view/InsetsController;->mImeCaptionBarInsetsHeight:I

    if-ne v2, p1, :cond_2e

    if-eqz v1, :cond_8b

    .line 2108
    invoke-virtual {v1}, Landroid/view/InsetsSource;->getFrame()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8b

    .line 2109
    :cond_2e
    iput p1, p0, Landroid/view/InsetsController;->mImeCaptionBarInsetsHeight:I

    .line 2110
    iget v2, p0, Landroid/view/InsetsController;->mImeCaptionBarInsetsHeight:I

    const/4 v3, 0x1

    if-eqz v2, :cond_6b

    .line 2111
    iget-object v2, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    sget v4, Landroid/view/InsetsSource;->ID_IME_CAPTION_BAR:I

    invoke-static {}, Landroid/view/WindowInsets$Type;->captionBar()I

    move-result v5

    invoke-virtual {v2, v4, v5}, Landroid/view/InsetsState;->getOrCreateSource(II)Landroid/view/InsetsSource;

    move-result-object v2

    .line 2112
    invoke-virtual {v2, v0}, Landroid/view/InsetsSource;->setFrame(Landroid/graphics/Rect;)Landroid/view/InsetsSource;

    .line 2113
    sget v2, Landroid/view/InsetsSource;->ID_IME_CAPTION_BAR:I

    invoke-static {}, Landroid/view/WindowInsets$Type;->captionBar()I

    move-result v4

    invoke-virtual {p0, v2, v4}, Landroid/view/InsetsController;->getSourceConsumer(II)Landroid/view/InsetsSourceConsumer;

    move-result-object v2

    new-instance v11, Landroid/view/InsetsSourceControl;

    sget v5, Landroid/view/InsetsSource;->ID_IME_CAPTION_BAR:I

    .line 2114
    invoke-static {}, Landroid/view/WindowInsets$Type;->captionBar()I

    move-result v6

    new-instance v9, Landroid/graphics/Point;

    invoke-direct {v9}, Landroid/graphics/Point;-><init>()V

    sget-object v10, Landroid/graphics/Insets;->NONE:Landroid/graphics/Insets;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, v11

    invoke-direct/range {v4 .. v10}, Landroid/view/InsetsSourceControl;-><init>(IILandroid/view/SurfaceControl;ZLandroid/graphics/Point;Landroid/graphics/Insets;)V

    new-array v4, v3, [I

    new-array v3, v3, [I

    .line 2113
    invoke-virtual {v2, v11, v4, v3}, Landroid/view/InsetsSourceConsumer;->setControl(Landroid/view/InsetsSourceControl;[I[I)Z

    goto :goto_86

    .line 2119
    :cond_6b
    iget-object v2, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    sget v4, Landroid/view/InsetsSource;->ID_IME_CAPTION_BAR:I

    invoke-virtual {v2, v4}, Landroid/view/InsetsState;->removeSource(I)V

    .line 2120
    iget-object v2, p0, Landroid/view/InsetsController;->mSourceConsumers:Landroid/util/SparseArray;

    sget v4, Landroid/view/InsetsSource;->ID_IME_CAPTION_BAR:I

    invoke-virtual {v2, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/InsetsSourceConsumer;

    .line 2121
    .local v2, "sourceConsumer":Landroid/view/InsetsSourceConsumer;
    if-eqz v2, :cond_86

    .line 2122
    new-array v4, v3, [I

    new-array v3, v3, [I

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4, v3}, Landroid/view/InsetsSourceConsumer;->setControl(Landroid/view/InsetsSourceControl;[I[I)Z

    .line 2125
    .end local v2    # "sourceConsumer":Landroid/view/InsetsSourceConsumer;
    :cond_86
    :goto_86
    iget-object v2, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v2}, Landroid/view/InsetsController$Host;->notifyInsetsChanged()V

    .line 2127
    :cond_8b
    return-void
.end method

.method public blacklist setPredictiveBackImeHideAnimInProgress(Z)V
    .registers 7
    .param p1, "isInProgress"    # Z

    .line 1070
    iput-boolean p1, p0, Landroid/view/InsetsController;->mIsPredictiveBackImeHideAnimInProgress:Z

    .line 1071
    if-eqz p1, :cond_2a

    .line 1077
    iget-object v0, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_c
    if-ltz v0, :cond_2a

    .line 1078
    iget-object v2, p0, Landroid/view/InsetsController;->mRunningAnimations:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/InsetsController$RunningAnimation;

    iget-object v2, v2, Landroid/view/InsetsController$RunningAnimation;->runner:Landroid/view/InsetsAnimationControlRunner;

    .line 1079
    .local v2, "runner":Landroid/view/InsetsAnimationControlRunner;
    invoke-interface {v2}, Landroid/view/InsetsAnimationControlRunner;->getTypes()I

    move-result v3

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v4

    and-int/2addr v3, v4

    if-eqz v3, :cond_27

    .line 1080
    invoke-interface {v2, v1}, Landroid/view/InsetsAnimationControlRunner;->updateLayoutInsetsDuringAnimation(I)V

    .line 1081
    goto :goto_2a

    .line 1077
    .end local v2    # "runner":Landroid/view/InsetsAnimationControlRunner;
    :cond_27
    add-int/lit8 v0, v0, -0x1

    goto :goto_c

    .line 1085
    .end local v0    # "i":I
    :cond_2a
    :goto_2a
    return-void
.end method

.method public blacklist setRequestedVisibleTypes(II)V
    .registers 5
    .param p1, "visibleTypes"    # I
    .param p2, "mask"    # I

    .line 1893
    iget v0, p0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    not-int v1, p2

    and-int/2addr v0, v1

    and-int v1, p1, p2

    or-int/2addr v0, v1

    .line 1895
    .local v0, "requestedVisibleTypes":I
    iget v1, p0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    if-eq v1, v0, :cond_d

    .line 1896
    iput v0, p0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    .line 1898
    :cond_d
    return-void
.end method

.method public whitelist setSystemBarsAppearance(II)V
    .registers 4
    .param p1, "appearance"    # I
    .param p2, "mask"    # I

    .line 2076
    iget v0, p0, Landroid/view/InsetsController;->mAppearanceControlled:I

    or-int/2addr v0, p2

    iput v0, p0, Landroid/view/InsetsController;->mAppearanceControlled:I

    .line 2077
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v0, p1, p2}, Landroid/view/InsetsController$Host;->setSystemBarsAppearance(II)V

    .line 2078
    return-void
.end method

.method public blacklist setSystemBarsAppearanceFromResource(II)V
    .registers 5
    .param p1, "appearance"    # I
    .param p2, "mask"    # I

    .line 2083
    iget v0, p0, Landroid/view/InsetsController;->mAppearanceFromResource:I

    not-int v1, p2

    and-int/2addr v0, v1

    and-int v1, p1, p2

    or-int/2addr v0, v1

    iput v0, p0, Landroid/view/InsetsController;->mAppearanceFromResource:I

    .line 2086
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    iget v1, p0, Landroid/view/InsetsController;->mAppearanceControlled:I

    not-int v1, v1

    and-int/2addr v1, p2

    invoke-interface {v0, p1, v1}, Landroid/view/InsetsController$Host;->setSystemBarsAppearance(II)V

    .line 2087
    return-void
.end method

.method public whitelist setSystemBarsBehavior(I)V
    .registers 3
    .param p1, "behavior"    # I

    .line 2131
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/view/InsetsController;->mBehaviorControlled:Z

    .line 2132
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v0, p1}, Landroid/view/InsetsController$Host;->setSystemBarsBehavior(I)V

    .line 2133
    return-void
.end method

.method public blacklist setSystemDrivenInsetsAnimationLoggingListener(Landroid/view/WindowInsetsAnimationControlListener;)V
    .registers 2
    .param p1, "listener"    # Landroid/view/WindowInsetsAnimationControlListener;

    .line 1566
    iput-object p1, p0, Landroid/view/InsetsController;->mLoggingListener:Landroid/view/WindowInsetsAnimationControlListener;

    .line 1567
    return-void
.end method

.method public whitelist show(I)V
    .registers 4
    .param p1, "types"    # I

    .line 1093
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/view/InsetsController;->show(IZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1094
    return-void
.end method

.method public blacklist show(IZLandroid/view/inputmethod/ImeTracker$Token;)V
    .registers 16
    .param p1, "types"    # I
    .param p2, "fromIme"    # Z
    .param p3, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;

    .line 1099
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    and-int/2addr v0, p1

    const/4 v1, 0x1

    if-eqz v0, :cond_3a

    .line 1100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "show(ime(), fromIme="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "InsetsController"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1102
    if-nez p3, :cond_3a

    .line 1103
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v0

    iget-object v2, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1106
    invoke-interface {v2}, Landroid/view/InsetsController$Host;->isHandlingPointerEvent()Z

    move-result v2

    .line 1103
    const/4 v3, 0x5

    const/16 v4, 0x1a

    invoke-interface {v0, v1, v3, v4, v2}, Landroid/view/inputmethod/ImeTracker;->onStart(IIIZ)Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object p3

    .line 1110
    :cond_3a
    const-string v0, "IC.showRequestFromApiToImeReady"

    const-wide/16 v2, 0x8

    const/4 v4, 0x0

    if-eqz p2, :cond_5a

    .line 1111
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v5

    iget-object v6, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    .line 1112
    invoke-interface {v6}, Landroid/view/InsetsController$Host;->getInputMethodManager()Landroid/view/inputmethod/InputMethodManager;

    move-result-object v6

    .line 1111
    const-string v7, "InsetsController#show"

    const/4 v8, 0x0

    invoke-virtual {v5, v7, v6, v8}, Lcom/android/internal/inputmethod/ImeTracing;->triggerClientDump(Ljava/lang/String;Landroid/view/inputmethod/InputMethodManager;[B)V

    .line 1113
    invoke-static {v2, v3, v0, v4}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 1114
    const-string v0, "IC.showRequestFromIme"

    invoke-static {v2, v3, v0, v4}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    goto :goto_62

    .line 1116
    :cond_5a
    const-string v5, "IC.showRequestFromApi"

    invoke-static {v2, v3, v5, v4}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 1117
    invoke-static {v2, v3, v0, v4}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 1119
    :goto_62
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-nez v0, :cond_85

    .line 1121
    if-eqz p2, :cond_85

    iget-object v0, p0, Landroid/view/InsetsController;->mPendingImeControlRequest:Landroid/view/InsetsController$PendingControlRequest;

    if-eqz v0, :cond_85

    .line 1122
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    and-int/2addr v0, p1

    if-eqz v0, :cond_81

    .line 1123
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLatency()Landroid/view/inputmethod/ImeTracker$ImeLatencyTracker;

    move-result-object v0

    new-instance v1, Landroid/view/InsetsController$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Landroid/view/InsetsController$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, p3, v1}, Landroid/view/inputmethod/ImeTracker$ImeLatencyTracker;->onShown(Landroid/view/inputmethod/ImeTracker$Token;Landroid/view/inputmethod/ImeTracker$InputMethodLatencyContext;)V

    .line 1125
    :cond_81
    invoke-direct {p0, p3}, Landroid/view/InsetsController;->handlePendingControlRequest(Landroid/view/inputmethod/ImeTracker$Token;)V

    .line 1126
    return-void

    .line 1132
    :cond_85
    const/4 v0, 0x0

    .line 1133
    .local v0, "typesReady":I
    iget-object v2, p0, Landroid/view/InsetsController;->mState:Landroid/view/InsetsState;

    iget-object v3, p0, Landroid/view/InsetsController;->mImeSourceConsumer:Landroid/view/InsetsSourceConsumer;

    .line 1134
    invoke-virtual {v3}, Landroid/view/InsetsSourceConsumer;->getId()I

    move-result v3

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v5

    .line 1133
    invoke-virtual {v2, v3, v5}, Landroid/view/InsetsState;->isSourceOrDefaultVisible(II)Z

    move-result v2

    .line 1135
    .local v2, "imeVisible":Z
    const/4 v3, 0x1

    .local v3, "type":I
    :goto_97
    const/16 v5, 0x200

    if-gt v3, v5, :cond_fe

    .line 1136
    and-int v5, p1, v3

    if-nez v5, :cond_a1

    .line 1137
    goto/16 :goto_fb

    .line 1139
    :cond_a1
    invoke-virtual {p0, v3}, Landroid/view/InsetsController;->getAnimationType(I)I

    move-result v5

    .line 1140
    .local v5, "animationType":I
    iget v6, p0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    and-int/2addr v6, v3

    if-eqz v6, :cond_ac

    move v6, v1

    goto :goto_ad

    :cond_ac
    move v6, v4

    .line 1141
    .local v6, "requestedVisible":Z
    :goto_ad
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v7

    if-ne v3, v7, :cond_b5

    move v7, v1

    goto :goto_b6

    :cond_b5
    move v7, v4

    .line 1142
    .local v7, "isIme":Z
    :goto_b6
    if-eqz v6, :cond_c1

    if-eqz v7, :cond_bc

    if-eqz v2, :cond_c1

    :cond_bc
    const/4 v8, -0x1

    if-ne v5, v8, :cond_c1

    move v8, v1

    goto :goto_c2

    :cond_c1
    move v8, v4

    .line 1144
    .local v8, "alreadyVisible":Z
    :goto_c2
    if-nez v5, :cond_c6

    move v9, v1

    goto :goto_c7

    :cond_c6
    move v9, v4

    .line 1145
    .local v9, "alreadyAnimatingShow":Z
    :goto_c7
    const/16 v10, 0x20

    if-nez v8, :cond_f2

    if-eqz v9, :cond_ce

    goto :goto_f2

    .line 1157
    :cond_ce
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v11

    if-nez v11, :cond_e7

    .line 1158
    if-eqz p2, :cond_e7

    const/4 v11, 0x2

    if-ne v5, v11, :cond_e7

    iget-boolean v11, p0, Landroid/view/InsetsController;->mIsPredictiveBackImeHideAnimInProgress:Z

    if-nez v11, :cond_e7

    .line 1161
    if-eqz v7, :cond_fb

    .line 1162
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v11

    invoke-interface {v11, p3, v10}, Landroid/view/inputmethod/ImeTracker;->onFailed(Landroid/view/inputmethod/ImeTracker$Token;I)V

    goto :goto_fb

    .line 1168
    :cond_e7
    if-eqz v7, :cond_f0

    .line 1169
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v11

    invoke-interface {v11, p3, v10}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1172
    :cond_f0
    or-int/2addr v0, v3

    goto :goto_fb

    .line 1151
    :cond_f2
    :goto_f2
    if-eqz v7, :cond_fb

    .line 1152
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v11

    invoke-interface {v11, p3, v10}, Landroid/view/inputmethod/ImeTracker;->onCancelled(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1135
    .end local v5    # "animationType":I
    .end local v6    # "requestedVisible":Z
    .end local v7    # "isIme":Z
    .end local v8    # "alreadyVisible":Z
    .end local v9    # "alreadyAnimatingShow":Z
    :cond_fb
    :goto_fb
    shl-int/lit8 v3, v3, 0x1

    goto :goto_97

    .line 1175
    .end local v3    # "type":I
    :cond_fe
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v3

    if-nez v3, :cond_106

    if-eqz p2, :cond_119

    :cond_106
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v3

    and-int/2addr v3, v0

    if-eqz v3, :cond_119

    .line 1176
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLatency()Landroid/view/inputmethod/ImeTracker$ImeLatencyTracker;

    move-result-object v3

    new-instance v4, Landroid/view/InsetsController$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Landroid/view/InsetsController$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v3, p3, v4}, Landroid/view/inputmethod/ImeTracker$ImeLatencyTracker;->onShown(Landroid/view/inputmethod/ImeTracker$Token;Landroid/view/inputmethod/ImeTracker$InputMethodLatencyContext;)V

    .line 1178
    :cond_119
    invoke-virtual {p0, v0, v1, p2, p3}, Landroid/view/InsetsController;->applyAnimation(IZZLandroid/view/inputmethod/ImeTracker$Token;)V

    .line 1179
    return-void
.end method

.method public blacklist startAnimation(Landroid/view/InsetsAnimationControlRunner;Landroid/view/WindowInsetsAnimationControlListener;ILandroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;)V
    .registers 15
    .param p2, "listener"    # Landroid/view/WindowInsetsAnimationControlListener;
    .param p3, "types"    # I
    .param p4, "animation"    # Landroid/view/WindowInsetsAnimation;
    .param p5, "bounds"    # Landroid/view/WindowInsetsAnimation$Bounds;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/view/InsetsAnimationControlRunner;",
            ":",
            "Landroid/view/InternalInsetsAnimationController;",
            ">(TT;",
            "Landroid/view/WindowInsetsAnimationControlListener;",
            "I",
            "Landroid/view/WindowInsetsAnimation;",
            "Landroid/view/WindowInsetsAnimation$Bounds;",
            ")V"
        }
    .end annotation

    .line 2026
    .local p1, "runner":Landroid/view/InsetsAnimationControlRunner;, "TT;"
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    invoke-interface {v0, p4}, Landroid/view/InsetsController$Host;->dispatchWindowInsetsAnimationPrepare(Landroid/view/WindowInsetsAnimation;)V

    .line 2027
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    new-instance v8, Landroid/view/InsetsController$$ExternalSyntheticLambda12;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p1

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p2

    invoke-direct/range {v1 .. v7}, Landroid/view/InsetsController$$ExternalSyntheticLambda12;-><init>(Landroid/view/InsetsController;Landroid/view/InsetsAnimationControlRunner;ILandroid/view/WindowInsetsAnimation;Landroid/view/WindowInsetsAnimation$Bounds;Landroid/view/WindowInsetsAnimationControlListener;)V

    invoke-interface {v0, v8}, Landroid/view/InsetsController$Host;->addOnPreDrawRunnable(Ljava/lang/Runnable;)V

    .line 2050
    return-void
.end method

.method public blacklist updateCompatSysUiVisibility()V
    .registers 6

    .line 1858
    iget-boolean v0, p0, Landroid/view/InsetsController;->mCompatSysUiVisibilityStaled:Z

    if-eqz v0, :cond_16

    .line 1859
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/view/InsetsController;->mCompatSysUiVisibilityStaled:Z

    .line 1860
    iget-object v0, p0, Landroid/view/InsetsController;->mHost:Landroid/view/InsetsController$Host;

    iget v1, p0, Landroid/view/InsetsController;->mVisibleTypes:I

    iget v2, p0, Landroid/view/InsetsController;->mRequestedVisibleTypes:I

    iget v3, p0, Landroid/view/InsetsController;->mControllableTypes:I

    iget v4, p0, Landroid/view/InsetsController;->mExistingTypes:I

    not-int v4, v4

    or-int/2addr v3, v4

    invoke-interface {v0, v1, v2, v3}, Landroid/view/InsetsController$Host;->updateCompatSysUiVisibility(III)V

    .line 1864
    :cond_16
    return-void
.end method
